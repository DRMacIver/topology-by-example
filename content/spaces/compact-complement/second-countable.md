---
value: true
status: lean
lean: TopologyByExample.CompactComplement.instSecondCountableTopology
---
For rational numbers $p, q$ and $n \in \mathbb{N}$ let
$B(p, q, n) = \mathbb{R} \setminus ([-n, p] \cup [q, n])$. These are countably
many sets, each open, since $[-n, p] \cup [q, n]$ is compact in the Euclidean
topology. We show that they form a base.

Let $U$ be open and $x \in U$. The complement $K = \mathbb{R} \setminus U$ is
compact in the Euclidean topology, so it is bounded and closed. Choose
$n \in \mathbb{N}$ with $K \subseteq [-n, n]$, and $\varepsilon > 0$ with
$(x - \varepsilon, x + \varepsilon) \cap K = \emptyset$. Choose rational numbers
$p, q$ with $x - \varepsilon < p < x < q < x + \varepsilon$. Then $x \in B(p, q, n)$,
since $p < x < q$. Let $y \in K$. Then $-n \le y \le n$ and
$|y - x| \ge \varepsilon$. If $y \le x$, then $y \le x - \varepsilon < p$, so
$y \in [-n, p]$; if $y > x$, then $y \ge x + \varepsilon > q$, so $y \in [q, n]$.
So $K$ misses $B(p, q, n)$, that is, $B(p, q, n) \subseteq U$. $\blacksquare$
