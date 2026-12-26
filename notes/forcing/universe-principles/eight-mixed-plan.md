# Lean plan for the rows 2 power S and 2 plain S (part M, `Wip/EightModels/Mixed/`)

> This records the first attempt at the eight models. Its Lean files, `Wip/EightModels`, have been removed. The
> proofs which replaced them are described in [the notes on the eight models](../eight-models/lean.md).

References: `eight-check-3.md` (repairs R1-R9), `eight-lean-plan.md` (parts G, L, I), `eight-models/{promises,towers,alignment}.md`.

## 1. Interface

One-step part: for any `[TransitiveModel V]` and any `Q : ForcingPoset V`; only two properties of `Q` are used.

* `HasCCC V Q`.
* `Thin V Q`: for each countable elementary submodel `K` (with `Q.P, Q.le` in it) a countable set in `V` of `K`-generic filters such that every
  `u` in `Q` has an extension whose trace on `K` is one of them.

`thin_of_patterns` derives `Thin` from ccc and `IsCoherentFamily V S Q.P`, order = reverse inclusion. `IsCoherentFamily` is
part I's `IsPatternsIn` **without the clause `subset`** (and `mem`, `nonempty`): `subset` fails in `W_i[F_i]`, where a pattern has new subsets.
The other clauses go up to `W_i[F_i]`; `cover` needs that countable sets there have countable covers in `W`.

Needed from the core for the abstract theorem (C1-C6 in the terms of `eight-lean-plan.md`), as fields of a structure over `W`:

| | Statement | From |
|---|---|---|
| C1 | `W` satisfies CH, `κ = ω₂`, `2^ℵ₁ ≥ ℵ₃`; `A_κ` countably closed and `κ`-cc over `V` | L |
| C2 | `IsPatternsIn W κ T`, also for `T_[k,κ)` | L |
| C3 | `P_i × T_[i,κ)` is ccc in `W`; hence `T_[i,κ)` ccc in `W_i` | I (from `Z × T` ccc, L) |
| C4 | posets `P_i`: ccc, complete prefixes, direct union at uncountable cofinality, dense subset of size `≤ ℵ₁` for `i < κ` | I |
| C5 | map `P_ij × T_[j,κ) → T_[i,κ)` which pulls back compatibility | I |
| C6 | `P_i` defined from the part of the generic below `i`; `κ` letter stages above each cut, without further restriction; ground permutations fixing `i` pointwise act on `A_κ` and `T` and leave `P_j`, `j ≤ i`, unchanged | L and I |

C6 is not in the plan of parts L and I; the exact request is in section 7 of `eight-lean-plan.md`.

Abstract theorem: over `W_κ` there is an order which is `κ`-cc, adds no countable sequences of ordinals and leaves no Souslin tree.
2 plain S follows from 2 power S by `realised_withoutTree_of_power` (`Forcing/PowerCollapse/Realised.lean`).

## 2. The one-step part: done (no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`)

| Module | Lines | Content | Ported from |
|---|---|---|---|
| `Targets` | 258 | `targets V Q`; `mem_targets_iff` (product with `Q` ccc); `exists_meet` | new |
| `Promise` | 370 | conditional promises `On`, `Act`, `IsProm`; `exists_refine`, `exists_spread` | `TreePoset/Promise` |
| `Poset` | 326 | `conds`, `targetPoset`; `insert_promise`, `exists_watch`, `exists_node` (R1) | `TreePoset/Poset` |
| `Avoid` | 391 | `IsFilt`, `hull_mem_proms`, `exists_free_extension` (avoidance) | `TreePoset/Main` |
| `Fusion` | 411 | `Thin`, `exists_good_run`, `exists_lower`, `exists_pick`, `exists_limit` | `NoNewReals/Engine`, `TreeChain` |
| `Tower` | 362 | `IsMaster`, `exists_uniform_run` (R3), `exists_chain_master` (R2) | `NoNewReals/TreeChain` |
| `Patterns` | 211 | `IsCoherentFamily`, `thin_of_patterns` | new |
| `OneStep` | 336 | `exists_master`, `IsMaster.isNGenericIn`, `noNew_targetPoset`, `aleph1In_extend_eq`, `hasCCC_lift`, `thin_lift`, `exists_antichain`, `not_isBinarySouslinTreeIn` | `TreePoset/Generic`, `NoNewReals/Induct` |

