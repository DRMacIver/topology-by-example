---
name: $C$-spaces are locally contractible
kind: implication
hypotheses: [c-space]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.local_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) is
[locally contractible](../properties/locally-contractible.md).

## Proof

Let $x\in U$ with $U$ open. Put $y_0=x$ and successively choose
$y_{n+1}\in U$ with $y_n\in\operatorname{int}(\uparrow y_{n+1})$.
This gives a decreasing sequence in the specialisation preorder.
Write $A_n=\operatorname{int}(\uparrow y_n)$. The union $V$ of
these open sets contains every $y_n$, including $x$, and lies in $U$
because $U$ is an upper set.

For $z\in V$, let $f(z)=y_k$ for the least $k$ with $z\in A_k$.
On the neighbourhood $A_k$ of $z$ the chosen index is at most $k$.
Thus $f(A_k)\subseteq\uparrow y_k$, so every open neighbourhood of
$f(z)$ contains $f(A_k)$. This proves continuity of $f$.

Since $f(z)\le z$ and $f(z)\le x$, a contraction of $V$ is given by
$$
H(z,t)=
\begin{cases}
z & t<1/2,\\
f(z) & t=1/2,\\
x & t>1/2.
\end{cases}
$$
Indeed if an open set contains $f(z)$ then it contains $x$ and also
every $w$ with $f(w)$ in that open set. This gives continuity at the
middle time. $\blacksquare$
