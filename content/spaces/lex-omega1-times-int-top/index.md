---
name: 'Lexicographic $\omega_1 \times \mathbb{Z}$ with a top point'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.LexOmegaOneIntTop
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: 'the lexicographic order $\omega_1 \times \mathbb{Z}$ with a top point'
---
## Definition

The linearly ordered set $(\omega_1 \times_{\mathrm{lex}} \mathbb{Z}) \cup \{\top\}$ obtained by adjoining a greatest element $\top$ above the lexicographic product $\omega_1 \times \mathbb{Z}$, endowed with its order topology.

## Description

Every point other than $\top$ has both an immediate predecessor and an immediate successor, so every point below $\top$ is isolated and the space is hereditarily paracompact. However, $\top$ has uncountable cofinality $\omega_1$, so the space is not first countable.
