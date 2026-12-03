---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.not_sequentialSpace
---
Let $E_n$ be the span of the first $n$ standard basis vectors, for $n \ge 1$,
and put $S_n = \{x \in E_n : \lVert x \rVert = n\}$. Each $S_n$ is compact
in its finite-dimensional norm topology. Because the identity map from the
norm topology to the weak topology is continuous and $H$ is weakly Hausdorff
(being [submetrizable](submetrizable.md)), each $S_n$ is weakly compact and
hence weakly closed.

The union $A = \bigcup_{n \ge 1} S_n$ is sequentially closed. Indeed, the
terms of a weakly convergent sequence in $A$, together with its limit, form
a weakly compact set, which is therefore
[norm bounded](results/compact-sets-bounded.md). Hence the sequence lies in
a finite union of sets $S_n$, which is weakly closed and thus contains the
limit.

On the other hand, $0 \notin A$ and $0 \in \overline{A}$. Given a basic weak
neighbourhood of $0$ specified by $m$ functionals, their restrictions to
$E_{m+1}$ have a nonzero vector in their common kernel by dimension.
Rescaling this vector to norm $m + 1$ gives a point of $S_{m+1} \subseteq A$
inside the neighbourhood. Since $A$ is sequentially closed but not weakly
closed, $H$ is not sequential. $\blacksquare$
