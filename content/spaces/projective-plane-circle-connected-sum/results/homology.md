---
name: Homology over a commutative ring
order: 3
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.homology
---
## Statement

For every commutative ring $R$, singular homology is given by
$$
H_n(M;R)\cong
\begin{cases}
R & 0\le n\le 4,\\
0 & n>4.
\end{cases}
$$

## Proof

The [punctured summands](fundamental-group.md) have homotopy types
$U\simeq S^2$, $V\simeq S^3\vee S^1$, and $U\cap V\simeq S^3$.
Use coefficients in $R$ throughout. By the sphere calculation
and the [wedge isomorphism](../../../theorems/wedge-positive-homology-sum.md),
the positive homology of $U$ consists of a copy of $R$ in degree two,
and that of $V$ consists of one copy each in degrees one and three.

Consider the sum of the two inclusion maps
$$
d_n:H_n(U)\oplus H_n(V)\longrightarrow H_n(M).
$$
For $n>0$ other than three it is injective by Mayer–Vietoris,
since $H_n(U\cap V)=0$. To see injectivity for $n=3$,
observe that $H_3(U)=0$ and that inclusion of the vertical
three-sphere in $\{x\}\times B$ gives an isomorphism onto $H_3(V)$.
The projection $(a,(b_1,b_3))\mapsto b_3$ retracts $M$ onto that sphere.
Thus no nonzero class in $H_3(V)$ dies in $M$.

The map $d_n$ is surjective for $n>1$ other than four, since then
$H_{n-1}(U\cap V)=0$. For $n=1$ it is surjective because the
degree-zero map out of the overlap is $r\mapsto(r,-r)$, which
is injective. This gives the result in every positive degree
except four.

In degree four both open sets have zero homology, so in the exact sequence
$$
0\longrightarrow H_4(M)\xrightarrow{\partial} H_3(U\cap V)
\longrightarrow H_3(U)\oplus H_3(V)\xrightarrow{d_3} H_3(M)
$$
the boundary is injective. Injectivity of $d_3$ makes the map immediately
before it zero. Hence $\partial$ is also surjective and $H_4(M)\cong R$.
Finally [path connectedness](../connected.md) gives $H_0(M)\cong R$. $\blacksquare$