Differences from the notes. A promise is a set of triples (condition, height, finite set of nodes), not a name; its room is
stated condition by condition. No infinite disjoint families are used: room comes from `exists_infinite_level` and ccc of tree × `Q`.

Properness. Masters are proved for submodels which contain the data (`Q`, the set of conditions, finite sets of nodes). The library's `IsProperIn`
asks for generic conditions for all submodels containing only the poset and its order; this is not proved, and the plan for the later parts does not need it.

What R3 does and does not contain. `exists_uniform_run` has one submodel `K`, any countable set of filters and any countable set of
tasks. For a larger picture which lives in another extension, the hypothesis `htask` (each task can always be done) has still to be
derived, by `exists_pick` in that extension and transport along the embedding. This belongs to `Traces`.

`exists_good_run` is a copy of `NoNewReals.exists_good_run` (about 120 lines) in which `A ⊆ conds V` is replaced by "elements of `A` are
pairs". At integration weaken the hypothesis of the original and delete the copy.

## 3. The system: one representation over `W`, done (`Mixed/System/`, 2782 lines, clause `back` included, no `sorry`, same three axioms)

**Choice.** No growing universes. All conditions of all `H_i` are sets in `W` (*tails*), and the order is "`q ∈ P` forces `h' ≤ h`".
A condition of `P_j * H_i` is a pair of a prefix `q ∈ P_j` and a tail born before `i`. All pairs are allowed, so the tail part never restricts the prefix.
`H_i` is the quotient by `G_i`. Everything is a poset in `W`, and only extensions of `W` by one poset occur.

**What was rejected.** The simpler form, countable-support sequences in `W` of `P_i * H_i`-names, is a smaller order than the threads in `W_β`: the
values of a thread may depend on all of `G_β`. With it I see no proof of masters at countable cofinality. A task needs its answer for a
predense set of prefixes, and one sequence in `W` would have to serve all of them, for which `R(T)` is not closed enough. I did not refute it.

**Threads.** A thread at `ξ` is a set `B ∈ W` of pairs (cut `θ < ξ`, condition of `P_ξ * H_θ`), closed downwards, such that each pair extends at each later cut,
and with full projection to `P_ξ`. No Boolean completions. The order is "eventually contained". This gives the same order as the true one on old tails.
Threads are born at stage `ξ` itself, for `ξ` in a set `Z` of limit cuts, and iterands at the other stages. So the index shifts by one:
the notes' `H_β` for `β ∈ Z` is "tails born at `β` or before" (`insert β β`) with prefixes in `P_β`; "tails born before `β`" is only the direct union, which is not a
complete suborder. All statements about complete embeddings therefore exclude cuts in `Z`. `R(T_ξ)` is not used at `ξ ∈ Z`; this is harmless for R8.

| Module | Lines | Content |
|---|---|---|
| `Frame` | 188 | definitions: `Frame` (chain `P`, `b`, `Z`, iterands `CSIterSpec`), `IsThread`, `IsSystem` |
| `Sets`, `Definable` | 574 | the sets are in `W`, everything is definable |
| `Order`, `Stage` | 530 | preorder at all cuts (`IsSystem.orders`), the order at a stage does not change earlier ones |
| `Reduct` | 338 | `IsThread.exists_below`, reductions (`IsSystem.exists_reduct`) |
| `Exists` | 359 | `exists_isSystem`: every frame has a system |
| `Posets` | 214 | `exists_completeEmbedding` (`P_j * H_i` in `P_j' * H_i'`, `i ∉ Z`); no tails gives `P_j` |
| `Successor` | 130 | at `ξ ∉ Z` the poset is a dense part of the library's `twoStepPoset` |
| `Fusion` | 289 | thread rule: `IsCoherent.exists_lower` (coherent sets on cofinally many cuts have a lower bound) |
| `Guides` | 71 | `frameOfGuides`: part I's `GuideData` with `IsIteration` gives the chain |

