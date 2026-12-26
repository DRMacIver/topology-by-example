/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Mixed
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Hull

/-!
# Separating finitely many perfect trees

In any finite tuple we can restrict the coordinates to cylinders so there is a single
finite level beyond which no two coordinates have a common node. This takes care of
all repetitions of a new tree in a mixed tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J S T R U t s n : ZFSet.{u}} {m : ℕ}

/-- Restricting both trees preserves separation. -/
theorem Apart.sub (h : Apart n S T) (hr : R ⊆ S) (hu : U ⊆ T) : Apart n R U :=
  fun _ hx hy ↦ h _ (hr hx) (hu hy)

omit [TransitiveModel V] in
/-- Every natural number occurs as the length of a node of a perfect tree. -/
theorem node_length (ht : IsSacksTree V T) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ T, dom t = n := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  let w : Fin k → Bool := fun _ ↦ false
  have hu := sacksBranch_mem ht k w
  have hb := branch_length ht w
  exact ⟨_, ht.prefix_mem hu (restrict_mem_finSeqs (ht.subset_finSeqs hu) hb hn)
    ZFSet.sep_subset, dom_restrict_of_subset hb⟩

omit [TransitiveModel V] in
private theorem apart_cones (hS : IsSacksTree V S) (hT : IsSacksTree V T)
    (hs : s ∈ S) (ht : t ∈ T) (he : dom s = dom t) (hne : s ≠ t) :
    Apart (dom s) (sacksSubtree S s) (sacksSubtree T t) := by
  have hs' := hS.subset_finSeqs hs
  have ht' := hT.subset_finSeqs ht
  have hst : ¬ s ⊆ t := fun h ↦ hne (finSeqs_eq_of_subset_dom_eq hs' ht' h he)
  have hts : ¬ t ⊆ s := fun h ↦ hne (finSeqs_eq_of_subset_dom_eq ht' hs' h he.symm).symm
  intro x hxs hxt
  obtain ⟨hx, hc⟩ := ZFSet.mem_sep.mp hxs
  have hxt := (ZFSet.mem_sep.mp hxt).2
  have hnot : ¬ s ⊆ x := by
    intro h
    rcases hxt with h' | h'
    · exact hst fun _ hz ↦ h' (h hz)
    exact (finSeqs_prefix_linear hs' ht' (hS.subset_finSeqs hx) h h').elim hst hts
  exact (exists_snoc_subset_of_ssubset (hS.subset_finSeqs hx) hs'
    (hc.resolve_right hnot) (fun e ↦ hnot (e ▸ fun _ h ↦ h))).1

/-- A pair of trees can be separated by restricting to two cylinders of equal length. -/
theorem Forest.separate (hJ : Forest V J) (hs : S ∈ J) (ht : T ∈ J) :
    ∃ R ∈ J, ∃ U ∈ J, R ⊆ S ∧ U ⊆ T ∧ ∃ k : ℕ, Apart (zfNat k) R U := by
  have hS := hJ.tree hs
  have hT := hJ.tree ht
  obtain ⟨u, hu, -, h₀, h₁⟩ := hS.exists_split hS.2.2.1
  have hd := finSeqs_dom_mem_omega (hS.subset_finSeqs h₀)
  obtain ⟨t, htv, he⟩ := node_length hT hd
  have hx : ∃ s ∈ S, dom s = dom t ∧ s ≠ t := by
    by_cases h : snoc u ∅ = t
    · refine ⟨_, h₁, ?_, fun he' ↦ ?_⟩
      · rw [he, dom_snoc (hS.subset_finSeqs hu) (zfNat_mem_omega 1),
          dom_snoc (hS.subset_finSeqs hu) ZFSet.omega_zero]
      exact empty_ne_zfNat_one (snoc_inj (hS.subset_finSeqs hu) ZFSet.omega_zero
        (zfNat_mem_omega 1) (h.trans he'.symm))
    exact ⟨_, h₀, he.symm, h⟩
  obtain ⟨s, hsv, hs', hne⟩ := hx
  obtain ⟨k, hk⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hS.subset_finSeqs hsv))
  exact ⟨_, hJ.cone _ hs _ hsv, _, hJ.cone _ ht _ htv, laverSubtree_subset _ _,
    laverSubtree_subset _ _, k, hk ▸ apart_cones hS hT hsv htv hs' hne⟩

private theorem separate_pairs (hJ : Forest V J) {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ J)
    {H : Set (Fin m × Fin m)} (hH : H.Finite) (hne : ∀ a ∈ H, a.1 ≠ a.2) :
    ∃ g : Fin m → ZFSet.{u}, (∀ i, g i ∈ J) ∧ (∀ i, g i ⊆ f i) ∧
      ∃ k : ℕ, ∀ a ∈ H, Apart (zfNat k) (g a.1) (g a.2) := by
  induction H, hH using Set.Finite.induction_on with
  | empty => exact ⟨f, hf, fun _ _ h ↦ h, 0, fun _ h ↦ h.elim⟩
  | @insert a H _ _ ih =>
    obtain ⟨g, hg, hgf, k, h⟩ := ih fun b hb ↦ hne b (Set.mem_insert_of_mem _ hb)
    obtain ⟨R, hr, U, hu, hs, ht, l, hl⟩ := hJ.separate (hg a.1) (hg a.2)
    let z (i : Fin m) := if i = a.1 then R else if i = a.2 then U else g i
    have h' (i) : z i ∈ J ∧ z i ⊆ g i := by
      unfold z
      split
      next he => exact he.symm ▸ And.intro hr hs
      split
      next he => exact he.symm ▸ And.intro hu ht
      exact ⟨hg i, fun _ h ↦ h⟩
    refine ⟨z, fun i ↦ (h' i).1, fun i _ hx ↦ hgf i ((h' i).2 hx), max k l,
      fun b hb ↦ ?_⟩
    rcases hb with rfl | hb
    · have ha := hne _ (Set.mem_insert _ _)
      simpa only [z, ite_true, ite_eq_right (Ne.symm ha)] using
        hl.mono (zfNat_subset_iff.mpr (le_max_right k l))
    exact ((h _ hb).sub (h' _).2 (h' _).2).mono (zfNat_subset_iff.mpr (le_max_left k l))

/-- A finite tuple can be refined inside the forest so that all its entries separate
at a common finite level. -/
theorem Forest.separate_tuple (hJ : Forest V J) {p : ZFSet.{u}}
    (hp : ZFSet.IsFunc (zfNat m) J p) :
    ∃ q, ZFSet.IsFunc (zfNat m) J q ∧ Below (zfNat m) q p ∧
      ∃ n ∈ ZFSet.omega.{u}, ∀ i ∈ zfNat.{u} m, ∀ j ∈ zfNat.{u} m,
        i ≠ j → Apart n (apply q i) (apply q j) := by
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  let H : Set (Fin m × Fin m) := {a | a.1 ≠ a.2}
  obtain ⟨g, hg, hgf, k, h⟩ := separate_pairs hJ hf (Set.toFinite H) fun _ h ↦ h
  refine ⟨_, tuple_func hg, tuple_below.mpr hgf, _, zfNat_mem_omega k, fun i hi j hj hne ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  obtain ⟨j, rfl⟩ := index_cases hj
  rw [tuple_apply, tuple_apply]
  exact h (i, j) (show i ≠ j from fun e ↦ hne (e ▸ rfl))

end TopologyByExample.Forcing.CaptureVertices
