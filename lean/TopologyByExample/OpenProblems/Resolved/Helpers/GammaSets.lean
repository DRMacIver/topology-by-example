/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.GammaSets
public import TopologyByExample.Theorems.GammaPowers

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets`

The increasing-union and finite-power arguments are now in the main library.

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

open TopologyByExample.OpenProblems in
/-- The single-cover criterion agrees with the open problem formulation. -/
public theorem TopologyByExample.SelectionPrinciples.omegaGamma_iff_isGammaSpace
    {Z : Type*} [TopologicalSpace Z] :
    TopologyByExample.SelectionPrinciples.OmegaGamma Z ↔ IsGammaSpace Z :=
  TopologyByExample.SelectionPrinciples.omegaGamma_iff_selectionS1

-- Source: GammaSets/CantorInterval.lean
section _Consolidated_002

/-!
# Auxiliary facts for `γ`-sets in the Cantor space

This file collects three tools for the construction of `γ`-sets of the form `T ∪ [ℕ]^{<ω}` in the
Cantor space `ℕ → Bool` (Orenshtein–Tsaban, Section 3).

* In a second countable space every open `ω`-cover has a countable subfamily that is still an
  open `ω`-cover (`exists_countable_subset_mem_omegaCovers`): apply the Lindelöf property to the
  open covers of the finite powers by the cubes `U^k`.
* Every countable set has the indexed form of `S₁(Γ, Γ)` (`isEventualSelectionSet_of_countable`).
* The interval lemma (`exists_interval_selection`), a form of Orenshtein–Tsaban's Lemma 3.7 (itself
  a modification of Lemma 1.2 of Galvin–Miller): for a countable set `Y` containing all finite
  sets and a sequence of open sets `V j` such that every finite subset of `Y` lies in some `V j`,
  there are `m 0 < m 1 < ⋯` and indices `j n` such that each point of `Y` lies in `V (j n)` for all
  large `n`, and every `z` vanishing on the open interval `(m n, m (n + 1))` lies in `V (j n)`.
  Since `Y` is countable we enumerate it and do not need the property `Ω_Γ` that Orenshtein and
  Tsaban use to thin the cover first; this is the case of their argument needed under CH.

Subsets of `ℕ` are identified with points of `ℕ → Bool` through `indicatorBool`.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Lemma 3.7.
* F. Galvin and A. W. Miller, *γ-sets and other singular sets of real numbers*, Topology Appl.
  17 (1984), 145–155, Lemma 1.2 (not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-! ### Countable `ω`-subcovers -/

/-- In a second countable space every open `ω`-cover has a countable subfamily which is again an
open `ω`-cover. -/
theorem exists_countable_subset_mem_omegaCovers {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ 𝒰' ⊆ 𝒰, 𝒰'.Countable ∧ 𝒰' ∈ omegaCovers X := by
  classical
  have hT : ∀ k : ℕ, ∃ T : Set 𝒰, T.Countable ∧
      ⋃ U ∈ T, (univ.pi fun _ : Fin k => (U : Set X)) =
        ⋃ U : 𝒰, (univ.pi fun _ : Fin k => (U : Set X)) := fun k =>
    isOpen_iUnion_countable _ fun U =>
      isOpen_set_pi finite_univ fun _ _ => h𝒰.1.isOpen _ U.property
  choose T hTc hTeq using hT
  refine ⟨⋃ k, Subtype.val '' T k, iUnion_subset fun k => ?_,
    countable_iUnion fun k => (hTc k).image _, ?_⟩
  · rintro _ ⟨U, -, rfl⟩
    exact U.property
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F => ?_
  · intro U hU
    obtain ⟨k, U', -, rfl⟩ := mem_iUnion.1 hU
    exact h𝒰.1.isOpen _ U'.property
  · intro hU
    obtain ⟨k, U', -, hU'⟩ := mem_iUnion.1 hU
    exact h𝒰.1.not_univ (hU' ▸ U'.property)
  · obtain ⟨U₀, hU₀, hFU₀⟩ := h𝒰.2.finite_subset F
    let p : Fin F.card → X := fun i => (F.equivFin.symm i).val
    have hp : p ∈ ⋃ U : 𝒰, (univ.pi fun _ : Fin F.card => (U : Set X)) :=
      mem_iUnion.2 ⟨⟨U₀, hU₀⟩, fun i _ => hFU₀ (F.equivFin.symm i).property⟩
    rw [← hTeq] at hp
    obtain ⟨U, hUT, hpU⟩ := mem_iUnion₂.1 hp
    refine ⟨U, mem_iUnion.2 ⟨F.card, U, hUT, rfl⟩, fun x hx => ?_⟩
    have := hpU (F.equivFin ⟨x, hx⟩) (mem_univ _)
    simpa [p] using this

/-! ### Countable sets -/

/-- Every countable set has the indexed form of `S₁(Γ, Γ)`. -/
theorem isEventualSelectionSet_of_countable {Z : Type*} [TopologicalSpace Z] {A : Set Z}
    (hA : A.Countable) : IsEventualSelectionSet A := by
  intro G _ hev
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ => 0, fun a ha => absurd ha (notMem_empty a)⟩
  obtain ⟨e, rfl⟩ := hA.exists_eq_range hne
  choose t ht using fun i n => eventually_atTop.1 (hev (e i) (mem_range_self i) n)
  refine ⟨fun n => (Finset.range (n + 1)).sup fun i => t i n, ?_⟩
  rintro _ ⟨i, rfl⟩
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ht i n _ (Finset.le_sup (f := fun i => t i n) (Finset.mem_range.2 (by omega)))

/-! ### The interval lemma -/

open scoped Classical in
/-- The indicator of a subset of `ℕ`, as a point of the Cantor space `ℕ → Bool`. -/
noncomputable def indicatorBool (s : Set ℕ) : ℕ → Bool := fun n => decide (n ∈ s)

/-- The indicator of `s` is `true` exactly on `s`. -/
theorem indicatorBool_apply (s : Set ℕ) (n : ℕ) : indicatorBool s n = true ↔ n ∈ s := by
  classical
  simp [indicatorBool]

/-- Distinct sets have distinct indicators. -/
theorem indicatorBool_injective : Injective indicatorBool := by
  intro s t h
  ext n
  rw [← indicatorBool_apply, ← indicatorBool_apply, h]

/-- Every point `z` of an open subset of the Cantor space lies in a cylinder around `z` inside
it. -/
theorem exists_cylinder_subset {V : Set (ℕ → Bool)} (hV : IsOpen V) {z : ℕ → Bool} (hz : z ∈ V) :
    ∃ c, PiNat.cylinder z c ⊆ V := by
  obtain ⟨_, ⟨w, c, rfl⟩, hzw, hwV⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hz hV
  exact ⟨c, (PiNat.mem_cylinder_iff_eq.1 hzw).symm ▸ hwV⟩

open scoped Classical in
/-- The finite set of indicators of the subsets of `{0, …, b}`. -/
noncomputable def lowIndicators (b : ℕ) : Finset (ℕ → Bool) :=
  (Finset.range (b + 1)).powerset.image fun s : Finset ℕ => indicatorBool (↑s : Set ℕ)

/-- For finitely many points of an open set there is a common cylinder length. -/
theorem exists_common_cylinder (F : Finset (ℕ → Bool)) {V : Set (ℕ → Bool)} (hV : IsOpen V)
    (hF : ↑F ⊆ V) (b : ℕ) : ∃ c > b, ∀ z ∈ F, PiNat.cylinder z c ⊆ V := by
  classical
  choose! c hc using fun z (hz : z ∈ F) => exists_cylinder_subset hV (hF hz)
  refine ⟨b + 1 + F.sup c, by omega, fun z hz => ?_⟩
  exact (PiNat.cylinder_anti z ((Finset.le_sup hz).trans (by omega))).trans (hc z hz)

/-- **Interval lemma** (a form of Orenshtein–Tsaban, Lemma 3.7, for countable sets): if `Y` is
countable and contains the indicators of all finite sets, and every finite subset of `Y` lies in
one of the open sets `V j`, then there are `m 0 < m 1 < ⋯` and `j : ℕ → ℕ` such that each point of
`Y` lies in `V (j n)` for all large `n`, and every point vanishing on the open interval
`(m n, m (n + 1))` lies in `V (j n)`. -/
theorem exists_interval_selection {Y : Set (ℕ → Bool)} (hY : Y.Countable)
    (hfin : ∀ s : Set ℕ, s.Finite → indicatorBool s ∈ Y) (V : ℕ → Set (ℕ → Bool))
    (hV : ∀ j, IsOpen (V j)) (hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ Y → ∃ j, ↑F ⊆ V j) :
    ∃ m j : ℕ → ℕ, StrictMono m ∧ (∀ y ∈ Y, ∀ᶠ n in atTop, y ∈ V (j n)) ∧
      ∀ n (z : ℕ → Bool), (∀ t, m n < t → t < m (n + 1) → z t = false) → z ∈ V (j n) := by
  classical
  obtain ⟨e, rfl⟩ := hY.exists_eq_range ⟨_, hfin ∅ finite_empty⟩
  have hlow : ∀ b, ↑(lowIndicators b) ⊆ range e := by
    intro b z hz
    obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 hz
    exact hfin _ s.finite_toSet
  choose J hJ using fun b n : ℕ =>
    hω (lowIndicators b ∪ (Finset.range (n + 1)).image e) (by
      rw [Finset.coe_union]
      refine union_subset (hlow b) ?_
      rintro _ hz
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hz
      exact mem_range_self i)
  choose c hcb hc using fun b n : ℕ =>
    exists_common_cylinder (lowIndicators b) (hV (J b n))
      (fun z hz => hJ b n (Finset.mem_union_left _ hz)) b
  let m : ℕ → ℕ := fun n => Nat.rec 0 (fun n b => c b n) n
  have hm : ∀ n, m (n + 1) = c (m n) n := fun _ => rfl
  refine ⟨m, fun n => J (m n) n, strictMono_nat_of_lt_succ fun n => hm n ▸ hcb _ _, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    exact hJ _ n (Finset.mem_union_right _ (Finset.mem_image_of_mem e
      (Finset.mem_range.2 (by omega))))
  · intro n z hz
    let s : Finset ℕ := (Finset.range (m n + 1)).filter fun t => z t = true
    have hs : indicatorBool ↑s ∈ lowIndicators (m n) :=
      Finset.mem_image_of_mem _ (Finset.mem_powerset.2 (Finset.filter_subset _ _))
    refine hc (m n) n _ hs ?_
    rw [← hm, PiNat.mem_cylinder_iff]
    intro t ht
    rcases le_or_gt t (m n) with htn | htn
    · cases hzt : z t <;>
        simp [indicatorBool, s, hzt, htn]
    · rw [hz t (by omega) ht]
      cases hzt : indicatorBool (↑s : Set ℕ) t
      · rfl
      · rw [indicatorBool_apply] at hzt
        simp only [s, Finset.coe_filter, Finset.mem_range, mem_ofPred_eq] at hzt
        omega

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002

-- Source: GammaSets/TowerGammaSet.lean
section _Consolidated_004

/-!
# `T ∪ [ℕ]^{<ω}` is a `γ`-set for a sparse tower `T` of length `ω₁`

Orenshtein and Tsaban (Theorem 3.6) prove that for an unbounded tower `T` of cardinality `𝔭`,
the set `T ∪ [ℕ]^{<ω}` of the Cantor space is a `γ`-set. We formalize their proof in the case
where the tower is indexed by an `ω₁`-like well order (`IsOmegaOneLike`), as happens under CH; the
tower is a sparse tower in the sense of `TopologyByExample.SparseTower.IsSparseTower`, which is the
consequence of unboundedness that the proof uses (their Lemma 3.1).

The argument: given an open `ω`-cover, pass to a countable one and extend its members to open
sets `V j` of the Cantor space. Build recursively indices `α 0 < α 1 < ⋯`, interval partitions
`m k` and selections `j k` from the interval lemma applied to the countable initial pieces
`X_{α k}`, choosing `α (k + 1)` so that `x (α (k + 1))` misses the intervals `(m k n, m k (n + 1))`
for `n` in an infinite set `D k`. Let `α` be the least strict upper bound of the `α k`. Jordan's
thinning lemma (Orenshtein–Tsaban, Lemma 2.9) applied to the rows `n ∈ D k` gives infinite sets
of good indices; choosing in row `k` an index `n k` whose interval starts beyond the finitely many
points of `x α ∖ x (α (k + 1))`, the sets `V (j k (n k))` form a `γ`-cover: points of the pieces
`X_{α k}` are handled by the thinning, and the remaining points `x β` (`β ≥ α`) vanish on the
chosen intervals for all large `k`.

Departures from the published proof. The tower is a sparse tower indexed by an `ω₁`-like order
rather than an unbounded tower of length `𝔟 = 𝔭`, so the initial pieces are countable and the
interval lemma is used in its countable form (`exists_interval_selection`). The bookkeeping of
the rows also differs slightly: row `k` of the thinning consists of the sets chosen at stage `k`
with indices in `D k` (the intervals of stage `k` that `x (α (k + 1))` misses), and the index
`n k` is chosen in the thinned part of that same row.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Theorem 3.6 and Lemmas 2.9, 3.1, 3.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

variable {ι : Type} [LinearOrder ι]

/-- The set `T ∪ [ℕ]^{<ω}` of the Cantor space, for the tower `T = range x`. -/
noncomputable def towerSet (x : ι → Set ℕ) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ range x)

/-- The initial piece `{x β | β < i} ∪ [ℕ]^{<ω}`. -/
noncomputable def towerSeg (x : ι → Set ℕ) (i : ι) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ x '' Iio i)

/-- The finite subsets of `ℕ` form a countable family. -/
theorem countable_setOf_finite_nat : {s : Set ℕ | s.Finite}.Countable :=
  (countable_ofPred_finite_subset countable_univ).mono fun s (hs : s.Finite) =>
    show s.Finite ∧ s ⊆ univ from ⟨hs, subset_univ s⟩

/-- Initial pieces are countable in an `ω₁`-like order. -/
theorem towerSeg_countable (hι : IsOmegaOneLike ι) (x : ι → Set ℕ) (i : ι) :
    (towerSeg x i).Countable :=
  (countable_setOf_finite_nat.union ((hι.countable_Iio i).image x)).image _

/-- Initial pieces increase. -/
theorem towerSeg_mono (x : ι → Set ℕ) {i j : ι} (hij : i ≤ j) : towerSeg x i ⊆ towerSeg x j :=
  image_mono (union_subset_union_right _ (image_mono (Iio_subset_Iio hij)))

/-- Initial pieces are contained in the whole set. -/
theorem towerSeg_subset (x : ι → Set ℕ) (i : ι) : towerSeg x i ⊆ towerSet x :=
  image_mono (union_subset_union_right _ (image_subset_range _ _))

/-- Initial pieces contain the indicators of the finite sets. -/
theorem indicatorBool_mem_towerSeg (x : ι → Set ℕ) (i : ι) {s : Set ℕ} (hs : s.Finite) :
    indicatorBool s ∈ towerSeg x i :=
  mem_image_of_mem _ (Or.inl hs)

/-- **Orenshtein–Tsaban, Theorem 3.6** (case of an `ω₁`-like index): for a sparse tower `x`, the
set `T ∪ [ℕ]^{<ω}` of the Cantor space has the property `Ω_Γ`. -/
theorem omegaGamma_towerSet [WellFoundedLT ι] [Nonempty ι] (hι : IsOmegaOneLike ι) {x : ι → Set ℕ}
    (hx : IsSparseTower x) : OmegaGamma (towerSet x) := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨𝒰', h𝒰'sub, h𝒰'c, h𝒰'⟩ := exists_countable_subset_mem_omegaCovers h𝒰
  obtain ⟨V', hV'⟩ := h𝒰'c.exists_eq_range h𝒰'.1.nonempty
  have hV'mem : ∀ j, V' j ∈ 𝒰' := fun j => hV' ▸ mem_range_self j
  choose V hVopen hVeq using fun j => isOpen_induced_iff.1 (h𝒰'.1.isOpen _ (hV'mem j))
  have hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ towerSet x → ∃ j, ↑F ⊆ V j := by
    intro F hF
    obtain ⟨U, hU, hFU⟩ := h𝒰'.2.finite_subset (F.subtype (· ∈ towerSet x))
    rw [hV'] at hU
    obtain ⟨j, rfl⟩ := hU
    refine ⟨j, fun z hz => ?_⟩
    have : (⟨z, hF hz⟩ : towerSet x) ∈ V' j := hFU (by simpa using hz)
    rw [← hVeq j] at this
    exact this
  -- the interval lemma on each initial piece
  let Good : ι → (ℕ → ℕ) → (ℕ → ℕ) → Prop := fun α m j =>
    StrictMono m ∧ (∀ y ∈ towerSeg x α, ∀ᶠ n in atTop, y ∈ V (j n)) ∧
      ∀ n (z : ℕ → Bool), (∀ t, m n < t → t < m (n + 1) → z t = false) → z ∈ V (j n)
  have hgood : ∀ α, ∃ m j, Good α m j := fun α =>
    exists_interval_selection (towerSeg_countable hι x α)
      (fun _ hs => indicatorBool_mem_towerSeg x α hs) V hVopen
      fun F hF => hω F (hF.trans (towerSeg_subset x α))
  let St := {s : ι × (ℕ → ℕ) × (ℕ → ℕ) // Good s.1 s.2.1 s.2.2}
  have hnext : ∀ s : St, ∃ s' : St, s.val.1 < s'.val.1 ∧
      {n | MissesInterval (x s'.val.1) (s.val.2.1 n) (s.val.2.1 (n + 1))}.Infinite := by
    intro s
    obtain ⟨α', hlt, hD⟩ := hx.exists_sparse s.val.1 s.val.2.1 s.property.1
    obtain ⟨m', j', hg⟩ := hgood α'
    exact ⟨⟨(α', m', j'), hg⟩, hlt, hD⟩
  choose nxt hnxt_lt hnxt_D using hnext
  obtain ⟨m₀, j₀, hg₀⟩ := hgood (Classical.arbitrary ι)
  let stage : ℕ → St := fun k => Nat.rec ⟨(Classical.arbitrary ι, m₀, j₀), hg₀⟩
    (fun _ s => nxt s) k
  have hstage : ∀ k, stage (k + 1) = nxt (stage k) := fun _ => rfl
  let α : ℕ → ι := fun k => (stage k).val.1
  let m : ℕ → ℕ → ℕ := fun k => (stage k).val.2.1
  let j : ℕ → ℕ → ℕ := fun k => (stage k).val.2.2
  have hG : ∀ k, Good (α k) (m k) (j k) := fun k => (stage k).property
  have hαlt : ∀ k, α k < α (k + 1) := fun k => by
    simp only [α, hstage]
    exact hnxt_lt _
  have hαmono : StrictMono α := strictMono_nat_of_lt_succ hαlt
  have hD : ∀ k, {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))}.Infinite :=
    fun k => by
      simp only [α, hstage]
      exact hnxt_D _
  -- the least strict upper bound of the `α k`
  have hSne : {γ | ∀ k, α k < γ}.Nonempty := by
    obtain ⟨γ, hγ⟩ := hι.exists_gt (range α) (countable_range α)
    exact ⟨γ, fun k => hγ _ (mem_range_self k)⟩
  let αω := wellFounded_lt.min _ hSne
  have hαω : ∀ k, α k < αω := wellFounded_lt.min_mem _ hSne
  -- rows indexed by `D k`
  let d : ∀ k, ℕ ↪ {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))} := fun k =>
    (hD k).natEmbedding _
  have hdinj : ∀ k, Injective fun i => (d k i : ℕ) := fun k =>
    Subtype.val_injective.comp (d k).injective
  obtain ⟨M, hMinf, hM⟩ := exists_infinite_thinning_of_forall
    (A := fun k => towerSeg x (α k))
    (fun k => isEventualSelectionSet_of_countable (towerSeg_countable hι x (α k)))
    (fun k i => V (j k (d k i))) (fun _ _ => hVopen _) (by
      intro k' a ha k hk
      have ha' : a ∈ towerSeg x (α k) := towerSeg_mono x (hαmono.monotone hk) ha
      have ht : Tendsto (fun i => (d k i : ℕ)) atTop atTop := by
        rw [← Nat.cofinite_eq_atTop]
        exact (hdinj k).tendsto_cofinite
      exact ht.eventually ((hG k).2.1 a ha'))
  -- bounds for the finitely many points of `x αω \ x (α (k + 1))`
  have hfinb : ∀ k, ∃ b, ∀ t ∈ x αω \ x (α (k + 1)), t < b := fun k => by
    obtain ⟨b, hb⟩ := (hx.almostSubset_of_le (hαω (k + 1)).le).bddAbove
    exact ⟨b + 1, fun t ht => Nat.lt_succ_of_le (hb ht)⟩
  choose b hb using hfinb
  have hchoice : ∀ k, ∃ i ∈ M k, k + b k ≤ m k (d k i) := by
    intro k
    have hfin : {i | m k (d k i) < k + b k}.Finite :=
      (finite_Iio (k + b k)).preimage
        (((hG k).1.injective.comp (hdinj k)).injOn)
    obtain ⟨i, hiM, hi⟩ := ((hMinf k).sdiff hfin).nonempty
    exact ⟨i, hiM, not_lt.1 hi⟩
  choose i hiM hib using hchoice
  let W : ℕ → Set (towerSet x) := fun k => V' (j k (d k (i k)))
  have hW : ∀ k, W k ∈ 𝒰' := fun k => hV'mem _
  refine ⟨range W, (range_subset_iff.2 hW).trans h𝒰'sub,
    range_mem_gammaCovers_of_eventually W (fun k => h𝒰'.1.isOpen _ (hW k))
      (fun k h => h𝒰'.1.not_univ (h ▸ hW k)) fun p => ?_⟩
  have hWmem : ∀ k, p.val ∈ V (j k (d k (i k))) → p ∈ W k := fun k h => by
    simp only [W, ← hVeq]
    exact h
  by_cases hseg : ∃ k', p.val ∈ towerSeg x (α k')
  · obtain ⟨k', hk'⟩ := hseg
    filter_upwards [hM k' p.val hk'] with k hk using hWmem k (hk _ (hiM k))
  · push Not at hseg
    obtain ⟨s, hs, hps⟩ := p.property
    rcases hs with hs | ⟨β, rfl⟩
    · exact absurd (hps ▸ indicatorBool_mem_towerSeg x (α 0) hs) (hseg 0)
    have hβ : ∀ k, α k < β := fun k => by
      refine (hαlt k).trans_le (not_lt.1 fun h => hseg (k + 1) ?_)
      rw [← hps]
      exact mem_image_of_mem _ (Or.inr (mem_image_of_mem _ h))
    have hαωβ : αω ≤ β := not_lt.1 (wellFounded_lt.not_lt_min _ hβ)
    obtain ⟨c, hc⟩ := (hx.almostSubset_of_le hαωβ).bddAbove
    filter_upwards [eventually_gt_atTop c] with k hk
    refine hWmem k ((hG k).2.2 _ _ fun t ht1 ht2 => ?_)
    rw [← hps]
    cases hxt : indicatorBool (x β) t
    · rfl
    · exfalso
      rw [indicatorBool_apply] at hxt
      have htb := hib k
      have htω : t ∈ x αω := by
        by_contra h
        have := hc ⟨hxt, h⟩
        omega
      have htk : t ∈ x (α (k + 1)) := by
        by_contra h
        have := hb k t ⟨htω, h⟩
        omega
      exact (d k (i k)).property t htk ⟨ht1, ht2⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_004

-- Source: GammaSets/IntegerSubgroup.lean
section _Consolidated_005

/-!
# Under CH, an `Ω_Γ` subgroup of `ℤ^ℕ` of cardinality `𝔠`

Under CH an `ω₁`-like well order of cardinality `𝔠` indexes a sparse tower `x`
(`TopologyByExample.SparseTower.exists_isSparseTower`), and `T ∪ [ℕ]^{<ω}` is then an `Ω_Γ` subset
of the Cantor space (`TopologyByExample.SelectionPrinciples.omegaGamma_towerSet`, the case of
Orenshtein–Tsaban's Theorem 3.6 needed here). Its image `Y` in `ℤ^ℕ` under the coordinatewise
embedding `Bool → ℤ` is `Ω_Γ`, has cardinality `𝔠` and contains `0`, so the subgroup it generates
is `Ω_Γ` (`TopologyByExample.SelectionPrinciples.omegaGamma_addSubgroupClosure`, after
Orenshtein–Tsaban's Theorem 5.2) and has cardinality `𝔠`
(`TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch`). This is the
argument of Section 5 of Orenshtein–Tsaban, where the weaker hypothesis `𝔭 = 𝔟` is used.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Cardinal TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

/-- The coordinatewise embedding of the Cantor space in `ℤ^ℕ`. -/
def boolToInt (b : ℕ → Bool) : ℕ → ℤ := fun n => if b n then 1 else 0

/-- The embedding `boolToInt` is continuous. -/
theorem continuous_boolToInt : Continuous boolToInt :=
  continuous_pi fun n =>
    (continuous_of_discreteTopology (f := fun b : Bool => if b then (1 : ℤ) else 0)).comp
      (continuous_apply n)

/-- The embedding `boolToInt` is injective. -/
theorem boolToInt_injective : Injective boolToInt := by
  intro a b h
  funext n
  have := congrFun h n
  simp only [boolToInt] at this
  cases ha : a n <;> cases hb : b n <;> simp_all

/-- `#(ℕ → ℤ) = 𝔠`. -/
theorem mk_nat_int : #(ℕ → ℤ) = 𝔠 := by
  rw [← power_def, mk_int, mk_nat, aleph0_power_aleph0]

