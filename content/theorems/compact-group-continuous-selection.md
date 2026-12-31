---
name: 'Continuous selection with prescribed values'
kind: general
concerns:
  properties: [compact, zero-dimensional, completely-metrizable]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.select_closed
---
## Statement

Let $Z$ be [compact](../properties/compact.md) and
[zero-dimensional](../properties/zero-dimensional.md). Let $F(z)$ be a
nonempty closed subset of a complete metric space $Y$ for each $z\in Z$.
Suppose that $\{z:F(z)\cap U\ne\varnothing\}$ is open whenever $U$ is open
in $Y$. Let $t:Z\to Y$ be continuous and suppose $A=\{z:t(z)\in F(z)\}$
is closed.

There is a continuous $f:Z\to Y$ with $f(z)\in F(z)$ everywhere and $f=t$
on $A$.

## Proof

*Clopen choices.* Suppose that each $z$ admits at least one choice of
$y\in Y$ and the set of points admitting a fixed $y$ is open. Take a
finite cover by clopen sets on each of which one choice works throughout.
Subtracting the preceding sets from each member gives a clopen partition.
The corresponding choices give a continuous map.

*Approximate selections.* Put $r_n=2^{-n}$, starting at $n=0$. Require
$f_n(z)$ to be within distance $<r_n$ of some point of $F(z)$, and also
of $t(z)$ when $z\in A$. For each fixed candidate value these conditions
are open by the hypotheses on $F$, $A$ and $t$. The first step is possible
by choosing $t(z)$ on $A$ and any point of $F(z)$ elsewhere, then applying
the clopen choice argument.

At step $n+1$ impose also $d(f_{n+1}(z),f_n(z))<r_n$. For a fixed candidate
this extra condition is open. On $A$ the value $t(z)$ is available. Off
$A$ use a point of $F(z)$ within distance $<r_n$ of $f_n(z)$. The same
clopen choice argument gives $f_{n+1}$.

*The limit.* The geometric bound makes $(f_n)$ uniformly Cauchy. Its
continuous limit belongs to $F(z)$ at each $z$ by closedness and agrees
with $t$ on $A$. $\blacksquare$
