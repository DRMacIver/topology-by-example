---
name: "Interlaced intervals"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PolishInterlace.nonempty}
lean:
  type: "TopologyByExample.PolishInterlace.Space"
  module: TopologyByExample.Spaces.PolishInterlace
forms:
  subject: the space of interlaced intervals
---
## Definition

For $n=0,1,\ldots$ put $r_n=8^{-n}$. Give
$$S=[-1,0]\cup\bigcup_{n\ge 0}\bigl([r_n,2r_n]\cup(3r_n,5r_n)\bigr)$$
the subspace topology of the [real line](../real-line/index.md).

## Description

The closed intervals and open intervals alternate as they approach $0$ from
the right. The closed intervals together with $[-1,0]$ form a compact set
$K$. Every positive point of $K$ has a neighbourhood in $S$ contained in
$K$, while every neighbourhood of $0$ meets infinitely many open intervals.
