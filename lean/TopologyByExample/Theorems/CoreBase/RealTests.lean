/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
import Mathlib.Tactic.NormNum

/-!
# Testing pseudocompactness and cozero complementation on the axis

Every real-valued continuous function factors over time. In the absence
of the extra open copy, dense sets on the line lift to dense sets on the
base. In its presence the nonzero times form a cozero set which cannot
have a cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreBase

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool} [TopologicalSpace F]

private theorem constant_on_alex {X : Type} [TopologicalSpace X] [AlexandrovDiscrete X]
    [PreconnectedSpace X] {f : X → ℝ} (hf : Continuous f) (x y : X) : f x = f y := by
  have h : IsClopen (f ⁻¹' {f y}) := by
    refine ⟨isClosed_singleton.preimage hf, isOpen_iff_forall_specializes.mpr ?_⟩
    intro z w hzw hw
    exact (hzw.map hf).eq.trans hw
  exact (h.eq_univ ⟨y, rfl⟩).symm.subset (mem_univ x)

variable [AlexandrovDiscrete F] [ConnectedSpace F]

/-- The value on the distinguished axis determines the value everywhere. -/
theorem on_axis {f : Space v P C Q → ℝ} (hf : Continuous f) (x : Space v P C Q) :
    f x = f (line v P C Q x.time) := by
  by_cases h : Q = true ∧ 3 < x.time
  · have hs : x ⤳ line v P C Q x.time := by
      rw [spec, line_time x.allowed, line_vertex, line_tag, x.whisker h.1 h.2]
      exact ⟨rfl, specializes_rfl, False.elim⟩
    exact (hs.map hf).eq
  let j : F × Grid → Space v P C Q := fun w ↦ ordinary x.time w x.allowed
    fun hQ h3 ↦ (h ⟨hQ, h3⟩).elim
  have hj : Continuous j :=
    (continuous_const.prodMk (continuous_id.prodMk continuous_const)).subtype_mk _
  have hs : x ⤳ j x.vertex := spec.mpr ⟨rfl, specializes_rfl, False.elim⟩
  have he : j v = line v P C Q x.time := eq_of_coords (line_time x.allowed).symm rfl rfl
  rw [← he, (hs.map hf).eq]
  exact constant_on_alex (hf.comp hj) x.vertex v

/-- Pseudocompactness is equivalent to truncating the time axis. -/
theorem pseudo : PseudocompactSpace (Space v P C Q) ↔ P = true := by
  constructor
  · intro h
    by_contra hP
    obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨time, continuous_time⟩).1
    let t := max 0 (b + 1)
    have ht : Allowed P t := ⟨le_max_left _ _, fun he ↦ (hP he).elim⟩
    exact (lt_max_of_lt_right (lt_add_one b)).not_ge (hb (mem_range_self (axis v C Q t ht)))
  · intro hP
    constructor
    intro f
    let g := f.comp (line v P C Q)
    have hc := (isCompact_Icc (a := (0 : ℝ)) (b := 4)).image g.continuous
    have hs : range f ⊆ g '' Icc (0 : ℝ) 4 := by
      rintro _ ⟨x, rfl⟩
      exact ⟨x.time, ⟨x.allowed.1, x.allowed.2 hP⟩, (on_axis f.continuous x).symm⟩
    exact ⟨hc.bddAbove.mono hs, hc.bddBelow.mono hs⟩

