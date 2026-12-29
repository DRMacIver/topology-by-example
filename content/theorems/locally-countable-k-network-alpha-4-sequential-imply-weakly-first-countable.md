---
name: 'Weak bases from local countable $k$-networks and $\alpha_4$'
kind: implication
hypotheses: [locally-countable-k-network, alpha-4, sequential]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.weak
lean_proof: "@TopologyByExample.LocallyCountableKNetwork.weak X t h1 h2 h3"
---
## Statement

Every [sequential](../properties/sequential.md)
[$\alpha_4$](../properties/alpha-4.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [weakly first countable](../properties/weakly-first-countable.md).

## Proof

For each $x$ choose a neighbourhood $S$ with a countable $k$-network.
As in the [local $\alpha_1$ argument](locally-countable-k-network-alpha-4-imply-alpha-1.md),
$S$ has $\alpha_4$ and a σ-locally finite $k$-network. The
[construction for such networks](alpha-4-sigma-locally-finite-k-network-sequential-implies-weakly-first-countable.md)
gives decreasing sets $B_n(x)$ in $S$ containing $x$. Every neighbourhood
of $x$ in $S$ contains some $B_n(x)$, and every sequence in $S$ converging
to $x$ meets each $B_n(x)$. These properties of the sets precede the use
of sequentiality in that argument.

Every open set in the whole space therefore contains some $B_n(x)$ at
each of its points. Conversely, suppose $U$ satisfies this condition.
If a sequence outside $U$ converged to $x\in U$, its tail in $S$ would
meet a $B_n(x)$ contained in $U$. Thus the complement of $U$ is
sequentially closed and hence closed. This proves the weak base
criterion. $\blacksquare$
