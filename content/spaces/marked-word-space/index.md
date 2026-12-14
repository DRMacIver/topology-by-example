---
name: Space of marked words
aliases: []
construction: base
lean:
  type: TopologyByExample.MarkedWordSpace
  module: TopologyByExample.Spaces.MarkedWordSpace
references:
  - {source: pearl-2003-topology-proceedings-problems, locator: "Classic Problem VII, Related Problem (1), part D, p. 82", note: "asks for a submetrizable pseudonormal space that is not countably metacompact"}
forms:
  subject: the space of marked words
---
## Definition

Let $\kappa = \aleph_\omega$ and let the alphabet be $\mathbb{N} \times \kappa$. Fix an injective
coding of pairs $(n, v)$, with $n \in \mathbb{N}$ and $v$ a letter, by letters, called *markers
with tag $n$ and payload $v$*, using a pairing function on $\mathbb{N}$. The points are the
infinite words $x : \mathbb{N} \to \mathbb{N} \times \kappa$. A word containing a marker of every
tag is *complete*; from a complete word $d$ one decodes a sequence of words
$(d_i)_{i \in \mathbb{N}}$, where the $j$-th letter of $d_i$ is the payload of the first marker in
$d$ with tag $\langle i, j \rangle$.

Complete words are isolated. A word $x$ that is not complete has as basic neighbourhoods the sets
consisting of $x$ and the complete words $d$ that agree with $x$ on the first $k$ letters, have $x$
among their decoded words, and have no decoded word in $E$, for $k \in \mathbb{N}$ and $E$ a
countable set of words not containing $x$.

## Description

The topology refines the product topology with the discrete alphabet, so the space is
[submetrizable](submetrizable.md). It is [pseudonormal](pseudonormal.md) but
[not countably metacompact](countably-metacompact.md).
