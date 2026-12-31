/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Copies
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# A locally finite sequence of open sets in the tagged space

Repeat increasingly long initial segments of a maximal homogeneous set,
giving each segment a fresh tag. No vertex can be present in infinitely
many of the chosen cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [Nonempty E] {C : Set (Finset E)} (h : IsCccComplex C)

include h in
/-- Every ccc complex on a nonempty vertex set has a countable maximal
homogeneous set. -/
theorem maximal_sequence :
    ∃ f : ℕ → E, Maximal (fun B ↦ ∀ F : Finset E, (F : Set E) ⊆ B → F ∈ C) (range f) := by
  let P (B : Set E) := ∀ F : Finset E, (F : Set E) ⊆ B → F ∈ C
  let a := Classical.arbitrary E
  have ha : P {a} := by
    intro F hf
    exact h.hereditary (h.singleton_mem a) fun _ hi ↦ Finset.mem_singleton.mpr (hf hi)
  obtain ⟨B, hb, hm⟩ := zorn_subset_nonempty {B | P B} (fun c hc hd hn ↦ by
    refine ⟨⋃₀ c, ?_, fun _ hu ↦ subset_sUnion_of_mem hu⟩
    intro F hf
    obtain ⟨D, hD, hs⟩ :=
      hd.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn F.finite_toSet hf
    exact (show P D from hc hD) F hs) _ ha
  obtain ⟨f, rfl⟩ := (h.countable_of_homogeneous B hm.prop).exists_eq_range
    ⟨a, hb (mem_singleton a)⟩
  exact ⟨f, hm⟩

include h in
/-- No point sees infinitely many of the cylinders requiring the first
vertices at tag `n` and excluding their earlier tags. -/
theorem not_feeblyCompact [DecidableEq E] : ¬ FeeblyCompactSpace (Space (copies C)) := by
  intro hfc
  obtain ⟨f, hm⟩ := maximal_sequence h
  let U (n : ℕ) := ⋂ i ∈ Iic n, hit (C := copies C) (f i, n) ∩
    ⋂ j ∈ Iio n, (hit (f i, j))ᶜ
  have ho (n : ℕ) : IsOpen (U n) := (finite_Iic n).isOpen_biInter fun _ _ ↦
    (clopen_hit _).isOpen.inter ((finite_Iio n).isOpen_biInter fun _ _ ↦
      (clopen_hit _).isClosed.isOpen_compl)
  have hn (n : ℕ) : (U n).Nonempty := by
    let S := range fun i ↦ (f i, n)
    obtain ⟨x, hx⟩ := realize (C := C) (show S.Nonempty from range_nonempty _) (by
      intro F hf
      refine hm.prop F (hf.trans ?_)
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      exact mem_range_self _)
    refine ⟨x, mem_iInter₂.mpr fun i _ ↦
      ⟨(hx _).mpr (mem_range_self i), mem_iInter₂.mpr fun j hj he ↦ ?_⟩⟩
    obtain ⟨k, hk⟩ := (hx _).mp he
    exact (mem_Iio.mp hj).ne (congrArg Prod.snd hk.symm)
  obtain ⟨x, hx⟩ := hfc U ho hn
  obtain ⟨⟨a, m⟩, ha⟩ := x.property
  have hl := hx _ ((clopen_hit (C := copies C) (a, m)).isOpen.mem_nhds ha)
  have haf : a ∈ range f := by
    refine hm.2 ?_ (subset_insert a (range f)) (mem_insert _ _)
    intro F hf
    have hfin : ∀ᶠ n in atTop, ∀ e ∈ (F : Set E), e = a ∨ ∃ i ≤ n, f i = e := by
      refine (eventually_all_finite F.finite_toSet).mpr fun e he ↦ ?_
      rcases hf he with rfl | ⟨i, rfl⟩
      · exact Eventually.of_forall fun _ ↦ Or.inl rfl
      exact (eventually_ge_atTop i).mono fun _ hi ↦ Or.inr ⟨_, hi, rfl⟩
    obtain ⟨n, ⟨y, hy, hu⟩, hs⟩ := (hl.and_eventually hfin).exists
    have hsub : (F : Set E) ⊆ Prod.fst '' {i | bits y i = true} := by
      intro e he
      rcases hs e he with rfl | ⟨i, hi, rfl⟩
      · exact ⟨(e, m), hy, rfl⟩
      exact ⟨(f i, n), (mem_iInter₂.mp hu i hi).1, rfl⟩
    obtain ⟨T, ht, rfl⟩ := Finset.subset_set_image_iff.mp hsub
    exact y.val.property T fun _ hi ↦ ht hi
  obtain ⟨i, rfl⟩ := haf
  obtain ⟨n, ⟨y, hy, hu⟩, hi, hm⟩ := (hl.and_eventually
    ((eventually_ge_atTop i).and (eventually_gt_atTop m))).exists
  exact mem_iInter₂.mp (mem_iInter₂.mp hu i hi).2 m hm hy

end Punctured

end TopologyByExample.Independence
