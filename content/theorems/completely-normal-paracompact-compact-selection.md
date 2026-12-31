---
name: 'Strict Fréchet selection via specialization chains'
kind: general
concerns:
  properties: [completely-normal, locally-compact, hereditarily-paracompact, alpha-1, strictly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.NormalLimits.selection
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md),
[completely normal](../properties/completely-normal.md) and
[hereditarily paracompact](../properties/hereditarily-paracompact.md).
If the generic points of each singleton closure, that is, the points with
the same closure as the singleton, form a relative $G_\delta$, then $X$ has [$\alpha_1$](../properties/alpha-1.md) and
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

For each ultrafilter converging to $x$, the
[compact neighbourhoods controlling its limits](completely-normal-compact-chain-test.md)
belong to the ultrafilter. By [hereditary paracompactness](compact-ultrafilter-limits-paracompact.md),
$X$ is Fréchet–Urysohn. In particular it has countable tightness.

Every closed separable subspace $C$ is locally compact, completely
normal and countably tight. It is hereditarily paracompact, hence
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Countable tightness in $C$ gives the required
[relative $G_\delta$ condition](completely-normal-specialization-chains.md),
so $C$ is [first countable](completely-normal-locally-lindelof-character.md).
The [closed separable subspace test](alpha-countable-closure-selection.md)
gives both conclusions. $\blacksquare$
