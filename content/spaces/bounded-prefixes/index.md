---
name: Bounded prefix space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BoundedPrefixes.Space
  module: TopologyByExample.Spaces.BoundedPrefixes
forms:
  subject: the bounded prefix space
---
## Definition

Let $\omega_1$ be the [set of countable ordinals](../omega-one/index.md)
and $A=\omega_1^{\mathbb N}$. Call the sequences in $A$ *branches*
and the functions $c:A\to\mathbb N$ *colours*. Write $C$ for the set
of colours. Take the disjoint union of $A$ and $A\times\mathbb N^C$,
isolating every point $(b,t)$ of the second summand.

For a branch $x$ and $n\in\mathbb N$ let $D(x,n)$ be the *cylinder*
of branches agreeing with $x$ in the first $n$ coordinates, numbered
from $0$. Given a finite $F\subseteq C$, let $B(x,n,F)$ consist of
$D(x,n)$ together with all $(b,t)$ satisfying
$$
\begin{aligned}
x_i &\le b_i &&(i<n),\\
b_i &\le x_{i+1} &&(i+1<n),\\
t(c)&=c(x) &&(c\in F).
\end{aligned}
$$
Take as basic neighbourhoods at $x$ the sets $B(x,n,F)$ for which
each colour in $F$ is constant on $D(x,n)$. Such a set is the same
basic neighbourhood at every branch in it. Two basic neighbourhoods
at $x$ contain the one obtained by taking the larger length and the
union of their finite sets of colours.

## Description

The space is [countably paracompact](countably-paracompact.md) and
[para-Lindelöf](para-lindelof.md). For a countable cover one colour
can record which member of the cover was chosen at each branch.
For an arbitrary cover a colour can still record the length of the
chosen cylinder. The ordinal bounds then give local countability.

The space is [not metacompact](metacompact.md). Whatever basic
neighbourhoods are chosen at the branches, those at infinitely many
branches with distinct first coordinates
[share an isolated point](results/common-dot.md).
