# Artinian spaces on all 312 properties

## Starting question

At `37b6da041` the unconditional clauses of `extract_theory_cnf` leave
146,618,411 complete Boolean assignments with the Artinian sign. This
includes 30,857 finite assignments. The projection onto the 68 main
properties has 3,955 assignments, 48 of them finite. These are counts of
candidates, computed with the native counter and a separate projected
SAT enumeration respectively. None of these counts asserts existence.

The first search uses the finite dense subsets of all subspaces
(`ArtinianSpace.finite_dense`, already proved). The relation
$x\preceq y$ meaning every open set containing $y$ contains $x$ is a
well-quasi-order. Indeed, in any sequence a finite set of terms is
dense in the range, so some later term lies above one of them.
Conversely, a strictly decreasing sequence of opens would give a bad
sequence by choosing successive differences. In this orientation the
open sets are lower sets.

## Division of work

The following are proposed arguments. Each needs a proof before use.

* [Covers](parcels/covers.md) uses finite dense sets to reduce point-finite
  refinements to finite covers.
* [Cardinality](parcels/cardinality.md) compares the size of the Kolmogorov
  quotient with the sizes of the least open neighbourhoods.
* [Actions](parcels/actions.md) studies the group of homeomorphisms using
  finite orbits on the quotient.
* The coordinator owns the count and replay, finite topology and
  semiregularity, constructions, remaining implications and integration.

Only kernel-checked inputs can decide a sign. Existence in a particular
model, an exclusion there, and a question about a common obstruction must
remain distinguishable from unconditional decisions.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
