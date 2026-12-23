---
name: Selection principles pass from an Alexandroff duplicate to the space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.menger, arg1.menger]
  - [~result.strategically-menger, arg1.strategically-menger]
  - [~result.markov-menger, arg1.markov-menger]
  - [~result.rothberger, arg1.rothberger]
  - [~result.strategically-rothberger, arg1.strategically-rothberger]
  - [~result.markov-rothberger, arg1.markov-rothberger]
  - [~result.omega-lindelof, arg1.omega-lindelof]
  - [~result.omega-menger, arg1.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.wins_reflect
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.countableSubcover_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect,
  TopologyByExample.AlexandroffDuplicate.wins_reflect⟩
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has one of the following properties, then so
does $X$: [Menger](../properties/menger.md) and [Rothberger](../properties/rothberger.md), with their strategic
([Menger](../properties/strategically-menger.md), [Rothberger](../properties/strategically-rothberger.md)) and Markov
([Menger](../properties/markov-menger.md), [Rothberger](../properties/markov-rothberger.md)) forms,
[ω-Lindelöf](../properties/omega-lindelof.md), [ω-Menger](../properties/omega-menger.md) and
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Let $\pi:D(X)\to X$ be the projection and $i(x)=(x,0)$. Both maps are continuous and $\pi\circ i$ is the identity.
Replace a cover $\mathcal U$ of $X$ by the cover $\{\pi^{-1}(U):U\in\mathcal U\}$ of $D(X)$. If $\mathcal U$ is an
ω-cover, then so is the new cover, because the projection of a finite set is finite and $\pi^{-1}(U)=D(X)$ only for
$U=X$. If a set $\pi^{-1}(U)$ contains $i(S)$, then $U$ contains $S$. So selections and strategies for $D(X)$ give
selections and strategies for $X$. $\blacksquare$
