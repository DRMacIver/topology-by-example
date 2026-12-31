/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraceSelection
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# The P-ideal dichotomy for compact-finite sets

Compact coherence turns compact-finite sets into locally finite sets,
even without separation. Lindelöfness then makes them countable.
When they form a P-ideal the dichotomy gives a relatively compact exhaustion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

/-- Countable directedness modulo finite sets. -/
@[expose] def DirectedModFinite {X : Type*} (I : Set (Set X)) : Prop :=
  ∀ D : ℕ → Set X, (∀ n, D n ∈ I) → ∃ B ∈ I, ∀ n, (D n \ B).Finite

/-- The P-ideal dichotomy on the set X, as an explicit hypothesis. -/
@[expose] def PIdealDichotomy (X : Type*) : Prop :=
  ∀ I : Set (Set X), (∀ D : Set X, D.Finite → D ∈ I) →
    (∀ D ∈ I, D.Countable) → (∀ A B : Set X, A ⊆ B → B ∈ I → A ∈ I) →
    (∀ A ∈ I, ∀ B ∈ I, A ∪ B ∈ I) → DirectedModFinite I →
    (∃ Y : Set X, ¬ Y.Countable ∧ ∀ A ⊆ Y, A.Countable → A ∈ I) ∨
    (∃ C : ℕ → Set X, (⋃ n, C n) = univ ∧ ∀ n, ∀ A ∈ I, (C n ∩ A).Finite)

/-- The ideal of subsets meeting each compact set in a finite set. -/
@[expose] def compactFinite (X : Type*) [TopologicalSpace X] : Set (Set X) :=
  {D | ∀ K : Set X, IsCompact K → (D ∩ K).Finite}

