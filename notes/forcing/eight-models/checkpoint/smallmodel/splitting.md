# The splitting number in the varying-filter model

All witnesses here are supplied by the vertex construction and its
countable tests. Let S be the finite configuration space on the
vertices X and B the trace tests. Keep the original witness to the
construction of X when choosing the ground parameters. The initial
section theorem gives a frame on S, CH supplies storage and
Origin.prepare then gives a numbering r of the tests and a sequence Z
of tests indexed by ω₁. At every δ the signs given by membership in
Z(δ) pass every table of probes and every basis with both test codes
numbered below δ by r. The permitted pool is all of S. When restricting
to an earlier pool this immediately gives the Approved hypothesis for
the old rows. The conclusion about earlier tables also persists up to
renumbering on a club, by closing under the map between numberings.

The interface for (5) is precisely Check.Graded S B E Y (apply Z δ).
Here E is the collection of earlier tests available to the marker and
Y contains the natural numbers. Restriction to Y = ω suffices at the
last stage. A table in E can depend on an arbitrary configuration
parameter t. Thus the assertion applies to tests in the marker, not
all externally chosen sequences. This avoids the unsatisfiable
quantification over all metatheoretic probes.

For an infinite set A of natural numbers in a transitive model, take
an internal injection of ω into A. Its graph is a countable subset of
S, hence a test. The corresponding basis lists this sequence ignoring
its parameter, and is also a test by closure under projections.
For each sign, the probe testing it on the successive variables is
coded by a fixed table. A single table can even carry both probes,
one on row zero and the opposite sign on row one. In fact the
coefficient at the n-th test of a row is zero away from the singleton
{n}, and on this singleton it is minus one on row zero and plus one
on all other rows. These are arithmetic tests on finite data and
can be stored by Program.store_exam. The table can be chosen once
in the original model.

At any proper cut with a numbering of B, the basis and the table above
both occur on a club of initial segments. A stationary collection of
good rows meets this club. For such a row both probes are met, hence
each sign occurs infinitely often on the injective list. Consequently
Z(δ) ∩ ω splits A. Finally each infinite subset at the last cut occurs
at some proper cut by the calendar. For the splitting conclusion one
can use just stationary goodness for a cofinal family of proper cuts.
One needs no CH or numbering of all the tests at the last cut. The
definable family of sections of Z, discarding finite rows, witnesses
the splitting number in the last model since ω₁ is preserved.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Choosing a marker

Use the existing GoodModel theorem for the coherent preparation.
It is stronger than mere stationarity. For any finite or countable
list A belonging to the prepared ground, take a single name τ for A
in the original ground. Choose θ exceeding the hereditary sizes of τ,
the orders, the power set of the preparation and generic names. Put τ
in the starting model. Its lift K contains A, hence contains each
element of A when A is countable. Its height agrees with that of the
starting model by the ground intersection property.

Given a ccc order P in the prepared ground and generic H, include P,
its power set and a name for any desired object of the extension.
The model K[H] remains elementary and countable. Its intersection
with the prepared ground is K and it has the same height. To meet any
club C in the extension, simply include a name for C together with
the other names. Then C belongs to K[H], so its height belongs to C.
This obtains stationarily many heights with an appropriate coherent
pattern and all prescribed parameters, without assuming the pattern
order itself is ccc or countably closed.

On a set of tests numbered by an injection r which belongs to K[H],
membership in that model is equivalent to membership of the index.
Hence its trace on the test codes is exactly the initial segment at
the height. The ground counterpart holds for the initial model and
its original numbering. Consequently the grading at that height is
supplied by the ground choice on the initial test codes. Transferring
it on the model codes to the completed cut suffices to conclude that
every test pair there is passed by some row.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

## Stage tags by diamond

The existing Origin.prepare avoids a separate forcing for signs.
We can also avoid the separate forcing for compressing ordinal labels.
Fix κ = ω₂, Ω = ω₁. Fix an injection b : κ → P(Ω)
whose values are all nonempty. At each proper nonempty cut j choose
in the ground any injection e : j → Ω (it need not be coherent).
Use diamond in the original ground to predict binary relations on Ω,
as follows. For the particular j guess on δ the relations
  R_j(α,β) iff ∃ i < j, e(i) = α and β ∈ b(i),
  L_j(α,β) iff ∃ i < i' < j, e(i) = α and e(i') = β.
One subset of Ω codes this pair with a fixed pairing and two
flags. It is enough to guess it below δ, since the pairing closes
on the height of a countable elementary model containing the coding
parameters.

At row δ use the guessed relations on δ to assign each i < κ
the unique α < δ for which R_δ(α,-) = b(i) ∩ δ and that set
is nonempty, if there is one. At guide g ∈ S use the tag
  k := pair (w(α)) g
where w injects Ω into X. Take the pool Y_i(δ) to consist of
the naturals and all z ∈ S tagged by pair(w(β),g') where
g' ∈ S and β < δ with β = α or L_δ(α,β). At a failed lookup
use any default row. This defines one H(i,g) for ground schedule
J through
  J(δ) := mark k (Y_i(δ)) (apply Z δ).

Now require K₀ to have height δ in the stationary set predicting the
relations for the one fixed target j, containing j, b, e, w and the
coding parameters in addition to any prescribed parameters. For
i ∈ K₀ ∩ j, e(i) < δ, b(i) ∩ δ nonempty. Every α < δ with a
nonempty guessed R_δ row equals e(i') for i' ∈ K₀ ∩ j by
elementarity and injectivity. Any competing i' in that set has a
witness in K₀ to b(i) ≠ b(i'), hence the same distinction below δ.
Thus lookup succeeds uniquely with α = e(i). The pool for i
consists exactly of all base variables and variables tagged by
stages ≥ i in K₀ ∩ j (arbitrary guide component). In particular
the actual tags, for names referring to arbitrarily many model
stages, can always use the single e belonging to K₀, without access
to δ or the guessed relations in the model.

For an individual test or variable family in the lifted model,
take the range of all variables used at any parameter (and all
letters as appropriate), adjoining ω. This is in the test algebra
by its closure under projection, and in the model by elementarity.
If all those variables are in the indicated pool this gives precisely
W required by Permitted. Thus Y_i(δ) itself need not belong to the
model and its arbitrary branches at irrelevant i ∉ K₀ are harmless.

The only extra condition on the existing good model proof is to
choose a countable elementary model with ground height in a given
ground stationary set. This is done before taking the closed
preparation master, so adds no stationarity preservation hypothesis
to the initial model choice. The subsequent ccc lift can meet
arbitrary clubs by including their names as before.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
