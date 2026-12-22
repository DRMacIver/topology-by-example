/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitMiddleFixed
import TopologyByExample.Theorems.ArtinianFiniteUnitFibreTorsion
import TopologyByExample.Theorems.ArtinianMarkedMore

/-!
# Finite fibres with no uniform bound

Choose countably many distinct points off a finite marking. Assign
one fibre of each size at least two there, and doubletons over the
remaining unmarked points. The result has a homeomorphism of infinite
order while preserving local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [Infinite X]

omit [TopologicalSpace X] in
/-- On an infinite set, prescribe the finite set of singleton fibres and
attain every larger finite size on its complement. -/
theorem growing_sizes {S : X → Prop} (hf : {x | S x}.Finite) :
    ∃ m : X → Cardinal.{u}, (∀ x, 0 < m x) ∧ (∀ x, m x < ℵ₀) ∧ (∀ x, m x = 1 ↔ S x) ∧
      ∀ n : ℕ, ∃ x, m x = ((n + 2 : ℕ) : Cardinal) := by
  classical
  let e := Set.Infinite.natEmbedding _ hf.infinite_compl
  let g (n : ℕ) := (e n).val
  have hg : Injective g := fun _ _ h ↦ e.injective (Subtype.ext h)
  let f := Function.extend g id (fun _ ↦ 0)
  let m (x) := if S x then (1 : Cardinal.{u}) else ((f x + 2 : ℕ) : Cardinal)
  have ho (x) (hx : ¬S x) : m x = ((f x + 2 : ℕ) : Cardinal) := ite_eq_right hx
  have hp (x) (hx : ¬S x) : 1 < m x := by
    rw [ho _ hx]
    exact_mod_cast Nat.succ_lt_succ (Nat.succ_pos _)
  refine ⟨m, ?_, ?_, ?_, ?_⟩
  · intro x
    by_cases h : S x
    · simp [m, h]
    exact zero_lt_one.trans (hp x h)
  · intro x
    by_cases h : S x
    · simp [m, h]
    exact (ho x h).trans_lt natCast_lt_aleph0
  · intro x
    by_cases h : S x
    · exact iff_of_true (ite_eq_left h) h
    exact iff_of_false (hp x h).ne' h
  intro n
  exact ⟨g n, by rw [ho _ (e n).property, show f (g n) = n from hg.extend_apply _ _ _]⟩

variable [ArtinianSpace X] [T0Space X] [PreconnectedSpace X]

/-- Retain one nonisolated point with optional isolated points while
attaining every finite size greater than one on other fibres. -/
theorem growing_middle (A : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), MiddleTests Y A ∧
      Nonempty (SeparationQuotient Y ≃ₜ X) ∧ ArtinianSpace Y ∧ ¬T0Space Y ∧ #Y = #X ∧
      ¬Finite (Opens Y) ∧ (SecondCountableTopology Y ↔ Countable X) ∧
      (WeightAtMostContinuum Y ↔ #X ≤ 𝔠) ∧
      (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X) ∧
      (LocallyCountableSpace Y ↔ LocallyCountableSpace X) ∧
      (PseudonormalSpace Y ↔ PseudonormalSpace X) ∧
      (¬HasCutPoint X → ¬HasCutPoint Y) ∧ ¬LocallyInjectivelyPathConnectedSpace Y ∧
      ¬AbelianHomeomorphismGroup Y ∧ ¬TorsionHomeomorphismGroup Y ∧
      ∃ (p : Y → X) (m : X → Cardinal.{u}), IndiscreteFibres m p ∧
        (∀ x, m x < ℵ₀) ∧ ∀ n : ℕ, ∃ x, m x = ((n + 2 : ℕ) : Cardinal) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨u, -, hu, hu', -⟩ := two_middle (X := X)
  obtain ⟨m, hp, hf, hs, hbig⟩ := growing_sizes (middle_finite u A)
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m hp
  obtain ⟨a, ha, -⟩ := isolated u
  obtain ⟨b, hb⟩ := hbig 1
  have h₃ : (3 : Cardinal.{u}) ≤ m b := by rw [hb]; norm_num
  have hX := aleph0_le_mk X
  refine ⟨Y, t, middle_tests h hu hu' hs, ⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance,
    ?_, ?_, ?_, h.second_iff, h.weight_iff, h.locallyFinite_iff.trans (and_iff_left hf),
    h.locallyCountable_iff.trans (and_iff_left (fun x ↦ (hf x).le)),
    pseudo_countable h (fun x ↦ (hf x).le), no_cut h, ?_, nonabelian h h₃,
    ?_, p, m, h, hf, hbig⟩
  · intro hy
    rw [h.t0_iff.mp hy b] at h₃
    norm_num at h₃
  · exact le_antisymm ((h.cardinality_le hX).mpr
      ⟨le_rfl, fun x ↦ (hf x).le.trans hX⟩) (mk_le_of_surjective h.surjective)
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · intro hl
    exact no_clopen a ⟨(h.local_paths_iff.mp hl a ha ((hf a).trans aleph0_lt_continuum)).1, ha⟩
  intro ht
  obtain ⟨n, hn⟩ := (h.torsion_iff.mp ht).1
  obtain ⟨x, hx⟩ := hbig n
  exact (Nat.cast_lt.mpr (Nat.lt_add_of_pos_right (by decide : 0 < 2))).not_ge
    (hx.symm.trans_le (hn x))

end TopologyByExample.MarkedFibres.InfiniteBase
