/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MillerConsequencesTau
public import TopologyByExample.Theorems.TsabanSelection.LargeCovers
public import TopologyByExample.OpenProblems.Definitions

/-!
# Indexed τ-covers

A family of sets indexed by an arbitrary type is a τ-family when every point lies in infinitely
many terms and the index sets of any two points are comparable modulo finite sets. This file
passes between τ-families and τ-covers, records how a selection can be made with finite fibres,
and proves that a τ-family without a γ-subfamily has no countable coinitial set of points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type} {ι κ : Type}

/-- Every point is in infinitely many terms, and the index sets of two points are comparable
modulo finite sets. -/
def IsTauFamily (U : ι → Set X) : Prop :=
  (∀ x, {i | x ∈ U i}.Infinite) ∧
    ∀ x y, {i | x ∈ U i ∧ y ∉ U i}.Finite ∨ {i | y ∈ U i ∧ x ∉ U i}.Finite

/-- An infinite set of indices along which every point of `Y` is eventually covered. -/
def HasGammaPart (U : ι → Set X) (Y : Set X) : Prop :=
  ∃ A : Set ι, A.Infinite ∧ ∀ y ∈ Y, {i ∈ A | y ∉ U i}.Finite

/-- Every point of the space is, modulo finite sets, above some point of `Y`. -/
def IsCoinitial (U : ι → Set X) (Y : Set X) : Prop :=
  ∀ x, ∃ y ∈ Y, {i | y ∈ U i ∧ x ∉ U i}.Finite

