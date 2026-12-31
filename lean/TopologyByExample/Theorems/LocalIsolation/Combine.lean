/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Region
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Combining motions with disjoint supports

A finite collection of isotopies on disjoint regions can be combined
without changing any of them on its region. There is no accumulation
of displacement bounds from the different regions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation
open scoped unitInterval

variable {X : Type} [MetricSpace X] {ι : Type} {U : ι → Set X}

/-- Paste finitely many motions with pairwise disjoint supports. -/
theorem combine (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (A : ι → Isotopy X) (ha : ∀ i, A i ∈ Isotopy.supportedIn (U i)) (s : Finset ι) :
    ∃ P ∈ Isotopy.supportedIn (⋃ i ∈ s, U i),
      ∀ i ∈ s, ∀ t, EqOn (P.map t) ((A i).map t) (U i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨Isotopy.refl X, Isotopy.refl_mem_supportedIn _, fun i hi ↦ by simp at hi⟩
  | @insert i s hi ih =>
    obtain ⟨P, hp, he⟩ := ih
    refine ⟨P.trans (A i), ?_, ?_⟩
    · intro t x hx
      have h₁ : x ∉ ⋃ j ∈ s, U j := by
        intro h
        obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
        exact hx (mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩)
      have h₂ : x ∉ U i := fun h ↦ hx (mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩)
      exact (congrArg ((A i).map t) (hp t x h₁)).trans (ha i t x h₂)
    · intro j hj t x hx
      change (A i).map t (P.map t x) = _
      rcases Finset.mem_insert.mp hj with rfl | h
      · refine congrArg _ (hp t x ?_)
        intro h
        obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp h
        exact disjoint_left.mp (hd (show j ≠ k from fun he ↦ hi (he ▸ hk))) hx hk'
      rw [he j h t hx]
      exact ha i t _ (fun h' ↦ disjoint_left.mp (hd (show i ≠ j from
        fun he ↦ hi (he ▸ h))) h' (Isotopy.mapsTo_supportedIn (ha j) t hx))

variable {m : ℕ} {e : E m → X} {h : X ≃ₜ X} {ε : ℝ}

private theorem small_combination (hε : 0 < ε) {s : Finset ι}
    (hu : ∀ i ∈ s, ∀ x ∈ U i, ∀ y ∈ U i, dist x y < ε)
    {P : Isotopy X} (hp : P ∈ Isotopy.supportedIn (⋃ i ∈ s, U i))
    {A : ι → Isotopy X} (ha : ∀ i, A i ∈ Isotopy.supportedIn (U i))
    (he : ∀ i ∈ s, ∀ t, EqOn (P.map t) ((A i).map t) (U i)) :
    ∀ t x, dist (P.map t x) x < ε := by
  intro t x
  by_cases hx : x ∈ ⋃ i ∈ s, U i
  · obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
    rw [he i hi t h]
    exact hu i hi _ (Isotopy.mapsTo_supportedIn (ha i) t h) x h
  rwa [hp t x hx, dist_self]

/-- Assemble the local changes. Only one change contributes at each
point, both before and after the original map. -/
theorem assemble (he : IsOpenEmbedding e) (s : Finset ι) (hε : 0 < ε)
    (ho : ∀ i, IsOpen (U i)) (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (hu : ∀ i ∈ s, ∀ x ∈ U i, ∀ y ∈ U i, dist x y < ε)
    (hf : ∀ x, h x = x → x ∈ ⋃ i ∈ s, U i)
    (hr : ∀ i ∈ s, ∃ P ∈ Isotopy.supportedIn (U i), ∃ Q ∈ Isotopy.supportedIn (U i),
      Regular (((P.map 1).trans h).trans (Q.map 1)) e (U i)) :
    ∃ P Q : Isotopy X, (∀ t x, dist (P.map t x) x < ε) ∧
      (∀ t x, dist (Q.map t x) x < ε) ∧
      ∃ S, FiniteAffine (((P.map 1).trans h).trans (Q.map 1)) e S := by
  have ht (i) : ∃ P ∈ Isotopy.supportedIn (U i), ∃ Q ∈ Isotopy.supportedIn (U i),
      i ∈ s → Regular (((P.map 1).trans h).trans (Q.map 1)) e (U i) := by
    by_cases hi : i ∈ s
    · obtain ⟨P, hp, Q, hq, hreg⟩ := hr i hi
      exact ⟨P, hp, Q, hq, fun _ ↦ hreg⟩
    exact ⟨_, Isotopy.refl_mem_supportedIn _, _, Isotopy.refl_mem_supportedIn _,
      fun h ↦ (hi h).elim⟩
  choose A ha B hb hr' using ht
  obtain ⟨P, hp, hP⟩ := combine hd A ha s
  obtain ⟨Q, hq, hQ⟩ := combine hd B hb s
  let g := ((P.map 1).trans h).trans (Q.map 1)
  have hr'' (i) (hi : i ∈ s) : Regular g e (U i) :=
    (hr' i hi).replace he.continuous (ho i) (hb i 1) (hP i hi 1) (hQ i hi 1)
  have hu' : Regular g e (⋃ i ∈ s, U i) := by
    refine ⟨(s.finite_toSet.biUnion (fun i hi ↦ (hr'' i hi).1)).subset ?_, ?_⟩
    · intro x hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx.1
      exact mem_iUnion₂.mpr ⟨i, hi, hxi, hx.2⟩
    intro x hx hx'
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact (hr'' i hi).2 x hxi hx'
  refine ⟨P, Q, small_combination hε hu hp ha hP, small_combination hε hu hq hb hQ,
    hu'.global he ?_⟩
  intro x hx
  by_contra hn
  change Q.map 1 (h (P.map 1 x)) = x at hx
  rw [hp 1 x hn] at hx
  exact hn (hf x ((Q.map 1).injective (hx.trans (hq 1 x hn).symm)))

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
