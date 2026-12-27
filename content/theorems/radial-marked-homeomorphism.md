---
name: Matching two marked unit spheres by a norm-preserving homeomorphism
kind: general
concerns: {properties: [homogeneous, metrizable]}
status: lean
lean: TopologyByExample.RadialHomeomorph.exists_marked
---
## Statement

Let $E,F$ be linearly homeomorphic real normed spaces.
Given unit vectors $x\in E$ and $y\in F$, there is a
homeomorphism $h:E\to F$ carrying $x$ to $y$ and satisfying
$\|h(v)\|=\|v\|$ for all $v\in E$.

## Proof

Start with a linear homeomorphism $L:E\to F$. Choose a bounded
linear functional $f$ on $F$ with $f(Lx)$ and $f(y)$ both
nonzero. Indeed the two requirements exclude only two proper
hyperplanes of the dual by Hahn–Banach. Rescale so that $f(Lx)=1$.
The continuous linear map $A(w)=w+f(w)(y-Lx)$ is invertible,
with inverse $w\mapsto w-f(w)(y-Lx)/f(y)$.
Thus $G=AL$ is a linear homeomorphism sending $x$ to $y$.

Set $h(0)=0$ and $h(v)=\|v\|Gv/\|Gv\|$ for $v\ne0$.
It preserves norms and hence is continuous also at zero.
The same formula for $G^{-1}$ supplies its inverse. $\blacksquare$
