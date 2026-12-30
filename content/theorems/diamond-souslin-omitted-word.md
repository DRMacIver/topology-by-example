---
name: A family of binary Souslin trees with one forbidden word
kind: general
concerns: {properties: [countable-chain-condition, lindelof-square]}
status: lean
lean: TopologyByExample.ProjectivePowers.exists_family
---
## Statement

Assume [diamond](../axioms/diamond.md) and let $I$ be any
finite index set with $|I|\ge2$. There exists a family of
binary projections $e_i:\mathbb Z\to2$ of a
[tree reflecting finite tuples](diamond-reflection-for-finite-tree-tuples.md)
such that the all-zero word is omitted by
$$
k\longmapsto(e_i(k))_{i\in I}.
$$
At the same time the values on every proper subset of $I$ can
be prescribed freely. There is also a joint schedule assigning
one node name per index at each height so that each tuple of
names recurs cofinally often.

## The associated spaces

For each $i\in I$, let $p_i(u)$ be the projected node of the
row named by $u$. Form the [marker space](souslin-colours-realization.md)
$X_i$ of that binary tree with one colour. At coordinate $\xi$
use the marker $p_i(m_i(\xi))$, where $m_i(\xi)$ is the name
from the joint schedule. Thus $b_x(\xi)$ is the original
letter below the height of $x$ and otherwise records whether
$x$ is marked at $\xi$.

Write $X_I=\bigsqcup_{i\in I}X_i$. The lower powers of this
sum will be [Lindelöf](souslin-omitted-word-lower-powers.md),
and the power indexed by $I$ will
[fail to be Lindelöf](souslin-omitted-word-missing-power.md).
For a related choice of permitted words, see the
[Souslin parity sum](../spaces/souslin-parity-sum/index.md).

## Proof

Map the integers onto the finite set of binary words containing
a one. Any prescription on a proper subset of $I$ extends by
putting a one in a missing position. In particular each
projection takes both values. The projected trees are therefore
[binary Souslin trees reflecting pairs](diamond-binary-tree-reflecting-pairs.md).
The set of tuples of names has cardinality $\aleph_1$, so
partition $\omega_1$ into that many unbounded sets and assign
one tuple to each set. $\blacksquare$
