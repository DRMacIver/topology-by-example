/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.AxisBase
import TopologyByExample.OpenProblems.Resolved.SigmaCommute
import TopologyByExample.OpenProblems.Resolved.SigmaLaw

/-!
# A nonhomogeneous Dieudonné completion

This answers Arhangel'skii and Hušek's Problem 10.10 in Recent Progress II,
p. 43 (TBE-OP-1995). We use a Boolean group times the countably supported
subgroup Σ of a binary cube. The closure of the Σ-axis in the completion
is compact by sequential compactness, as in the solution to TBE-OP-4578.

Take a cluster point of the bits that are on through a countable ordinal
and off thereafter. From any proposed ω₁-sized base at this point, pick
a row at each stage which can be switched on while staying inside the
prescribed neighborhood, with the initial segment already on. The clopen
set of AxisClopen meets every member of the proposed base and misses the
axis. Its indicator extends over the completion, a contradiction.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Filter
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.Resolved.Marker
open TopologyByExample.OpenProblems.Resolved.Amplifier

noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.Axis

/-- Turn on all bits through α. -/
private def initial (b : Bit) (α : OmegaOne) : S OmegaOne :=
  SigmaProduct.pad (Iic α) (OmegaOne.countable_Iic α) (fun _ ↦ b)

private theorem initial_on (b : Bit) {α β : OmegaOne} (h : β ≤ α) :
    (initial b α).val β = b :=
  SigmaProduct.padFun_of_mem (fun _ : ↥(Iic α) ↦ b) h

variable {M : Type} [TopologicalSpace M] {e : X → M}

private theorem choose_row (he : Continuous e) {s : S OmegaOne} {V : Set M}
    (hv : V ∈ 𝓝 (e (1, s))) :
    ∃ i, ∃ g ∈ mark label i, e (g, s) ∈ V := by
  have hc : Continuous (fun g : G label ↦ e (g, s)) :=
    he.comp (continuous_id.prodMk continuous_const)
  have hw : {g : G label | e (g, s) ∈ V} ∈ 𝓝 (1 : G label) :=
    hc.continuousAt.preimage_mem_nhds hv
  obtain ⟨_, ⟨F, rfl⟩, hf⟩ := (basis label).nhds_one_hasBasis.mem_iff.mp hw
  obtain ⟨g, hg, hn⟩ := hit (U := label) (i := F) (F := F) Subset.rfl
  exact ⟨F, g, hg, hf hn⟩

/-- The point at the end of the initial segments needs more than ω₁
neighborhoods in any local base. -/
public theorem large (he : IsDieudonneCompletion X M e) :
    ∃ z : M, ¬ ∃ V : OmegaOne → Set M, (∀ ξ, V ξ ∈ 𝓝 z) ∧
      ∀ U ∈ 𝓝 z, ∃ ξ, V ξ ⊆ U := by
  classical
  let k (s : S OmegaOne) := e (1, s)
  have hk : Continuous k := he.2.1.continuous.comp (continuous_const.prodMk continuous_id)
  have hK := compact_closure he.1.2 k hk
  obtain ⟨b, hb⟩ := exists_ne (1 : Bit)
  let a (α : OmegaOne) := k (initial b α)
  obtain ⟨z, hz, hcl⟩ := hK.exists_clusterPt (f := map a atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall fun α ↦
      subset_closure (mem_range_self (f := k) (initial b α)))))
  refine ⟨z, ?_⟩
  rintro ⟨V, hv, hbase⟩
  have pick (ξ : OmegaOne) :
      ∃ α ≥ ξ, ∃ i, ∃ g ∈ mark label i, e (g, initial b α) ∈ V ξ := by
    have hf := clusterPt_iff_frequently.mp hcl _ (interior_mem_nhds.mpr (hv ξ))
    obtain ⟨α, hα, hm⟩ := frequently_atTop.mp (frequently_map.mp hf) ξ
    exact ⟨α, hα, choose_row he.2.1.continuous (mem_interior_iff_mem_nhds.mp hm)⟩
  choose α hα r g hg hV using pick
  let f := (lit r b).indicator (fun _ ↦ (1 : ℝ))
  obtain ⟨F, hF, hFe⟩ := he.2.2.2 ℝ f
    ⟨inferInstance, inferInstance, rfl, inferInstance⟩
    ((lit_clopen r b hb).continuous_indicator continuous_const)
  have hz0 : F z = 0 := by
    refine closure_minimal (t := {m | F m = 0}) ?_
      (isClosed_eq hF continuous_const) hz
    rintro _ ⟨s, rfl⟩
    change F (e (1, s)) = 0
    rw [hFe]
    exact indicator_of_notMem (dark r b s) _
  obtain ⟨ξ, hξ⟩ := hbase {m | F m < 1} ((isOpen_lt hF continuous_const).mem_nhds
    (x := z) (show F z < 1 by rw [hz0]; exact zero_lt_one))
  have h1 : (g ξ, initial b (α ξ)) ∈ lit r b :=
    ⟨ξ, hg ξ, fun _ _ h ↦ initial_on b (h.trans (hα ξ))⟩
  have hlt : F (e (g ξ, initial b (α ξ))) < 1 := hξ (hV ξ)
  rw [hFe, show f (g ξ, initial b (α ξ)) = 1 from indicator_of_mem h1 _] at hlt
  exact lt_irrefl _ hlt

/-- TBE-OP-1995 has a negative answer even for Hausdorff Boolean groups. -/
public theorem op1995 : ¬ ArhangelskiiHusekDieudonneCompletionGroupHomogeneous := by
  intro h
  have : T2Space (G label) := hausdorff proper
  let _ : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
  have : T35Space X := {}
  obtain ⟨M, t, e, he⟩ := has_completion X
  have := he.1.1
  obtain ⟨z, hz⟩ := large he
  obtain ⟨L, hL⟩ := h X M e inferInstance inferInstance he (e 1) z
  apply hz
  rw [← hL]
  exact base_at ⟨he.2.1.isInducing, he.2.2.1⟩ L

end TopologyByExample.OpenProblems.Resolved.Axis
