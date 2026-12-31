---
value: false
status: lean
lean: TopologyByExample.FiveLetters.not_homeomorphismFixedPointProperty
---
Write $R$ for the [free half-turn of $X$](../octagon-of-pages/homeomorphism-fixed-point-property.md).
The projection $P$ forgets the first factor and the page copy numbers,
so $PR=P$. The two points $x_0$ and $Rx_0$ lie in $F\times\{s_{00}(d)\}$,
since the common face is fixed on the book. Choose a path $a$ there
from $x_0$ to $Rx_0$ using
[path connectedness of $F$](../octagon-of-pages/path-connected.md).
It projects to the constant path at $d$.

On the universal path cover $U$, put
$$
 T[\alpha]=[a*(R\circ\alpha)],
$$
where $*$ means concatenation in the displayed order. This is
continuous since it takes short continuations of a path to their
images under $R$. Let $\Pi$ send a path class in $U$ to the
class of its projection in the universal path cover of $D$ at $d$.
Then $\Pi T=\Pi$.

If $u,u'\in U$ have equal endpoints and $\Pi u=\Pi u'$, write
$u'=gu$ for $g\in\Gamma$. Its projected loop fixes $\Pi u$
by prepending. Cancelling the path by its reverse shows that
this loop is nullhomotopic, so $\rho(g)=1$. Thus $(u,y)$ and
$(u',y)$ have the same orbit for each $y$.

For any $g\in\Gamma$, the two points $T(gu)$ and $gTu$ have
equal endpoints and equal images under $\Pi$, since projection
commutes with prepending and $\Pi T=\Pi$. The preceding argument
applied with fibre coordinate $\rho(g)y$ shows that
$(u,y)\mapsto(Tu,y)$ induces a continuous map of $E$.
Its square is the identity by the same argument applied to
$T^2u$ and $u$. It is therefore a homeomorphism, and a fixed
point would project to a fixed point of $R$. $\blacksquare$
