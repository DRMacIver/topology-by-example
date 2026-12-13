---
value: false
status: lean
lean: TopologyByExample.FiniteRSW.not_dimAtMostOne
---
In fact $R_N$ has covering dimension at least $N$. Suppose its dimension
were at most $N-1$. For $i<N$ take the opposite closed faces $x_i=0$
and $x_i=1$ in $R_N$. There are continuous functions $g_i:R_N\to[0,1]$
taking the corresponding values on the faces and never all equal to
$1/2$ at once.

To see this last assertion, cover $R_N$ by finitely many open sets
each missing at least one face in every pair, and shrink this cover
to multiplicity at most $N$. Use a subordinate partition of unity
to average vectors in $[0,1]^N$ assigned to the cover members. Give
a vector coordinate $b$ whenever the member meets the corresponding
face $x_i=b$. The resulting map has the required boundary values and
its image lies in finitely many convex hulls of at most $N$ vectors.
Each hull has empty interior, so some point of the open cube is
missed. Increasing homeomorphisms of the individual intervals carry
that point to the centre while preserving the faces.

Extend the two disjoint open sets $g_i<1/2$ and $g_i>1/2$ to disjoint
open sets of the ambient product, possible by complete normality.
Remove the opposite closed face from each extension. This does not
change its trace on $R_N$. For $i\geq N$ use the two open sets
$\varnothing$ and $\{(u,c,s):u_i\ne 0\}$ instead.

Encode all these open sets in a single [code](index.md) by marking
the basic open sets contained in each. On the slice at this code and
level zero the pairs remain disjoint and miss the required opposite
faces, so the code is admissible. Its selected point avoids both
sets of every pair. For $i\geq N$ this forces $x_i=0$, so the point
belongs to $R_N$. For $i<N$ it forces $g_i=1/2$, a contradiction.
Taking $N=2$ proves the claim. $\blacksquare$
