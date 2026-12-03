---
value: true
status: lean
lean: TopologyByExample.SolomonScattered.completelyRegularSpace
sources:
- {source: solomon-1976-scattered, locator: "Claim 2, p. 239"}
---
Every point other than the apex $o$ has a clopen neighbourhood base. For an isolated point $x \in (0, 1)$, its singleton $\{x\}$ is open and closed: at any middle point $p_{r, s}$ the basic neighbourhood omitting $x$ misses $\{x\}$, and at $o$ the basic neighbourhood $f^{-1}((x, 1])$ misses $\{x\}$. For a middle point $p_{r, s}$, every basic neighbourhood $V = \{p_{r, s}\} \cup ((s \cup s^*) \setminus K)$ is closed: its complement is open at every other middle point $p_{r', s'}$ because the supports $s \cup s^*$ and $s' \cup (s')^*$ have finite intersection, and open at $o$ because $s \cup s^*$ has an upper bound $b < 1$, so $f^{-1}((b, 1])$ misses $V$. The indicator functions of these clopen neighbourhoods are continuous and separate every point other than $o$ from any closed set not containing it.

For the apex $o$, the coordinate function $f : X \to (0, 1]$ is continuous (with the Euclidean topology on $(0, 1]$): it is continuous on the isolated layer, at each middle point $p_{r, s}$ because $s \cup s^*$ converges to $r = f(p_{r, s})$ in the Euclidean topology, and at $o$ because the sets $f^{-1}((t, 1])$ for $0 < t < 1$ are open neighbourhoods of $o$. If $C \subseteq X$ is closed and $o \notin C$, then $X \setminus C$ contains some basic neighbourhood $f^{-1}((t, 1])$ of $o$ with $0 < t < 1$, so $f(x) \le t$ for every $x \in C$. The continuous function
$$
x \longmapsto \max\!\left(0, \min\!\left(1, \frac{1 - f(x)}{1 - t}\right)\right)
$$
takes the value $0$ at $o$ and $1$ on $C$. Hence $X$ is completely regular. $\blacksquare$
