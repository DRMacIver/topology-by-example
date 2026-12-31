---
name: Bisequential spaces are Fréchet–Urysohn
kind: general
concerns:
  properties: [frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Bisequential.frechet
---
## Statement

A space is **bisequential** if, whenever an ultrafilter $\mathcal U$
converges to a point $x$, there is a decreasing sequence $(B_n)$
of members of $\mathcal U$ such that every neighbourhood of $x$
contains some $B_n$.

Every bisequential space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $x\in\overline A$, then $A$ together with the neighbourhoods of
$x$ has the finite intersection property. Extend this family to an
ultrafilter $\mathcal U$. Apply bisequentiality and choose
$a_n\in A\cap B_n$. These intersections belong to $\mathcal U$,
so are nonempty. Each neighbourhood of $x$ contains some $B_k$,
hence contains $a_n$ for all $n\ge k$. $\blacksquare$
