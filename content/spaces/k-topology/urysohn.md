---
value: true
status: lean
lean: TopologyByExample.KTopology.instT25Space
---
## Proof

Every Euclidean open set is open in the K-topology, so every Euclidean closed set
is closed in the K-topology, and the closure of a set in the K-topology lies in
its Euclidean closure.

Let $x \ne y$, say $x < y$, and let $\varepsilon = (y - x)/3$. The intervals
$(x - \varepsilon, x + \varepsilon)$ and $(y - \varepsilon, y + \varepsilon)$ are
open neighbourhoods of $x$ and $y$ in the K-topology. Their closures in the
K-topology lie in the Euclidean closures $[x - \varepsilon, x + \varepsilon]$ and
$[y - \varepsilon, y + \varepsilon]$, which are disjoint because
$x + \varepsilon < y - \varepsilon$. So $x$ and $y$ have neighbourhoods with
disjoint closures, and the K-topology is [Urysohn](../../properties/urysohn.md).
$\blacksquare$
