---
value: true
status: lean
lean: TopologyByExample.WeakComb.cutPointSpace
---
Let $p$ be a point of the [connected comb](connected.md).
We give a continuous surjection $f$ onto $\mathbb R$ taking the
value $f(p)$ only at $p$.

If $p$ lies off the spine on $L_n$, take the ordinary signed
coordinate on $L_n$ and set $f=0$ everywhere else.
If $p$ has coordinate $a$ on the spine, take the usual coordinate
on the spine. Give each line attached away from $a$ the constant
value of its attachment point. On a line attached at $a$, if there
is one, put $f(t)=a+|t|$.

In each case the restrictions to the lines are continuous and agree
at the attachments. Removing $p$ leaves a space whose image is
$\mathbb R\setminus\{f(p)\}$, which is disconnected. $\blacksquare$
