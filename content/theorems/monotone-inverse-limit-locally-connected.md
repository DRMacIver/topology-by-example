---
name: Local connectedness of monotone inverse limits
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.locallyConnectedSpace_of_monotone
references:
- source: nadler-continuum-theory
  locator: 8.47, p. 137
---
## Statement

A continuous map is *monotone* if each of its fibres is connected.
A sequential inverse limit of compact Hausdorff locally connected spaces
with surjective monotone bonding maps is locally connected.

## Proof

Write $L$ for the inverse limit and $\pi_n$ for its projections. Fix $x\in L$.
The fibre of $\pi_n$ through $x$ is a restricted inverse limit: through index
$n$ fix the coordinates of $x$, and thereafter take successive preimages
under the bonding maps. These coordinate restrictions are compact and
connected. Connectedness follows successively from the
[connected-preimage theorem](closed-monotone-map-connected-preimages.md),
using surjectivity at each step. The restricted limit is therefore
[connected](sequential-inverse-limit-connected.md). An empty fibre is
connected as well. Thus every projection is monotone.

Let $U$ be a neighbourhood of $x$ and put $K=L\setminus\operatorname{int}U$.
The set $K$ is compact and does not contain $x$. Since compact subsets are
[determined by their projections](compact-subsets-inverse-limit-projections.md),
there is an $n$ with $\pi_n(x)\notin\pi_n(K)$. The open set
$V=X_n\setminus\pi_n(K)$ contains $\pi_n(x)$ and satisfies
$\pi_n^{-1}(V)\subseteq U$. Choose a connected open neighbourhood
$W\subseteq V$ of $\pi_n(x)$. The projection is closed and
[surjective](sequential-inverse-limit-projections.md), so the
connected-preimage theorem makes $\pi_n^{-1}(W)$ a connected open
neighbourhood of $x$ inside $U$. If $L$ is empty, local connectedness
holds without choosing a point. $\blacksquare$