At a limit cut outside `Z` (uncountable cofinality) the tails are the union of the earlier ones by definition.

**Iterand and `Z`: done** (`Mixed/Iterand/`, 5 modules). (a) `threadCuts V κ b` is the set `Z`. (b) `targetSpec : CSIterSpec M κ` with iterand
`R(T_[ξ,κ))` at `ξ`; `eval_eq_targetPoset`: its value is `targetPoset` of the extension if `ω₁` is preserved. `exists_isSystem_targetFrame`: part I's data
have a system with these iterands. (c) `back` in `IsCoherent` is automatic if every member of the later set extends a member of the earlier one (section 3a).

## 3a. The tower assertion (R4) on paper, for ground-model chains only

**Notation.** `A(i,j)` = conditions with prefix in `P_j` and tail born before `i`; `A(σ+1,σ)` for `σ ∈ Z` has the threads at `σ`. `T_j` = patterns on `[j,κ)`.
`k` is a *reduct* of `z` to a subset `S`: `k ∈ S` and every `k' ≤ k` in `S` is compatible with `z`. Reducts below two given members of `S` above `z` exist (`exists_reduct`).
`c ∈ S` is *p-generic* for a submodel `N` (all in `W`): for each `E ∈ N` dense in `S × T_j`, below every `(d,u) ≤ (c,1)` there is a common extension of `(d,u)` and a member of `E ∩ N`.
`𝒯` is a chain of countable `N ≺ H(θ)` in `W` (library `IsChain`) containing all parameters. No submodels of extensions occur, except in the successor step.

**Claim(i,j)**, `i ⊆ j+1`: let `α ⊆ i` be a cut outside `Z`, `c₀ ∈ A(α,j)` p-generic for all `N ∈ 𝒯`, `p ∈ A(i,j) ∩ ⋂𝒯`, and `c₀ ≤ k`, `k` a reduct of `p`. Then there is
`c ≤ c₀, p` in `A(i,j)`, p-generic for all `N ∈ 𝒯`.

This is weaker than "extension with exact projection", and enough: exact projections are supplied by the thread rule, because a thread is built from *all* states at once.

1. **Change of `j`.** If `c = (q,h)` and `(q↾j₀, h)` is p-generic in `A(i,j₀) × T_{j₀}`, then `c` is p-generic in `A(i,j) × T_j`. Given `E`, let `E'` be the set of
   `(a,t)` such that for some `e = (q_e,h_e,u_e)` in the downward closure of `E`, `a ≤ (q_e↾j₀,h_e)` and `t ⊇ pat(q_e↾[j₀,j)) ∪ u_e`, or no extension of `(a,t)` is so.
   Given `(d,u)`, *first* choose `e ≤ (d,u)` in the closure of `E`; its image meets some `(a,t) ∈ E' ∩ N`, which is therefore of the first kind, witnessed by `e* ∈ N`; by C5 `e` and `e*` are
   compatible. No genericity over an extension and no ccc is used. So it suffices to prove Claim for `j₀ = i` (`i` a limit) and `j₀ = γ` (`i = γ+1`); prefixes are glued back.
2. **Beginning.** `A(b,j) × T_j` is `P_j × T_j`, which is ccc: every condition is p-generic.
3. **Preservation.** If below every condition of `A(i,j)` there is a p-generic one for some `N` containing given parameters, then in the extension by `A(i,j)`: `T_j` is ccc (a name of
   an antichain is bounded by `T_j ∩ N`), `ω₁` is preserved, countable sets of old elements have old countable covers, hence `T_j` is thin. New reals do no harm.
