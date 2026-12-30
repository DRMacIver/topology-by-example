/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
public import TopologyByExample.Theorems.CozeroComplements
public import Mathlib.Topology.Perfect
import Mathlib.Tactic.NormNum

/-!
# The fibre at zero in a cozero complemented grid

If the additional layer at zero is present, cozero complementation
forces the time-zero fibre to have no isolated point. Otherwise a cozero
complement to the positive times would have to meet the open tagged
slice of such a point. It then meets the ordinary copy, on which it
cannot avoid the positive times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreBase.TimeExtension

open CoreBase.Space

variable {F Z : Type} [TopologicalSpace F] [TopologicalSpace Z]
  (E : TimeExtension Z) {v : F × Grid} {P C Q : Bool}

/-- The time parameter together with the extra coordinates allowed at that time. -/
abbrev Times (P : Bool) := {p : ℝ × Z // Allowed P p.1 ∧ p.2 ∈ E.fibre p.1}

/-- The times carrying a second copy when the extra layer is present. -/
def atZero (P : Bool) : Set (E.Times P) := {p | p.val.1 = 0}

instance : Nontrivial (E.Times P) :=
  ⟨⟨⟨(0, E.root), zero_allowed, E.mem _⟩,
    ⟨(1, E.root), ⟨zero_le_one, fun _ ↦ by norm_num⟩, E.mem _⟩,
    fun h ↦ zero_ne_one (congrArg (fun j : E.Times P ↦ j.val.1) h)⟩⟩

/-- Forget the vertex and the tag. -/
def clock (x : E.Space v P C Q) : E.Times P :=
  ⟨(x.val.1.time, x.val.2), x.val.1.allowed, x.property⟩

theorem continuous_clock : Continuous (E.clock (v := v) (P := P) (C := C) (Q := Q)) :=
  ((continuous_time.comp E.continuous_proj).prodMk continuous_subtypeVal.snd).subtype_mk _

/-- The ordinary copy of the time space at a fixed vertex, with no final restriction. -/
def ordinaryLine (w : F × Grid) (p : E.Times P) : E.Space v P C false :=
  ⟨(ordinary p.val.1 w p.property.1 (fun h ↦ by cases h), p.val.2), p.property.2⟩

theorem continuous_ordinaryLine (w : F × Grid) :
    Continuous (E.ordinaryLine (v := v) (P := P) (C := C) w) :=
  (((continuous_subtypeVal.fst.prodMk
    (continuous_const.prodMk continuous_const)).subtype_mk _).prodMk
      continuous_subtypeVal.snd).subtype_mk _

omit [TopologicalSpace F] [TopologicalSpace Z] in
theorem clock_surjective :
    Surjective (E.clock (v := v) (P := P) (C := C) (Q := false)) :=
  fun t ↦ ⟨E.ordinaryLine v t, rfl⟩

/-- A cozero set containing a tagged point contains its ordinary twin. -/
private theorem mem_ordinary {U : Set (E.Space v P false false)} (hu : IsCozero U)
    {x : E.Space v P false false} (hx : x ∈ U) :
    E.ordinaryLine x.val.1.vertex (E.clock x) ∈ U := by
  let y : E.Space v P false false := E.ordinaryLine x.val.1.vertex (E.clock x)
  have ho : x.val.1 ⤳ y.val.1 := CoreBase.Space.spec.mpr ⟨rfl, specializes_rfl, False.elim⟩
  have hs : x ⤳ y := (subtype_specializes_iff _ _).mpr (ho.prod (specializes_refl x.val.2))
  obtain ⟨f, hf, he⟩ := hu
  by_contra h
  have hm : y ∈ Uᶜ := h
  rw [← he, mem_preimage, ← (hs.map hf).eq] at hm
  exact (show x ∈ Uᶜ by rw [← he]; exact hm) hx

/-- With a second layer, isolated points in the zero fibre obstruct
cozero complementation. -/
theorem perfect_atZero [T1Space Z] [ConnectedSpace (E.Times P)]
    (h : CozeroComplementedSpace (E.Space v P false false)) :
    PerfectSpace (E.atZero P) := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro d
  refine ⟨fun hd ↦ ?_⟩
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp
    ((isOpen_singleton_iff_punctured_nhds d).mpr hd)
  have hdw : d.val ∈ W := (show d ∈ Subtype.val ⁻¹' W by rw [he]; exact rfl)
  let U : Set (E.Space v P false false) := {x | x.val.1.time ≠ 0}
  have hu : IsCozero U := by
    refine ⟨_, continuous_time.comp E.continuous_proj, ?_⟩
    ext
    simp [U]
  obtain ⟨V, hv, hdis, hdense⟩ := h.out _ hu
  let z : E.Space v P false false :=
    ⟨(⟨(d.val.val.1, v, True), d.val.property.1, fun _ _ ↦ rfl,
      fun _ ↦ ⟨rfl, d.property⟩⟩, d.val.val.2), d.val.property.2⟩
  obtain ⟨x, ⟨hx, hxw⟩, hm⟩ := hdense.inter_open_nonempty _
    ((isOpen_singleton_true.preimage (continuous_tag.comp E.continuous_proj)).inter
      (hw.preimage E.continuous_clock)) ⟨z, rfl, hdw⟩
  have h0 := (x.val.1.extra ((show x.val.1.tag = True from hx).mpr trivial)).2
  have hvx := E.mem_ordinary hv (hm.resolve_left fun h ↦ h h0)
  let k : E.Times P → E.Space v P false false := E.ordinaryLine x.val.1.vertex
  have hs : IsOpen ({d.val} : Set (E.Times P)) := by
    have hs : W ∩ k ⁻¹' V = {d.val} := by
      have sub : W ∩ k ⁻¹' V ⊆ {d.val} := by
        rintro t ⟨ht, htv⟩
        have ht0 : t ∈ E.atZero P := by
          by_contra hn
          exact disjoint_left.mp hdis (show k t ∈ U from hn) htv
        have eq : (⟨t, ht0⟩ : E.atZero P) = d := he.le ht
        exact congrArg Subtype.val eq
      have hx' : E.clock x ∈ W ∩ k ⁻¹' V := ⟨hxw, hvx⟩
      exact sub.antisymm (singleton_subset_iff.mpr ((mem_singleton_iff.mp (sub hx')) ▸ hx'))
    exact hs ▸ hw.inter (hv.isOpen.preimage (E.continuous_ordinaryLine _))
  obtain ⟨a, ha⟩ := exists_ne d.val
  exact ha (show a ∈ ({d.val} : Set (E.Times P)) from
    (IsClopen.eq_univ ⟨isClosed_singleton, hs⟩ (singleton_nonempty _)).symm ▸ mem_univ _)

end TopologyByExample.CoreBase.TimeExtension
