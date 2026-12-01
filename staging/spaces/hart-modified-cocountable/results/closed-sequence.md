---
name: The attached convergent sequence is a closed subspace
status: lean
lean: TopologyByExample.HartModifiedCocountable.isClosedEmbedding_right
---
## Statement

The inclusion of $Z$ is a closed embedding.

## Proof

The inclusion is continuous by the open-trace condition in the definition.
If $F$ is closed in $Z$, then $X\setminus F$ has countable complement and
open trace $Z\setminus F$ on $Z$, so $F$ is closed in $X$.
Thus the inclusion is continuous, injective, and closed. $\blacksquare$
