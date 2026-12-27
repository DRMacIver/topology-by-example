---
name: 'Reducing a cut to countably many tests'
order: 9
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.SmallColumns.cut_iff
---
## Statement

Suppose each test has countable range. Finite test sets separate the
cut $A$ if and only if there is a countable $L\subseteq I$ such that,
at each tip $x$, the answers on some finite subset of $L$ determine
which side contains $x$.

## Proof

*Sufficiency.* Exhaust $L$ by increasing finite sets. At each tip
take a set in the exhaustion large enough to decide its side.
Two opposing tips differ on the smaller of their chosen sets,
so the prescriptions conflict.

*Necessity.* Let $J_y$ separate the cut, and choose $L$ by the
[sampling lemma](samples.md) for $A$ and these test sets.
The restricted sets $J_y\cap L$ still separate the cut.
Indeed, suppose $x\in A$ and $z\notin A$ agree on
$J_x\cap J_z\cap L$. Apply the lemma with $H=J_z\cap L$.
The resulting $t\in A$ agrees with $z$ on $J_t\cap J_z$,
contradicting separation. In particular every $J_y\cap L$
determines the side of $y$. $\blacksquare$
