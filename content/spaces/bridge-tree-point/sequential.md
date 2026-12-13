---
value: false
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_sequential
---
## Proof

In the bridge attached to a point of the starting space, $\{p\}\times P$ is a closed
copy of $P$. Indeed the bridge embeds as a closed subspace. The attaching map
identifies no two of its points, and every closed subset of that bridge has closed
image. Its trace on the starting space is at most a singleton, and its preimage
in any other bridge lies in $\{e\}\cup\{r_n:n\in\mathbb N\}$, all of whose subsets
are closed. Here we only need the starting space to be nonempty and $T_1$.

The natural numbers are dense in $P$, yet no sequence of them converges to
$\infty$. Such a sequence would eventually avoid each singleton and so have
an injective subsequence. The even and odd terms of that subsequence have
disjoint ranges. The ultrafilter contains the complement of at least one range,
contradicting convergence. Thus $\mathbb N$ is sequentially closed in $P$ without
being closed. Sequentiality passes to closed subspaces, proving the claim. $\blacksquare$
