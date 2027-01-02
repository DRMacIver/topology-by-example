---
name: 'One family of tests preserves selections and cofinite amalgamations'
kind: general
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.Requirements.protect
---
## Statement

Write $D=\mathbb N^2$ and $R_i=\{i\}\times\mathbb N$. Let $I$ be
an [ideal](transversal-single-ideal.md) on $D$ containing all $R_i$.
Let $Q(s,A)$ be any condition on a sequence $s=(s_n)$ of subsets of
$D$ and a set $A\subseteq D$. Write $V\subseteq^* W$ when
$V\setminus W$ is finite.

Suppose the following selection is possible. Whenever all $s_n$
are infinite and
$$
 U\subseteq\bigcup_n s_n,\qquad s_n\subseteq^* U\ \text{for all }n,
$$
there is an $A\subseteq U$ with $A\in I$ and $Q(s,A)$.

Under the [row bounds hypothesis](alpha-scheduled-bounds.md) there
exists a family $\mathcal J$ of subsets of $D$ such that its
[orthogonal](transversal-single-ideal.md) $K=\mathcal J^\perp$
contains all $R_i$, is contained in $I$ and has both properties below
for every sequence $s_n\in K$.

1. If $\bigcup_n s_n\in I$, there is a $C\in K$ with
   $s_n\subseteq^* C$ for all $n$, allowing finite $s_n$.
2. If all $s_n$ are infinite, there is an $A\in K$ with $Q(s,A)$.

## Proof

Fix witnesses $b,e,g$ to the principle. We construct generators
$P_a\in I$ for $a<\omega_2$ so that each sequence in the ideal
they generate receives the required sets at one stage.

*Assigning the sequences.* The set of all sequences of subsets
of $D$ is nonempty and has size $\mathfrak c$, by coding each
sequence as a subset of $\mathbb N\times D$. Since
[$\mathfrak c=\aleph_2$](alpha-scheduled-cardinals.md), we can
[assign a sequence to every label](alpha-scheduled-assignment.md)
so that for each sequence $s$ and each countable set of labels
there is a label $a$ outside the base assigned $s$ whose list
$e_a$ contains all those labels. Indeed, list the countable set
inside the range of a sequence, padding with $b(0)$ if necessary.

*Constructing the generators.* Put $P_{b(i)}=R_i$, using
injectivity of $b$. At a label $a$ outside the base, let $s$
be the assigned sequence and put
$$
 V=\bigcup_k\{z\in P_{e_a(k)}\mid \nu(z)>g_a(k)\},
 \qquad U=V\cap\bigcup_n s_n
$$
using the [numbering of the grid](alpha-scheduled-bipolar.md).
Only earlier generators occur in $V$.

If some $s_n\setminus V$ is infinite put $P_a=\emptyset$.
Otherwise $s_n\subseteq^* U$ for all $n$.

* If $\bigcup_n s_n\in I$, put $P_a=U$. If all $s_n$ are also
  infinite, the selection hypothesis gives an $A\subseteq P_a$
  satisfying $Q(s,A)$.
* If $\bigcup_n s_n\notin I$ and all $s_n$ are infinite, take
  the set $A\subseteq U$ in $I$ given by that hypothesis and put
  $P_a=A$.
* In the remaining case put $P_a=\emptyset$.

These choices give $P_a\in I$ throughout and $P_a\subseteq V$
at each label outside the base.

*Recovering the selections.* Let $\mathcal J$ be the orthogonal
of the generators. By the [finite coverage criterion](alpha-scheduled-bipolar.md),
$K=\mathcal J^\perp$ consists exactly of subsets of finite unions
of generators. Thus $R_i\in K$ and $K\subseteq I$.

Take any sequence $s_n\in K$. For each $n$ choose a finite set
$F_n$ of labels whose generators cover $s_n$. Take a label $a$
outside the base assigned this sequence with
$\bigcup_n F_n\subseteq e_a[\mathbb N]$. For each $i\in F_n$
choose $k$ with $e_a(k)=i$. Only points with $\nu(z)\le g_a(k)$
can lie in $P_i\setminus V$, and these are finite in number
since $\nu(i',j')\ge\max(i',j')^2$. As $F_n$ is finite, we have
$s_n\subseteq^* V$ for every $n$.

Consequently the construction at $a$ gives $C=P_a$ in case 1
and a witness $A\subseteq P_a$ in case 2. Both conclusions follow
since $P_a\in K$ and $K$ is hereditary. $\blacksquare$
