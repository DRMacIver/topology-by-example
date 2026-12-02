---
name: Nyikos’s diamond Dowker space
aliases: []
construction: base
requires: [diamond]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NyikosDowker.Space required_pos_diamond
  module: TopologyByExample.Spaces.NyikosPublicationResults
forms:
  subject: Nyikos’s diamond Dowker space
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). The underlying set is
$X=\omega_1\times\mathbb N$. Put $H_k=\omega_1\times\{0,\ldots,k-1\}$ and
$R(\lambda,k)=[\lambda,\omega_1)\times\{k,k+1,\ldots\}$.
A *ladder at a nonzero countable limit ordinal* $\lambda$ is a strictly increasing
sequence of ordinals below $\lambda$ with supremum $\lambda$.
Choose a [guessing ladder system](../../theorems/diamond-guessing-ladders.md)
$(L_\lambda)$ such that every uncountable subset of $\omega_1$ contains one whole ladder.
Also choose a [delayed enumeration](../../theorems/diamond-delayed-strip-enumeration.md)
$(A_\lambda)$ of all countable subsets of $X$, with
$A_\lambda\subseteq\beta_\lambda\times\mathbb N$ for some $\beta_\lambda<\lambda$.
Fix a bijection $e:\mathbb N^3\to\mathbb N$ and put
$\xi_\lambda(p,q,n)=L_\lambda(e(p,q,n))$.

The topology is built in countable blocks. Give $\omega\times\mathbb N$ the
discrete topology. At a limit of block boundaries, take the union of the earlier
open topologies. At a nonzero boundary $\lambda$, the earlier space is
$X_\lambda=\lambda\times\mathbb N$, and the next block consists of
$(\lambda+p,q)$, $p,q\in\mathbb N$.

First choose bounded open sets in $X_\lambda$ as follows.

- If $A_\lambda$ is closed in $X_\lambda$, choose a clopen set $Z_\lambda$ with
  $A_\lambda\subseteq Z_\lambda\subseteq\beta_\lambda\times\mathbb N$.
  Otherwise put $Z_\lambda=\varnothing$.
- If $A_\lambda$ is not closed in $X_\lambda$, but is contained and closed in
  $X_\lambda\cap H_k$, choose a clopen subset $W_{\lambda,k}$ of
  $X_\lambda\cap H_k$ containing $A_\lambda$ and contained in
  $\beta_\lambda\times\{0,\ldots,k-1\}$. In the other cases put
  $W_{\lambda,k}=\varnothing$.

Enumerate these new sets and all earlier sets $Z_\mu,W_{\mu,k},G_{\mu,k}$ as
$(E_m)_{m\in\mathbb N}$, with repetitions allowed.
For $i\leq q$, choose a compact clopen neighbourhood
$K_{p,q,n,i}$ of $(\xi_\lambda(p,q,n),i)$ in $X_\lambda$.
Choose the whole family to be discrete and pairwise disjoint. Require that
$K_{p,q,n,i}$ lies at heights at most $i$ and contains no point whose ordinal
coordinate reaches the block of its centre, apart from the centre itself.
For each $m\leq p+q+n$, require it to avoid $\overline{E_m}$ whenever its centre
lies outside $\overline{E_m}$. The closures here are taken in $X_\lambda$.

A neighbourhood basis at the new point $(\lambda+p,q)$ is
$$
V_r(\lambda+p,q)=\{(\lambda+p,q)\}\cup
\bigcup_{n\geq r}\ \bigcup_{i\leq q}K_{p,q,n,i}.
$$
Retain all earlier open sets. After adjoining the new block, put
$$
G_{\lambda,k}=
\bigl(X_{\lambda+\omega}\setminus R(\lambda,k)\bigr)
\setminus\bigcup_{p\in\mathbb N,\ q<k}V_k(\lambda+p,q).
$$
Continue through all countable ordinals. The open sets of $X$ are unions of the
open sets obtained in this recursion. The [compact neighbourhood construction](results/compact-clopen-bases.md)
ensures that all the choices exist and that each earlier topology is retained
as an open subspace. The sets $Z_\lambda$ remain clopen; the sets
$W_{\lambda,k}$ and $G_{\lambda,k}$ remain open and have clopen traces in $H_k$.

## Description

The space is [locally compact](weakly-locally-compact.md),
[locally countable](results/locally-countable.md),
[first countable](first-countable.md), and
[hereditarily separable](results/hereditarily-separable.md).
It is [hereditarily normal](completely-normal.md), but
[not countably metacompact](countably-metacompact.md), and its
[product with the unit interval is not normal](results/interval-product.md).
It is [scattered](scattered.md) and [zero-dimensional](zero-dimensional.md).
Its [cardinality is $\aleph_1=\mathfrak c$](results/cardinality.md).
