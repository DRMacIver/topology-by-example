---
name: Hausdorff summands of semiregular wedges
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~result.semiregular, arg1.semiregular]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.t2, ~result.semiregular, arg2.semiregular]
status: lean
lean: TopologyByExample.ClosedPointWedge.semiregularSpace_left
lean_proof: "⟨fun hX hY h k ↦ by let := hX; let := hY; let := h; let := k; exact TopologyByExample.ClosedPointWedge.semiregularSpace_left (Y := Y), fun hX hY h k ↦ by let := hX; let := hY; let := h; let := k; exact TopologyByExample.ClosedPointWedge.semiregularSpace_right (X := X)⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md), and suppose that their
[closed-point wedge sum](../operators/wedge.md) $X\vee Y$ is
[semiregular](../properties/semiregular.md). If $X$ is [Hausdorff](../properties/t2.md), then $X$ is
semiregular. Likewise, if $Y$ is Hausdorff, then $Y$ is semiregular.

## Proof

By symmetry it is enough to treat $X$. Write $g$ for the glued point. Let $U$ be a regular open subset
of $X\vee Y$ such that either $g\in U$ or $g$ is not in the closure of $U\cap X$ in $X$. We claim that
$U\cap X$ is regular open in $X$. Let $O$ be the interior in $X$ of the closure of $U\cap X$ in $X$, and
let $x\in O$. If $x\neq g$, then $O\setminus\{g\}$ is an open subset of $X\vee Y$ containing $x$ and
contained in $\overline U$, so $x$ belongs to the interior of $\overline U$, which is $U$. If $x=g$, then
$g$ is in the closure of $U\cap X$, so $g\in U$ by hypothesis. Hence $O\subseteq U\cap X$, and the
reverse inclusion holds because $U\cap X$ is open.

Now let $G$ be an open subset of $X$ and $x\in G$. If $x=g$, then $G\cup Y$ is open in $X\vee Y$, so there
is a regular open $U$ with $g\in U\subseteq G\cup Y$. The set $U\cap X$ is regular open in $X$ and
$g\in U\cap X\subseteq G$. If $x\neq g$, choose disjoint open subsets $P\ni x$ and $Q\ni g$ of $X$. The set
$G\cap P$ is open in $X\vee Y$, as it misses $g$, so there is a regular open $U$ with
$x\in U\subseteq G\cap P$. The neighbourhood $Q$ of $g$ misses $U$, so $g$ is not in the closure of
$U\cap X$, and $U\cap X$ is regular open in $X$. Thus the regular open subsets of $X$ form a base.
$\blacksquare$
