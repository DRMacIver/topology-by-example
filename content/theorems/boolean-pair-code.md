---
name: 'Coding a branch by two generators while avoiding a meagre set'
kind: general
concerns:
  properties: [baire, omega-menger, projectively-menger]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.pair
---
## Statement

Give [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ the Boolean group operation $\oplus$
of coordinatewise bitwise exclusive or. There is a continuous
$C:P^2\to P$ with the following property. For any $f\in P$ and any
meagre $M\subseteq P$, one can choose $x,y$ with
$$
C(x,y)=f,\qquad x,y,x\oplus y\notin M.
$$
Moreover $C(x,y)(n)$ depends only on $x(n)$ and $y(n)$ and is
at most their maximum.

## Proof

Choose a bijection $\pi:\mathbb N^2\to\mathbb N$ with
$\pi(a,b)\geq\max(a,b)$, and let $p$ read the first coordinate
of its inverse. Put
$$
b(a)=\max_{i\leq a}(a\oplus i),\qquad
c(a,d)=
\begin{cases}
p(d)&d>b(a),\\
p(a)&d\leq b(a).
\end{cases}
$$
Take $C$ to apply $c$ coordinatewise. The bound follows from
$p(j)\leq j$.

Each level set $L_m=c^{-1}(m)$ projects onto $\mathbb N$ under
each of $(a,d)\mapsto a,d,a\oplus d$.

* Given $a$, take $d=\pi(m,b(a)+1)$.
* Given $d$, take $a=\pi(m,d)$. Then $d\leq a\leq b(a)$.
* Given $i$, take $a=\pi(m,i)$ and $d=a\oplus i$. Since $i\leq a$,
  we have $d\leq b(a)$.

Thus on $\prod_n L_{f(n)}$ all three coordinatewise maps are
continuous open surjections onto $P$. Indeed, images of basic
cylinders have only finitely many restricted coordinates. The
preimage of $M$ under each map is meagre, since the preimage
of each closed nowhere dense set is closed nowhere dense. The
product of these nonempty discrete spaces is completely metrizable,
so the Baire theorem gives a pair outside all three preimages. $\blacksquare$
