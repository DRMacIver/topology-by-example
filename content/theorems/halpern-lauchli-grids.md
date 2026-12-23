---
name: 'Simultaneous refinement of finite grids'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.grid
---
## Statement

Write $T=2^{<\mathbb N}$ for the finite binary strings.
A *box* is a tuple $u\in T^d$, with $d\ge 0$ finite.
Write $v\succeq u$ if each $v_j$ extends $u_j$, allowing equality.
A *refinement* consists of maps $\phi_j\colon T\to T$ with
$\phi_j(s)\succeq s$. It sends $u$ to $\phi u=(\phi_j(u_j))_j$.
In particular two boxes sharing a string in a coordinate receive the
same extension in that coordinate.

For any map $h\colon T^d\to D$ to a finite nonempty set and any box
$p$, there are $q\succeq p$ and $e\in D$ such that for every finite
set $F$ of boxes extending $q$, some refinement $\phi$ satisfies
$h(\phi u)=e$ for every $u\in F$.

## Proof

Induct on $d$. For $d=0$ there is only one box.

*An auxiliary compactness argument in dimension $d$.* Assume the
assertion in dimension $d$. Let $J$ be any set and let $K$ be a
nonempty closed subset of the product of discrete spaces $D^{J\times T^d}$,
invariant under the substitutions $H^\phi(j,u)=H(j,\phi u)$.
By [Tychonoff's theorem](tychonoff.md) this product is compact.
Hence by Zorn's lemma $K$ has a minimal nonempty closed invariant
subset $M$. Indeed, the intersection of a decreasing chain is again
nonempty, closed and invariant.

Take $H\in M$. Given $j\in J$ and a box $p$, apply the induction
hypothesis to $H(j,\cdot)$ and $p$, obtaining $q,e$. For any finite list
of extensions of $q$, some $H^\phi\in M$ takes value $e$ on that list
at $j$. By compactness the closed subset of $M$ taking this value on
all extensions at $j$ is nonempty. It is invariant, so it is $M$.
In particular $H(j,\cdot)$ is constant on the extensions of $q$.
The same $H$ works for every $j$ and $p$.

*Passing to $d+1$.* Given $h$ on $T^{d+1}$ and an initial box $(p,v)$,
let $J=2^{\mathbb N}$ and consider the tables
$$
H_{n,\phi}(x,u)=h(\phi u,x\mathbin{\upharpoonright}n).
$$
The intersection over $m$ of the closures of the sets of these tables
with $n\ge m$ is nonempty by compactness. It is invariant since each
substitution is continuous and refinements compose. Take $H$ there as
in the auxiliary argument.

Write $[s]$ for the cylinder of branches extending $s$. The countably
many sets
$$
\{x\in[v]: H(x,u)=e\text{ for all }u\succeq q\},
\qquad q\succeq p,\quad e\in D,
$$
cover $[v]$. Their closures also cover $[v]$, so by the
[Baire category theorem](completely-metrizable-implies-baire.md)
one closure contains a cylinder $[w]\subseteq[v]$.
Fix its $q,e$. The corresponding set is dense in $[w]$.

Given a finite list of boxes $(u,s)$ extending $(q,w)$, choose for
each distinct $s$ one $x_s\in[s]$ in that dense set. The defining
closure property gives one table $H_{n,\phi}$ agreeing with $H$ at
all the entries $(x_s,u)$ on the list, with $n$ at least every $|s|$.
Use $\phi$ in the first $d$ coordinates. In the last coordinate extend
each listed $s$ to $x_s\mathbin{\upharpoonright}n$ and leave other
strings unchanged. All the resulting boxes have colour $e$. $\blacksquare$
