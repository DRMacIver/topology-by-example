---
name: Uncountable Johnstone dcpo
aliases: ['$\omega_1$-Johnstone dcpo']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the uncountable Johnstone dcpo
---
## Definition

An $\omega_1$-indexed variant of Johnstone's [directed-complete partial order](../../glossary/dcpo.md) consisting of pairs $(\alpha, \beta)$ and top elements $(\alpha, \infty)$ for $\alpha, \beta < \omega_1$, endowed with its [Scott topology](../../glossary/scott-topology.md).

## Description

Unlike the countable Johnstone dcpo (which is not well-filtered), this $\omega_1$-variant is a $T_0$, well-filtered Scott space that fails to be sober.
