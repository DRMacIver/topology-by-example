/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Topology
import Mathlib.Tactic

/-!
# Cantor–Bendixson derivatives of the tall space

A point at position a has vanished by step a + 1. Conversely,
each derivative below the indexing ordinal contains all points
past some bound. At successor steps use the avoidance property,
and at limit steps use regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallLevels

open Set Filter Topology
open Cardinal hiding univ

namespace System.Pt

variable {o : Ordinal.{0}} {R : System o} {L : Type}

/-- The ordinal position of a point in its copy of the order. -/
def index (x : R.Pt L) : Ordinal.{0} := (Ordinal.ToType.mk.symm x.pos).val

theorem index_lt (x : R.Pt L) : x.index < o := (Ordinal.ToType.mk.symm x.pos).property

theorem vanishes (x : R.Pt L) :
    x ∉ iteratedDerivedSet (univ : Set (R.Pt L)) (x.index + 1) := by
  suffices ∀ a : Ordinal.{0}, ∀ t : R.Pt L, t.index = a →
      t ∉ iteratedDerivedSet (univ : Set (R.Pt L)) (a + 1) from this _ x rfl
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro t ht h
    rw [iteratedDerivedSet_succ] at h
    obtain ⟨y, ⟨hy, hy'⟩, ne⟩ := accPt_iff_nhds.mp h.1 _ ((open_cone t).mem_nhds (self t))
    have hl : y.index < a := ht ▸
      (show y.index < t.index from Ordinal.ToType.mk.symm.strictMono (lt hy ne))
    exact ih _ hl y rfl (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt hl) hy')

theorem empty_at_length (R : System o) (L : Type) :
    iteratedDerivedSet (univ : Set (R.Pt L)) o = ∅ :=
  eq_empty_of_forall_notMem fun x h ↦ x.vanishes
    (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt x.index_lt) h)

theorem survive_step {a b : o.ToType} {S : Set (R.Pt L)}
    (hr : ∀ y, b ≤ y → ∀ F : Set o.ToType, F.Finite → F ⊆ Iio y →
      ∃ z, a < z ∧ z < y ∧ R.le z y ∧ ∀ t ∈ F, ¬ R.le z t)
    (hs : ∀ x : R.Pt L, a ≤ x.pos → x ∈ S) (x : R.Pt L) (hx : max a b ≤ x.pos) :
    x ∈ relDerivedSet S := by
  refine ⟨accPt_iff_nhds.mpr ?_, hs x ((le_max_left _ _).trans hx)⟩
  intro U hu
  obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hF, he⟩ := ho x h
  obtain ⟨z, haz, hzx, hz, hz'⟩ := hr x.pos ((le_max_right _ _).trans hx)
    (pos '' F) (hf.image _) (by
      rintro _ ⟨t, ht, rfl⟩
      exact lt (hF ht).1 (hF ht).2)
  let y : R.Pt L := ⟨x.label, z⟩
  exact ⟨y, ⟨hv (he y ⟨rfl, hz⟩ (fun t ht hyt ↦ hz' _ (mem_image_of_mem pos ht) hyt.2)),
    hs y haz.le⟩, fun h' ↦ hzx.ne (congrArg pos h')⟩

variable {κ : Cardinal.{0}}

theorem survive (R : System κ.ord) (L : Type) (hk : κ.IsRegular)
    {α : Ordinal.{0}} (hα : α < κ.ord) :
    ∃ a : κ.ord.ToType, ∀ x : R.Pt L, a ≤ x.pos → x ∈ iteratedDerivedSet univ α := by
  induction α using Ordinal.limitRecOn with
  | zero => exact ⟨Ordinal.ToType.mk ⟨0, hα⟩, fun _ _ ↦ by rw [iteratedDerivedSet_zero]; trivial⟩
  | add_one α ih =>
    obtain ⟨a, ha⟩ := ih ((Order.lt_succ _).trans hα)
    obtain ⟨b, hb⟩ := R.reach a
    rw [iteratedDerivedSet_succ]
    exact ⟨max a b, survive_step hb ha⟩
  | limit α hl ih =>
    choose b hb using fun i : Iio α ↦ ih i.val i.property (i.property.trans hα)
    let f (i : Iio α) := (Ordinal.ToType.mk.symm (b i)).val
    have hsize : #(range f) < (Ordinal.lift.{1} κ.ord).cof := by
      apply mk_range_le.trans_lt
      rw [Ordinal.cardinalMk_Iio, ← Ordinal.lift_cof, hk.cof_ord, Cardinal.lift_lt]
      exact lt_ord.mp hα
    have hbound (i) : f i < κ.ord := (Ordinal.ToType.mk.symm (b i)).property
    have hu : sSup (range f) < κ.ord := Ordinal.sSup_lt_of_lt_cof hsize
      (by rintro _ ⟨i, rfl⟩; exact hbound i)
    let a : κ.ord.ToType := Ordinal.ToType.mk ⟨_, hu⟩
    refine ⟨a, fun x hx ↦ ?_⟩
    rw [iteratedDerivedSet_limit hl]
    refine mem_iInter₂.mpr fun β hβ ↦ hb ⟨β, hβ⟩ x (le_trans ?_ hx)
    apply Ordinal.ToType.mk.symm.le_iff_le.mp
    dsimp only [a]
    rw [OrderIso.symm_apply_apply]
    exact le_csSup (s := range f)
      ⟨κ.ord, by rintro _ ⟨i, rfl⟩; exact (hbound i).le⟩ (mem_range_self _)

end System.Pt

end TopologyByExample.OpenProblems.Resolved.TallLevels
