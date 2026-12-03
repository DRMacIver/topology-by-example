---
name: Small subsets witnessing closure
kind: general
status: lean
lean: TopologyByExample.CardinalFunctions.exists_small_closure_witness
references:
  - {source: juhasz-1980-cardinal, locator: '§1, character and tightness; §2', note: 'The local-base proof is given directly.'}
---
## Statement

Let $X$ be a topological space, let $S \subseteq X$, and let $x \in \overline{S}$. If $\kappa$ is an infinite cardinal and the [local character](local-character-bases.md) satisfies $\chi(x, X) \le \kappa$, then there exists a subset $A \subseteq S$ with $|A| \le \kappa$ and $x \in \overline{A}$.

## Proof

Because $\chi(x, X) \le \kappa$ and any local base at $x$ is nonempty, we can index a local base at $x$ (with repetitions if necessary) as $(U_i)_{i < \kappa}$. Since $x \in \overline{S}$, each $U_i$ meets $S$; choose a point $a_i \in S \cap U_i$ for every $i < \kappa$, and put $A = \{a_i : i < \kappa\}$. Then $A \subseteq S$ and $|A| \le \kappa$. Every neighbourhood of $x$ contains some $U_i$ and therefore contains $a_i \in A$, so $x \in \overline{A}$. $\blacksquare$
