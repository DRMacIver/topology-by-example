---
name: 'Countable dense homogeneity of locally countable Baire spaces'
kind: implication
hypotheses: [baire, locally-countable, t-d, separable, countable-dense-homogeneous]
conclusion: discrete
status: lean
lean: TopologyByExample.IsolatedSequences.discrete_baire
---
## Statement

Every separable locally countable [$T_D$](../properties/t-d.md)
Baire space that is countable dense homogeneous is discrete.

## Proof

Each nonempty open set contains a nonempty countable open set.
By the Baire property some singleton there has closure with
nonempty interior. The point itself lies in that interior,
since every open set meeting its closure contains it. The
singleton is relatively open in its closure by $T_D$, so it is
open in the space.

Thus the isolated points form a dense set $D$. They belong to
every dense set, so $D$ is countable by separability. A
homeomorphism taking $D$ onto $D\cup\{x\}$ must preserve isolation,
so every $x$ is isolated. $\blacksquare$
