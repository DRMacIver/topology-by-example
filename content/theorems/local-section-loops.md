---
name: 'Lifting loops distinguished by integer homomorphisms'
kind: general
concerns: {properties: [semilocally-simply-connected, abelian-fundamental-group]}
status: lean
lean: TopologyByExample.HasSmallSeparatedLoopsAt.lift
---
## Statement

Let $r:Y\to X$ be continuous and let $s:V\to Y$ be a continuous
section over a neighbourhood $V$ of $x$. Suppose each neighbourhood
of $x$ contains loops at $x$, one for each binary sequence, with
the classes of any two distinct sequences distinguished by some
homomorphism $\pi_1(X,x)^{\rm ab}\to\mathbb Z$.
Then the same holds for $Y$ at $s(x)$.

## Proof

For any neighbourhood $U$ of $s(x)$, $s^{-1}(U)$ is a neighbourhood
of $x$ in $X$ since $V$ is. Take the loops in this neighbourhood and
compose with $s$. Projection recovers the original loops. Compose each
distinguishing homomorphism with the homomorphism induced by $r$ on
abelianisations. $\blacksquare$
