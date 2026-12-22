---
name: Traces of complementary pieces in the Hilbert cube
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, connected]
status: lean
lean: TopologyByExample.Unknot.TracePartition.permutation
references:
  - {source: van-mill-2008-rigid-open, locator: 'Theorem 4.1, Claim 1, p. 96', note: 'The graph argument for compact pieces.'}
---
## Statement

Let $X$ be a subspace of the [Hilbert cube](../spaces/hilbert-cube/index.md)
$Q$ containing $P=(0,1]^{\mathbb N}$. Suppose $Q\setminus X$ has a
countable partition $(L_i)_{i\in I}$ into nonempty relatively closed sets.
Suppose also that any two points of $L_i$ lie in a common compact connected
subset of $L_i$.

Call $\overline{L_i}\cap X$ the **trace** of $L_i$, taking the closure
in $Q$. For every homeomorphism $h$ of $X$ there is a permutation $\sigma$
of $I$ such that
$$
  h(\overline{L_i}\cap X)=\overline{L_{\sigma(i)}}\cap X
  \qquad(i\in I).
$$

## Proof

Let $R\subseteq Q\times Q$ be the closure of the graph of $h$.
Both projections are onto by compactness and density. For $x\in X$,
continuity gives $R[x]=\{h(x)\}$. Applying this also to the inverse shows
that fibres over $Q\setminus X$ miss $X$. For every open $V$ the set
$\{x:R[x]\subseteq V\}$ is open, since its complement is the projection
of a compact set.

Each fibre is connected. Otherwise two disjoint open sets $V,W$ would
cover a fibre $R[x]$ and both meet it. Choose a convex basic open box $B$
about $x$ such that every fibre over $B$ lies inside $V\cup W$. The graph
of $h$ restricted to $P$ is dense in $R$, so $h(B\cap P)$ meets both
$V$ and $W$. This contradicts the connectedness of $B\cap P$.

For every compact connected $C\subseteq Q$ the union $R[C]$ of the fibres
over $C$ is compact by projection and connected. Indeed, a separation
by disjoint open sets would separate $C$ according to which open set
contained the entire fibre.

Any compact connected subset of $Q\setminus X$ lies in one piece by
[Sierpiński's theorem](sierpinski-theorem.md), applied to its intersections
with the pieces. Consequently $R[L_i]$ lies in a single $L_{\sigma(i)}$.
To see this, join any pair of points of $L_i$ in a compact connected
subset of $L_i$ and apply the preceding paragraph. The inverse relation
gives the inverse index map, since every fibre is nonempty.

If $x\in\overline{L_i}\cap X$, every neighbourhood of $h(x)$ contains all
fibres over some neighbourhood of $x$. In particular it meets
$L_{\sigma(i)}$. The same argument for $h^{-1}$ gives equality of the
traces as claimed. $\blacksquare$
