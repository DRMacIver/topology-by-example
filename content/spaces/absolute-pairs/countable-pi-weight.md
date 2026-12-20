---
value: true
status: lean
lean: instance
---
*Open sets in the absolute.* Every nonempty open $W\subseteq C$
contains $q^{-1}(V)$ for some nonempty open $V\subseteq K$.
Indeed, the second-coordinate map
$C\to S(\mathrm{RO}(K))$ into the Stone space of regular open sets
is an [embedding](../../theorems/iliadis-absolute-separation.md).
The sets of ultrafilters containing a given regular open set form
a basis of that Stone space. Thus $W$ contains a nonempty set of
the form
$$
\{(x,u)\in C:u(V)=1\},\qquad V\in\mathrm{RO}(K).
$$
Such a $V$ is nonempty since $u(\varnothing)=0$. Every point with
$x\in V$ lies in this set by the definition of the absolute.

*A $\pi$-base.* For each finite binary word $s$ take
$[q^{-1}(N_s)]$, where $N_s$ is the
[cylinder of sequences beginning with $s$](../cantor-set/index.md).
These sets are open and nonempty since $q$ is a continuous surjection.
Every nonempty $[W]$ contains one of them by choosing $V$ as above and
then a cylinder inside $V$. There are only countably many finite
binary words. $\blacksquare$

In particular the space has
[countable $\pi$-character](../../theorems/countable-pi-weight-implies-countable-pi-character.md).
