/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSupports
public import TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The exact trace of a failure of α₄

The convergent sets on the grid are precisely those supported on
finitely many rows. Dually the tests are precisely the sets finite
on every row. These conclusions do not require separation or any
definability assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- The trace of convergence on a sequential fan, without any hypothesis
on the topology at other points. -/
def FanTrace (x : X) (t : ℕ × ℕ → X) : Prop :=
  ∀ A, Converges x (t '' A) ↔ (Prod.fst '' A).Finite

/-- The lower endpoint is the only one with a fan trace. -/
theorem not_four_iff_fan :
    ¬ SelectsOn .four x D ↔
      ∃ t : ℕ × ℕ → X, Injective t ∧ range t ⊆ D ∧ FanTrace x t := by
  constructor
  · intro h
    unfold SelectsOn at h
    push Not at h
    obtain ⟨s, hs, hd, -, hn⟩ := h
    obtain ⟨f, hf, hm⟩ := choose_distinct (fun n ↦ s (Nat.unpair n).1)
      fun _ ↦ (hs _).2.1
    let t := f ∘ Nat.pairEquiv
    have ht : Injective t := hf.comp Nat.pairEquiv.injective
    have hm' (e : ℕ × ℕ) : t e ∈ s e.1 := by
      rcases e with ⟨i, j⟩
      change f (Nat.pair i j) ∈ s i
      simpa only [Nat.unpair_pair] using hm (Nat.pair i j)
    refine ⟨t, ht, range_subset_iff.mpr fun e ↦ hd _ (hm' e), fun A ↦ ⟨?_, ?_⟩⟩
    · intro ha
      by_contra hi
      refine hn (t '' A) ?_ ((countable_range t).mono (image_subset_range _ _))
        ((Set.Infinite.of_image Prod.fst hi).image ht.injOn) ha (Set.Infinite.mono ?_ hi)
      · rintro _ ⟨e, -, rfl⟩
        exact mem_iUnion.mpr ⟨_, hm' e⟩
      rintro _ ⟨e, he, rfl⟩
      exact ⟨t e, hm' e, mem_image_of_mem t he⟩
    intro hf
    refine (hs.finite_union hf).subset ?_
    rintro _ ⟨e, he, rfl⟩
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ he, hm' e⟩
  rintro ⟨t, ht, hd, hf⟩ h
  let s (n) := range fun j ↦ t (n, j)
  have hs : Rows x s := by
    intro n
    refine ⟨countable_range _, infinite_range_of_injective fun _ _ e ↦
      (Prod.mk.inj (ht e)).2, ?_⟩
    have he : s n = t '' range (Prod.mk n : ℕ → ℕ × ℕ) := range_comp t _
    rw [he, hf]
    refine (finite_singleton n).subset ?_
    rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩
    rfl
  have hsub : ⋃ n, s n ⊆ range t := by
    refine iUnion_subset fun n ↦ ?_
    rintro _ ⟨i, rfl⟩
    exact mem_range_self (n, i)
  obtain ⟨A, ha, -, -, hl, hc⟩ := h s hs (fun n ↦ (subset_iUnion s n).trans
    (hsub.trans hd)) (by simp only [reduceCtorEq, false_implies])
  have hi := (hf (t ⁻¹' A)).mp (by rwa [image_preimage_eq_of_subset (ha.trans hsub)])
  apply hc
  refine hi.subset ?_
  rintro n ⟨_, ⟨j, rfl⟩, hj⟩
  exact ⟨(n, j), hj, rfl⟩

variable {t : ℕ × ℕ → X}

/-- The orthogonal tests on the fan trace are row-finite. -/
theorem FanTrace.test_iff (h : FanTrace x t) (ht : Injective t) {E : Set X} :
    E ∈ Tests.testFamily x (range t) ↔ ∀ n, {j | t (n, j) ∈ E}.Finite := by
  constructor
  · intro he n
    let A := range (Prod.mk n : ℕ → ℕ × ℕ)
    have hp : (Prod.fst '' A).Finite := by
      refine (finite_singleton n).subset ?_
      rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩
      rfl
    have hf := he _ (image_subset_range t A) ((h A).mpr hp)
    refine hf.of_injOn (f := fun j ↦ t (n, j)) ?_
      (fun _ _ _ _ e ↦ (Prod.mk.inj (ht e)).2)
    exact fun j hj ↦ ⟨⟨(n, j), mem_range_self j, rfl⟩, hj⟩
  intro he A ha hl
  have hi := (h (t ⁻¹' A)).mp (by rwa [image_preimage_eq_of_subset ha])
  refine (hi.biUnion fun n _ ↦ (he n).image (fun j ↦ t (n, j))).subset ?_
  rintro z ⟨hz, hE⟩
  obtain ⟨⟨n, j⟩, rfl⟩ := ha hz
  exact mem_iUnion₂.mpr ⟨n, ⟨(n, j), hz, rfl⟩, j, hE, rfl⟩

end TopologyByExample.Alpha
