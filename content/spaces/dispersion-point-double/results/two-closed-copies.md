---
name: Two closed copies meeting at two points
status: lean
lean: TopologyByExample.DispersionDouble.closed_copy_description
order: 1
---
## Statement

The maps $u_+,u_-:C\to X$ are closed embeddings whose images cover $X$.
For $x,y\in C$,
$$u_+(x)=u_-(y)\quad\Longleftrightarrow\quad
x=y\ \text{ and }\ x\in\{p,q\}.$$

## Proof

Both maps are continuous, and projection onto $C$ is a continuous inverse
on either image. Their images are the two graphs defining $X$, hence are
closed and cover $X$.

Equality $u_+(x)=u_-(y)$ forces $x=y$ and $a(x)=-a(x)$, so $a(x)=0$.
Since $a(x)=d(x,p)d(x,q)$, this is equivalent to $x=p$ or $x=q$.
Conversely, $a$ vanishes at both $p$ and $q$, so the two maps agree there.
$\blacksquare$
