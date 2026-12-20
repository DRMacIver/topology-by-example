---
name: Čech-complete $k$-Menger spaces are hemicompact
kind: implication
hypotheses: [cech-complete, k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.cechComplete_kMenger_iff
lean_proof: TopologyByExample.CoverGames.cechComplete_kMenger_iff.mp h2
---
## Statement

Every [Čech-complete](../properties/cech-complete.md)
[$k$-Menger](../properties/k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

Write the space as $X=\bigcap_n G_n$ with $G_n$ open in a compact
Hausdorff space $Y$. For $x\in X$, choose open neighbourhoods $V_n$ of
$x$ in $Y$ with $\overline{V_0}\subseteq G_0$ and
$\overline{V_{n+1}}\subseteq V_n\cap G_{n+1}$ by regularity.
Then $K=\bigcap_n\overline{V_n}$ is compact, contains $x$ and lies in
$X$. The sets $V_n\cap X$ form an outer base for $K$. Indeed, if an
open set $O$ of $Y$ contains $K$, the decreasing compact sets
$\overline{V_n}\setminus O$ have empty intersection, so some one is
empty. Apply the [criterion for spaces of pointwise countable type](pointwise-countable-type-k-menger-hemicompact.md).
$\blacksquare$
