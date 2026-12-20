/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Petals
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.BridgeLocal
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Tactic.TypeStar

/-!
# Uniform contractions in a countable bouquet

A pointed contraction on a neighbourhood of the basepoint acts simultaneously
in every coordinate. The punctured petal containing each other point supplies
the remaining local null homotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.PilotPetals

open WedgeAt LocalHomotopy

variable {X : Type*} [TopologicalSpace X] {o : X} {A : Set X}

/-- The same part of every petal. -/
def tube (o : X) (A : Set X) : Set (Space o) := coord ⁻¹' A

omit [TopologicalSpace X] in
/-- A tube over a pointed subset contains the root. -/
theorem root_mem_tube (ho : o ∈ A) : root o ∈ tube o A := ho

/-- Open subsets give open tubes. -/
theorem open_tube (o : X) (ha : IsOpen A) : IsOpen (tube o A) := ha.preimage continuous_coord

omit [TopologicalSpace X] in
private theorem proj_mem (ho : o ∈ A) (z : tube o A) (i : ℕ) : proj i z.val ∈ A := by
  rcases proj_cases i z.val with h | h
  · rw [h]; exact ho
  · rw [h]; exact z.property

/-- Apply a pointed contraction in the common coordinate and all petal coordinates. -/
theorem pointed_tube (ho : o ∈ A) (H : PointedContraction (⟨o, ho⟩ : A)) :
    Nonempty (PointedContraction (⟨root o, root_mem_tube ho⟩ : tube o A)) := by
  let f (u : I × tube o A) := H.map (u.1, ⟨coord u.2.val, u.2.property⟩)
  let g (u : I × tube o A) (i : ℕ) := H.map (u.1, ⟨proj i u.2.val, proj_mem ho u.2 i⟩)
  have hf : Continuous f := H.map.continuous.comp (continuous_fst.prodMk
    ((continuous_coord.comp (continuous_subtypeVal.comp continuous_snd)).subtype_mk _))
  have hg (i : ℕ) : Continuous fun u ↦ g u i := H.map.continuous.comp (continuous_fst.prodMk
    (((continuous_proj i).comp (continuous_subtypeVal.comp continuous_snd)).subtype_mk _))
  have hfix (t : I) (z : tube o A) (i : ℕ) (h : proj i z.val = o) :
      (g (t, z) i).val = o := by
    have e : (⟨proj i z.val, proj_mem ho z i⟩ : A) = ⟨o, ho⟩ := Subtype.ext h
    change (H.map (t, ⟨proj i z.val, proj_mem ho z i⟩)).val = o
    rw [e, H.fixed]
  have he (u : I × tube o A) : ((f u).val, fun i ↦ (g u i).val) ∈ ⋃ i, range (point o i) := by
    obtain ⟨i, x, h⟩ := cover u.2.val
    refine mem_iUnion.mpr ⟨i, (f u).val, Prod.ext rfl (funext fun j ↦ ?_)⟩
    change (if j = i then (f u).val else o) = (g u j).val
    rcases eq_or_ne j i with rfl | hn
    · rw [ite_eq_left rfl]
      have eq : coord u.2.val = proj j u.2.val := by rw [← h, coord_petal, proj_petal]
      exact congrArg Subtype.val (congrArg H.map (Prod.ext rfl (Subtype.ext eq)))
    · rw [ite_eq_right hn]
      have eq : o = proj j u.2.val := by rw [← h, proj_petal_ne hn]
      exact (hfix u.1 u.2 j eq.symm).symm
  let F : I × tube o A → tube o A := fun u ↦
    ⟨⟨((f u).val, fun i ↦ (g u i).val), he u⟩, (f u).property⟩
  have hF : Continuous F := ((hf.subtypeVal.prodMk
    (continuous_pi fun i ↦ (hg i).subtypeVal)).subtype_mk _).subtype_mk _
  refine ⟨⟨⟨F, hF⟩, ?_, ?_, ?_⟩⟩
  · intro z
    refine Subtype.ext (Subtype.ext (Prod.ext (congrArg Subtype.val (H.start _)) ?_))
    apply funext
    intro i
    change (g (0, z) i).val = proj i (root o)
    rw [proj_root]
    exact congrArg Subtype.val (H.start _)
  · intro z
    refine Subtype.ext (Subtype.ext (Prod.ext (congrArg Subtype.val (H.finish _)) ?_))
    exact funext fun i ↦ congrArg Subtype.val (H.finish _)
  · intro t
    refine Subtype.ext (Subtype.ext (Prod.ext (congrArg Subtype.val (H.fixed t)) ?_))
    apply funext
    intro i
    let z : tube o A := ⟨root o, root_mem_tube ho⟩
    change (g (t, z) i).val = proj i (root o)
    rw [proj_root]
    exact hfix t z i (proj_root o i)

/-- A pointed contraction exhibits contractibility. -/
theorem contractible_pointed {p : X} (H : PointedContraction p) : ContractibleSpace X := by
  apply (contractible_iff_id_nullhomotopic X).mpr
  exact ⟨p, ⟨ContinuousMap.Homotopy.symm {
    toFun := H.map
    continuous_toFun := H.map.continuous
    map_zero_left := H.start
    map_one_left := H.finish }⟩⟩

/-- A pointed neighbourhood of the basepoint yields one of the root. -/
theorem pointed_root (h : ∃ A : Set X, IsOpen A ∧
    ∃ ho : o ∈ A, Nonempty (PointedContraction (⟨o, ho⟩ : A))) :
    ∃ V : Set (Space o), IsOpen V ∧ ∃ hv : root o ∈ V,
      Nonempty (PointedContraction (⟨root o, hv⟩ : V)) := by
  obtain ⟨A, ha, ho, ⟨H⟩⟩ := h
  exact ⟨_, open_tube o ha, root_mem_tube ho, pointed_tube ho H⟩

/-- The uniform contraction at the root and petal contractions elsewhere. -/
theorem semiContractible [T1Space X] (hx : SemiContractible X)
    (h : ∃ A : Set X, IsOpen A ∧ ∃ ho : o ∈ A, Nonempty (PointedContraction (⟨o, ho⟩ : A))) :
    SemiContractible (Space o) := by
  intro z
  by_cases hz : z = root o
  · subst z
    obtain ⟨V, hv, hr, ⟨H⟩⟩ := pointed_root h
    have := contractible_pointed H
    exact ⟨V, hv.mem_nhds hr, (id_nullhomotopic _).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩
  obtain ⟨i, x, rfl⟩ := cover z
  refine PilotBridge.pull_id hx (petal o i) (proj i) (continuous_petal o i) (continuous_proj i)
    (petal o i x) ?_
  have hn : proj i (petal o i x) ≠ o := by
    rw [proj_petal]
    exact fun e ↦ hz (e.symm ▸ petal_root o i)
  have ht : proj i ⁻¹' {o}ᶜ ∈ 𝓝 (petal o i x) :=
    (isOpen_compl_singleton.preimage (continuous_proj i)).mem_nhds hn
  filter_upwards [ht] with y hy
  exact petal_proj hy

end TopologyByExample.PilotPetals