private theorem cozero_axis {U : Set (Space v P C Q)} (hu : IsCozero U)
    (x : Space v P C Q) : line v P C Q x.time ∈ U ↔ x ∈ U := by
  obtain ⟨f, hf, he⟩ := hu
  have h : U = (f ⁻¹' {0})ᶜ := by rw [he, compl_compl]
  rw [h, mem_compl_iff, mem_compl_iff, mem_preimage, mem_preimage, on_axis hf x]

private theorem cozero_of_no_extra (hC : C = true) :
    CozeroComplementedSpace (Space v P C Q) := by
  constructor
  intro U hu
  have : CozeroComplementedSpace ℝ := perfectlyNormal_cozeroComplemented
  obtain ⟨W, hw, hd, hs⟩ := CozeroComplementedSpace.out _
    (hu.preimage (line v P C Q).continuous)
  refine ⟨time ⁻¹' W, hw.preimage continuous_time,
    disjoint_left.mpr (fun {x} hx ↦ disjoint_left.mp hd ((cozero_axis hu x).mpr hx)), ?_⟩
  refine dense_iff_inter_open.mpr ?_
  rintro V hv ⟨x, hx⟩
  obtain ⟨y, hy, ht, _⟩ := nearby hv hx hs fun he ↦ by
    have := (x.extra he).1
    simp [hC] at this
  exact ⟨y, hy, ht.imp_left (cozero_axis hu y).mp⟩

omit [AlexandrovDiscrete F] [ConnectedSpace F] in
/-- The extra layer obstructs cozero complementation even in a larger space
retracting to the grid with singleton fibres over that layer. A cozero set
meeting the layer also meets its ordinary copy, hence some positive time. -/
theorem no_extra_of_retract {X : Type*} [TopologicalSpace X]
    {r : X → Space v P C Q} {s : Space v P C Q → X}
    (hr : Continuous r) (hs : Continuous s) (hrs : LeftInverse r s)
    (ht : ∀ x, (r x).tag → s (r x) = x) (h : CozeroComplementedSpace X) : C = true := by
  by_contra hc
  let U : Set (Space v P C Q) := {x | x.time ≠ 0}
  have hu : IsCozero U := by
    refine ⟨time, continuous_time, ?_⟩
    ext x
    simp [U]
  obtain ⟨W, hw, hd, hD⟩ := h.out _ (hu.preimage hr)
  let z : Space v P C Q := ⟨(0, v, True), zero_allowed, fun _ _ ↦ rfl,
    fun _ ↦ ⟨Bool.eq_false_iff.mpr hc, rfl⟩⟩
  obtain ⟨a, ha, haw⟩ := hD.inter_open_nonempty _
    ((isOpen_singleton_true.preimage continuous_tag).preimage hr)
    ⟨s z, by rw [mem_preimage, hrs]; rfl⟩
  let x := r a
  have hx : x.tag := (show x.tag = True from ha).mpr trivial
  let V := s ⁻¹' W
  have hv : IsCozero V := hw.preimage hs
  have hV : x ∈ V := by
    rw [show V = s ⁻¹' W from rfl, mem_preimage, show s x = a from ht a hx]
    exact haw.resolve_left (fun h' ↦ h' (x.extra hx).2)
  let y := ordinary (v := v) (C := C) (Q := Q) x.time x.vertex x.allowed x.whisker
  have hxy : x ⤳ y := spec.mpr ⟨rfl, specializes_rfl, False.elim⟩
  have hy : y ∈ V := by
    obtain ⟨f, hf, he⟩ := hv
    by_contra hn
    have hm : y ∈ Vᶜ := hn
    rw [← he, mem_preimage, ← (hxy.map hf).eq] at hm
    exact (show x ∈ Vᶜ by rw [← he]; exact hm) hV
  obtain ⟨b, hb, ht', _⟩ := nearby hv.isOpen hy (dense_compl_singleton (0 : ℝ)) False.elim
  exact disjoint_left.mp hd (show s b ∈ r ⁻¹' U by rw [mem_preimage, hrs]; exact ht') hb

omit [AlexandrovDiscrete F] [ConnectedSpace F] in
/-- Cozero complementation rules out the extra layer for any vertex space. -/
theorem no_extra_of_cozero (h : CozeroComplementedSpace (Space v P C Q)) :
    C = true :=
  no_extra_of_retract (v := v) (P := P) (Q := Q) continuous_id continuous_id
    (fun _ ↦ rfl) (fun _ _ ↦ rfl) h

/-- Cozero complementation is equivalent to omitting the extra copy. -/
theorem cozero : CozeroComplementedSpace (Space v P C Q) ↔ C = true :=
  ⟨no_extra_of_cozero, cozero_of_no_extra⟩

end Space

end TopologyByExample.CoreBase
