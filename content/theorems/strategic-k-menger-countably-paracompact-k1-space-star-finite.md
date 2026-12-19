---
name: Star-finite refinements in $k_1$-spaces from the $k$-Menger game
kind: implication
hypotheses: [countably-paracompact, k1-space, strategically-k-menger]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.CoverGames.stronglyParacompact_of_kOne
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md),
[strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Take a countable subcover $(U_i)$ of a given open cover, since the
space is [strategically Menger](strategically-k-menger-implies-strategically-menger.md)
and hence Lindelöf. A finite subcover already suffices. Set
$E(0,m)=X\setminus\bigcup_{i\le m}U_i$. By countable
paracompactness construct successive rows of closed sets, each
decreasing in $m$ with empty intersection, such that
$E(n,m)\subseteq\operatorname{int} E(n+1,m)$. Indeed, expand a
decreasing row to decreasing open supersets whose closures have
empty intersection, and take these closures as the next row.

Choose $f$ so every compact set misses $E(n,f(n))$ for all large
$n$. If every row reaches the empty set, choose it in each row.
Otherwise, starting with a row which never reaches the empty set,
the complements in each row form a $k$-cover by compactness.
Apply [eventual compact selections](eventual-compact-selections.md)
and in each such row let $f(n)$ bound the selected indices.
Earlier values can be arbitrary.

Put $D_n=\bigcup_j E(j,f(n+j))$. Every compact set meets only
finitely many terms of this union, since
$E(j,f(n+j))\subseteq E(n+j,f(n+j))$.
Each $D_n$ is therefore closed by compact coherence, as its trace
on each compact set is a finite union of relatively closed sets.

Shifting $j$ to $j+1$ shows $D_{n+1}\subseteq\operatorname{int}D_n$.
Their intersection is empty by the choice of $f$ applied to singletons.
Hence the open sets $O_n=X\setminus D_n$ cover $X$, with
$\overline{O_n}\subseteq O_{n+1}$ and $O_n\subseteq\bigcup_{i\le f(n)}U_i$.

At level $n$ take the sets $U_i\cap O_n$ for $i\le f(n)$ and remove
$\overline{O_{n-2}}$ from each when $n\ge 2$. They cover by considering
the least level with $x\in O_n$ for each point $x$. Each set can meet
only sets at its own or adjacent levels, so the refinement is star-finite. $\blacksquare$
