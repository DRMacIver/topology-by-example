---
value: true
status: lean
lean: instance
---
## Proof

Every open set containing $e_s$ contains $c$ and $t_s$, so $e_s$ lies in the closures of $\{c\}$ and $\{t_s\}$. Since $F$ is T₁, the sets $\{e_s\}$ and $\{t_s, e_s\}$ are closed; so the closure of $\{e_s\}$ is $\{e_s\}$, the closure of $\{t_s\}$ is $\{t_s, e_s\}$, and $t_s$ lies in the closure of $\{y\}$ only for $y = t_s$.

Let $f$ be continuous. It preserves closures of points: if $p$ lies in the closure of $\{q\}$, then $f(p)$ lies in the closure of $\{f(q)\}$. If $f(c) = c$ we are done. If $f(c) = e_s$, then $f(e_s)$ lies in the closure of $\{e_s\}$, so $f(e_s) = e_s$. If $f(c) = t_s$, then $f(e_s)$ lies in the closure of $\{t_s\}$, so it is $t_s$ or $e_s$. In the second case $e_s$ is fixed. In the first, $t_s = f(e_s)$ lies in the closure of $\{f(t_s)\}$, so $f(t_s) = t_s$. $\blacksquare$
