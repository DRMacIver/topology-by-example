# Punctured neighbourhoods and a circle in a Rothberger space

## Construction

The target is TBE-OP-11481. Fix a point $p$ in a compact metric space
$X$. Use two points $i(x),j(x)$ for each $x$ of $X$. An open set $U$
has open trace $V=i^{-1}(U)$. For $j(x)\in U$ the trace contains a
punctured neighbourhood of $x$. If $i(p)\in U$, all but finitely many
points of the second copy belong to $U$.

The following is the informal argument for verification.

1. The resulting space is $T_1$. An open cover has a finite subcover on
   the first copy by continuity of $i$. The set covering $i(p)$ also
   covers all but finitely many points in the second copy. Its complement
   on the first copy is a closed set in $X$ each of whose points except
   finitely many is relatively isolated. Second countability makes this
   complement countable. In the Rothberger game the second player can
   cover $i(p)$ first, then cover the remaining points one by one.
2. Compact Hausdorff subspaces test openness. The $j$-copy with $i(p)$
   added tests the cofinite condition. The other two conditions are tested
   by convergent sequences in the first copy, avoiding $i(p)$ except
   possibly at the limit. If $x_n\to x$ and all $x_n$ differ from $x$
   and $p$, then the points $i(x_n)$ with either $i(x)$ or $j(x)$ added
   form a compact Hausdorff subspace. The terms are isolated in this
   subspace since they have open neighbourhoods missing $p$ and the
   limit, containing only finitely many terms.
3. The projection $r$ forgetting the copy is continuous away from $i(p)$.
   Even there, $rf$ is continuous for every continuous map $f$ from a
   first countable locally connected space. To see this, take
   $f(d)=i(p)$ and a closed neighbourhood $W$ of $p$. Near $d$ all
   first-copy values have their coordinates in $W$. Otherwise take a
   sequence tending to $d$ with first-copy coordinates outside $W$ and
   pass to a subsequence of these coordinates converging to some $x$
   outside the interior of $W$. Exclude the terms and their limit in the
   first copy and $j(x)$ in the second. The remaining open neighbourhood
   of $i(p)$ contradicts continuity. Now pass to a connected neighbourhood
   of $d$ with this restriction on first-copy values. In its image any
   $j(y)$ with $y\notin W$ would be isolated, witnessed by the open set
   $\{j(y)\}\cup i(X\setminus W)$. That singleton would also be closed.
4. In particular postcomposition by $r$ takes singular simplices to
   singular simplices and commutes with faces and degeneracies. It gives
   a retraction of singular simplicial sets, splitting the maps induced
   by $i$ on homology with arbitrary commutative coefficients. For the
   circle the first integral homology therefore cannot vanish.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
