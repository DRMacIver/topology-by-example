---
name: Every discrete-domain bijection onto the convergent sequence is continuous
status: lean
lean: TopologyByExample.BookConvergentSequence.bijection_from_discrete
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

Let $H_0 = \{0\} \cup \{1/n : n \ge 1\}$ carry the subspace topology of $\mathbb{R}$. If $X$ is an
infinite discrete space and $f : X \to H_0$ is a bijection, then $f$ is continuous, yet $X$ and
$H_0$ are not homeomorphic.

## Proof

Every map from a discrete space is continuous, so $f$ is continuous. On the other hand, $H_0$ is
compact (in any open cover of $H_0$, a member containing $0$ contains all but finitely many points
$1/n$), whereas an infinite discrete space $X$ is not compact (its cover by singletons has no
finite subcover). Since compactness is preserved by homeomorphisms, $X$ and $H_0$ are not
homeomorphic. $\blacksquare$
