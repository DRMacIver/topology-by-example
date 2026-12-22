---
name: Cover games on a private extension
kind: transfer
operator: private-extension
clauses:
  - [~result.menger, arg1.menger]
  - [result.menger, ~arg1.menger]
  - [~result.strategically-menger, arg1.strategically-menger]
  - [result.strategically-menger, ~arg1.strategically-menger]
  - [~result.2-markov-menger, arg1.2-markov-menger]
  - [result.2-markov-menger, ~arg1.2-markov-menger]
  - [~result.markov-menger, arg1.markov-menger]
  - [result.markov-menger, ~arg1.markov-menger]
  - [~result.rothberger, arg1.rothberger]
  - [result.rothberger, ~arg1.rothberger]
  - [~result.strategically-rothberger, arg1.strategically-rothberger]
  - [result.strategically-rothberger, ~arg1.strategically-rothberger]
  - [~result.markov-rothberger, arg1.markov-rothberger]
  - [result.markov-rothberger, ~arg1.markov-rothberger]
  - [~result.omega-menger, arg1.omega-menger]
  - [result.omega-menger, ~arg1.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [result.omega-rothberger, ~arg1.omega-rothberger]
  - [~result.k-menger, arg1.k-menger]
  - [result.k-menger, ~arg1.k-menger]
  - [~result.strategically-k-menger, arg1.strategically-k-menger]
  - [result.strategically-k-menger, ~arg1.strategically-k-menger]
  - [~result.markov-k-menger, arg1.markov-k-menger]
  - [result.markov-k-menger, ~arg1.markov-k-menger]
  - [~result.k-rothberger, arg1.k-rothberger]
  - [result.k-rothberger, ~arg1.k-rothberger]
  - [~result.strategically-k-rothberger, arg1.strategically-k-rothberger]
  - [result.strategically-k-rothberger, ~arg1.strategically-k-rothberger]
  - [~result.markov-k-rothberger, arg1.markov-k-rothberger]
  - [result.markov-k-rothberger, ~arg1.markov-k-rothberger]
  - [~result.omega-lindelof, arg1.omega-lindelof]
  - [result.omega-lindelof, ~arg1.omega-lindelof]
  - [~result.k-lindelof, arg1.k-lindelof]
  - [result.k-lindelof, ~arg1.k-lindelof]
status: lean
lean: TopologyByExample.PrivateExtension.wins_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.wins_iff.mp,
  TopologyByExample.PrivateExtension.wins_iff.mpr,
  TopologyByExample.PrivateExtension.countableSubcover_iff.mp,
  TopologyByExample.PrivateExtension.countableSubcover_iff.mpr,
  TopologyByExample.PrivateExtension.countableSubcover_iff.mp,
  TopologyByExample.PrivateExtension.countableSubcover_iff.mpr⟩
---
## Statement

For each of the following properties, the [private extension](../operators/private-extension.md) $P(X)$ has the property if and only if $X$ has it:
[Menger](../properties/menger.md) with its [strategic](../properties/strategically-menger.md),
[2-Markov](../properties/2-markov-menger.md) and [Markov](../properties/markov-menger.md) forms; [Rothberger](../properties/rothberger.md) with its
[strategic](../properties/strategically-rothberger.md) and [Markov](../properties/markov-rothberger.md) forms;
[ω-Menger](../properties/omega-menger.md) and [ω-Rothberger](../properties/omega-rothberger.md); [$k$-Menger](../properties/k-menger.md) with its [strategic](../properties/strategically-k-menger.md) and
[Markov](../properties/markov-k-menger.md) forms; [$k$-Rothberger](../properties/k-rothberger.md) with its
[strategic](../properties/strategically-k-rothberger.md) and [Markov](../properties/markov-k-rothberger.md) forms;
[ω-Lindelöf](../properties/omega-lindelof.md) and [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Let $\pi:P(X)\to X$ be the projection and let $i$ be the inclusion of $X$. Both are continuous and $\pi\circ i$ is the
identity. If $V\subseteq P(X)$ is open, then $\pi^{-1}(V\cap X)\subseteq V$. In each game the second player must cover
all the test sets, which are the singletons, the finite sets or the compact sets. Continuous maps send test sets to
test sets of the same kind.

*From $P(X)$ to $X$.* Replace a cover $\mathcal U$ of $X$ by $\{\pi^{-1}(U):U\in\mathcal U\}$. Every test set of $P(X)$
lies in a member of this cover because its projection lies in a member of $\mathcal U$. If
$i(S)\subseteq\pi^{-1}(U)$, then $S\subseteq U$.

*From $X$ to $P(X)$.* Replace a cover $\mathcal U$ of $P(X)$ by $\{U\cap X:U\in\mathcal U\}$. Every test set of $X$ lies in
a member of this cover. For a test set $S\subseteq P(X)$ with $\pi(S)\subseteq U\cap X$ we get
$S\subseteq\pi^{-1}(U\cap X)\subseteq U$.

A proper open subset is replaced by a proper subset in both directions. In the second direction this holds because
$X\subseteq U$ implies $U=P(X)$. The replacement depends only on the cover that is played, so selections and
strategies of every kind transfer in both directions. The same replacement transfers countable subfamilies.
$\blacksquare$
