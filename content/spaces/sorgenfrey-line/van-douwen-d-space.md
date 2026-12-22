---
value: true
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.sorgenfreyLine_vanDouwenDSpace
---
Let $N$ be a neighbourhood assignment on the Sorgenfrey line, and for each $x \in \mathbb{R}$ choose $b(x) > x$ with $[x, b(x)) \subseteq N(x)$. On each clopen unit interval $[n, n + 1)$ ($n \in \mathbb{Z}$), define a transfinite increasing sequence $f(\alpha)$ by $f(0) = n$, $f(\alpha + 1) = \min(n + 1, b(f(\alpha)))$ while $f(\alpha) < n + 1$, and $f(\lambda) = \sup_{\beta < \lambda} f(\beta)$ at limits. Because $\mathbb{R}$ is a set, the sequence must reach $n + 1$. The image $D_n = \{f(\alpha) : f(\alpha) < n + 1\}$ is well-ordered under the usual order, covers $[n, n + 1)$ by the intervals $[d, b(d))$ ($d \in D_n$), and is closed and discrete in $[n, n + 1)$. Since the intervals $[n, n + 1)$ partition the Sorgenfrey line into clopen pieces, $D = \bigcup_{n \in \mathbb{Z}} D_n$ is closed and discrete and satisfies $\bigcup_{d \in D} N(d) = \mathbb{R}$. $\blacksquare$
