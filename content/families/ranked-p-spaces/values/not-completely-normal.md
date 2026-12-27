---
property: completely-normal
value: false
status: lean
lean: TopologyByExample.RankedSigma.fails_completely_normal
lean_proof: 'TopologyByExample.RankedSigma.fails_completely_normal A q'
---
Write $I$ for the available labels, $\Gamma$ or $\Gamma_\sigma$.
Choose $S\subseteq I$ of size $\mathfrak c$.
The singletons from $S$ and those from $I\setminus S$
form separated sets. Requiring the unique positive coordinate
of any singleton gives a neighbourhood missing the other set.

Let $U,V$ be open neighbourhoods of the respective sets.
For $i\in S$ choose a countable test $K_i$ at $\{i\}$ refining
$U$. Since [there are more than $\mathfrak c$ labels](../results/cardinals.md),
choose $j\in I$ outside $S\cup\bigcup_{i\in S}K_i$.
Choose a countable test $J$ at $\{j\}$ refining $V$, and take
$i\in S\setminus J$. The point
$\{i,j\}$ lies in both $U$ and $V$. $\blacksquare$
