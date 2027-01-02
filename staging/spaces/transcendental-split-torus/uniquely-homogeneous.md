---
value: false
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.not_uniquelyHomogeneous
---
For $z\in T$ let $a(z)\in[0,\frac14]$ be half the distance of the first coordinate of $z$ from $\mathbb Z$. Consider the map
$$
f\colon X\to X,\qquad f(z,i)=(z+v(a(z)),i).
$$
We have $|a(z+v(s)+u(t))-a(z)|\le|s|/2$ for all $s$ and $t$.

*The map $f$ is continuous.* Let $(w,j)\in B_{\varepsilon/2}(z,i)$ and $w=z+v(s)+u(\pm t)$ as in the definition of this set. Then $w+v(a(w))=z+v(a(z))+v(s+a(w)-a(z))+u(\pm t)$, and $|s+a(w)-a(z)|<\varepsilon$. So $f(w,j)\in B_\varepsilon(f(z,i))$.

*The map $f$ is injective.* Let $z+v(a(z))=w+v(a(w))$. Then $w=z+v(s)$ with $s=a(z)-a(w)$. So $|s|=|a(w)-a(z)|\le|s|/2$, and $s=0$.

*The map $f$ is surjective.* Let $w\in T$. The continuous function $s\mapsto s-a(w-v(s))$ is not positive at $0$ and not negative at $1$. So it has a zero $s$. For $z=w-v(s)$ we have $a(z)=s$ and $z+v(a(z))=w$.

Since $X$ is [compact](compact.md) and [Hausdorff](t2.md), $f$ is a homeomorphism. It fixes $(0,+)$. But it does not fix $(z,+)$ for $z=(\frac12,0)$, since $a(z)=\frac14$ and $v(\frac14)\neq0$. So $f$ and the identity are two different homeomorphisms that map $(0,+)$ to itself. $\blacksquare$
