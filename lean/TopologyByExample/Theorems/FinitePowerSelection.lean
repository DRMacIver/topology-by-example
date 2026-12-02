/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaRothberger
public import Mathlib.Topology.Constructions

/-!
# Finite powers of omega-selection spaces

An open neighbourhood of the finite power of a finite subset contains the
finite power of an open neighbourhood of that subset. This explicit uniform
shrinking reduces omega covers of a finite power to omega covers of the
original space. Consequently single omega-to-omega selection is preserved
by finite powers, and every finite power is Rothberger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.SelectionPrinciples

universe u v
variable {X : Type u} [TopologicalSpace X] {ι : Type v} [Finite ι]

/-- Uniformly shrink around a finite set inside an open neighbourhood of its finite power. -/
theorem exists_open_uniform_power (F : Finset X) {W : Set (ι → X)} (hW : IsOpen W)
    (hF : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W) :
    ∃ U : Set X, IsOpen U ∧ (↑F : Set X) ⊆ U ∧ Set.univ.pi (fun _ : ι ↦ U) ⊆ W := by
  classical
  have hp : ∀ p : ι → F, ∃ V : ι → Set X,
      (∀ i, IsOpen (V i) ∧ (p i).val ∈ V i) ∧ Set.univ.pi V ⊆ W := by
    intro p
    exact isOpen_pi_iff'.mp hW (fun i ↦ (p i).val)
      (hF (fun i _ ↦ (p i).property))
  choose V hV hpV using hp
  let O : F → Set X := fun x ↦ ⋂ p : ι → F, ⋂ i : ι, ⋂ (_ : p i = x), V p i
  let U : Set X := ⋃ x : F, O x
  have hO (x : F) : IsOpen (O x) := isOpen_iInter_of_finite (fun p ↦
    isOpen_iInter_of_finite (fun i ↦ isOpen_iInter_of_finite (fun _ ↦ (hV p i).1)))
  refine ⟨U, isOpen_iUnion hO, ?_, ?_⟩
  · intro x hx
    apply mem_iUnion.mpr
    refine ⟨⟨x, hx⟩, ?_⟩
    simp only [O, mem_iInter]
    intro p i he
    have h := (hV p i).2
    simpa only [he] using h
  · intro f hf
    have hchoice : ∀ i, ∃ x : F, f i ∈ O x := fun i ↦ mem_iUnion.mp (hf i (mem_univ i))
    choose p hp using hchoice
    apply hpV p
    intro i _
    exact mem_iInter.mp (mem_iInter.mp (mem_iInter.mp (hp i) p) i) rfl

namespace FinitePowerSelection

/-- Open sets whose uniform powers refine one member of a given cover. -/
def uniformFamily (𝒰 : Set (Set (ι → X))) : Set (Set X) :=
  {U | IsOpen U ∧ ∃ W ∈ 𝒰, Set.univ.pi (fun _ : ι ↦ U) ⊆ W}

/-- Uniform refinements of an open omega cover form an open omega cover. -/
theorem uniformFamily_isOmega {𝒰 : Set (Set (ι → X))}
    (h𝒰 : 𝒰 ∈ omegaCovers (ι → X)) : uniformFamily 𝒰 ∈ omegaCovers X := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  have hfinite : ∀ F : Finset X, ∃ U ∈ uniformFamily 𝒰, (↑F : Set X) ⊆ U := by
    intro F
    let P : Finset (ι → X) := Finset.univ.image (fun p : ι → F ↦ fun i ↦ (p i).val)
    obtain ⟨W, hW, hPW⟩ := h𝒰.2.finite_subset P
    have hFW : Set.univ.pi (fun _ : ι ↦ (↑F : Set X)) ⊆ W := by
      intro f hf
      apply hPW
      exact Finset.mem_image.mpr ⟨fun i ↦ ⟨f i, hf i (mem_univ i)⟩,
        Finset.mem_univ _, rfl⟩
    obtain ⟨U, ho, hFU, hUW⟩ := exists_open_uniform_power F (h𝒰.1.isOpen W hW) hFW
    exact ⟨U, ⟨ho, W, hW, hUW⟩, hFU⟩
  have hc : IsCover (uniformFamily 𝒰) := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨U, hU, _⟩ := hfinite ∅
      exact ⟨U, hU⟩
    · intro x
      obtain ⟨U, hU, hx⟩ := hfinite {x}
      exact ⟨U, hU, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨_, W, hW, hsub⟩
      apply h𝒰.1.not_univ
      have he : W = univ := eq_univ_iff_forall.mpr (fun f ↦ hsub (fun _ _ ↦ trivial))
      exact he ▸ hW
  exact ⟨⟨hc, fun _ h ↦ h.1⟩, ⟨hc, hfinite⟩⟩

end FinitePowerSelection

/-- Single omega-to-omega selection is preserved by every finite power. -/
theorem sOne_omega_omega_finite_power
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SOne (omegaCovers (ι → X)) (omegaCovers (ι → X)) := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  intro 𝒰 h𝒰
  obtain ⟨U, hU, huω⟩ := h (fun n ↦ FinitePowerSelection.uniformFamily (𝒰 n))
    (fun n ↦ FinitePowerSelection.uniformFamily_isOmega (h𝒰 n))
  choose W hW hUW using fun n ↦ (hU n).2
  have hfinite : ∀ F : Finset (ι → X), ∃ n, (↑F : Set (ι → X)) ⊆ W n := by
    intro F
    let A : Finset X := F.biUnion (fun f ↦ Finset.univ.image f)
    obtain ⟨V, ⟨n, rfl⟩, hAV⟩ := huω.2.finite_subset A
    refine ⟨n, ?_⟩
    intro f hf
    apply hUW n
    intro i _
    exact hAV (Finset.mem_biUnion.mpr ⟨f, hf,
      Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩)
  have hc : IsOpenCover (range W) := isOpenCover_range_selection
    (fun n ↦ (h𝒰 n).1) hW (fun x ↦ by
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨n, hn (Finset.mem_singleton_self x)⟩)
  refine ⟨W, hW, hc, hc.toIsCover, ?_⟩
  intro F
  obtain ⟨n, hn⟩ := hfinite F
  exact ⟨W n, mem_range_self n, hn⟩

/-- Every finite power of an omega-selection space is Rothberger. -/
theorem rothberger_finite_power_of_sOne_omega_omega
    (h : SOne (omegaCovers X) (omegaCovers X)) : Rothberger (ι → X) :=
  rothberger_of_sOne_omega_omega (sOne_omega_omega_finite_power h)

end TopologyByExample.SelectionPrinciples
