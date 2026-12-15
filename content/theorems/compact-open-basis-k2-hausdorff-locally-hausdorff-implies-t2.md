---
name: 'Locally Hausdorff $k_2$-Hausdorff spaces with a basis of compact open sets are Hausdorff'
kind: implication
hypotheses: [compact-open-basis, k2-hausdorff, locally-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.SatF.t2Space_of_k2h_locallyHausdorff_prespectral
---
## Statement

A $k_2$-Hausdorff, locally Hausdorff space with a basis of compact open sets is Hausdorff. More generally,
in a $k_2$-Hausdorff space two distinct points that each have a compact Hausdorff neighbourhood have
disjoint neighbourhoods.

## Proof

*The general statement.* Let $x \neq y$ have compact Hausdorff neighbourhoods $U$ and $V$, and suppose
every neighbourhood of $x$ meets every neighbourhood of $y$. Let $D = \{(u,v) \in U \times V : u = v\}$ and
let $K$ be its closure in the compact Hausdorff space $U \times V$; then $K$ is compact Hausdorff.
Every neighbourhood of $(x,y)$ in $U \times V$ contains $(N \cap U) \times (M \cap V)$ for neighbourhoods
$N$ of $x$ and $M$ of $y$, and a point $w \in N \cap M$ gives $(w,w) \in D$ inside it; hence $(x,y) \in K$.

The two projections $K \to X$ are continuous, so by $k_2$-Hausdorffness the set where they agree is
closed in $K$. It contains $D$, which is dense in $K$, so it is all of $K$. At $(x,y) \in K$ this gives
$x = y$, a contradiction.

*The corollary.* Let $x \in X$. By local Hausdorffness $x$ has a Hausdorff neighbourhood $S$, and since the
compact open sets form a basis there is a compact open $K$ with $x \in K \subseteq \operatorname{int} S$.
As a subspace of the Hausdorff space $S$, $K$ is a compact Hausdorff neighbourhood of $x$. Thus every point
has a compact Hausdorff neighbourhood, and any two distinct points have disjoint neighbourhoods by the
general statement. $\blacksquare$
