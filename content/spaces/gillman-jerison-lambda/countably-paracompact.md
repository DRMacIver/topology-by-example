---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
---
## Proof

By the [closed discrete natural-number subspace](results/closed-naturals.md), $\Lambda$ is not countably compact: the cover of $\mathbb{N}$ by singletons has no finite subcover, and countable compactness is inherited by closed subspaces.

On the other hand, $\Lambda$ is completely regular as a subspace of the compact Hausdorff space $\beta\mathbb{R}$, and it is [pseudocompact](pseudocompact.md). If $\Lambda$ were countably paracompact, then since [every completely regular, pseudocompact, countably paracompact space is countably compact](../../theorems/pseudocompact-countably-paracompact-countably-compact.md), $\Lambda$ would be countably compact, a contradiction. $\blacksquare$
