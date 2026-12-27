-- Yazı görselinin ekran okuyucular için açıklaması. Yazarlar da yazı sayısına göre sıralanır.
alter table public.articles add column cover_alt text not null default '' check (char_length(cover_alt) <= 500);

create or replace function public.public_site() returns json
language sql stable security invoker set search_path = '' as $$
  select json_build_object(
    'site', (select json_build_object('title', s.title, 'tagline', s.tagline, 'url', s.url, 'categories', s.categories,
      'authors', coalesce((select json_object_agg(a.id, json_build_object('name', a.name, 'role', a.role, 'color', a.color, 'bio', a.bio, 'photo', a.photo) order by a.yazi desc, a.name)
        from (select u.*, (select count(*) from public.articles x where x.author = u.id and x.status = 'published') as yazi
          from (select id, name, role, color, bio, photo from public.authors) u) a where a.yazi > 0), '{}'::json))
      from public.settings s),
    'articles', coalesce((select json_agg(json_build_object('slug', r.slug, 'title', r.title, 'dek', r.dek, 'cat', r.cat, 'author', r.author, 'date', r.date,
        'minutes', r.minutes, 'engine', r.engine, 'cover', r.cover, 'coverAlt', r.cover_alt, 'status', r.status, 'featured', r.featured, 'sample', r.sample) order by r.date desc, r.created_at desc)
      from public.articles r where r.status = 'published'), '[]'::json))
$$;
