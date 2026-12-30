---
name: Tallness and convergent sequences in ideal agreement topologies
kind: general
concerns:
  properties: [has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.LuzinBoolean.Ideal.no_sequence_iff_tall
---
## Statement

Let $\mathcal I$ be an ideal of subsets of $J$ containing all finite
subsets. In the
[topology of agreement on $\mathcal I$](ideal-agreement-baire.md)
on $\mathcal P(J)$, there is
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
if and only if $\mathcal I$ is
[tall](ideal-agreement-tall-closed.md).

## Proof

If tallness fails, choose an infinite $D\subseteq J$ meeting every
member of the ideal in only finitely many points. For distinct
$d_n\in D$ the singletons $\{d_n\}$ converge to $\varnothing$.

Conversely, take an injective sequence $x_n\to x$. Discard a finite
initial segment so no term equals $x$, and for each $n$ mark some
coordinate $i_n$ on which $x_n$ differs from $x$. Every member of the
ideal is eventually avoided by the marks. Since the ideal contains all
finite sets, the range $\{i_n:n\in\mathbb N\}$ must be infinite.
It meets every member of the ideal only finitely, contradicting
tallness. $\blacksquare$
