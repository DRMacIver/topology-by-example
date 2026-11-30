---
value: false
status: lean
lean: TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_extremallyDisconnected
---
A space is extremally disconnected if the closure of every open set is open. Every countable ordinal
has a parity: it is $\lambda + n$ for a unique $\lambda$ that is zero or a limit ordinal and a unique natural number
$n$, and its parity is that of $n$. Let $A$ be the set of successors $\alpha + 1$ of the even
countable ordinals $\alpha$, and $B$ that of the successors of the odd ones. A successor $\alpha + 1$
is isolated in $[0, \omega_1]$, as $\{\alpha + 1\} = \{s : \alpha < s < \alpha + 2\}$, so $A$ and $B$
are open in $[0, \omega_1]$ and, through $\varphi_0$, open in $X$. They are disjoint, since
$\alpha + 1$ determines $\alpha$. Both have points above every countable ordinal $\beta$: of
$\beta$ and $\beta + 1$ one is even and the other odd, and their successors exceed $\beta$.

Suppose that $X$ is extremally disconnected. Every neighbourhood of $\omega_1$ contains a tail of
countable ordinals, which meets $A$, so $\omega_1 \in \overline{A}$. The set $\overline{A}$ is open,
so it contains a tail $\{s : \beta < s < \omega_1\}$, and so it contains a point of $B$. But $B$ is an
open set disjoint from $A$, so it is disjoint from $\overline{A}$, a contradiction. $\blacksquare$
