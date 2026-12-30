---
name: Preserving finitely many bits on a cone
status: lean
lean: TopologyByExample.ProjectiveTree.Data.force_bits
order: 10
---
## Statement

Let $x$ be a node, let $F\subset\omega_1$ be finite and let
$e:F\to\{0,1\}$ satisfy $e(\xi)=x(\xi)$ for all $\xi\in F$ with
$\xi<h(x)$. Then $x$ has an extension $s$ such that $b_z(\xi)=e(\xi)$
for every extension $z$ of $s$ and every $\xi\in F$.

## Proof

Process the coordinates in increasing order. If the current node
has length greater than a coordinate, the bit there is already fixed.
To reach the next undetermined coordinate $\xi$, extend the
current node to a node of $T$ of length $\xi$ and add the letter
$e(\xi)$. All later extensions keep this letter. $\blacksquare$
