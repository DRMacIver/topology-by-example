---
name: 'If $\mathsf{MA}(\aleph_1)$, every uncountable set of nonisolated points in a Hausdorff space has an uncountable nowhere dense subset'
kind: general
concerns:
  properties: [t2, countable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.small_part
references:
- source: kunen-1976-luzin-spaces
  locator: 'Theorem 0.0, p. 191'
  note: 'Under $\mathsf{MA}+\neg\mathrm{CH}$, a Hausdorff space with countably many isolated points contains no Luzin set.'
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every uncountable set of nonisolated points of a
[Hausdorff](../properties/t2.md) space $X$ contains an uncountable
subset [nowhere dense](../glossary/meagre-and-nowhere-dense.md) in $X$.

## Proof

Choose a subspace $Y$ of size $\aleph_1$ inside the given set.
Suppose every subset of $Y$ nowhere dense in $X$ is countable.
Every discrete subset of $Y$ is discrete in $X$ and consists of
nonisolated points, so it is
[nowhere dense in $X$](t-d-discrete-nonisolated-nowhere-dense.md).
Thus $Y$ has countable spread and hence the
[countable chain condition](countable-spread-implies-countable-chain-condition.md).

By the [size $\aleph_1$ case](martin-aleph-one-ccc-nowhere-dense.md),
some uncountable subset of $Y$ is nowhere dense in $Y$.
It is then nowhere dense in $X$ as well. Indeed, any nonempty
ambient open set in its closure would meet $Y$ in a nonempty
relatively open subset of the relative closure. This contradicts
our supposition. $\blacksquare$
