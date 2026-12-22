---
value: true
status: lean
lean: TopologyByExample.ContinuumIndependentPowerset.pseudoradial
---
Let $C$ contain the limits of all transfinite sequences in $C$. A point of $D$ in $\overline C$ is
in $C$, because it is isolated. Let $y\in\overline C$ be a family.

If $p\in C$ and $w$ is contained in the trace of $p$, then $p$ is in every neighbourhood of $w$.
So the constant sequence $p$ converges to $w$, and $w\in C$. For a finite $F\subseteq y$ the set
$O_F$ meets $C$, so $F\in C$.

We show by induction on $|w|$ that every $w\subseteq y$ is in $C$. This has been done for finite
$w$. If $w$ is infinite, enumerate it in the order type of its cardinality. The initial segments
$w_\alpha$ have smaller cardinality, so they are in $C$. A finite subset of $w$ is contained in
$w_\alpha$ for all large $\alpha$, so the sequence $(w_\alpha)$ converges to $w$ and $w\in C$. In
particular $y\in C$, and $C$ is closed. $\blacksquare$
