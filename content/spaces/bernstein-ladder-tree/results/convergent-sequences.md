---
name: Sequences converging to a node
status: lean
lean: TopologyByExample.BernsteinLadderTree.exists_subseq
---
## Statement

Let $(x_n)$ be a sequence in $X$ that converges to a node $t$, with $x_n\ne t$ for all large $n$. Then there are a
subsequence $(x_{n_k})$, ordinals $\alpha_k<\omega_1$ and a point $y\in P_t$ such that $r(\alpha_k)\to y$ and either
$x_{n_k}\in[t\alpha_k]$ for all $k$, or $x_{n_k}=e_{\alpha_k}$ for all $k$.

## Proof

The union of $[t]$ and the set of shared points is a neighbourhood of $t$, and so is the complement of the point $p_t$.
Hence for large $n$ either $x_n$ is a shared point or $x_n\in[t\alpha]$ for some $\alpha$. One of these cases occurs
infinitely often. As $\mathcal C$ is compact and metrizable, there is a subsequence, again written $(x_n)$, of the form
$x_n=e_{\alpha_n}$ or $x_n\in[t\alpha_n]$, for which $r(\alpha_n)$ converges to some $y\in\mathcal C$. Suppose that
$y\notin P_t$. For a node $u$ with $y\notin P_u$ the set $A=\{\alpha_n:n\in\mathbb N\}$ is small for $u$, because
$\overline{r(A)}\subseteq r(A)\cup\{y\}$. In particular $A$ is small for $t$. We find a closed set that contains all $x_n$
but not $t$, a contradiction.

*Shared points.* Let $x_n=e_{\alpha_n}$ for all $n$. Let $B$ consist of all $x_n$ and of the node $s$ with $y\in P_s$, if
there is one. Then $t\notin B$. If $u\notin B$ is a node, then $A$ is small for $u$, and at most one set $[u\alpha]$ meets
$B$. So $B$ is closed.

*Points of the sets $[t\alpha]$.* Let $x_n\in[t\alpha_n]$ for all $n$. Each value $\alpha$ occurs only finitely often
among the $\alpha_n$, because $[t\alpha]$ is closed and does not contain $t$. Let $B$ be the set of all $x_n$. It does not
contain $t$ and it has no shared points. Let $u\notin B$ be a node and $D=\{\alpha:[u\alpha]\cap B\ne\varnothing\}$. If
$u=t$, then $D=A$ is small for $t$. If $u$ is not longer than $t$ and $u\ne t$, then $D$ has at most one element.
If $u$ is longer than $t$, then $x_n\in[u]$ determines $\alpha_n$, so this happens for only finitely many $n$, and $D$ is
finite. So $B$ is closed. $\blacksquare$
