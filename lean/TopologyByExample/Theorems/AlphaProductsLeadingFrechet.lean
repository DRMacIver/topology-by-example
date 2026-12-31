/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingResult
public import TopologyByExample.Theorems.AlphaProductsLeadingSelections
public import TopologyByExample.Theorems.CountableNetworkProducts
public import TopologyByExample.Theorems.LocalCountabilityImplications
public import TopologyByExample.Cardinals.LocalTightness

/-!
# Fréchet behaviour on powers and their dense subspaces

A dense Fréchet subspace provides a convergent sequence moving in any
prescribed coordinate. This supplies the nonroot labels needed to match
countable traces. Countable tightness then recovers the Fréchet property
of the full power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countably tight space is Fréchet if it can reproduce its countable
neighbourhood traces in a Fréchet space. -/
theorem CountableTraces.frechet [CountablyTightSpace X] (h : CountableTraces X Y)
    (hy : FrechetUrysohnSpace Y) : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨B, hb, hc, hB⟩ := CountablyTightSpace.out A x hx
  let S := insert x B
  let p : S := ⟨x, mem_insert _ _⟩
  obtain ⟨f, -, hf⟩ := h S (hc.insert x) p
  let C := (Subtype.val : S → X) ⁻¹' B
  have hC : p ∈ closure C := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
    refine closure_mono ?_ hB
    exact fun z hz ↦ ⟨⟨z, mem_insert_of_mem _ hz⟩, hz, rfl⟩
  have hcont : ContinuousAt f p := tendsto_iff_comap.mpr hf.le
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image hcont hC)
  choose v hv he using hu
  have ht' : Tendsto v atTop (𝓝 p) := by
    rw [hf, tendsto_comap_iff, show f ∘ v = u from funext he]
    exact ht
  exact ⟨fun n ↦ (v n).val, fun n ↦ hb (hv n), tendsto_subtype_rng.mp ht'⟩

namespace Leading

variable [T1Space X] {r : X} {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*}

/-- Powers of the label space and the group agree on the Fréchet property
if the nonroot labels are isolated. -/
theorem power_frechet_iff (I : Type*) (ho : ∀ z : X, z ≠ r → IsOpen {z})
    (e : ℕ ≃ {x : X // x ≠ r}) :
    FrechetUrysohnSpace (I → Group e) ↔ FrechetUrysohnSpace (I → X) := by
  obtain ⟨f, hf⟩ := dense_embedding (e := e) ho dense_univ
  refine ⟨fun _ ↦ (IsEmbedding.piMap fun _ : I ↦
    IsEmbedding.subtypeVal.comp hf).isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  intro A x hx
  obtain ⟨g, hg, -, he⟩ := power_coordinates x
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (mem_closure_image hg.continuousAt hx)
  choose v hv h using hu
  refine ⟨v, hv, ?_⟩
  rw [he, tendsto_comap_iff, show g ∘ v = u from funext h]
  exact ht

variable [Countable I] [Nonempty I] {D : Set (I → Group e)}

omit [T1Space X] in
private theorem tight_power (I : Type*) [Countable I] [Nonempty I]
    (e : ℕ ≃ {x : X // x ≠ r}) : CountablyTightSpace (I → Group e) := by
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat I
  let f (x : I → Group e) := x ∘ invFun c
  let g (y : ℕ → Group e) := y ∘ c
  have he : LeftInverse g f := fun x ↦ funext fun i ↦ congrArg x (leftInverse_invFun hc i)
  have hf : Continuous f := continuous_pi fun i ↦ continuous_apply (invFun c i)
  have hg : Continuous g := continuous_pi fun i ↦ continuous_apply (c i)
  have : CountableNetwork (ℕ → Group e) :=
    CountableNetwork.power_iff.mpr CountableNetwork.of_countable
  have : CountableNetwork (I → Group e) :=
    CountableNetwork.of_isInducing (he.isEmbedding hg hf).isInducing
  have : LocallyCountableNetwork (I → Group e) := LocallyCountableNetwork.of_global
  exact Cardinals.tightness_of_locallyCountableNetwork

/-- No dense subset of a nonempty countable power can be Fréchet unless
the full power is. -/
theorem dense_power_frechet_iff (hd : Dense D) :
    FrechetUrysohnSpace D ↔ FrechetUrysohnSpace (I → Group e) := by
  refine ⟨fun h ↦ ?_, fun _ ↦ IsInducing.subtypeVal.frechetUrysohnSpace⟩
  by_cases hn : IsOpen ({r} : Set X)
  · have := discrete_of_root hn e
    infer_instance
  obtain ⟨y, hy⟩ := hd.nonempty
  let p : D := ⟨y, hy⟩
  let i := Classical.arbitrary I
  let O := (eval i : (I → Group e) → Group e) ⁻¹' {y i}ᶜ
  have ho : IsOpen O := isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
  have hO : Dense O := Dense.preimage (dense_compl_singleton_iff_not_open.mpr
    (fun h ↦ no_isolated hn e ⟨y i, h⟩)) (isOpenMap_eval i)
  have hm : p ∈ closure ((Subtype.val : D → I → Group e) ⁻¹' O) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
      image_preimage_eq_inter_range, Subtype.range_coe]
    exact (hO.inter_of_isOpen_left hd ho) _
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
  have ht' : Tendsto (fun n ↦ (u n).val i) atTop (𝓝 (y i)) :=
    tendsto_pi_nhds.mp (tendsto_subtype_rng.mp ht) i
  obtain ⟨v, hv⟩ := labels_of_sequence ht' (Eventually.of_forall hu)
  have := tight_power I e
  exact (dense_traces hd hv).frechet h

end Leading

end TopologyByExample.Alpha
