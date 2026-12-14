---
value: true
status: lean
lean: instance
---
If $f, g \colon X \to X$ are continuous and $g(x)$ lies in the closure of $\{f(x)\}$ for every $x$, then the map $H$ that is $f$ at times $t < 1$ and $g$ at time $1$ is a homotopy from $f$ to $g$. Indeed, for $W$ open, a point $g(x)$ in $W$ forces $f(x) \in W$, so $H^{-1}(W) = \bigl([0, 1) \times f^{-1}(W)\bigr) \cup \bigl([0, 1] \times (f^{-1}(W) \cap g^{-1}(W))\bigr)$, which is open.

Let $r$ fix the centre and send $t_s$ and $e_s$ to $e_s$. It is continuous: if $U$ is open, then $r^{-1}(U)$ contains $t_s$ and $e_s$ exactly when $e_s \in U$, and contains $c$ exactly when $c \in U$, so it satisfies the three conditions for openness. Every open set containing $e_s$ contains $c$ and $t_s$, so $r(x)$ lies in the closure of $\{x\}$ and in the closure of $\{c\}$ for every $x$. By the first paragraph the identity and the constant map $c$ are both homotopic to $r$, so the space is contractible. $\blacksquare$
