---
name: Uniform cones with lexicographic height preserve complete regularity
kind: transfer
operator: pathless-cone
rule: all-implies
property: completely-regular
lean: instance
status: lean
---
## Statement

The uniform cone with lexicographic height over a completely regular space is
completely regular.

## Proof

Let $z\in U$, where $U$ is open in the cone. A continuous function to $[0,1]$
which is zero at $z$ and one outside $U$ suffices.

If $z=v$, choose an initial strip of heights below $\varepsilon>0_K$ inside
$U$. Complete regularity of the compact Hausdorff space $K$ gives a continuous
function $g:K\to[0,1]$ which is zero at $0_K$ and one on $[\varepsilon,1_K]$.
Composing $g$ with height gives the required function.

If $z=(x,t)$, complete regularity of the cylinder gives a continuous
$f:X\times(K\setminus\{0_K\})\to[0,1]$ which is zero at $z$ and one outside
the trace of $U$. Choose $0_K<a<t$. There is a continuous $g:K\to[0,1]$ which
is zero at $t$ and one on $[0_K,a]$. On the cylinder put
$F(x',t')=\max\{f(x',t'),g(t')\}$, and put $F(v)=1$.
This function is constantly one on an initial strip, hence continuous at the
apex. It is continuous on the cylinder, zero at $z$, and one outside $U$.
$\blacksquare$
