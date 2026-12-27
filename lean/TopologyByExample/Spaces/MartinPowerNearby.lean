/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerWindow

/-!
# Vertical adjustment for varying source and target

Allow the first coordinate to vary as well as the two vertical
values. This permits the same lemma to be used for a backward step
at a point that has yet to be chosen.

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

theorem through {H V : Set X} {x y z : X}
    (hx : CanMove H z x V) (hy : CanMove H z y V) : CanMove H x y V := by
  obtain ⟨u, hu, hfu, hmu⟩ := hx
  obtain ⟨v, hv, hfv, hmv⟩ := hy
  refine ⟨u.symm.trans v, by simp [← hu, hv], fun a ha ↦ ?_, fun a ↦ ?_⟩
  · have he : u.symm a = a := u.symm_apply_eq.mpr (hfu ha).symm
    exact (congrArg v he).trans (hfv ha)
  have he := hmu (u.symm a)
  rw [Homeomorph.apply_symm_apply] at he
  exact (hmv _).trans he.symm

theorem kept (f g : (vertical T c).Move) {U B : Set M} (hs : U ⊆ Bᶜ)
    {V : Set X} (hg : EqOn g.map id (U ×ˢ V)ᶜ) :
    EqOn (post f g).map f.map (Prod.fst ⁻¹' B) := by
  intro p hp
  refine hg (show f.map p ∉ U ×ˢ V from ?_)
  exact fun h ↦ hs ((fst f p) ▸ h.1) hp

theorem nearby [ZeroDimensionalSpace M] [T1Space M] (n : ℕ) (f : (vertical T c).Move)
    {p : M × X} (hp : p.2 ∈ c.H) {B : Set M} (hb : B.Finite) (hn : p.1 ∉ B) :
    ∀ᶠ z in 𝓝 (p, (f.map p).2), z.1.2 ∈ c.H → z.2 ∈ c.H →
      ∃ g : (vertical T c).Move, (vertical T c).Agree n f g ∧
        g.map z.1 = (z.1.1, z.2) ∧ EqOn g.map f.map (Prod.fst ⁻¹' B) := by
  obtain ⟨U, hu, hp', hs, V, hv, hw⟩ := window n f hp hb hn
  have hO := c.moves _ ((core f p).mpr hp) V hv
  have ht := (continuous_snd.comp (f.map.continuous.comp continuous_fst)).tendsto
    (p, (f.map p).2)
  have ht' := (continuous_fst.comp continuous_fst).tendsto (p, (f.map p).2)
  filter_upwards [ht.eventually hO, (continuous_snd.tendsto _).eventually hO,
    ht'.eventually (hu.isOpen.mem_nhds hp')] with z h1 h2 hm hz hy
  have h : CanMove c.H (f.map z.1).2 z.2 V :=
    through (h1 ((core f _).mpr hz)) (h2 hy)
  obtain ⟨g, hg, hout⟩ := correction T c hu h
  refine ⟨post f g, hw g hout, ?_, kept f g hs hout⟩
  have he := hg z.1.1 hm
  rw [← fst f z.1, Prod.mk.eta, fst f z.1] at he
  exact he

end Vertical

end TopologyByExample.MartinPower
