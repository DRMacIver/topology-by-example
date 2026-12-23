# Lean plan: trivial automorphisms in cell 10 with nearly fair measures (MS)

Mathematics: axioms-14.md section 7, read in axioms-check-27.md (repairs 2.4, 2.5, 2.6). Files:
`lean/TopologyByExample/Wip/MeasuredTrees/`. Sizes are my estimates in lines, except where a file exists.
Labels: DONE = compiled with `--wfail`, no `sorry`; READ = declaration read here; TO DO.

## 0. Result

* Cell 10 without Q (four rows) needs one new iterand and no new iteration theorem. The assembly is that of
  `Wip/TrivialMiller2/Rows.lean` with MS in place of random forcing; `Catching` replaces `Separable` as in SplittingTrees12.
* **Entropy is not needed.** Conditioning follows from a finite inequality (1.2). So no measure theory of Mathlib is used
  for MS itself: a measure is a function on nodes, and all integrals are finite sums over levels.
* **Lebesgue density and upper semicontinuity are not needed** in the Claim of 7.2: see 1.4.
* The parts most likely to go wrong were done first; three files are DONE (section 1).
* Main remaining risk: part 5 (y stays random), in particular the bookkeeping in the submodel, not the mathematics.

## 1. Combinatorics outside models (DONE, 1099 lines)

`Str = List Bool`; the successors of `s` are `s ++ [b]`, as in SplittingTrees12.

1. Mass.lean. `sumAt f s k` = sum of `f` over the extensions of `s` by `k` digits, defined by recursion on `k`.
   `IsMass m`: `0 <= m s` and `m (s0) + m (s1) = m s` (total mass not normalised). `gap m s = |m (s1) - m (s0)|`.
   **`NearlyFair m`: `IsMass m` and `sumAt (gap m) [] k -> 0`.** (This is `2 * b_k -> 0`.) `supp m = {s | 0 < m s}`.
2. **`NearlyFair.of_le`: if `m` is nearly fair, `n` a mass and `n <= C * m`, then `n` is nearly fair.**
   Proof: `E_k` = sum of `n s ^ 2 / m s` over level `k`. It increases and is at most `C * n []`, so `E_(k+1) - E_k -> 0`.
   At a node with successor masses `a, b` for `m` and `x, y` for `n`, for each `e > 0`,
   `|x - y| <= C |a - b| + e (a + b) + (1/(4e)) (x^2/a + y^2/b - (x+y)^2/(a+b))`. Sum over the level; let `k -> oo`, then `e -> 0`.
   This replaces the chain rule and Pinsker's inequality. It also gives cones, replacements and rational approximation.
   `NearlyFair.exists_small`: no atoms. **`NearlyFair.isSplitting`: `supp m` is a splitting tree** in the sense of SP.
3. Fusion.lean. `cone`, `replace`, `Family` (closed under both), **`Family.exists_step`**: the Fusion Lemma for a *relation* `R`
   between the part of `p` above a node and the new member. Output: `q = p` up to level `n`, gap sums larger by at most `eps`,
   and a finite front `Y` above each node `w` of which `q` is a multiple of a member `r` with `R (cone p w) r`. The relation is
   needed in part 5, where the loss of good probability is counted node by node. `NearlyFair.of_fusion`: limits, `eps_n` summable.
