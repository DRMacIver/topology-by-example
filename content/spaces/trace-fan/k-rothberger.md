---
value: true
status: lean
lean: TopologyByExample.TraceFan.kRothberger_of_ch
lean_proof: "TopologyByExample.TraceFan.kRothberger_of_ch required_pos_ch"
---
Partition a sequence of [$k$-covers](../../properties/k-rothberger.md)
into infinitely many infinite subsequences. In each subsequence we
choose one member from each cover. Within that subsequence a single
chosen member will contain any given compact set of the form
$$
\{\infty\}\cup A(s)\cup F
$$
for $s\subseteq\omega_1$ finite and $F\subseteq Y$ finite, with the
possible exception of those for which $s$ meets a particular bounded
interval of ordinals.

*One subsequence.* Fix a countable ordinal $\alpha$. List all pairs
$(s,F)$ with $s\subseteq\alpha$ finite and $F\subseteq Y$ finite.
For each pair choose from the corresponding cover a set $U_j$ containing
$\{\infty\}\cup A(s)\cup F$, which is
[compact](results/compact-sets.md). The sequence $E$ of complements
$E_j=X\setminus U_j$ consists of orthogonal sets. It avoids $A(s)$
for every finite $s\subseteq\alpha$.

Take $\beta>\alpha$ large enough for the last condition in the
[definition](index.md) to hold for $E$. If $s$ misses $[\alpha,\beta)$,
begin with $s\cap\alpha$ and adjoin the remaining indices of $s$ in
increasing order. At every step $E$ still avoids the union of the
corresponding generators. Thus $E$ avoids $A(s)$, so for each finite
$F$ some $U_j$ contains $\{\infty\}\cup A(s)\cup F$.

*Combining the subsequences.* Begin with $\alpha=0$ and use the
$\beta$ obtained from each subsequence as the starting ordinal for
the next. The intervals $[\alpha,\beta)$ are pairwise disjoint, so
every finite $s$ misses at least one of them. Every compact set,
after adjoining $\infty$, has the form $\{\infty\}\cup B$ for some
[small](results/compact-sets.md) $B$. Taking $s$ with
$F=B\setminus A(s)$ finite gives a selected member containing the
whole compact set. $\blacksquare$

In particular the fan is
[$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md).
