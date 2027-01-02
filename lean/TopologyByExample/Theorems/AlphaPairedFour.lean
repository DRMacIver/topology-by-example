/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Theorems.AlphaPairs
import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The fourth α-property via paired diagonals

At a fixed point, α₄ says precisely that any matrix of sequences
converging to the point admits a convergent paired diagonal. This
holds on every infinite set of indices. The input may repeat points
or even have finite range.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [t : TopologicalSpace X] {x : X}

/-- Localise a selection hypothesis without changing any neighbourhood
at the given point. -/
theorem Selects.realise {k : Kind} (h : Selects k x) :
    ∃ u : TopologicalSpace X, @nhds X u x = @nhds X t x ∧ @Space k X u ∧
      ∀ y ≠ x, @IsOpen X u {y} := by
  let u : TopologicalSpace X := {
    IsOpen := fun U ↦ x ∈ U → U ∈ 𝓝 x
    isOpen_univ := fun _ ↦ univ_mem
    isOpen_inter := fun _ _ ha hb hm ↦ inter_mem (ha hm.1) (hb hm.2)
    isOpen_sUnion := by
      rintro S hs ⟨U, hu, hm⟩
      exact mem_of_superset (hs U hu hm) (subset_sUnion_of_mem hu) }
  have ho : ∀ y ≠ x, @IsOpen X u {y} := fun _ hn hm ↦ (hn (Eq.symm hm)).elim
  have he : @nhds X u x = @nhds X t x := by
    ext U
    constructor
    · intro hu
      obtain ⟨V, hv, hV, hx⟩ := (@mem_nhds_iff X u x U).mp hu
      exact mem_of_superset (hV hx) hv
    exact fun hu ↦ (@mem_nhds_iff X u x U).mpr
      ⟨_, Subset.rfl, fun _ ↦ hu, @mem_of_mem_nhds _ t _ _ hu⟩
  refine ⟨u, he, (@space_iff_at X u x ho k).mpr ?_, ho⟩
  unfold Selects Converges at h ⊢
  rwa [he]

/-- The range of a convergent sequence converges as a set. -/
theorem converges_range_of_tendsto {a : ℕ → X} (h : Tendsto a atTop (𝓝 x)) :
    Converges x (range a) := by
  intro U hu
  have hf : (a ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact h hu)
  refine (hf.image a).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, hi, rfl⟩

/-- Convergent pairs escaping to infinity give a convergent paired diagonal. -/
theorem paired_of_selection {s : ℕ → ℕ → X} {M : Set ℕ} {a : ℕ → X}
    (h : Tendsto a atTop (𝓝 x))
    (ha : ∀ n, ∃ i ∈ M, ∃ j ∈ M, n ≤ i ∧ i < j ∧ s i j = a n) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  obtain ⟨t, ht, hm, r, hr, he⟩ := pack_pairs (Q := fun n i j ↦ s i j = a n) ha
  exact ⟨t, ht, hm, (show paired s t = a ∘ r from funext he).symm ▸ h.comp hr.tendsto_atTop⟩

/-- Local α₄ finds a convergent paired diagonal on every infinite set. -/
theorem Selects.exists_paired (h : Selects .four x) {s : ℕ → ℕ → X}
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 x)) (M : Set ℕ) (hm : M.Infinite) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  choose e he hl using fun n ↦ hm.exists_gt n
  have he' (i : ℕ) : Tendsto (fun j ↦ e (e i + j)) atTop atTop :=
    tendsto_atTop_mono (fun j ↦ (Nat.le_add_left _ _).trans (hl _).le) tendsto_id
  let z i j := s (e i) (e (e i + j))
  obtain ⟨u, hu, hp, -⟩ := h.realise
  have hz : ∀ i, Tendsto (z i) atTop (@nhds X u x) := by
    rw [hu]
    exact fun i ↦ (hs (e i)).comp (he' i)
  obtain ⟨i, j, hi, ht⟩ := @sequence_diagonal X u hp x z hz
  rw [hu] at ht
  exact paired_of_selection (t := t) ht fun n ↦
    ⟨_, he (i n), _, he (e (i n) + j n), (hi.id_le n).trans (hl _).le,
      (Nat.le_add_right _ _).trans_lt (hl _), rfl⟩

/-- Even the unrestricted single-diagonal version detects α₄. -/
theorem four_iff_paired :
    Selects .four x ↔ ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 x)) →
      ∃ t : ℕ → ℕ, StrictMono t ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  constructor
  · intro h s hs
    obtain ⟨t, ht, -, hp⟩ := h.exists_paired hs univ infinite_univ
    exact ⟨t, ht, hp⟩
  intro h
  refine selects_iff_disjoint.mpr fun S hs _ ↦ ?_
  choose s _ hm ht using fun i ↦ tendsto_of_infinite (hs i).2.2 (hs i).2.1
  obtain ⟨t, hi, hp⟩ := h s ht
  have h2 : StrictMono (fun n ↦ t (2 * n)) := hi.comp (by intro i j h; omega)
  refine ⟨range (paired s t), converges_range_of_tendsto hp,
    (infinite_range_of_injective h2.injective).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨paired s t n, hm _ _, mem_range_self n⟩

end TopologyByExample.Alpha