4. **Successor `γ+1`, `γ ∉ Z`, `j = γ`.** By Claim(γ,γ) get `(q,h) ≤ c₀` and below the first part of `p`. In the extension by `A(γ,γ)` the generic extensions of `𝒯` form a chain
   (`exists_chain_extend`), and by 3 `exists_chain_master` applies to `R(T_γ)` and the value of the second part of `p`. Mix a name (`exists_mix_name`) and compose.
5. **Limits, both kinds.** Case I: `i = σ+1`, `σ ∈ Z`, `j = σ`. Case II: `i = j` limit outside `Z`, `σ = sup ⋃(N ∩ i) < i`; then `σ ∈ Z`, and by countable
   supports all prefixes and tails of `A(i,i) ∩ N` lie below `σ`. In both cases the thread is made at `σ`, with prefixes in `P_σ`.
   Induction on the rank of `𝒯` inside the induction on `i`. Choose in `W` sequences `N_n ∈ 𝒯`, `η_n ∈ N_n` with `N_0` least, `N_{n+1} = N_n` or `N_n ∈ N_{n+1}`, each `N ∈ 𝒯` being a member of
   or equal to some `N_n`, `η_0 = α`, `η_n` increasing and cofinal in `σ`, outside `Z`; and tasks `(E,h)`, each infinitely often (`E` a set, `h` one of the countably many traces of
   patterns on some `N`).
   *States* at level `n`: descending `c_0,…,c_n` with `c_m ∈ A(η_m,·)` and descending `p_0 = p,…,p_n` with `p_m ∈ N_m ∩ A(i,j)`, where: `c_m` is p-generic for all `N ⊇ N_m`; `c_m` is below a reduct of
   `p_m`; `p_m` is p-generic for all `N ∈ 𝒯 ∩ N_m`; `p_{m+1}` does task `m` if it concerns `N_{m+1}`; `c_{m+1} ≤ x_m ≤ c_m`, where `x_m ∈ A(η_m,·)` decides `p_{m+1}` as follows.
   *Deciding.* Let `Cand(x,p')` say that `p' ∈ N_{m+1}` is a possible next residual and `x` lies below a reduct of a reduct (to `η_{m+1}`) of `p'`, all in `N_{m+1}`. `x` decides `p'` if `Cand(x,p')` and no
   `x' ≤ x` has a candidate before `p'` in a fixed well-order. Such `x` are dense, and compatible `x` decide the same `p'`. So **two states with compatible last members have the same residuals**.
   *Step.* Let `x ≤ c_n`, `N = N_{n+1}`. `𝒯' = {L ∈ 𝒯 ∩ N : N_n ⊆ L}` is in `N` and of smaller rank. Let `E' ∈ N` be the set of `(k,w)`, `k ∈ A(η_n,·)`, below a reduct of some `p' ≤ p_n` which is p-generic
   for `𝒯'` and has `(p',w)` in the closure of `E`, together with those `(k,w)` without such extension. `x` with a pattern `v` of trace `h` meets some `(k,w) ∈ E' ∩ N`; the second
   kind is excluded by the inner induction (from `η_n` to `i`, for `𝒯'`) below `x`. Elementarity gives `p' ∈ N`, and `w ∈ h`. The outer induction from `η_n` to `η_{n+1}` gives `c_{n+1}`.
   *Coherence.* `D_n` = all conditions below `c_n` for some state, plus those with prefix incompatible with that of `c_0` (this is only for the clause `full`). `up` is the step, `back` holds since a
   reduct can be taken below `c_n`. So there is a thread `B`; let `c = (q_0, B)`.
   *Residuals are forced.* Let `d ≤ c`, `d ≤ c_n` with residual `p_n`. Then `d` and `p_n` are compatible: every `d' ≤ d` is compatible with a `c_m` for arbitrarily late `m`; its state has the
   residuals `p_0,…,p_n,…,p_m`, so `d'` is below a reduct of `p_m ≤ p_n`. The common members of `d` and `p_n` at late cuts then form a thread.
   *End.* For `E ∈ N ∈ 𝒯`, `d ≤ c` and `u`: extend `u` to `v` with trace `h`; take `n` with `N ⊆ N_{n+1}` and task `(E,h)`; `d' ≤ d` and `p_{n+1}` have a common extension. If `N = N_{n+1}`,
   `p_{n+1}` is below a member of `E ∩ N`; if `N ∈ N_{n+1}`, `p_{n+1}` is p-generic for `N`.

