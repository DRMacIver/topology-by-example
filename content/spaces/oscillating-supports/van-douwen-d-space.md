---
value: false
status: lean
lean: TopologyByExample.OscillatingSupports.not_vanDouwenDSpace
---
Choose one admitted label $a(x)$ for each point $x$. The clopen
set $N(x)=\{y\in X:y(a(x))=0\}$ contains $x$, since the row of a
label vanishes at its own rank.

Let $D\subseteq X$ be closed and discrete. By
[Lindelöfness](hereditarily-lindelof.md) it is countable.
Choose a countable ordinal $\alpha$ above all the ranks $r(a(x))$
for $x\in D$. The space is
[ultraparacompact](../../theorems/zero-dimensional-lindelof-implies-ultraparacompact.md),
so the open sets meeting $D$ in at most one point have a disjoint
open refinement covering $X$. Define $g\colon X\to\omega_1$ on each
part to be $r(a(x))$ if it contains $x\in D$, and zero if it misses
$D$. This is a locally constant extension of the prescribed ranks.

On $D_\alpha$ prescribe
$$
f(d)=
\begin{cases}
1 & g(x_d)=r(d),\\
b_\alpha(d)&\text{otherwise}.
\end{cases}
$$
On each rank this is continuous in the admitted codes, since the map
$d\mapsto x_d$ is continuous there and $b_\alpha$ reads a clopen set
or is constantly zero. Hence $f$ can be coded at rank $\alpha$.

For $e\in D_\alpha$ take a basic neighbourhood of $x_e$ on which $g$
is constant. When testing rows $x_d$ for $d\in D_\alpha$, all its
coordinates outside $D_\alpha$ may be dropped, since all these rows
vanish there. Inside this neighbourhood $f$ can differ from $b_\alpha$
only at rank $g(x_e)$. Thus the label coding $f$ is admitted.
Its point is $1$ on every $a(x)$ for $x\in D$, so lies in none
of their assigned neighbourhoods. $\blacksquare$
