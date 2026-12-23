---
name: Selection principles for ω-covers pass from a Bernstein extension to both spaces
kind: transfer
operator: bernstein-extension
clauses:
  - [~result.omega-menger, arg1.omega-menger]
  - [~result.omega-menger, arg2.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [~result.omega-rothberger, arg2.omega-rothberger]
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~result.omega-choose-groupable, arg2.omega-choose-groupable]
status: lean
lean: TopologyByExample.BernsteinExtension.wins_left
lean_proof: >-
  ⟨TopologyByExample.BernsteinExtension.wins_left, TopologyByExample.BernsteinExtension.wins_right,
  TopologyByExample.BernsteinExtension.wins_left, TopologyByExample.BernsteinExtension.wins_right,
  TopologyByExample.BernsteinExtension.omegaChooseGroupable_left,
  TopologyByExample.BernsteinExtension.omegaChooseGroupable_right⟩
---
## Statement

If the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [ω-Menger](../properties/omega-menger.md), then so are $X$ and $N$. The same holds for the [ω-Rothberger](../properties/omega-rothberger.md) property and for the property that every open ω-cover has a [groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

The space $X$ and the copies of $N$ are closed subspaces of the extension. The property of having groupable ω-subcovers
[passes to closed subspaces](groupable-closed-subspaces.md).

Let $A$ be a closed subspace of an ω-Menger space $Y$. If $\mathcal U$ is an ω-cover of $A$, then the sets $U\cup(Y\setminus A)$ with
$U\in\mathcal U$ are proper open subsets of $Y$ and form an ω-cover of $Y$. Their traces on $A$ are the members of $\mathcal U$. So an
ω-cover of $Y$ formed by selected sets has as traces selected members of the given ω-covers of $A$, and these form an ω-cover of $A$.
The number of selected sets does not change, so the argument also works for ω-Rothberger spaces. $\blacksquare$
