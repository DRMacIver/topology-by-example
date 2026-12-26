---
value: true
status: lean
lean: instance
---
## Proof

Let $x\in O$ with $O$ open. Choose a basic neighbourhood $W$ of $x$
inside $O$ with cutoff $a$. Keep the same deletions and lower the cutoff
to $b$ with $h(x)<b<a$, giving $V$. To see that $V\ll O$, take a free
ultrafilter $p$ containing $V$ and apply the
[ultrafilter criterion](../../theorems/way-below-open-ultrafilter.md).

*If $p$ contains a branch $B$*, $V\cap B$ is infinite. The cutoff
condition gives $t_B\le b$, and none of the deletions forming $W$ can
delete $B$. Thus $W$ contains all but finitely many points of $B$, since
$t_B<a$ and all other branches meet $B$ finitely. Choose $u\in W\cap U_B$.
Every basic neighbourhood of $u$ has cutoff above $t_B$ and cannot delete
$B$, so it too contains all but finitely many points of $B$. Hence $p$
converges to $u\in O$.

*If $p$ contains no branch*, take $y\in W$ with $b<h(y)<a$ by the
[interval argument](index.md). A basic neighbourhood of $y$ contains $V$
apart from finitely many branches and finitely many points. The complements
of all these exceptions belong to $p$, so $p$ converges to $y\in O$.
$\blacksquare$
