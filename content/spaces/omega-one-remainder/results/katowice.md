---
name: The Katowice problem
status: lean
lean: TopologyByExample.omegaOneRemainder_not_homeomorphic
references:
- source: rodrigues-katowice
  locator: Sections 1–4
---
## Statement

The spaces $\omega_1^*$ and $\mathbb N^*$ are not homeomorphic.

## Proof

A homeomorphism would identify the two orders of clopen sets by inverse image. For either underlying set $D$, each clopen set is $A^*$ for some $A\subseteq D$. Indeed, compactness reduces a cover by basic clopen subsets to a finite union. Moreover, $A^*\subseteq B^*$ precisely when $A\setminus B$ is finite, since any infinite difference supports a free ultrafilter.

The Katowice theorem for powersets modulo finite sets says that an order isomorphism between two such quotients on infinite sets forces the underlying sets to have the same cardinality. Here the cardinalities are $\aleph_1$ and $\aleph_0$.
