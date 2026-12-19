---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortCorkscrew.regularSpace
---
## Proof

Let $F \subseteq X$ be closed and $x \notin F$. If $x = \iota_b(y)$ with $y \notin P$, take a
closed ball about $y$ missing $P \cup \iota_b^{-1}(F)$; its image is a closed neighbourhood of $x$
that misses $F$.

Suppose that $x$ lies in $S = B \cup K$, which is regular because $B$ is [regular](../tychonoff-corkscrew/regular.md) and $K$ is
discrete. Take an open neighbourhood $O$ of $x$ in $S$ whose closure $\overline{O}$ misses $F$. In $Y$,
let $A_b$ be the set of ports that $\iota_b$ sends into $\overline{O}$, and let $E_b$ be the union of
$\iota_b^{-1}(F)$ and the remaining ports. These are disjoint closed sets, so there is an open
$G_b \supseteq A_b$ whose closure misses $E_b$. Let $H_b$ be $G_b$ with the ports not sent into $O$
removed. Then $U = O \cup \bigcup_b \iota_b(H_b \setminus P)$ is an open neighbourhood of $x$, and it
lies in $\overline{O} \cup \bigcup_b \iota_b(\overline{G_b} \setminus P)$, a closed set that misses $F$. $\blacksquare$
