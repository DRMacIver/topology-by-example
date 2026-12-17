/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import HSFormal.Layer003
public import HSFormal.Layer004
public import HSFormal.Layer006
public import HSFormal.Layer007
public import HSFormal.Layer009
public import HSFormal.Layer010
public import HSFormal.Layer012
public import HSFormal.Layer014
public import HSFormal.Layer018
public import HSFormal.Layer021
public import HSFormal.Layer022
public import HSFormal.Layer023
public import HSFormal.Layer025
public import HSFormal.Layer027
public import TopologyByExample.OpenProblems.Resolved.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.Consolidated.ExternalHilbertSmith

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ExternalHilbertSmith`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HilbertSmith/Actions.lean
section _Consolidated_001

/-!
# The effective and free formulations of Hilbert–Smith

We translate p-adic exclusion for charted spaces into the effective action formulation. A free
action on a connected manifold would in particular be effective.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open TopologicalSpace
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.HilbertSmith

private theorem nonempty_chartedSpace {M : Type} [TopologicalSpace M] {n : ℕ}
    (h : IsMetricNManifold n M) : Nonempty (ChartedSpace (EuclideanSpace ℝ (Fin n)) M) := by
  classical
  choose U hU hx he using h.2.2
  let incl (x : M) : OpenPartialHomeomorph (U x) M :=
    (⟨U x, hU x⟩ : Opens M).openPartialHomeomorphSubtypeCoe ⟨⟨x, hx x⟩⟩
  let modelChart (x : M) : U x ≃ₜ EuclideanSpace ℝ (Fin n) :=
    (Classical.choice (he x)).trans (PiLp.homeomorph 2 fun _ : Fin n => ℝ).symm
  let charts (x : M) : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)) :=
    (incl x).symm.trans (modelChart x).toOpenPartialHomeomorph
  refine ⟨⟨Set.range charts, charts, ?_, fun x => Set.mem_range_self x⟩⟩
  intro x
  simp [charts, incl, hx]

/-- Exclusion of faithful actions of Mathlib's p-adic integers implies the effective action
formulation for any topological copy of that group. -/
theorem effective_of_padicExclusion (h : HSFormal.PadicExclusion) :
    HilbertSmithConjectureEffective := by
  intro p n hp _ G _ _ M _ hG hM hconn
  rintro ⟨act, hcont, hone, hmul, hkernel⟩
  let : Fact p.Prime := ⟨hp⟩
  let : T2Space M := hM.1
  let : SecondCountableTopology M := hM.2.1
  let : ConnectedSpace M := hconn
  obtain ⟨charted⟩ := nonempty_chartedSpace hM
  let : ChartedSpace (EuclideanSpace ℝ (Fin n)) M := charted
  obtain ⟨e, he⟩ := exists_equiv p G hG
  have hzero : e 0 = 1 := by
    apply mul_left_cancel (a := e 0)
    simpa using (he 0 0).symm
  let : AddAction ℤ_[p] M :=
    { vadd := fun a x => act (e a) x
      zero_vadd := fun x => by
        change act (e 0) x = x
        rw [hzero, hone]
      add_vadd := fun a b x => by
        change act (e (a + b)) x = act (e a) (act (e b) x)
        rw [he, hmul] }
  let : ContinuousVAdd ℤ_[p] M := ⟨hcont.comp (e.continuous.prodMap continuous_id)⟩
  apply h p n M
  constructor
  intro a b hab
  apply e.injective
  have hk : (e b)⁻¹ * e a = 1 := hkernel _ fun x => by
    have habx : act (e a) x = act (e b) x := hab x
    rw [hmul, habx, ← hmul, inv_mul_cancel, hone]
  calc
    e a = e b * ((e b)⁻¹ * e a) := by rw [← mul_assoc, mul_inv_cancel, one_mul]
    _ = e b := by rw [hk, mul_one]

/-- On a connected manifold, every free action is effective. -/
theorem free_of_effective (h : HilbertSmithConjectureEffective) :
    HilbertSmithConjectureFree := by
  intro p n hp hn G _ _ M _ hG hM hconn
  rintro ⟨act, hcont, hone, hmul, hfree⟩
  let : ConnectedSpace M := hconn
  obtain ⟨x⟩ := (inferInstance : Nonempty M)
  exact h p n hp hn G M hG hM hconn
    ⟨act, hcont, hone, hmul, fun g hg => hfree g x (hg x)⟩

end TopologyByExample.HilbertSmith

end
end _Consolidated_001

-- Source: HilbertSmith/Results.lean
section _Consolidated_002

/-!
# Excluding effective and free p-adic actions on connected manifolds

Both conclusions use the action on the given space, with the original topology.
A free action on a nonempty manifold would be effective.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.HilbertSmith

/-- TBE-OP-0028. The p-adic integers cannot act continuously and effectively. -/
theorem effective : HilbertSmithConjectureEffective :=
  effective_of_padicExclusion padicExclusion

/-- TBE-OP-0114. In particular the p-adic integers cannot act continuously and freely. -/
theorem free : HilbertSmithConjectureFree :=
  free_of_effective effective

end TopologyByExample.HilbertSmith

end
end _Consolidated_002
