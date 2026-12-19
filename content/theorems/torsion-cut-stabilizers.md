---
name: Point stabilizers at a cut under a torsion group
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, has-cut-point, ~has-isolated-point]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.CutStabilizers.of_torsion
---
## Statement

Suppose $X$ has [a cut point](../properties/has-cut-point.md) and
[no isolated points](../properties/has-isolated-point.md).
If its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md), then
$X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $p$ be a cut point. If every homeomorphism fixes $p$, the
[fixed cut point theorem](fixed-cut-point-stabilizers.md) applies.
Otherwise choose a homeomorphism $g$ moving $p$. Write
$X\setminus\{p\}=A\cup B$ as a separation with $g(p)\in B$.
By torsion, [the orbit of $p$ misses $A$](cut-point-space-torsion-implies-not-finitely-many-orbits.md).
For every homeomorphism $h$ moving $p$, both $h(p)$ and $h^{-1}(p)$
therefore lie in $B$. The connected set $h[A\cup\{p\}]$ misses $p$
and meets $B$, so $h[A]$ misses $A$.

Suppose $x$ has trivial stabilizer. Since stabilizers of points in
the same orbit are conjugate, we may replace $x$ by $g(x)$ if needed
to ensure $x\notin A$. Whenever $y,h(y)\in A$, the preceding argument
shows that $h$ fixes $p$. The [patching argument](fixed-cut-point-stabilizers.md)
for this $h$ then gives $h(y)=y$. Thus the nonempty open set $A$
meets each orbit at most once, forcing an isolated point as before.
$\blacksquare$
