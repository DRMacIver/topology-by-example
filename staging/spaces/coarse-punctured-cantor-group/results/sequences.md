---
name: The sequences
order: 1
status: lean
lean: TopologyByExample.TamePieces.seq_properties
---
## Statement

For every $g\in\mathcal W$ the sequence $z^g$ has the following properties. Its terms are distinct. Its range $Z_g$ is not
[few](../index.md), while $\overline{Z_g}\setminus Z_g$ is few, where the closure is taken in $C$. For all
$h\in\mathcal W$ and $t\in C$ the set $g(Z_g)\cap(Z_h+t)$ is few.

## Proof

We construct sequences with these properties.

*Centres.* Let $g\in\mathcal W$. Choose points of $C$ at which $x+g(x)$ takes infinitely many
different values. By compactness there are $y^g_0,y^g_1,\dots$ among them, converging to
some $l_g\in C$, for which the elements $y^g_n+g(y^g_n)$ are distinct. In particular the $y^g_n$ are distinct.
Fix a surjection $i\mapsto c(i)$ from $\mathbb N$ to $\mathbb N$ that takes each value infinitely often.

*Claim 1. There are sequences $z^g$, for $g\in\mathcal W$, such that*

1. $z^g_i\in[y^g_{c(i)}]_i$ for all $i$, and the terms of $z^g$ are distinct;
2. $g(z^g_n)\ne z^g_i+g(z^g_j)+z^g_k$ and $z^g_n\ne g(z^g_i)+g(z^g_j)+z^g_k$ for all $i,j,k<n$;
3. if $g\ne h$, then one of the following two statements holds:
   $z^g_i+z^g_k\ne h(z^h_l)+h(z^h_m)$ for all $i\ne k$ and all $l,m$, or
   $h(z^h_i)+h(z^h_k)\ne z^g_l+z^g_m$ for all $i\ne k$ and all $l,m$.

A homeomorphism is determined by its values on a countable dense set, so $|\mathcal W|\le\mathfrak c$. Well-order
$\mathcal W$ so that every element has fewer than $\mathfrak c$ predecessors, and define the sequences by recursion, each of them term
by term. When $z^g_n$ is chosen, it has to lie in a cylinder, and it must satisfy the
following for all predecessors $h$ of $g$, all $l,m$ and all $i,j,k<n$:
$$
\begin{gathered}
z^g_n\ne z^g_k,\qquad
z^g_n+z^g_k\ne h(z^h_l)+h(z^h_m),\qquad g(z^g_n)+g(z^g_k)\ne z^h_l+z^h_m,\\
g(z^g_n)\ne z^g_i+g(z^g_j)+z^g_k,\qquad z^g_n\ne g(z^g_i)+g(z^g_j)+z^g_k.
\end{gathered}
$$
As $g$ is injective, each of these inequalities excludes at most one point. Fewer than
$\mathfrak c$ points are excluded, while the cylinder has $\mathfrak c$ elements. So the choice is possible. If $h$ is a predecessor of
$g$, the second condition is the first alternative of 3, and the third condition gives the
second alternative for the pair with $g$ and $h$ exchanged.

*The set $Z_g$ is not few.* Each $y^g_n$ is a limit of the terms $z^g_i$ with $c(i)=n$, so every
neighbourhood of $y^g_n$ contains infinitely many points of $Z_g$. Let $F$ be finite. Some $y^g_n$ is not in $F$, and
there are disjoint open sets $U\supseteq F$ and $V\ni y^g_n$. Then $Z_g\setminus U$ is infinite.

*The set $\overline{Z_g}\setminus Z_g$ is few.* Let $Y=\{l_g\}\cup\{y^g_n:n\in\mathbb N\}$. This is the set of terms of a convergent sequence
together with its limit, so it is closed and few. Let $x\in\overline{Z_g}\setminus Z_g$. If $x\notin Y$, then by compactness there is $n$ for which
the cylinders of length $n$ about the points of $Y$ do not contain $x$. Since $z^g_i\in[y^g_{c(i)}]_i$, the cylinder $[x]_n$
contains no $z^g_i$ with $i\ge n$. So $[x]_n\cap Z_g$ is finite, and $x$ is in the closure of this finite set, hence in $Z_g$, a
contradiction. Thus $\overline{Z_g}\setminus Z_g\subseteq Y$.

*The set $g(Z_g)\cap(Z_h+t)$ is few if $g\ne h$.* It has at most one point. Otherwise there are $i\ne k$ and
$l,m$ with $g(z^g_i)+t=z^h_l$ and $g(z^g_k)+t=z^h_m$, and $l\ne m$ since $g$ is injective. Adding gives
$g(z^g_i)+g(z^g_k)=z^h_l+z^h_m$. This contradicts both alternatives of 3, applied to the pair $(h,g)$.

*The set $g(Z_g)\cap(Z_g+t)$ is few.* We first show that there are only finitely many $i$ for which
$g(z^g_i)+t=z^g_j$ for some $j\ne i$. Suppose not, let $(i_0,j_0)$ be one such pair, and take another one $(k,l)$ with
$k>\max(i_0,j_0)$. Adding the two equations gives $g(z^g_k)+g(z^g_{i_0})=z^g_l+z^g_{j_0}$. If $l<k$, then
$g(z^g_k)=z^g_l+g(z^g_{i_0})+z^g_{j_0}$, and if $k<l$, then $z^g_l=g(z^g_k)+g(z^g_{i_0})+z^g_{j_0}$. Both contradict 2.

It remains to consider the points $g(z)$ with $z\in Z_g$ and $z+g(z)=t$. We show that
$A=\{z\in Z_g:z+g(z)=t\}$ is few. Then $g(A)$ is few as well. Let $F=\{y\in Y:y+g(y)=t\}$. Since the elements
$y^g_n+g(y^g_n)$ are distinct, $F$ has at most two elements. Let $U\supseteq F$ be open. The open set
$U\cup\{x:x+g(x)\ne t\}$ contains the compact set $Y$. Hence there is $n$ for which it contains all cylinders of length $n$ about
points of $Y$, and then it contains $z^g_i$ for all $i\ge n$. So $A\setminus U$ is finite. $\blacksquare$
