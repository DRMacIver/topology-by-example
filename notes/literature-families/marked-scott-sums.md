# Scott sums with marked branches and TBE-OP-11426

[The family](../../content/families/marked-scott-sums/index.md)
combines the Scott tower of Cantor codes with the Smyth power space of
a chosen set of marked branches. For the second summand we used Xu and
Yang, [*Coincidence of the upper Vietoris topology and the Scott
topology*](https://arxiv.org/abs/2003.06542), Theorem 4.1 and
Corollary 5.14. The first summand and the diagonal argument below use
the marks to control the difference between covering points and covering
compact sets.

Use uncountably many marks with simultaneous local constancy on compact
code sets. An allowed support isolates every mark it contains. For each
leaf, add a coordinate outside the marks which can be separated from the
leaf only at a precision that already isolates the leaf from the rest
of the support. This is a closed condition apart from the requirement
that the added coordinates miss the marks. In the compact space of codes
remove all open sets small enough that their valid supports are covered
by countably many members of a given cover. Second countability makes
this union small too. If anything remains, simultaneous local constancy
gives a valid code there. The supports of nearby counterexamples together
with the chosen support have decreasing tail unions still isolating the
marks. Their intersection is the chosen support. Scott openness now
contradicts the choice of the nearby counterexamples. This proves the
Lindelöf property level by level.

The second summand is second countable. In the sum, the open sets that
contain both copies of a marked singleton for only finitely many marks
form a $k$-cover. Indeed the right-hand part of a compact set uses only a
compact set of marks. Around each of these marks a punctured cylinder
can be avoided simultaneously by every support in the left-hand part,
by compactness on the left. Finitely many cylinders suffice on the right.
Thus only finitely many simultaneous singleton pairs are needed to cover
the compact set. As the marks are uncountable, no countable subfamily
covers all the pairs. This proves failure even for $\omega$-covers and
gives the ZFC witness.

Five choices of the marks have separate pages. The proof of the result
for the special uncountable marking gives a sufficient condition for a
Lindelöf sum. A characterisation for arbitrary marks is left unsettled.

Both summands are ultraconnected. Their sum is strongly collectionwise
normal, pseudocompact and limit point compact. The supports omitting
individual members of a countable dense set give a countable open
cover of the tower with no finite subcover. This also rules out
countable metacompactness and local relative compactness.

The earlier [solution of TBE-OP-11426](../../data/open-problems/solutions/TBE-OP-11426.yaml)
uses two kinds of compact subsets of the reals. Its award stands.
The family here uses Cantor codes and the entire Smyth power space
of the marks as its second summand.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
