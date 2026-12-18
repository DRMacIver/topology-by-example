---
name: "Degree-one maps constant outside a prescribed open set"
kind: general
concerns: {spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.pinch
---
## Statement

For every nonempty open subset $U$ of the [circle](../spaces/circle/index.md)
there is a continuous map $f:S^1\to S^1$ homotopic to the identity with
$f(z)=1$ for $z\notin U$.

## Proof

Cut the circle at any point of $U$. On the remaining open arc the
argument has a continuous real branch. Restrict this branch to the
closed set $S^1\setminus U$ and extend to a continuous real function
$g$ on the circle by the Tietze extension theorem. Then
$f(z)=z\exp(-i g(z))$ equals $1$ outside $U$. Replacing $g$ by
$(1-t)g$ gives a homotopy to the identity. $\blacksquare$
