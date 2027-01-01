---
name: 'Convergently strongly Choquet quasi-metrizable spaces are sober'
kind: implication
hypotheses: [quasi-metrizable, convergently-strongly-choquet]
conclusion: sober
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.sober
---
## Statement

Every [quasi-metrizable](../properties/quasi-metrizable.md) space that is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
is [sober](../properties/sober.md).

## Proof

Fix a compatible quasi-metric $d$ and a convergent strategy. Let $A$ be
a nonempty irreducible closed set and put $r_n=1/(n+1)$. Play marks
$x_n\in A$ in open sets $U_n\subseteq B_d(x_n,r_n)$, starting with
any $x_0\in A$.

After the reply $V_n$, choose $w\in A$ for which
$\min\{1,d(w,x_n)\}$ is within $r_n$ of its supremum over $A$.
The open sets $V_n$ and $B_d(w,r_n)$ both meet $A$, so by irreducibility
choose $x_{n+1}\in A$ in their intersection. Take
$U_{n+1}=V_n\cap B_d(x_{n+1},r_{n+1})$. The triangle inequality gives
$$\min\{1,d(y,x_n)\}\le d(x_{n+1},x_n)+2r_n
\qquad(y\in A).$$

The moves form a neighbourhood base at some $z$ in their intersection.
Hence $x_n\to z$, so $z\in A$ and $d(z,x_n)\to0$. Also
$d(x_n,z)<r_n$ by the choice of $U_n$. It follows that
$d(x_{n+1},x_n)\to0$ by the triangle inequality. The displayed estimate
now gives $d(y,x_n)\to0$ for every $y\in A$, whence $d(y,z)=0$.
Thus every neighbourhood of $y$ contains $z$, proving
$A=\overline{\{z\}}$. The generic point is unique by
[$T_0$ separation](quasi-metrizable-implies-t0.md). $\blacksquare$
