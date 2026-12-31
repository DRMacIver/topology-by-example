---
name: 'Countable open covers missing a nonconvergent ultrafilter on countably paracompact nodec spaces'
kind: general
concerns:
  properties: [countably-paracompact, nodec, below-measurable, t1]
status: lean
lean: TopologyByExample.SubmetaCover.of_nodec
---
## Statement

Let $p$ be a nonconvergent [ultrafilter](../glossary/filter-and-ultrafilter.md)
on a [countably paracompact](../properties/countably-paracompact.md)
[nodec](../properties/nodec.md) space $X$. Call a set small if its
cardinality is [below every measurable cardinal](../properties/below-measurable.md).
Suppose that $p$ contains a small set, or that $X$ is
[$T_1$](../properties/t1.md) with small closed discrete subspaces.
Then $X$ admits a countable open cover with no member in $p$.

## Proof

Suppose otherwise. The [maximal closed family argument](countably-paracompact-maximal-closed-obstruction.md)
gives an ultrafilter $q$ whose open members all belong to $p$. Every
countable open cover has a member in $q$, and every closed set outside
$q$ has an open neighbourhood outside $q$.

Call a set covered if it is contained in a countable union of open
sets outside $p$. A covered closed set cannot belong to $q$, since
otherwise adjoining its complement gives a countable open cover outside
$q$. We use the [discrete family argument](submetacompact-countably-paracompact-ultrafilter-cover.md).
It shows that a discrete family of nonempty closed sets, each with
an open neighbourhood outside $p$, has covered union. This part of
the argument uses only countable paracompactness and the smallness
hypothesis.

Choose open neighbourhoods $U_x\notin p$ of all $x\in X$. Take
[disjoint open subsets](open-cover-disjoint-dense-refinement.md)
$V_x\subseteq U_x$ with dense union. The complement $E$ of their
union is nowhere dense, hence [closed and discrete](nodec-iff-nowhere-dense-discrete.md).
Each singleton in $E$ is itself nowhere dense and closed, so the
discrete family argument makes $E$ covered.

Take an open $W\supseteq E$ outside $q$ and put $F=X\setminus W$.
The nonempty sets $F\cap V_x$ partition $F$ into relatively open
sets, so each is relatively closed and thus closed in $X$. They
form a discrete family, since each point of $F$ lies in one $V_x$
and $W$ misses the entire family. Each piece lies in $U_x$, so $F$
is covered. This contradicts $F\in q$. $\blacksquare$
