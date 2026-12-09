/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.Jordan
public import Mathlib.Topology.MetricSpace.PiNat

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
