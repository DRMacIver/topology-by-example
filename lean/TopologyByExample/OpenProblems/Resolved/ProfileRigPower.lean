/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigAction
public import TopologyByExample.OpenProblems.Resolved.ProfileRigDeform
import Mathlib.Tactic

/-!
# A deformation of the countable power

The individual actions from the full product can be placed on the
diagonal of the countable power. Conjugation remains continuous even
when the product has the auxiliary topology.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section

open SemiBoolean

namespace Family

variable {F : Family}

open J

/-- Put one acting group in each factor of the power. -/
def sectionMap (F : Family) : F.P →* (ℕ → F.Bundle) where
  toFun a i := shift (place F i (a i))
  map_one' := by funext i; simp
  map_mul' a b := by funext i; simp

/-- Read off those acting groups by a projection from the power. -/
def extract (F : Family) : (ℕ → F.Bundle) →* F.P where
  toFun g i := read F i (g i).h
  map_one' := by funext i; simp
  map_mul' a b := by funext i; simp

theorem retraction (a : F.P) : extract F (sectionMap F a) = a := by
  funext i
  exact read_place i (a i)

theorem read_discrete (F : Family) (i : ℕ) [TopologicalSpace (F.H i)]
    [DiscreteTopology (F.H i)] : Continuous (read F i) := by
  refine continuous_of_continuousAt_one _ fun U hu ↦ ?_
  rw [mem_map]
  refine mem_of_superset (basic_mem (i + 1)) fun g hg ↦ ?_
  change g.d.val i ∈ U
  rw [(hg.2.2.2 i (Nat.lt_succ_self _)).2]
  exact mem_of_mem_nhds hu

variable [t : TopologicalSpace F.P]

theorem on_places (h : F.Compatible t) (i : ℕ) (x : Places F) :
    Continuous fun p : F.P × F.Bundle ↦ p.2.a ((place F i (p.1 i))⁻¹ • x) := by
  have := h.group
  let φ : F.P →* F.J := (place F i).comp (Pi.evalMonoidHom F.H i)
  let act : MulAction F.P (Places F) := MulAction.compHom (Places F) φ
  have ho : ∀ x : Places F, ∀ᶠ a in 𝓝 (1 : F.P), a • x = x := fixed_place h i
  have hc : Continuous fun p : F.P × F.Bundle ↦ (p.2.a, p.1⁻¹) :=
    (continuous_a.comp continuous_snd).prodMk continuous_fst.inv
  refine ((continuous_eval ho x).comp hc).congr ?_
  intro q
  change q.2.a (place F i (q.1 i)⁻¹ • x) = _
  rw [map_inv]

theorem on_bundle (h : F.Compatible t) (i : ℕ) :
    Continuous fun p : F.P × F.Bundle ↦
      sectionMap F p.1 i * p.2 * (sectionMap F p.1 i)⁻¹ := by
  apply continuous_mk
  · intro x
    exact (on_places h i x).congr fun q ↦ by simp [sectionMap, shift]
  have hc : Continuous fun p : F.P × F.Bundle ↦ (p.1, p.2.h) :=
    continuous_fst.prodMk (continuous_h.comp continuous_snd)
  exact ((conjugation h i).comp hc).congr fun p ↦ by simp [sectionMap, shift]

/-- The auxiliary topology on the diagonal extends to a strictly coarser
Hausdorff group topology on the countable power. -/
theorem power (h : F.Compatible t) : ¬ IsMinimalGroup (ℕ → F.Bundle) := by
  have := h.group
  have := h.separated
  let td (i : ℕ) : TopologicalSpace (F.H i) := ⊥
  have hd (i : ℕ) : DiscreteTopology (F.H i) := ⟨rfl⟩
  have hr (i : ℕ) : Continuous fun g : ℕ → F.Bundle ↦ extract F g i :=
    (read_discrete F i).comp (continuous_h.comp (continuous_apply i))
  refine deform (extract F) (sectionMap F) retraction (continuous_le_rng h.coarser
    (continuous_pi hr)) ?_ ?_ ?_
  · intro hs
    have hc : Continuous fun a : F.P ↦ a 0 :=
      ((hr 0).comp hs).congr fun a ↦ congrFun (retraction a) 0
    exact h.strict (hc.continuousAt (isOpen_discrete ({1} : Set (F.H 0)) |>.mem_nhds rfl))
  · exact continuous_pi fun i ↦
      contShift.comp ((continuous_of_discreteTopology (f := place F i)).comp (hr i))
  exact continuous_pi fun i ↦ (on_bundle h i).comp
    (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd))

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
