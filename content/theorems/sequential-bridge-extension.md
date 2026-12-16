---
name: Extending binary functions from part of a Cantor cube
kind: general
status: lean
lean: TopologyByExample.SequentialBridge.exists_continuous_extension_of_bad
---
## Statement

Put $I=\omega_1\times\mathbb N$, with $\omega_1$ the first uncountable
ordinal, and $P=2^{\mathcal P(I)}$, with $2=\{0,1\}$ discrete and the
product topology on $P$. Let
$$B=\{x\in P:x(A)=x(I\setminus A)\text{ for some }A\subseteq I\}.$$

Suppose every sequentially continuous binary function on $P$ is continuous.
If $B\subseteq S\subseteq P$ and $f\colon S\to 2$ satisfies
$f(x_n)\to f(x)$ whenever a sequence in $B$ converges in $P$ to a point
$x\in S$, then $f$ extends to a continuous function on $P$.

## Proof

The hypothesis on $P$ holds by the
[sequential continuity theorem for binary cubes](sequentially-continuous-binary-cube.md).
Indeed the coordinate set $\mathcal P(I)$ has size $2^{\aleph_1}\le 2^{\mathfrak c}$
and therefore [lies below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md).

For $i\in I$ let $s_i\colon P\to B$ set the two coordinates $\{i\}$ and
$I\setminus\{i\}$ equal to $1$, leaving the others unchanged. This map
is continuous, so $f\circ s_i$ is sequentially continuous on $P$ and hence
continuous.

Each continuous binary function $g$ on $P$ depends on finitely many
coordinates. The set of pairs $(x,y)\in P^2$ with $g(x)\ne g(y)$ is compact,
being closed in a compact product. The open sets where the two points
disagree at a specified coordinate cover it. A finite subcover gives the
required coordinates.

Choose distinct $i_n\in I$. The functions $f\circ s_{i_n}$ together use
only countably many coordinates. Choose $j\in I$ so that neither $\{j\}$
nor $I\setminus\{j\}$ is among them. For $x\in S$ this gives
$$f(s_{i_n}(s_j(x)))=f(s_{i_n}(x))$$
for every $n$. Since $s_{i_n}(y)\to y$ for every $y\in P$ by coordinatewise
convergence, the two sides tend to $f(s_j(x))$ and $f(x)$, respectively.
Thus the continuous function $f\circ s_j$ extends $f$. $\blacksquare$
