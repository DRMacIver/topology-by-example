---
name: 'When are there finitely many orbits?'
order: 14
status: lean
lean: TopologyByExample.WeakProduct.Switch.power_types
---
## Statement

If $L$ is finite, the homeomorphisms of $M(G,I,L)$ have at most
countably many orbits. There are finitely many orbits if and only if
$G^n$ and $G^m$ are homeomorphic for some $0\le n<m<\infty$.

## Proof

Every finite set occurs as the active coordinates of a tuple, so
the [orbit test](orbit-test.md) identifies the orbits with the
homeomorphism types of the finite powers of $G$, including $G^0$.
This gives the countable bound.

*From a repetition to finitely many orbits.* If $G^n\cong G^m$,
multiplying by $G^k$ gives $G^{n+k}\cong G^{m+k}$. Thus each exponent
at least $m$ can be reduced by $m-n$, leaving only the types of the
first $m$ powers.

*From finitely many orbits to a repetition.* Infinitely many exponents
represent finitely many types, so two exponents give the same type. $\blacksquare$
