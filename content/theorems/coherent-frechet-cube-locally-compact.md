---
name: A Fréchet–Urysohn cube forces local compactness in coherent core-compact d-spaces
kind: general
concerns:
  properties: [coherent, core-compact, d-space, frechet-urysohn, locally-compact]
  operators: [product]
status: lean
lean: TopologyByExample.locallyCompactSpace_of_frechet_cube
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md) [$d$-space](../properties/d-space.md).
If $X^3$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
then $X$ is [locally compact](../properties/locally-compact.md).

## Proof

We replace the simultaneous play in the
[proof for $W$-spaces](coherent-core-compact-d-space-w-space-implies-locally-compact.md)
by a sequence chosen in three coordinates. Let an ultrafilter $\mathcal F$
miss its set $D$ of limits. If two limits $x,y$ have no common upper bound
in $D$, compactness of $\uparrow x\cap\uparrow y$ gives a closed
$C\in\mathcal F$ disjoint from this intersection, by the
[finite subcover argument](coherent-directed-ultrafilter-limits.md).
Put $K=C\setminus D$. For each $t\in K$ fix a closed $E(t)\in\mathcal F$
missing $t$.

Every member of $\mathcal F$ contains a sequence tending to both $x$ and
$y$. Indeed, its diagonal has $(x,y)$ in its closure, and the square
embeds as a subspace of the cube. Recursively take row $n$ of an array
$(b_{ij})$ to be such a sequence in
$$K\cap\bigcap_{i,j<n} E(b_{ij}).$$

No entry lies above both limits. Some $w\in\{x,y\}$ therefore has a
subsequence $(v_i)$ of the first row avoiding $\uparrow w$. This
subsequence tends to $w$. The triples $(b_{ij},b_{ij},v_i)$ have
$(x,y,w)$ in their closure. First take $i$ large enough for the third
coordinate, then take $j$ large enough for the first two. Choose a
sequence of these triples tending to $(x,y,w)$, with indices
$(r_n,c_n)$. Then $r_n$ tends to infinity since $w$ has a neighbourhood
missing any prescribed finite initial segment of $(v_i)$.

The sequence $s_n=b_{r_n c_n}$ tends to both limits. For each $k$ it
eventually lies in $E(s_k)$, since eventually $r_n>\max(r_k,c_k)$.
Thus no term is a cluster point. As in the $W$-space proof, coherence
applied to the saturations of the range with each limit adjoined gives
a cluster point in $C$ above both $x$ and $y$, a contradiction. The
same way-below argument there now gives a compact neighbourhood inside
each prescribed open neighbourhood. $\blacksquare$