4. Section.lean. `restrict m C` (mass conditioned on a closed set, not normalised), `NearlyFair.restrict`.
   A closed set in the plane is a relation `W t v` between sequences of equal length (`Closed₂`); `sec W l t s k` is the mass of a section
   up to level `k`. `exists_rectangle`: positive product mass gives nodes `u, s` of equal length with
   `(1 - eta) m(u) l(s) <=` mass of `W` in the rectangle, at all levels. (Take a level where the decreasing masses are near their limit;
   some rectangle must keep its share.) `exists_large`: the closed set of `t` above `u` with sections `>= (1 - eps) l(s)` has positive mass.
   **`large_of_supp`: if `m'` is any mass living on that set, then the `v` whose `m'`-section is `>= (1 - eps') m'(u)` contain a closed set
   of positive `l`-mass.** With `l` = uniform mass this is the Claim of 7.2 without its maximality argument (Markov's inequality, twice).

## 2. What carries over from SP

| SplittingTrees12 | use for MS |
|---|---|
| Catching, Names, Tail, Cover (`Catches`, `Meeting`, `Untied`, `automorphismsInducedIn_silverMix_of_catching`) | unchanged |
| Preserving: `rowPreserving_of_meeting`, `FinitelyMeeting.souslin`; ModelFusion: `FinitelyMeeting.meeting`, `.reflecting` | unchanged (stated for any poset) |
| Splitting: `IsSplitting.exists_ne` (no ties), `exists_extension` | unchanged, through `NearlyFair.isSplitting` |
| Branch: `forces`, `exists_name`, `exists_untied_split`, `addsReal` | same proofs with `supp` for `tree`; best generalised to a poset with a map to splitting trees which reflects the order and contains cones |
| Poset: numbering of `List Bool`, `rel_mem`, `forall_omega`, `BoundedPoset` | numbering and tools; new formula |
| Splitting: `Family.exists_step`, `of_fusion`; SplittingTrees12P: `exists_front` | replaced by section 1.3 (serving a level is weaker than fairness) |

## 3. Codes, closure in models, poset (DONE: Arith, Code, Submodel, Poset, ArithSection)

Real values are coded by lower cuts, so there are no rational approximations and no normalisation. A condition is a set of natural
numbers: the codes of `((s, k), q)` with `q <= F(s, k)`, where `F(s, 0) = m s` and `F(s, k+1)` bounds the gap sum over level `k` above `s`.
`Laws` are arithmetical, so `PAr.sentence` gives the bounded formula. The empty set stands for the uniform mass and is the largest condition.
`arithModel` shows that every nonempty countable elementary submodel contains `primSet`; it need not be a parameter.

### Interface for ModelFusion and Branch (exact statements, all built; namespace `MeasuredTrees`)

    measured (hV : M.carrier ⊆ V) : ForcingPoset V          measuredSpec M ; supplies_measured ; isPicIn_measured hV (h : IsProperIn ..)
    mem_measured hV : c ∈ (measured hV).P ↔ c ∈ V ∧ IsCond c
    measured_le hV : (measured hV).Le c d ↔ c ∈ (measured hV).P ∧ d ∈ (measured hV).P ∧ tree c ⊆ tree d
    tree c = supp (mass c) ; IsCond.nearlyFair ; IsCond.pos : 0 < mass c [] ; IsCond.isSplitting : IsSplitting (tree c)
    isCond_cond (hm : NearlyFair m) (h0 : 0 < m []) : IsCond (cond m) ; mass_cond, tree_cond (same hypotheses)
    masses 𝒩 = {m | NearlyFair m ∧ ArR 𝒩 m} ; family_masses (h𝒩 : ArithClosed 𝒩) : Family (masses 𝒩)
    mass_mem (hcV : c ∈ V) (hc : IsCond c) : mass c ∈ masses (reals V) ; cond_mem (hm : m ∈ masses (reals V)) : cond m ∈ V
    cond_mem_measured hV hm h0 : cond m ∈ (measured hV).P
    arithModel (hm : Model V θ N) (hne : ∃ a, a ∈ N) : ArithModel V θ N
    mass_mem_submodel (h : ArithModel V θ N) (hcN : c ∈ N) (hc) : mass c ∈ masses (reals N)
    cond_mem_submodel h (hm : m ∈ masses (reals N)) : cond m ∈ N ; masses_submodel h : masses (reals N) ⊆ masses (reals V), elementwise
    restrict_mem h𝒩 (hm : m ∈ masses 𝒩) (hC : Closed C) (hCA : Ar 𝒩 (· ∈ C)) : restrict m C ∈ masses 𝒩
    val_code hm h0 : val (code m) x = aux m x   (so for the codes `cond m` the bounds at `(s, k+1)` are the exact gap sums)

To prove there: `measured_finitelyMeeting : FinitelyMeeting V (measured hV)`, `untied_measured`, `catching_measured`, `addsReal_measured`.
In the partial sequence use only conditions `cond m` (replace `p` by `cond (mass p)`, same tree). The clause "values up to level n unchanged,
gap sums at most larger by `1/2^n`" is then arithmetical in the two codes and `n`; get its bounded formula from `PAr`.

## 4. ModelFusion.lean and Branch.lean (TO DO, about 350 + 200)

* `measured_finitelyMeeting : FinitelyMeeting V (measured hV)`. Pattern: `split_finitelyMeeting`. Second coordinate of the partial
  sequence: the finite set of conditions used. The clause on gap sums is one bounded quantifier over level words:
  `n in c`, `n' in c'` of equal length, `gap n' <= gap n + 2^(-i)` (primitive recursive). Limit by `of_fusion`.
* Consequences, one line each: proper, pic, bounding, `RowPreserving`, `KeepsEscape`, Souslin trees preserved.
* `untied_measured`, `catching_measured : Catching W (measured h)`, `addsReal_measured`.

## 5. y stays random: RandomStep.lean (TO DO, about 1300; the largest part)

Target, in the form of `oneStep_randomTrees` (READ), with the same hypotheses:

    theorem oneStep_measured (hI : (tests V y Set.univ d).IsIn W.carrier) (hJ : (tests V y Set.univ d).Merges O J)
        (hz : ∀ {θ N}, Model W.carrier θ N → z ∈ N → O ∈ N ∧ J ∈ N ∧ primSet ∈ N) :
        OneStep W (tests V y Set.univ d) (measured h) z

and then `pointSteps_measured`, as `pointSteps_random`. The proof of `oneStep_randomTrees` does not carry over: it uses that forcing
is a ccc measure algebra. Its reductions do: `table_row`, `goodAt` through `goodAt_of_rows`, `passes_of_good`, `exists_code_mem`.

a. *Reading* (250). For `D` a table of names, conditions `c` such that for each `m` there is a level `L` where each `cone c t`, `|t| = L`,
   decides the value at `m`, are dense: `Family.exists_step` in the model. For such `c` define `W t v`: no value at a place `m >= m_0`
   decided by `cone c t'`, `t'` an initial part of `t`, contains an initial part `v'` of `v` with `|v'| <= |t'|`. It is `Closed₂` and arithmetical.
b. *Served points* (250). `Good_c(y)` = limit of `sec W' (massOf c) (y|k) [] k`, `W'` = `W` with its sides exchanged. **Lemma.** Let `D'` in `N` be dense, `c` in `N`
   reading, `Good_c(y) > 0`, `eps > 0`. Then some `r <= c`, `r` in `D' ∩ N`, has `Good_r(y) >= (1 - eps)`. *Proof.* In `W.carrier` consider the
   closed sets `R` of positive uniform measure such that either (i) one `r` in `D'` serves all points of `R`, or (ii) the product mass of
   `W` in `c x R` is 0. They are dense in `randomTrees` by section 1.4: apply `exists_rectangle`, `exists_large`, then choose `r`
   in `D'` below the restriction, then `large_of_supp`, all for `W` with the additional demand `v in R`. Since `y` passes the light sets of `N`, `y` is in some such `R` in `N` (c). In case (ii)
   the sections at `z` in `R` tend to 0 in mean, along a subsequence in `N` summably, so `Good_c(y) = 0`, a contradiction.
c. *Dense sets of random forcing* (150). If `y` passes all light sets of `N` and `E` in `N` is dense in `randomTrees`, then `y` is a branch of
   a member of `E ∩ N`: maximal antichain in `N` (`elemSubmodel_exists_maxAntichain_in`), its trees cover up to light sets. (I found no such
   statement in TrivialMiller, which has the form for almost every `x`; look again in the library before writing it.)
d. *Fusion over N* (350). `R m r`: `r` in the `i`-th dense set, reading; and if `Good_m(y) > 0` then `Good_r(y) >= (1 - eps_i) r []`. This is
   dense by b; it depends on `y`, so the fusion is not in `N`, but every condition chosen is. By the front of `exists_step`,
   `Good_(q_(i+1))(y) >= Good_(q_i)(y) - eps_i` for the names treated so far; a new name is added with `m_i` so late that it costs
   at most `eps_i` (`passes_of_good` applied to the light sets of its section means).
e. *Limit* (150). The limit measure gives the closed set "all treated names avoid `y`" positive mass. `restrict` to it, then
   `exists_rational`. This condition is `N`-generic and forces `GoodAt`.
f. *Interpretations and thresholds* (150). Given `r`, `g` with `Interprets`: replace `r i` by a reading `r' i <= r i`, the sequence in `N`. The masses
   of the bad event beyond `i` under `r' i` have uniform mean at most `2^(1-i)` for each name, so they tend to 0 at `y`: start at a late `i`. The thresholds `n e` are kept,
   since `r i` decides the places below `i` as `g` does, exactly as at the end of `oneStep_randomTrees`.

## 6. Rows.lean, cell 10 without Q (TO DO, about 220)

Iteration `silverMix (measSpec M) (millerIterSpec M) C hT` over `exists_isGround_split`: Silver and MS at the two reaching sets of limit
stages, Miller at the other even stages; at the odd stages `C` = tree poset (S) or MS (T).

* Values: `supplied_points` and `meagreCovering_of_points` (cov(M) = aleph1), `csIter_meagreUniformityEqAleph1In` from
  `RowPreserving` of all iterands (`rowPreserving_miller` READ), hence s = b = aleph1; `AddsUnbounded` of Miller (d > aleph1).
  `invariantValues_of_steps` has `MakesMeagre` as a hypothesis, so a variant with `RowPreserving` instead is needed (40).
* Automorphisms: `automorphismsInducedIn_silverMix_of_catching`. Plain rows: `exists_collapse_automorphismsInduced`.

    theorem exists_noTree_miller_measured (power : Bool) : ∃ N : CTM.{u}, letI := N.model
        (UniverseProfile.withoutTree power true false true false false false false).Holds N.carrier ∧
          ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier
    theorem exists_tree_miller_measured (power : Bool) : ... withTree power true false true false false false false ...

(Order of the arguments, READ in Profiles.lean: power, s = aleph1, b, d, cov(M), non(M) > aleph1, Borel's conjecture, closed partition.)

## 7. Cell 10, Q rows (second parcel, about 1500)

    withQSet true false true false false false false sh, sh = false (T), true (S), with AutomorphismsInducedIn

1. `SystemSteps` for MS (350): part 5 for the systems with catching. In d, at a node where the condition is chosen, serve `y` by
   finitely many members up to measure `2^(-i)`, glue the decided relations along clopen sets and use `catch_` (check 27, 2.5).
2. `SystemSteps` for Silver: `oneStep_of_finitelyDecisive` (READ) is stated for every system that can be merged, so this should be a corollary
   as for `pointSteps_finitelyDecisive` (30). My argument in check 27, 2.5 for Silver is then not needed.
3. **`KeepsEscape` for the coding poset** (700): check 27, 2.6. The only other real risk; start with it in this parcel.
4. `IsCompanion` for the mix, and the gluing theorem for `withCodes`: the reaching sets must avoid the stages with tasks (250).
5. Rows (150).

## 8. Order, sizes, state

Order: 3, 4, 5c, 5b, 5a, 5d, 5e, 5f, 6; then 7. Parts 4 and 5b-c can go in parallel after 3. Total still to write: about 2850 for the four rows
without Q (3: 780 with closure and rational values; 4: 550; 5: 1300; 6: 220), and about 1500 more for the two Q rows.

State, 23 December 2026, 06:40 UTC: parts 1-3 are built. Of part 5: `Served.lean` (`exists_served`, `tendsto_mean`: the pure mathematics of 5b)
and `PointDense.lean` (`exists_branch_mem`: 5c). To write: parts 4, 5a, the statement of 5b in the model (the set of closed sets
of the two kinds belongs to `N` and is dense, by `exists_served`, then `exists_branch_mem`), 5d-f, 6, 7. Sections 4 and 5 were written before
part 3: where they speak of level words and of `exists_rational`, read the cuts of part 3. `lake lint` not run.

A proposal for cell 6B, Q rows (new families made by Laver and random forcing before each coding step) does not carry over to
cell 10 as it stands: Laver reals make b > aleph1, and random reals cofinally often make non(M) > aleph1, while cell 10 has b = non(M) = aleph1.

On integration: SplittingTrees12 remains a dependency (Splitting, Catching, Preserving).

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
