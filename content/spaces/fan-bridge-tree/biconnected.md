---
value: true
status: lean
lean: instance
---
## Proof

*Connectedness.* Let $S\subseteq X$ contain all the children of each of
its vertices, and suppose $\{i:a_i\in S\}$ belongs to $\mathcal F$. We show
that $S$ is connected, in particular that $X$ is connected.

Every $h_{w,s,j}$ is continuous. For the inverse image of a basic open
set the first condition gives openness away from $q$, and the last gives
a neighbourhood of $q$ if needed. The second condition gives
$h_{w,s,n}(p)\to h_{w,s,\infty}(p)$.

Let $V$ be a nonempty clopen subset of $S$, and fix $w\in V$. Put
$T=r_w^{-1}(S)$, which contains $B$ and $o$. Colour each point of $T$
by the value of the indicator of $V$ at its image under $r_w$.
For a test $s$ with $x_\infty\in T$, all its fans at $w$ lie entirely
in $S$. In each the foot $p$ has the same colour as $q$, since
[no clopen set of $Z$ separates them](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
Convergence of the feet therefore implies convergence of the colours
of $x_n$ to that of $x_\infty$.

By the [binary extension theorem](../../theorems/sequential-bridge-extension.md)
the colouring extends to a continuous binary function on $P$. Its value at
$o$ is $1$, so it is $1$ throughout some basic neighbourhood of $o$.
For each coordinate $A$, the indices $i$ satisfying $e_i(A)=o(A)$ form
the member of $\mathcal F$ among $A$ and its complement. Intersecting
these sets for the finitely many specified coordinates with
$\{i:a_i\in S\}$ shows that $a_i\in V$ for a set of indices in
$\mathcal F$. The same would hold for $S\setminus V$ if nonempty,
contradicting closure of $\mathcal F$ under finite intersections.

*Deleting apexes.* Fix $D\in\mathcal F$ and remove the apexes $a_i$ with
$i\in D$. The remaining subspace $R$ is open since it contains all rows
and all ordinary children. We distinguish its points by continuous maps
into the [totally disconnected space $Z$](../punctured-knaster-kuratowski-fan/totally-disconnected.md).

Give the apexes labels in $\{p,q\}$ as specified below. At each vertex $w$, choose a continuous
function $g_w\colon P\to Z$ taking the label of $w$ at $o$ and the
label of $a_i$ at $e_i$ for each $i\notin D$. Use $g_w(x)$ for the
label of the ordinary child $r_w(x)$, and use the constant value
$g_w(x_j)$ throughout row $j$ of test $s$. When this last value is $q$,
we also allow the identity on the row, labelling $h_{w,s,j}(t)$ by $t$.
Within each block the choice between the two rules must eventually
agree with the choice on the limit row. Apply the labelling rules at
every vertex in order of generation.

The resulting map on $R$ is continuous. For an open set $V\subseteq Z$,
its inverse image in $R$ satisfies all three conditions for a basic open
set. Each row has a continuous labelling. At a limit foot labelled in
$V$, if its row uses the identity, a fixed ball about $p$ lies in $V$
and all late rows use the identity too. For a constant row use
$g_w(x_n)\to g_w(x_\infty)$. Finally, at any surviving attachment point
labelled in $V$, the constant rule puts the whole row in the inverse
image. An identity row there requires $q\in V$, and one ball about $q$
inside $V$ works for all such rows at once.

*Distinguishing points.* With every apex labelled $q$, the default
choice for $g_w(x)$ is the label of $w$ when $x(D)=1$ and $q$ otherwise.
This has the required values since $o(D)=1$ and $e_i(D)=0$ for surviving
apexes. Use constant rows by default. To distinguish two surviving
apexes, give one of them, $a_i$, label $p$ and override the default value
of every $g_w(x)$ by $p$ when $x(\{i\})=1$. This leaves the value at
$o$ unchanged.

Assign rank zero to apexes. An ordinary child has rank one more than
its parent, and a point in a row has rank two more than its parent.
For a pair of distinct points of $R$ other than two apexes, take one
of greater or equal rank. Start with every apex labelled $q$.

- If the chosen point is an ordinary child $r_v(x)$, take a clopen
  neighbourhood of $x$ missing $o$ and all $e_i$. Agreement on two
  complementary coordinates supplies one. If the other point is an
  ordinary child of $v$, shrink this neighbourhood by a coordinate
  distinguishing the two. Override $g_v$ by $p$ on this neighbourhood.
  The chosen point gets $p$. All earlier ranks still have label $q$.
  Only ordinary children of $v$ can be affected at the chosen rank,
  since the rows at $v$ have strictly higher rank.
- If the chosen point is in a row, use the identity in that row.
  For a finite index use it only there. For the limit index use it
  in the whole block, except for the other point's row if that is a
  different row in this block. The default value on these rows before
  the change is $q$, as the parent still has label $q$. The chosen
  point gets a value different from $q$. The other point either
  retains $q$ or has a different parameter in the same row.

Thus every connected subset of $R$ has at most one point. A connected
subset of $X$ with two distinct points must therefore contain $a_i$ for
a set of indices in $\mathcal F$, since otherwise we could delete the
complementary family of apexes. Any two such subsets intersect and
cannot partition $X$. $\blacksquare$
