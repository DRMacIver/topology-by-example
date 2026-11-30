---
value: false
status: lean
lean: TopologyByExample.PrimeIdealTopology.not_hasIsolatedPoint
---
Every nonempty open set $U$ contains $(0)$: a basic open set $D(n) \subseteq U$ containing some
prime ideal $P$ has $n \notin P$, so $n \ne 0$, and then $(0) \in D(n)$. So the only point that
could be isolated is $(0)$. Suppose $\{(0)\}$ were open. Its complement, the set of the ideals
$(p)$ with $p$ prime, would be closed, so equal to $V(I)$ for an ideal $I$, and every element
of $I$ would lie in $(p)$ for every prime $p$. A nonzero integer $n$ is not divisible by any
prime $p > |n|$, so $I = (0)$. But then $V(I) = X$ contains $(0)$, a contradiction.
$\blacksquare$
