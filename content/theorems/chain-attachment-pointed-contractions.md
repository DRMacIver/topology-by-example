---
name: Pointed contractions at every point survive finite chain attachments
kind: general
concerns: {properties: [pointed-contractions, contractible]}
status: lean
lean: TopologyByExample.ChainAttachment.pointed_iff
---
## Statement

Make the [chain attachments](artinian-chain-attachments.md) to any
space $X$ using the description by open sets. The resulting space
$Y$ admits [pointed contractions at every point](../properties/pointed-contractions.md)
if and only if $X$ does.

## Proof

Sending each chain to its mark gives a retraction $r:Y\to X$.
A contraction of $Y$ fixing a point of $X$ restricts to one of $X$
after composition with $r$.

For the converse, first observe that the identity of $Y$ is homotopic
to $r$ followed by inclusion, fixing $X$ throughout. Replace each
$q_{i,j}$ by $q_{i,\min(j,m)}$, then send the whole chain to $a_i$.
The intermediate map is continuous and pointwise below both the
identity and the final map. Whenever $f\le g$ pointwise, use $f$
until the last instant and $g$ at that instant. This gives a homotopy
because every open set containing $g(z)$ contains $f(z)$.

For a basepoint in $X$, follow this deformation by a contraction of
$X$ fixing the basepoint. For a basepoint $q_{i,p}$, leave the $i$th
chain fixed during the deformation and contract $X$ to $a_i$ fixing
that mark, still leaving the $i$th chain fixed.

To check continuity of the latter homotopy, send each point to its
path, with the compact-open topology on paths. On $X$ this is the
continuous adjoint of the chosen contraction. On other chains use
the paths of their marks. On the selected chain use constant paths,
which respect the order of the chain and its link with $a_i$ since
the path of $a_i$ is constant. This defines a continuous map to the
path space by the description of the open sets. Evaluation is continuous
since the parameter interval is locally compact Hausdorff.

Finally send $q_{i,j}$ to $q_{i,\min(j,p)}$ and everything off that
chain to $q_{i,\min(m,p)}$. This continuous map lies pointwise below
both the map just obtained and the constant map at $q_{i,p}$.
The same two homotopies complete the contraction fixing $q_{i,p}$.
