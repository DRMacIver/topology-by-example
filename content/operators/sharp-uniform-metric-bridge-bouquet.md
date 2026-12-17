---
name: Sharp uniform metric bridge bouquet
arity: 1
lean: TopologyByExample.MetricBridge.SharpUniformPlain {arg1}
notation: 'M_{u}^{\sharp}({arg1})'
phrase: the sharp uniform metric bridge bouquet over {arg1}
---
## Definition

Start from the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). Choose a distinguished apex $p_0$. Take a copy of the model for each $x\in X$, identifying its distinguished apex with $x$, and identify all copies of each remaining apex $q$ (keeping one point per remaining apex even if $X$ is empty). Topologise the union so that each copy is continuous, basic neighbourhoods of $x\in X$ have the form $\{x'\in V\}\cup (V\times (U\setminus P))$ for open $U\ni p_0$ and $V\ni x$, and basic neighbourhoods of each shared apex $q\ne p_0$ are uniform tubes $\{q\}\cup (X\times (U\setminus P))$ for open $U\ni q$, where $P$ is the set of apexes.
