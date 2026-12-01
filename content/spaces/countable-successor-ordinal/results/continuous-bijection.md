---
name: A continuous bijection from a discrete space
status: lean
lean: TopologyByExample.BookIllustrations.harmonic_bijection
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

Let $H_0=\{0\}\cup\{1/n:n\geq1\}$, a real subspace homeomorphic to
the convergent sequence $[0,\omega]$. The map $e:\mathbb N\to H_0$ given
by $e(0)=0$ and $e(n+1)=1/(n+1)$ is a continuous bijection. Nevertheless,
$\mathbb N$ with the discrete topology is not homeomorphic to $H_0$.

## Proof

Every point of $H_0$ occurs exactly once, and a map from a discrete space is
continuous. The convergent sequence together with its limit is compact.
The infinite discrete space $\mathbb N$ is not compact, as its singleton
cover has no finite subcover. A homeomorphism would preserve compactness.
$\blacksquare$
