---
name: A cluster point that is not a limit of the enumeration
status: lean
lean: TopologyByExample.BookIllustrations.alternating_sequence
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 3, p. 60'}
---
## Statement

Consider the real sequence
$$a_{2n}=\frac1{n+1},\qquad a_{2n+1}=1+\frac1{n+1}.$$
Its range is $\{1/n:n\geq1\}\cup\{1+1/n:n\geq1\}$, the real-subspace
presentation of $[0,\omega\cdot2)$. Zero is an accumulation point of the range,
and every neighbourhood of zero meets the range in infinitely many points.
It is also a cluster point of the sequence in $\mathbb R$, but the sequence
does not converge to zero.

## Proof

The even terms are distinct positive reciprocals tending to zero. Every
neighbourhood of zero therefore contains infinitely many of them, proving
the assertions about the range and the sequence's cluster point. The odd
terms tend to one. If the full sequence converged to zero, its odd
subsequence would do so as well, contradicting uniqueness of limits in
$\mathbb R$. $\blacksquare$
