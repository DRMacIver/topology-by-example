/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemOrdinals
public import TopologyByExample.Spaces.LadderSystemMetric

/-!
# Pressing down at a stationary set of tips

A choice of one rung on each ladder gives a regressive function.
Over an ordinal in its stationary fibre there are only countably
many possible labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Ladders

open Set Order Cardinal

variable {Γ T : Type} [LinearOrder Γ] [WellFoundedLT Γ] [IsRegularCardinalOrder Γ]
  {S : Set Γ} (L : Ladders S) (tag : ℕ → T)

theorem regressive_not_separated (A : Data S (Γ × T))
    (hp : ∀ i n, (A.s i n).1 < i.val) (ht : ∀ i n, (A.s i n).2 = tag n)
    (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) :
    ¬ A.Separated univ := by
  classical
  rintro ⟨f, hf⟩
  let r (a : Γ) := if h : a ∈ S then (A.s ⟨a, h⟩ (f ⟨a, h⟩)).1 else a
  have hr (a : Γ) (ha : a ∈ S) : r a < a := by
    simp only [r, dite_eq_left ha]
    exact hp _ _
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton hc.ne' hs hr
  let D := S ∩ r ⁻¹' {b}
  let i (a : D) : S := ⟨a.val, a.property.1⟩
  have he (a : D) : A.s (i a) (f (i a)) = (b, tag (f (i a))) := by
    refine Prod.ext ?_ (ht _ _)
    have ha : r a.val = b := a.property.2
    simp only [r, dite_eq_left a.property.1] at ha
    exact ha
  have hinj : Function.Injective (f ∘ i) := by
    intro x y h
    have heq := hf (i x) trivial (i y) trivial _ le_rfl _ le_rfl
      ((he x).trans ((congrArg (fun n ↦ (b, tag n)) h).trans (he y).symm))
    exact Subtype.ext (congrArg (fun z : S ↦ (z.val : Γ)) heq)
  have : Countable D := hinj.countable
  exact hc.not_ge ((Order.cof_le hb.isCofinal).trans (mk_le_aleph0 (α := D)))

theorem not_separated (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) :
    ¬ (L.system tag).Separated univ :=
  regressive_not_separated tag (L.system tag) (fun i ↦ (L i).below)
    (fun _ _ ↦ rfl) hc hs

theorem not_pointCountable (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) :
    ¬ HasPointCountableBase (L.system tag).Space :=
  fun h ↦ L.not_separated tag hc hs ((L.system tag).metrizable_iff.mp h.metrizable)

theorem not_metaLindelof (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) :
    ¬ MetaLindelofSpace (L.system tag).Space :=
  fun h ↦ L.not_separated tag hc hs ((L.system tag).metrizable_iff.mp
    ((L.system tag).metaLindelof_iff.mp h))

end TopologyByExample.LadderSystems.Ladders
