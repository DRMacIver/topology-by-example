---
name: Hereditary Lindelöfness of the finite powers
order: 5
when: [prepared]
status: lean
lean: TopologyByExample.PowerRows.Prepared.powers
---
## Statement

If $M$ satisfies [simultaneous decisions](../index.md), then each
finite power of $X_M$ is hereditarily Lindelöf.

## Proof

Induct on the number of factors. The empty power is a point. If the
$n$th power fails hereditary Lindelöfness, choose a subspace cover with
no countable subcover. At stage $i<\omega_1$ take a tuple $v_i$ outside
the previously chosen cover members, then choose a member containing
it. This gives a right-separated sequence. For each $i$ choose a finite set $F_i$ of
columns such that any later tuple must differ from $v_i$ somewhere on
$F_i$ in at least one slot.

Each subspace obtained by fixing one slot or equating two different
slots is a continuous image of the preceding power. It contains only
countably many terms of the sequence, since a countable subcover of
those terms by their chosen neighbourhoods bounds their indices.
Consequently, outside a countable set of indices the rows of a tuple
are distinct. For any countable ordinal $b$ only countably many tuples
use a row from the first $b+1$ stages of the matrix.

The $\Delta$-system lemma gives an uncountable set of indices for which
the $F_i$ have common pairwise intersection $R$. Thin further to an
uncountable $S$ so that all tuples agree on $R$ in each slot. Put
$E_i=F_i\setminus R$ for every $i$. For $i\in S$ these sets are pairwise
disjoint.

*Reflecting finite tests.* For $b<\omega_1$ put
$D_b=\bigcup_{i\le b}E_i$. Consider tuples of conditions whose cones
have height at most $b$ and meet $D_b$. Only countably many such
tuples occur. Say $i$ matches a tuple of conditions if its requirements
hold for $v_i$ on the columns of $E_i$ in each slot. Choose a match
in $S$ above $b$ for every tuple admitting one. Let $f(b)$ strictly
bound these choices and a height distinguishing all columns in the
countable set $D_b$.

Choose a nonzero countable limit ordinal $d$ with $f(b)<d$ whenever
$b<d$, by closing under these bounds in countably many steps. Thus
distinct columns appearing before $d$ have distinct initial segments
of height $d$. A match above $b$ of the indicated kind can always
be taken between $b$ and $d$.

*Obtaining an earlier pattern.* For $i\in S$ below $d$ form the
tuple $q_i$ prescribing, in each slot, the bits of $v_i$ on $E_i$
throughout the corresponding cones of height $d$. Let $Q$ consist of
these tuples. Choose $j\in S$ above $d$ with distinct rows whose
indices in $M$ exceed the bound for
[simultaneous realization](decisions.md) of $Q$.

Suppose $p$ is a tuple of conditions realized by $v_j$. Any cone in
$p$ at height at least $d$ meets cones of at most one $q_i$. For
each shorter cone meeting a cone of some $q_i$, choose one such $i$.
Take $b<d$ bounding the exceptional indices, the chosen indices and
the shorter heights. The shorter requirements in question match
$v_j$ on $E_j$. By reflection some $i\in S$ between $b$ and $d$
matches them too. A shorter cone contains each height-$d$ cone that
it meets. Thus these requirements agree with $q_i$ on all overlaps,
while the other cones of $p$ miss those of $q_i$.

Every $p$ is therefore compatible with some member of $Q$. Simultaneous
realization gives one $q_i$ realized by $v_j$. Hence $v_j$ agrees
with $v_i$ on $E_i$ and also on $R$, contradicting the choice of $F_i$.
$\blacksquare$
