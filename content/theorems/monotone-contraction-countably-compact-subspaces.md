---
name: 'Countably compact subspaces of semilocally contractible monotonically normal spaces'
kind: general
concerns:
  properties: [countably-compact, semilocally-contractible, monotonically-normal, strictly-frechet-urysohn, alpha-1]
status: lean
lean: TopologyByExample.MonotoneContraction.countablyCompactSubspace
---
## Statement

Suppose that $X$ is [monotonically normal](../properties/monotonically-normal.md)
and [semilocally contractible](../properties/semilocally-contractible.md).
Every continuous injection $Y\to X$ from a
[countably compact](../properties/countably-compact.md) space is a closed
embedding. Moreover, $Y$ is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) and
has [property $\alpha_1$](../properties/alpha-1.md).

In particular every compact, locally contractible, monotonically normal
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The ambient space is
[strongly KC](monotonically-normal-semilocally-contractible-imply-strongly-kc.md).
A closed subset of $Y$ is countably compact, so its image is countably
compact and therefore closed in $X$. This proves the closed embedding
assertion. The two selection conclusions now follow from the
[theorem for countably compact neighbourhoods](monotone-normality-countably-compact-neighbourhood-selection.md).

For the particular case, local contractibility gives
[$LC$](locally-contractible-implies-lc.md) and hence
[semilocal contractibility](lc-implies-semilocally-contractible.md).
Apply the theorem to the identity map and take all rows in the strict
Fréchet selection property equal. $\blacksquare$
