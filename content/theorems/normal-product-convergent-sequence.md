---
name: A convergent sequence in a normal product forces countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_normalSpace_prod_of_tendsto
concerns:
  properties: [normal, countably-paracompact]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 18, Corollary 4.3, p. 802
    note: related normal-product criterion
---
## Statement

Let $X$ and $Y$ be spaces, with $Y$ T₁. Suppose that a sequence $y_n$ in $Y$
converges to a point $z$ distinct from every $y_n$. If $X\times Y$ is normal,
then $X$ is countably paracompact.

## Proof

Let $F_n$ be decreasing closed subsets of $X$ with empty intersection. Put
$$A=\bigcup_n F_n\times\{y_n\},\qquad B=X\times\{z\}.$$
The family defining $A$ is locally finite: at any first coordinate $x$,
a neighbourhood disjoint from some $F_N$ misses every term with index at
least $N$. Thus $A$ is closed, as is $B$, and they are disjoint.
Normality gives an open $U$ containing $A$ whose closure misses $B$.

Put $G_n=\{x:(x,y_n)\in U\}$. These are open and contain $F_n$.
If $x$ belonged to every $\overline{G_n}$, continuity of
$x'\mapsto(x',y_n)$ would put every $(x,y_n)$ in $\overline U$.
Their limit $(x,z)$ would also belong to $\overline U$, contradicting its
disjointness from $B$. Hence $\bigcap_n\overline{G_n}$ is empty.
The [closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md)
gives countable paracompactness of $X$. $\blacksquare$
