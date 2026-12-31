---
name: 'Every neighbourhood in a marked layer contains a retract homeomorphic to the factor'
kind: general
concerns:
  properties: [locally-hausdorff, nowhere-locally-compact]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Layer.retract
---
## Statement

Let $K$ be a space, $P\subseteq K$, $d\in K$ and $I$ an infinite set. Let
$L\subseteq K^I$ be the subspace of all $x$ for which $\{i:x_i\ne d\}$ is
countable and $\{i:x_i\in P\}$ is infinite. For $d\notin P$ this is the
[marked layer](marked-layer-homogeneous.md).

For every neighbourhood $V$ of a point of $L$ there are continuous maps
$f:K\to L$ and $g:L\to K$ with $g\circ f=\mathrm{id}_K$ and $f(K)\subseteq V$.

## Proof

Given $x$ in the layer, a neighbourhood of $x$ contains a basic
relative cylinder restricting only finitely many coordinates.
Choose an unrestricted coordinate $i$. Keep the other entries of $x$
fixed and let the $i$th entry range through $K$. This changes at most
one entry, so all these points lie in $L$. The resulting map is continuous, has image in
the neighbourhood, and has the $i$th projection for a left inverse. $\blacksquare$

If $K$ is not compact, then $L$ is
[nowhere locally compact](../properties/nowhere-locally-compact.md), since
$g$ maps any compact neighbourhood $V$ onto $K$. If $K$ is not
[Hausdorff](../properties/t2.md), then no point of $L$ has a Hausdorff
neighbourhood. In particular $L$ is not
[locally Hausdorff](../properties/locally-hausdorff.md) if it is nonempty,
as it is for uncountable $I$ and nonempty $P$.
