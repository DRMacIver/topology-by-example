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
$X = \omega_1 \times \mathbb{N}$. For a point $(\alpha, k) \in X$, call $k$ its
*height* and call $\omega_1 \times \{k\}$ the *horizontal line* of height $k$.
For each $k \in \mathbb{N}$ and $\lambda < \omega_1$, set
$$
H_k = \omega_1 \times \{0, \dots, k - 1\}
\qquad\text{and}\qquad
R(\lambda, k) = [\lambda, \omega_1) \times \{k, k + 1, \dots\},
$$
called respectively the *finite-height subspace* of height below $k$ and the
*upper-right rectangle* starting at $(\lambda, k)$.

A *ladder* at a nonzero countable limit ordinal $\lambda$ is a strictly
increasing sequence $L_\lambda : \mathbb{N} \to \lambda$ with supremum
$\lambda$. By the diamond principle, choose a
[guessing ladder system](../../theorems/diamond-guessing-ladders.md)
$(L_\lambda)$ such that every uncountable subset of $\omega_1$ contains the
range of $L_\lambda$ for some $\lambda$, and choose a
[delayed enumeration](../../theorems/diamond-delayed-strip-enumeration.md)
$(A_\lambda)$ of all countable subsets of $X$, indexed by nonzero countable
limit ordinals $\lambda$, such that $A_\lambda \subseteq \beta_\lambda \times \mathbb{N}$
for some $\beta_\lambda < \lambda$. To assign pairwise disjoint subsequences of
each ladder $L_\lambda$ to the points added at stage $\lambda$, fix a bijection
$e : \mathbb{N}^3 \to \mathbb{N}$ and set
$\xi_\lambda(p, q, n) = L_\lambda(e(p, q, n))$.

Partition $\omega_1$ into *ordinal blocks* of length $\omega$: the initial block
$[0, \omega)$, and the block $[\lambda, \lambda + \omega)$ for each nonzero
countable limit ordinal $\lambda < \omega_1$. For each countable limit ordinal
$\lambda$, write $X_\lambda = \lambda \times \mathbb{N}$. We construct a
topology on each $X_\lambda$ by transfinite recursion on countable limit
ordinals $\lambda$, together with countable open sets $Z_\lambda$,
$W_{\lambda, k}$, and $G_{\lambda, k}$ ($k \in \mathbb{N}$) that will provide
countable clopen envelopes.

*Initial stage ($\lambda = \omega$).* Give $X_\omega = \omega \times \mathbb{N}$
the discrete topology, with basic neighbourhoods $V_r(p, q) = \{(p, q)\}$ for
all $r \in \mathbb{N}$.

*Limit stage.* If $\lambda$ is a limit of smaller nonzero countable limit
ordinals, declare a subset of $X_\lambda$ to be open if and only if its
intersection with $X_\mu$ is open in $X_\mu$ for every countable limit ordinal
$\mu < \lambda$.

*Successor stage ($\lambda$ to $\lambda + \omega$).* Given the topology on
$X_\lambda$, we adjoin the block $\{(\lambda + p, q) : p, q \in \mathbb{N}\}$ as
follows. First choose bounded countable open sets in $X_\lambda$:

- If $A_\lambda$ is closed in $X_\lambda$, choose a clopen subset $Z_\lambda$ of
  $X_\lambda$ with $A_\lambda \subseteq Z_\lambda \subseteq \beta_\lambda \times \mathbb{N}$;
  otherwise put $Z_\lambda = \emptyset$.
- For each $k \in \mathbb{N}$, if $A_\lambda$ is not closed in $X_\lambda$, but
  is contained and relatively closed in $X_\lambda \cap H_k$, choose a clopen
  subset $W_{\lambda, k}$ of $X_\lambda \cap H_k$ with
  $A_\lambda \subseteq W_{\lambda, k} \subseteq \beta_\lambda \times \{0, \dots, k - 1\}$;
  otherwise put $W_{\lambda, k} = \emptyset$.

Enumerate $Z_\lambda$, all $W_{\lambda, k}$ ($k \in \mathbb{N}$), and all
earlier sets $Z_\mu$, $W_{\mu, k}$, and $G_{\mu, k}$ ($\mu < \lambda$,
$k \in \mathbb{N}$) as a sequence $(E_m)_{m \in \mathbb{N}}$, with repetitions
allowed. For each $(p, q, n) \in \mathbb{N}^3$ and each $i \le q$, choose a
compact clopen neighbourhood $K_{p,q,n,i}$ of the centre
$(\xi_\lambda(p, q, n), i)$ in $X_\lambda$ subject to three conditions:

- the family $\{K_{p,q,n,i} : p, q, n \in \mathbb{N},\ i \le q\}$ is discrete in
  $X_\lambda$ and pairwise disjoint;
- each $K_{p,q,n,i}$ lies in $H_{i+1}$ (at heights at most $i$) and contains no
  point in the same ordinal block as its centre apart from the centre itself,
  nor any point in a later block;
- for every $m \le p + q + n$, $K_{p,q,n,i}$ is disjoint from
  $\overline{E_m}$ (closure in $X_\lambda$) whenever its centre lies outside
  $\overline{E_m}$.

Give each new point $(\lambda + p, q)$ the neighbourhood basis
$$
V_r(\lambda + p, q) = \{(\lambda + p, q)\} \cup
\bigcup_{n \ge r} \bigcup_{i \le q} K_{p,q,n,i}
\qquad (r \in \mathbb{N}),
$$
and retain all open sets of $X_\lambda$. After adjoining the block, set
$$
G_{\lambda, k} =
\bigl(X_{\lambda + \omega} \setminus R(\lambda, k)\bigr)
\setminus \bigcup_{p \in \mathbb{N},\ q < k} V_k(\lambda + p, q)
$$
for each $k \in \mathbb{N}$.

Continuing through all countable limit ordinals defines topologies on all
$X_\lambda$; the open sets of $X$ are the unions of open sets obtained in this
recursion. The [compact clopen neighbourhood construction](results/compact-clopen-bases.md)
ensures that all required choices exist and that every earlier stage $X_\lambda$
is an open subspace of $X$. By the avoidance condition at later stages, each
$Z_\lambda$ remains clopen in $X$, while each $W_{\lambda, k}$ and
$G_{\lambda, k}$ remains open in $X$ with clopen trace in $H_k$.

## Description

Nyikos's diamond Dowker space is [Hausdorff](t2.md),
[weakly locally compact](weakly-locally-compact.md),
[locally countable](results/locally-countable.md),
[first countable](first-countable.md), [scattered](scattered.md),
[zero-dimensional](zero-dimensional.md), and
[hereditarily separable](results/hereditarily-separable.md).
It is [completely normal](completely-normal.md), yet
[not countably metacompact](countably-metacompact.md), so it is a Dowker space
whose [product with the unit interval is not normal](results/interval-product.md).
Its [cardinality is $\mathfrak{c}$](results/cardinality.md).
