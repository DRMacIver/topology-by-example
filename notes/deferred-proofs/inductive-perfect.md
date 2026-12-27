# Compact-covering with compact fibers and no perfect restriction

This is the companion to the square construction in MichaelMaps. The
Lean development supplies a separable metrizable counterexample, in
ZFC, to Question 1.1(b) and the second projection formulation in
Remark 1.3 of Michael's chapter in Open Problems in Topology (1990).
The exact targets are TBE-OP-0613 and TBE-OP-2665. They assume no Borel
definability. No answer for Borel subspaces follows here.

## Argument

Take the projection in MichaelMaps and restrict its base to a Bernstein
subspace Y of the interval containing the ternary codes of every sequence
of finite support. Arrange that each closed uncountable set meets Y
outside this prescribed countable set. Every compact subset of Y is
countable, so every compact subset still has a compact lift. The fibers
stay compact.

Suppose some subspace still projects onto Y by a closed map. Each row
at one of the isolated heights projects to a relatively closed subset of
Y. Extend this subset to a closed subset of the interval. On Cantor space
use the inverse images of the extensions as rows and impose the original
height bound from the odd digits. This defines a closed relation. At
points whose code lies in Y, its fibers are nonempty and every height
in them is allowed by the original graph.

Consider points of finite support with all odd digits off at which this
relation admits no positive isolated height. The all-zero string is one.
At each such point all sufficiently late single-digit changes still
avoid every positive isolated height, by the perturbation argument
applied on the compact union of that sequence and its limit. All those
points have their codes in Y. Late odd changes force height zero, so the
original point has height zero as well. Late even changes give distinct
points of the same set converging to it. The closure is therefore
nonempty perfect and uncountable. Height zero is present throughout
it by closedness, and all its points have their odd digits off. Pick a
point of this closure coded in Y and of infinite support. At that point
height zero is forbidden, a contradiction.

## Provenance and handoff

The proof adapts the verified unit-square argument by restricting to a
Bernstein base and using closed rows. Just and Wicke
(1994), Theorem 2.4, as stated in Michael's review Zbl 0794.54019, claimed a
positive answer under the same hypotheses, using a result of Cho and Just
later reported to be incorrect (Zbl 0830.54012). Gruenhage, *Recent Progress
in General Topology II* (2002), pp. 203–204, reports that a counterexample of
Debs and Saint Raymond (1996) contradicts it. The original papers were not
read. The repository's earlier literature audit recorded a positive answer,
which was wrong. Results depending on determinacy or constructibility
concern Borel or coanalytic spaces, a different question. The
catalogue adapters are the only modules depending on OpenProblems. All
other files are suitable for the main theory library.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
