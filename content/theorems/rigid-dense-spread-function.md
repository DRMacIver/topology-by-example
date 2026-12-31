---
name: 'Every set of at most $\mathfrak c$ points of a separable crowded extremally disconnected compact Hausdorff space of weight at most $\mathfrak c$ lies in a rigid dense subspace of size $\mathfrak c$'
kind: general
concerns: {properties: [separable, t2, compact, extremally-disconnected, rigid, cardinality-c, weight-at-most-c]}
status: lean
lean: TopologyByExample.SpreadClosure.Moves.rigid_dense
---
## Statement

Let $K$ be a nonempty [separable](../properties/separable.md)
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[extremally disconnected](../properties/extremally-disconnected.md)
space without isolated points, of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).
Every $A\subseteq K$ of size at most $\mathfrak c$ is contained in a
[rigid](../properties/rigid.md) dense subspace $Y$ of size $\mathfrak c$
that has a function $\ell$ from $Y$ to the set of finite subsets of
$\mathbb R$ such that every infinite subset of $Y$ has, for each finite
$p\subseteq\mathbb R$, an accumulation point $y\in Y$ with $\ell(y)=p$.

## Proof

Set $\kappa=2^{\mathfrak c}$. The [accumulation point argument](spread-functions-dense-subspaces.md)
gives $|K|\ge\kappa$ and the weight bound gives $|K|\le\kappa$.
In fact each nonempty open set has size $\kappa$, since it contains
an infinite closed neighbourhood. Choose a dense sequence $d$ and
put $S=A\cup\operatorname{ran} d$.

Make two kinds of choices.

* For each injective sequence $s$ and each label $p$, choose an
  accumulation point $z_{s,p}$ of its range.
* For every nonidentity self-homeomorphism $g$ of $K$ choose a
  point $a_g$ moved by $g$. Reserve its image $g(a_g)$ for exclusion.

There are at most $\kappa$ choices to make since
$\kappa^{\aleph_0}=\kappa$ and $g$ is determined by $g\circ d$.
Each choice has $\kappa$ candidates, in the second case because the
set of moved points is nonempty open. Well order the choices in
order type at most the initial ordinal of $\kappa$. At each step
avoid $S$ and all previously chosen or reserved points. For the
second kind of choice also avoid the inverse image under $g$ of
that forbidden set. This excludes fewer than $\kappa$ points even
when $\kappa$ is singular.

Starting with $S$, close under the following rule for $\omega_1$
steps. For each sequence already in the current set, adjoin all
$z_{s,p}$ when the sequence is injective and equals $s$, and adjoin
$a_g$ when the sequence equals $g\circ d$. The latter $g$ is unique
if it exists. Take unions at limits. Each stage has size at most
$\mathfrak c$ since $\mathfrak c^{\aleph_0}=\mathfrak c$.
Every sequence in the final union occurs at an earlier stage.
Hence labelling each selected $z_{s,p}$ by $p$ and all remaining
points arbitrarily gives the required accumulation property. In
particular every label occurs, so $|Y|=\mathfrak c$.

A self-homeomorphism of $Y$ [extends](extremally-disconnected-dense-homeomorphism-extension.md)
to a self-homeomorphism $g$ of $K$. If $g$ were nonidentity, the
sequence $g\circ d$ in $Y$ would force $a_g\in Y$. But $g(a_g)$
was excluded, contradicting preservation of $Y$. $\blacksquare$
