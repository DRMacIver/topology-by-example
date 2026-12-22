---
value: false
status: lean
lean: TopologyByExample.StratifiedStrip.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.StratifiedStrip.isMeagre_univ"
---
Let $p\in\{0,m\}$. If $x$ is in the closure of $r^{-1}(p)$, then the neighbourhood $\{z:r(z)\geq r(x)\}$ of $x$ meets $r^{-1}(p)$, so $r(x)\leq p$. By density every nonempty open set contains a point $x$ for which
$r(x)$ is maximal, and then $r(x)\not\leq p$. So $r^{-1}(0)$ and $r^{-1}(m)$ are nowhere dense.

For $t\in[0,1]$ the set $C\times\{t\}$ is closed. Every nonempty open set contains $\{z\in O:r(z)\geq p\}$ for some $p\in P$ and some nonempty open $O\subseteq X$, and there is $(c,u)\in O$ with $r(c,u)=p$ and
$u\neq t$. So $C\times\{t\}$ is nowhere dense.

The space is the union of $r^{-1}(0)$, $r^{-1}(m)$ and the sets $C\times\{t\}$, where $t$ ranges over the countable set $[0,1]\cap(\mathbb Q\cup(\mathbb Q+\sqrt2)\cup(\mathbb Q+2\sqrt2))$. $\blacksquare$
