/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Closure
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Stabilization of monotone families of closed sets

Increasing families stabilize by the test with earlier terms and decreasing families by the
test with later terms. In each proof restrict a putative counterexample to a club closed under
the choices of a second bound for each term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X B H n : ZFSet.{u}}

/-- In a list of possible transitions, arrange that each transition finishes before
the next one starts. -/
theorem transitions (hX : X ∈ V) {D E : ZFSet.{u} → ZFSet.{u} → Prop}
    (hD : Definable2 V D) (hE : Definable2 V E)
    (h : ∀ γ ∈ aleph1In V, ∃ x ∈ X, D γ x ∧ ∃ α ∈ aleph1In V, E α x) :
    ∃ C ∈ V, C ⊆ aleph1In V ∧ IsCofinalAleph1In V C ∧
      ∃ f ∈ V, ZFSet.IsFunc C X f ∧ ∀ γ ∈ C, D γ (apply f γ) ∧
        ∃ α ∈ aleph1In V, E α (apply f γ) ∧ ∀ δ ∈ C, γ ∈ δ → α ∈ δ := by
  have hw := aleph1In_mem (M := V)
  obtain ⟨f, hf, hff, hfD⟩ := exists_selector_of_definable hw hX
    (P := fun γ x ↦ D γ x ∧ ∃ α ∈ aleph1In V, E α x) (by zfdef [hD, hE]) h
  obtain ⟨g, hg, hgf, hgE⟩ := exists_selector_of_definable hw hw
    (P := fun γ α ↦ E α (apply f γ)) (by zfdef [hE]) fun γ hγ ↦ (hfD γ hγ).2
  obtain ⟨C, hC, hc, hh⟩ := exists_club_closed (M := V)
    (R := fun γ α ↦ α = apply g γ) (by zfdef) fun γ hγ ↦ ⟨_, apply_mem_codomain hgf hγ, rfl⟩
  refine ⟨C, hC, hc.1, hc.2.1, _, restrict_mem hf hC, isFunc_restrict_of_subset hff hc.1,
    fun γ hγ ↦ ?_⟩
  rw [at_restrict hff hc.1 hγ]
  refine ⟨(hfD γ (hc.1 hγ)).1, _, apply_mem_codomain hgf (hc.1 hγ), hgE γ (hc.1 hγ),
    fun δ hδ hγδ ↦ ?_⟩
  obtain ⟨β, hβ, -, α, hα, rfl⟩ := (hh δ hδ).2 γ hγδ
  exact mem_aleph1In_trans (hc.1 hδ) hα hβ

variable {K : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Stabilization for an increasing family of closed sets. -/
theorem Dense.increasing (h : Dense V B H n) (hX : funsIn V n B ∈ V)
    (hd : Definable2 V K) (hc : ∀ α ∈ aleph1In V, Closed V B H n (K α))
    (hm : ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β →
      ∀ b ∈ funsIn V n B, K α b → K β b) :
    ∃ ξ ∈ aleph1In V, ∀ b ∈ funsIn V n B, ∀ α ∈ aleph1In V, K α b → K ξ b := by
  by_contra! hno
  obtain ⟨C, hC, hs, hu, f, hf, hff, hw⟩ := transitions hX
    (D := fun i b ↦ ¬ K i b) hd.not hd fun γ hγ ↦ by
      obtain ⟨x, hx, α, hα, ha, hg⟩ := hno γ hγ
      exact ⟨x, hx, hg, α, hα, ha⟩
  obtain ⟨i, hi, ha⟩ := h.left C hC hs hu f hf hff
  have hiV := trans hC hi
  refine (hw i hi).1 (hc i (hs hi) _ (inter_mem hC hiV)
    (fun _ hj ↦ hs (ZFSet.mem_inter.mp hj).1) f hf
    (fun _ hj ↦ apply_mem_codomain hff (ZFSet.mem_inter.mp hj).1)
    _ (apply_mem_codomain hff hi) (fun j hj ↦ ?_) ha)
  obtain ⟨hj, hji⟩ := ZFSet.mem_inter.mp hj
  obtain ⟨α, hα, ha, hlt⟩ := (hw j hj).2
  exact hm α hα i (hs hi) (hlt i hi hji) _ (apply_mem_codomain hff hj) ha

/-- Stabilization for a decreasing family of closed sets. -/
theorem Dense.decreasing (h : Dense V B H n) (hX : funsIn V n B ∈ V)
    (hd : Definable2 V K) (hc : ∀ α ∈ aleph1In V, Closed V B H n (K α))
    (hm : ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β →
      ∀ b ∈ funsIn V n B, K β b → K α b) :
    ∃ ξ ∈ aleph1In V, ∀ b ∈ funsIn V n B, K ξ b → ∀ α ∈ aleph1In V, K α b := by
  by_contra! hno
  obtain ⟨C, hC, hs, hu, f, hf, hff, hw⟩ := transitions hX hd
    (E := fun i b ↦ ¬ K i b) hd.not hno
  obtain ⟨i, hi, ha⟩ := h.right C hC hs hu f hf hff
  obtain ⟨α, hα, hn, hlt⟩ := (hw i hi).2
  have hiV := trans hC hi
  refine hn (hc α hα _ (sdiff_mem hC (insert_mem hiV hiV))
    (fun _ hj ↦ hs (ZFSet.mem_sdiff.mp hj).1) f hf
    (fun _ hj ↦ apply_mem_codomain hff (ZFSet.mem_sdiff.mp hj).1)
    _ (apply_mem_codomain hff hi) (fun j hj ↦ ?_) ha)
  obtain ⟨hj, hji⟩ := ZFSet.mem_sdiff.mp hj
  have hij : i ∈ j := by
    rcases (isOrdinal_aleph1In.mem (hs hj)).mem_trichotomous
      (isOrdinal_aleph1In.mem (hs hi)) with hj | hj | hj
    exacts [(hji (ZFSet.mem_insert_of_mem _ hj)).elim,
      (hji (ZFSet.mem_insert_iff.mpr (.inl hj))).elim, hj]
  exact hm α hα j (hs hj) (hlt j hj hij) _ (apply_mem_codomain hff hj) (hw j hj).1

end TopologyByExample.Forcing.LabelCovers
