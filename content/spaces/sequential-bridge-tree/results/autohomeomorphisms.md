---
name: Autohomeomorphisms permuting the apexes
order: 6
status: lean
lean: TopologyByExample.SequentialBridgeTree.exists_homeo_apex
---
## Statement

Let $\sigma$ be a permutation of $I$ with $\sigma(i)=i$ for all but countably many
$i$. Then there is a homeomorphism $g\colon X\to X$ with $g(a_i)=a_{\sigma(i)}$ for
every $i\in I$.

## Proof

Let $N=\{i:\sigma(i)\neq i\}$, a countable set. We show in turn that $\sigma$
preserves $\mathcal F$, that it induces a homeomorphism $\tau$ of $P$ fixing $p$ and
preserving $B$, and that $\tau$ induces the required homeomorphism $g$ of $X$.

*The ultrafilter is preserved.* Let $A\subseteq I$. If $A\in\mathcal F$ then
$A\setminus N\in\mathcal F$, since $\mathcal F$ contains every cocountable set and is
closed under finite intersections. For $i\in A\setminus N$ we have
$\sigma(i)=i\in A$, so $A\setminus N\subseteq\sigma^{-1}(A)$ and
$\sigma^{-1}(A)\in\mathcal F$. Conversely, if $\sigma^{-1}(A)\in\mathcal F$ then
$\sigma^{-1}(A)\setminus N\in\mathcal F$, and for $i$ in this set
$i=\sigma(i)\in A$; so $\sigma^{-1}(A)\setminus N\subseteq A$ and $A\in\mathcal F$.
Thus $A\in\mathcal F$ if and only if $\sigma^{-1}(A)\in\mathcal F$.

*The induced map on the cube.* Define $\tau\colon P\to P$ by
$\tau(x)(A)=x(\sigma^{-1}(A))$. Each coordinate of $\tau(x)$ is a coordinate of $x$,
so $\tau$ is continuous. The map $\tau'$ defined in the same way from $\sigma^{-1}$
is continuous and inverse to $\tau$, so $\tau$ is a homeomorphism. By the previous
paragraph $\tau(p)(A)=1$ if and only if $\sigma^{-1}(A)\in\mathcal F$, if and only if
$A\in\mathcal F$, so $\tau(p)=p$. Also $\tau(e_i)(A)=1$ if and only if
$i\in\sigma^{-1}(A)$, that is $\sigma(i)\in A$, so $\tau(e_i)=e_{\sigma(i)}$. If
$x(A)=x(I\setminus A)$ then
$$\tau(x)(\sigma(A))=x(A)=x(I\setminus A)=\tau(x)\bigl(I\setminus\sigma(A)\bigr),$$
since $\sigma^{-1}(I\setminus\sigma(A))=I\setminus A$. So $\tau(B)\subseteq B$. The
same holds for $\tau'$, and the set $N$ of indices moved by $\sigma^{-1}$ is the same
countable set, so $\tau'$ also fixes $p$ and permutes the points $e_i$. Hence $\tau$
maps $B$ onto $B$ and $Y$ onto $Y$.

*The induced map on the tree.* Every non-apex vertex is $r_w(x)$ for exactly one
vertex $w$ and one $x\in B$. Define $g$ stage by stage: $g(a_i)=a_{\sigma(i)}$, and
once $g(w)$ is defined put $g(r_w(x))=r_{g(w)}(\tau(x))$ for $x\in B$. This
identity also holds for $x=p$ and $x=e_i$: there $r_w(p)=w$ and
$r_{g(w)}(\tau(p))=r_{g(w)}(p)=g(w)$, and $r_w(e_i)=a_i$ and
$r_{g(w)}(\tau(e_i))=r_{g(w)}(e_{\sigma(i)})=a_{\sigma(i)}=g(a_i)$. So
$$g(r_w(x))=r_{g(w)}(\tau(x))\qquad\text{for every vertex }w\text{ and every }x\in Y.$$
The same construction from $\sigma^{-1}$ and $\tau'$ gives a map $g'$. Induction on
the stage shows that $g'(g(v))=v$ and $g(g'(v))=v$ for every vertex $v$: both hold
for apexes, and if they hold for $w$ then
$g'(g(r_w(x)))=g'(r_{g(w)}(\tau(x)))=r_{g'(g(w))}(\tau'(\tau(x)))=r_w(x)$ for
$x\in B$, and symmetrically. So $g$ is a bijection with inverse $g'$.

*Continuity.* Let $U\subseteq X$ be open. Let $w$ be a vertex and let $x_n\in B$
converge to $x\in Y$ with $r_w(x)\in g^{-1}(U)$, that is
$r_{g(w)}(\tau(x))\in U$. The points $\tau(x_n)$ lie in $B$ and converge to
$\tau(x)\in Y$, so, since $U$ is open, $r_{g(w)}(\tau(x_n))\in U$ for all large
$n$, that is $r_w(x_n)\in g^{-1}(U)$. Hence $g^{-1}(U)$ is open and $g$ is
continuous. The same argument with $\sigma^{-1}$ in place of $\sigma$ shows that
$g'$ is continuous, so $g$ is a homeomorphism. $\blacksquare$
