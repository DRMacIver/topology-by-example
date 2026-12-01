---
name: Homeomorphic subspaces need not be ambiently homeomorphic
status: lean
lean: TopologyByExample.BookEmbeddings.no_ambient_homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
---
## Statement

For $A=\{0\}\cup[1,2]\cup\{3\}$ and $B=[0,1]\cup\{2,3\}$, no
homeomorphism $h:\mathbb R\to\mathbb R$ satisfies $h(A)=B$.

## Proof

A continuous injective real function is strictly increasing or strictly
decreasing. If $h$ is increasing and $h(A)=B$, then $h(0)=0$ and $h(1)>0$.
Choose $0<y<\min\{h(1),1\}$. The point $y$ belongs to $B$, so it has a
preimage in $A$, but monotonicity places that preimage strictly between
zero and one, where $A$ has no points.

If $h$ is decreasing, then $h(3)=0$ and $h(2)>0$. A point strictly between
zero and $\min\{h(2),1\}$ similarly requires a preimage strictly between
two and three, again outside $A$. Both possibilities are impossible.
$\blacksquare$
