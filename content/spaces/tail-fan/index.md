---
name: Tail fan
construction: base
requires:
- ch
lean:
  type: TopologyByExample.TailFan.Space (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose
  module: TopologyByExample.Theorems.TailFanSelection
forms:
  subject: the tail fan
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take countably many rows of isolated leaves $(k,b)$, where $b$ ranges
over infinite binary strings. Add a tip and, in each row, one node for
each finite binary string. Give every branch $b$ a function
$w_b:\mathbb N\to\mathbb N$.

Under CH enumerate the branches and the functions in
$\mathbb N^{\mathbb N}$ in order type $\omega_1$. At stage $\alpha$,
assign to the current branch a function eventually dominating all the
functions listed through stage $\alpha$. Such a function exists by
taking successive finite maxima in a countable enumeration. Thus every
function is eventually bounded by all but countably many of the $w_b$.

At the tip, a neighbourhood contains a tail of every column
$\{(k,b):k\in\mathbb N\}$ separately. At the node in row $k$ labelled by
a string $s$ of length $r$, a neighbourhood contains all leaves $(k,b)$
for which $b$ extends $s$ and $w_b(r)$ is at least a chosen threshold.
These requirements give neighbourhood bases.

## Description

The tail fan is [ω-Rothberger](omega-rothberger.md) and has a
[$G_\delta$-diagonal](gdelta-diagonal.md). Its
[weight exceeds the continuum](weight-at-most-c.md).
