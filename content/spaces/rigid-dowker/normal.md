---
value: true
status: lean
lean: instance
---
Given disjoint closed sets $A$ and $B$, first separate their traces on
$D$ by disjoint open sets in the
[normal root space](../balogh-dowker/completely-normal.md).
Give the first open set colour red and the second blue, leaving the
remaining roots uncoloured.

Proceeding by word length, colour each child in $A$ red and each
child in $B$ blue. Every other child inherits the colour or lack of
colour of its parent. A red point $x$ lies outside $B$, so fewer than
$\kappa(x)$ of its children belong to $B$. All its other children are
red. Thus the red set is open. The same argument applies to the blue
set, giving disjoint open neighbourhoods of $A$ and $B$.
$\blacksquare$
