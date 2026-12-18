---
name: '$k_1$-spaces with a σ-locally finite network have countable tightness'
kind: implication
hypotheses: [k1-space, sigma-locally-finite-network]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.countablyTight_of_compactlyCoherent_network
---
## Statement

Every [$k_1$-space](../properties/k1-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Let $A \subseteq X$ and put
$$B = \bigcup\{\overline C : C \subseteq A,\ C \text{ countable}\}.$$
Since $A \subseteq B \subseteq \overline A$, it suffices to prove that $B$ is
closed. It is enough to check this on each compact subspace $K$.

The traces of the network on $K$ form a network with locally finite layers.
Thus [$K$ has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md),
so it is [hereditarily separable](countable-network-implies-hereditarily-separable.md).
Choose a countable dense subset $D$ of $B \cap K$. For each $d \in D$,
choose a countable $C_d \subseteq A$ with $d \in \overline{C_d}$.
Then $C = \bigcup_{d \in D} C_d$ is countable and $D \subseteq \overline C
\subseteq B$. Hence the closure of $D$ in $K$ is contained in $B \cap K$.
This proves that $B \cap K$ is closed in $K$. $\blacksquare$
