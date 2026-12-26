---
value: true
status: lean
lean: instance
---
## Proof

Fix a basic neighbourhood $W$ of $x$ with cutoff $a$. Keep all its
deletions and lower the cutoff to $b$ with $h(x)<b<a$, obtaining $V$.
We show that $V$ is [way below](../../properties/core-compact.md) $W$.

*Covering most of $V$.* Take an open cover of $W$. By the
[interval argument](hyperconnected.md) there is a point of $W$ of
height greater than $b$. A cover member containing that point includes
a basic neighbourhood with cutoff above $b$. It covers $V$ except
possibly for finitely many points and parts of finitely many branches.

*Covering the branches.* If a branch $B(t,i)$ meets $V$ infinitely,
then $t\le b$ and $W$ does not delete the branch. Since $t<a$ and
other branches meet this one only finitely, $W$ contains all but
finitely many points of $U(t,i)$. Take a cover member containing one
of them. Any basic neighbourhood of this upper point has cutoff
above $t$ and cannot delete $B(t,i)$, so it covers all but finitely
many points of the branch.

After finitely many such choices only finitely many points remain.
Covering them individually gives the required finite family. $\blacksquare$
