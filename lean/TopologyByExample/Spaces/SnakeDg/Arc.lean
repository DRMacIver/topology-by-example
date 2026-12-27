/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Fibre
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Closed sets meeting every vertical contain an arc

In the product of the base and the assigned coordinate the image
of the closed set contains the entire limit interval. All other
coordinates above that limit are uniquely determined.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open scoped _root_.OnePoint

/-- The pullback to the coding rectangle of the image in the base. -/
def shadow (H : Set Space) : Set (Codes × I) := BucketHandle.binaryCoding ⁻¹' (base '' H)

theorem closed_shadow {H : Set Space} (h : IsClosed H) : IsClosed (shadow H) :=
  ((h.isCompact.image base.continuous).isClosed).preimage BucketHandle.binaryCoding.continuous

variable {H : Set Space} {j : Transversal}

private theorem contains_interval (h : IsClosed H) (hs : j.val ⊆ shadow H) :
    ∀ r : I, ∃ x ∈ H, base x = (profile j).trace ∞ ∧ coord j x = r := by
  let p := profile j
  let f : Space → Base × I := fun x ↦ (base x, coord j x)
  have hf : IsClosed (f '' H) :=
    (h.isCompact.image (base.continuous.prodMk (coord j).continuous)).isClosed
  have hseq (n : ℕ) : (p.trace n, visit n) ∈ f '' H := by
    obtain ⟨x, hx, he⟩ := hs (p.seq.mem n)
    exact ⟨x, hx, Prod.ext he (prescribed_coord j n he)⟩
  let T := {r : I | (p.trace ∞, r) ∈ f '' H}
  have ht : IsClosed T := hf.preimage (continuous_const.prodMk continuous_id)
  have hsub : range (denseSeq I) ⊆ T := by
    rintro _ ⟨i, rfl⟩
    have hh := (OnePoint.continuous_iff_from_nat _).mp p.trace.continuous
    have hp : Tendsto (Nat.pair i) atTop atTop :=
      tendsto_atTop_mono (Nat.right_le_pair i) tendsto_id
    refine hf.mem_of_tendsto ((hh.comp hp).prodMk_nhds tendsto_const_nhds) ?_
    exact Eventually.of_forall fun m ↦ by
      simpa only [comp_apply, visit_pair] using hseq (Nat.pair i m)
  have hall := closure_minimal hsub ht
  rw [(denseRange_denseSeq I).closure_range] at hall
  intro r
  obtain ⟨x, hx, he⟩ := hall (mem_univ r)
  exact ⟨x, hx, congrArg Prod.fst he, congrArg Prod.snd he⟩

/-- A closed set whose shadow covers a transversal contains an arc. -/
theorem contains_arc (h : IsClosed H) (hs : j.val ⊆ shadow H) :
    ∃ K : Set Space, K ⊆ H ∧ Nonempty (K ≃ₜ I) := by
  let K := H ∩ base ⁻¹' {(profile j).trace ∞}
  have hk : IsClosed K := h.inter (isClosed_singleton.preimage base.continuous)
  have := isCompact_iff_compactSpace.mp hk.isCompact
  let f : K → I := fun x ↦ coord j x.val
  have hf : Continuous f := (coord j).continuous.comp continuous_subtypeVal
  have hi : Injective f := fun x y he ↦
    Subtype.ext ((profile j).injOn_fibre x.property.2 y.property.2 he)
  have he : Surjective f := by
    intro r
    obtain ⟨x, hx, hx', hr⟩ := contains_interval h hs r
    exact ⟨⟨x, hx, hx'⟩, hr⟩
  exact ⟨K, inter_subset_left,
    ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, he⟩) hf⟩⟩

end TopologyByExample.SnakeDg
