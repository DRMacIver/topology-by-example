/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin062

/-!
# Open neighbourhood assignments covered in finite stages

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

namespace VanDouwenDSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X] {N : X → Set X}

/-- Suppose the space is covered by countably many sets such that
the uncovered part of each can be covered by the assigned neighbourhoods
of finitely many still uncovered points. Then this assignment has a
closed discrete kernel. -/
theorem finite_stages (ho : ∀ x, IsOpen (N x)) (S : ℕ → Set X)
    (hs : ∀ x, ∃ n, x ∈ S n)
    (step : ∀ n (U : Set X), IsOpen U →
      ∃ F : Set X, F.Finite ∧ Disjoint F U ∧ S n ⊆ U ∪ ⋃ d ∈ F, N d) :
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ := by
  let prev (n : ℕ) (f : ∀ m, m < n → Set X) := ⋃ m, ⋃ h : m < n, ⋃ d ∈ f m h, N d
  have hp (n : ℕ) (f : ∀ m, m < n → Set X) : IsOpen (prev n f) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun d ↦
      isOpen_iUnion fun _ ↦ ho d
  choose pick spec using fun n f ↦ step n _ (hp n f)
  let D := wellFounded_lt.fix (C := fun _ : ℕ ↦ Set X) pick
  let U (n : ℕ) := prev n (fun m _ ↦ D m)
  have h (n : ℕ) : (D n).Finite ∧ Disjoint (D n) (U n) ∧
      S n ⊆ U n ∪ ⋃ d ∈ D n, N d := by
    have he : D n = pick n (fun m _ ↦ D m) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ : ℕ ↦ Set X) pick n
    rw [he]
    exact spec n _
  have hm {m n : ℕ} (h : m ≤ n) : U m ⊆ U n := by
    intro y hy
    obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨k, hk.trans_le h, hz⟩
  have covers (x : X) : ∃ n, x ∈ U n := by
    obtain ⟨n, hn⟩ := hs x
    exact ⟨n + 1, ((h n).2.2 hn).elim (fun e ↦ hm (Nat.le_succ n) e)
      (fun e ↦ mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self _, e⟩)⟩
  have hd : IsClosed (⋃ n, D n) ∧ IsDiscrete (⋃ n, D n) := by
    refine isClosed_and_discrete_iff.mpr fun x ↦ disjoint_principal_right.mpr ?_
    obtain ⟨n, hx⟩ := covers x
    have hf := (finite_Iio n).biUnion (t := D) (fun i _ ↦ (h i).1)
    have hne := disjoint_principal_right.mp
      (isClosed_and_discrete_iff.mp ⟨hf.isClosed, hf.isDiscrete⟩ x)
    filter_upwards [hne, mem_nhdsWithin_of_mem_nhds ((hp n _).mem_nhds hx)] with y hy hy'
    intro e
    obtain ⟨k, hk⟩ := mem_iUnion.mp e
    rcases lt_or_ge k n with hkn | hkn
    · exact hy (mem_iUnion₂.mpr ⟨k, hkn, hk⟩)
    exact disjoint_left.mp (h k).2.1 hk (hm hkn hy')
  refine ⟨_, hd.1, hd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := covers x
  obtain ⟨m, _, h'⟩ := mem_iUnion₂.mp hn
  obtain ⟨d, hd', hx⟩ := mem_iUnion₂.mp h'
  exact mem_iUnion₂.mpr ⟨d, mem_iUnion.mpr ⟨m, hd'⟩, hx⟩

end VanDouwenDSpace

end TopologyByExample
