# Gillman–Jerison's Λ: construction and proof plan

S03 is in progress. This parcel follows the completed sparse Misra integration and uses the existing compactification and pseudocompactness infrastructure. The full 34-space/family and 27-theorem-package objective remains active.

## Source and construction

Gillman–Jerison, §6P, p. 97 defines Λ by deleting βℕ minus ℕ from βℝ. Section 6.10(b), p. 91 identifies the closure of ℕ in βℝ with βℕ; §6.9(a), pp. 89–90 explains the identification using C*-embeddedness. These passages were checked in the local text extraction. The formal carrier is the subtype of `StoneCech ℝ` outside `closure (range lambdaNat) \ range lambdaNat`, where `lambdaNat n` is the Stone–Čech image of the real number n. Thus the deletion is performed in the actual ambient compactification, with no assumed embedding of an unrelated ultrafilter space.

The identification of that closed hull with the existing βℕ model is now proved in `Wip/LambdaNaturalHull.lean`, using Tietze extension on the closed natural-number subset of ℝ. The hull map extends the actual natural-number inclusion; its image of the nonprincipal ultrafilters is proved equal to the exact set removed in the definition.

## Proved foundation

`Wip/GillmanJerisonLambda.lean` now proves:

- the inverse image of the natural-number hull under the real Stone–Čech unit is exactly ℕ;
- every real point survives the deletion, with a continuous embedding into Λ;
- the real line is dense in Λ, so Λ is connected and separable;
- Λ is completely regular Hausdorff as a subspace of βℝ;
- the natural-number inclusion in Λ is a closed embedding, and consequently Λ is not countably compact.

The separate mathematical review checked that the first hull-trace equality uses the closedness of the natural numbers in ℝ and the embedding property of the Stone–Čech unit. For density, the closure of the real image in the subtype is the inverse image of its ambient closure, which is all of βℝ. For closedness of ℕ in Λ, its range is exactly the inverse image of the closed natural-number hull: membership in the hull together with survival of the deletion forces membership in the original natural-number image. The discrete topology comes from the composite embedding through ℝ. Countable compactness would pass to this closed copy of ℕ, whereas a countably compact discrete P-space is finite.

The standalone target builds with `--wfail` and passes environment lint. The complete-regularity, connectedness and separability instances synthesize. The hull-trace, density, closed-embedding and countable-compactness obstruction declarations use only `propext`, `Classical.choice` and `Quot.sound`. This is a staged foundation checkpoint, not a completed database entry.

## Hull and compactification checkpoint

`Wip/LambdaNaturalHull.lean` defines the continuous extension of the natural-number inclusion from the ultrafilter model of βℕ. Its image is exactly the closed natural-number hull. Every continuous interval-valued function on βℕ extends along this map to βℝ: restrict to the principal points, apply Tietze extension to ℝ, then extend to βℝ. Density proves agreement on all of βℕ. Such functions separate distinct ultrafilters, so the hull map is injective. Compactness makes it a closed embedding and gives the required homeomorphism. The deleted set is exactly the image of the nonprincipal ultrafilters. A further theorem extends every bounded continuous real function on ℕ to Λ with absolute value bounded by the original sup norm, proving C*-embeddedness with an explicit bound.

`Wip/LambdaCompactification.lean` proves the canonical identification βΛ ≃ βℝ. One direction extends the inclusion of Λ into βℝ; the inverse extends the real inclusion into βΛ. Their compositions agree with the identity on the appropriate dense canonical images. The homeomorphism's value at the canonical image of each point of Λ is its actual ambient inclusion.

The separate mathematical review checked the hull map's principal values, both containments of its range, the use of interval-valued separation in the injectivity argument, and both directions of the deleted-remainder equality. The bounded-function extension uses a compact interval with the Tietze extension's sup-norm bound, so it asserts a bounded extension rather than only a continuous one. The compactification identities use density and the extension equations, without assuming pseudocompactness. Both standalone modules build without warnings and pass environment lint; their principal declarations use only the standard three axioms.

## Pseudocompactness checkpoint

