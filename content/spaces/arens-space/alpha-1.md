---
value: true
status: lean
lean: TopologyByExample.Alpha.arens
---
At each point $x$ there is a set $D_x$ that converges to $x$ and contains
all but finitely many points of every set converging to $x$. Here we allow
$D_x$ to be finite. Given the sequence of sets $S_n$ in the definition,
take $A = D_x \cap \bigcup_n S_n$. This is countable, contains all but
finitely many points of each $S_n$, and converges to $x$.

At an isolated point take the singleton. At $y_m$ take the column $C_m$,
which is an open neighbourhood converging to $y_m$.

At $z$ take $D_z = \{z\} \cup \{y_m : m \in \mathbb{N}\}$. This set
converges to $z$ by the definition of the topology. If a set $S$ converges
to $z$, each column meets $S$ in finitely many points since the complement
of the column is a neighbourhood of $z$. Thus the complement of
$S \setminus D_z$ is open, as it contains every $y_m$ and omits only
finitely many points of each column. It contains $z$, so convergence of
$S$ shows that $S \setminus D_z$ is finite. $\blacksquare$
