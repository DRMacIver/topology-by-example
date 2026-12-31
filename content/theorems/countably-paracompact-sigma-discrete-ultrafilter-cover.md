---
name: 'Countable open covers missing a nonconvergent ultrafilter on countably paracompact $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [countably-paracompact, sigma-discrete, below-measurable, t1]
status: lean
lean: TopologyByExample.SubmetaCover.of_sigma
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [$\sigma$-discrete](../properties/sigma-discrete.md). Let $p$ be
an [ultrafilter](../glossary/filter-and-ultrafilter.md) on $X$ converging
to no point. Call a set small if its cardinality is
[below every measurable cardinal](../properties/below-measurable.md).

If $p$ contains a small set, or if $X$ is [$T_1$](../properties/t1.md)
with small closed discrete subspaces, then $X$ has a countable open
cover with no member in $p$.

## Proof

Suppose otherwise. Use the [maximal closed family argument](countably-paracompact-maximal-closed-obstruction.md)
to obtain $q$. We will cover each discrete layer $D$ by countably
many open sets outside $q$, contradicting the choice of $q$.

Let $W$ be the union of all open sets meeting $D$ in at most one
point. This open set contains $D$, so we may assume $W\in q$.
The closed set $X\setminus W$ lies outside $q$ and is therefore
contained in some open $U\notin q$. Write $C=X\setminus U$.

The point closures $\overline{\{d\}}$ for $d\in D\cap C$ form a
discrete family. Indeed they lie in $C$, and at each point of
$C\subseteq W$ there is an open neighbourhood meeting $D$ in at
most one point. An open set meeting a point closure contains that
point. Each point closure is
[countably compact](countably-paracompact-compact-closure-countably-compact.md)
and inherits $\sigma$-discreteness, so it is
[compact](countably-compact-sigma-discrete-imply-compact.md).
It thus has an open neighbourhood outside $p$, since every point
has one and a finite union of sets outside $p$ is outside $p$.

Apply the [discrete family argument](submetacompact-countably-paracompact-ultrafilter-cover.md)
to these closed sets. In that argument countable paracompactness
and the smallness hypothesis suffice once the family is discrete
and each member has an open neighbourhood outside $p$. We obtain
a countable cover of their union by open sets outside $p$.
These sets also lie outside $q$, and together with $U$ they
cover $D$. $\blacksquare$
