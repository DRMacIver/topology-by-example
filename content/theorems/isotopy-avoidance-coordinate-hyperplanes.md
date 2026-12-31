---
name: Small isotopies avoiding a prescribed map on coordinate hyperplanes
kind: general
concerns: {properties: [compact, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.avoid_onFaces
---
## Statement

Let $E$ be a finite power of $\mathbb R$ with the maximum norm and let
$K\subseteq E$ be [compact](../properties/compact.md) and contained in a
finite union of hyperplanes of the form $x_i=c$.

Given any open $U\supseteq K$, continuous $f\colon E\to E$ and
$\varepsilon>0$, there is an isotopy $H_t$ of $E$ starting at the
identity such that
$$
H_t(x)=x\quad(x\notin U),\qquad
\|H_t(x)-x\|<\varepsilon\quad(x\in E),\qquad
H_1(x)\ne f(x)\quad(x\in K).
$$
Here an isotopy is a family of homeomorphisms indexed by $t\in[0,1]$
such that both $H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

We argue by induction on the dimension. The empty set needs only the
stationary isotopy, and in dimension zero there are no coordinate
hyperplanes.

*Finite unions.* Suppose we know the result for two compact sets $A,B$.
For their union first take an isotopy $H_t$ for $A$ with bound
$\varepsilon/2$. Put $g=H_1^{-1}\circ f$. It moves every point of
$A$, so $\|g(x)-x\|$ has a positive lower bound there. Take a second
isotopy $G_t$ for $B$ with target $g$ and bound smaller than both this
lower bound and $\varepsilon/2$. Now $G_1$ differs from $g$ throughout
$A\cup B$. Both isotopies fix the complement of $U$, and the triangle
inequality gives the required bound for $H_t\circ G_t$.

Thus we may intersect $K$ with each of its finitely many hyperplanes and
treat one intersection at a time. Write $E=\mathbb R\times V$ and take
$K=\{c\}\times C$ with $C$ nonempty and compact. By compactness there
are $r>0$ and an open $W\supseteq C$ with $(c-r,c+r)\times W\subseteq U$.
Write
$$
f(c,z)=(c+a(z),b(z)).
$$

*The normal coordinate.* Set $\eta=\min(r/2,\varepsilon)$. We choose
a continuous $p\colon V\to\mathbb R$ differing from $a$ by less than
$\eta$ on $C$, whose zeros lie on finitely many coordinate hyperplanes.
For zero-dimensional $V$ take a nearby nonzero constant. Otherwise
choose $M$ bounding $|a|$ on $C$ and $\delta>0$ such that points of
$C$ less than $\delta$ apart have $a$-values less than $\eta$ apart.
Take $L>0$ with $L\delta>2M$. Each function
$$
q_w(z)=a(w)+L\|z-w\|,\qquad w\in C,
$$
is greater than $a(z)-\eta$ on $C$, by considering distances below
$\delta$ and those at least $\delta$. It is less than $a(z)+\eta$ near
$w$. Finitely many of these neighbourhoods cover $C$. Take $p$ to be
the minimum of the corresponding functions. At any zero one of those
functions vanishes. Each such zero set is empty or a sphere for the
maximum norm, hence lies on finitely many coordinate hyperplanes.

By [Urysohn's lemma](urysohns-lemma.md) choose a continuous
$\beta\colon V\to[0,1]$ equal to one on $C$ and zero outside
$W\cap\{z:|a(z)-p(z)|<\eta\}$. Then $v=\beta(a-p)$ vanishes off $W$,
satisfies $|v|<\eta$ everywhere and agrees with $a-p$ on $C$.

*The other coordinates.* By induction take an isotopy $k_t$ of $V$
starting at the identity, fixing the complement of $W$, moving all
points by less than $\varepsilon$ and ending distinct from $b$ on
$C\cap p^{-1}(0)$. Take a continuous $\lambda\colon\mathbb R\to[0,1]$
equal to one for $|y-c|\le r/2$ and zero for $|y-c|\ge r$. Define
$$
y=u+t\max(1-|u-c|/r,0)v(z),\qquad
H_t(u,z)=(y,k_{t\lambda(y)}(z)).
$$
For fixed $t,z$ the map $u\mapsto y$ is strictly increasing since its
added term has Lipschitz constant at most $|v(z)|/r<1$. It fixes the
exterior of $(c-r,c+r)$, so is onto. Its inverse depends continuously
on $t,z,y$ since any two values of $u$ bracketing the solution still
bracket it for all nearby parameters. To invert $H_t$ first recover
$z$ using $k_{t\lambda(y)}^{-1}$, then recover $u$ in this way.

The formula gives $H_0=\mathrm{id}$, fixes the complement of the cylinder
and satisfies the displacement bound in both coordinates. On $K$ we have
$H_1(c,z)=(c+v(z),k_1(z))$. Equality with $f(c,z)$ would imply $p(z)=0$
from the first coordinate, contradicting the choice of $k_1$ in the
remaining coordinates. $\blacksquare$
