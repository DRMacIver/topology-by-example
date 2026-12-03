---
value: true
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.stronglyConnectedSpace
references:
  - {source: steen-seebach-2e, locator: 'Example 92, item 5'}
---
Let $f : X \to \mathbb{R}$ be continuous, and let $x, y \in X$. Set $i = \Gamma(x, y)$. Composing $f$ with the continuous map $q_i : T_i \to X$ gives a continuous real-valued function $f \circ q_i$ on $T_i$. Since every continuous real-valued function on the Tychonoff corkscrew [takes the same value at both ends](../tychonoff-corkscrew/results/ideal-values.md), we obtain $f(x) = f(q_i(a^+)) = f(q_i(a^-)) = f(y)$. Thus $f$ is constant. $\blacksquare$
