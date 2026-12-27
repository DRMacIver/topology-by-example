---
name: 'The obstruction at the parabolic fixed point'
status: lean
lean: TopologyByExample.not_isBoundedTurning_filledJuliaSet_quarter
order: 23
---
## Statement

The filled Julia set $K_{1/4}$ fails
[bounded turning](../../../theorems/bounded-turning-local.md).

## Proof

Write $K=K_{1/4}$ and $f(z)=z^2+1/4$. For $x>1/2$ real the iterates
strictly increase since $f(x)-x=(x-1/2)^2$. If bounded, they would tend
to a fixed point greater than $1/2$, which is impossible. Conjugation
preserves $K$. Thus the [slope bound](../../../theorems/bounded-turning-reflection.md)
would give a $D\ge1$ with
$$
\operatorname{Re}z-1/2\le D|\operatorname{Im}z|\qquad(z\in K).
$$

*An initial point on the right.* The point $i\sqrt{3/4}$ maps to $-1/2$
and then to the fixed point $1/2$. Take a square root $a+ib$ of
$-1/4+i\sqrt{3/4}$ with $a>0$. It too lies in $K$. Since $b^2=a^2+1/4$
and $4a^2b^2=3/4$, the inequality $a^2\le1/4$ would give $4a^2b^2\le1/2$.
Thus $a>1/2$.

*Inverse iteration.* In the coordinate $u=z-1/2$ the polynomial acts
by $u\mapsto u+u^2$. Complete invariance of $K$ lets us apply
[the inverse branch estimate](../../../theorems/parabolic-inverse-cones.md)
to the translated set. This gives $z\in K$ with
$\operatorname{Re}z-1/2>D|\operatorname{Im}z|$, a contradiction. $\blacksquare$
