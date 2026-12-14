---
value: true
status: lean
lean: instance
---
## Proof

*Off $p$ the space is totally disconnected.* If $x \neq y$ lie in a subset $S \subseteq X \setminus \{p\}$, their codes differ in some term $j$; the sets of points $z \neq p$ whose code has $j$-th term equal to, respectively different from, that of $x$ are disjoint open sets covering $S$ and separating $x$ from $y$. So $S$ is not connected.

*The space is connected.* By prepending words, any finitely many prescribed code prefixes along consecutive iterates can be realised by a list. Using this, one shows that if $U$ is open and $\sigma^{n+1}(x) = p$ for some $x \in U$, then the closure of $U$ contains a point $y$ with $\sigma^n(y) = p$. Now let $g$ be a continuous map to a Hausdorff space. Every point reaches $p$ under some iterate of $\sigma$, and by induction on that number $g(z) = g(p)$ for all $z$: if $\sigma^{n+1}(z) = p$ and $g(z) \neq g(p)$, separate $g(z)$ and $g(p)$ by disjoint open sets; the closure of the preimage of the first contains a point $y$ with $\sigma^n(y) = p$, so $g(y) = g(p)$ lies in the second open set, whose preimage then meets the preimage of the first, a contradiction. So every continuous map to $\{0,1\}$ is constant, and the space is connected. $\blacksquare$
