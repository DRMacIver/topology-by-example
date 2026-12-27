---
name: 'Multipliers on a locally connected Julia set'
status: lean
lean: TopologyByExample.multiplier_of_locallyConnectedSpace_juliaSet
order: 21
when: [locally-connected]
---
## Statement

Suppose $J_c$ is locally connected, $z\in J_c$ and $f_c^p(z)=z$ for $p\ge1$.
Then $(f_c^p)'(z)$ is a root of unity or has modulus greater than one.

## Proof

A [periodic ray](periodic-rays.md) landing at $z$ is invariant under
$F=f_c^m$ for a positive multiple $m$ of $p$. Its multiplier $\lambda=F'(z)$
is the corresponding power of $(f_c^p)'(z)$. An attracting fixed point
of $F$ is interior to $K_c$. It suffices to exclude $|\lambda|=1$ with
$\lambda\ne1$.

*The snail lemma.* Write points on this ray as
$q(s)=\Phi(\exp(e^s)u)$, with $s\to-\infty$ at the landing point. Their
escape rate is $G(q(s))=e^s$ and $F(q(s))=q(s+L)$ with $L=m\log 2$.
For $s$ sufficiently negative, let $d$ be the maximum distance from $K_c$
along the step $[s,s+L]$. For $t$ in this step apply Koebe's quarter
theorem to $\zeta\mapsto\Phi(u\exp\zeta)$ on $B(e^t,e^t)$. This disc lies
in the right half-plane and has diameter less than $2\pi$, so the map is
injective there. The modulus of its derivative at the centre times the
radius is $|q'(t)|$, giving $|q'(t)|\le4d$. On the other hand
$|F(q(s))-q(s)|\ge|\lambda-1||q(s)-z|/2$. Thus the point $w$ attaining
the maximum satisfies $|w-z|\le Cd$ with $C=4L+8L/|\lambda-1|$.

Choose $k\ge1$ with $|\lambda^k-1|<1/(8C)$ by recurrence of rotations.
For a sufficiently late step towards $z$, differentiation at $z$ gives
$|F^k(w)-w|\le d/4$. The positive harmonic function $G$ on the disc
$B(w,d)$ satisfies $G(F^k(w))\le(5/3)G(w)$ by Harnack's inequality.
But iteration multiplies $G(w)$ by $2^{mk}\ge2$, a contradiction. $\blacksquare$
