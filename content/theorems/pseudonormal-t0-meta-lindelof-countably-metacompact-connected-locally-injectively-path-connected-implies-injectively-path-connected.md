---
name: Local injective path connectedness in connected pseudonormal countably metacompact meta-Lindelöf T₀ spaces
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, pseudonormal, locally-injectively-path-connected, connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.MinimalSeparation.paths_meta
---
## Statement

Every [connected](../properties/connected.md)
[pseudonormal](../properties/pseudonormal.md) [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [T₀](../properties/t0.md) space
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point $x$ [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
$y$. Indeed, countable metacompactness makes $\overline{\{x\}}$ countably
compact, the meta-Lindelöf property makes it compact, and the T₀ condition
then gives a closed point in it.

The [splicing proof for pseudonormal submetacompact T₀ spaces](pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
uses submetacompactness and the T₀ condition only to obtain such a closed
point in each point closure. Pseudonormality then separates points with
disjoint closures by open neighbourhoods with disjoint closures. The same
splicing argument applies here. $\blacksquare$
