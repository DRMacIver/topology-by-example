/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Clubs
public import TopologyByExample.Forcing.Capture.Signs.Small.Pool
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Countable approximations to a set of parameters

The countable approximations are closed under taking products and
forming finite subsets. On a club all earlier parameters have their
ordinal witnesses below the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CaptureVertices

/-- A continuous increasing family of countable sets, indexed by
countable ordinals. -/
structure Growth (V : Set ZFSet.{u}) [TransitiveModel V]
    (F : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- Each stage is internal. -/
  mem : ∀ ⦃ξ⦄, ξ ∈ aleph1In V → F ξ ∈ V
  /-- Membership is definable. -/
  test : Definable2 V fun ξ x ↦ x ∈ F ξ
  /-- Every stage is countable. -/
  count : ∀ ⦃ξ⦄, ξ ∈ aleph1In V → IsCountableIn V (F ξ)
  /-- Stages are nested. -/
  mono : ∀ ⦃ξ η⦄, ξ ⊆ η → F ξ ⊆ F η
  /-- At limits, each parameter appears earlier. -/
  low : ∀ ⦃δ⦄, IsLimitOrdinal δ → ∀ ⦃x⦄, x ∈ F δ → ∃ ξ ∈ δ, x ∈ F ξ

namespace Growth

variable {F G : ZFSet.{u} → ZFSet.{u}} {δ ξ η : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem ord (V : Set ZFSet.{u}) [TransitiveModel V] : Growth V id :=
  ⟨fun _ h ↦ trans aleph1In_mem h, by unfold id; zfdef,
    fun _ h ↦ isCountableIn_of_mem_aleph1In h, fun _ _ h ↦ h, fun _ h _ ↦ enlarge_in h⟩

theorem fixed (h : B ∈ V) (hc : IsCountableIn V B) : Growth V (fun _ ↦ B) :=
  ⟨fun _ _ ↦ h, by zfdef, fun _ _ ↦ hc, fun _ _ _ _ h ↦ h,
    fun _ h _ hx ↦ (limit_member h).imp fun _ he ↦ ⟨he, hx⟩⟩

theorem nat (V : Set ZFSet.{u}) [TransitiveModel V] : Growth V fun _ ↦ ZFSet.omega :=
  fixed omega_mem isCountableIn_omega

theorem product (hf : Growth V F) (hg : Growth V G) :
    Growth V fun ξ ↦ ZFSet.prod (F ξ) (G ξ) := by
  refine ⟨fun _ h ↦ prod_mem (hf.mem h) (hg.mem h), ?_, fun _ h ↦
    isCountableIn_prod (hf.mem h) (hg.mem h) (hf.count h) (hg.count h), ?_, ?_⟩
  · have hd : Definable2 V fun ξ z ↦ ∃ x ∈ V, ∃ y ∈ V,
        x ∈ F ξ ∧ y ∈ G ξ ∧ z = ZFSet.pair x y := by zfdef [hf.test, hg.test]
    refine hd.of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨x, -, y, -, hx, hy, he⟩
      exact ZFSet.mem_prod.mpr ⟨_, hx, _, hy, he⟩
    intro h
    obtain ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp h
    have hxy := he ▸ hρ 1
    have hm := trans hxy (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨x, trans hm (ZFSet.mem_pair.mpr (.inl rfl)), y,
      trans hm (ZFSet.mem_pair.mpr (.inr rfl)), hx, hy, he⟩
  · intro ξ η he z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hf.mono he hx, hg.mono he hy⟩
  intro δ hδ z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨ξ, hξ, hx⟩ := hf.low hδ hx
  obtain ⟨η, hη, hy⟩ := hg.low hδ hy
  rcases (hδ.1.mem hξ).mem_or_subset (hδ.1.mem hη) with h | h
  · exact ⟨η, hη, ZFSet.pair_mem_prod.mpr ⟨hf.mono ((hδ.1.mem hη).isTransitive _ h) hx, hy⟩⟩
  exact ⟨ξ, hξ, ZFSet.pair_mem_prod.mpr ⟨hx, hg.mono h hy⟩⟩

theorem finite (hf : Growth V F) : Growth V fun ξ ↦ pool (F ξ) := by
  refine ⟨fun _ h ↦ pool_mem (hf.mem h), ?_,
    fun _ h ↦ pool_countable (hf.mem h) (hf.count h), ?_, ?_⟩
  · have hd : Definable2 V fun ξ z ↦ IsFiniteIn V z ∧ ∀ x ∈ z, x ∈ F ξ := by
      zfdef [definable1_isFiniteIn, hf.test]
    exact hd.of_iff fun ρ hρ ↦ (and_congr
      ⟨CohenSymmetry.finite_out, CohenSymmetry.finite_in (hρ 1)⟩ Iff.rfl).trans mem_pool.symm
  · intro ξ η h z hz
    exact mem_pool.mpr ⟨(mem_pool.mp hz).1, fun _ hx ↦ hf.mono h ((mem_pool.mp hz).2 hx)⟩
  intro δ hδ z hz
  obtain ⟨hfin, hs⟩ := mem_pool.mp hz
  choose g hg he using fun x : {x // x ∈ z} ↦ hf.low hδ (hs x.property)
  have : Finite {x // x ∈ z} := hfin
  obtain ⟨η, hη, hh⟩ := finite_bound hδ (Set.finite_range g) (by simpa using hg)
  exact ⟨_, hη, mem_pool.mpr ⟨hfin, fun x hx ↦
    hf.mono ((hδ.1.mem hη).isTransitive _ (hh _ ⟨⟨x, hx⟩, rfl⟩)) (he ⟨x, hx⟩)⟩⟩

/-- Bound simultaneous requests indexed by a countable stage. -/
theorem reflect (hf : Growth V F) (hd : Definable2 V R)
    (h : ∀ ξ ∈ aleph1In V, ∀ u ∈ F ξ, ∃ η ∈ aleph1In V, R u η) :
    ∀ᶠ δ in clubs V, ∀ u ∈ F δ, ∃ η ∈ δ, R u η := by
  let A (ξ ν : ZFSet.{u}) := ∀ u ∈ V, u ∈ F ξ → ∃ η ∈ ν, R u η
  have ha : Definable2 V A := by unfold A; zfdef [hd, hf.test]
  have he (ξ) (hξ : ξ ∈ aleph1In V) : ∃ ν ∈ aleph1In V, A ξ ν := by
    obtain ⟨ν, hν, h⟩ := bound_requests (hf.mem hξ) (hf.count hξ) hd (h _ hξ)
    exact ⟨_, hν, fun _ _ hu ↦ h _ hu⟩
  filter_upwards [club_limit V, club_closed ha he] with δ hδ hh u hu
  obtain ⟨ξ, hξ, hu'⟩ := hf.low hδ.2 hu
  obtain ⟨ν, hν, hv⟩ := hh ξ hξ
  obtain ⟨η, hη, hr⟩ := hv _ (trans (hf.mem hδ.1) hu) hu'
  exact ⟨η, hδ.2.1.isTransitive _ hν hη, hr⟩

end Growth

end TopologyByExample.Forcing.CaptureSmall