`Wip/LambdaCompactHulls.lean` proves a general normal-space lemma: disjoint closed subsets have disjoint closures of their images in the Stone–Čech compactification. A Urysohn function into the unit interval extends to the compactification; the values zero and one persist on the respective closures. For a closed real subset disjoint from ℕ, its compact hull therefore avoids the entire natural-number hull and lies inside Λ. The ambient embedding pulls it back to a compact subset of Λ.

`Wip/LambdaPseudocompact.lean` proves pseudocompactness. An unbounded continuous real function on Λ is already unbounded on its dense real subspace, since any upper bound on that subspace extends across its closure. The complement of a countable subset of ℝ is dense, so one can choose nonnatural points xₙ with f(xₙ)>n. Their range is closed: a convergent subsequence would have convergent function values, whereas the selected values tend to infinity along every strictly increasing subsequence. The compact hull of this closed range stays in Λ, contradicting boundedness of the continuous function on that compact set. Applying the upper-bound result to the negative function gives the lower bound.

The separate mathematical review checked the distinction between closure in ℝ and the Stone–Čech hull, the exact set excluded by the deletion, and the use of the real sequence's closedness before applying the compact-hull lemma. The sequence need not be monotone in ℝ or be asserted injective; its values under the continuous function rule out every convergent subsequence, which suffices in the real line. The proof never infers pseudocompactness merely from a dense subspace or from the compactness of the ambient space.

The same module derives nonnormality using the T₁ normal-pseudocompact countable-compactness implication, and non-realcompactness using realcompact plus pseudocompact implies compact. It also proves directly that n ↦ n on the closed natural-number subspace has no continuous extension to Λ. These results complement the already proved C*-embeddedness. The two new standalone modules build without warnings and pass environment lint; the pseudocompactness instance and the principal construction and obstruction declarations use only the standard three axioms.

## Natural-number Gδ and zero-set checkpoint

`Wip/LambdaNaturalGDelta.lean` proves that the real inclusion is open. At a real point, choose an ambient open set whose real trace is a bounded open interval. The image of the corresponding closed interval is compact and therefore closed in Λ. Density forces the ambient open set to lie inside this compact image: the implication “membership in the open set implies membership in the compact image” is a closed condition already true at every real point. This gives an ambient neighbourhood contained in the real subspace.

The closed natural-number subset of ℝ is Gδ. An open embedding carries its countable intersection of open sets to a countable intersection of open sets; injectivity supplies the image/intersection identity. Thus ℕ is Gδ in Λ as well as closed.

For the zero-set obstruction, extend n ↦ 1/(n+1) to a continuous h:Λ→[0,1] using the established interval-extension theorem. If a continuous f had zero-set exactly ℕ, then |f|+h would be strictly positive everywhere: a zero would force f=0, hence a natural-number point where h is positive. The continuous function 1/(|f|+h)−1 would agree with n ↦ n on ℕ, contradicting the already proved absence of such an extension. This proves the precise failure of a continuous real zero-set representation.

The separate mathematical review checked the use of closed compact interval images and density in the openness proof, the nonempty countable intersection in the Gδ image argument, and positivity of the reciprocal denominator at both natural and nonnatural points. The module builds without warnings and passes environment lint. All four principal declarations use only the standard three axioms. These results remain staged with the rest of S03.

## Remainder and local-compactness checkpoint

`Wip/LambdaRemainder.lean` proves the real Stone–Čech remainder is a zero-set: the real image is open and is a countable union of compact interval images, so its complement is compact Gδ. The compact-Gδ Urysohn theorem gives a function equal to one exactly there; subtraction from one gives the zero-set representation. Pulling back along the ambient inclusion gives the zero-set Λ minus ℝ. The openness argument for the real line was factored into a lemma for any dense embedded real line in a Hausdorff space, so the existing proof for Λ and the ambient proof for βℝ use the same argument.

The deleted natural-number remainder is the intersection of its closed hull with βℝ minus ℝ, hence is closed. Consequently Λ embeds as an open subspace of βℝ and is locally compact.

