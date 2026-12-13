---
value: false
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.meagre
lean_proof: "fun h => h TopologyByExample.BiconnectedBridgeTree.meagre"
---
## Proof

Give the initial vertices depth zero and each new child depth one more than its parent.
The vertices of depth at most $n$ form a closed set. They include the entire starting
space, and their preimage in each bridge is either the whole bridge or a subset of
$\{e\}\cup\{r_j:j\in\mathbb N\}$, whose subsets are all closed.

Every open set containing a vertex $w$ also contains a child of $w$. Its preimage
in the bridge attached there contains $e$, hence contains $(p,j)$ for a set of
indices in $\mathcal U$. Iteration gives vertices of arbitrarily large depth.
Thus the closed sets above have empty interior and their countable union is the tree. $\blacksquare$
