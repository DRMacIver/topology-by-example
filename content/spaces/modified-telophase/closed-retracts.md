---
value: true
status: lean
lean: TopologyByExample.ModifiedTelophase.closedRetracts
---
Let $r$ retract $X$ onto $A$, and let $c : X \to [0,\infty]$ identify
the two endpoints and fix the ray. This coordinate is continuous.
The maps $c$ and $c \circ r$ agree on $A$, hence on its closure
since the target is Hausdorff. Thus each finite point of the closure
is fixed by $r$.

If $A$ lies in the pair of endpoints it is closed. Otherwise choose
a finite $x \in A$. Suppose an endpoint $p$ lies in the closure of $A$.
Then $r(p)$ is an endpoint. Since $X$ is connected, $c(A)$ is connected
and contains both $x$ and $\infty$, so $A$ contains every finite point
above $x$. If $r(p)$ were the other endpoint, take a basic neighbourhood
of it excluding its designated parity of integers. Its preimage must
contain all sufficiently large integers of that parity, since it is a
neighbourhood of $p$. Yet those integers are fixed by $r$. Hence $p$
itself belongs to $A$. $\blacksquare$
