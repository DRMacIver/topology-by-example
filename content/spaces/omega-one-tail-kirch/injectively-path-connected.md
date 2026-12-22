---
value: false
status: lean
lean: TopologyByExample.OmegaOneTailKirch.not_injectivelyPathConnectedSpace
---
## Proof

The Kirch space $X$ is countable, Hausdorff, connected, locally connected, not Urysohn (hence not completely normal), not locally path connected, and not scattered. Suppose for contradiction that $Y$ is injectively path connected. For any point $x \in X$, take an injective path $\gamma : [0, 1] \to Y$ from $\iota_1(x)$ to $\iota_2(0)$. Because $\iota_1(X)$ is open in $Y$, there exists $\varepsilon > 0$ with $\gamma([0, \varepsilon]) \subseteq \iota_1(X)$, yielding a continuous injection $f : [0, 1] \to X$ with $f(0) = x$. This contradicts the structure of $X$: if $x$ is isolated in $X$, then $f^{-1}(\{x\}) = \{0\}$ is clopen in $[0, 1]$; if $|X| < \mathfrak{c}$, no injection $[0, 1] \to X$ exists; and if $X$ is totally path disconnected, $f$ must be constant. $\blacksquare$
