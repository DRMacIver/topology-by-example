---
name: Countable traces after adding Cohen reals
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenRowTraces.joint_extension
references:
  - source: juhasz-soukup-szentmiklossy-1996-cohen
    locator: '§3, the reduction lemma and its proof'
    note: Thinning a matrix of names to isomorphic rows.
---
## Statement

Let $M$ be a countable transitive model of ZFC and the
[generalised continuum hypothesis](../axioms/gch.md). Put $\kappa=\omega_2^M$. If $G$ is generic over
$M$ for the forcing adding $\kappa$ Cohen reals, then $M[G]$ satisfies
the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).

## Proof

Conditions are finite partial functions from $\kappa\times\omega$ to
$\{0,1\}$, ordered by extension. This forcing has the countable chain
condition and preserves cardinals. The generic reals give
$\mathfrak c\ge\kappa$. Every real has a
[nice name with countable support](cohen-countable-support.md).
There are at most $\kappa^{\aleph_0}=\kappa$ such names in $M$ by
GCH, giving equality. Moreover, any $\aleph_1$ meagre subsets of
Cantor space are covered by $\aleph_1$ closed nowhere dense sets.
The codes of the latter, each a real, have names using altogether
at most $\aleph_1$ coordinates. A Cohen real at a fresh coordinate
avoids every one of these closed sets, by density. Hence
$\operatorname{cov}(\mathcal M)>\aleph_1$.

Fix $(A_\xi)_{\xi<\kappa}$ in $M[G]$. Use the thinning argument for
[independent rows](cohen-independent-submatrix.md), with one column.
This gives in $M$ a set $J$ of size $\aleph_2$ such that the supports
$S_\xi$ of the nice names for $\xi\in J$ form a $\Delta$-system with
root $R$. Between any two of them there is a bijection fixing $R$
that carries the antichain witnessing $n\in A_\xi$ to the corresponding
antichain in the other name, for each $n$.

For $\xi\in J$ and $p\in G$ let $E(\xi,p)$ consist of the integers
$n$ for which some witness for $n\in A_\xi$ is compatible with $p$
and agrees with the generic bits on $R$. As in the independent rows
argument, $E(\xi,p)$ contains cofinally many $A_\eta$. Only countably
many different sets $E(\xi,p)$ arise. Indeed, transport the restriction
of $p$ to $S_\xi\times\omega$ to a single fixed support. This
preserves the trace, and the fixed support admits only countably
many finite assignments. Take the resulting traces as $\mathcal L$.

Suppose each $W_k\subseteq\mathbb N$ meets every trace. Take a nice
name for the sequence $(W_k)$ and choose $\xi\in J$ so that
$S_\xi\setminus R$ misses its countable support. For fixed $k$ and
any $p\in G$, take $n\in W_k\cap E(\xi,p)$. A witness in $G$ for
$n\in W_k$ and a witness as above for $n\in A_\xi$ agree wherever
both are defined, since the common coordinates belong to $R$.
Their union with $p$ is a condition.

The set of conditions extending witnesses for both memberships
for some $n$ belongs to $M$. It meets the cone below every $p\in G$,
so it meets $G$. Indeed, adjoining conditions with no extension in
this set gives a dense set in $M$, and $G$ avoids the added
conditions. Thus $A_\xi$ meets $W_k$ for every $k$. $\blacksquare$
