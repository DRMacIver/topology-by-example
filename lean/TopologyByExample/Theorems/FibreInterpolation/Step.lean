/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Cut
public import TopologyByExample.Theorems.FibreInterpolation.Thin

/-!
# Extending a narrow relation across one more closed piece

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X B : Type*} [MetricSpace X] [MetricSpace B] {d e : Projection X B}
  {H R T U V : Set (X × X)} {ε : ℝ} {A D E : Set B}

/-- On a neighbourhood of the next piece all points allowed by the last local
choice are still allowed by the accumulated relation. -/
def Ahead (d : Projection X B) (U T : Set (X × X)) (D : Set B) : Prop :=
  ∃ W, IsOpen W ∧ D ⊆ W ∧ ∀ b ∈ W, ∀ x ∈ d.part b, ∀ y, (x, y) ∈ T → (x, y) ∈ U

/-- Add one closed piece to the region of validity without spoiling the next join. -/
theorem extend_one [CompactSpace X]
    (ha : IsClosed A) (hd : IsClosed D) (he : IsClosed E) (hae : Disjoint A E)
    (hu : Thin H R ε U) (hU : ∀ b ∈ A, Admits (d.part b) (e.part b) U) (hf : Ahead d U T D)
    (hv : Thin H R ε V) (hV : ∀ b ∈ D, Admits (d.part b) (e.part b) V)
    (hs : ∃ W O, IsOpen W ∧ IsOpen O ∧ A ∩ D ⊆ W ∧
      ∀ b ∈ W, Switchable (d.part b) (e.part b) O T V) :
    ∃ Z, Thin H R ε Z ∧ (∀ b ∈ A ∪ D, Admits (d.part b) (e.part b) Z) ∧ Ahead d Z V E := by
  obtain ⟨W, O, hw, ho, hw', hsw⟩ := hs
  obtain ⟨W', hw'', hD, hag⟩ := hf
  let J := (W ∩ W') \ E
  have hJ : IsOpen J := (hw.inter hw'').sdiff he
  have hsub : A ∩ D ⊆ J :=
    fun _ h ↦ ⟨⟨hw' h, hD h.2⟩, fun e ↦ disjoint_left.mp hae h.1 e⟩
  obtain ⟨L, hl, hl₁, hl₂, hcut⟩ := d.cut ha hd he hJ ho hae
    (disjoint_left.mpr fun _ h ↦ h.2) hsub (fun b hb ↦ (hsw b hb.1.1).1)
  have hpq (x : X) : x ∈ closure L ∨ x ∈ Lᶜ :=
    (em (x ∈ L)).imp_left (fun h ↦ subset_closure h)
  refine ⟨join (closure L) Lᶜ U V, hu.joined hv isClosed_closure hl.isClosed_compl hpq,
    ?_, ?_⟩
  · intro b hb
    by_cases hbj : b ∈ J
    · obtain ⟨u, h⟩ := (hsw b hbj.1.1).2 _ _ isClosed_closure hl.isClosed_compl hpq
        (fun x hx hp hq ↦ (hcut x (by rwa [(d.mem x b).mp hx]) hp hq).2)
      exact ⟨u, fun x ↦ ⟨fun p ↦ hag b hbj.1.2 _ x.property _ ((h x).1 p), (h x).2⟩⟩
    rcases hb with hba | hbd
    · obtain ⟨u, h⟩ := hU b hba
      refine ⟨u, fun x ↦ ⟨fun _ ↦ h x, fun hx ↦ ?_⟩⟩
      have hq : d.q x ∈ A \ J := by rw [(d.mem _ _).mp x.property]; exact ⟨hba, hbj⟩
      exact (hx (hl₁ hq)).elim
    · obtain ⟨u, h⟩ := hV b hbd
      refine ⟨u, fun x ↦ ⟨fun hx ↦ ?_, fun _ ↦ h x⟩⟩
      have hq : d.q x ∈ (D \ J) ∪ E := by
        rw [(d.mem _ _).mp x.property]
        exact Or.inl ⟨hbd, hbj⟩
      exact (disjoint_left.mp hl₂ hx hq).elim
  · refine ⟨(d.q '' closure L)ᶜ, (isClosed_closure.isCompact.image d.cont).isClosed.isOpen_compl,
      ?_, ?_⟩
    · rintro _ hb ⟨x, hx, rfl⟩
      exact disjoint_left.mp hl₂ hx (Or.inr hb)
    · intro b hb x hx y hy
      exact ⟨fun hc ↦ (hb ⟨x, hc, (d.mem _ _).mp hx⟩).elim, fun _ ↦ hy⟩

end TopologyByExample.FibreInterpolation
