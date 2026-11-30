---
value: false
status: lean
lean: TopologyByExample.ArensSpace.not_frechetUrysohnSpace
---
Let $D = \{x_{m,n} : m, n \in \mathbb{N}\}$ be the set of isolated points. We show
that $z \in \overline{D}$ but no sequence of points of $D$ converges to $z$.

*$z \in \overline{D}$.* An open set $U$ containing $z$ contains some $y_m$, and then
some $x_{m,n}$.

*No sequence in $D$ converges to $z$.* Suppose that $x_{a_k, b_k} \to z$. For each
$m$ the set $X \setminus C_m$ is open: it contains no $y_m$, it contains every other
column entirely, and it contains every $y_k$ with $k \ne m$. It contains $z$, so
$x_{a_k, b_k} \notin C_m$ for all large $k$: only finitely many $k$ have $a_k = m$.
Hence for each $m$ only finitely many points $x_{m,n}$ are terms of the sequence, and
the set $W$ of points of $X$ that are not terms of the sequence is open: it contains
every $y_m$ and $z$, and, with each $y_m$, all but finitely many $x_{m,n}$. Since
$z \in W$, the sequence lies in $W$ from some index on, which is absurd. $\blacksquare$

So the space is not first countable, since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md).
