---
name: Bounding products by finitely many powers of the generators
kind: general
status: lean
lean: TopologyByExample.LocalGroup.finite_trapping_inside
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure]
references:
  - {source: tao-2011-gleason, locator: 'Proposition 14', note: 'the averaging argument for finite trapping'}
---
## Statement

In a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group $G$, let $B$ be a
compact neighbourhood of $1$, $R$ an open set containing $B$ and $K$
a compact set containing $1$ and $R(B^2)^{-1}$. Write $Q^n$ for the
set of products of $n$ members of $Q$, with $Q^0=\{1\}$.

For each $m\in\mathbb N$ there are a neighbourhood $V$ of $1$ and a
positive integer $J$ with the following property. If $1\in Q=Q^{-1}$,
$Q^n\subseteq B$ and
$$
q^j\in V\qquad(q\in Q,\ 0\le j<Jn),
$$
then $Q^{mn}\subseteq K$.

## Proof

The case $n=0$ is immediate. We use the construction in
[finite trapping](locally-compact-group-finite-trapping.md) with left
Haar measure $\mu$, choosing the continuous cutoff $\eta:G\to[0,1]$
equal to one on $B$ and zero outside $R$. For $O=\operatorname{int}B$
and $n>0$ put
$$
\psi(y)=\sum_{j=0}^{n-1}\mathbf 1_{Q^jO}(y),\qquad
\Phi(a)=\int_G\eta(ay)\psi(y)\,d\mu(y).
$$
Then $\Phi(1)\ge n\mu(O)$, $|\Phi|\le n\mu(B^2)$ and $\Phi$ vanishes
outside $K$.

Choose $\varepsilon>0$ with $2m\varepsilon\mu(B^3)<\mu(O)$.
Choose $V$ so that $|\eta(ay)-\eta(avy)|\le\varepsilon$ for
$a\in K$, $v\in V$ and $y\in B^3$, by compactness. Write
$\delta=\varepsilon\mu(B^3)$ and choose $J$ with $J\delta>2\mu(B^2)$.
These choices are independent of $n$ and $Q$.

For $q\in Q$ put $D(a)=\Phi(aq)-\Phi(a)$. As in finite trapping, a
change of variables replaces the weight $\psi(y)$ by
$\psi(q^{-1}y)-\psi(y)$ in the integral for $D$. This difference has
absolute value at most one and vanishes outside $B^3$. Therefore
$|D(aq^j)-D(a)|\le\delta$ for $a\in K$ and $0\le j<Jn$. The sum
of these $Jn$ increments is $\Phi(aq^{Jn})-\Phi(a)$, of absolute
value at most $2n\mu(B^2)$. Averaging gives $|D(a)|\le 2\delta$.

Until the first exit from $K$ a word of length $mn$ therefore decreases
$\Phi$ by at most $2mn\delta<n\mu(O)$. At the first exit $\Phi$ would
be zero, which is impossible. $\blacksquare$
