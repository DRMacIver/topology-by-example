# Checking the Homeomorphism Groups frontier

For the current counts and question index see [the obstruction analysis](obstructions.md).
The figures below record earlier checkpoints.

The 0.17.0 tables give 3,044 candidates and 466 unconditional examples for
the same 23 signs over T₀ spaces. These are respectively an upper and a
lower bound. In particular the two unfilled rigid cases, 768 unfilled
countably infinite group cases and 1,132 unfilled uncountable abelian or
torsion cases are disjoint. The text's count of three countably infinite
examples needs checking against the 63 in the table.

## Research assignments

All proposed implications and witnesses below require proof. Use the signs
in the slice definition, the independently replayed candidate set and the selected
recipes. Keep informal proofs with the corresponding staged work and check
statements against the existing property definitions before formalising.

* Countable actions. Look for restrictions on countable groups with the
  compact-open group topology, especially in the presence of orbits or
  homogeneity. Own the countability and compact-open arguments.
* Local actions. Test the interaction of torsion with strong local
  homogeneity, including separation assumptions and clopen pieces.
  Own the local-support arguments.
* Rigid spaces. Identify both missing patterns and seek constructions or
  obstructions. Own the rigid examples.
* Integration. Replay witnesses, search for further constructions, study
  the other obstructions, check all implications and review the exposition
  separately. Record the first unsolved mathematical question precisely
  if the evidence does not suffice to settle it.

## Recount and recovery

At main `555552869` the projection with T₀ gives 3,044 candidates.
Omitting T₀ from the search had given 3,434. The study had always used
T₀, so its original count stands. Testing each word for extendibility
and excluding the whole list from the Boolean theory verified the projection.
The original witnesses realised 63 countably infinite groups.

Starting with the named spaces and previously selected expressions, we
closed under the point extensions, decorated suspensions, refinement and
duplication operations and tested sums with rigid and homogeneous spaces.
We replayed every selected recipe against the canonical implications and
transfer rules. A separate pass took the existence theorems in the catalogue
of homeomorphism profiles, retaining only proofs for one space that yield T₀
and all 23 literals. Equivalences were left out.

* 466 earlier constructions and 195 further constructions give 661 profiles.
* 215 additional proved catalogue profiles include two of these 195.
* This gives 874 different witnesses and 2,170 unchecked possibilities.
  The inventory Git blob is `81581f57def2e20081d76ef14874ab318802409b`.
  The countably infinite group stratum now has 262 witnesses in 831 candidates.

The regression tests for the study updater and sparse studies passed (62 tests).
The generated TeX compiled with the monograph build and its log checks.
A separate review checked the revised exposition and the use of TBE-OP-6171
and TBE-OP-6398 against the proofs.

## Integration and verification

We merged main through `f41c45cf7`. Its additional implications preserved
the first recount. After the five further implications the exact projection
lost 45 candidates. All 466 original witnesses and all 874 from the first
checkpoint survive with the same recipes.

* The apex over the refined rigid tree and the uniform metric bouquet of
  rigid squares fill the two remaining rigid profiles. All 34 rigid and
  all 14 finite profiles now have examples.
* Two additional countably infinite group examples use the affine plane
  with the co-line topology and the Hausdorff cyclic space. With these,
  the bouquet, its sums and the apex we get another ten profiles.
* We kept one representative per computed property vector, extended the
  sum search using rigid, periodic and homogeneous spaces and retested point
  extensions and suspensions. Further passes used representatives with
  different group and separation signs as summands, and products with
  discrete and homogeneous factors. The three passes added 96, 18 and 21
  profiles respectively, with every recipe replayed independently of
  the search. This is a lower bound, without a claim of exhaustive search.
* Of the 8,388,608 assignments, 8,385,609 are excluded. Among the 2,999
  candidates, 806 constructions and 213 catalogue proofs witness 1,019.
  Thus 1,980 remain without witnesses. For every pair of properties,
  all signed pairs present in the projection occur among the witnesses.
  There are still 497 gaps among the 821 candidates with countably
  infinitely many homeomorphisms, and 939 among the 1,221 with an
  uncountable abelian or torsion group.

