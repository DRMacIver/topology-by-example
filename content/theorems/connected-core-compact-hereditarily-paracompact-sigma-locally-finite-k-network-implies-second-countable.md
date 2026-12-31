---
name: Connected core-compact hereditarily paracompact spaces with a σ-locally finite k-network are second countable
kind: implication
hypotheses:
  - connected
  - core-compact
  - hereditarily-paracompact
  - sigma-locally-finite-k-network
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_conn_coreCompact_heredPara_sigmaLFKNet
---
## Statement

Every [connected](../properties/connected.md), [core-compact](../properties/core-compact.md), [hereditarily paracompact](../properties/hereditarily-paracompact.md) space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) is [second countable](../properties/second-countable.md).

## Proof

Every [hereditarily paracompact space is paracompact](hereditarily-paracompact-implies-paracompact.md), and every [paracompact space is para-Lindelöf](paracompact-implies-para-lindelof.md). Since $X$ is connected, core-compact, and para-Lindelöf, $X$ is [Lindelöf](connected-core-compact-para-lindelof-implies-lindelof.md). In a Lindelöf space, every locally finite family of nonempty sets is countable, so each layer of the σ-locally finite $k$-network is countable (it can also contain $\emptyset$ at most once), reducing the $k$-network to a countable $k$-network $\mathcal{N}$.

Moreover, every [core-compact hereditarily paracompact space is locally compact](core-compact-hereditarily-paracompact-implies-locally-compact.md). Let $\mathcal{M}$ be the countable collection of all finite unions of elements of $\mathcal{N}$, and let $\mathcal{B} = \{\operatorname{int}(A) : A \in \mathcal{M}\}$. Then $\mathcal{B}$ is countable and consists of open sets. Given any open set $U$ and $x \in U$, local compactness supplies a compact neighbourhood $K$ of $x$ with $K \subseteq U$. Since $\mathcal{N}$ is a $k$-network, some finite union $A \in \mathcal{M}$ satisfies $K \subseteq A \subseteq U$. Then $x \in \operatorname{int}(K) \subseteq \operatorname{int}(A) \subseteq U$. Thus $\mathcal{B}$ is a countable basis for $X$, so $X$ is second countable. $\blacksquare$
