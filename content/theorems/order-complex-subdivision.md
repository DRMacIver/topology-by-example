---
name: Barycentric subdivision of a finite order complex
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.McCord.Realization.subdivision
---
## Statement

Let $P$ be a finite partially ordered set. Write $|P|$ for its order
complex, with nonnegative barycentric coordinates of sum one supported
on a chain. Let $F(P)$ be the nonempty chains in $P$, ordered by
inclusion. There is a homeomorphism
$$
|F(P)|\longrightarrow |P|
$$
sending each vertex $A$ to the barycentre of $A$ and extending
affinely over each simplex.

## Proof

For $w\in|F(P)|$ put $u(A)=w(A)/|A|$. Its image has coordinates
$$
m(i)=\sum_{A\ni i}u(A).
$$
Each $u(A)$ contributes $|A|$ times to the sum of the coordinates.
The contributing faces are nested, so their union is a chain.
These formulas give a continuous map.

For surjectivity take $m\in|P|$. Successively subtract the smallest
positive coordinate from all positive coordinates, leaving the others
zero. Each step shrinks the support. Record the amount subtracted as
$u(A)$ for the support $A$ just before the step, and take all unrecorded
values to be zero. This gives the displayed decomposition with nested
positive faces, and $\sum_A|A|u(A)=1$.

For uniqueness suppose $u$ and $v$ give the same $m$. Take a maximal
face $A$ where they differ, say $u(A)<v(A)$. Among the $u$-positive
faces failing to contain $A$ take the largest, if one exists. Choose
$i\in A$ outside it, or any $i\in A$ if there is none. Then
$$
m(i)=\sum_{B\supseteq A}u(B)
<\sum_{B\supseteq A}v(B)\le m(i),
$$
a contradiction. Compactness of the finite complex and Hausdorffness
of the target finish the proof. $\blacksquare$
