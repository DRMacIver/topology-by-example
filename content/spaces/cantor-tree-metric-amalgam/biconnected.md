---
value: true
status: lean
lean: instance
---
## Proof

We first show that every finite puncture is connected. The
[port properties of the Polish pieces](../complete-metric-biconnected-space/biconnected.md)
imply that a nonconstant continuous binary function on a finite puncture
would be nonconstant on the surviving core. Let $P$ be the deleted core
points. The resulting colouring of $D\setminus P$ has a
[chosen common limit](../cantor-tree-biconnected-set/biconnected.md)
$r\in M\setminus P$. Choose a sequence of distinct core points tending to
$r$ with both colours alternating if $r\notin D$, and of the opposite
colour if $r\in D$.

Around the $n$th term $d_n$ choose a clopen neighbourhood in the prepared
Cantor set $Q_{d_n}$ missing $P$ and of diameter below $1/(n+1)$.
Their union with $r$ is compact, perfect and totally disconnected,
with dense core trace and meagre composant saturation. Thus it is a
Cantor set eligible for the construction. The two-colour limit allows
a parametrisation obstructing this colouring. For a limit at a port,
match the opposite-coloured sequence to the side from which the port
is approached. Away from ports both colours approach the same coordinate.
In either case the trace of a clopen partition cannot agree with the
colouring. Some copy has no deleted points outside the core, and its
ports avoid $P$, a contradiction.

The coordinate maps on the pieces agree on $D$ and give a continuous
map to $M$. The fibre above each core point is a singleton. Other
fibres are disjoint sums of subspaces of the totally disconnected pieces.
Thus two nondegenerate connected subsets of $X$ have nondegenerate
connected images. These [meet in the core](../cantor-tree-biconnected-set/biconnected.md),
so the original sets meet as well. $\blacksquare$
