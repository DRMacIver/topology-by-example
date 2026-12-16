---
name: Gustin's sequence space
aliases: []
cross_ids:
  steen-seebach: [125]
  pi-base: S000122
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Gustin
  module: TopologyByExample.Spaces.General.Bundle05
forms:
  subject: Gustin's sequence space
references:
  - {source: steen-seebach-2e, locator: "Example 125, pp. 142–143"}
  - {source: pi-base, locator: S000122}
---
## Definition

Let $Y$ be the set of finite words of even length in the alphabet $\mathbb{Z}_{>0} = \{1, 2, 3, \dots\}$, including the empty word $e$. For any finite word $s$ in $\mathbb{Z}_{>0}$ (of even or odd length) and any positive integer $k$, let $U_k(s)$ be the set of words in $Y$ obtained by appending to $s$ a finite string of letters each at least $k$ (the appended string may be empty when $s$ has even length, and must have odd length when $s$ has odd length).

Let $W$ be the set of unordered pairs $\{s, t\}$ of distinct elements of $Y$, and fix a bijection $p$ from $W$ to the set of prime numbers. The underlying set of **Gustin's sequence space** is the disjoint union
$$
X = Y \sqcup (\mathbb{Z}_{>0} \times W),
$$
whose elements are called *word points* (in $Y$) and *pair points* (in $\mathbb{Z}_{>0} \times W$).

We specify a topology on $X$ by neighbourhood bases:
- At a word point $s \in Y$, the basic neighbourhoods are the sets $U_k(s)$ for $k \in \mathbb{Z}_{>0}$.
- At a pair point $z = (n, \{s, t\}) \in \mathbb{Z}_{>0} \times W$, write $q = p(\{s, t\})^n$; the basic neighbourhoods are the sets
  $$
  \{z\} \cup U_k(sq) \cup U_k(tq) \qquad (k \in \mathbb{Z}_{>0}),
  $$
  where $sq$ denotes the word $s$ with the single letter $q$ appended.

These form neighbourhood bases for a topology: at every point the basic neighbourhoods decrease with $k$, and if $s' \in U_k(s)$ (or $s' \in U_k(sq) \cup U_k(tq)$) then every word in $U_k(s')$ also belongs to $U_k(s)$ (respectively $U_k(sq) \cup U_k(tq)$), so each basic neighbourhood contains a basic neighbourhood of each of its points.

## Description

Gustin's sequence space is [countable](countable.md), [first countable](first-countable.md), [Hausdorff](t2.md) and has [no isolated points](has-isolated-point.md). It is [connected](connected.md) because [any two nonempty open sets have intersecting closures](results/closures-meet.md); for the same reason it is [not Urysohn](urysohn.md). It is also [not semiregular](semiregular.md), [not locally connected](locally-connected.md) and [not biconnected](biconnected.md).