**A change of `System` needed for this.** With the threads of section 3 the last-but-one point is false as it stands: a thread could have members at `θ_n`, for every `n`, which are not
below any earlier member, and then a condition may force all reducts of `p` and still be incompatible with `p`. So `IsThread` gets the clause `back` (from some cut on): if a member at `θ'`
is below `h` at `θ < θ'`, then there is a member at `θ` below `h`. The notes' threads have it (exact projections). Restriction and fusion keep it.

What is asked of parts L and I for this, besides C1-C5: each `q ∈ P_j` has an extension with a pattern on `[j₀,j)`; compatibility is pulled back from `A(·,j₀) × T_{j₀}`; for a limit `i ∉ Z` every
condition of `P_i` has domain bounded in `i`.

### State of R4 in Lean (stopped here for the pull request)

`Mixed/Towers/` (13 modules, 2495 lines, no `sorry`): `Generic` (step in one submodel), `Relations`, `States`, `Levels` (states, their successors, uniqueness of residuals),
`Layers`, `Views`, `Amalgam` (`exists_amalgam`), `Limit`, `Forced` (`exists_pGen_limit`), `Bounded`, `Runs` (sequences along a chain), `ThreadStage` (`extends_thread`:
the step at a thread stage, given the extension property at smaller stages and for shorter chains), `Transfer` (`IsProj.pGen`).

**Gap in point 1 above.** Reducing Claim(i,j) to a smaller cut `j0` also needs genericity of `c0` to pass *down* from `j` to `j0`. This is not available: `c0` decides letters on
`[j0,j)`, and nothing is known for patterns which disagree with them. Repair (checked on paper only, not in Lean): call `c` in `A(i,j)` generic if its restriction to the least admissible `j0` is p-generic there
(`j0 = g` for `i = g+1`, else `j0 = i`). This passes up by `IsProj.pGen`. So `Extends`, `RunData`, `Next` and `IsState` must take the input genericity as a parameter (a set of pairs
(submodel, condition) for each level), and `extends_thread` must be restated with it: as it stands, its hypothesis `hout` asks for p-genericity at `j` as input, which is more than the induction can use.
Before gluing prefixes back, first extend `c0` so that its prefix is below that of `p`.

Remaining for R4: this change; the two instances of `extends_thread` (`i = s+1`, and limits outside `Z`); `IsProj` from part I's `amalgamate`; preservation; the successor step; the induction. Then R5-R9.

## 4. Still to do (line counts are guesses)

| Module | Lines | Statement | Port |
|---|---|---|---|
| `Towers` | 2000 | R4 as in section 3a | `NoNewReals/{NameChain,Successor}`; the limit is new |
| `Traces` | 700 | (12), (13); no new countable sequences (R5); uses `exists_uniform_run` | `NoNewReals/{Agree,Induct,Main}` |
| `Align` | 700 | two aligned submodels, single step and interval (R6) | `ProperIteration/{Pic,Lift,Master}`, `TreePoset/Fusion` |
| `Chain` | 350 | `ℵ₂`-cc below `κ` and at `κ` (R7) | `ProperIteration/{Frame,ChainCondition}` |
| `Permute` | 600 | permutation argument, no Souslin tree (R8); acts on codes `C`, by the uniqueness of recursion | new |
| `Rows` | 200 | values, 2 power S, 2 plain S (R9) | `PowerCollapse/Realised` |

The former module `Lift` shrinks: lifts of submodels are needed only for extensions of `W` by one poset. Commuting the last ccc step with `H_i` is still needed, now as a
statement about `P_j * H_i` for growing `j`. `NoNewReals` still cannot be applied directly, as it is about `CSIterSpec` iterations.
Hardest now: `Permute`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
