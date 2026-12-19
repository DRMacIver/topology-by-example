---
name: A bound on closed discrete sets in weakly Lindelöf countably paracompact spaces
kind: implication
hypotheses: [weakly-lindelof, countably-paracompact, weight-at-most-c]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.no_large_discrete_of_countablyParacompact
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md)
[countably paracompact](../properties/countably-paracompact.md) space
of [weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[no closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Fix a base $\mathcal B$ of size at most $\mathfrak c$. Given open sets
$G,H$ with $\overline G\subseteq H$, cover the space by basic open sets
contained in $H$ or disjoint from $\overline G$. Choose a countable
subfamily with dense union and retain just those members contained
in $H$. The resulting family $\mathcal C$ satisfies
$$
G\subseteq\overline{\bigcup\mathcal C}\subseteq\overline H,
$$
since every nonempty open subset of $G$ meets a retained member.

Suppose $D$ is closed discrete and $|D|\ge\mathfrak c$. Consider all
sequences $a=(\mathcal C_n)$ of countable subfamilies of $\mathcal B$
for which the sets $T_n(a)=\overline{\bigcup\mathcal C_n}$ have empty
intersection. There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$
such sequences, so assign each a distinct point $d_a\in D$. Put
$$
F_n=\{d_a:d_a\in T_k(a)\text{ for every }k<n\}.
$$
These closed sets decrease to the empty set by injectivity.

A decreasing sequence of closed sets with empty intersection has a
decreasing open expansion whose closures have empty intersection.
Indeed, take a locally finite open refinement of the cover by their
complements and unite the members meeting the $n$th closed set. Each
point has a neighbourhood meeting only finitely many members, all of
which miss the $n$th closed set for sufficiently large $n$.

Apply this twice, first to $(F_n)$ and then to the closures of the
first expansion. We get open sets $G_n,H_n$ with
$F_n\subseteq G_n\subseteq\overline{G_n}\subseteq H_n$ and
$\bigcap_n\overline{H_n}=\varnothing$. Choose $\mathcal C_n$ for
$G_n,H_n$ as above. The resulting sequence $a$ has an assigned point.
But $d_a\in T_n(a)$ for every $n$ by induction, since membership at all
earlier stages puts $d_a$ in $F_n\subseteq T_n(a)$. This is impossible. $\blacksquare$
