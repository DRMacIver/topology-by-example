/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.EmbeddingHeredity
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Contractible open bases in arbitrary products

For locally contractible factors and a nonempty product, the exact condition
is that at most finitely many factors fail to contract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LocalHomotopy

variable {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Contractions can run simultaneously in every factor. -/
theorem contractible_product (h : ∀ i, ContractibleSpace (Y i)) :
    ContractibleSpace (∀ i, Y i) := by
  choose x hx using fun i => (contractible_iff_id_nullhomotopic (Y i)).mp (h i)
  let H := fun i => (hx i).some
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨x, ⟨{
    toFun := fun p i => H i (p.1, p.2 i)
    continuous_toFun := continuous_pi fun i => (H i).continuous.comp
      (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd))
    map_zero_left := fun f => funext fun i => (H i).map_zero_left (f i)
    map_one_left := fun f => funext fun i => (H i).map_one_left (f i)
  }⟩⟩

private theorem contractible_box (V : ∀ i, Set (Y i))
    (h : ∀ i, ContractibleSpace (V i)) :
    ContractibleSpace {x : ∀ i, Y i | ∀ i, x i ∈ V i} := by
  let e : {x : ∀ i, Y i | ∀ i, x i ∈ V i} ≃ₜ (∀ i, V i) := {
    toFun := fun x i => ⟨x.val i, x.property i⟩
    invFun := fun y => ⟨fun i => (y i).val, fun i => (y i).property⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl
    continuous_toFun := continuous_pi fun i =>
      ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
    continuous_invFun := (continuous_pi fun i =>
      continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _
  }
  have := contractible_product h
  exact e.contractibleSpace

/-- Include all exceptional coordinates in the finite support of a basic box. -/
theorem localContractible_product (h : ∀ i, LocalContractible (Y i))
    (hf : {i | ¬ ContractibleSpace (Y i)}.Finite) : LocalContractible (∀ i, Y i) := by
  classical
  intro x U hu
  obtain ⟨W, hwu, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  let E := (F : Set ι) ∪ {i | ¬ ContractibleSpace (Y i)}
  have shrink (i : ι) : ∃ S : Set (Y i), x i ∈ S ∧ IsOpen S ∧
      (i ∈ F → S ⊆ V i) ∧ (i ∉ E → S = univ) ∧ ContractibleSpace S := by
    by_cases hi : i ∈ F
    · obtain ⟨S, hm, hop, hsub, hc⟩ := h i _ _ ((hv i hi).1.mem_nhds (hv i hi).2)
      exact ⟨S, mem_of_mem_nhds hm, hop, fun _ => hsub, fun he => (he (.inl hi)).elim, hc⟩
    by_cases hc : ContractibleSpace (Y i)
    · exact ⟨univ, trivial, isOpen_univ, fun he => (hi he).elim, fun _ => rfl,
        (Homeomorph.Set.univ _).contractibleSpace⟩
    obtain ⟨S, hm, hop, -, hS⟩ := h i (x i) univ univ_mem
    exact ⟨S, mem_of_mem_nhds hm, hop, fun he => (hi he).elim, fun he => (he (.inr hc)).elim, hS⟩
  choose S hm hop hsub he hS using shrink
  have hbox : IsOpen {y : ∀ i, Y i | ∀ i, y i ∈ S i} := by
    have eq : {y : ∀ i, Y i | ∀ i, y i ∈ S i} = E.pi S := by
      ext y
      refine ⟨fun hy i _ => hy i, fun hy i => ?_⟩
      by_cases hi : i ∈ E
      · exact hy i hi
      rw [he i hi]
      exact trivial
    rw [eq]
    exact isOpen_set_pi (F.finite_toSet.union hf) fun i _ => hop i
  exact ⟨_, hbox.mem_nhds hm, hbox, fun _ hy => hwu (hs fun i hi => hsub i hi (hy i)),
    contractible_box _ hS⟩

/-- Every unrestricted coordinate is a retract of the contractible neighbourhood. -/
theorem finite_exceptions [Nonempty (∀ i, Y i)] (h : LocalContractible (∀ i, Y i)) :
    {i | ¬ ContractibleSpace (Y i)}.Finite := by
  classical
  obtain ⟨x⟩ := ‹Nonempty (∀ i, Y i)›
  obtain ⟨W, hw, -, -, hc⟩ := h x univ univ_mem
  rw [nhds_pi, Filter.mem_pi] at hw
  obtain ⟨F, hf, U, hu, hs⟩ := hw
  refine hf.subset fun i hi => Classical.byContradiction fun hn => hi ?_
  have his (z : Y i) : Function.update x i z ∈ W := by
    apply hs
    intro j hj
    rw [Function.update_of_ne (show j ≠ i from fun he => hn (he ▸ hj))]
    exact mem_of_mem_nhds (hu j)
  let f : C(Y i, W) := ⟨fun z => ⟨_, his z⟩, by
    refine Continuous.subtype_mk (continuous_pi fun j => ?_) _
    by_cases he : j = i
    · subst j
      simp only [Function.update_self]
      exact continuous_id
    simp only [Function.update_of_ne he]
    exact continuous_const⟩
  let g : C(W, Y i) := ⟨fun y => y.val i, (continuous_apply i).comp continuous_subtypeVal⟩
  exact contractibleSpace_of_retract f g fun z => Function.update_self _ _ _

/-- Local contractibility for a nonempty product of locally contractible factors. -/
theorem localContractible_product_iff [Nonempty (∀ i, Y i)]
    (h : ∀ i, LocalContractible (Y i)) :
    LocalContractible (∀ i, Y i) ↔ {i | ¬ ContractibleSpace (Y i)}.Finite :=
  ⟨finite_exceptions, localContractible_product h⟩

/-- A contractible locally contractible space has the same local property in its
countable power. -/
theorem localContractible_power {X : Type*} [TopologicalSpace X]
    [hc : ContractibleSpace X] (h : LocalContractible X) : LocalContractible (ℕ → X) :=
  localContractible_product (Y := fun _ : ℕ => X) (fun _ => h)
    (finite_empty.subset fun _ hn => (hn hc).elim)

end TopologyByExample.LocalHomotopy
