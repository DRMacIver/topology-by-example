---
value: true
status: lean
lean: TopologyByExample.BranchingLine.weakly_contractible
---
Let $f$ be a continuous map from a sphere into the branching line.
Its compact image is covered by finitely many
[open branches](results/branches.md). Choose $c$ strictly before
every switch in their finite schedules. If the schedules are all
empty, take $c=0$.

At stage $s\in[0,1]$, move a point $(t,S)$ of the image to
$$
\bigl(u,S\cap(-\infty,u]\bigr),\qquad u=(1-s)t+sc.
$$
On each chosen branch $b_F$ this takes $b_F(t)$ to $b_F(u)$.
Indeed, if $u\le t$ the formula discards precisely the switches after
$u$. If $t<u$, both times are at most $c$, before any switch on the
branch. The formula is continuous on each open chart and hence on
the image times the interval. Composing with $f$ gives a homotopy
to the constant map with value $(c,\varnothing)$. $\blacksquare$
