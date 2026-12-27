---
name: 'Images of second countable spaces'
order: 11
when: [countable]
status: lean
lean: TopologyByExample.InitialRows.image_countable
---
## Statement

If $D$ is countable and $Y$ is second countable, then every continuous
$f:Y\to X(L,D)$ has countable image.

## Proof

Let $H=\{\ell(f(y)):y\in Y\}$. For each $a\in H$ which is not the
greatest member, let $b(a)$ be the least member of $H$ greater than
$a$. Choose $y_a$ whose image has length $b(a)$.

The set of prefixes of length greater than $a$ is open, since it is
the union of the two one-position windows testing $a$. From a fixed
countable basis of $Y$ choose $B_a$ containing $y_a$ whose image lies
in this open set. For $a<c$ one has $b(a)\le c$, so $y_a\notin B_c$.
All chosen basic sets are distinct. Thus $H$ is countable, allowing
for at most one greatest element.

At each attained length there are at most countably many prefixes,
one from each row in $D$. Hence the image is countable. $\blacksquare$
