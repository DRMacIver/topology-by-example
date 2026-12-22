---
value: true
status: lean
lean: TopologyByExample.LiphamSharp.CountablePsi.completelyRegularSpace
---
## Proof

Let $F\subseteq X$ be closed and $x\notin F$. We find a continuous $f:X\to I$ with $f(x)=1$ that vanishes on $F$. A function on $X$ is continuous if each $f\circ c_d$ is continuous and the preimages of open sets satisfy the second and third conditions defining the topology. The space $Y$ is metrizable.

*Case $x=(b,y)$ with $y\notin P$.* Take a closed neighbourhood $K$ of $y$ in $Y$ inside $c_b^{-1}(X\setminus F)\setminus P$, and a continuous $\varphi:Y\to I$ with $\varphi(y)=1$ that vanishes outside $K$. Let $f(c_b(z))=\varphi(z)$ and $f=0$ elsewhere. Around every point of $B$ and every apex, $f$ vanishes on the sets given by $U=Y\setminus K$.

*Case $x=q$, an apex other than $p_0$.* Choose $U$ as in the third condition for $X\setminus F$, and a continuous $\varphi:Y\to I$ with $\varphi(q)=1$ that vanishes outside $U$ and at every other apex. Then $f=\varphi\circ\pi$ is continuous and vanishes on $F$.

*Case $x=b\in B$.* Choose $U$ and $V$ as in the second condition for $X\setminus F$. The MAD $\Psi$-space is [zero-dimensional](../mad-psi-space/zero-dimensional.md) and Hausdorff, hence completely regular, so there is a continuous $g:B\to I$ with $g(b)=1$ that vanishes outside $V$. Take a closed neighbourhood $K\subseteq U$ of $p_0$ that meets $P$ only in $p_0$, and a continuous $\psi:Y\to I$ with $\psi(p_0)=1$ that vanishes outside $K$. Put $f(c_d(z))=g(d)\psi(z)$; this is well defined because $\psi$ vanishes at the other apexes. Then $f(b)=1$, and $f(c_d(z))>0$ forces $d\in V$ and $z\in U$, so $f=0$ on $F$. Each $f\circ c_d$ is continuous, the value $g(d)\psi(z)$ depends continuously on $(d,z)$, and $f$ vanishes on the set given by $Y\setminus K$ around each apex. So $f$ is continuous. $\blacksquare$
