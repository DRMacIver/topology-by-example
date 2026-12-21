---
name: 'Under $\mathsf{MA}(\aleph_1)$, compact Hausdorff ccc radial spaces are separable'
kind: implication
hypotheses: [compact, t2, radial, countable-chain-condition]
conclusion: separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_radial_separable
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[radial](../properties/radial.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [separable](../properties/separable.md).

## Proof

Suppose $X$ is nonseparable. As in the
[countably tight case](ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable.md),
take a nonempty open set $O$ containing no nonempty separable open set.
We first find a continuous map $f$ from $X$ into a countable product of
real lines such that every fibre has empty interior in $O$.

Otherwise at each $\alpha<\omega_1$ there is a nonempty open
$W_\alpha\subseteq O$ on which all earlier functions are constant.
Take a continuous real function $g_\alpha$ on $X$ separating two points
of $W_\alpha$ by the values $0$ and $1$. Let $L_\alpha,R_\alpha$ be
the parts of $W_\alpha$ where $g_\alpha$ is respectively below and above
$1/2$. By the precalibre consequence of Martin’s axiom, uncountably many
$L_\alpha$ have the finite intersection property. Two corresponding
$R_\alpha,R_\beta$ meet by ccc, say $\alpha<\beta$. Then $W_\beta$
meets both $L_\alpha$ and $R_\alpha$, contradicting constancy of $g_\alpha$.

In the sampling construction of the countably tight case, take $E_\alpha$
outside all fibres meeting earlier samples. This is possible by the Baire
theorem in the locally compact Hausdorff space $O$, since only countably
many closed nowhere dense sets are forbidden. Thus $D=\bigcup_\alpha E_\alpha$
meets each fibre in a countable set. The same filter argument gives
$z\in\overline D$ outside the closure of every countable subset of $D$.

In particular $z$ is in the closure of $D\setminus f^{-1}\{f(z)\}$.
By radiality some well-ordered net in this set tends to $z$. For each
member of a countable neighbourhood base at $f(z)$ take an index after
which the image lies in that neighbourhood. These indices have no common
upper bound, since the image omits $f(z)$. They give a countable cofinal
subset of the net, a contradiction. $\blacksquare$
