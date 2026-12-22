/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
public import TopologyByExample.Theorems.ArtinianProductCovers
import Mathlib.Tactic.TypeStar

/-!
# Dimension and finite chain attachments

When the marked point closures are disjoint and ultraconnected, a
shrinking on the original space can be thinned further so just one
member covers each marked point. One extra member then suffices on
each attached chain, independently of the length of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

/-- A dimension bound on the attachment restricts to the original space. -/
theorem dimension_restrict {d : ℕ} (h : CoveringDimLe (ChainAttachment a m) d) :
    CoveringDimLe X d := by
  intro k U ho hc
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ project ⁻¹' U l)
    (fun l ↦ (ho l).preimage continuous_project)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun l ↦ old ⁻¹' V l, fun l ↦ (hv l).preimage old_closed.continuous,
    fun l _ ht ↦ hs l ht, ?_, fun x ↦ hb (old x)⟩
  rw [← preimage_iUnion, hu, preimage_univ]

/-- When every point of each chain specialises to the mark, all covering
dimension bounds are preserved. -/
theorem dimension_iff {d : ℕ} (hm : m = ⊤) :
    CoveringDimLe (ChainAttachment a m) d ↔ CoveringDimLe X d := by
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun l ↦ project ⁻¹' V l, fun l ↦ (hv l).preimage continuous_project, ?_,
    by rw [← preimage_iUnion, hu, preimage_univ], fun z ↦ hb (project z)⟩
  rintro l (x | ⟨i, j⟩) hz
  · exact hs _ hz
  exact (below (a := a) i (show j ≤ m by rw [hm]; exact le_top)).mem_open (ho l) (hs l hz)

private def extend (V : Set X) (p : ι → Prop) : Set (ChainAttachment a m) := {z | match z with
  | old x => x ∈ V
  | arm i j => (j ≤ m ∧ a i ∈ V) ∨ p i}

private theorem open_extend {V : Set X} (ho : IsOpen V) (p : ι → Prop) :
    IsOpen (extend V p : Set (ChainAttachment a m)) := by
  refine ⟨ho, ?_, fun _ h ↦ Or.inl ⟨le_rfl, h⟩⟩
  rintro i j k h (⟨hk, ha⟩ | hp)
  · exact Or.inl ⟨h.trans hk, ha⟩
  exact Or.inr hp

private theorem refine_marks [Finite ι]
    (hd : Pairwise fun i j ↦ Disjoint (closure {a i}) (closure {a j}))
    (ht : ∀ i, UltraconnectedSpace (closure {a i}))
    {k : ℕ} (V : Fin k → Set X) (ho : ∀ l, IsOpen (V l)) (hc : ⋃ l, V l = univ) :
    ∃ (W : Fin k → Set X) (c : ι → Fin k), (∀ l, IsOpen (W l)) ∧
      (∀ l, W l ⊆ V l) ∧ (⋃ l, W l = univ) ∧ ∀ i l, a i ∈ W l → c i = l := by
  have aux (i) : ∃ l, closure {a i} ⊆ V l := by
    let S := closure {a i}
    have : Nonempty S := ⟨⟨a i, subset_closure (mem_singleton _)⟩⟩
    have : UltraconnectedSpace S := ht i
    obtain ⟨l, hl⟩ := UltraconnectedProduct.one_member
      (fun l ↦ (Subtype.val : S → X) ⁻¹' V l)
      (fun l ↦ (ho l).preimage continuous_subtypeVal)
      (fun x ↦ mem_iUnion.mp (hc.symm ▸ mem_univ x.val) : ∀ x : S, ∃ l, x.val ∈ V l)
    exact ⟨l, fun x hx ↦ hl ⟨x, hx⟩⟩
  choose c hsub using aux
  let W (l) := V l \ ⋃ i ∈ {i | c i ≠ l}, closure {a i}
  refine ⟨W, c, fun l ↦ (ho l).sdiff
    ((toFinite _).isClosed_biUnion fun _ _ ↦ isClosed_closure), fun _ ↦ sdiff_subset, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : ∃ i, x ∈ closure {a i}
    · obtain ⟨i, hi⟩ := hx
      refine ⟨c i, hsub i hi, fun h ↦ ?_⟩
      obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd (show j ≠ i from fun he ↦ hj (congrArg c he))) h' hi
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    refine ⟨l, hl, fun h ↦ ?_⟩
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp h
    exact hx ⟨_, hi⟩
  exact fun i _ h ↦ by_contra fun hn ↦ h.2 (mem_iUnion₂.mpr
    ⟨i, hn, subset_closure (mem_singleton _)⟩)

/-- If the marked points have pairwise disjoint ultraconnected closures,
the attachment preserves every positive upper bound for covering dimension. -/
theorem dimension_iff_of_marks [Finite ι]
    (hd : Pairwise fun i j ↦ Disjoint (closure {a i}) (closure {a j}))
    (ht : ∀ i, UltraconnectedSpace (closure {a i})) {d : ℕ} (hdim : 1 ≤ d) :
    CoveringDimLe (ChainAttachment a m) d ↔ CoveringDimLe X d := by
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨W, c, hw, hsub, hcov, hmark⟩ := refine_marks hd ht V hv hu
  have aux (i : ι) : ∃ l, arm i ⊤ ∈ U l := mem_iUnion.mp (hc.symm ▸ mem_univ (arm i ⊤))
  choose b he using aux
  refine ⟨fun l ↦ extend (W l) (fun i ↦ b i = l), fun l ↦ open_extend (hw l) _, ?_, ?_, ?_⟩
  · rintro l (x | ⟨i, j⟩) hx
    · exact hs l (hsub l hx)
    rcases hx with ⟨hj, ha⟩ | rfl
    · exact (below i hj).mem_open (ho l) (hs l (hsub l ha))
    exact (ho _).2.1 _ _ _ le_top (he i)
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z with
    | old x => change ∃ l, x ∈ W l; exact mem_iUnion.mp (hcov.symm ▸ mem_univ x)
    | arm i j => exact ⟨b i, Or.inr rfl⟩
  rintro (x | ⟨i, j⟩)
  · exact (ncard_le_ncard (fun l hl ↦ hsub l (show x ∈ W l from hl))).trans (hb x)
  refine (ncard_le_ncard (t := ({b i, c i} : Set (Fin k))) ?_).trans ?_
  · rintro l (⟨_, hx⟩ | he)
    · exact Or.inr (hmark _ _ hx).symm
    exact Or.inl he.symm
  exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact Nat.add_le_add_right hdim 1)

end TopologyByExample.ChainAttachment
