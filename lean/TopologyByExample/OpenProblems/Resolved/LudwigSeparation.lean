/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LudwigMatch
public import Mathlib.Topology.Separation.Regular

/-!
# Clopen separation from finite tests

For a bounded closed set F inside a bounded open set U, take the
label prescribing 1 on F and 0 outside U. A point of the target is in
U. At that point use both this label and the finite tests for U.
A matching point is still in U, and its bit is 1, so it too belongs
to the target. At a point outside the target use the tests for the
complement of F instead. Thus this particular target is clopen.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Ludwig.Data

open TopologyByExample.OpenProblems.Solutions.TbeOp0838 Set

variable (D : Data)

/-- The marker at b contains b and no larger point. -/
def marker (b : Index) := D.target ⟨b, none⟩

theorem marker_mem (b : Index) : b ∈ D.marker b := Or.inl rfl

theorem marker_le {b x : Index} (h : x ∈ D.marker b) : x ≤ b :=
  (show x = b ∨ x < b ∧ D.bit ⟨b, none⟩ x from h).elim Eq.le fun e ↦ e.1.le

private theorem marker_iff {x y b : Index} (h : D.Match x y ⟨b, none⟩) :
    x ∈ D.marker b ↔ y ∈ D.marker b := by
  rcases h with rfl | ⟨hx, hy⟩ | ⟨hx, he⟩
  · exact Iff.rfl
  · exact iff_of_false (fun h ↦ hx.not_ge (D.marker_le h))
      (fun h ↦ hy.not_ge (D.marker_le h))
  constructor
  · rintro (h | h)
    · exact (hx.ne h).elim
    exact he.mp h.2
  exact fun h ↦ Or.inr ⟨hx, he.mpr h⟩

theorem marker_clopen (b : Index) :
    D.Allowed (D.marker b) ∧ D.Allowed (D.marker b)ᶜ := by
  constructor
  · exact fun _ hy ↦ ⟨{⟨b, none⟩}, fun _ h ↦
      (D.marker_iff (h _ (Finset.mem_singleton_self _))).mpr hy⟩
  exact fun _ hy ↦ ⟨{⟨b, none⟩}, fun _ h hx ↦
    hy ((D.marker_iff (h _ (Finset.mem_singleton_self _))).mp hx)⟩

theorem initial (b : Index) : D.Allowed (Iio b) := by
  intro y hy
  obtain ⟨F, hf⟩ := (D.marker_clopen y).1 y (D.marker_mem y)
  exact ⟨F, fun x hx ↦ (D.marker_le (hf x hx)).trans_lt hy⟩

theorem t1 : @T1Space Index D.topology := by
  let := D.topology
  refine t1Space_iff_exists_open.mpr ?_
  intro x y h
  rcases h.lt_or_gt with h | h
  · exact ⟨D.marker x, (D.marker_clopen x).1, D.marker_mem x, fun hy ↦
      h.not_ge (D.marker_le hy)⟩
  exact ⟨(D.marker y)ᶜ, (D.marker_clopen y).2, fun hx ↦ h.not_ge (D.marker_le hx),
    fun hy ↦ hy (D.marker_mem y)⟩

private theorem override {F U : Set Index} {b : Index} (hfu : F ⊆ U) (hub : U ⊆ Iio b) :
    ∃ l : Label, l.1 = b ∧ D.target l = F ∪ (U ∩ {x | D.bit l x}) := by
  let v : Iio b → Index := Subtype.val
  have hv : range v = Iio b := Subtype.range_coe
  let l : Label := ⟨b, some (v ⁻¹' F, v ⁻¹' U)⟩
  refine ⟨l, rfl, ?_⟩
  change v '' (v ⁻¹' F) ∪ (v '' (v ⁻¹' U) ∩ _) = _
  have hu : U ⊆ range v := by rw [hv]; exact hub
  rw [image_preimage_eq_of_subset (hfu.trans hu), image_preimage_eq_of_subset hu]

/-- Every closed subset of a bounded open set lies in a clopen
subset of that open set. -/
theorem interpolate {F U : Set Index} {b : Index} (hf : D.Allowed Fᶜ)
    (hu : D.Allowed U) (hfu : F ⊆ U) (hub : U ⊆ Iio b) :
    ∃ V, D.Allowed V ∧ D.Allowed Vᶜ ∧ F ⊆ V ∧ V ⊆ U := by
  classical
  obtain ⟨l, hl, he⟩ := D.override hfu hub
  let V := D.target l
  have hfv : F ⊆ V := fun _ hx ↦ he.symm.subset (Or.inl hx)
  have hvu : V ⊆ U := fun _ hx ↦ (he.subset hx).elim (fun h ↦ hfu h) And.left
  have hle {x} (hx : x ∈ V) : x ≤ l.1 := by
    rw [hl]
    exact (show x < b from hub (hvu hx)).le
  refine ⟨V, ?_, ?_, hfv, hvu⟩
  · intro y hy
    obtain ⟨A, ha⟩ := hu y (hvu hy)
    refine ⟨insert l A, fun x hx ↦ ?_⟩
    have hxu := ha x fun a h ↦ hx _ (Finset.mem_insert_of_mem h)
    rcases hx l (Finset.mem_insert_self _ _) with rfl | ⟨-, hly⟩ | ⟨-, hb⟩
    · exact hy
    · exact (hly.not_ge (hle hy)).elim
    exact he.symm.subset (Or.inr ⟨hxu, hb.mpr hy⟩)
  intro y hy
  obtain ⟨A, ha⟩ := hf y (fun h ↦ hy (hfv h))
  refine ⟨insert l A, fun x hx hxy ↦ ?_⟩
  have hxf := ha x fun a h ↦ hx _ (Finset.mem_insert_of_mem h)
  rcases hx l (Finset.mem_insert_self _ _) with rfl | ⟨hlx, -⟩ | ⟨-, hb⟩
  · exact hy hxy
  · exact hlx.not_ge (hle hxy)
  exact hy (hb.mp ((he.subset hxy).resolve_left hxf).2)

private theorem separate {F G : Set Index} {b : Index} (hf : D.Allowed Fᶜ)
    (hg : D.Allowed Gᶜ) (hd : Disjoint F G) (hb : F ⊆ Iio b) :
    @SeparatedNhds Index D.topology F G := by
  let := D.topology
  have hu : IsOpen (Iio b ∩ Gᶜ) := (show IsOpen (Iio b) from D.initial b).inter hg
  have hfu : F ⊆ Iio b ∩ Gᶜ := fun _ hx ↦ ⟨hb hx, disjoint_left.mp hd hx⟩
  obtain ⟨V, ho, hc, hfv, hvu⟩ := D.interpolate hf hu hfu inter_subset_left
  exact ⟨V, Vᶜ, ho, hc, hfv, fun _ hx hv ↦ (hvu hv).2 hx, disjoint_compl_right⟩

theorem normal : @NormalSpace Index D.topology := by
  let := D.topology
  refine ⟨fun F G hf hg hd ↦ ?_⟩
  rcases D.bounded_or hf.isOpen_compl with ⟨b, hb⟩ | ⟨b, hb⟩
  · exact (D.separate hg.isOpen_compl hf.isOpen_compl hd.symm
      (show G ⊆ Iio b from fun _ hx ↦ hb (disjoint_left.mp hd.symm hx))).symm
  rw [compl_compl] at hb
  exact D.separate hf.isOpen_compl hg.isOpen_compl hd hb

end TopologyByExample.OpenProblems.Resolved.Ludwig.Data
