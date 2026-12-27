/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Extension
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UrysohnsLemma

/-!
# Homotopy extension into compact neighbourhood extensors

For a closed pair in a compact Hausdorff space, extend first over a
neighbourhood of the prescribed homotopy and of its initial map. Scaling
time by a continuous cutoff extends the homotopy on the whole pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- Paste maps defined on two closed sets. -/
theorem paste {A B : Set Z} (ha : IsClosed A) (hb : IsClosed B)
    {f g : Z → X} (hf : ContinuousOn f A) (hg : ContinuousOn g B)
    (h : ∀ z ∈ A, z ∈ B → f z = g z) :
    ∃ k : Z → X, ContinuousOn k (A ∪ B) ∧ EqOn k f A ∧ EqOn k g B := by
  classical
  let k := A.piecewise f g
  have hf' : EqOn k f A := fun _ hz ↦ piecewise_eq_of_mem _ _ _ hz
  have hg' : EqOn k g B := by
    intro z hz
    by_cases hA : z ∈ A
    · exact (hf' hA).trans (h z hA hz)
    · exact piecewise_eq_of_notMem _ _ _ hA
  exact ⟨k, (hf.congr hf').union_of_isClosed (hg.congr hg') ha hb, hf', hg'⟩

variable [CompactSpace Z] [T2Space Z]

/-- Neighbourhood extension using total functions continuous on designated sets. -/
theorem CompactANE.extend (hX : CompactANE X) {A : Set Z} (ha : IsClosed A)
    {f : Z → X} (hf : ContinuousOn f A) :
    ∃ (U : Set Z) (F : Z → X), IsOpen U ∧ A ⊆ U ∧ ContinuousOn F U ∧ EqOn F f A := by
  classical
  obtain ⟨U, hu, hsub, F, hF, he⟩ := hX Z A ha _ hf.domRestrict
  refine ⟨U, fun z ↦ if h : z ∈ U then F ⟨z, h⟩ else f z, hu, hsub, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hF.congr fun z ↦ ?_
    change _ = dite _ _ _
    rw [dite_eq_left z.property]
  · intro z hz
    exact (dite_eq_left (hsub hz)).trans (he z hz (hsub hz))

/-- Homotopy extension into a neighbourhood extensor, on a closed pair
inside a compact Hausdorff space. -/
theorem CompactANE.deform (hX : CompactANE X) {A B : Set Z}
    (ha : IsClosed A) (hb : IsClosed B) {g : Z → X} (hg : ContinuousOn g B)
    {H : I × Z → X} (hH : ContinuousOn H (univ ×ˢ A))
    (h0 : ∀ z ∈ A, H (0, z) = g z) :
    ∃ L : I × Z → X, ContinuousOn L (univ ×ˢ B) ∧
      (∀ z ∈ B, L (0, z) = g z) ∧ ∀ t : I, ∀ z ∈ A, L (t, z) = H (t, z) := by
  have ha' : IsClosed ((univ : Set I) ×ˢ A) := isClosed_univ.prod ha
  have hb' : IsClosed (({0} : Set I) ×ˢ B) := isClosed_singleton.prod hb
  obtain ⟨k, hk, hkH, hkg⟩ := paste ha' hb' hH
    (hg.comp continuous_snd.continuousOn (fun _ h ↦ h.2)) (by
      rintro ⟨t, z⟩ hz ⟨ht, -⟩
      obtain rfl : t = 0 := ht
      exact h0 z hz.2)
  obtain ⟨V, F, hv, hV, hF, he⟩ := hX.extend (ha'.union hb') hk
  obtain ⟨_, U, -, hu, hi, hU, hs⟩ :=
    generalized_tube_lemma isCompact_univ ha.isCompact hv (subset_union_left.trans hV)
  obtain ⟨φ, hφ₀, hφ₁, hφ⟩ := exists_continuous_zero_one_of_isClosed
    hu.isClosed_compl ha (disjoint_compl_left.mono_right hU)
  let a : Z → I := fun z ↦ ⟨φ z, hφ z⟩
  have hc : Continuous a := φ.continuous.subtype_mk _
  have h1 (z : Z) (hz : z ∉ U) : a z = 0 := Subtype.ext (hφ₀ hz)
  let p : I × Z → I × Z := fun z ↦ (z.1 * a z.2, z.2)
  have hp : Continuous p := (continuous_fst.mul (hc.comp continuous_snd)).prodMk continuous_snd
  have hmem : MapsTo p (univ ×ˢ B) V := by
    rintro ⟨t, z⟩ hz
    by_cases hu' : z ∈ U
    · exact hs ⟨hi (mem_univ _), hu'⟩
    · exact hV (.inr ⟨show t * a z = 0 by rw [h1 z hu', mul_zero], hz.2⟩)
  refine ⟨F ∘ p, hF.comp hp.continuousOn hmem, fun z hz ↦ ?_, fun t z hz ↦ ?_⟩
  · have h : (0, z) ∈ ({0} : Set I) ×ˢ B := ⟨rfl, hz⟩
    have hp0 : p (0, z) = (0, z) := Prod.ext (zero_mul _) rfl
    exact (congrArg F hp0).trans ((he (.inr h)).trans (hkg h))
  · have h : (t, z) ∈ (univ : Set I) ×ˢ A := ⟨mem_univ _, hz⟩
    have ha1 : a z = 1 := Subtype.ext (hφ₁ hz)
    have hpt : p (t, z) = (t, z) := Prod.ext (show t * a z = t by rw [ha1, mul_one]) rfl
    exact (congrArg F hpt).trans ((he (.inl h)).trans (hkH h))

end TopologyByExample.MaltsevCompact
