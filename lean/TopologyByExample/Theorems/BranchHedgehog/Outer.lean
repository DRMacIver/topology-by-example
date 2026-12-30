/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Outer bases detected by families of sequences

Each sequence escapes some neighbourhood of each point.
If every neighbourhood of a fixed point contains tails of all
but finitely many sequences, then any compact set containing
that point needs a large outer base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type u}
    {x : X} {a : I → ℕ → X} {K : Set X}

theorem escape_compact {s : ℕ → X}
    (he : ∀ y, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, s n ∉ U)
    (hk : IsCompact K) :
    ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧ ∀ᶠ n in atTop, s n ∉ U := by
  choose U hu hm ha using he
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U hu
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hm y⟩)
  refine ⟨_, isOpen_biUnion (fun _ _ ↦ hu _), hf, ?_⟩
  have ht : ∀ᶠ n in atTop, ∀ y ∈ (F : Set X), s n ∉ U y :=
    (eventually_all_finite F.finite_toSet).mpr fun y _ ↦ ha y
  filter_upwards [ht] with n hn h
  obtain ⟨y, hy, hs⟩ := mem_iUnion₂.mp h
  exact hn y hy hs

theorem outer_bound (hi : ℵ₀ < #I)
    (he : ∀ i y, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ᶠ n in atTop, a i n ∉ U)
    (ha : ∀ U ∈ 𝓝 x, ∀ᶠ i in cofinite, ∀ᶠ n in atTop, a i n ∈ U)
    (hk : IsCompact K) (hx : x ∈ K)
    {B : Set (Set X)} (hb : ∀ b ∈ B, IsOpen b ∧ K ⊆ b)
    (hr : ∀ U, IsOpen U → K ⊆ U → ∃ b ∈ B, b ⊆ U) : #I ≤ #B := by
  let F (b : B) := {i | ¬ ∀ᶠ n in atTop, a i n ∈ b.val}
  have hc (b) : (F b).Finite := eventually_cofinite.mp
    (ha _ ((hb _ b.property).1.mem_nhds ((hb _ b.property).2 hx)))
  have hu : ⋃ b, F b = Set.univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨U, ho, hs, ht⟩ := escape_compact (he i) hk
    obtain ⟨b, hb', hsub⟩ := hr U ho hs
    refine mem_iUnion.mpr ⟨⟨b, hb'⟩, fun h ↦ ?_⟩
    obtain ⟨n, hn, hm⟩ := (ht.and h).exists
    exact hn (hsub hm)
  by_contra! hlt
  have hm : (⨆ b, #(F b)) ≤ ℵ₀ :=
    ciSup_le' fun b ↦ le_aleph0_iff_set_countable.mpr (hc b).countable
  have h := (mk_iUnion_le F).trans_lt (mul_lt_of_lt hi.le hlt (hm.trans_lt hi))
  rw [hu, mk_univ] at h
  exact h.false

end TopologyByExample.BranchHedgehog
