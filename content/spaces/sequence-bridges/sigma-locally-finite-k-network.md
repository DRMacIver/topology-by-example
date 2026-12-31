---
value: true
status: lean
lean: instance
---
Take all singletons and all tails $T(s,k)$. Every basic open set is
a finite union of these sets. Given a compact $K$ in an open set $U$,
cover $K$ by basic sets contained in $U$ and pass to a finite subcover.
Writing each chosen set as such a finite union gives the required
finite cover by network members inside $U$.

For each $k\in\mathbb N$ group together all $\{p_{s,k}\}$ and all
$T(s,k)$ as $s$ varies. A basic neighbourhood meets the private
points of at most one column, so it meets at most two members of
each group. Add the singletons of all shared points and vertices to
the group at $k=0$. Every basic neighbourhood meets only finitely
many of these extra singletons, since a finite word has finitely many
suffixes. Hence each group is locally finite. $\blacksquare$
