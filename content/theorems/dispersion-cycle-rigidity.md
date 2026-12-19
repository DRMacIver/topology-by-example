---
name: Rigidity of a dispersion cycle
kind: transfer
operator: dispersion-cycle
clauses:
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~arg1.rigid, arg1.subsingleton, result.rigid]
  - [~arg1.completely-metrizable, ~arg1.has-dispersion-point, ~result.rigid, arg1.subsingleton, arg1.rigid]
status: lean
lean: TopologyByExample.DispersionCycle.rigid_iff
lean_proof: >-
  ⟨fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.rigid_iff hn).mpr h0),
  fun hc hd h0 ↦ by
    let := hc
    let := hd
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.DispersionCycle.rigid_iff hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate completely metrizable space with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
The [dispersion cycle](../operators/dispersion-cycle.md) is
[rigid](../properties/rigid.md) exactly when $X$ is.

## Proof

A homeomorphism of $X$ fixes $p$ since the complement of any
[other point is connected](dispersion-double-connectedness.md)
and nondegenerate. If $X$ is nonrigid, $c=p$, so a nonidentity
homeomorphism on the third copy extends by the identity on the cycle.

Suppose $X$ is rigid. We first show that a connected set $S$ missing
$L(p)$ meets $L$ in at most finitely many points. If $S$ lies in $L$,
it is a singleton or empty. Otherwise let $A=R\cup T$. The trace of
$S$ on $L(U)$ together with $L(a)$ is connected. Indeed, if the trace
with $L(a)$ adjoined had a separation, the part missing $L(a)$ would
be clopen in $S$. To see this, cover the space punctured at $L(p)$
by the three relatively closed pieces $L(U),L(V),A$. The part is
clopen on the first trace and misses the other two. This contradicts
connectedness since $S$ meets $A$. Total disconnectedness now leaves
only $L(a)$. The same argument on $L(V)$ leaves only $L(b)$.

This proves the assertion for $L$, and likewise for $R$. For $T$
use the entire puncture as one piece with the sole site $T(c)$.
It follows that $D=\{L(p),R(p),T(p)\}$ is a dispersion set, since
a connected set missing $D$ is finite. Every finite dispersion set
contains $D$. Indeed, deleting any finite set away from $p$ in
$X$ leaves it connected, by successively deleting one point while
$p$ remains a dispersion point. The remainder is infinite.

Thus a homeomorphism permutes $D$. It also permutes the three copies.
The image of a copy meets $D$ in one point, so it lies in the
corresponding copy apart from finitely many points. Such exceptions
would form a clopen subset of the image, which is connected. Applying
the same reasoning to the inverse gives equality.

By rigidity of $X$ any permutation of copies must preserve the
labels $x$ in $L(x),R(x),T(x)$. The unique point on all three copies
has distinct labels $a,b,c$. This forces each copy to be preserved
and hence fixed pointwise.
