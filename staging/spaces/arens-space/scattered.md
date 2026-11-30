---
value: true
status: lean
lean: TopologyByExample.ArensSpace.scatteredSpace
---
We show that every nonempty set $A \subseteq X$ has a point $a$ with a
neighbourhood meeting $A$ only in $a$.

- If $A$ contains some $x_{m,n}$, take $a = x_{m,n}$ with the neighbourhood
  $\{x_{m,n}\}$.
- Otherwise, if $A$ contains some $y_m$, take $a = y_m$ with the neighbourhood
  $C_m$, which is open and meets $A$ only in $y_m$, since $A$ contains no point
  $x_{m,n}$.
- Otherwise $A = \{z\}$, and $a = z$ with the neighbourhood $X$ will do.

$\blacksquare$
