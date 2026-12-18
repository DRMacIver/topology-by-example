---
value: true
status: lean
lean: TopologyByExample.InterlockingInterval.scottTopologySpace
---
In the specialisation preorder, $x\le y$ precisely when $y$ belongs
to every generating set $S_n$ containing $x$. Suppose a nonempty
directed set $D$ has a least upper bound $a$. Only finitely many
$S_n$ contain $a$, since membership implies $n<a+1/a$. These include
all generators meeting $D$.

Choose one member of $D$ in each generator meeting $D$. By directedness
there is $d\in D$ above all the chosen points. Thus $d$ belongs to
every generator meeting $D$, so $d$ is itself an upper bound of $D$.
Consequently $a\le d$. Every upper set containing $a$ therefore meets
$D$, and all upper sets are Scott open. These are exactly the open
sets because the space is [Alexandrov](alexandrov.md). $\blacksquare$
