---
name: Nowhere dense finite stages
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.nowhere_dense_stage
---
## Statement

For every $n \in \mathbb{N}$, the subset $j_n(X_n)$ is nowhere dense in $X_\omega$.

## Proof

We first show by induction on $n \in \mathbb{N}$ that every nonempty open subset $U \subseteq X_n$ contains the image of a cell in some designated copy of $X_n$. For $n = 0$, every nonempty open subset of $X_0 = E_0$ contains a cell. Assume the claim holds for $n$, and let $U \subseteq X_{n+1}$ be a nonempty open set.

- If $U$ meets $i_n(X_n)$, then $i_n^{-1}(U)$ is a nonempty open subset of $X_n$, so by the induction hypothesis it contains the image of a cell $d_\beta$ belonging to a cell strand $(d_\gamma)_{\gamma < \omega_1}$ in a designated copy of $X_n$. In $X_{n+1}$, the fresh copy of $E_0$ attached along the successor pair $(d_\beta, d_{\beta+1})$ has its apex $a$ identified with $i_n(d_\beta) \in U$. Pulling $U$ back to that newly attached copy gives an open neighbourhood of $a$ in $E_0$, which contains a cell of that copy.
- Otherwise $U$ contains the image of a non-apex point in some newly attached copy of $E_0$; pulling $U$ back to that copy gives a nonempty open subset of $E_0$, which contains a cell of that copy.

In particular, for every $n \in \mathbb{N}$ and every $x \in X_n$, any open neighbourhood $V \subseteq X_{n+1}$ of $i_n(x)$ contains the image $y$ of a cell in a newly attached copy of $E_0$, and hence $y \notin i_n(X_n)$.

Now let $U \subseteq X_\omega$ be an open neighbourhood of $j_n(x)$ for some $x \in X_n$. Then $j_{n+1}^{-1}(U)$ is an open neighbourhood of $i_n(x)$ in $X_{n+1}$, so it contains a point $y \in X_{n+1} \setminus i_n(X_n)$. Since $j_{n+1}$ is injective by [closed finite-stage embeddings](closed-stages.md) and $j_{n+1}(i_n(X_n)) = j_n(X_n)$, we have $j_{n+1}(y) \in U \setminus j_n(X_n)$. Thus $j_n(X_n)$ has empty interior. Because $j_n(X_n)$ is also [closed](closed-stages.md), it is nowhere dense in $X_\omega$. $\blacksquare$
