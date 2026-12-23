---
value: true
status: lean
lean: inferInstance
---
Suppose that a sequence $(x_n)$ converges to distinct points $x$ and $x'$. If $x$ is isolated, then $x_n=x$ for all large
$n$, and $x'$ has the neighbourhood $X\setminus\{x\}$, a contradiction. So $x$ and $x'$ are nodes $s\ne t$, and $x_n$ is
neither $s$ nor $t$ for all large $n$. We may assume that $s$ is not longer than $t$.

Apply the [description of sequences converging to a node](results/convergent-sequences.md) to $s$ and then to $t$. After
passing to a subsequence there are $\alpha_n$ and $\beta_n$ with $r(\alpha_n)\to y\in P_s$ and $r(\beta_n)\to z\in P_t$,
and each of the two descriptions has one of two forms. As no set $[u]$ contains shared points, both have the same form.

If $x_n=e_{\alpha_n}=e_{\beta_n}$ for all $n$, then $\alpha_n=\beta_n$ and $y=z\in P_s\cap P_t$, which is impossible.

Otherwise $x_n\in[s\alpha_n]\cap[t\beta_n]$ for all $n$. If $s$ and $t$ have the same length, then $s=t$, a
contradiction. If $s$ is shorter than $t$, then $x_n\in[s]\cap[t]$ shows that $s$ is an initial
segment of $t$, and all $\alpha_n$ are equal to the term $\alpha$ of $t$ that follows $s$. So the closed set $[s\alpha]$ contains all $x_n$ but not $s$, a contradiction.
$\blacksquare$
