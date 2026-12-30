---
name: Strong zero-dimensionality from full projections
kind: general
concerns: {properties: [strongly-zero-dimensional, zero-dimensional, compact, t2]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.strong_iff
---
## Statement

Assume the [full projection hypothesis](boolean-full-projection-extension.md)
for $e:X\to K\times 2^J$, with $K$ compact Hausdorff. Then $X$ is
strongly zero-dimensional if and only if $K$ is zero-dimensional.

## Proof

Suppose $K$ is zero-dimensional. For two disjoint zero sets in $X$,
extend the pair of real defining functions as a single map to
$\mathbb R^2$ by [range-preserving extension](boolean-full-projection-extension.md).
The extended zero sets are disjoint. A finite clopen cover of the first
missing the second exists by compactness and zero-dimensionality of the
product. Pull the union back along $e$.

Conversely, take disjoint zero sets in $K$. Pull them back to $X$
using the first coordinate and separate there by a clopen set.
Extend its indicator as a continuous map $g:K\times 2^J\to 2$.
For any $(k,b)$ a neighbourhood on which $g$ is constant contains
some $e(x)$ with first coordinate $k$, since matching finitely many
bits suffices. Thus over the two zero sets the indicator takes the
required values on entire fibres. Fixing all bits at zero gives a
clopen separator in $K$. Strong zero-dimensionality gives a clopen
base in the completely regular space $K$. $\blacksquare$
