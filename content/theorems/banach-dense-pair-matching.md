---
name: Matching two countable dense sets while preserving a third
kind: general
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30F1Toolkit.twoColor_cdh_of_complete_normedSpace
concerns:
  properties: [countable-dense-homogeneous]
references:
  - source: medini-2014-products-cdh
    locator: 'Theorem 2.1 and Corollary 2.2, pp. 3–4'
    note: 'A related matching theorem for Cantor space with more than two colours under Martin’s axiom for σ-centred partial orders.'
---
## Statement

Let $D,E,Q$ be countable dense subsets of a real Banach space $V$.
Suppose $D\cap Q=E\cap Q=\varnothing$.
Some homeomorphism $H$ of $V$ satisfies $H[D]=E$ and $H[Q]=Q$.
The sets $D$ and $E$ may overlap.

## Proof

We construct homeomorphisms that agree on more and more pairs,
controlling the changes to both the maps and their inverses.

*Local moves.* Given $a\in V$, $r>0$ and $\|v\|\le r/2$, put
$$
b(z)=\max\{0,1-\|z-a\|/r\},\qquad T(z)=z+b(z)v.
$$
The map $T$ fixes the complement of $B(a,r)$ and sends $a$ to $a+v$.
The perturbation $z\mapsto b(z)v$ has Lipschitz constant at most
$1/2$. Thus $T$ decreases distances by at most a factor of two.
For every $y$ the contraction $z\mapsto y-b(z)v$ has a unique fixed
point by completeness. This gives $T^{-1}(y)$, and the distance
bound makes the inverse continuous.

*Finite matches.* Start with the identity and no pairs.
Enumerate $D,E,Q$ with repetitions if necessary. For each index in
turn require a partner for that element of $D$, a preimage for that
element of $E$, and both a partner and a preimage for that element of
$Q$. Each pair runs either from $D$ to $E$ or from $Q$ to $Q$.
Skip any request already met by a recorded pair.

At step $n$ let $h$ be the current homeomorphism.
For an unpaired input $x$ choose a ball $B$ centred at $h(x)$ missing
all recorded outputs, so small that both $B$ and $h^{-1}[B]$ have
diameter at most $2^{-n}$. This is possible by continuity of the inverse.
By density choose a point of the required target set in the concentric
ball of half the radius. Use the local move $T$ in $B$ to send $h(x)$
there, replace $h$ by $T\circ h$ and record this pair.
Both $T$ and $T^{-1}$ preserve $B$ and fix its complement.
The change to $h$ is therefore bounded by $2^{-n}$ everywhere,
as is the change to $h^{-1}$, using the bound on $h^{-1}[B]$.
For an unpaired output apply this construction to $h^{-1}$,
exchanging the roles of $D$ and $E$, and invert the answer.

*Limits.* The maps and their inverses converge uniformly by completeness
and summability of the bounds. Their limits are continuous and mutually
inverse. Indeed, in $h_n^{-1}(h_n(x))=x$, replacing $h_n^{-1}$ by its
limit gives an error tending uniformly to zero. Continuity of that limit
then permits passage to the limit in $h_n(x)$. The other composition
is treated by exchanging the maps with their inverses.
All recorded pairs persist. The four requirements give both image
equalities. $\blacksquare$
