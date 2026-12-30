---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, a filter with many limits from failure of pseudoradiality'
kind: general
concerns:
  properties: [k2-space, countable-tightness, pseudoradial]
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.PfaPseudoradial.many_limits
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
If a [$k_2$-space](../properties/k2-space.md) $X$ has
[countable tightness](../properties/countable-tightness.md) and fails
to be [pseudoradial](../properties/pseudoradial.md), there is a proper
[filter](../glossary/filter-and-ultrafilter.md) on $X$ converging to
each term of a sequence $(x_n)$ such that every $x_n$ has a neighbourhood
missing all the later terms.

## Proof

Take a radially closed set $B$ that is not closed and a continuous map
$g\colon K\to X$ from a compact Hausdorff space for which $g^{-1}[B]$
is not closed. Use the
[conditions in the proof for countable dimension](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md).
Write $Y_p=g[p^\circ]$. These nonempty sets decrease under strengthening.
For every $x\in Y_p$ some $q\le p$ has $Y_q$ disjoint from a neighbourhood
of $x$.

We need the following consequence of the same argument. If $Y_p\subseteq A$,
there is a $q\le p$ such that no two points of $Y_q$ have disjoint
neighbourhoods relative to $A$. Indeed, suppose every $Y_r$ for $r\le p$
contains two points separated in $A$. In the recursion of length $\omega_2$
in that proof, use $p$ as the initial condition and $A$ as the fixed
subspace. When choosing $w_\xi$ and refining $p_2$, take $W_\xi$ to be
a relatively open neighbourhood in $A$ of the first point, and $V_\xi$
an open neighbourhood in $X$ of the second, disjoint from $W_\xi$.
Take $w_\xi\in p_2^\circ$ mapping to the first point and shrink the
condition into $g^{-1}[V_\xi]$. This suffices for the
[large set argument](pfa-sequence-from-large-sets.md), which uses
openness of $W_\xi$ in $A$. The final contradiction to countable
tightness uses only that $V_\xi$ is open in $X$ and misses $W_\xi$.

Start with any condition $p_0$ and the filter $\mathcal F_0=\{X\}$.
At step $n$, every point of $Y_{p_n}$ is a cluster point of
$\mathcal F_n$. Take $A$ to be the set of all its cluster points.
Choose $q\le p_n$ as above and $x_n\in Y_q$. Adjoin the neighbourhoods
of $x_n$ to $\mathcal F_n$ to generate $\mathcal F_{n+1}$. It is proper
because $x_n$ is a cluster point.

Every $y\in Y_q$ is still a cluster point. Indeed, an open neighbourhood
of $y$ and an open neighbourhood of $x_n$ have a common point of $A$.
Their intersection therefore meets every member of $\mathcal F_n$.
Choose $p_{n+1}\le q$ with $Y_{p_{n+1}}$ missing a neighbourhood of
$x_n$. This completes the recursion. The union of the increasing
sequence of filters is proper and converges to every $x_n$, as
required. $\blacksquare$
