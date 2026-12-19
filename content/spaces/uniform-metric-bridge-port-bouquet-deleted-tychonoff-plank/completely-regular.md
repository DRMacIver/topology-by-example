---
value: true
status: lean
lean: TopologyByExample.LiphamUniformPort.UniformPortPlank.completelyRegularSpace
---
## Proof

Let $W$ be an open set containing $x$. We find a continuous $f:X\to I$ with $f(x)=1$ that vanishes outside $W$. By the definition of the topology, $f$ is continuous if its restriction to $B$ and every $f\circ c_b$ are continuous. The space $Y$ is metrizable, and the deleted Tychonoff plank $B$ is completely regular, being a subspace of a compact Hausdorff space.

*Case $x=(b,y)$ with $y\notin P$.* Take a continuous $\varphi:Y\to I$ with $\varphi(y)=1$ that vanishes outside $c_b^{-1}(W)\setminus P$. Put $f(c_b(z))=\varphi(z)$ and $f=0$ elsewhere.

*Case $x=q$, an apex other than $p_0$.* For each $b\in B$ take a continuous $\varphi_b:Y\to I$ with $\varphi_b(q)=1$ that vanishes outside $c_b^{-1}(W)$ and at every other apex. Put $f(c_b(z))=\varphi_b(z)$ and $f=0$ on $B$.

*Case $x=b\in B$.* Take a continuous $g:B\to I$ with $g(b)=1$ that vanishes outside $W\cap B$. For $e\in B$ with $g(e)>0$, take a continuous $\psi_e:Y\to I$ with $\psi_e(p_0)=1$ that vanishes outside $c_e^{-1}(W)$ and at every other apex; if $g(e)=0$, let $\psi_e=0$. Put $f=g$ on $B$ and $f(c_e(z))=g(e)\psi_e(z)$.

In each case the definitions agree at the points shared by several copies, $f$ is continuous on $B$ and on every copy, $f(x)=1$, and $f=0$ outside $W$. $\blacksquare$