`Wip/LambdaRemainderDensity.lean` proves that the ambient closure of Λ minus ℝ is exactly βℝ minus ℝ. Inside an arbitrary ambient neighbourhood of a remainder point, choose a smaller open set whose closure stays in that neighbourhood. The Stone–Čech images of nonnatural real points are dense. Avoiding successive compact interval images therefore supplies a sequence of nonnatural points in the smaller open set with absolute values greater than their indices. Its range is closed in ℝ by the no-convergent-subsequence criterion. Its compact hull avoids the natural-number hull and stays within the original neighbourhood. This hull must contain a nonreal point: otherwise its compact pullback to ℝ would equal the closed sequence range, contradicting the unbounded absolute values. The selected nonreal point survives the deletion and proves the density assertion.

The separate mathematical review checked that all closures in the last argument are ambient Stone–Čech closures except for the explicitly stated closed sequence range, that the smaller open set is shrunk before taking the hull, and that unboundedness is used to force a nonreal hull point. In particular, density of the real line alone is not asserted to imply density of the retained remainder. The three affected standalone modules build without warnings and pass environment lint; the main declarations use only the standard three axioms, and the local-compactness instance synthesizes.

An exploratory implication calculation, using only the proved T₂, complete regularity, connectedness, separability, local compactness and pseudocompactness and the proved failures of normality, countable compactness and realcompactness, resolves 45 of the 57 main properties without contradiction. The remaining properties are: arc connectedness, biconnectedness, cardinality equal to the continuum, countable metacompactness, countable paracompactness, first countability, having a dispersion point, local arc connectedness, local connectedness, local path connectedness, path connectedness and total path disconnectedness. This is a proof queue, not a generated database verification or a set of inferred answers to those questions.

## Countable-covering checkpoint

`Wip/PseudocompactCovers.lean` proves that a locally finite family of open sets in a completely regular pseudocompact space has only finitely many nonempty members. If infinitely many indices have nonempty sets, select distinct such indices and a point in each selected set. Complete regularity supplies continuous unit-interval functions that are one at the chosen points and zero outside the corresponding open sets. Multiply the nth function by n. Their supports form a locally finite family, so the pointwise finite sum is continuous. Nonnegativity makes its values at the chosen points at least n, contradicting pseudocompactness.

A countable open cover in a countably paracompact space has a locally finite open refinement. The preceding result leaves only finitely many nonempty refinement members; choosing an original cover member above each gives a finite subcover. Thus completely regular pseudocompact countably paracompact spaces are countably compact. `Wip/LambdaCovering.lean` applies this to the established failure of countable compactness of Λ, proving that Λ is not countably paracompact.

The separate mathematical review checked that local finiteness concerns indexed members, so duplicate nonempty sets cannot invalidate the selected-index argument; that the support containment uses vanishing outside the open set; and that all summands are nonnegative, making the lower bound valid even when supports overlap. The refinement argument discards only empty sets and chooses finitely many original indices. Neither theorem asserts the corresponding implication for point-finite refinements or countable metacompactness. Both standalone targets build with `--wfail`, environment lint passes, and all three principal declarations depend only on `propext`, `Classical.choice` and `Quot.sound`. The database entry and remaining profile proofs are still pending.

## Real-subspace connectedness checkpoint

`Wip/LambdaConnectedness.lean` applies the continuous injective real inclusion to the established real-line obstruction to biconnectedness. Consequently Λ has no dispersion point, since a space with a dispersion point is biconnected. Total path disconnectedness would pull back along the same injection to ℝ; path connectedness of ℝ would then make it a subsingleton, contradicting 0 ≠ 1.

The separate mathematical review checked that the biconnectedness obstruction uses the existing theorem for two disjoint nondegenerate connected subsets, not an unsupported assumption that the embedded interval partitions Λ. The dispersion-point implication is used in the correct direction. The path argument only exhibits the obstruction furnished by real paths and makes no assertion that remainder points can be joined to the real line. The standalone module builds with `--wfail`, passes environment lint, and all three declarations use only the standard three axioms.

Of the twelve questions in the earlier exploratory queue, countable paracompactness, biconnectedness, having a dispersion point and total path disconnectedness are now settled negatively. The eight remaining questions are arc connectedness, cardinality equal to the continuum, countable metacompactness, first countability, local arc connectedness, local connectedness, local path connectedness and path connectedness. The full generated database verification remains pending.

