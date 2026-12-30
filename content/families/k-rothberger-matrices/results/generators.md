---
name: Generators preserving choices from compact covers
status: lean
axioms: [ch]
lean: TopologyByExample.Alpha.Rothberger.exists_system
order: 2
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md). For every
matrix specification $P,Q,\mathcal I$ and every list
$(E^\xi)_{\xi<\omega_1}$ of sequences of subsets of $D$, there are
generators satisfying the three [requirements](../index.md).

## Proof

We construct the generators along with tests $B_\alpha$ so that
$A_\alpha\in\mathcal I$ and $A_\alpha\cap B_\xi$ is finite for all
$\alpha,\xi$. Begin with $A_n=R_n$ and $B_n=\varnothing$ for
$n<\omega$. Use CH to list all sequences of subsets of $D$ over the
remaining countable ordinals.

*Deciding an input.* At stage $\alpha\ge\omega$ call $S$ *earlier
small* if $S\setminus A(s)$ is finite for some finite $s\subseteq\alpha$.
Let $(S_i)$ be the sequence on the list at this stage. If some $S_i$
is not earlier small, exhaust $\alpha$ by increasing finite sets $s_n$.
For each $n$ choose a fresh point of $S_i\setminus A(s_n)$. Let
$B_\alpha$ be the infinite set of these points and take
$A_\alpha=\varnothing$. The new test meets every earlier generator
finitely.

Otherwise put $B_\alpha=\varnothing$. If the sequence is ineligible,
put $A_\alpha=\varnothing$ as well. For an eligible sequence we must
choose a generator that captures the required parts of the $S_i$
and preserves the avoidances.

*Which avoidances to preserve.* Consider the triples $(\xi,s,F)$
with $\xi\le\alpha$, $s\subseteq\alpha$ finite and $F\subseteq D$
finite satisfying the following conditions.

* Every term of $E^\xi$ meets each earlier generator finitely.
* $E^\xi$ avoids $A(s)$.
* For $P=\alpha_1$ or $\alpha_{1.5}$, $E^\xi$ avoids $A(t)$ for
  every finite $t\subseteq\alpha$.

These triples form an at most countable family. Every term of each
such $E^\xi$ meets every $S_i$ finitely since $S_i$ is earlier small.
We refine $S_i$ to an infinite set $T_i$ so that for each triple some
term of $E^\xi$ misses $A(s)\cup F\cup\bigcup_i T_i$. With no
triples take $T_i=S_i$. Otherwise enumerate the triples with
repetitions.

*Keeping cofinite parts.* For $P=\alpha_1$ or $\alpha_{1.5}$, at
step $n$ choose a term $L_n$ of the current $E^\xi$ disjoint from
$$
A(s)\cup F\cup\bigcup_{i\le n}S_i.
$$
This set is earlier small, so the additional avoidance condition
allows this choice. Put $T_i=S_i\setminus\bigcup_{n\le i}L_n$.
Each $S_i\setminus T_i$ is finite. The set $L_n$ misses $T_i$ for
$i\le n$ by its choice and for $i>n$ by the deletion.

*Keeping infinite parts.* For the other three values of $P$, visit
every input index infinitely often. At step $n$ choose a term $L_n$
of the current $E^\xi$ missing $A(s)\cup F$ and all previously chosen
points. From the input currently visited choose a fresh point outside
$\bigcup_{j\le n}L_j$. Only finitely many points of that input are
forbidden. Take $T_i$ to be the points chosen on visits to $i$.

*Amalgamation.* List the earlier tests as $C_0,C_1,\ldots$ with
repetitions. From each $T_i$ delete $\bigcup_{j\le i}C_j$, losing
only finitely many points because $S_i$ is earlier small. The remaining
sets are eligible. Use the matrix hypothesis to choose their
$P$-amalgamation $A_\alpha$ in $\mathcal I$. It still captures the
required parts of the original $S_i$. Each $C_j$ can meet it only
through the first $j$ inputs and hence finitely. Each $L_n$ misses it,
as required.

*Verification.* Every small set belongs to $\mathcal I$ by closure
under finite unions and subsets. It meets each test finitely. Thus
a sequence of small sets could not have been rejected at its stage,
so every eligible one received an amalgamation. A set that is not
small was rejected when it appeared as a constant sequence, giving
an infinite orthogonal subset. Finally every triple needed for the
avoidance requirement from stage $\omega$ onwards was considered
at the corresponding stage. Empty generators preserve avoidance
automatically. $\blacksquare$
