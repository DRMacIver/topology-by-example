/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerCorrection
public import TopologyByExample.Spaces.SplitPowerAdvance
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Rectangles for vertical corrections

Near the current image choose a clopen horizontal neighbourhood
and a vertical neighbourhood. On their product the protected
vertical tests are constant, also after the current inverse map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Vertical

variable {M X L J : Type} [TopologicalSpace M] [TopologicalSpace X] {T : Tests M L}
  {S : Tests X J} {c : Control S}

theorem window [ZeroDimensionalSpace M] [T1Space M] (n : ℕ) (f : (vertical T c).Move)
    {p : M × X} (hp : p.2 ∈ c.H) {B : Set M} (hb : B.Finite) (hn : p.1 ∉ B) :
    ∃ U : Set M, IsClopen U ∧ p.1 ∈ U ∧ U ⊆ Bᶜ ∧
      ∃ V ∈ 𝓝 (f.map p).2, ∀ g : (vertical T c).Move,
        EqOn g.map id (U ×ˢ V)ᶜ → (vertical T c).Agree n f (post f g) := by
  let q := f.map p
  have hq : q.2 ∈ c.H := (core f p).mpr hp
  let W := {z : M × X | (∀ j, c.time j ≤ n → S.read z.2 j = S.read q.2 j) ∧
    ∀ j, c.time j ≤ n → S.read (f.map.symm z).2 j = S.read p.2 j}
  have hw : W ∈ 𝓝 q := by
    have ht : Tendsto f.map.symm (𝓝 q) (𝓝 p) := by
      simpa [q] using f.map.symm.continuous.tendsto q
    exact inter_mem ((continuous_snd.tendsto q).eventually (c.quiet q.2 hq n))
      (((continuous_snd.tendsto p).comp ht).eventually (c.quiet p.2 hp n))
  obtain ⟨A, ha, V, hv, h⟩ := mem_nhds_prod_iff.mp hw
  change A ∈ 𝓝 (f.map p).1 at ha
  rw [fst f p] at ha
  obtain ⟨U, ⟨hu, hp'⟩, hs⟩ := (nhds_basis_isClopen p.1).mem_iff.mp
    (inter_mem ha (hb.isClosed.isOpen_compl.mem_nhds hn))
  refine ⟨U, hu, hp', fun _ hm ↦ (hs hm).2, V, hv, fun g hg ↦ ?_⟩
  have h' : U ×ˢ V ⊆ W := fun _ ht ↦ h ⟨(hs ht.1).1, ht.2⟩
  apply agree
  · intro j hj t
    exact (preserve hg (fun z ↦ S.read z.2 j)
      (fun _ hz ↦ (h' hz).1 j hj.le) (f.map t)).symm
  intro j hj t
  have he := preserve hg (fun z ↦ S.read (f.map.symm z).2 j)
    (fun _ hz ↦ (h' hz).2 j hj.le) (g.map.symm t)
  rw [Homeomorph.apply_symm_apply] at he
  exact he

end Vertical

end TopologyByExample.MartinPower
