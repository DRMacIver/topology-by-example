---
name: Weak Hausdorff spaces with fewer than continuum many points are totally path disconnected
kind: implication
hypotheses:
- cardinality-less-than-c
- weak-hausdorff
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SatH.totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space of
[cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) is
[totally path disconnected](../properties/totally-path-disconnected.md). Equivalently, a weak Hausdorff
space with a nonconstant path has at least $\mathfrak{c}$ points.

## Proof

Let $\gamma : [0,1] \to X$ be a path with $\gamma(0) \ne \gamma(1)$ in a weak Hausdorff space $X$, so
that the image of every compact Hausdorff space under a continuous map into $X$ is closed. Points of $X$ are
closed, being such images, and $\gamma$ is a closed map. Let $Y = \gamma([0,1])$.

We show that $Y$ is Hausdorff. Let $y_1 \ne y_2$ be points of $Y$. The fibres $\gamma^{-1}(y_1)$ and
$\gamma^{-1}(y_2)$ are disjoint closed subsets of $[0,1]$, so they have disjoint open neighbourhoods
$U_1$ and $U_2$. The sets $Y \setminus \gamma([0,1]\setminus U_i)$ are open in $Y$, because
$\gamma([0,1]\setminus U_i)$ is closed. Each contains $y_i$, since every preimage of $y_i$ lies in $U_i$.
They are disjoint: a point of $Y$ in both has all its preimages in $U_1 \cap U_2 = \varnothing$, but it has
at least one preimage.

So $Y$ is a compact Hausdorff space, connected as a continuous image of $[0,1]$, and contains the distinct
points $\gamma(0)$ and $\gamma(1)$. By Urysohn's lemma some continuous $u : Y \to [0,1]$ takes the value $0$
at $\gamma(0)$ and $1$ at $\gamma(1)$; its image is connected, hence all of $[0,1]$. Therefore $Y \subseteq X$
has at least $\mathfrak{c}$ points. Hence if $|X| < \mathfrak{c}$ every path is constant. $\blacksquare$
