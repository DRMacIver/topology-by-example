---
name: Zero-dimensional spaces are aspherical
kind: implication
hypotheses: [zero-dimensional]
conclusion: aspherical
status: lean
lean: TopologyByExample.LocalHomotopy.aspherical_of_zeroDimensional
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space is
[aspherical](../properties/aspherical.md).

## Proof

Let $X$ have a clopen base, and let $f\colon [0,1]^n\to X$ take the
boundary of the cube to $x$, where $n\ge 2$. The inverse image of any
clopen set is clopen in the connected cube, hence empty or the whole cube.
Since the boundary is nonempty, each value of $f$ belongs to exactly the
same clopen sets as $x$. The same holds for open sets, since the clopen
sets form a base.

Put $H(0,z)=f(z)$ and $H(t,z)=x$ for $t>0$. The inverse image under $H$
of every open set is empty or the whole cylinder, so $H$ is continuous.
It fixes the boundary throughout, proving that $\pi_n(X,x)$ is trivial. $\blacksquare$
