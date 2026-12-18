---
name: Crowded Arens space over the rationals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ArensRationals
  module: TopologyByExample.Spaces.CountableFullyNormalWave2
forms:
  subject: the crowded Arens space over the rationals
---
## Definition

The **crowded Arens space over the rationals** has underlying set $\{\ast\} \sqcup \mathbb{N} \sqcup (\mathbb{N} \times \mathbb{N} \times \mathbb{Q})$. Each leaf $\{n\} \times \{m\} \times \mathbb{Q}$ carries the standard rational topology as an open subspace; basic neighbourhoods of $n \in \mathbb{N}$ take the form $\{n\} \cup \{(n, m, q) : m \ge M,\, q \in \mathbb{Q}\}$; and basic neighbourhoods of $\ast$ take the form $\{\ast\} \cup \{n : n \ge N\} \cup \{(n, m, q) : n \ge N,\, m \ge M_n,\, q \in \mathbb{Q}\}$.

## Description

It is a [countable](countable.md), [T₁](t1.md), [regular](regular.md) (hence fully normal), [sequential](sequential.md) space with no isolated points (hence [not of second category](second-category.md)) that is [not Fréchet–Urysohn](frechet-urysohn.md) at the apex $\ast$.
