/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Separate
public import TopologyByExample.Theorems.StationEdges.Main
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite regular returns to vertical segments in a chart

A compact model for each change of coordinates at a return suffices.
First put the prescribed levels in affine position, then separate all
remaining regular contacts by translating both ends of each together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type} [MetricSpace X] [CompactSpace X]
  {e : V → X} {f : X ≃ₜ X} {D U : Set V} {ε : ℝ}

/-- Given compactly supported chart models at all returns to a compact planar
set, make the returns with equal first coordinate regular, finite and at
distinct levels. The two changes of coordinates are arbitrarily small. -/
theorem position (he : IsOpenEmbedding e)
    (hd : IsCompact D) (hp : ∀ x ∈ D, x.2.1 = 0) (hu : IsOpen U)
    (hu' : ∀ x ∈ U, x.2.1 = 0 → x ∈ D)
    (hs : ∀ x ∈ D, ∀ y ∈ D, f (e x) = e y → x ∈ U ∧ y ∈ U)
    (hc : ∀ x ∈ D, ∀ y ∈ D, f (e x) = e y → ChartGerm e f x) (hε : 0 < ε) :
    ∃ P Q : V ≃ₜ V, Small P U ε ∧ Small Q U ε ∧
      (contacts D (f ∘ e ∘ P) (e ∘ Q)).Finite ∧
      InjOn (fun p : V × V ↦ p.1.1) (contacts D (f ∘ e ∘ P) (e ∘ Q)) ∧
      ∀ p ∈ contacts D (f ∘ e ∘ P) (e ∘ Q), Regular (f ∘ e ∘ P) (e ∘ Q) p.1 := by
  have hl : Lines D U (f ∘ e) e := fun ha hδ ↦
    Cancellation.Three.affine_stations he hd hp hu hs hc ha hδ
  have ht : pairs D (f ∘ e) e ⊆ U ×ˢ U := fun p h ↦ hs _ h.1.1 _ h.1.2 h.2
  have hf := f.continuous.comp he.continuous
  obtain ⟨d, hd', hd₀⟩ := control (hd.prod hd) hf he.continuous (hu.prod hu)
    (fun p h h' ↦ ht ⟨h, h'⟩)
  obtain ⟨P, Q, hP, hQ, hfin, hr⟩ := hl.regular hf he.continuous he.injective
    hd hp hu hu' ht (lt_min hd' (half_pos hε))
  have ht' : contacts D (f ∘ e ∘ P) (e ∘ Q) ⊆ U ×ˢ U :=
    fun p h ↦ hd₀ p h.1.1 _ _ (lt_min_iff.mp (hP.small _)).1
      (lt_min_iff.mp (hQ.small _)).1 h.2
  have hF := hf.comp P.continuous
  have hG := he.continuous.comp Q.continuous
  have hj := he.injective.comp Q.injective
  obtain ⟨P', Q', hP', hQ', hinj, hreg⟩ := separate hF hG
    ((f.injective.comp he.injective).comp P.injective) hj hd hp hu ht' hfin hr (half_pos hε)
  exact ⟨P'.trans P, Q'.trans Q,
    hP'.trans ⟨hP.inside, fun x ↦ (lt_min_iff.mp (hP.small x)).2⟩,
    hQ'.trans ⟨hQ.inside, fun x ↦ (lt_min_iff.mp (hQ.small x)).2⟩,
    finite_contacts hd hp (hF.comp P'.continuous) (hG.comp Q'.continuous)
      (hj.comp Q'.injective) hreg, hinj, hreg⟩

assert_standard_axioms position

end TopologyByExample.FixedPointIndex.StationContacts
