---
name: Every nonempty closed subset is a retract
status: lean
lean: TopologyByExample.CantorSet.exists_retraction
order: 3
---
## Statement

Let $F \subseteq C$ be closed and nonempty. Then there is a continuous map
$r : C \to C$ with image $F$ such that $r(x) = x$ for every $x \in F$.

## Proof

For a finite sequence $s$ of zeros and ones, say that $s$ *meets* $F$ if $N_s$
meets $F$. Every initial segment of a sequence that meets $F$ meets $F$, and the
empty sequence meets $F$ because $F$ is nonempty. For each finite sequence $s$
that meets $F$, choose a point $z_s \in F \cap N_s$.

Let $x \in C$. If $x \in F$, put $r(x) = x$. Otherwise, since $F$ is closed, some
basic neighbourhood $N_{(x_0, \dots, x_{m-1})}$ of $x$ misses $F$; so there is a
largest $n$ such that $p(x) = (x_0, \dots, x_{n-1})$ meets $F$, and we put
$r(x) = z_{p(x)}$. In both cases $r(x) \in F$, and $r$ fixes $F$, so its image
is $F$.

*$r$ is continuous.* Let $x \in C$ and $m \in \mathbb{N}$; we find a neighbourhood
$V$ of $x$ such that every $y \in V$ has $r(y)$ agreeing with $r(x)$ in the
first $m$ coordinates, which proves continuity at $x$.

*Case $x \notin F$.* Let $n$ be the length of $p(x)$ and
$V = N_{(x_0, \dots, x_n)}$. Every $y \in V$ agrees with $x$ in its first $n + 1$
coordinates; $(x_0, \dots, x_n)$ does not meet $F$, so $y \notin F$ and
$p(y) = p(x)$. Hence $r(y) = r(x)$ on $V$.

*Case $x \in F$.* Let $V = N_{(x_0, \dots, x_{m-1})}$ and $y \in V$. If $y \in F$,
then $r(y) = y$ agrees with $x = r(x)$ in the first $m$ coordinates. Otherwise
$(y_0, \dots, y_{m-1}) = (x_0, \dots, x_{m-1})$ meets $F$ (at $x$), so $p(y)$ has
length at least $m$ and extends it; then $r(y) = z_{p(y)} \in N_{p(y)}$ agrees
with $y$, and so with $x$, in the first $m$ coordinates. $\blacksquare$