## Retained large subspace checkpoint

`Wip/LambdaLargeSubspace.lean` extends the real reflection x ↦ −x−1 to βℝ. Agreement on the dense real image proves that its square is the identity, hence it is injective. Composing it with the established natural-hull embedding gives a continuous injection from βℕ. On principal ultrafilters its values lie in the image of the closed half-line (−∞,−1]; density puts its entire range in that half-line's compact hull. This hull is retained in Λ by the disjoint-closed-hulls theorem. The resulting map into Λ is a closed embedding, since βℕ is compact and Λ is Hausdorff.

The separate mathematical review checked the reflection constant (so zero is sent to −1, not left in the natural hull), the use of closed-set density to retain every ultrafilter point, and injectivity before applying cardinal comparison. The cardinality of βℕ gives 2^𝔠 ≤ |Λ|; Cantor's theorem then excludes cardinality continuum without assuming CH. This is a lower bound, not a claim of an exact cardinality formula. The module builds with `--wfail`, passes environment lint, and its embedding and cardinality declarations use only the standard three axioms. Seven questions remain from the earlier profile queue: arc connectedness, countable metacompactness, first countability, local arc connectedness, local connectedness, local path connectedness and path connectedness.

## First-countability checkpoint

The retained βℕ embedding now also proves that Λ is not first countable. First countability passes to a subspace through an embedding. A compact first-countable space is sequentially compact, whereas the existing βℕ proof rules out a convergent subsequence of the sequence of principal ultrafilters. This contradicts first countability of the retained subspace.

The separate mathematical review checked that the inherited topology is the established ultrafilter topology, not merely a set injection, and that compactness belongs to βℕ itself. The proof uses neither an unproved cardinal bound for first-countable spaces nor a cardinal-arithmetic assumption. The updated module passes the targeted build with `--wfail` and environment lint; the new declaration uses only the standard three axioms. Six earlier profile questions remain: arc connectedness, countable metacompactness, local arc connectedness, local connectedness, local path connectedness and path connectedness. Full database integration and its complete verification gates remain pending.

## Real sequences and paths checkpoint

`Wip/RealStoneCechSequences.lean` proves that a real sequence converging in βℝ has a real limit. A hypothetical nonreal limit lies outside every compact interval image, so the sequence's absolute values tend to infinity. Extract a subsequence with strictly increasing absolute values. Every further subsequence has closed range in ℝ: any real limit would, by continuity and uniqueness of limits in βℝ, equal the hypothetical nonreal limit. The even and odd ranges are thus disjoint closed real sets. Their Stone–Čech hulls are disjoint, yet convergence would put the same limit in both. This proves that the real image is sequentially closed.

`Wip/LambdaPaths.lean` pulls this result back to Λ. For a continuous map from a connected sequential space, the inverse image of the real subspace is closed by sequential closedness and open by the established openness of the real inclusion. If nonempty, it is the whole domain. In particular, every path starting at a real point ends at a real point. Path connectedness of Λ would therefore make the real inclusion surjective, contradicting the established cardinality obstruction. Arc connectedness fails as a consequence. Since Λ is connected, local path connectedness would imply path connectedness, so it fails too; local arc connectedness then also fails.

The separate mathematical review checked that the extracted subsequence is injective before its even and odd ranges are declared disjoint, that real closedness is proved before invoking disjoint compactification hulls, and that both subsequences retain the original ambient limit. Sequential closedness is used to get a closed inverse image only for sequential domains, never to claim that ℝ is closed in Λ. The four negative profile declarations are unconditional. Both modules pass targeted builds with `--wfail`, environment lint and standard-axiom checks. Local connectedness and countable metacompactness are the two remaining questions from the original profile queue; database integration and full verification remain pending.

## Local-connectedness checkpoint

`Wip/LambdaConnectedIntervals.lean` proves that a preconnected subset of Λ which avoids real endpoints a and b and contains a real point strictly between them lies in the real interval (a,b). The closed compact image of [a,b] and the closed complement of the open image of (a,b) cover the space; their intersection within the subset is empty because both endpoints are excluded. Preconnectedness puts the subset on one side, and the interior real point determines which side.

