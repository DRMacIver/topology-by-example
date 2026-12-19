---
name: Closed cozero sets in compactly generated F-spaces omitting $\beta\mathbb N$
kind: general
concerns:
  properties: [f-space, k2-space, contains-beta-nat]
status: lean
lean: TopologyByExample.FSpace.closed_of_kTwo
---
## Statement

In a [compactly generated](../properties/k2-space.md)
[F-space](../properties/f-space.md) containing
[no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md),
every cozero set is closed.

## Proof

Otherwise some continuous $g$ from a compact Hausdorff space $K$ to
$X$ detects the failure of closedness. Use the
[compact surjection argument](f-space-cozero-compact-surjection.md)
to obtain a sequence $u$ in $K$ and a continuous map $q$ on
$\overline{g[u[\mathbb N]]}$ recording the unique ultrafilter along
which the image sequence tends to each point.

Since $K$ is compact Hausdorff, $u$ extends continuously over
$\beta\mathbb N$ by taking ultrafilter limits. Compose this extension
with $g$ to get a continuous map $b$ into $\overline{g[u[\mathbb N]]}$.
For each ultrafilter $p$ we have $q(b(p))=p$. Thus $b$ is an
embedding, a contradiction. $\blacksquare$
