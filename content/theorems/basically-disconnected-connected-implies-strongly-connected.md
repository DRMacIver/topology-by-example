---
name: Connected basically disconnected spaces are strongly connected
kind: implication
hypotheses:
- basically-disconnected
- connected
conclusion: strongly-connected
status: lean
lean: TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected
---
## Statement

Every [connected](../properties/connected.md)
[basically disconnected](../properties/basically-disconnected.md) space is
[strongly connected](../properties/strongly-connected.md): every continuous real function on it is
constant.

## Proof

Suppose $f : X \to \mathbb{R}$ is continuous with $f(x) < f(y)$, and put $a = \tfrac12(f(x)+f(y))$. The set
$U = \{f > a\}$ is the cozero set of the function $\max(f - a, 0)$, and it contains $y$. Since $X$ is
basically disconnected, $\overline{U}$ is open, and it is closed, so it is clopen and nonempty. As $X$ is
connected, $\overline{U} = X$. But $U \subseteq \{f \ge a\}$ and this set is closed, so
$\overline U \subseteq \{f \ge a\}$, which does not contain $x$. This contradiction shows that $f$ is
constant. $\blacksquare$
