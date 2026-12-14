---
value: false
status: lean
lean: TopologyByExample.CWComplexes.sphere_not_hSpace
---
Suppose $m:S^2\times S^2\to S^2$ is a multiplication with homotopy unit $e$.
Let $u$ generate $H^2(S^2;\mathbb Q)$ and let $a,b$ be its pullbacks
along the two projections. By the Künneth formula, $a,b$ form a basis in
degree two and $a\smile b$ generates the one-dimensional cohomology in degree
four. Restricting $m$ to either axis through $(e,e)$ gives a map homotopic
to the identity, so $m^*u=a+b$.

Since $H^4(S^2;\mathbb Q)=0$, the squares of $u,a,b$ all vanish. But
graded commutativity and naturality give
$$
0=m^*(u\smile u)=(a+b)\smile(a+b)=2a\smile b\ne 0.
$$
This contradiction rules out such a multiplication. $\blacksquare$
