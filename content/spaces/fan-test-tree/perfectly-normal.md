---
value: true
status: lean
lean: instance
---
## Proof

The [cover refinement](paracompact.md) gives normality by applying
it to the complements of two disjoint closed sets. With indices zero
and one, the open sets where $1\in L$ and where $H\subseteq\{0\}$
are disjoint neighbourhoods of the respective closed sets.

Given a closed set $F$, express its inverse image in each fan as
$\bigcap_j V_j$ with $V_j$ open. At step $k$ retain precisely the
apexes and children in $F$. For the other points of a fan at term $n$
retain all if $k<n$, and those in $V_{k-n}$ otherwise. This gives
an open set, since on a fan we may have to remove only the closed
singleton $q$ from the indicated open set, and all sufficiently late
feet are retained. Intersecting over $k$ gives $F$. $\blacksquare$
