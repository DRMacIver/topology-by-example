---
name: Finite trapping of words in small subgroups
kind: general
status: lean
lean: TopologyByExample.LocalGroup.finite_trapping
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure]
references:
  - {source: tao-2011-gleason, locator: 'Proposition 14', note: 'finite trapping by convolution'}
---
## Statement

Let $G$ be a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group and $B$ a compact
neighbourhood of its identity. There is a compact set $K$ containing $1$
such that for each $m\in\mathbb{N}$ there is a neighbourhood $V$ of $1$
with the following property. If $Q=Q^{-1}$ contains $1$ and $q^j\in V$
for every $q\in Q$ and $j\in\mathbb{N}$, then
$$
Q^n\subseteq B\quad\Longrightarrow\quad Q^{mn}\subseteq K
\qquad(n\in\mathbb{N}).
$$
Here $Q^n$ is the set of products of $n$ members of $Q$, with
$Q^0=\{1\}$.

## Proof

We construct a real function with a large value at $1$, zero outside
$K$, which changes little when we multiply on the right by a member
of $Q$.

*The fixed sets.* Write $\mu$ for left Haar measure and $O$ for the
interior of $B$. Choose a continuous $\eta:G\to[0,1]$ of compact
support equal to one on $B$, using a compact neighbourhood of $B$
and Urysohn's lemma on that neighbourhood. Put
$$
K=\operatorname{supp}(\eta)(B^2)^{-1}.
$$
This is compact and contains $1$. Fix $m$ and choose $\varepsilon>0$
with $m\varepsilon\mu(B^3)<\mu(O)$, possible since nonempty open sets
have positive Haar measure. By compactness of $K\times B^3$ there is
a neighbourhood $V$ of $1$ such that
$$
|\eta(ay)-\eta(avy)|\le\varepsilon
\qquad(a\in K,\ y\in B^3,\ v\in V).
$$

*A weight and its average.* Take $Q$ as in the statement with
$Q^n\subseteq B$. We may assume $n>0$, so $Q\subseteq B$. Set
$$
\psi(y)=\sum_{j=0}^{n-1}\mathbf{1}_{Q^jO}(y),\qquad
\Phi(a)=\int_G\eta(ay)\psi(y)\,d\mu(y).
$$
The sets $Q^jO$ are open and nested. The weight is at most $n$,
equals $n$ on $O$, and vanishes outside $B^2$. Thus $\Phi$ is bounded,
$\Phi(1)\ge n\mu(O)$ and $\Phi$ vanishes outside $K$.

*A step along an orbit.* For $q\in Q$, left invariance gives
$$
D(a)=\Phi(aq)-\Phi(a)
=\int_G\eta(ay)\big(\psi(q^{-1}y)-\psi(y)\big)\,d\mu(y).
$$
The weight difference vanishes outside $B^3$ and has absolute value
at most one. Indeed, multiplying by $q$ or $q^{-1}$ takes $Q^jO$ into
$Q^{j+1}O$. Hence for $a\in K$ and every $j\in\mathbb{N}$,
$$
|D(aq^j)-D(a)|\le\varepsilon\mu(B^3).
$$
The averages of the first $r$ terms $D(aq^j)$ tend to zero since
their sum is $\Phi(aq^r)-\Phi(a)$. Thus $|D(a)|\le\varepsilon\mu(B^3)$.

If a word of length at most $mn$ leaves $K$, stop at the first prefix
outside $K$. Each preceding prefix lies in $K$, so the total drop in
$\Phi$ is at most $mn\varepsilon\mu(B^3)<\Phi(1)$. This contradicts
vanishing outside $K$. $\blacksquare$
