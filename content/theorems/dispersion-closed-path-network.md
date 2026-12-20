---
name: A countable network of closed path connected sets from contractibility and countable dispersion
kind: general
concerns: {properties: [regular, t2, second-countable, contractible, has-countable-dispersion-set, countable-network, path-connected]}
status: lean
lean: TopologyByExample.DendriteTheory.exists_closed_path_network
---
## Statement

Let $X$ be [regular](../properties/regular.md),
[Hausdorff](../properties/t2.md),
[second countable](../properties/second-countable.md) and
[contractible](../properties/contractible.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then it has a [countable network](../properties/countable-network.md)
of closed path connected sets. Thus for every $x$ and every neighbourhood
$U$ of $x$, some member $C$ of the network satisfies $x\in C\subseteq U$.

## Proof

The singleton case is immediate. Otherwise take a countable open base.
For each basic $V$, take the path components of $\overline V$ which
meet $V$. There are [at most countably many](dispersion-path-components-interior.md)
since $V$ lies in the interior of $\overline V$ and $X$ is path connected.
There is no circle, since an embedded circle
[cannot contract](dispersion-circle-essential.md) in $X$.
Hence [each component chosen is closed](no-circle-closed-path-components.md).

For $x$ and $U$ as above, regularity gives a basic $V$ with
$x\in V\subseteq\overline V\subseteq U$. Take the path component
of $x$ in $\overline V$. $\blacksquare$