/-- Under CH there is an additive subgroup of `ℤ^ℕ` of cardinality `𝔠` with `Ω_Γ`. -/
theorem exists_omegaGamma_addSubgroup_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ G : AddSubgroup (ℕ → ℤ), #(G : Set (ℕ → ℤ)) = 𝔠 ∧ OmegaGamma (G : Set (ℕ → ℤ)) := by
  obtain ⟨ι, _, _, hι, hcard⟩ := exists_omegaOneLike
  have : Nonempty ι := by
    by_contra h
    rw [not_nonempty_iff] at h
    rw [mk_eq_zero] at hcard
    exact aleph_pos 1 |>.ne' hcard.symm |>.elim
  obtain ⟨x, hx⟩ := exists_isSparseTower hι (hCH.trans hcard.symm).le
  have hX := omegaGamma_towerSet hι hx
  let Y : Set (ℕ → ℤ) := boolToInt '' towerSet x
  have hY : OmegaGamma Y :=
    hX.of_surjective (f := fun p : towerSet x => (⟨boolToInt p.val, mem_image_of_mem _ p.property⟩ :
      Y)) ((continuous_boolToInt.comp continuous_subtypeVal).subtype_mk _)
      fun y => by
        obtain ⟨z, hz, hzy⟩ := y.property
        exact ⟨⟨z, hz⟩, Subtype.ext hzy⟩
  have h0 : (0 : ℕ → ℤ) ∈ Y := by
    refine ⟨indicatorBool ∅, mem_image_of_mem _ (Or.inl finite_empty), ?_⟩
    funext n
    simp [boolToInt, indicatorBool]
  refine ⟨AddSubgroup.closure Y, le_antisymm ?_ ?_, omegaGamma_addSubgroupClosure hY h0⟩
  · exact (mk_subtype_le _).trans mk_nat_int.le
  · calc 𝔠 = #ι := hCH.trans hcard.symm
      _ = #(range (boolToInt ∘ indicatorBool ∘ x)) :=
        (mk_range_eq _ (boolToInt_injective.comp (indicatorBool_injective.comp hx.injective))).symm
      _ ≤ #Y := mk_le_mk_of_subset (by
          rintro _ ⟨i, rfl⟩
          exact mem_image_of_mem _ (mem_image_of_mem _ (Or.inr (mem_range_self i))))
      _ ≤ _ := mk_le_mk_of_subset AddSubgroup.subset_closure

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_005
