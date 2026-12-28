---
name: Winding on the diagonal component of a folded chart
status: lean
lean: TopologyByExample.PseudoArcConstruction.LocalFold.not_log_D
---
## Statement

For a [local fold](local-fold.md) with subcontinuum $K$, chart $u$,
fold $v$ and width $a$, put
$$
d_1=1-a,\qquad d_2=2-3a,\qquad R=1-2a,
\qquad W(s,t)=v(s)-d_1+i(v(t)-d_2).
$$
In $K^2$ consider the closed relation
$$
M=\{(s,t):|\max(u(s),a)-\max(u(t),a)|\le4a\}.
$$
Let $D$ be the component of $M$ containing the diagonal. Then
$W$ has no continuous logarithm on $D$.

## Proof

The three formulas for the fold give $u(t)=a$ if $v(t)=d_2$.
Consequently every pair $(s,t)\in M$ with $\operatorname{Im}W(s,t)=0$
has $u(s),u(t)\le5a$. These two points minimise
$w=\max(u,5a)$ on $K$. If $w(x)=w(y)$, then either $u(x)=u(y)$
or both values lie in $[0,5a]$. Either case gives $(x,y)\in M$.
The [minimum-pair theorem](../../../theorems/minimum-pairs-in-a-level-relation.md)
therefore puts $(s,t)$ in $D$.

Suppose $W$ had a continuous logarithm on $D$. Since its imaginary
part never vanishes on $M\setminus D$, it would have a
[continuous logarithm on all of $M$](../../../theorems/continuous-logarithms-from-a-component.md).

Write $\rho=|\operatorname{Re}W|+|\operatorname{Im}W|$. On the
level $\rho=R$ in $K^2$ the
[diamond estimate](not-pseudo-contractible.md) gives
$|u(s)-u(t)|\le4a$. Indeed, putting $b=|v(s)-d_1|$, the three
formulas place $u(s)$ within $2a$ of $1-a-b$ and $u(t)$ within
$2a$ of $a+(R-b)=1-a-b$. Truncating at $a$ cannot increase the
difference, so the level lies in $M$. A logarithm there gives a
[nonvanishing filling](../../../theorems/continuous-logarithm-filling.md)
on $K^2$ agreeing with $W$ where $\rho>R$.

On $s=p$ and $s=q$ the real part is $-d_1$ and $d_2$ respectively.
On $t=p$ and $t=q$ the imaginary part is $-d_2$ and $d_1$ respectively.
Since both $d_1$ and $d_2$ exceed $R$, the filling preserves these
values. This contradicts the
[four-sided zero theorem](../../../theorems/product-winding-four-sides.md).
$\blacksquare$
