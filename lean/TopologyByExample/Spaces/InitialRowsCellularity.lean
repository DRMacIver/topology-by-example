/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Disjoint open families and the category of countable row sets

Finite windows have the same compatibility test as cylinders in the
binary cube. Countably many full rows give a meagre prefix space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] [NoMaxOrder L]
  {D : Set (L → Bool)}

/-- The countable chain condition holds for every dense family of rows. -/
theorem ccc (hd : Dense D) :
    ∀ S : Set (Set (Point D)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S ho hs
  choose p hp using fun U : S ↦ (ho _ U.property).2
  choose F _hf hh using fun U : S ↦ window_mem ((ho _ U.property).1.mem_nhds (hp U))
  let V (U : S) := test (F U) (p U).bit
  have hn (U : S) : (V U).Nonempty := ⟨(p U).bit, fun _ _ ↦ rfl⟩
  have he (U W : S) (z : L → Bool) (hu : z ∈ V U) (hw : z ∈ V W) : U = W := by
    obtain ⟨q, hq⟩ := window_nonempty hd (F U ∪ F W) z
    have hm (T : S) (ht : z ∈ V T) (hf : F T ⊆ F U ∪ F W) : q ∈ T.val :=
      hh T fun i hi ↦ ⟨(hq i (hf hi)).1, (hq i (hf hi)).2.trans (ht i hi)⟩
    by_contra hne
    exact disjoint_left.mp (hs U.property W.property (fun h ↦ hne (Subtype.ext h)))
      (hm _ hu Finset.subset_union_left) (hm _ hw Finset.subset_union_right)
  have hi : Injective V := by
    intro U W h
    obtain ⟨z, hz⟩ := hn U
    exact he U W z hz (h ▸ hz)
  have hc := ccc_pi_of_separable (Y := fun _ : L ↦ Bool) (range V)
    (forall_mem_range.mpr fun U ↦ ⟨test_open _ _, hn U⟩) (by
      rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ h
      exact disjoint_left.mpr fun z hu hw ↦ h (congrArg V (he U W z hu hw)))
  have := hc.to_subtype
  exact countable_coe_iff.mp (Equiv.ofInjective V hi).injective.countable

private theorem branch (hd : Dense D) (y : D) :
    IsNowhereDense {p : Point D | ∀ i < p.ht, p.bit i = y.val i} := by
  let S := {p : Point D | ∀ i < p.ht, p.bit i = y.val i}
  have hc : IsClosed S := by
    apply isOpen_compl_iff.mp
    intro p hp
    have h : ¬ ∀ i < p.ht, p.bit i = y.val i := hp
    push Not at h
    obtain ⟨i, hi, hn⟩ := h
    refine ⟨{i}, by simpa [Below], fun q hq h ↦ ?_⟩
    obtain ⟨hh, he⟩ := hq i (Finset.mem_singleton_self _)
    exact hn (he.symm.trans (h i hh))
  refine hc.isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_)
  obtain ⟨F, hb, hf⟩ := window_mem (mem_interior_iff_mem_nhds.mp hp)
  let i := p.ht
  have hi : i ∉ F := fun h ↦ lt_irrefl i (hb i h)
  let u := update p.bit i (!(y.val i))
  obtain ⟨q, hq⟩ := window_nonempty hd (insert i F) u
  have hm : q ∈ S := by
    refine hf fun j hj ↦ ?_
    obtain ⟨hh, he⟩ := hq j (Finset.mem_insert_of_mem hj)
    exact ⟨hh, he.trans (update_of_ne (fun h : j = i ↦ hi (h ▸ hj)) _ _)⟩
  obtain ⟨hh, he⟩ := hq i (Finset.mem_insert_self _ _)
  have h := (hm i hh).symm.trans he
  simp [u] at h

theorem meagre (hd : Dense D) (hc : D.Countable) : IsMeagre (univ : Set (Point D)) := by
  have := hc.to_subtype
  refine (isMeagre_iUnion fun y : D ↦ (branch hd y).isMeagre).mono fun p _ ↦ ?_
  exact mem_iUnion.mpr ⟨full p, fun _ hi ↦ full_bit p hi⟩

end TopologyByExample.InitialRows
