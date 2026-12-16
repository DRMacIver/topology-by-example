---
name: Ellentuck topology
aliases: ['Ellentuck topology on $[\omega]^\omega$']
cross_ids:
  pi-base: S000223
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.Ellentuck
  module: TopologyByExample.Spaces.General.Bundle07
references:
- source: pi-base
  locator: S000223
- source: plewik-completely-ramsey-1987
  locator: "pp. 127–128 (topology); Proposition 4, p. 132"
forms:
  subject: the Ellentuck space
---
## Definition

The points of the **Ellentuck space** are the infinite subsets of $\mathbb{N}$. For a finite set $s \subseteq \mathbb{N}$ (the *stem*) and an infinite set $A \subseteq \mathbb{N}$ (the *reservoir*), put
$$[s, A] = \{B \subseteq \mathbb{N} : B \text{ is infinite and } s \subseteq B \subseteq A\}.$$
These sets form a base for the topology: every infinite subset $B$ lies in $[\emptyset, B]$, and if $B \in [s_1, A_1] \cap [s_2, A_2]$, then $s_1 \cup s_2$ is finite, $A_1 \cap A_2$ contains $B$ and is therefore infinite, and $B \in [s_1 \cup s_2, A_1 \cap A_2] \subseteq [s_1, A_1] \cap [s_2, A_2]$.

Equivalently, one may require the stem to be an initial segment of each member, using the sets
$$[s, A]_{\mathrm{init}} = \{B \subseteq \mathbb{N} : B \text{ is infinite},\; s \subseteq B \subseteq s \cup A,\text{ and } \forall k \in s,\; \forall m \in B \setminus s,\; k < m\}$$
for finite $s \subseteq \mathbb{N}$ and infinite $A \subseteq \mathbb{N}$. Every set $[s, A]_{\mathrm{init}}$ equals $[s, s \cup \{m \in A : \forall k \in s,\; k < m\}]$. Conversely, if $B \in [s, A]$, let $t = \{n \in B : \exists k \in s,\; n \le k\}$ and $A' = \{m \in A : \forall k \in s,\; k < m\}$; then $B \in [t, A']_{\mathrm{init}} \subseteq [s, A]$.

## Description

The Ellentuck space is [first countable](first-countable.md), [T₁](t1.md), [zero-dimensional](zero-dimensional.md), and [Baire](baire.md), with [no isolated points](has-isolated-point.md) and [cardinality continuum](cardinality-c.md). It [fails the countable chain condition](countable-chain-condition.md), [does not have countable extent](countable-extent.md), and is [not normal](normal.md), [not countably paracompact](countably-paracompact.md), [not metacompact](metacompact.md), [not weakly locally compact](weakly-locally-compact.md), and [not pseudocompact](pseudocompact.md). It is [not countably metacompact](countably-metacompact.md), and neither is [van Douwen's space $\Omega$](results/van-douwen-omega-not-countably-metacompact.md).
