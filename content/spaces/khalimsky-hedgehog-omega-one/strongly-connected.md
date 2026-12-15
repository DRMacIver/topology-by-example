---
value: true
status: lean
lean: TopologyByExample.KhalimskyHedgehogOmegaOne.instStronglyConnectedSpace
---
Let $f : H_{\omega_1} \to \mathbb{R}$ be continuous. Whenever two points $a, b \in H_{\omega_1}$ satisfy that every open set containing $a$ also contains $b$, we have $f(a) = f(b)$: otherwise $f^{-1}(\mathbb{R} \setminus \{f(b)\})$ would be an open set containing $a$ and omitting $b$.

For each $i \in I$ and each even $n \in \mathbb{N}$, every open set containing $(i, n)$ contains $(i, n + 1)$ and (when $n \ge 2$) $(i, n - 1)$. By induction on $n$, $f(i, n) = f(i, 0)$ for all $n \in \mathbb{N}$. Moreover, if $f(i, 0) \ne f(c)$, then $f^{-1}(\mathbb{R} \setminus \{f(i, 0)\})$ is an open neighbourhood of $c$, so it contains $(i, N)$ for some $N \in \mathbb{N}$, contradicting $f(i, N) = f(i, 0)$. Hence $f(x) = f(c)$ for all $x \in H_{\omega_1}$. $\blacksquare$
