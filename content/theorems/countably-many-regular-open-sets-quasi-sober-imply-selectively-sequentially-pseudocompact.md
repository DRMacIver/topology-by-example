---
name: A constant subsequence of generic points
kind: implication
hypotheses: [countably-many-regular-open-sets, quasi-sober]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.selectivelySequentiallyPseudocompact_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

The space has a
[finite dense set](countably-many-regular-open-sets-quasi-sober-finite-dense.md)
$D$ of generic points of its irreducible components. Given a sequence
$(U_n)$ of nonempty open sets, choose $x_n\in U_n\cap D$. Some point
of $D$ occurs infinitely often, so $(x_n)$ has a constant convergent
subsequence. $\blacksquare$
