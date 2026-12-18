---
name: No nonempty open subset is planar
status: lean
lean: TopologyByExample.MengerCurve.nonplanar
---
## Statement

No nonempty open subset of the Menger curve admits a continuous injection
into the plane.

## Proof

Every nonempty open subset contains a scaled copy of the whole curve by
[self-similarity](self-similar.md). Let
$$
T=([-1,1]\times\{0\})\cup(\{0\}\times[-1,1])
$$
be a cross. The curve contains a copy of $C\times T$, where $C$ is
the middle-thirds Cantor set. Indeed, send $(s,(u,v))$ to
$((1+u)/4,(1+v)/4,s)$. At least two coordinates lie in $C$ since
$1/4=0.020202\ldots$ in base three, so the
[segment construction](segments.md) applies.

Suppose there is a continuous injection $f$ of $C\times T$ into the
complex plane. Fix $s\in C$. For $r\ne s$ the direction
$$
D_r(x,y)=\frac{f(s,x)-f(r,y)}{|f(s,x)-f(r,y)|}
$$
has a continuous real argument on $T\times T$. Indeed, contract each
cross to its centre and lift the reverse homotopy through
$\theta\mapsto e^{i\theta}$, starting from a constant argument.

Two points at opposite ends of a cross can exchange positions without
meeting. Move one to a spare arm, move the other to the vacated end, then
move the first to the other end. Write $(x(t),y(t))$ for this motion,
$0\le t\le1$. The difference between the arguments at $(x(t),y(t))$
and $(y(t),x(t))$ takes opposite values at the endpoints, possibly
both zero. Thus somewhere
$$
D_r(x(t),y(t))=D_r(y(t),x(t)).
$$
The set of pairs $(r,t)$ satisfying this equality is closed in
$C\times[0,1]$. Both denominators remain nonzero even for $r=s$, since
the moving points never meet. Its projection onto $C$ is closed by
compactness and contains every $r\ne s$. But for $r=s$ the two
directions are opposite. Thus $s$ is isolated. This would make $C$
compact and discrete, contradicting its infinitude. $\blacksquare$
