---
value: true
status: lean
lean: instance
---
## Proof

If $f, g \colon X \to X$ are continuous and $g(x)$ lies in the closure of $\{f(x)\}$ for every $x$, then the map $H$ that is $f$ at times $t < 1$ and $g$ at time $1$ is a homotopy from $f$ to $g$. Indeed, for $W$ open, a point $g(x)$ in $W$ forces $f(x) \in W$, so $H^{-1}(W) = \bigl([0, 1) \times f^{-1}(W)\bigr) \cup \bigl([0, 1] \times (f^{-1}(W) \cap g^{-1}(W))\bigr)$, which is open.

Let $o$ be the constant function $a$, and let $r(x)$ be the point that agrees with $x$ where $x$ takes the value $a$ and is $c$ elsewhere. It lies in the closure of $\{x\}$ and in the closure of $\{o\}$. The map $r$ is continuous: if $U$ is open and $r(x) \in U$, take a countable $D$ such that $U$ contains every point agreeing with $r(x)$ at the coordinates in $D$ where $r(x) \in \{a, b\}$; these coordinates are ones where $x$ is $a$, and every $y$ agreeing with $x$ there has $r(y)$ agreeing with $r(x)$ there, so $r(y) \in U$. By the first paragraph the identity and the constant map $o$ are both homotopic to $r$, so the space is contractible. $\blacksquare$
