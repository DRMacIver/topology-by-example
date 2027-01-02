/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Dichotomy
public import TopologyByExample.Theorems.AlphaChoice.Neighbourhoods
import all TopologyByExample.Theorems.PointGames

/-!
# Extending the W-game from a dense subspace

In a regular space the neighbourhood player can handle a new point by
tracking a countable list in the old space whose closure contains it.
The simultaneous control of countable lists gives a winning strategy
at every old point. In particular dense extensions by points of countable
character preserve W-spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

open Alpha Choice Memory

variable {D Y : Type*} [TopologicalSpace D] [TopologicalSpace Y] {f : D → Y}
  [WSpace D] [RegularSpace Y]

/-- Countably many approximations to each point suffice to lift the
game at old points. -/
theorem lift_game (hf : IsInducing f) (a : Y → ℕ → D)
    (ha : ∀ y, y ∈ closure (f '' range (a y))) (x : D) :
    ∃ U : (n : ℕ) → (Fin n → Y) → Set Y, (∀ n t, U n t ∈ 𝓝 (f x)) ∧
      ∀ s : ℕ → Y, (∀ n, s n ∈ U n (past s n)) → Tendsto s atTop (𝓝 (f x)) := by
  have := frechet (X := D)
  have h : ¬Independent (fun _ _ ↦ True) :=
    not_independent_of_remember fun _ ↦ Eventually.of_forall fun _ ↦ trivial
  obtain ⟨W, hm, hw, hs⟩ := batches_of_history (history_of_w x) h
  let b (n : ℕ) (t : Fin n → Y) := fun i ↦ if hi : i < n then a (t ⟨i, hi⟩) else a (f x)
  have he (n) (t : Fin n → Y) : ∃ U : Set Y, IsOpen U ∧ f x ∈ U ∧ f ⁻¹' U ⊆ W n (b n t) := by
    have hn := (hw n (b n t)).mem_nhds
    rw [hf.nhds_eq_comap, mem_comap] at hn
    obtain ⟨U, hu, hu'⟩ := hn
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hu,
      (preimage_mono interior_subset).trans hu'⟩
  choose U ho hx ht using he
  refine ⟨U, fun n t ↦ (ho n t).mem_nhds (hx n t), fun s hmem ↦ tendsto_def.mpr fun G hg ↦ ?_⟩
  obtain ⟨H, hh, hc, hH⟩ := exists_mem_nhds_isClosed_subset hg
  have hp : f ⁻¹' H ∈ 𝓝 x := hf.continuous.continuousAt.preimage_mem_nhds hh
  filter_upwards [hs (a ∘ s) _ hp] with n hn
  apply hH
  by_contra hz
  obtain ⟨_, ⟨hU, hz'⟩, z, hz'', rfl⟩ := mem_closure_iff.mp (ha (s n)) _
    ((ho n (past s n)).inter hc.isOpen_compl) ⟨hmem n, hz⟩
  have eq : W n (b n (past s n)) = W n (a ∘ s) :=
    hm _ _ _ fun i hi _ ↦ by simp only [b, dite_eq_left hi, past, comp_apply]
  apply hz'
  apply hn
  exact ⟨hz'', eq ▸ ht n (past s n) hU⟩

/-- Dense extensions by points of countable character preserve the
W-property in regular spaces. -/
theorem dense_extension (hf : IsInducing f) (hd : DenseRange f)
    (hc : ∀ y ∉ range f, (𝓝 y).IsCountablyGenerated) : WSpace Y := by
  have he (y) : ∃ a : ℕ → D, y ∈ closure (f '' range a) := by
    by_cases hy : y ∈ range f
    · obtain ⟨d, rfl⟩ := hy
      exact ⟨fun _ ↦ d, subset_closure ⟨d, ⟨0, rfl⟩, rfl⟩⟩
    have := hc y hy
    obtain ⟨U, hu⟩ := (𝓝 y).exists_antitone_basis
    have ha (n) : ∃ d, f d ∈ U n := by
      obtain ⟨_, hz, d, rfl⟩ := mem_closure_iff_nhds.mp (hd y) _ (hu.mem n)
      exact ⟨d, hz⟩
    choose a ha using ha
    refine ⟨a, mem_closure_iff_nhds.mpr fun V hv ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.mem_iff.mp hv
    exact ⟨_, hn (ha n), mem_image_of_mem _ (mem_range_self _)⟩
  choose a ha using he
  constructor
  intro y
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    exact lift_game hf a ha x
  have := hc y hy
  obtain ⟨U, hu⟩ := (𝓝 y).exists_antitone_basis
  refine ⟨fun n _ ↦ U n, fun n _ ↦ hu.mem n, fun s hs ↦ tendsto_def.mpr fun V hv ↦ ?_⟩
  obtain ⟨n, hn⟩ := hu.mem_iff.mp hv
  exact (eventually_ge_atTop n).mono fun m hm ↦ hn (hu.antitone hm (hs m))

end TopologyByExample.WSpace
