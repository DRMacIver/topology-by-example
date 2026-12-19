---
name: "Realising the sequence bound with a closed discrete subset of full cardinality"
kind: general
concerns:
  properties: [arc-connected, totally-disconnected, closed-discrete-continuum]
status: lean
lean: TopologyByExample.ArcSize.exists_full
---
## Statement

Let $\lambda$ be infinite and $\mathfrak c\le\kappa\le 2^{(\lambda^{\aleph_0})}$.
There is an arc-connected space of size $\kappa$ with a closed discrete
subset of size $\kappa$ and a dispersion set of size at most $\lambda$.
A dispersion set is a set with totally disconnected complement.

## Proof

Take an alphabet $A$ of size $\lambda$ and let $W=A^{\mathbb N}$.
The labels for the [tree construction](arc-dispersion-tree.md)
will be all functions $x:W\to A$. Use
$$
P_x=\{b\in W:b_0=x(b_1,b_2,\ldots)\}.
$$
Every word belongs to the set for some constant function. Every
function permits a word, since we can choose any tail and prefix
the function's value on it. Two functions that differ on a tail
give two words, each permitted by only one of the two functions.

There are $2^{|W|}$ labels since $2\le |A|\le |W|$ and
$(2^{|W|})^{|W|}=2^{|W|}$. Choose $\kappa$ of them. Their closed
discrete copy lies in an [arc-connected subspace of size $\kappa$](arc-connected-closed-hull.md).
The dispersion set [restricts to that subspace](dispersion-injection-pullback.md). $\blacksquare$
