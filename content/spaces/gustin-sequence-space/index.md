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
  module: TopologyByExample.Spaces.Gustin
forms:
  subject: Gustin's sequence space
references:
  - {source: steen-seebach-2e, locator: "Example 125, pp. 142–143"}
  - {source: pi-base, locator: S000122}
---
## Definition

Let $Y$ consist of the finite words of even length in the positive integers, including the empty word. For a finite word $s$ of either parity and a positive integer $k$, let $U_k(s)$ be the set of words in $Y$ obtained by appending to $s$ a string of letters all at least $k$. The appended string may be empty.

Let $W$ be the set of unordered pairs of distinct elements of $Y$. Fix a bijection $p$ from $W$ to the primes. In addition to the word points $Y$, the space has one point $(n,w)$ for each positive integer $n$ and $w\in W$.

At a word $s\in Y$, the sets $U_k(s)$ form a neighbourhood base. At $z=(n,\{s,t\})$, write $q=p(\{s,t\})^n$. A neighbourhood base at $z$ consists of the sets
$$
\{z\}\cup U_k(sq)\cup U_k(tq),
$$
where $sq$ means $s$ with the single letter $q$ appended.

## Description

The space is [countable](countable.md) and [Hausdorff](t2.md). It is [connected](connected.md) because [any two nonempty open sets have intersecting closures](results/closures-meet.md). The open set of word points contains [no connected open neighbourhood of the empty word](locally-connected.md).
