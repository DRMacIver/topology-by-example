/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Stable

/-!
# Initial segments and tails of lists of labels

A countable initial segment suffices to approximate every term. After discarding an initial
segment, every term can also be approximated by terms arbitrarily far along the list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B H n f I J α β i : ZFSet.{u}}

/-- The members of an index set above the given countable ordinal. -/
def tail (J α : ZFSet.{u}) := ZFSet.sep (fun j ↦ α ∈ j) J

theorem mem_tail : i ∈ tail J α ↔ i ∈ J ∧ α ∈ i := ZFSet.mem_sep

theorem tail_mem (hJ : J ∈ V) (hα : α ∈ aleph1In V) : tail J α ∈ V := by
  have hαV := trans aleph1In_mem hα
  exact sep_mem_of_definable (by zfdef) hJ

theorem tail_cofinal (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hα : α ∈ aleph1In V) : IsCofinalAleph1In V (tail J α) := by
  intro β hβ
  obtain ⟨γ, hγ, hαγ, hβγ⟩ := bound_pair hα hβ
  obtain ⟨i, hi, hγi⟩ := hu γ hγ
  exact ⟨i, mem_tail.mpr ⟨hi, mem_aleph1In_trans (hs hi) hαγ hγi⟩,
    mem_aleph1In_trans (hs hi) hβγ hγi⟩

/-- A bounded initial segment approximates every term of a given list. -/
theorem Dense.initial (h : Dense V B H n) (hB : B ∈ V) (hH : H ∈ V)
    (hn : n ∈ ZFSet.omega) (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hf : f ∈ V)
    (hff : ∀ i ∈ J, apply f i ∈ funsIn V n B) :
    ∃ ξ ∈ aleph1In V, ∀ i ∈ J, Approx V H n f (J ∩ ξ) (apply f i) := by
  have hnV := trans (omega_mem (M := V)) hn
  have ha := def_approx hH hnV
  obtain ⟨ξ, hξ, hw⟩ := h.increasing (funsIn_mem hnV hB)
    (K := fun ξ b ↦ Approx V H n f (J ∩ ξ) b) (by zfdef [ha])
    (fun _ hξ ↦ closed_approx hH hnV hf (inter_mem hJ (trans aleph1In_mem hξ)))
    fun _ _ _ hβ hαβ _ _ h ↦ h.mono fun _ hj ↦ by
      obtain ⟨hj, hjα⟩ := ZFSet.mem_inter.mp hj
      exact ZFSet.mem_inter.mpr ⟨hj, mem_aleph1In_trans hβ hjα hαβ⟩
  refine ⟨ξ, hξ, fun i hi ↦ hw _ (hff i hi) _ (succ_mem_aleph1 (hs hi)) ?_⟩
  exact Approx.of_mem (fun _ h ↦ hs (ZFSet.mem_inter.mp h).1)
    (ZFSet.mem_inter.mpr ⟨hi, ZFSet.mem_insert _ _⟩)

/-- Every sufficiently late term is approximated by every tail. -/
theorem Dense.tails (h : Dense V B H n) (hB : B ∈ V) (hH : H ∈ V)
    (hn : n ∈ ZFSet.omega) (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hf : f ∈ V)
    (hff : ∀ i ∈ J, apply f i ∈ funsIn V n B) :
    ∃ ξ ∈ aleph1In V, ∀ i ∈ J, ξ ∈ i → ∀ α ∈ aleph1In V,
      Approx V H n f (tail J α) (apply f i) := by
  have hnV := trans (omega_mem (M := V)) hn
  have ha := def_approx hH hnV
  obtain ⟨ξ, hξ, hw⟩ := h.decreasing (funsIn_mem hnV hB)
    (K := fun ξ b ↦ Approx V H n f (tail J ξ) b) (by unfold tail; zfdef [ha])
    (fun _ hξ ↦ closed_approx hH hnV hf (tail_mem hJ hξ))
    fun _ _ _ _ hαβ _ _ h ↦ h.mono fun _ hj ↦ by
      obtain ⟨hj, hβj⟩ := mem_tail.mp hj
      exact mem_tail.mpr ⟨hj, mem_aleph1In_trans (hs hj) hαβ hβj⟩
  refine ⟨ξ, hξ, fun i hi hξi ↦ hw _ (hff i hi) ?_⟩
  exact Approx.of_mem (fun _ h ↦ hs (mem_tail.mp h).1) (mem_tail.mpr ⟨hi, hξi⟩)

/-- A nonzero countable limit ordinal closed under witnesses to a definable relation. -/
theorem closed_point {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ γ ∈ aleph1In V, ∃ β ∈ aleph1In V, R γ β) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ (∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) ∧ ∀ γ ∈ δ, ∃ β ∈ δ, R γ β := by
  obtain ⟨C, -, hc, hh⟩ := exists_club_closed hR h
  obtain ⟨δ, hδ, -⟩ := hc.2.1 ∅ zero_mem_aleph1
  obtain ⟨hz, hw⟩ := hh δ hδ
  refine ⟨δ, hc.1 hδ, hz, fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩
  · obtain ⟨β, hβ, he, -⟩ := hw γ hγ
    exact ⟨β, hβ, he⟩
  · obtain ⟨β, hβ, -, α, hα, he⟩ := hw γ hγ
    exact ⟨α, mem_aleph1In_trans (hc.1 hδ) hα hβ, he⟩

end TopologyByExample.Forcing.LabelCovers
