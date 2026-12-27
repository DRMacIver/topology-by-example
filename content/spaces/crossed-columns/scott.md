---
value: true
status: lean
lean: instance
---
The topology is Scott by definition, and the order is the
[specialisation order](t0.md).

In fact this order is [directed complete](../../glossary/dcpo.md).
A directed set containing a column top has that top as its greatest
element. Otherwise it lies in a single column, since points from two
different columns can have only tops as common upper bounds. For a
nonempty directed set in column $p$, take its supremum within the
column. This is also its supremum in the whole space. Indeed, if a top
$M_r$ in another column bounds the set, then $p$ is a parent of $r$
and the levels in the set are bounded by $c(r)$. Their supremum still
satisfies this bound.

In particular, every open set containing $M_p$ contains some $(p,a)$
with $a<\Omega$, since these points form a directed set with supremum
$M_p$. $\blacksquare$
