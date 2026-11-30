---
name: Every connected set of odd numbers has at most one point
status: lean
lean: TopologyByExample.GolombSpace.subsingleton_of_isPreconnected
order: 4
---
## Statement

Let $C \subseteq X$ be a set of odd numbers that is not the union of two disjoint nonempty sets
open in $C$. Then $C$ has at most one point.

## Proof

Let $x, y \in C$, and let $k \ge 1$. The set $A = U_{2^k}(x)$ is open, since $x$ is odd and so
$\gcd(2^k, x) = 1$. The set $B$ of odd numbers not congruent to $x$ modulo $2^k$ is open too: if
$w \in B$, then $\gcd(2^{k+1}, w) = 1$, and every $v \in U_{2^{k+1}}(w)$ is odd (as
$v \equiv w \pmod 2$) and satisfies $v \equiv w \not\equiv x \pmod{2^k}$, so
$U_{2^{k+1}}(w) \subseteq B$. The sets $A$ and $B$ are disjoint and cover $C$, and $x \in A$. So
$C \cap B$ is empty, as otherwise $C \cap A$ and $C \cap B$ would split $C$, and $C \subseteq A$.
Hence $y \equiv x \pmod{2^k}$ for every $k$. Taking $2^k > x + y$, this gives $y = x$.
$\blacksquare$
