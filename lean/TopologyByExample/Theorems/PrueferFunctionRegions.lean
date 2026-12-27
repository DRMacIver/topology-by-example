/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionNecessity
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Networks tested on subspaces of the domain

A cover of the finite subsets by second countable subspaces bounds
the network weight of the function space. Pull back a countable family
along each restriction map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals PointwiseFunctionSpace

variable {X : Type} [TopologicalSpace X]

/-- Restrict the domain of a pointwise function. -/
def restrict (R : Set X) (f : Cp X) : Cp R :=
  ⟨⟨fun x ↦ f.toFun x.val, f.toContinuousMap.continuous.comp continuous_subtypeVal⟩⟩

private theorem lift_mem {f : Cp X} {U : Set (Cp X)} (ho : IsOpen U) (hf : f ∈ U) :
    ∃ S : Finset X, ∀ R : Set X, ↑S ⊆ R →
      ∃ V : Set (Cp R), IsOpen V ∧ restrict R f ∈ V ∧ restrict R ⁻¹' V ⊆ U := by
  obtain ⟨S, B, hb, hs⟩ := exists_finset_nhds (ho.mem_nhds hf)
  refine ⟨S, fun R hR ↦ ?_⟩
  let u (x : S) : R := ⟨x.val, hR x.property⟩
  let V (x : S) := {g : Cp R | g.toFun (u x) ∈ interior (B x.val)}
  refine ⟨⋂ x, V x, isOpen_iInter_of_finite fun x ↦
    isOpen_interior.preimage (continuous_eval _),
    mem_iInter.mpr fun x ↦ mem_interior_iff_mem_nhds.mpr (hb x.val), ?_⟩
  intro g hg
  refine hs g fun x hx ↦ ?_
  exact interior_subset (show g.toFun x ∈ interior (B x) from
    mem_iInter.mp (show restrict R g ∈ ⋂ x, V x from hg) ⟨x, hx⟩)

theorem network_bound {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {I : Type} (hi : #I ≤ κ)
    (R : I → Set X) (hc : ∀ i, SecondCountableTopology (R i))
    (h : ∀ S : Finset X, ∃ i, ↑S ⊆ R i) : networkWeight (Cp X) ≤ κ := by
  have hn (i : I) : CountableNetwork (Cp (R i)) := by
    have := hc i
    have := CountableKNetwork.of_secondCountable (X := R i)
    exact countableNetwork CountableKNetwork.network inferInstance
  choose D hd hw using fun i ↦ (hn i).out
  let N (i : I) := (fun V ↦ restrict (R i) ⁻¹' V) '' D i
  refine (networkWeight_le_iff hκ).mpr ⟨⋃ i, N i, ?_, ?_⟩
  · intro f U ho hf
    obtain ⟨S, hs⟩ := lift_mem ho hf
    obtain ⟨i, hi⟩ := h S
    obtain ⟨V, hv, hfV, hs⟩ := hs _ hi
    obtain ⟨T, ht, hm, htV⟩ := hw i _ _ hv hfV
    exact ⟨_, mem_iUnion.mpr ⟨i, mem_image_of_mem _ ht⟩, hm, (preimage_mono htV).trans hs⟩
  have hc (i : I) : (N i).Countable := (hd i).image _
  exact (mk_iUnion_le N).trans ((mul_le_mul' hi
    (ciSup_le' fun i ↦ (hc i).le_aleph0.trans hκ)).trans_eq (mul_eq_self hκ))

end TopologyByExample.PrueferFunction
