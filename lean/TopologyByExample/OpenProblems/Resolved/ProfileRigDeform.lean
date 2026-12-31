/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigInput
import Mathlib.Tactic

/-!
# Changing the topology on a retract

If the conjugation action is continuous with the coarser topology on
the acting group, the coarser topology extends to the split extension.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section

private theorem pull {G M : Type} [Group G] [TopologicalSpace M] [T2Space M]
    (i : G → M) (hi : Injective i) (m : M × M → M) (r : M → M) (hm : Continuous m)
    (hr : Continuous r) (hm' : ∀ g h, m (i g, i h) = i (g * h)) (hr' : ∀ g, r (i g) = i g⁻¹) :
    @IsTopologicalGroup G (TopologicalSpace.induced i inferInstance) _ ∧
    @T2Space G (TopologicalSpace.induced i inferInstance) := by
  let := TopologicalSpace.induced i inferInstance
  have ci : Continuous i := continuous_induced_dom
  refine ⟨{ continuous_mul := continuous_induced_rng.mpr ?_
            continuous_inv := continuous_induced_rng.mpr ?_ },
    T2Space.of_injective_continuous hi ci⟩
  · exact (hm.comp ((ci.comp continuous_fst).prodMk (ci.comp continuous_snd))).congr
      (fun q ↦ hm' q.1 q.2)
  exact (hr.comp ci).congr hr'

/-- If a continuous epimorphism has a discontinuous section with continuous
conjugation action and continuous composite back to the source, then the
source is not minimal. Give the section the topology of the target and
retain the old topology on the kernel. -/
theorem deform {G H : Type} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H] [T2Space G] [T2Space H]
    (p : G →* H) (s : H →* G) (he : ∀ a, p (s a) = a) (hp : Continuous p)
    (hs : ¬ Continuous s) (hc : Continuous (s ∘ p))
    (ha : Continuous fun q : H × G ↦ s q.1 * q.2 * (s q.1)⁻¹) :
    ¬ IsMinimalGroup G := by
  let r (g : G) := g * (s (p g))⁻¹
  let i (g : G) := (r g, p g)
  have hi : Injective i := by
    intro g h e
    have e₁ : r g = r h := congrArg Prod.fst e
    have e₂ : p g = p h := congrArg Prod.snd e
    unfold r at e₁
    rwa [e₂, mul_left_inj] at e₁
  have hc' : Continuous i := (continuous_id.mul hc.inv).prodMk hp
  let act (a : H) (g : G) := s a * g * (s a)⁻¹
  let M (q : (G × H) × (G × H)) := (q.1.1 * act q.1.2 q.2.1, q.1.2 * q.2.2)
  let I (q : G × H) := (act q.2⁻¹ q.1⁻¹, q.2⁻¹)
  have hm : Continuous M :=
    (continuous_fst.fst.mul (ha.comp (continuous_fst.snd.prodMk continuous_snd.fst))).prodMk
      (continuous_fst.snd.mul continuous_snd.snd)
  have hi' : Continuous I := (ha.comp (continuous_snd.inv.prodMk continuous_fst.inv)).prodMk
    continuous_snd.inv
  have hm' (g h : G) : M (i g, i h) = i (g * h) := by
    simp only [M, i, r, act, map_mul, Prod.mk.injEq, and_true]
    group
  have hi'' (g : G) : I (i g) = i g⁻¹ := by
    simp only [I, i, r, act, map_inv, Prod.mk.injEq, and_true]
    group
  obtain ⟨hg, ht⟩ := pull i hi M I hm hi' hm' hi''
  intro hmin
  have hst : Continuous[_, TopologicalSpace.induced i inferInstance] s := by
    apply continuous_induced_rng.mpr
    have h : i ∘ s = fun a ↦ ((1 : G), a) := funext fun a ↦ by simp [i, r, he]
    rw [h]
    exact continuous_const.prodMk continuous_id
  rw [hmin.2.2 _ (continuous_iff_le_induced.mp hc') hg ht] at hst
  exact hs hst

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
