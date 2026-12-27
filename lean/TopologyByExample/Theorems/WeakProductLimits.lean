/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductTests

/-!
# The empty marker record detects closure

If a projected net converges with empty marker record, the original
net converges to the lift of its limit on the retained coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {L : Type} (M : ∀ i, Markers (b i) L)
variable {Q : Set I} (c : Bool)

theorem tendsto_fill (hq : Q.Finite) {l : Filter (Space b)} {v : Test X L Q}
    (h : Tendsto (test M Q c) l (𝓝 v)) (hv : ∀ p, v.2.val p = false) :
    Tendsto id l (𝓝 (fill b hq v.1)) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  by_cases hi : i ∈ Q
  · rw [fill_in hq _ hi]
    exact ((continuous_apply (⟨i, hi⟩ : Q)).tendsto _).comp h.fst_nhds
  rw [fill_out hq _ hi]
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨F, hf⟩ := (M i).detects U hu
  have he (j : L) : ∀ᶠ z in l, z.val i ∉ (M i).patch j := by
    have hp := ((continuous_coord (b := fun _ ↦ false) (c, i, j)).tendsto _).comp h.snd_nhds
    rw [hv] at hp
    filter_upwards [hp.eventually (isOpen_discrete {false} |>.mem_nhds rfl)] with z hz
    intro hm
    exact Bool.false_ne_true ((show (record M Q c z).val (c, i, j) = false from hz).symm.trans
      ((record_true M Q c z _).mpr ⟨rfl, hi, hm⟩))
  exact ((eventually_all_finset F).mpr fun j _ ↦ he j).mono fun z hz ↦ hf _ hz

theorem lift_mem (hq : Q.Finite) {v : Test X L Q} {A : Set (Space b)}
    (ha : IsClosed A) (h : v ∈ closure (test M Q c '' A)) (hv : ∀ p, v.2.val p = false) :
    fill b hq v.1 ∈ A := by
  by_contra hn
  have ht := tendsto_fill M c hq (tendsto_comap (f := test M Q c) (x := 𝓝 v)) hv
  obtain ⟨S, hs, hS⟩ := mem_comap.mp (ht (ha.isOpen_compl.mem_nhds hn))
  obtain ⟨_, hu, z, hz, rfl⟩ := mem_closure_iff_nhds.mp h S hs
  exact hS hu hz

end TopologyByExample.WeakProduct
