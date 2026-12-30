---
name: 'A pointwise limit of iterates preserving the fixed point set'
kind: general
concerns:
  properties: [compact, t2, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.select_limit
---
## Statement

Let $f:X\to X$ be continuous on a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space. Fix any sequence $a$ of
positive integers and let $S=\operatorname{FS}(a)$ be the set of
[nonempty finite sums](idempotent-finite-sums.md) of its terms,
with distinct indices in each sum.

There is a map $g:X\to X$ with the same fixed points as $f$,
commuting with every continuous map commuting with $f$, such that
$$
g\in\bigcap_{N\ge0}
 \overline{\{f^{n+1}:n\in S,\ n\ge N\}}
$$
for the topology of pointwise convergence.

## Proof

Choose a [free idempotent ultrafilter](idempotent-finite-sums.md)
$p$ containing $S$ and put $P(x)=\lim_{n\to p} f^n(x)$.
These limits exist uniquely by compactness and the Hausdorff
property. A continuous map commuting with $f$ commutes with
each iterate and hence with $P$. In particular $fP=Pf$.

For any $x\in X$, continuity of each $f^m$ gives
$$
P(P(x))=\lim_{m\to p}\lim_{n\to p} f^{m+n}(x)
       =\lim_{k\to p+p} f^k(x)=P(x).
$$
The middle equality follows from the definition of ultrafilter
addition by testing open neighbourhoods of the iterated limit.

Take $g=fP$. It is the pointwise $p$-limit of $f^{n+1}$,
so it lies in all the displayed closures. Each fixed point of $f$
is fixed by $P$ and $g$. Conversely, $Pg=PfP=fP^2=g$.
If $g(x)=x$ then $P(x)=Pg(x)=x$ and $f(x)=g(x)=x$.
The commutation property follows from that of $P$.
$\blacksquare$

The map $g$ can be discontinuous. For $f(x)=x^2$ on $[0,1]$ the
iterates converge pointwise to the function equal to $1$ at $1$ and
to $0$ elsewhere, so this function is the only possible $g$.
