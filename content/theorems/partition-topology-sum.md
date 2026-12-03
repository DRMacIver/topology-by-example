---
name: A partition topology is the sum of its indiscrete blocks
kind: general
status: lean
lean: TopologyByExample.PartitionTopology.blockHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Examples 5–7, pp. 43–44'}
---
## Statement

Let $f : X \to J$ be a map of sets, and give $X$ the topology whose open sets are the unions of fibres of $f$ (the topology induced by $f$ from the discrete topology on $J$). Then $X$ is homeomorphic to the disjoint sum
$$\bigsqcup_{i \in J} f^{-1}(\{i\}),$$
where each fibre carries the indiscrete topology.

## Proof

Map each $x \in X$ to the point $x$ in the summand $f^{-1}(\{f(x)\})$. This is a bijection between $X$ and $\bigsqcup_{i \in J} f^{-1}(\{i\})$. A subset of the disjoint sum is open if and only if its intersection with each summand $f^{-1}(\{i\})$ is open in the indiscrete topology on $f^{-1}(\{i\})$, that is, either empty or all of $f^{-1}(\{i\})$. Under the bijection, this is precisely the condition that the corresponding subset of $X$ be a union of full fibres of $f$. Thus the bijection preserves open sets in both directions and is a homeomorphism. $\blacksquare$

Empty fibres contribute empty summands and may be omitted. Every partition topology induced by an equivalence relation $\sim$ on $X$ has this form, taking $f : X \to X/{\sim}$ to be the quotient map sending each point to its equivalence class.
