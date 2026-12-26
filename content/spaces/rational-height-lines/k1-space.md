---
value: false
status: lean
lean: TopologyByExample.HeightLines.not_kOne
---
## Proof

We show that $\{p\}$ is open on every compact subspace. It is not open
in the whole space by the [interval argument](hyperconnected.md).

Let $K$ be compact. Its positive-height points have only
[countably many labels](results/countable-compacta.md). Enlarge these
to a countably infinite list $i_0,i_1,\dots$. Suppose $p$ belongs to
$K$ and is not isolated there. Deleting the branches $B(0,i_j)$ for
$j<n$ from the ray of cutoff $1/(n+1)$ leaves a neighbourhood of $p$.
Choose in it a point $x_n$ of $K$ other than $p$.

The set of these points is infinite, since their positive heights tend
to zero. It approaches zero, so it [meets some $B(0,i)$
infinitely](index.md). Thus $K$ [meets its upper side](results/countable-compacta.md),
and $i=i_j$ for some $j$. But every $x_n$ with $n>j$ avoids this
branch, a contradiction. $\blacksquare$