`Wip/LambdaLocalConnectedness.lean` uses the closed half-integer lattice A and integer lattice B in ℝ. They are disjoint, so their Stone–Čech hulls are disjoint. Unboundedness of A gives a nonreal hull point; its whole hull survives in Λ because A avoids ℕ. The complement of the integer hull is an open neighbourhood of this point. If Λ were locally connected, it would contain a connected open neighbourhood there. Density supplies a real point x in that neighbourhood. The surrounding consecutive integers are excluded, so the interval-confinement lemma puts the whole neighbourhood in the real interval between them, contradicting its nonreal point.

The separate mathematical review checked closedness and disjointness of both lattices, the unboundedness needed to obtain a genuinely nonreal hull point, and the separate use of disjointness from ℕ to retain it in Λ. The argument uses compactness only for bounded closed real intervals; it never treats the dense real subspace as closed. Both modules pass targeted builds with `--wfail`, environment lint and standard-axiom checks. Countable metacompactness is the sole remaining question from the original profile queue. The full database integration and verification gates remain pending.

## Countable-metacompactness research and covering checkpoint

A fresh search did not establish the value for Λ. In particular, no inference from pseudocompactness and countable metacompactness to countable compactness is being used. Gillman–Jerison §6P does not state the missing covering property. The research route below is conditional and does not settle the cell.

