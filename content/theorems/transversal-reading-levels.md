---
name: 'Representing a coded family of clopen events by finite words'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Coded.words
---
## Statement

Give $\Omega=2^{\mathbb N}$ the fair coin product probability
$\mu$. For a finite binary word $s$ write $[s]$ for the sequences
starting with $s$, and $\widehat s$ for $s$ continued by zeros.
Thus $\mu([s])=2^{-|s|}$. Use the
[word codes and weight $w$](transversal-reading-codes.md).

Let $D\subseteq\mathcal P(\mathbb N)$ and use an index set $I$
with natural number codes. Each index has a canonical
code which decodes to it. Require that the operation returning
zero on decoding failure and one plus the canonical code of the
decoded index otherwise is primitive recursive. A relation on
coded objects is *coded in $D$* if the set of numbers decoding
to tuples satisfying it belongs to $D$.

A family $(E_i)_{i\in I}$ of events in $\Omega$ is *coded in $D$*
if the relation $\widehat s\in E_i$ is coded in $D$ jointly in
$(i,s)$ and, for each $i$, membership in $E_i$ is determined by
some fixed finite number of initial digits. In particular each
$E_i$ is clopen.

If $D$ has [arithmetic closure](transversal-directed-events.md),
then for every such family there are sets of words $S_i$ with
the relation $s\in S_i$ coded in $D$ jointly in $(i,s)$ and
$$
 E_i=\bigcup_{s\in S_i}[s],
 \qquad w(S_i)=\mu(E_i)
 \qquad(i\in I).
$$

## Proof

*Choosing a level.* Say that $l$ works for $i$ if for every word
$t$ of length at least $l$,
$$
 \widehat t\in E_i\quad\Longleftrightarrow\quad
 \widehat{t\upharpoonright l}\in E_i .
$$
Some $l$ works by finite determination. The condition uses only
quantifiers over natural numbers and the coded membership test.
By arithmetic closure the relation saying that $l$ is the least
such number is coded in $D$. Write this number as $l_i$.

For any $z\in\Omega$ take an initial word of $z$ of length at
least $l_i$ and at least a length determining $E_i$. Continuing
it by zeros preserves membership. The defining test for $l_i$
then gives
$$
 z\in E_i\quad\Longleftrightarrow\quad
 \widehat{z\upharpoonright l_i}\in E_i .
$$

*The words.* Take $S_i$ to consist of words $s$ of length $l_i$
with $\widehat s\in E_i$. The preceding equivalence proves the
union formula, and the two defining conditions give the code.
Distinct words of the same length give disjoint cylinders, proving
the weight formula. $\blacksquare$

## Comparing probabilities

The relation $\mu(E_i)\le 2^{-k}$ is coded in $D$ jointly in
$(i,k)$. Indeed, count the words in $S_i$ among the $2^{l_i}$
words of length $l_i$. A finite list of all accepted words is
specified by increasing codes and the membership equivalence
with $S_i$. The desired comparison is the integer test
$2^k|S_i|\le 2^{l_i}$. $\blacksquare$
