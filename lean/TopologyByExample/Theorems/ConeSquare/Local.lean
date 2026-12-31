/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.ConeMap
public import TopologyByExample.Theorems.LocalHomotopyProduct
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Open contractible bases in cones

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function
open scoped unitInterval

namespace TopologyByExample.ConeSquare.ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  [CompactSpace K] [T2Space X] {v : X} (c : ConeMap K v)

include c in
/-- Points whose entire radial segment lies in an open set form an open
contractible neighbourhood of the vertex. -/
theorem vertex_basis (U : Set X) (hu : U ∈ 𝓝 v) :
    ∃ S ∈ 𝓝 v, IsOpen S ∧ S ⊆ U ∧ ContractibleSpace S := by
  obtain ⟨W, hw, ho, hv⟩ := mem_nhds_iff.mp hu
  obtain ⟨s, hc, he⟩ := c.scaling
  have h1 (x : X) : s (1, x) = x := by
    obtain ⟨z, rfl⟩ := c.onto x
    rw [he, one_mul]
  have h0 (x : X) : s (0, x) = v := by
    obtain ⟨z, rfl⟩ := c.onto x
    rw [he, zero_mul]
    exact (c.apex _).mpr rfl
  let S := {x | ∀ t : I, s (t, x) ∈ W}
  have hvs : v ∈ S := by
    obtain ⟨k⟩ := c.nonempty
    intro t
    have eq := (c.apex (0, k)).mpr rfl
    rw [← eq, he, mul_zero, eq]
    exact hv
  have hop : IsOpen S := by
    refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
    have hsub : (univ : Set I) ×ˢ {x} ⊆ s ⁻¹' W := by
      rintro ⟨t, y⟩ ⟨-, rfl : y = x⟩
      exact hx t
    obtain ⟨A, B, -, hb, ha, hxb, h⟩ := generalized_tube_lemma isCompact_univ
      isCompact_singleton (ho.preimage hc) hsub
    exact mem_of_superset (hb.mem_nhds (hxb rfl)) fun y hy t =>
      h (show (t, y) ∈ A ×ˢ B from ⟨ha trivial, hy⟩)
  refine ⟨S, hop.mem_nhds hvs, hop, fun x hx => hw ((h1 x) ▸ hx 1), ?_⟩
  have stable (p : I × S) : s (unitInterval.symm p.1, p.2.val) ∈ S := by
    intro t
    have h := p.2.property (t * unitInterval.symm p.1)
    obtain ⟨z, hz⟩ := c.onto p.2.val
    rw [← hz, he, he, ← mul_assoc]
    rwa [← hz, he] at h
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨v, hvs⟩, ⟨{
    toFun := fun p => ⟨_, stable p⟩
    continuous_toFun := (hc.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      continuous_snd.subtypeVal)).subtype_mk _
    map_zero_left := fun x => Subtype.ext ?_
    map_one_left := fun x => Subtype.ext ?_
  }⟩⟩
  · exact (congrArg (fun t => s (t, x.val)) unitInterval.symm_zero).trans (h1 x.val)
  · exact (congrArg (fun t => s (t, x.val)) unitInterval.symm_one).trans (h0 x.val)

include c in
/-- Away from the apex the parametrisation sends open sets homeomorphically
onto open sets. -/
theorem patch (S : Set (I × K)) (ho : IsOpen S) (hs : ∀ z ∈ S, c.point z ≠ v) :
    IsOpen (c.point '' S) ∧ Nonempty (S ≃ₜ (c.point '' S)) := by
  let P := c.point '' S
  have hq := c.continuous.isClosedMap.isQuotientMap c.continuous c.onto
  have pre : c.point ⁻¹' P = S := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro w ⟨z, hz, he⟩
    exact c.unique z w he (mt (c.apex z).mpr (hs z hz)) ▸ hz
  have hp : IsOpen P := hq.isOpen_preimage.mp (pre.symm ▸ ho)
  have hr := hq.restrictPreimage_isOpen hp
  have inj : Injective (P.restrictPreimage c.point) := by
    intro a b he
    have ha : a.val ∈ S := pre ▸ a.property
    exact Subtype.ext (c.unique _ _ (congrArg Subtype.val he) (mt (c.apex _).mpr (hs _ ha)))
  let e := Equiv.ofBijective _ ⟨inj, hr.surjective⟩
  have hc : Continuous e.symm := hr.continuous_iff.mpr (by
    change Continuous (e.symm ∘ e)
    rw [e.symm_comp_self]
    exact continuous_id)
  have g : (c.point ⁻¹' P) ≃ₜ P := ⟨e, hr.continuous, hc⟩
  exact ⟨hp, ⟨(Homeomorph.setCongr pre.symm).trans g⟩⟩

include c in
/-- The cone on a compact locally contractible space is locally contractible. -/
theorem locallyContractible (hi : LocalHomotopy.LocalContractible I)
    (hk : LocalHomotopy.LocalContractible K) : LocalHomotopy.LocalContractible X := by
  intro x U hu
  by_cases hx : x = v
  · subst x
    exact c.vertex_basis U hu
  obtain ⟨z, rfl⟩ := c.onto x
  have hn : ({v}ᶜ : Set X) ∈ 𝓝 (c.point z) := isClosed_singleton.isOpen_compl.mem_nhds hx
  obtain ⟨S, hm, ho, hs, hc⟩ := hi.prod hk z _
    (c.continuous.continuousAt.preimage_mem_nhds (inter_mem hu hn))
  obtain ⟨hp, ⟨e⟩⟩ := c.patch S ho (fun _ h => (hs h).2)
  exact ⟨_, hp.mem_nhds (mem_image_of_mem _ (mem_of_mem_nhds hm)), hp,
    image_subset_iff.mpr fun _ h => (hs h).1, e.symm.contractibleSpace⟩

end TopologyByExample.ConeSquare.ConeMap
