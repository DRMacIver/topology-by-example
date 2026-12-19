---
name: Vanishing of homology along a ray of copies
kind: general
concerns: {properties: [acyclic, rationally-acyclic, trivial-first-homology]}
status: lean
lean: TopologyByExample.AttachedRay.vanish
---
## Statement

For any space $B$ with a point $b$, put
$$R(B)=([0,\infty)\times\{b\})\cup(\mathbb N\times B)\subseteq\mathbb R\times B,$$
with $0\in\mathbb N$. For a commutative ring $D$ and $d\ge 1$,
if $H_d(B;D)=0$ then $H_d(R(B);D)=0$.

## Proof

Let $U_n$ be the part of height less than $n+1$.
Sliding the initial half-open edge to zero retracts $U_0$ by deformation
onto $B$. The part $V_n$ of heights in $(n,n+2)$ likewise deformation
retracts onto the copy at $n+1$ by linear interpolation of heights.
The open sets $U_n$ and $V_n$ cover $U_{n+1}$ and meet in the interval
$(n,n+1)$. Reduced Mayer–Vietoris gives a surjection
$$
H_d(U_n;D)\oplus H_d(V_n;D)\longrightarrow H_d(U_{n+1};D)
$$
since the reduced homology of the interval vanishes even in degree zero.
Thus $H_d(U_n;D)=0$ for every $n$ by induction.

A singular cycle has only finitely many simplices, each with compact
image. They all lie in a single $U_n$, where the cycle bounds.
$\blacksquare$
