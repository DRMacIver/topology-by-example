---
name: A diagonal transformation with shifting marks
order: 1
status: lean
lean: TopologyByExample.MarkedBalogh.exists_data
---
## Statement

The transformation $d$ and marks $m$ in the
[marked Balogh space](../index.md) can be chosen simultaneously.

## Proof

A catalogue consists of a countable $D\subseteq I$ and a countable
list of pairs $(T,a)$ with $T\subseteq D$ and $a\in I$. Encode triples
consisting of a catalogue, a function $u:I\to\mathbb N$ of countable
support and a free parameter in $I$ by distinct elements $b\in I$
containing $0$. This is possible since $|I|^{\aleph_0}=|I|$.
For fixed catalogue and $u$ one can therefore choose a code outside
any prescribed countable subset of $I$.

For such a code set $m(b,l)=u(l)$, and for a noncode use zero,
overriding either rule by $m(b,b)=1$. Write $T_l=\{b:m(b,l)>0\}$.
The sets $T_l$ are distinct, and the sets $R(l,j)$ are distinct as
$(l,j)$ varies. Indeed, use a code prescribing $j+1$ at $l$ and zero
elsewhere, avoiding the labels being compared. No $R(l,j)$ is a $C_i$
since the noncodes $\varnothing$ and $\{i+1\}$ both belong to $C_i$
and have disjoint supports.

Define $d$ on the $C_i$ and $R(l,j)$ as required. For any other
$S\subseteq I$ put a code $b$ in $d(S)$ by the following rule, and
include no noncodes. Look up $S\cap D$ in its catalogue. If any pairs
have that first entry, include $b$ exactly when some corresponding $a$
belongs to $S$. Otherwise include $b$ exactly when $b\in S$.

To verify the diagonal condition, suppose given colours $f(a)$, finite
test families $g(a)$ and finite exclusions $h(a)$. Enlarge the colour
by recording the indices $i$ of the $C_i$ tested at $a$ and whether
$a$ belongs to each. There are still only countably many colours.
To $g(a)$ adjoin $T_l$ whenever some $R(l,j)$ is tested, obtaining
$G(a)$. Apply the [countable representatives lemma](../../../theorems/countable-predicate-catalogues.md)
to the enlarged data, obtaining $A,X,M$.

For each $T_l\notin M$ belonging to some $G(a)$ with $a\in A$,
that $a$ is unique. Set $u(l)=m(a,l)+1$ there and zero elsewhere.
For the catalogue retain those $a\in A$ with $m(a,l)=0$ whenever
$T_l\in G(a)\cap M$. Call this set of representatives $A'$.
Choose a countable $D$ distinguishing all sets in
$M\cup\bigcup_{a\in A'}G(a)$ by their traces, using a point of
difference for each distinct pair. List the pairs $(S\cap D,a)$ for
$S\in G(a)\setminus M$, $a\in A'$. Choose a code $b$ for this
catalogue and $u$, outside $X$ and different from all $l$ with
$T_l$ in the displayed family. Only countably many indices are excluded.

Choose a representative $a\in A$ for $b$. At every label with
$T_l\in M$ the mark of $b$ is zero, so agreement on $G(a)\cap M$
ensures $a\in A'$. The indices $a,b$ are distinct, have
the same colour and $b\notin h(a)$. For each original test $S\in g(a)$
we claim $b\in d(S)\iff a\in S$.

* For $C_i$ this follows from the enlarged colour.
* For $R(l,j)$ with $T_l\in M$, the mark at $b$ is zero. Agreement
  on $T_l$ gives $m(a,l)=0$ too. If $T_l\notin M$, then
  $m(b,l)=m(a,l)+1$ by construction. Either case gives the claim.
* For any other test in $M$, its trace is absent from the catalogue
  and $a,b$ agree on the test. For a test outside $M$, its trace is
  listed with $a$ alone.

This is the required diagonal condition. $\blacksquare$
