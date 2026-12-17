---
name: Stationary staircase
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.StationaryStaircase.not_countablyMetacompactSpace)"}
lean:
  type: TopologyByExample.StationaryStaircase
  module: TopologyByExample.Spaces.StationaryStaircase
forms:
  subject: the stationary staircase
---
## Definition

Partition the countable ordinals into countably many stationary sets $S_0, S_1, S_2, \dots$, and say that the ordinals in $S_k$ have *level* $k$. The stationary staircase is the set $\omega_1$ with the topology in which a set $U$ is open when every $a \in U$ of level $k + 1$, other than $0$, has some $c < a$ such that every point of level $k$ in the interval $(c, a)$ lies in $U$. The points of level $0$, and the ordinal $0$, are isolated.

## Description

Initial segments are clopen, so the stationary staircase is [totally separated](totally-separated.md). It is [not countably metacompact](countably-metacompact.md): the closed sets $F_n = \bigcup_{k \ge n} S_k$ decrease to the empty set, but by the pressing-down lemma every open set containing $F_n$ contains all points of level $0$ above some ordinal, so countably many such open sets always have a common point. It has $\aleph_1$ points.
