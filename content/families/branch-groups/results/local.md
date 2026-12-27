---
name: 'Local bases, weight and π-weight'
order: 6
status: lean
lean: TopologyByExample.ThinBranch.local_sizes
---
## Statement

Let $\lambda$ be the least size of a family of countable sets of
nodes cofinal under inclusion. Then $\lambda\ge |I|$, and if $B$
is thin also $\lambda\ge |B|$. If $|I|=\aleph_1$ then
$\lambda=\aleph_1$.

Every point of $G$ has character and $\pi$-character $\lambda$.
The weight and $\pi$-weight of $G$ are both $\max(\lambda,|B|)$.

## Proof

A cofinal family covers $T$ and so has size at least $|I|$.
Every branch path lies in some member, each of which contains
only countably many such paths from $B$ in the thin case by
[countable traces](traces.md). For $|I|=\aleph_1$ use the
countable initial segments of an enumeration of $T$ in type
$\omega_1$.

Tests on a cofinal family give a local base at any point. Conversely,
choose a nonempty basic open set inside every member of a local
$\pi$-base. Their tests are cofinal. Indeed, inclusion between
nonempty basic sets forces reverse inclusion between their tests,
since one can [flip any single bit](supports.md).

A $\pi$-base gives a local $\pi$-base at each point and bounds
the density by choosing one point in each member. These observations
give the lower bound by the [density formula](sizes.md). Joining
the local bases over all points gives the upper bound by the
[cardinality formula](sizes.md). $\blacksquare$
