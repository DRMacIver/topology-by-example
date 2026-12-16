---
value: false
status: lean
lean: TopologyByExample.FiniteSupportScott.not_k2
---
The set $M$ consisting of $t$ and all the $q_a$ is not open, since
every neighbourhood of $t$ contains a finite set. We show that $M$
has open preimage under every continuous map $f:K\to X$ from a compact
Hausdorff space.

The points $q_a$ are isolated. Suppose $f(x)=t$ and no neighbourhood
of $x$ maps into $M$. For each natural number $n$, take a closed
neighbourhood $K_n$ of $x$ inside $f^{-1}(U_{\{n\}})$, using regularity
of $K$. Choose $y_n$ in $K_0\cap\cdots\cap K_n$ with $f(y_n)$ a finite
set. By compactness the sequence has a cluster point $y$. It lies
in every $K_n$, so $s(f(y))$ contains every natural number.

No $q_a$ can be the image of $y$, since its singleton is open. Yet
$f(y)=t$ is also impossible. Choose a real number $a$ outside the
countable union of the finite sets $f(y_n)$. Then $U_{\{a\}}$ is a
neighbourhood of $t$ missing every $f(y_n)$, contrary to continuity. $\blacksquare$
