---
name: Prespectral spaces with a countable k-network are second countable
kind: implication
hypotheses:
  - compact-open-basis
  - countable-k-network
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_prespectral_countableKNetwork
---
## Statement

Every [prespectral](../properties/compact-open-basis.md) space with a [countable $k$-network](../properties/countable-k-network.md) is [second countable](../properties/second-countable.md).

## Proof

Let $\mathcal{N}$ be a countable $k$-network for $X$, and let $\mathcal{B}$ be the basis of all compact open subsets of $X$. For any $U \in \mathcal{B}$, because $U$ is both compact and open, the definition of a $k$-network supplies a finite subfamily $\mathcal{F} \subseteq \mathcal{N}$ such that $U \subseteq \bigcup \mathcal{F} \subseteq U$, i.e., $U = \bigcup \mathcal{F}$.

Hence $\mathcal{B}$ is a subset of the family of all finite unions of members of $\mathcal{N}$. Since $\mathcal{N}$ is countable, the family of finite subsets of $\mathcal{N}$ is countable, so its image under finite union is countable. Therefore $\mathcal{B}$ is a countable basis for $X$, and $X$ is second countable. $\blacksquare$
