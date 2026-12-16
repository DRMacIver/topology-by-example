/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Locally relatively compact Lindelöf spaces are strongly paracompact

A locally relatively compact Lindelöf space is exhausted by an increasing sequence of open sets
whose closures are compact and lie in the next open set. The shells between consecutive stages
give a star-finite open refinement of any open cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatJ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a locally relatively compact space, every compact set lies in an open set with compact
closure. -/
theorem exists_open_compact_closure [LocallyRelativelyCompactSpace X] {K : Set X}
    (hK : IsCompact K) : ∃ G : Set X, IsOpen G ∧ K ⊆ G ∧ IsCompact (closure G) := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ (hUo x).mem_nhds (hxU x)
  refine ⟨⋃ x ∈ t, U x, isOpen_biUnion fun x _ ↦ hUo x, ht, ?_⟩
  refine IsCompact.of_isClosed_subset (t.finite_toSet.isCompact_biUnion fun x _ ↦ hUc x)
    isClosed_closure ?_
  exact closure_minimal (iUnion₂_mono fun x _ ↦ subset_closure)
    (t.finite_toSet.isClosed_biUnion fun x _ ↦ isClosed_closure)

/-- A locally relatively compact Lindelöf space is an increasing union of open sets, each with
compact closure contained in the next. -/
theorem exists_exhaustion [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    ∃ H : ℕ → Set X, H 0 = ∅ ∧ (∀ n, IsOpen (H n)) ∧ (∀ n, IsCompact (closure (H n))) ∧
      (∀ n, closure (H n) ⊆ H (n + 1)) ∧ ⋃ n, H n = univ := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
    (fun x : X ↦ U x) hUo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  obtain ⟨f, hf⟩ := ((hr.image some).insert (none : Option X)).exists_eq_range
    (insert_nonempty _ _)
  let W : ℕ → Set X := fun n ↦ (f n).elim ∅ U
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUo]
  have hWc : ∀ n, IsCompact (closure (W n)) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUc]
  have hWcov : ⋃ n, W n = univ := by
    refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    have : some y ∈ range f := hf ▸ mem_insert_of_mem _ (mem_image_of_mem _ hy)
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, by simpa [W, hn] using hxy⟩
  choose step hstepo hstepK hstepc using fun K : {K : Set X // IsCompact K} ↦
    exists_open_compact_closure K.property
  let H : ℕ → {G : Set X // IsOpen G ∧ IsCompact (closure G)} := fun n ↦
    Nat.rec ⟨∅, isOpen_empty, by simp⟩ (fun n G ↦
      ⟨step ⟨closure G.val ∪ closure (W n), G.property.2.union (hWc n)⟩,
        hstepo _, hstepc _⟩) n
  refine ⟨fun n ↦ (H n).val, rfl, fun n ↦ (H n).property.1, fun n ↦ (H n).property.2,
    fun n ↦ ?_, ?_⟩
  · exact (subset_union_left.trans (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))
  · refine univ_subset_iff.mp fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hWcov ▸ hx)
    exact mem_iUnion.mpr ⟨n + 1, (subset_closure.trans (subset_union_right.trans
      (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))) hn⟩

/-- A locally relatively compact Lindelöf space is strongly paracompact: the shells between
consecutive stages of an exhaustion by relatively compact open sets are compact, and each lies in
an open shell meeting only boundedly many others. -/
theorem stronglyParacompact_of_lindelof_lrc [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    StronglyParacompactSpace X := by
  classical
  obtain ⟨H, h0, ho, hc, hcl, hU⟩ := exists_exhaustion (X := X)
  have hmono : Monotone H := monotone_nat_of_le_succ fun n ↦ subset_closure.trans (hcl n)
  constructor
  intro U hUo hUc
  let A : ℕ → Set X := fun n ↦ closure (H (n + 1)) \ H n
  let O : ℕ → Set X := fun n ↦ H (n + 2) \ closure (H (n - 1))
  have hAc : ∀ n, IsCompact (A n) := fun n ↦ (hc (n + 1)).diff (ho n)
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ (ho _).sdiff isClosed_closure
  have hAO : ∀ n, A n ⊆ O n := by
    intro n x ⟨hx1, hx2⟩
    refine ⟨hcl (n + 1) hx1, fun hx ↦ hx2 ?_⟩
    rcases n with _ | n
    · rw [show (0 : ℕ) - 1 = 0 from rfl, h0, closure_empty] at hx
      exact hx.elim
    · exact hcl n hx
  have hAcov : ∀ x, ∃ n, x ∈ A n := by
    intro x
    have hex : ∃ k, x ∈ H k := mem_iUnion.mp (hU ▸ mem_univ x)
    have hm : x ∈ H (Nat.find hex) := Nat.find_spec hex
    have hm0 : Nat.find hex ≠ 0 := fun h ↦ by rw [h, h0] at hm; exact hm
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hm0
    refine ⟨n, subset_closure ?_, Nat.find_min hex (by omega)⟩
    rw [hn] at hm
    exact hm
  have hsub : ∀ n, ∃ F : Finset ↥U, A n ⊆ ⋃ i ∈ F, (i.val ∩ O n) := fun n ↦
    (hAc n).elim_finite_subcover (fun i : ↥U ↦ i.val ∩ O n)
      (fun i ↦ (hUo _ i.property).inter (hOo n))
      (fun x hx ↦ by
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUc.ge (mem_univ x))
        exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu, hAO n hx⟩)
  choose F hF using hsub
  let V : Set (Set X) := {v | ∃ n, ∃ i ∈ F n, v = i.val ∩ O n}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun t ht ↦ ?_⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact (hUo _ i.property).inter (hOo n)
  · refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨n, hn⟩ := hAcov x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF n hn)
    exact mem_sUnion.mpr ⟨_, ⟨n, i, hi, rfl⟩, hxi⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact ⟨i.val, i.property, inter_subset_left⟩
  · obtain ⟨n, i, hi, rfl⟩ := ht
    refine (Set.Finite.biUnion (Finset.range (n + 3)).finite_toSet fun m _ ↦
      (F m).finite_toSet.image fun j : ↥U ↦ j.val ∩ O m).subset ?_
    rintro v ⟨⟨m, j, hj, rfl⟩, y, ⟨-, hym⟩, ⟨-, hyn⟩⟩
    refine mem_iUnion₂.mpr ⟨m, ?_, mem_image_of_mem _ hj⟩
    by_contra hm
    have h3 : n + 2 ≤ m - 1 := by simp at hm; omega
    exact hym.2 (subset_closure (hmono h3 hyn.1))

end TopologyByExample.SatJ
