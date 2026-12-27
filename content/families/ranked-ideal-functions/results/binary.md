---
name: 'The binary ideal as a closed subspace'
order: 1
status: lean
lean: TopologyByExample.IdealPoint.System.isClosedEmbedding_indicator
---
## Statement

For the [one-point space](../../ideal-point-spaces/index.md)
$X_{\mathcal I}=D\cup\{p\}$ of any such ideal, let $a,b$ be two
distinct points of a Hausdorff space $Y$. The functions in
$C_p(X_{\mathcal I},Y)$ with values in $\{a,b\}$ and value $a$
at $p$ form a closed copy of $\mathcal I\subseteq 2^D$.

## Proof

The two requirements are closed coordinate conditions. Since
$\{a,b\}$ is discrete, continuity at $p$ says precisely that the
set of labels taking the value $b$ is small. Its characteristic
function identifies the two subspaces coordinate by coordinate. $\blacksquare$
