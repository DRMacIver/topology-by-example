---
name: Overlapping convergent sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OverlappingSequences.Space
  module: TopologyByExample.Spaces.OverlappingSequences
forms:
  subject: the space of overlapping convergent sequences
---
## Definition

The points are isolated points $x_n$, $y_n$ and $z_n$ for $n\in\mathbb N$ and two further points $a$ and $b$. Write
$$
A=\{a\}\cup\{x_n:n\in\mathbb N\}\cup\{y_n:n\in\mathbb N\},\qquad
B=\{b\}\cup\{x_n:n\in\mathbb N\}\cup\{z_n:n\in\mathbb N\}.
$$
A set $U$ is open if $A\setminus U$ is finite whenever $a\in U$ and $B\setminus U$ is finite whenever $b\in U$. These
conditions are preserved by unions and by finite intersections. So $A$ and $B$ are open, and each of them is a
sequence of isolated points together with its limit. The terms $x_n$ belong to both sequences.

## Description

The sequence $x_0,x_1,\dots$ converges to both $a$ and $b$. The space is the union of the two compact sets $A$ and $B$,
whose intersection [is not compact](coherent.md). It is [compact](compact.md) and
[locally compact](locally-compact.md). The points $y_n$ and $z_n$ make it [semiregular](semiregular.md): every
neighbourhood of $b$ contains points $z_n$, which are not in the closure of $A$.
