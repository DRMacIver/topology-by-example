---
value: true
status: lean
lean: instance
---
## Proof

Given $x$ in an open set $O$, take a basic neighbourhood $W\subseteq O$
of $x$ with cutoff $a$. Lower the cutoff to $b$ with $h(x)<b<a$,
keeping all the deletions, to obtain $V$. We show that $V\ll O$ by
the [ultrafilter test](../../theorems/way-below-open-ultrafilter.md).
Take a free ultrafilter $p$ containing $V$.

*Some branch $B$ belongs to $p$.* Then $V\cap B$ is infinite. Thus
$W$ does not delete $B$, and $t_B\le b$ since otherwise $B$ has only
finitely many points of height below $b$. As $t_B<a$ and every other
branch meets $B$ only finitely, $W$ contains all but finitely many
points of $B$. Take $u\in U_B\cap W$. Every basic neighbourhood of
$u$ has cutoff above $t_B$ and cannot delete $B$. It too contains all
but finitely many points of $B$. Hence $p$ converges to $u\in O$.

*No branch belongs to $p$.* Choose $y\in W$ with $b<h(y)<a$ by the
[interval argument](index.md). Any basic neighbourhood of $y$ contains
$V$ except possibly for points of finitely many branches and finitely
many other points. It therefore belongs to $p$, giving the limit
$y\in O$. $\blacksquare$
