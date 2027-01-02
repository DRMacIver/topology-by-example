---
name: 'Finite sets and sets finite in each row are complete at successive Borel levels'
kind: general
concerns:
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.Alpha.Control.finite_codes_complete
---
## Statement

Write $P=\mathbb N^{\mathbb N}$ for
[Baire space](../spaces/baire-space/index.md). A set is
*$F_{\sigma\delta}$* if it is a countable intersection of
[$F_\sigma$ sets](../glossary/g-delta-and-f-sigma-sets.md).
For either class, a set $B\subseteq Y$ is *hard* for the class
if for each set $A\subseteq P$ in the class there is a continuous
$g:P\to Y$ with $A=g^{-1}(B)$. It is *complete* if in addition it
belongs to the class.

Use characteristic functions to identify sets with points of binary
product spaces. Then
$$
\begin{aligned}
 \mathrm{Fin}
 &=\{I\subseteq\mathbb N:I\text{ is finite}\}
 &&\text{is }F_\sigma\text{-complete},\\
 \mathrm{Fin}^{\mathbb N}
 &=\{M\subseteq\mathbb N^2:\forall i,\ \{j:(i,j)\in M\}\text{ is finite}\}
 &&\text{is }F_{\sigma\delta}\text{-complete}.
\end{aligned}
$$

## Proof

*Finite support.* The family $\mathrm{Fin}$ is $F_\sigma$ since
$I\subseteq[0,k]$ is closed for each $k$.
Let $A=\bigcup_i C_i$ for closed $C_i\subseteq P$. For $p\in P$
mark the pair $(n,k)$ if $k$ is the first length at which the
initial segment of $p$ has no extension in $\bigcup_{i\le n}C_i$.
This includes length zero when that union is empty.

The bit at $(n,k)$ depends only on the first $k$ digits of $p$.
There is at most one mark for each $n$. If $p\in C_i$ all marks
have $n<i$. If $p\notin A$, every $n$ has a mark since each finite
union is closed. Thus $p\in A$ exactly when there are finitely many
marks. A bijection from $\mathbb N^2$ to $\mathbb N$ finishes the
reduction.

*Finite support in every row.* A matrix belongs to
$\mathrm{Fin}^{\mathbb N}$ if every row belongs to $\mathrm{Fin}$,
an $F_{\sigma\delta}$ condition. Given $A=\bigcap_i A_i$ with
each $A_i$ of class $F_\sigma$, apply the preceding reduction for
$A_i$ to form row $i$ of the output matrix. All coordinates vary
continuously and the matrix belongs to $\mathrm{Fin}^{\mathbb N}$
precisely on $A$. $\blacksquare$

## Sharpness

An $F_\sigma$-hard set has no $F_\sigma$ complement.
An $F_{\sigma\delta}$-hard set is neither $F_\sigma$ nor the
complement of an $F_{\sigma\delta}$ set.

To see both assertions, choose an injection
$e:\mathbb N^2\times\mathbb N^{<\mathbb N}\to\mathbb N$ and put
$$
 H_{ij}=\{p\in P:\forall k,\ p(e(i,j,p\restriction k))=0\}.
$$
Each digit test is clopen, since the finite initial segment and
the indicated digit together decide it. Thus $H_{ij}$ is closed.

For any matrix of closed sets $C_{ij}\subseteq P$, choose $p$ with
$p(e(i,j,s))=0$ precisely when the finite word $s$ has an extension
in $C_{ij}$. Closedness gives $p\in H_{ij}$ if and only if
$p\in C_{ij}$ simultaneously for all $i,j$.

Consequently the complement of $\bigcup_j H_{0j}$ cannot be
$F_\sigma$. A representation of that complement by a union
$\bigcup_j C_{0j}$ of closed sets would contradict agreement with
$\bigcup_j H_{0j}$ at the chosen $p$. This complement is
$F_{\sigma\delta}$, since each $H_{0j}$ is an intersection of clopen
sets. Likewise the complement of $\bigcap_i\bigcup_j H_{ij}$ has
no representation $\bigcap_i\bigcup_j C_{ij}$ by closed sets.
The exclusions pass to hard sets by taking continuous preimages.
$\blacksquare$
