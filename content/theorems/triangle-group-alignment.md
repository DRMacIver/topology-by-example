---
name: Aligning the generators of a triangle endomorphism
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Signature.align
---
## Statement

Let $D$ be the even subgroup of the
[triangle group](triangle-group-reduction.md) with rotations
$r_i=s_{i+1}s_{i+2}$. For every nontrivial homomorphism $f\colon D\to D$
there is a single $u\in D$ such that
$$
u^{-1}f(r_0)u=r_0^{\pm1},\qquad u^{-1}f(r_1)u=r_1^{\pm1}.
$$

## Proof

**The centres.** Every pair of generating reflections has product in
$\{1,r_i,r_i^{-1}:i=0,1,2\}$ and $r_0r_1r_2=1$. Thus $r_0,r_1$
generate $D$. If $f$ kills one of the $r_i$, the other two images are
mutually inverse and have coprime orders, making $f$ trivial.
By the [finite order theorem](triangle-group-torsion.md) and the
same coprimality, $f(r_i)$ is conjugate to $r_i^{k_i}$ with
$0<k_i<n_i$. We can choose an even conjugator by composing an odd
one with $s_{i+1}$ and reversing the exponent.

Write $P,Q,R$ for the corresponding translates of the vertices
$v_i=e_i/\sin\alpha_i$, in cyclic order. They are distinct by
the [tiling theorem](triangle-group-tiling.md). Put
$$
X=(P,Q),\quad Y=(Q,R),\quad Z=(R,P),\qquad
p=\sqrt{X^2-1},\quad q=\sqrt{Y^2-1},\quad r=\sqrt{Z^2-1}.
$$
All three pairings exceed one. Indeed in the orthogonal decomposition
along a point of the sheet and its negative definite perpendicular
plane, a second point on the same sheet has coefficient at least one,
with equality only for the original point.

**An upper bound.** Set $s_i^*=\sin(k_i\alpha_i)$.
For a point $V$ of the sheet,
$$
(V,f(r_0)V)=1+2(s_0^*)^2\big((P,V)^2-1\big).
$$
This follows by resolving $V$ along $P$ and its perpendicular plane,
where the action is a rotation through $\pm2k_0\alpha_0$.
The point $S=f(r_1)R=f(r_0)^{-1}R$ has the same pairings with
$P,Q$ as $R$ does. Thus $M=(R+S)/2$ has square $1+(s_0^*)^2r^2$.
Apply Cauchy–Schwarz to $Q-XP$ and $M-ZP$ in the negative definite
plane perpendicular to $P$. With
$$
A=XZ-Y,\qquad B=XY-Z,\qquad C=YZ-X
$$
we obtain
$$
A^2\le (1-(s_0^*)^2)p^2r^2\le a_0^2p^2r^2,
$$
since $s_0^*\ge\sin\alpha_0$. Cyclically,
$B^2\le(1-(s_1^*)^2)p^2q^2\le a_1^2p^2q^2$ and
$C^2\le a_2^2q^2r^2$.

Now let $\Delta=1+2XYZ-X^2-Y^2-Z^2$. The identities
$$
\Delta=p^2r^2-A^2=p^2q^2-B^2,\qquad
X\Delta=Cp^2+AB
$$
give $\Delta\ge s_0^*s_1^*p^2qr$ by taking the geometric mean of the
two lower bounds. Hence
$$
X\sin\alpha_0\sin\alpha_1\le Xs_0^*s_1^*
\le a_2+a_0a_1.
$$

**A lower bound and equality.** Move $P$ to $v_0$ and reduce the
new $Q$ into the closed triangle. It must finish at $v_1$ by uniqueness
in the chamber. The pairing with $v_0$ is $f_0/\sin\alpha_0$ in
the height notation of the reduction theorem, so it never increases.
Consequently
$$
X\ge(v_0,v_1)=\frac{a_2+a_0a_1}{\sin\alpha_0\sin\alpha_1}.
$$
Equality holds throughout. It forces $k_i=1$ or $n_i-1$ for $i=0,1$.
No step in the reduction can have used $s_0$, which would strictly
decrease the pairing. Hence the two centres have been brought
simultaneously to their respective vertices. If necessary follow
by $s_2$, which fixes both, to make the word even.

The even stabilizer of $v_i$ consists of powers of $r_i$, so the
change from the original conjugator to this common one cannot
affect the rotation at either vertex. $\blacksquare$