theorem finite_trans {U : ι → Set X} {x y z : X} (h : {i | x ∈ U i ∧ y ∉ U i}.Finite)
    (h' : {i | y ∈ U i ∧ z ∉ U i}.Finite) : {i | x ∈ U i ∧ z ∉ U i}.Finite := by
  refine (h.union h').subset fun i hi ↦ ?_
  by_cases hy : y ∈ U i
  · exact Or.inr ⟨hy, hi.2⟩
  · exact Or.inl ⟨hi.1, hy⟩

/-- A γ-part for a coinitial set serves the whole space. -/
theorem IsCoinitial.gammaPart {U : ι → Set X} {Y : Set X} (hY : IsCoinitial U Y)
    (h : HasGammaPart U Y) : HasGammaPart U univ := by
  obtain ⟨A, hA, hf⟩ := h
  refine ⟨A, hA, fun x _ ↦ ?_⟩
  obtain ⟨y, hy, hyx⟩ := hY x
  refine ((hf y hy).union hyx).subset fun i hi ↦ ?_
  by_cases h : y ∈ U i
  · exact Or.inr ⟨h, hi.2⟩
  · exact Or.inl ⟨hi.1, h⟩

/-- Trace of a τ-family along a map. -/
theorem IsTauFamily.preimage {U : ι → Set X} (h : IsTauFamily U) {Y : Type} (f : Y → X) :
    IsTauFamily fun i ↦ f ⁻¹' U i :=
  ⟨fun y ↦ h.1 (f y), fun y z ↦ h.2 (f y) (f z)⟩

/-- Among finitely many points one is almost below all the others. -/
theorem IsTauFamily.exists_least {U : ι → Set X} (h : IsTauFamily U) (e : ℕ → X) (n : ℕ) :
    ∃ x, ∀ i ≤ n, {m | x ∈ U m ∧ e i ∉ U m}.Finite := by
  induction n with
  | zero =>
    refine ⟨e 0, fun i hi ↦ ?_⟩
    obtain rfl : i = 0 := by omega
    simp
  | succ n ih =>
    obtain ⟨x, hx⟩ := ih
    rcases h.2 x (e (n + 1)) with hs | hs
    · refine ⟨x, fun i hi ↦ ?_⟩
      rcases Nat.of_le_succ hi with hi | rfl
      · exact hx i hi
      · exact hs
    · refine ⟨e (n + 1), fun i hi ↦ ?_⟩
      rcases Nat.of_le_succ hi with hi | rfl
      · exact finite_trans hs (hx i hi)
      · simp

/-- A countable set of points has a γ-part in any τ-family. -/
theorem IsTauFamily.gammaPart_countable {U : ℕ → Set X} (h : IsTauFamily U) {E : Set X}
    (hE : E.Countable) : HasGammaPart U E := by
  rcases E.eq_empty_or_nonempty with rfl | hne
  · exact ⟨univ, infinite_univ, by simp⟩
  obtain ⟨e, rfl⟩ := hE.exists_eq_range hne
  have hf (n : ℕ) : ∃ᶠ k in atTop, ∀ i ≤ n, e i ∈ U k := by
    obtain ⟨x, hx⟩ := h.exists_least e n
    rw [Nat.frequently_atTop_iff_infinite]
    refine ((h.1 x).sdiff ((finite_Iic n).biUnion fun i hi ↦ hx i hi)).mono ?_
    intro k hk i hi
    by_contra hn
    exact hk.2 (mem_iUnion₂.mpr ⟨i, hi, hk.1, hn⟩)
  obtain ⟨φ, hφ, hm⟩ := extraction_forall_of_frequently hf
  refine ⟨range φ, infinite_range_of_injective hφ.injective, ?_⟩
  rintro _ ⟨j, rfl⟩
  refine ((finite_Iio j).image φ).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact mem_image_of_mem φ (lt_of_not_ge fun hj ↦ hn (hm n j hj))

/-- If a τ-family has no γ-part, every countable set of points has a common lower bound. -/
theorem IsTauFamily.exists_lower {U : ℕ → Set X} (h : IsTauFamily U)
    (hn : ¬HasGammaPart U univ) {E : Set X} (hE : E.Countable) :
    ∃ z, ∀ e ∈ E, {i | z ∈ U i ∧ e ∉ U i}.Finite := by
  by_contra! hc
  refine hn (IsCoinitial.gammaPart (fun x ↦ ?_) (h.gammaPart_countable hE))
  obtain ⟨e, he, hi⟩ := hc x
  exact ⟨e, he, (h.2 x e).resolve_left hi⟩

/-- Below a point `z`, the index sets of all points stay infinite. -/
theorem IsTauFamily.inter_infinite {U : ι → Set X} (h : IsTauFamily U) (x z : X) :
    {i | z ∈ U i ∧ x ∈ U i}.Infinite := by
  rcases h.2 z x with hs | hs
  · refine ((h.1 z).sdiff hs).mono ?_
    exact fun i hi ↦ ⟨hi.1, by_contra fun hx ↦ hi.2 ⟨hi.1, hx⟩⟩
  · refine ((h.1 x).sdiff hs).mono ?_
    exact fun i hi ↦ ⟨by_contra fun hx ↦ hi.2 ⟨hi.1, hx⟩, hi.1⟩

/-- If a τ-family has no γ-part, a countable union of sets that are not coinitial is not
coinitial. -/
theorem IsTauFamily.not_coinitial_iUnion [Countable κ] {U : ℕ → Set X} (h : IsTauFamily U)
    (hn : ¬HasGammaPart U univ) {Y : κ → Set X} (hY : ∀ k, ¬IsCoinitial U (Y k)) :
    ¬IsCoinitial U (⋃ k, Y k) := by
  simp only [IsCoinitial, not_forall, not_exists, not_and] at hY
  choose x hx using hY
  obtain ⟨z, hz⟩ := h.exists_lower hn (countable_range x)
  intro hc
  obtain ⟨y, hy, hyz⟩ := hc z
  obtain ⟨k, hk⟩ := mem_iUnion.mp hy
  exact hx k y hk (finite_trans hyz (hz _ (mem_range_self k)))

/-- In a second countable Hausdorff space a τ-family without a γ-part has two disjoint open
coinitial sets of points. -/
theorem IsTauFamily.exists_disjoint_coinitial [TopologicalSpace X] [T2Space X]
    [SecondCountableTopology X] {U : ℕ → Set X} (h : IsTauFamily U)
    (hn : ¬HasGammaPart U univ) :
    ∃ C D : Set X, IsOpen C ∧ IsOpen D ∧ Disjoint C D ∧ IsCoinitial U C ∧ IsCoinitial U D := by
  let S : Set (Set X) := {O | IsOpen O ∧ ¬IsCoinitial U O}
  obtain ⟨T, hT, hTS, hTU⟩ := TopologicalSpace.isOpen_sUnion_countable S fun O hO ↦ hO.1
  have : Countable T := hT.to_subtype
  have hG : ¬IsCoinitial U (⋃₀ S) := by
    rw [← hTU, sUnion_eq_iUnion]
    exact h.not_coinitial_iUnion hn fun O ↦ (hTS O.property).2
  have hsing (x : X) : ¬IsCoinitial U {x} := fun hx ↦
    hn (hx.gammaPart (h.gammaPart_countable (countable_singleton x)))
  have htwo : ¬(⋃₀ S)ᶜ.Subsingleton := by
    intro hs
    have hcount : ¬IsCoinitial U (⋃ b : Bool, bif b then ⋃₀ S else (⋃₀ S)ᶜ) := by
      refine h.not_coinitial_iUnion hn fun b ↦ ?_
      cases b with
      | true => exact hG
      | false =>
        rcases hs.eq_empty_or_singleton with he | ⟨x, hx⟩
        · intro hc
          obtain ⟨y, hy, -⟩ := hc (Classical.choice (by
            by_contra hne
            rw [not_nonempty_iff] at hne
            exact hn ⟨univ, infinite_univ, fun y ↦ (hne.false y).elim⟩))
          simp only [Bool.cond_false, he] at hy
          exact hy
        · simpa only [Bool.cond_false, hx] using hsing x
    refine hcount fun x ↦ ⟨x, mem_iUnion.mpr ?_, by simp⟩
    by_cases hx : x ∈ ⋃₀ S
    · exact ⟨true, hx⟩
    · exact ⟨false, hx⟩
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp htwo
  obtain ⟨C, D, hC, hD, hxC, hyD, hCD⟩ := t2_separation hxy
  refine ⟨C, D, hC, hD, hCD, ?_, ?_⟩
  · exact by_contra fun hc ↦ hx (mem_sUnion.mpr ⟨C, ⟨hC, hc⟩, hxC⟩)
  · exact by_contra fun hc ↦ hy (mem_sUnion.mpr ⟨D, ⟨hD, hc⟩, hyD⟩)

/-- Two subfamilies of a τ-family, the terms of one containing `C` and those of the other
containing `D`: one of them eventually covers the points of the opposite set. -/
theorem separation {V : ι → Set X} {W : κ → Set X} (h : IsTauFamily (Sum.elim V W))
    {C D : Set X} (hC : ∀ i, C ⊆ V i) (hD : ∀ k, D ⊆ W k) :
    (∀ y ∈ D, {i | y ∉ V i}.Finite) ∨ ∀ x ∈ C, {k | x ∉ W k}.Finite := by
  by_contra! hc
  obtain ⟨⟨y, hy, hyi⟩, x, hx, hxi⟩ := hc
  rcases h.2 x y with hf | hf
  · refine hyi ((hf.preimage Sum.inl_injective.injOn).subset fun i hi ↦ ?_)
    exact ⟨hC i hx, hi⟩
  · refine hxi ((hf.preimage Sum.inr_injective.injOn).subset fun i hi ↦ ?_)
    exact ⟨hD i hy, hi⟩

/-! ### Covers and families -/

/-- With finite fibres, the range of a family contains a set of members infinitely often exactly
when the family does. -/
theorem infinite_range_iff {V : ι → Set X} (hV : ∀ E, {i | V i = E}.Finite) (p : Set X → Prop) :
    {u ∈ range V | p u}.Infinite ↔ {i | p (V i)}.Infinite := by
  rw [← not_iff_not, not_infinite, not_infinite]
  constructor
  · intro h
    refine (h.preimage' (f := V) fun b _ ↦ hV b).subset fun i hi ↦ ?_
    exact ⟨mem_range_self i, hi⟩
  · intro h
    refine (h.image V).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact mem_image_of_mem V hi

/-- With finite fibres, a family is a τ-family exactly when its range is a τ-cover. -/
theorem isTauFamily_of_range [TopologicalSpace X] {V : ι → Set X}
    (hV : ∀ E, {i | V i = E}.Finite) (h : range V ∈ tauCovers X) : IsTauFamily V := by
  refine ⟨fun x ↦ (infinite_range_iff hV _).mp (h.2.1 x), fun x y ↦ ?_⟩
  have hh := h.2.2 x y
  rw [← not_infinite, ← not_infinite, infinite_range_iff hV (fun u ↦ x ∈ u ∧ y ∉ u),
    infinite_range_iff hV (fun u ↦ y ∈ u ∧ x ∉ u), not_infinite, not_infinite] at hh
  exact hh

theorem range_mem_tauCovers [TopologicalSpace X] [Nonempty X] {V : ι → Set X}
    (hV : ∀ E, {i | V i = E}.Finite) (ho : ∀ i, IsOpen (V i)) (hne : ∀ i, V i ≠ univ)
    (h : IsTauFamily V) : range V ∈ tauCovers X := by
  have hi (x : X) : {u ∈ range V | x ∈ u}.Infinite := (infinite_range_iff hV _).mpr (h.1 x)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  refine ⟨⟨⟨(hi x₀).nonempty.imp fun _ hu ↦ hu.1, fun x ↦ ?_, ?_⟩, ?_⟩, hi, fun x y ↦ ?_⟩
  · exact (hi x).nonempty
  · rintro ⟨i, hi⟩
    exact hne i hi
  · rintro _ ⟨i, rfl⟩
    exact ho i
  · rw [← not_infinite, ← not_infinite, infinite_range_iff hV (fun u ↦ x ∈ u ∧ y ∉ u),
      infinite_range_iff hV (fun u ↦ y ∈ u ∧ x ∉ u), not_infinite, not_infinite]
    exact h.2 x y

/-- Finite deletions preserve τ-covers. -/
theorem tauCovers_sdiff [TopologicalSpace X] {U D : Set (Set X)} (hU : U ∈ tauCovers X)
    (hD : D.Finite) : U \ D ∈ tauCovers X := by
  have h := largeCovers_sdiff (X := X) (U := U) ⟨hU.1, hU.2.1⟩ hD
  refine ⟨h.1, h.2, fun x y ↦ (hU.2.2 x y).imp ?_ ?_⟩ <;>
    exact fun hf ↦ hf.subset fun u hu ↦ ⟨hu.1.1, hu.2⟩

/-- A large subfamily of a τ-cover is a τ-cover. -/
theorem tauCovers_of_subset [TopologicalSpace X] {U V : Set (Set X)} (hU : U ∈ tauCovers X)
    (hVU : V ⊆ U) (hV : V ∈ largeCovers X) : V ∈ tauCovers X :=
  ⟨hV.1, hV.2, fun x y ↦ (hU.2.2 x y).imp (fun h ↦ h.subset fun _ hu ↦ ⟨hVU hu.1, hu.2⟩)
    fun h ↦ h.subset fun _ hu ↦ ⟨hVU hu.1, hu.2⟩⟩

/-- Every τ-cover of a Lindelöf space contains a countable τ-cover. -/
theorem tauCovers_countable [TopologicalSpace X] [LindelofSpace X] {U : Set (Set X)}
    (hU : U ∈ tauCovers X) : ∃ V ⊆ U, V ∈ tauCovers X ∧ V.Countable := by
  obtain ⟨V, hVU, hV, hc⟩ := largeCovers_countable (X := X) (U := U) ⟨hU.1, hU.2.1⟩
  exact ⟨V, hVU, tauCovers_of_subset hU hVU hV, hc⟩

/-- Finite deletions preserve ω-covers. -/
theorem omegaCovers_sdiff [TopologicalSpace X] {U D : Set (Set X)} (hU : U ∈ omegaCovers X)
    (hD : D.Finite) : U \ D ∈ omegaCovers X :=
  mem_omegaCovers_of_forall_finset_subset (fun u hu ↦ hU.1.isOpen u hu.1)
    (fun h ↦ hU.1.not_univ h.1) fun F ↦ hU.2.finite_subset_avoid F hD

/-- Finite deletions preserve γ-covers. -/
theorem gammaCovers_sdiff [TopologicalSpace X] {U D : Set (Set X)} (hU : U ∈ gammaCovers X)
    (hD : D.Finite) : U \ D ∈ gammaCovers X := by
  have h := omegaCovers_sdiff (gammaCovers_subset_omegaCovers hU) hD
  exact ⟨h.1, h.1.toIsCover, hU.2.infinite.sdiff hD, fun x ↦
    (hU.2.finite_missing x).subset fun u hu ↦ ⟨hu.1.1, hu.2⟩⟩

/-- A single selection from countable covers can be made so that each set is selected only
finitely often. -/
theorem exists_selection_finite_fibres [Countable ι] [Infinite ι] {A B : Set (Set (Set X))}
    (h : SelectionS1 A B) (hA : ∀ U ∈ A, ∀ D : Set (Set X), D.Finite → U \ D ∈ A)
    {U : ι → Set (Set X)} (hU : ∀ i, U i ∈ A) (hc : ∀ i, (U i).Countable) :
    ∃ V : ι → Set X, (∀ i, V i ∈ U i) ∧ range V ∈ B ∧ ∀ E, {i | V i = E}.Finite := by
  obtain ⟨e⟩ : Nonempty (ι ≃ ℕ) := nonempty_equiv_of_countable
  obtain ⟨D, hD, hD'⟩ := trim_countable (U := fun n ↦ U (e.symm n)) fun n ↦ hc _
  obtain ⟨W, hW, hWB⟩ := h (fun n ↦ U (e.symm n) \ D n) fun n ↦ hA _ (hU _) _ (hD n)
  refine ⟨fun i ↦ W (e i), fun i ↦ ?_, ?_, fun E ↦ ?_⟩
  · simpa using (hW (e i)).1
  · rwa [show range (fun i ↦ W (e i)) = range W from e.surjective.range_comp W]
  · have hf : {n | ¬E ∉ U (e.symm n) \ D n}.Finite := by
      have := hD' E
      rwa [← Nat.cofinite_eq_atTop] at this
    refine (hf.preimage e.injective.injOn).subset fun i hi ↦ ?_
    rw [mem_ofPred_eq] at hi
    simp only [mem_preimage, mem_ofPred_eq, not_not]
    exact hi ▸ hW (e i)

end TopologyByExample.OpenProblems.Resolved.TauSelections
