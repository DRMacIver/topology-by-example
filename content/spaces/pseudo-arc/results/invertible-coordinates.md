---
name: Matching an input and an output in a homeomorphism of powers
status: lean
lean: TopologyByExample.PseudoArcConstruction.homeomorph_coordinate
---
## Statement

Let $e:P^I\to P^J$ be a homeomorphism between powers of the pseudo-arc.
For each $j\in J$ there are $i\in I$ and a homeomorphism $g:P\to P$
such that for all $y\in P^I$ and $z\in P^J$,
$$
e(y)_j=g(y_i),\qquad e^{-1}(z)_i=g^{-1}(z_j).
$$

## Proof

Write $b[j:=x]$ for the vector obtained from a fixed $b\in P^J$ by
putting $x$ at coordinate $j$. The map $y\mapsto e(y)_j$ has the
section $x\mapsto e^{-1}(b[j:=x])$. Choose a
[determining coordinate](sections-of-product-retractions.md) $i$.
Putting $S(x)=e^{-1}(b[j:=x])_i$, we have
$$
y_i=S(x)\quad\Longrightarrow\quad e(y)_j=x.
$$
Let $c=e^{-1}(b)$ and put $T(x)=e(c[i:=x])_j$. Then $TS$ is the
identity.

Apply the same argument to $e^{-1}$, using $i,c$ in place of $j,b$.
This gives $k\in J$ with
$$
z_k=e(c[i:=x])_k\quad\Longrightarrow\quad e^{-1}(z)_i=x.
$$
If $k\ne j$, we could take $x=c_i$ and $z=b[j:=u]$ for every $u$.
Then $S(u)=c_i$ for every $u$, contradicting injectivity. So $k=j$.
Now $z=b[j:=T(x)]$ gives $S(T(x))=x$. Both $S$ and $T$ are continuous
by construction. The two implications give the formulas with $g=T$.
$\blacksquare$
