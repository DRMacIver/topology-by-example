---
name: Comparing iterated cap operations
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.CupPower.pair_compare
---
## Statement

Work over a field $K$ and write $C(A)=\bigoplus_{n\ge0}C_n(A;K)$ for
the total singular chains, with boundary $\partial$ and augmentation
$\epsilon$ in degree zero, extended by zero elsewhere. The parity
involution acts by $(-1)^n$ on degree $n$.

An even cap operation $D$ for a linear functional $a:C(Y)\to K$ assigns
to each continuous $p:A\to Y$ a linear operator $D_p$ on $C(A)$
commuting with the boundary and the parity involution, with
$\epsilon D_p=a p_*$. It is natural, meaning
$D_p h_*=h_*D_{ph}$ for every continuous $h:B\to A$.

Let $D,E$ be such operations for functionals $a,b$ on spaces $Y,Z$.
Suppose $X$ is nonempty, $f:X\to Y$ and $g:X\to Z$ are continuous, and
$t\in K$ satisfies
$$
a(f_*x)=t\,b(g_*x)
$$
on every cycle $x$ of $X$. Then for all $k\ge0$ and every such $x$,
$$
\epsilon D_f^k x=t^k\epsilon E_g^k x.
$$

## Proof

For $p:A\to X$ put $F_p=D_{fp}-tE_{gp}$. The functional
$c=af_*-tbg_*$ on $C(X)$ vanishes on cycles. Write $c=\beta\partial$
by defining $\beta$ first on boundaries and then extending linearly
to all chains over the field.

We construct natural operators $H_p$ satisfying
$$
\partial H_p+H_p\partial=F_p,\qquad \epsilon H_p=\beta p_*.
$$
Induct on the dimensions of the input simplices. For each
$\sigma:\Delta^n\to X$, let $e$ be the identity simplex of $\Delta^n$.
The chain $F_\sigma e-H_\sigma\partial e$ is a cycle by induction
since $F$ commutes with the boundary. It has zero augmentation since
$c=\beta\partial$. Thus it bounds in the simplex. Choose a filling,
adding a multiple of a vertex to give it augmentation $\beta(\sigma)$.
Use this as $H_\sigma e$. On a simplex $u:\Delta^n\to A$ take
$H_p u=u_*H_{pu}e$. This prescription is natural and gives both
identities. In degree zero the terms involving the boundary of the
input vanish, so the construction starts in the same way.

Apply the first identity to $p=\mathrm{id}_X$. On cycles $D_f$ and
$tE_g$ agree modulo boundaries. Both preserve cycles and boundaries,
so their iterates also agree modulo boundaries. Augmentation kills
boundaries, giving the formula. $\blacksquare$
