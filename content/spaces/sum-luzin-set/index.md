---
name: Luzin set with prescribed sums
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.SumLuzinSpace.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.SumLuzinSpace.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.SumLuzinSpace
  module: TopologyByExample.Spaces.SumLuzin
forms:
  subject: the Luzin set with prescribed sums
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $\mathcal B$ be a countable base of nonempty open sets of $\mathbb R$. The
space is a subspace
$$
L=\{x_\alpha:\alpha<\omega_1\}\cup\{c_\alpha-x_\alpha:\alpha<\omega_1\}
$$
of $\mathbb R$. Here $(c_\alpha,s_\alpha)_{\alpha<\omega_1}$ lists all elements of $[0,5]\times\mathcal B$. The points are chosen by
recursion. Let $L_\alpha$ consist of the points $x_\beta$ and $c_\beta-x_\beta$ with $\beta<\alpha$.

*Good families.* For a family $\mathcal U$ of open subsets of $\mathbb R$, a set $A\subseteq\mathbb R$ and a finite list of
members of $\mathcal B$, define recursively when $\mathcal U$ is *good* for $A$ and the list.

- It is good for $A$ and the empty list if some member of $\mathcal U$ contains $A$.
- It is good for $A$ and $(r,r_1,\dots,r_m)$ if for every $c\in[0,5]$ there is a nonempty open $t\subseteq r$ such that $\mathcal U$
  is good for $A\cup t\cup(c-t)$ and $(r_1,\dots,r_m)$, where $c-t=\{c-y:y\in t\}$.

Call $\mathcal U$ *good on* a set $S$ if it is good for every finite subset of $S$ and every list. Goodness passes to
larger families and to subsets of $A$.

*The recursion.* List all closed nowhere dense subsets of $\mathbb R$ as $(N_\alpha)_{\alpha<\omega_1}$, and all sequences
$(V_{n,j})_{n,j\in\mathbb N}$ of open subsets of $\mathbb R$ as $(\mathcal V_\alpha)_{\alpha<\omega_1}$. At stage $\alpha$, if there are
$k_n\in\mathbb N$ for which the members $V_{n,j}$ of $\mathcal V_\alpha$ with $j\le k_n$ together form a family that is good on $L_\alpha$,
let $\mathcal G_\alpha$ be such a family. Otherwise let $\mathcal G_\alpha$ consist of the sets $V_{n,0}$.

Choose $x_\alpha\in s_\alpha$ such that neither $x_\alpha$ nor $c_\alpha-x_\alpha$ belongs to $L_\alpha\cup\bigcup_{\beta\le\alpha}N_\beta$, and
such that each $\mathcal G_\beta$ with $\beta\le\alpha$ that is good on $L_\alpha$ is also good on
$L_\alpha\cup\{x_\alpha,c_\alpha-x_\alpha\}$.

*Such a point exists.* The points excluded by the first condition form a meagre set, since $x\mapsto c_\alpha-x$ is a homeomorphism.
Let $\mathcal G$ be one of the families $\mathcal G_\beta$ with $\beta\le\alpha$, and suppose that it is good on $L_\alpha$. For a finite $A\subseteq L_\alpha$ and a list $l$ let $D$ be the union of the open sets $t$ such that
$\mathcal G$ is good for $A\cup t\cup(c_\alpha-t)$ and $l$. As $\mathcal G$ is good for $A$ and every list $(r,l)$, the open set $D$ is
dense. If $x_\alpha\in D$, then $\mathcal G$ is good for $A\cup\{x_\alpha,c_\alpha-x_\alpha\}$ and $l$. There are
only countably many triples $(\mathcal G,A,l)$, so some point of $s_\alpha$ satisfies all requirements.

## Description

This [second countable](second-countable.md) [metrizable](metrizable.md) space is [Rothberger](rothberger.md) and [ω-Menger](omega-menger.md). Every number in $[0,5]$ is a sum of two points of
$L$, and the space is therefore [not ω-Rothberger](omega-rothberger.md). It [does not have groupable ω-subcovers](omega-choose-groupable.md). It is a
[Baire space](baire.md) of [cardinality $\mathfrak c$](cardinality-c.md).
