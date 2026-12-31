---
name: Constructing the character family under 𝔭 = 𝔠
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.complete
order: 3
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../../../axioms/pseudo-intersection-number-continuum.md).
There is
a family of characters containing the coordinates and satisfying all
four conditions in the [definition](../index.md).

## Proof

**Commitments.** Keep a family $\mathcal A$ of sets required to
converge cofinitely to zero and a family $\mathcal B$ of characters,
both of size less than $\mathfrak p$. Require every member of $\mathcal B$ to vanish
cofinitely on every member of $\mathcal A$. Start with the rows $R_n$
and the coordinates, respectively.

Fix a free ultrafilter $\mathcal U$ for the
[thinning lemma](thinning.md). Maintain the invariant that every set
[controlled by $\mathcal A$](character.md) is free in the sense of that
lemma. It suffices to check that $H\cup E$ is free whenever $H$ is a
finite union of members of $\mathcal A$ and $E$ is finite. Indeed,
the masks witnessing this also kill any set controlled by this
particular $H,E$. Initially omit the finitely many rows occurring in
$H$ or meeting the supports of members of $E$, and use the coordinate
masks on the remaining rows. At a limit take unions of both families.
Each finite selection of sets has already occurred, so the invariant
persists. Each character and each set have also occurred together.

Controlled sets are closed under finite unions by taking unions of the
certificates $H,E$. Every free set misses a whole basis row. In fact
the mask for any reserved coordinate takes value one on the
corresponding basis vector.

**Simultaneous thinning.** On an infinite pool $S\subseteq\mathbb N$,
suppose we have fewer than $\mathfrak p$ requirements on infinite
subsets of $S$, each achievable by thinning any infinite subset of $S$.
One can choose an infinite $M\subseteq S$ almost contained in a solution
to each requirement. Well order the requirements in order type their
cardinality. At each stage take a pseudo-intersection of the earlier
solutions inside $S$, then thin to solve the current requirement.
This works since a family decreasing modulo finite sets has infinite
finite intersections. Take a final pseudo-intersection inside $S$.

**Preparing a triangle.** Consider an array $x_{i,j}$ whose row ranges
are controlled and whose rows are eventually killed by each old
character. For any one character, thin an infinite pool so it kills
the corresponding triangle. Choose each new index above the previous
ones, making the finitely many entries on the earlier chosen rows zero
under this character. Apply simultaneous thinning to all the characters
to obtain an infinite $S$ on whose triangle each old character vanishes
by columns. For a fixed character, the finitely many exceptional indices
outside its solution contribute only finitely many columns and finitely
many early rows, each of which is eventually killed.

**Countable fusion.** For a triangle put
$$
E(b)=\bigcup_{i\le b}\{x_{i,j}:j\in\mathbb N\},
\qquad W(M)=\Delta(x,M).
$$
For a sequence $(v_j)$ eventually killed by each old character put
$x_{i,j}=v_j$, $S=\mathbb N$, $E(b)=\{v_j:j\le b\}$ and
$W(M)=\{v_j:j\in M\}$. In both cases each $E(b)$ is controlled.

Fix a finite subfamily $\mathcal H\subseteq\mathcal A$. Work for now
with $\mathcal R=\mathcal H\cup\{E(b):b\in\mathbb N\}$. It satisfies
the invariant because every finite union of its members together with
finitely many points is controlled by $\mathcal A$. Take increasing
finite lists exhausting $\mathcal R$ and $V$. Write $P_n$ for the
union of the sets and points listed by step $n$.

Inside any infinite subset of $S$, choose $b_n$ in the current pool
and apply the [thinning lemma](thinning.md) to the free set
$P_n\cup E(b_n)$. Obtain an infinite $L$ in the pool such that
$$
P_n\cup E(b_n)\cup\Delta(x,L)
$$
is free. Choose $r\in L$ and take as the next pool the members of $L$
above both $b_n$ and $r$.

Put $N=\{b_n:n\in\mathbb N\}$. For each step $n$, triangle pairs
beginning at or below $b_n$ give values in $E(b_n)$ and all other pairs
lie in its thinned triangle. In the sequence case every later index
$j$ lies in $L$ above $r$, so $v_j=x_{r,j}$ belongs to the thinned
triangle. Thus $P_n\cup W(N)$ is free for every $n$ and
$\mathcal R\cup\{W(N)\}$ satisfies the invariant.

**Combining the selections.** Apply simultaneous thinning to these
requirements, one for each finite $\mathcal H\subseteq\mathcal A$.
There are fewer than $\mathfrak p$ of them. For the resulting $M$
and a fixed $\mathcal H$ take its solution $N$ and choose $b$ bounding
$M\setminus N$. Then
$$
W(M)\subseteq E(b)\cup W(N).
$$
For triangles every pair beginning above $b$ lies in $N$ in both
coordinates. For sequences only indices at most $b$ can be lost.
Since $E(b)\in\mathcal R$, any finite union from $\mathcal H$ together
with $W(M)$ and finitely many points is free. This proves that adding
$W(M)$ to $\mathcal A$ preserves the invariant. Each old character
vanishes cofinitely on $W(M)$, since each exceptional column of the
triangle supplies just finitely many entries.

**Scheduling.** The group is countable, so list all pairs of a set
$T\subseteq V$ and an array $x$ in order type the initial ordinal of
$\mathfrak c$. Each stage adds only finitely many new commitments.
Thus at each proper stage there are fewer than $\mathfrak p=\mathfrak c$
earlier sets and characters. Carry out the following three steps in order.

1. If $T$ is uncontrolled, use the [character construction](character.md)
   to add a character nonzero at infinitely many points of $T$.
   Otherwise $T$ already misses some $R_n$.
2. If $T$ meets every common kernel of finitely many current
   characters, choose $v_j$ in $T$ eventually killed by each of them.
   Use the pseudo-intersection argument of the
   [character construction](character.md) on $T\times\mathbb N$, with
   one kernel requirement per character. Protect the range of a
   subsequence as above.
3. If some row of $x$ fails to be eventually killed by a current
   character, do nothing. If an uncontrolled row range occurs,
   add a character nonzero at infinitely many of its points.
   Otherwise protect a triangle as above.

**Verification.** Take the union of all character families.
The initial rows give condition 1 and step 1 gives condition 2.
A set satisfying the hypothesis of condition 3 did so at its own
stage. Likewise, an array satisfying the hypothesis of condition 4
could neither have failed a current character test nor have acquired
a character nonzero at infinitely many points of a row.

On each protected range every final character is nonzero at just
finitely many vectors. Each such vector is nonzero, so some coordinate
detects it. On a selected sequence that coordinate vanishes eventually
and on a selected triangle it vanishes by columns. Thus even the
exceptional vectors disappear eventually, by columns in the triangle
case. This proves conditions 3 and 4. $\blacksquare$