Nyikos, *Antidiamond and anti-PFA axioms and topological applications*, incomplete preliminary draft, p. 7 ([author-hosted PDF](https://people.math.sc.edu/nyikos/A.pdf)), records countable metacompactness for a T₁ space covered by countably many closed countably compact subspaces. `Wip/ClosedCountablyCompactCover.lean` now proves this covering lemma directly, without a separation hypothesis. Given a countable open cover, choose finitely many members covering each closed countably compact set Fₙ. At stage n, subtract all earlier Fₖ from those selected open sets. A point is covered at its first stage; once it belongs to Fₙ it occurs only at the finitely many earlier stages, each with finitely many selected sets.

The separate mathematical review checked that the cover by Fₙ need not be increasing, that the earlier union is finite and closed, and that point finiteness survives passing from indexed open sets to their image as a set of open sets. No normality or closed shrinking of the original cover is assumed. The module passes its targeted build with `--wfail`, environment lint and standard-axiom checks.

A potential application is the closed retained remainder together with compact interval images covering the real subspace. The necessary countable compactness of the retained remainder is **not proved or asserted**. The next research/proof task is to investigate closures of countable subsets of that remainder near the deleted natural-number remainder. If this route fails, return to the covering question rather than assigning a guessed value. The database entry remains pending.

## Retained remainder and countable-metacompactness checkpoint

The conditional route above is now proved. `Wip/LambdaRemainderDiagonal.lean` starts with a sequence qᵢ of nonreal points outside the natural hull. Choose ambient open neighbourhoods Tᵢ of that hull whose closures exclude qᵢ. Around the real natural number n, intersect (n−1,n+1) with the real traces of T₀ through Tₙ, and let O be the union. For fixed i, the image of O lies in Tᵢ together with a bounded compact real interval image. Thus qᵢ is outside the closure of O's image: it is outside the closure of Tᵢ and is nonreal. The closures of the images of O and its complement cover βℝ, so every qᵢ lies in the latter closed hull. Since the real complement of O is closed and disjoint from ℕ, its hull is disjoint from the natural hull. The closure of the sequence therefore avoids the entire natural hull.

For a sequence in Λ minus ℝ, this compact ambient closure pulls back to a compact subset of Λ minus ℝ containing the sequence. It avoids real points because the ambient real remainder is closed. Every sequence eventually in the retained remainder can be altered at finitely many initial indices to lie there throughout; the compact subset supplies a cluster point in the remainder, also a cluster point of the original sequence. This proves countable compactness of the retained remainder.

`Wip/LambdaMetacompactness.lean` covers Λ by its closed retained remainder and the compact images of [−n,n]. The previously proved closed-countably-compact-cover theorem supplies countable metacompactness. In particular, it does not upgrade the result to countable paracompactness, which was already refuted.

The separate mathematical review checked the finite-prefix/tail split in the diagonal neighbourhood, the use of nonrealness to exclude the compact prefix, and both closure containments before pulling the compact set back to Λ. It also checked that the finite initial modification preserves the cluster point. Both modules pass targeted builds with `--wfail`, environment lint and standard-axiom checks; the countable-metacompactness instance synthesizes. All questions in the original profile queue now have staged proofs. A fresh deduction/signature calculation, database records, independent exposition review and full integration gates are still required; S03 is not yet verified.

## Staged database profile checkpoint

A fresh unconditional implication calculation settles all 57 main properties without contradiction. Removing redundant inputs leaves 12 direct facts: Hausdorffness, connectedness, separability, local compactness, pseudocompactness and countable metacompactness; failure of countable paracompactness, total path disconnectedness, cardinality continuum, first countability, path connectedness and local connectedness. The full signature matches none of the 222 current database spaces, both under CH and under its negation.

`staging/spaces/gillman-jerison-lambda/` now holds the definition and these 12 value records. `Wip/LambdaProfile.lean` imports the complete proof collection. Its targeted build and environment lint pass. A scratch copy of the actual content tree with the staged space validates with only the expected holding-directory warning; no other validation problem was suppressed. The actual generated content assertions for that scratch tree compile successfully, including the staged values and their standard-axiom checks.

This is a staging checkpoint, not promotion. Result pages for the source's finer assertions still need to be written, general arguments factored into theorem pages, and the exposition reviewed independently against the complete declaration set. After that, promote the modules and records, regenerate the real checks, run the clean build and full verification suite, and inspect the rendered page and links. S03 remains in progress.

## Staged result pages and exposition audit

The staged Λ entry now has 13 result pages covering the compactification, natural hull, extension and zero-set properties, retained βℕ and countably compact dense remainder. Four supporting general theorem pages factor the covering and disjoint-hull arguments. The separate exposition/declaration audit is recorded in lambda-check.md. Validation has only the expected Wip holding-directory warning, and the actual scratch-generated content assertions for the complete staged parcel compile. Bibliographic finishing, promotion, clean build, full checks and rendered-link inspection remain pending.

## Remaining obligations

1. Completed: the closed-hull identification, the image of the nonprincipal remainder, C*-embeddedness of ℕ, and the canonical homeomorphism βΛ ≃ βℝ.
2. Completed: pseudocompactness, including the closed-sequence extraction, disjoint-hull separation and compactness contradiction described above.
3. Completed: nonnormality and non-realcompactness, with the required T₁ hypotheses supplied by the established Hausdorff structure.
4. Completed: the closed Gδ/non-zero-set contrast for ℕ, density of Λ minus ℝ in βℝ minus ℝ, and its zero-set description in Λ. Failure of C-embeddedness, C*-embeddedness and βΛ ≃ βℝ are also proved above.
5. Determine and prove the complete profile on all 57 main properties, including the cardinality, local and path connectedness questions; compare the resulting signatures with the current grid. Do not replace missing proofs with unsupported values or artificial open questions.
6. Prepare database records and result pages, run the real generated checks on a scratch copy, review the exposition separately, promote the modules, and run all full integration gates and rendered-link checks. No merge, push or deployment is authorized.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Completed Λ integration

Gillman–Jerison’s Λ is integrated in the task worktree with all 57 main properties settled from 12 direct values, 13 result pages and four supporting theorem pages. Its signature differs from all 222 preceding spaces under CH and under its negation. Twenty Lean modules were promoted. The separate exposition audit passed. The clean warning-free Lean build, full lint, content validation, both generator checks, all 658 Python tests and strict site build passed. The site has 1,597 pages; all 515 local links across the new space and four theorem pages resolve, including 30 Lean proof links. The database has 223 spaces and 820 theorem records, with the same seven open cells and 72 pinned source differences. No merge, push or deployment was performed.

The bibliography now cites Nyikos’s author-hosted preliminary draft for the closed-cover observation. Historical staged paths and pending steps above describe earlier checkpoints. The full 34-space/family and 27-theorem-package objective remains active.
