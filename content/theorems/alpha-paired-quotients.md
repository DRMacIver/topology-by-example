---
name: 'The fourth $\alpha$-property on sequence quotients detects paired iterated limits'
kind: general
concerns:
  properties: [alpha-4, t2, sequential, strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.pairedLimits_iff_sequence_quotient
---
## Statement

Let $X$ be a Hausdorff space. The following are equivalent.

1. For every iterated limit $s(i,j)\to w_i$ as $j\to\infty$,
   $w_i\to x$, there is a strictly increasing $t:\mathbb N\to\mathbb N$
   with $s(t(2n),t(2n+1))\to x$.
2. For every convergent sequence $w_i\to x$, collapse
   $K=\{x\}\cup\{w_i:i\in\mathbb N\}$ to a point. At this one point
   of $X/K$ the property [$\alpha_4$](../properties/alpha-4.md)
   holds.

Constant sequences are included.

## Proof

*From paired diagonals to quotients.* We show that every
[proper image](alpha-paired-proper.md) of $X$ under a map with
first-countable fibres has $\alpha_4$. The paired diagonal
requirement passes to such images by
[proper transfer](alpha-paired-proper.md). Taking constant row
limits gives $\alpha_4$. Indeed, thin the convergent rows to
disjoint infinite sets by choosing a fresh point from each row
infinitely often. Enumerate the thinned rows injectively.
A convergent paired diagonal meets infinitely many of them.

The map to $X/K$ is closed, since saturating a closed set either
leaves it unchanged or adds $K$, which is compact and closed.
Every fibre is a singleton or $K$. In $K$, the neighbourhoods of
$x$ are exactly the cofinite sets containing $x$. Each other
point has a neighbourhood missing $x$ and all but finitely many
terms, so is isolated. Since $K$ is countable, the fibres are
first countable. This proves condition 2.

*From quotients to paired diagonals.* Given an iterated limit,
collapse exactly the sequence of row limits together with $x$.
Use the ascent argument of [proper transfer](alpha-paired-proper.md).
All the projected rows there converge to the collapsed point.
At that point alone $\alpha_4$ gives the needed common-limit
diagonal. Indeed the [subsequence selection](alpha-4-subsequence-diagonal.md)
uses $\alpha_4$ only at the common limit. Apply it after trimming
each row past its own index. The resulting pairs can be spaced out
to form a paired diagonal. Thus condition 1 holds. $\blacksquare$

## Consequences

The proof gives a third equivalent condition, that every proper
image under a map with first-countable fibres has $\alpha_4$.

If $X$ is [sequential](../properties/sequential.md), the conditions
are also equivalent to being
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Indeed, under condition 1 the set of all limits of sequences of
points of $A\subseteq X$ is sequentially closed. A paired diagonal
represents a limit of such limits by a single sequence in $A$.
Sequentiality makes this set closed, giving the Fréchet–Urysohn
property. Together with $\alpha_4$ from the identity image this
[implies strong selection](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).

Conversely, given strong selection take the decreasing sets
$\{s(i,j):n\le i<j\}$. Their closures contain $x$ because they
contain the row limits $w_i$ for $i\ge n$ in their closures.
The selected terms converge to $x$, and spacing out their pairs
gives condition 1. $\blacksquare$
