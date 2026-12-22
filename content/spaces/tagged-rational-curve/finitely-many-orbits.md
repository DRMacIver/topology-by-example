---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.orbits
---
## Proof

We show that $N_0$, $N_1$, $\{c_{j,q}:j\in\mathbb R,q\in\mathbb Q\}$, $\{d_x:x\in N_1\}$, $\{\ell_x:x\in N_1\}$ and $\{\omega\}$ each lie in one orbit of the homeomorphism group of $X$.

*Extending homeomorphisms.* Let $g$ be a homeomorphism of $N$ which permutes the sets $N_{j,q}$. Then $g$ maps $N_1$ onto itself. It extends to a homeomorphism of $X$ which fixes $\omega$, sends $d_x$ to $d_{g(x)}$ and $\ell_x$ to $\ell_{g(x)}$, and sends $c_{j,q}$ to $c_{i,p}$ if $g(N_{j,q})=N_{i,p}$. In particular it sends $c(x)$ to $c(g(x))$, so it preserves open sets, as does its inverse. So it suffices to show that such homeomorphisms $g$ act transitively on $N_0$ and on $N_1$. Transitivity on the points $c_{j,q}$ then follows, because the sets $N_{j,q}$ are nonempty and pairwise disjoint.

*Automorphisms of the line.* Let $a$ and $b$ be both rational or both irrational. There is an increasing bijection $e:\mathbb R\to\mathbb R$ with $e(\mathbb Q)=\mathbb Q$ and $e(a)=b$. If both are rational, take a translation. Suppose that both are irrational. By Cantor's theorem any two nonempty countable dense linear orders without least or greatest element are isomorphic. So there are order isomorphisms from $\mathbb Q\cap(-\infty,a)$ onto $\mathbb Q\cap(-\infty,b)$ and from $\mathbb Q\cap(a,\infty)$ onto $\mathbb Q\cap(b,\infty)$. Together they form an automorphism of the ordered set $\mathbb Q$, which extends uniquely to an increasing bijection $e$ of $\mathbb R$, and $e(a)=b$.

*Homeomorphisms of $N$.* For each $j$ let $e_j$ be an increasing bijection of $\mathbb R$ with $e_j(\mathbb Q)=\mathbb Q$, such that $e_j$ is the identity for all but countably many $j$. Then $x\mapsto(e_j(x_j))_j$ is a homeomorphism of $N$ which maps $N_{j,q}$ onto $N_{j,e_j(q)}$. A permutation of the index set also induces a homeomorphism of $N$ which permutes the sets $N_{j,q}$.

*Transitivity.* Let $x,y\in N_0$. For each $j$ with $x_j\ne y_j$ choose $e_j$ as above with $e_j(x_j)=y_j$, and let $e_j$ be the identity for all other $j$. As $x_j=y_j=\sqrt2$ for all but countably many $j$, this gives a homeomorphism which maps $x$ to $y$. Let $x,y\in N_1$. If their rational coordinates are at different places, a transposition of two indices moves the rational coordinate of $x$ to the place of the rational coordinate of $y$. After this the previous argument applies, with a translation at this place. $\blacksquare$
