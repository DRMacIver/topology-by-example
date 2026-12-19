/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.WatsonWeak

/-!
# Separating two countable families of weak P-points

For each ultrafilter choose a member outside all the others. Enumerate the
ultrafilters and remove from each chosen member the finitely many earlier
members. The remainders are disjoint and still belong to their ultrafilters.
To separate two assignments at a particular point, iterate the
operation of adding countable supports, starting at that point. The union
of the resulting stages is countable and carries both assignments.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
Generalised by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Watson

variable {X : Type}

/-- A single set separates disjoint countable collections of weak P-points. -/
public theorem exists_split {s t : Set (Ultrafilter X)} (hs : s.Countable) (ht : t.Countable)
    (hd : Disjoint s t) (hw : ∀ p ∈ s ∪ t, Weak p) :
    ∃ U : Set X, (∀ p ∈ s, U ∈ p) ∧ ∀ p ∈ t, Uᶜ ∈ p := by
  let C := s ∪ t
  have hc : C.Countable := hs.union ht
  have sep (p : C) : ∃ U : Set X, U ∈ p.val ∧ ∀ q : C, q ≠ p → U ∉ q.val := by
    obtain ⟨U, hu, hout⟩ := (hw p.val p.property).2 (C \ {p.val}) (hc.mono sdiff_subset)
      fun q hq ↦ ⟨(hw q hq.1).1, hq.2⟩
    exact ⟨U, hu, fun q h ↦ hout q.val ⟨q.property, fun e ↦ h (Subtype.ext e)⟩⟩
  choose U hu hout using sep
  have : Countable C := hc
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat C
  let earlier (p : C) := n ⁻¹' Iio (n p)
  let V (p : C) : Set X := U p ∩ ⋂ q ∈ earlier p, (U q)ᶜ
  have hv (p : C) : V p ∈ p.val := by
    have hf : (earlier p).Finite := (finite_Iio (n p)).preimage hn.injOn
    exact inter_mem (hu p) ((biInter_mem hf).mpr fun q hq ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (hout q p fun e ↦
        (ne_of_gt (show n q < n p from hq)) (congrArg n e)))
  have apart {p q : C} (h : n p < n q) : Disjoint (V p) (V q) := by
    apply disjoint_left.mpr
    intro z hzp hzq
    exact mem_iInter₂.mp hzq.2 p h hzp.1
  refine ⟨⋃ p : C, ⋃ (_ : p.val ∈ s), V p, ?_, ?_⟩
  · intro p hp
    exact mem_of_superset (hv ⟨p, .inl hp⟩) fun _ h ↦ mem_iUnion₂.mpr ⟨⟨p, .inl hp⟩, hp, h⟩
  · intro q hq
    let j : C := ⟨q, .inr hq⟩
    apply mem_of_superset (hv j)
    intro z hz h
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp h
    have hne : i ≠ j := by
      rintro rfl
      exact disjoint_left.mp hd hi hq
    rcases lt_or_gt_of_ne (hn.ne hne) with hlt | hlt
    · exact disjoint_left.mp (apart hlt) hzi hz
    · exact disjoint_left.mp (apart hlt) hz hzi

/-- Close the initial point under the chosen countable supports. -/
private theorem countable_carrier (K : X → Set X) (hk : ∀ y, (K y).Countable) (x : X) :
    ∃ C : Set X, C.Countable ∧ x ∈ C ∧ ∀ y ∈ C, K y ⊆ C := by
  let B : ℕ → Set X := Nat.rec {x} (fun _ S ↦ ⋃ y ∈ S, K y)
  have hb (n : ℕ) : (B n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun y _ ↦ hk y
  refine ⟨⋃ n, B n, countable_iUnion hb, mem_iUnion.mpr ⟨0, rfl⟩, ?_⟩
  intro y hy z hz
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨y, hn, hz⟩⟩

/-- For two assignments with disjoint ranges, a countable set through any specified point
carries disjoint large sets, one for each assignment. Both sets omit the specified point. -/
public theorem split_at (p q : X → Ultrafilter X) (hp : ∀ y, Weak (p y)) (hq : ∀ y, Weak (q y))
    (hne : ∀ y z, p y ≠ q z)
    (hs : ∀ y, ∃ K : Set X, K.Countable ∧ K ∈ p y ∧ K ∈ q y) (x : X) :
    ∃ C U V : Set X, C.Countable ∧ x ∈ C ∧ U ⊆ C ∧ V ⊆ C ∧ x ∉ U ∧ x ∉ V ∧
      Disjoint U V ∧ ∀ y ∈ C, U ∈ p y ∧ V ∈ q y := by
  choose K hk hkp hkq using hs
  obtain ⟨C, hc, hx, hsub⟩ := countable_carrier K hk x
  have hd : Disjoint (p '' C) (q '' C) := by
    rw [disjoint_left]
    rintro _ ⟨y, _, rfl⟩ ⟨z, _, he⟩
    exact hne y z he.symm
  have hw : ∀ u ∈ p '' C ∪ q '' C, Weak u := by
    rintro _ (⟨y, _, rfl⟩ | ⟨z, _, rfl⟩)
    · exact hp y
    · exact hq z
  obtain ⟨D, hd₁, hd₂⟩ := exists_split (hc.image p) (hc.image q) hd hw
  refine ⟨C, (C \ {x}) ∩ D, (C \ {x}) ∩ Dᶜ, hc, hx,
    inter_subset_left.trans sdiff_subset, inter_subset_left.trans sdiff_subset,
    fun h ↦ h.1.2 rfl, fun h ↦ h.1.2 rfl, disjoint_left.mpr (fun _ hu hv ↦ hv.2 hu.2), ?_⟩
  intro y hy
  have hm (u : Ultrafilter X) (hu : Weak u) (hku : K y ∈ u) : C \ {x} ∈ u :=
    inter_mem (mem_of_superset hku (hsub y hy)) (hu.1 (finite_singleton x).compl_mem_cofinite)
  exact ⟨inter_mem (hm _ (hp y) (hkp y)) (hd₁ _ (mem_image_of_mem p hy)),
    inter_mem (hm _ (hq y) (hkq y)) (hd₂ _ (mem_image_of_mem q hy))⟩

end TopologyByExample.Watson
