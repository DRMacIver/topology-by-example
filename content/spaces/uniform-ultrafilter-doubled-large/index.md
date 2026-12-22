---
name: Large uniform ultrafilter doubled Cantor space
construction: base
lean:
  type: TopologyByExample.UniformUltrafilterDoubledLarge.Space
  module: TopologyByExample.Spaces.UniformUltrafilterDoubledLarge
---
## Definition

Let $K$ be a discrete set of cardinality strictly greater than both $2^{\mathfrak{c}}$ and $|\omega_1 \times \mathbb{N}|$, and let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space. Equip the disjoint union
$$
X = (\omega_1 \times \mathbb{N}) \sqcup (K \times C)_{\mathrm{base}} \sqcup (K \times C)_{\mathrm{dup}}
$$
with the topology in which a set $U \subseteq X$ is open if and only if:

- whenever $U$ meets the core $\omega_1 \times \mathbb{N}$, its trace on the core belongs to a fixed countably incomplete uniform ultrafilter $\mathcal{F}$ on $\omega_1 \times \mathbb{N}$;
- its trace on $(K \times C)_{\mathrm{base}}$ is open in the product topology on $K \times C$;
- for every $p \in K \times C$ with $\mathrm{dup}(p) \in U$, there is an open neighbourhood $W$ of $p$ in $K \times C$ such that $\mathrm{dup}(W) \subseteq U$, $\mathrm{base}(W \setminus \{p\}) \subseteq U$, and the core trace of $U$ lies in $\mathcal{F}$.

## Description

The space is [biconnected](biconnected.md) and has [no countable dispersion set](has-countable-dispersion-set.md). Its [cardinality exceeds $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), it does [not satisfy the countable chain condition](countable-chain-condition.md), and it is [not metacompact](metacompact.md).
