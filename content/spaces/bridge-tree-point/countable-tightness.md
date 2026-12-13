---
value: true
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.tight_of_first
---
## Proof

The bridge is countably tight. In any subset take a countable dense subset
of its trace on each second-countable row and include $e$ if present.
The union is countable and dense in the given subset.

More generally, let the starting space be countably tight, as a singleton is.
For $A$ in the tree let $D$ be the union of the closures of its countable subsets.
Under each defining map $f$ the set $f^{-1}(D)$ is closed. Indeed, any point of its
closure lies in the closure of a countable subset $T$ of $f^{-1}(D)$.
For each $t\in T$ choose a countable $C_t\subseteq A$ with $f(t)\in\overline{C_t}$.
By continuity the image of the point belongs to the closure of the countable
union of the $C_t$, hence belongs to $D$. The final topology now makes $D$ closed,
so $D=\overline A$. $\blacksquare$
