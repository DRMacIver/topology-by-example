/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFanFilter
public import TopologyByExample.Theorems.AlphaOpenTraces
import all TopologyByExample.Theorems.AlphaOpenCodes
import Mathlib.Topology.Baire.Lemmas

/-!
# A Gδ family of neighbourhoods forces isolation

In a T₁ space the codes for cofinite neighbourhoods of x are dense in
the cylinder through x. A Gδ family containing them must include two
sets intersecting only at x. This works both for open neighbourhoods and
for arbitrary neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [T1Space X] {x : X}

/-- No restriction on cardinality is needed. -/
theorem isolated_of_gdelta {S : Set (X → Bool)} (hs : IsGδ S)
    (ho : ∀ z : X → Bool, z x = true → IsOpen {y | z y = true} → z ∈ S)
    (hn : ∀ z ∈ S, z x = true → {y | z y = true} ∈ 𝓝 x) : IsOpen ({x} : Set X) := by
  classical
  let g (b : Bool) (z : X → Bool) (y : X) := if y = x then true else decide (z y = b)
  have hg (b) : Continuous (g b) := by
    refine continuous_pi fun y ↦ ?_
    by_cases h : y = x
    · simp only [g, ite_eq_left h]
      exact continuous_const
    simp only [g, ite_eq_right h]
    exact (continuous_of_discreteTopology (f := fun a : Bool ↦ decide (a = b))).comp
      (continuous_apply y)
  have hx (b z) : g b z x = true := ite_eq_left rfl
  have hd (b) : Dense (g b ⁻¹' S) := by
    intro z
    let u (F : Finset X) (y : X) := if y ∈ F then z y else b
    have hu : Tendsto u atTop (𝓝 z) := by
      refine tendsto_pi_nhds.mpr fun y ↦ tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop ({y} : Finset X)] with F hF
      exact (ite_eq_left (show y ∈ F from hF (Finset.mem_singleton_self y))).symm
    refine isClosed_closure.mem_of_tendsto hu (Eventually.of_forall fun F ↦
      subset_closure (ho _ (hx b (u F)) ?_))
    rw [← isClosed_compl_iff]
    apply Set.Finite.isClosed
    refine F.finite_toSet.subset fun y hy ↦ by_contra fun h ↦ ?_
    apply hy
    change y ∉ F at h
    simp [g, u, h]
  obtain ⟨z, ht, hf⟩ := (Dense.inter_of_Gδ (hs.preimage (hg true)) (hs.preimage (hg false))
    (hd true) (hd false)).nonempty
  refine isOpen_iff_mem_nhds.mpr ?_
  intro a ha
  rw [show a = x from ha]
  refine mem_of_superset (inter_mem (hn _ ht (hx _ _)) (hn _ hf (hx _ _))) ?_
  rintro y ⟨hy, hy'⟩
  by_contra he
  change y ≠ x at he
  simp only [g, mem_ofPred_eq, ite_eq_right he, decide_eq_true_eq] at hy hy'
  exact Bool.noConfusion (hy.symm.trans hy')

/-- A Gδ neighbourhood filter detects isolated points in any T₁ space. -/
theorem isolated_of_gdelta_neighbourhoodCodes (hs : IsGδ (neighbourhoodCodes x)) :
    IsOpen ({x} : Set X) :=
  isolated_of_gdelta hs (fun _ hz ho ↦ ho.mem_nhds hz) fun _ h _ ↦ h

/-- A T₁ topology which is Gδ under a surjective enumeration is discrete. -/
theorem discrete_of_gdelta_openCodes {f : ℕ → X} (hf : Surjective f)
    (ha : IsGδ (openCodes f)) : DiscreteTopology X := by
  have hc : Continuous (fun z : X → Bool ↦ z ∘ f) :=
    continuous_pi fun i ↦ continuous_apply (f i)
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    isolated_of_gdelta (ha.preimage hc) (fun z _ ho ↦ ⟨_, ho, rfl⟩) ?_
  rintro z ⟨U, hu, he⟩ hz
  have he' : {y | z y = true} = U := (preimage_injective.mpr hf) he
  rw [he']
  exact hu.mem_nhds (he'.subset hz)

end TopologyByExample.Alpha
