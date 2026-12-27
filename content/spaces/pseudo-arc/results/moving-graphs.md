---
name: Graphs on a subcontinuum moved off itself
status: lean
lean: TopologyByExample.PseudoArcConstruction.approximate_graph_of_disjoint
---
## Statement

Let $T$ be connected and $H:T\times P\to P$ continuous, with
$H_a$ the identity on the pseudo-arc $P$ at some $a\in T$. Write
$H_c(z)=H(c,z)$. If $H_b(B)$ is disjoint from a subcontinuum $B$
for some $b\in T$, then for every $x,y\in B$ and every
$\varepsilon>0$ there are $c\in T$ and $z\in B$ with
$$
d(z,x)<\varepsilon,\qquad d(H_c(z),y)<\varepsilon.
$$

## Proof

When $x=y$ take $c=a$ and $z=x$. Otherwise choose $\delta>0$
less than all of $\varepsilon/3$, $d(x,y)/5$ and the positive
distance between the disjoint compact sets $B$ and $H_b(B)$.
Take a [local fold with prescribed ends](prescribed-fold-ends.md)
in $B$ at scales $\delta=\eta$, with $d(p,y)<\delta$ and
$d(q,x)<\delta$.

Use the [folded field $W$ and diagonal component $D$](fold-winding.md).
Insert the family into just the second input to form
$$
F(c,(s,t))=W(s,H_c(t))\qquad(c\in T,\ (s,t)\in D).
$$
At $b$ this function has a continuous logarithm. Indeed a zero of
the imaginary part would put $H_b(t)$ within $\delta$ of $p\in B$,
by the [turning level estimate](folded-families.md). Thus the
principal logarithm is continuous there.

At $a$ the function reduces to $W$ on $D$, which has
[no continuous logarithm](fold-winding.md). Since $D$ is compact
and $T$ connected, the
[logarithm theorem for families](../../../theorems/continuous-logarithms-in-connected-families.md)
forces a zero of $F$. At such a zero $d(s,q)<\delta$ and
$d(H_c(t),p)<\delta$. Also $d(t,s)<\delta$ by the definition of
the component. Taking $z=t$ gives both inequalities. $\blacksquare$