The new theorem and space modules passed `lake build --wfail`. The
repository's compiled-module linter passed on the nine modules with
`tools/lint_modules.lean --only`, after adding two documentation strings.
The compiled catalogue checker accepted all 35 original claims, including
conditions. Comparing with the unawarded exact homeomorphism profile
questions found no new resolution. No award or point change is involved.

For this checkpoint, the SHA-256 of the sorted candidate strings, each with
a trailing newline, is
`1f95a445dfce60737c30473913ceef7c4708b89199b76d28a79f0008285348f7`.
For the witnessed strings in the same format it is
`57af19d5234d38b086e6fcfa5c1b9bd9bf4e713ba760b7350bcff95a49e17696`.
The selected witness file has SHA-256
`3fc7749a90bf5e10c4e07ea3dd9fb3d283b993785afe66f08dbb12bd0b1eebd5`.
Use `uv run python -m topology_by_example.study_replay homeomorphism-groups`
to check the projection and the signed evidence including existence proofs.
The construction search alone does not include the catalogue proofs.

## Remaining questions

Chapter 6 gives the arguments for the following reductions. The additional
informal arguments do not enter the verified exclusion count.

* [Compact-open inversion](../../content/problems/compact-open-disconnected-two-homogeneous.md)
  (TBE-OP-5110, 10 profiles). Local compactness supplies small compact clopen
  sets. The metrizable case is formally excluded by mapping such a set into
  a smaller clopen piece and filling the gap from beyond the compact tests.
  More generally the existence question is equivalent to finding an infinite
  homogeneous zero-dimensional compact Hausdorff space homeomorphic to no
  proper clopen subset of itself. Searching the indexed literature on
  homogeneous Boolean algebras and spaces led to examples of failure of
  strong homogeneity. One clopen set of a different type does not preclude
  a homeomorphism onto another proper clopen set.
* [Countably many symmetries](../../content/problems/countably-many-symmetries-local-homogeneity.md)
  (40 profiles). It suffices to seek a countably infinite hyperconnected
  T₁ space with strong local homogeneity and countably many homeomorphisms.
  A diagonal construction rules out a countable π-base. Merely enumerating
  the supports of nonidentity homeomorphisms does not supply a π-base,
  since a moved point need not lie in the interior of the set of moved points.
* [Periodic homeomorphisms](../../content/problems/torsion-local-homogeneity-without-swaps.md)
  (TBE-OP-5091, 36 profiles). The homogeneous case is excluded. An example
  exists precisely if there is a nondiscrete homogeneous strongly locally
  homogeneous T₁ space with torsion homeomorphism group. In one direction
  take a nondiscrete clopen orbit. In the other add a single isolated point.
  The first-countable Hausdorff case is impossible.

Eight profiles meet both of the last two questions. The union contains
78 profiles. The other 1,902 missing profiles have no question assigned
to them. No claim about their status in the literature is intended.

## Further restrictions on the countable case

Here is an informal check on potential examples for the second question.
Let $X$ be the reduced countably infinite hyperconnected $T_1$ space,
with strong local homogeneity and countable homeomorphism group $G$.

Every proper closed subspace $F$ is second countable. In fact the sets
$F\setminus g^{-1}[F]$ for $g\in G$ form a base on $F$. Given $x\in F$
and an open neighbourhood $U$ in $X$, take a basic neighbourhood
$V\subseteq U$ on which the homeomorphisms supported in $V$ act
transitively. Hyperconnectedness gives $y\in V\setminus F$. Choose
such a homeomorphism $g$ sending $x$ to $y$. The indicated relatively
open set contains $x$ and lies inside $V$, since $g$ fixes the exterior.

In fact some proper closed subspace must be nondiscrete. If all were
discrete and one were infinite, all permutations of that subspace would
extend by the identity. They preserve closed sets in both directions
since every subset of a proper closed set is then closed. If all proper
closed sets were finite, every permutation of $X$ would work. Both
cases contradict countability of $G$. A nonisolated point of a
nondiscrete proper closed subspace is therefore the limit of a sequence
of distinct other points. By homogeneity this holds at every point of
$X$, even though $X$ cannot have a countable π-base.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
