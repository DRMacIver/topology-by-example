---
value: true
status: lean
lean: instance
---
## Proof

For every directed edge $(x, y) \in E(X)$, define the edge map $\varphi_{x,y} : A \to B(X)$ by
$\varphi_{x,y}(p_0) = v(x)$, $\varphi_{x,y}(p_1) = v(y)$, and $\varphi_{x,y}(s) = e(x, y; s)$ for
$s \in A^\circ$. For any open set $W \subseteq B(X)$, the preimage $\varphi_{x,y}^{-1}(W)$ is open
in $A$: interior points in $A^\circ$ have open neighbourhoods in $A^\circ$ (which is open in $A$) by
condition (2), while $p_0$ and $p_1$ (when mapped into $W$) have open metric balls
$B(p_0, \min(\varepsilon_1, d_0))$ and $B(p_1, \min(\varepsilon_2, d_0))$ inside
$\varphi_{x,y}^{-1}(W)$ by condition (3). Thus each $\varphi_{x,y}$ is continuous.

Because [Bernstein’s connected set $A$ is connected](../bernstein-connected-set/connected.md), the
image $S_{x,y} = \varphi_{x,y}(A)$ is a connected subset of $B(X)$ containing $v(x)$, $v(y)$, and
every edge point $e(x, y; s)$. Fix a vertex $x_0 \in X$. For every $x \in X \setminus \{x_0\}$, the
connected set $S_{x_0, x}$ contains both $v(x_0)$ and $v(x)$; for every edge point $e(x, y; s)$, the
union of $S_{x, y}$ with $\{v(x_0)\}$ (if $x = x_0$) or with $S_{x_0, x}$ (if $x \ne x_0$) is a
connected subset of $B(X)$ containing both $v(x_0)$ and $e(x, y; s)$. Thus $B(X)$ is a union of
connected subsets all containing $v(x_0)$, so $B(X)$ is connected. $\blacksquare$
