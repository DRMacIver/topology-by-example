/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Base
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.SigmaProduct.LargeIndex

/-!
# Sequences on countably supported functions

On a countable family of points only countably many coordinates can
vary. The neighbourhood filter relative to this family is therefore
countably generated. This gives the α₁ property, and the Fréchet–Urysohn
property follows from the group Σ-product theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace Function

namespace TopologyByExample.TightSigma

section Subspace

variable {I B : Type*} {P : (I → B) → Prop}

/-- Every subspace of the real Σ-product, or more generally of the
Σ-product of a second countable group, is Fréchet–Urysohn. -/
theorem frechet_of_support [AddGroup B] [TopologicalSpace B] [SecondCountableTopology B]
    (h : ∀ x, P x → (support x).Countable) : FrechetUrysohnSpace {x // P x} := by
  let j : {x // P x} → sigmaProduct I (Multiplicative B) :=
    fun x ↦ ⟨fun i ↦ Multiplicative.ofAdd (x.val i), h _ x.property⟩
  have hi : IsInducing j :=
    IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsInducing.subtypeVal
  exact hi.frechetUrysohnSpace

variable [Zero B] [TopologicalSpace B] [FirstCountableTopology B]

/-- Neighbourhoods of a point relative to a countable family are determined
by the countable union of the supports of the point and the family. -/
theorem countablyGenerated_of_support (h : ∀ x, P x → (support x).Countable)
    (x : {x // P x}) (s : Set {x // P x}) (hs : s.Countable) :
    (𝓝[s] x).IsCountablyGenerated := by
  let J := support x.val ∪ ⋃ y ∈ s, support y.val
  have hj : J.Countable := (h _ x.property).union (hs.biUnion fun y _ ↦ h _ y.property)
  have := hj.to_subtype
  let F (i : I) := comap (fun y : {x // P x} ↦ y.val i) (𝓝 (x.val i))
  have he : 𝓝[s] x = (⨅ i : J, F i.val) ⊓ 𝓟 s := by
    rw [nhdsWithin, nhds_subtype_eq_comap, nhds_pi, Filter.pi, comap_iInf]
    simp only [comap_comap]
    change (⨅ i : I, F i) ⊓ 𝓟 s = _
    refine le_antisymm (inf_le_inf_right _ (le_iInf fun i ↦ iInf_le _ i.val))
      (le_inf (le_iInf fun i ↦ ?_) inf_le_right)
    by_cases hi : i ∈ J
    · exact inf_le_left.trans (iInf_le (fun j : J ↦ F j.val) ⟨i, hi⟩)
    · have hx : x.val i = 0 := not_ne_iff.mp fun hx ↦ hi (.inl hx)
      refine inf_le_right.trans ?_
      intro U hu
      obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
      intro y hy
      apply hsub
      change y.val i ∈ V
      have hyi : y.val i = 0 := not_ne_iff.mp fun h' ↦ hi (.inr (mem_iUnion₂.mpr ⟨y, hy, h'⟩))
      rw [hyi, ← hx]
      exact mem_of_mem_nhds hv
  rw [he]
  unfold F
  infer_instance

/-- Every subspace of the Σ-product of first countable pointed spaces
has the α₁ property. -/
theorem alpha_of_support (h : ∀ x, P x → (support x).Countable) :
    Alpha.Space .one {x // P x} :=
  Alpha.of_countably_generated (countablyGenerated_of_support h)

end Subspace

/-- Restricting the exceptional coordinates preserves the Fréchet–Urysohn property. -/
theorem frechet : FrechetUrysohnSpace Space :=
  frechet_of_support fun _ hx ↦ hx.1

/-- The space with at most one exceptional coordinate is α₁. -/
theorem alpha : Alpha.Space .one Space :=
  alpha_of_support fun _ hx ↦ hx.1

end TopologyByExample.TightSigma
