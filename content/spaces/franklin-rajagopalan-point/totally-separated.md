---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.instTotallySeparatedSpace
---
Let $x \ne y$ be points of $Z$. It suffices to find a set $W$, open and closed,
containing exactly one of them; then $W$ and $Z \setminus W$ are disjoint open sets
covering $Z$. By the result that
[the sets $D_\alpha$ are open and closed](results/clopen-sets.md), and the remark after it on singletons of natural numbers,
the following sets will do, after exchanging the roles of $x$ and $y$ if necessary.

- If $x$ is a natural number, let $W = \{x\}$.
- If $x$ is an index and $y = \infty$, let $W = D_x$, which contains $x$ and not
  $\infty$.
- If $x$ and $y$ are indices with $x < y$, let $W = D_x$, which contains $x$ and no
  index above $x$.

These cases cover every pair, since at most one of the two points is $\infty$.
$\blacksquare$
