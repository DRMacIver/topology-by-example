---
name: 'Preservation of ω-Lindelöfness'
order: 9
status: lean
lean: TopologyByExample.CountableDeletion.omega_lindelof
---
## Statement

If $X$ is [$\omega$-Lindelöf](../../../properties/omega-lindelof.md),
then so is $X'$.

## Proof

Let $\mathcal U$ be an $\omega$-cover of $X'$. Fix a finite subset $A$.

*Keeping $A$ covered.* For each finite set $B$ choose $U\in\mathcal U$
containing $A\cup B$. Each point of $B$ has a neighbourhood open in
$X$ and contained in $U$ apart from countably many points. The union
$V$ of these finitely many neighbourhoods contains $B$ and $V\setminus U$
is countable. Choose countably many such pairs $(V,U)$ so that every
finite set is still contained in one of the chosen $V$. This uses
$\omega$-Lindelöfness of $X$ if all $V$ are proper. If some $V$ equals
$X$, just take that pair.

Write $\mathcal W_A$ for the chosen sets $U$ and $C_A$ for the union
of the chosen differences $V\setminus U$. Every finite $B$ now satisfies
$A\cup(B\setminus C_A)\subseteq U$ for some $U\in\mathcal W_A$.

*Closing under the exceptions.* Starting with the empty set, repeatedly
adjoin $C_A$ for every finite subset $A$ of the current set. Each step
preserves countability. The union $D$ after countably many steps
contains $C_A$ for each finite $A\subseteq D$, since $A$ already appears
at some finite step. Take all $\mathcal W_A$ for these $A$. Their union
is countable and covers every finite $B$ in a single member, by taking
$A=B\cap D$. $\blacksquare$