namespace compactFinite

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- Every subset meeting each compact set finitely is locally finite. -/
@[expose] def LocalFiniteness (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ D ∈ compactFinite Y, ∀ x : Y, ∃ U : Set Y, IsOpen U ∧ x ∈ U ∧ (D ∩ U).Finite

/-- In a compactly coherent space, a compact-finite set is locally finite. -/
theorem locally_finite [CompactlyCoherentSpace X] (h : D ∈ compactFinite X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (D ∩ U).Finite := by
  let E := D \ saturation {x}
  let F := ⋃ d ∈ E, closure ({d} : Set X)
  have hf : IsClosed F := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
    have he : (Subtype.val : K → X) ⁻¹' F =
        Subtype.val ⁻¹' (⋃ d ∈ E ∩ saturation K, closure ({d} : Set X)) := by
      ext y
      constructor
      · intro hy
        obtain ⟨d, hd, hc⟩ := mem_iUnion₂.mp (show y.val ∈ F from hy)
        exact mem_iUnion₂.mpr ⟨d, ⟨hd, mem_saturation_iff.mpr ⟨y, y.property, hc⟩⟩, hc⟩
      intro hy
      obtain ⟨d, hd, hc⟩ := mem_iUnion₂.mp
        (show y.val ∈ ⋃ d ∈ E ∩ saturation K, closure ({d} : Set X) from hy)
      exact mem_iUnion₂.mpr ⟨d, hd.1, hc⟩
    rw [he]
    have ht : (E ∩ saturation K).Finite :=
      (h _ (IsCompact.saturation hk)).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩
    exact (ht.isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage continuous_subtypeVal
  refine ⟨Fᶜ, hf.isOpen_compl, ?_, (h _ (IsCompact.saturation (isCompact_singleton
    (x := x)))).subset ?_⟩
  · intro hx
    obtain ⟨d, hd, hc⟩ := mem_iUnion₂.mp (show x ∈ F from hx)
    exact hd.2 (mem_saturation_iff.mpr ⟨x, rfl, hc⟩)
  intro d hd
  refine ⟨hd.1, ?_⟩
  by_contra hn
  exact hd.2 (mem_iUnion₂.mpr ⟨d, ⟨hd.1, hn⟩, subset_closure rfl⟩)

/-- Compact coherence gives local finiteness of all compact-finite sets. -/
theorem of_compactlyCoherent [CompactlyCoherentSpace X] : LocalFiniteness X :=
  fun _ ↦ locally_finite

/-- Local finiteness gives countability in a Lindelöf space. -/
theorem LocalFiniteness.countable [LindelofSpace X] (hl : LocalFiniteness X)
    (h : D ∈ compactFinite X) : D.Countable := by
  choose U ho hx hf using hl _ h
  obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  refine (hs.biUnion (fun i _ ↦ (hf i).countable)).mono ?_
  intro x hd
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hc (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hd, hu⟩

/-- Every compact-finite set in a compactly coherent Lindelöf space is countable. -/
theorem countable [CompactlyCoherentSpace X] [LindelofSpace X] (h : D ∈ compactFinite X) :
    D.Countable :=
  of_compactlyCoherent.countable h

/-- Orthogonality to all compact-finite sets implies relative compactness
in a Lindelöf space. -/
theorem wayBelow [LindelofSpace X] {B : Set X}
    (h : ∀ A ∈ compactFinite X, (B ∩ A).Finite) : WayBelowOpen B univ := by
  classical
  refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, Subset.rfl, finite_empty, (subset_univ _).trans hc⟩
  have : Nonempty U := hne.to_subtype
  obtain ⟨a, ha⟩ := isLindelof_univ.indexed_countable_subcover
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by
      intro x hx
      obtain ⟨V, hv, hV⟩ := mem_sUnion.mp (hc hx)
      exact mem_iUnion.mpr ⟨⟨V, hv⟩, hV⟩)
  let V (i) := (a i).val
  by_contra hn
  have miss (n : ℕ) : ∃ x ∈ B, ∀ i ≤ n, x ∉ V i := by
    have hm : ¬ B ⊆ ⋃₀ (V '' Iic n) :=
      fun hsub ↦ hn ⟨_, image_subset_iff.mpr (fun i _ ↦ (a i).property),
        (finite_Iic n).image V, hsub⟩
    obtain ⟨x, hx, hx'⟩ := not_subset.mp hm
    exact ⟨x, hx, fun i hi hi' ↦ hx' ⟨_, mem_image_of_mem _ hi, hi'⟩⟩
  choose f hf hmiss using miss
  have finite (K : Set X) (hk : IsCompact K) : {i | f i ∈ K}.Finite := by
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover V (fun i ↦ ho _ (a i).property)
      ((subset_univ _).trans ha)
    obtain ⟨m, hm⟩ := t.finite_toSet.bddAbove
    refine (finite_Iio m).subset fun n hn' ↦ ?_
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (ht hn')
    exact lt_of_not_ge fun hmn ↦ hmiss n i ((hm hi).trans hmn) hi'
  have hd : range f ∈ compactFinite X := by
    intro K hk
    refine ((finite K hk).image f).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hx⟩
    exact ⟨n, hx, rfl⟩
  have hr : (range f).Finite := (h _ hd).subset fun x hx ↦ ⟨range_subset_iff.mpr hf hx, hx⟩
  exact infinite_univ (α := ℕ) ((finite _ hr.isCompact).subset fun i _ ↦ mem_range_self i)

/-- With local finiteness, the P-ideal dichotomy applied to compact-finite
sets gives a relatively compact exhaustion. -/
theorem LocalFiniteness.sigmaRelative [LindelofSpace X] (hl : LocalFiniteness X)
    (pid : PIdealDichotomy X) (hp : DirectedModFinite (compactFinite X)) :
    SigmaRelative X := by
  have hsub (A B : Set X) (hs : A ⊆ B) (hb : B ∈ compactFinite X) :
      A ∈ compactFinite X :=
    fun K hk ↦ (hb K hk).subset (inter_subset_inter_left K hs)
  have hu (A) (ha : A ∈ compactFinite X) (B) (hb : B ∈ compactFinite X) :
      A ∪ B ∈ compactFinite X := by
    intro K hk
    rw [union_inter_distrib_right]
    exact (ha K hk).union (hb K hk)
  rcases pid _ (fun _ hf _ _ ↦ hf.inter_of_left _) (fun _ ↦ hl.countable) hsub hu hp with
    ⟨Y, hy, hY⟩ | ⟨C, hc, hC⟩
  · exfalso
    apply hy
    apply hl.countable
    intro K hk
    by_contra hin
    obtain ⟨T, ht, hct, hti⟩ := Set.Infinite.exists_subset_countable_infinite hin
    exact hti ((hY T (ht.trans inter_subset_left) hct K hk).subset fun _ h ↦ ⟨h, (ht h).2⟩)
  refine ⟨C, hc, fun n U hU ↦ (wayBelow (hC n)).2 U hU.2.1 ?_⟩
  intro x _
  obtain ⟨V, hv, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨V, hv, hx rfl⟩

/-- Under the P-ideal dichotomy, directedness modulo finite of compact-finite
sets suffices for a relatively compact exhaustion. -/
theorem sigmaRelative [CompactlyCoherentSpace X] [LindelofSpace X]
    (pid : PIdealDichotomy X) (hp : DirectedModFinite (compactFinite X)) :
    SigmaRelative X :=
  of_compactlyCoherent.sigmaRelative pid hp

end compactFinite

end TopologyByExample.CoverGames
