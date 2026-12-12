/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# An H-space structure on an infinite cofinite space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal ContinuousMap

namespace TopologyByExample

/-- A finite-to-one multiplication with a strict unit on an infinite cofinite space. -/
theorem cofiniteTopology_admitsHSpace {α : Type*} [Infinite α] :
    AdmitsHSpaceStructure (CofiniteTopology α) := by
  classical
  let X := CofiniteTopology α
  let e : X := Classical.arbitrary X
  obtain ⟨f⟩ : Nonempty ((X × X) ≃ X) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk X)]
  let m : X × X → X := fun p ↦ if p.1 = e then p.2 else if p.2 = e then p.1 else f p
  have hm : Continuous m := by
    apply CofiniteTopology.continuous_of_isClosed_preimage_singleton
    intro x
    apply Set.Finite.isClosed
    refine ((finite_singleton (f.symm x)).insert (e, x) |>.insert (x, e)).subset ?_
    rintro ⟨a, b⟩ (h : m (a, b) = x)
    subst x
    simp only [m, mem_insert_iff, mem_singleton_iff]
    split_ifs with ha hb
    · exact .inr (.inl (by rw [ha]))
    · exact .inl (by rw [hb])
    · exact .inr (.inr (f.symm_apply_apply _).symm)
  let M : C(X × X, X) := ⟨m, hm⟩
  have l : M.comp ((ContinuousMap.const X e).prodMk (ContinuousMap.id X)) = ContinuousMap.id X := by
    ext1 x
    change m (e, x) = x
    simp [m]
  have r : M.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X e)) = ContinuousMap.id X := by
    ext1 x
    change m (x, e) = x
    by_cases h : x = e <;> simp [m, h]
  exact ⟨⟨{ hmul := M
            e := e
            hmul_e_e := by change m (e, e) = e; simp [m]
            eHmul := by rw [l]; exact HomotopyRel.refl _ _
            hmulE := by rw [r]; exact HomotopyRel.refl _ _ }⟩⟩

end TopologyByExample
