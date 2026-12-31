/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.TypeStar
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.SparseTwin005

/-!
# An obstruction to strong local homogeneity of products

A homeomorphism supported near one of two distinguishable points without
disjoint neighbourhoods cannot change a Hausdorff coordinate while fixing
the corresponding point over the other one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set

namespace TopologyByExample.StrongLocalProducts

variable {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]

variable [StronglyLocallyHomogeneousSpace (X × Y)]

private theorem constant_near [T2Space T] (hx : ¬ R1Space X) (y : Y) :
    ∃ b : X, ∀ f : X × Y → T, Continuous f → ∀ᶠ z in 𝓝 (b, y), f z = f (b, y) := by
  rw [r1Space_iff_specializes_or_disjoint_nhds] at hx
  push Not at hx
  obtain ⟨a, b, hn, hd⟩ := hx
  rw [specializes_iff_forall_open] at hn
  push Not at hn
  obtain ⟨U, huo, hb, ha⟩ := hn
  have hne : NeBot (𝓝 a ⊓ 𝓝 b) := ⟨fun he ↦ hd (disjoint_iff.mpr he)⟩
  refine ⟨b, fun f hf ↦ ?_⟩
  obtain ⟨V, hvo, hv, hsub, move⟩ :=
    StronglyLocallyHomogeneousSpace.out (b, y) (Prod.fst ⁻¹' U)
      (huo.preimage continuous_fst) hb
  filter_upwards [hvo.mem_nhds hv] with z hz
  obtain ⟨h, hyz, hfix⟩ := move (b, y) hv z hz
  have hay : h (a, y) = (a, y) := hfix _ fun hh ↦ ha (hsub hh)
  have hc : Continuous (fun x ↦ f (h (x, y))) :=
    hf.comp (h.continuous.comp (.prodMk_left y))
  have he : f (h (a, y)) = f (h (b, y)) :=
    tendsto_nhds_unique (hc.continuousAt.mono_left inf_le_left)
      (hc.continuousAt.mono_left inf_le_right)
  have he' : f (a, y) = f (b, y) :=
    tendsto_nhds_unique ((hf.comp (.prodMk_left y)).continuousAt.mono_left inf_le_left)
      ((hf.comp (.prodMk_left y)).continuousAt.mono_left inf_le_right)
  rw [hay, hyz] at he
  exact he.symm.trans he'

/-- If the first factor fails R₁, every continuous Hausdorff-valued function
on the second factor is locally constant. -/
theorem locallyConstant [T2Space T] (hx : ¬ R1Space X) {f : Y → T} (hf : Continuous f) :
    IsLocallyConstant f := by
  refine (IsLocallyConstant.iff_eventually_eq f).mpr fun y ↦ ?_
  obtain ⟨b, hb⟩ := constant_near (T := T) hx y
  exact (Continuous.prodMk_right b).continuousAt.eventually
    (hb (f ∘ Prod.snd) (hf.comp continuous_snd))

/-- A Hausdorff factor next to a non-R₁ factor must be discrete. -/
theorem discrete [T2Space Y] (hx : ¬ R1Space X) : DiscreteTopology Y :=
  discreteTopology_iff_forall_isOpen.mpr (locallyConstant hx (continuous_id (X := Y)))

/-- Every cozero set of the second factor is clopen if the first factor fails R₁. -/
theorem basicallyDisconnected (hx : ¬ R1Space X) : BasicallyDisconnectedSpace Y := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hU
  have hc : IsClopen (f ⁻¹' {0}) := (locallyConstant hx hf).isClopen_fiber 0
  rw [he] at hc
  have hu : IsClopen U := by simpa using hc.compl
  rw [hu.isClosed.closure_eq]
  exact hu.isOpen

private theorem move_slice [PreconnectedSpace X] (b x : X) (y : Y) :
    ∃ g : X × Y ≃ₜ X × Y, g (b, y) = (x, y) := by
  let p (a : X) := ∃ g : X × Y ≃ₜ X × Y, g (b, y) = (a, y)
  have hp : IsLocallyConstant p := by
    refine (IsLocallyConstant.iff_exists_open p).mpr fun a ↦ ?_
    obtain ⟨V, ho, ha, -, move⟩ :=
      StronglyLocallyHomogeneousSpace.out (a, y) univ isOpen_univ (mem_univ _)
    refine ⟨(fun w ↦ (w, y)) ⁻¹' V, ho.preimage (.prodMk_left y), ha, fun w hw ↦ ?_⟩
    obtain ⟨e, he, -⟩ := move (a, y) ha (w, y) hw
    apply propext
    constructor
    · rintro ⟨g, hg⟩
      exact ⟨g.trans e.symm, by rw [Homeomorph.trans_apply, hg, ← he, e.symm_apply_apply]⟩
    · rintro ⟨g, hg⟩
      exact ⟨g.trans e, by rw [Homeomorph.trans_apply, hg, he]⟩
  exact (hp.apply_eq_of_preconnectedSpace b x).mp ⟨Homeomorph.refl _, rfl⟩

/-- A non-R₁ preconnected factor admits only constant real functions. -/
theorem stronglyConnected [PreconnectedSpace X] [Nonempty Y] (hx : ¬ R1Space X) :
    StronglyConnectedSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨b, hb⟩ := constant_near (T := ℝ) hx y
  refine ⟨fun f ↦ ?_⟩
  have hl : IsLocallyConstant f := by
    refine (IsLocallyConstant.iff_eventually_eq f).mpr fun x ↦ ?_
    obtain ⟨e, he⟩ := move_slice b x y
    have ht : Tendsto (e.symm ∘ fun w ↦ (w, y)) (𝓝 x) (𝓝 (b, y)) := by
      simpa only [Function.comp_apply, ← he, e.symm_apply_apply] using
        (e.symm.continuous.comp (.prodMk_left y)).continuousAt (x := x) |>.tendsto
    filter_upwards [ht.eventually (hb (fun z ↦ f (e z).1)
      (f.continuous.comp (continuous_fst.comp e.continuous)))] with w hw
    simpa only [Function.comp_apply, e.apply_symm_apply, he] using hw
  exact hl.apply_eq_of_preconnectedSpace

end TopologyByExample.StrongLocalProducts
