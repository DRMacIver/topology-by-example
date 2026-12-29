/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Local
import TopologyByExample.Theorems.FixedPointPanel.Cover
import Mathlib.Topology.Connected.Clopen

/-!
# Panel chains in continuous families of charts

Apply the local construction after cutting out stationary
intervals. In a connected family, the equivalence class of every
arc under finite chains of panel changes is both open and closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick

variable {X T : Type} [TopologicalSpace X] [TopologicalSpace T] {O : Set X}

private theorem near_switch [T2Space X] {F : T → E → X} {W : Set E}
    (he : ∀ u, IsOpenEmbedding (F u)) (hf : Continuous fun p : T × E ↦ F p.1 p.2)
    (t : T) (hW : IsOpen W) (hfix : ∀ u x, x ∈ W → F u x = F t x)
    (h₀ : axis 0 ∈ W) (h₁ : axis 1 ∈ W)
    (hO : IsOpen O) (ho : ∀ s ∈ Ioo (0 : ℝ) 1, axis s ∉ W → F t (axis s) ∈ O) :
    ∀ᶠ u in 𝓝 t, Switch O (F t ∘ axis) (F u ∘ axis) 0 1 := by
  let U := Ioo (0 : ℝ) 1 ∩ (F t ∘ axis) ⁻¹' O
  have hU : IsOpen U := isOpen_Ioo.inter
    (hO.preimage ((he t).continuous.comp continuous_axis))
  refine switch_cover (τ := fun u ↦ F u ∘ axis) hU (hW.preimage continuous_axis) h₀ h₁ ?_
    (fun u s hs ↦ (hfix u _ hs).symm) ?_
  · intro s hs
    by_cases hw : axis s ∈ W
    · exact Or.inr hw
    have hs' : s ∈ Ioo (0 : ℝ) 1 := by
      refine ⟨hs.1.lt_of_ne fun h ↦ hw (h ▸ h₀), hs.2.lt_of_ne fun h ↦ hw (h.symm ▸ h₁)⟩
    exact Or.inl ⟨hs', ho s hs' hw⟩
  · intro a b hab ha hb h
    exact local_switch he hf t hW hfix hO (h (left_mem_Icc.mpr hab.le)).1.1
      hab (h (right_mem_Icc.mpr hab.le)).1.2 ha hb fun s hs ↦ (h hs).2

private theorem chain_of_local [PreconnectedSpace T] {σ : T → ℝ → X}
    (h : ∀ t, ∀ᶠ u in 𝓝 t, Relation.ReflTransGen (Move O) (σ t) (σ u)) (a b : T) :
    Relation.ReflTransGen (Move O) (σ a) (σ b) := by
  let S := {t | Relation.ReflTransGen (Move O) (σ a) (σ t)}
  have ho : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [h t] with u hu
    exact Relation.ReflTransGen.trans ht hu
  have hc : IsOpen Sᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [h t] with u hu
    exact fun h' ↦ ht (Relation.ReflTransGen.trans h' (reverse hu))
  have hs : S = univ := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hc, ho⟩ ⟨a, .refl⟩
  exact hs.ge (mem_univ b)

/-- In a connected family of charts, the images of the axis are
related by panel moves. The stationary set may contain additional
open subintervals anywhere along the axis. -/
theorem chain [T2Space X] [PreconnectedSpace T] {F : T → E → X} {W : Set E}
    (he : ∀ u, IsOpenEmbedding (F u)) (hf : Continuous fun p : T × E ↦ F p.1 p.2)
    (hW : IsOpen W) (hfix : ∀ t u x, x ∈ W → F u x = F t x)
    (h₀ : axis 0 ∈ W) (h₁ : axis 1 ∈ W)
    (hO : IsOpen O) (ho : ∀ t s, s ∈ Ioo (0 : ℝ) 1 → axis s ∉ W → F t (axis s) ∈ O)
    {σ : T → ℝ → X} (hs : ∀ t, EqOn (σ t) (F t ∘ axis) (Icc 0 1))
    (ht : ∀ t u, EqOn (σ t) (σ u) (Ioo (0 : ℝ) 1)ᶜ) (a b : T) :
    Relation.ReflTransGen (Move O) (σ a) (σ b) := by
  refine chain_of_local (fun t ↦ ?_) a b
  filter_upwards [near_switch he hf t hW (hfix t) h₀ h₁ hO (ho t)] with u hu
  exact hu (σ t) (σ u) (fun _ h ↦ Or.inl (hs t h))
    ((hs t).mono Ioo_subset_Icc_self) ((hs u).mono Ioo_subset_Icc_self) (ht t u)

end TopologyByExample.FixedPointIndex.Panel
