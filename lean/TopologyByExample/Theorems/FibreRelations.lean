/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Order.Filter.CountableInter

/-!
# Closed relations on families of fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FibreHomotopy

noncomputable section

variable {X ι T : Type*} [TopologicalSpace X] [TopologicalSpace T]

/-- Each closed set contains or misses a whole fibre, eventually. -/
def Saturated (S : ι → Set X) (l : Filter ι) : Prop :=
  ∀ A : Set X, IsClosed A → ∀ᶠ i in l, ∀ x ∈ S i, ∀ y ∈ S i, x ∈ A → y ∈ A

variable {S : ι → Set X} {l : Filter ι} [CountableInterFilter l]

/-- A compact, second-countable parameter allows all slices of a
closed relation to be tested at once. -/
theorem Saturated.slices (hs : Saturated S l) [CompactSpace T]
    [SecondCountableTopology T] [RegularSpace T] {R : Set (T × X)} (hR : IsClosed R) :
    ∀ᶠ i in l, ∀ t : T, ∀ x ∈ S i, ∀ y ∈ S i, (t, x) ∈ R → (t, y) ∈ R := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis T
  let test (U : Set T) := Prod.snd '' (R ∩ Prod.fst ⁻¹' closure U)
  have closed (U : Set T) : IsClosed (test U) :=
    isClosedMap_snd_of_compactSpace _ (hR.inter (isClosed_closure.preimage continuous_fst))
  have h : ∀ᶠ i in l, ∀ U ∈ B, ∀ x ∈ S i, ∀ y ∈ S i, x ∈ test U → y ∈ test U :=
    (eventually_countable_ball hc).mpr fun U _ ↦ hs _ (closed U)
  filter_upwards [h] with i hi
  intro t x hx y hy htx
  by_contra hty
  have ho : IsOpen ((fun u ↦ (u, y)) ⁻¹' Rᶜ) :=
    hR.isOpen_compl.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨A, ha, hcl, has⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hty)
  obtain ⟨U, hu, htu, hua⟩ := hb.mem_nhds_iff.mp ha
  obtain ⟨⟨u, z⟩, ⟨hr, hz⟩, rfl⟩ := hi U hu x hx y hy
    ⟨(t, x), ⟨htx, subset_closure htu⟩, rfl⟩
  exact has (closure_minimal hua hcl hz) hr

/-- A second-countable Hausdorff observation of a continuous family
is simultaneously constant along the fibres, eventually. -/
theorem Saturated.constant (hs : Saturated S l) [CompactSpace T]
    [SecondCountableTopology T] [RegularSpace T]
    {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y] [T1Space Y]
    {F : T × X → Y} (hf : Continuous F) :
    ∀ᶠ i in l, ∀ t : T, ∀ x ∈ S i, ∀ y ∈ S i, F (t, x) = F (t, y) := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Y
  have h : ∀ᶠ i in l, ∀ U ∈ B, ∀ t : T, ∀ x ∈ S i, ∀ y ∈ S i,
      (t, x) ∈ F ⁻¹' Uᶜ → (t, y) ∈ F ⁻¹' Uᶜ :=
    (eventually_countable_ball hc).mpr fun U hu ↦
      hs.slices ((hb.isOpen hu).isClosed_compl.preimage hf)
  filter_upwards [h] with i hi
  intro t x hx y hy
  by_contra hne
  obtain ⟨U, hu, hU, hsub⟩ := hb.mem_nhds_iff.mp
    (isClosed_singleton.isOpen_compl.mem_nhds hne)
  exact hi U hu t y hy x hx (fun h ↦ hsub h rfl) hU

end

end TopologyByExample.FibreHomotopy
