/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialInverseLimit

/-!
# Compatible finite sequences

Give a continuous choice of a point of the product that is
compatible up to a prescribed stage and has a given value there.
A neighborhood of the inverse limit already contains all points
compatible through some such stage.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace

namespace Inverse

variable {X : ℕ → Type*} [∀ i, TopologicalSpace (X i)]
  (f : ∀ i, C(X (i + 1), X i))

theorem eventually_inside {A : Type*} [TopologicalSpace A] [CompactSpace A]
    {K : ℕ → Set A} (hk : ∀ i, IsClosed (K i)) (hm : Antitone K)
    {U : Set A} (ho : IsOpen U) (hu : ⋂ i, K i ⊆ U) :
    ∃ i, K i ⊆ U := by
  by_contra! h
  let F := fun i ↦ K i ∩ Uᶜ
  have hf (i) : IsClosed (F i) := (hk i).inter ho.isClosed_compl
  have ha : Antitone F := fun _ _ h _ hx ↦ ⟨hm h hx.1, hx.2⟩
  have he (i) : (F i).Nonempty := by
    obtain ⟨x, hx, hn⟩ := not_subset.mp (h i)
    exact ⟨x, hx, hn⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    ha.directed_ge he (fun i ↦ (hf i).isCompact) hf
  exact (mem_iInter.mp hx 0).2 (hu (mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1))

theorem through [∀ i, T2Space (X i)] [∀ i, CompactSpace (X i)]
    {U : Set (∀ i, X i)} (ho : IsOpen U) (hu : carrier f ⊆ U) :
    ∃ i, compatibleThrough f i ⊆ U := by
  rw [carrier_eq_iInter_prefix] at hu
  exact eventually_inside (isClosed_prefix f) (antitone_prefix f) ho hu

theorem earlier {x y : ∀ i, X i} {i n : ℕ} (hin : i ≤ n)
    (hx : x ∈ compatibleThrough f n) (hy : y ∈ compatibleThrough f n)
    (he : x n = y n) : x i = y i := by
  induction n, hin using Nat.le_induction with
  | base => exact he
  | succ n _ ih =>
    refine ih (antitone_prefix f (Nat.le_succ n) hx) (antitone_prefix f (Nat.le_succ n) hy) ?_
    rw [← hx n (Nat.lt_succ_self n), ← hy n (Nat.lt_succ_self n), he]

variable [∀ i, Nonempty (X i)]

/-- Backwards extension from one stage, with an arbitrary fixed tail. -/
def extend (n : ℕ) (x : X n) : ∀ i, X i :=
  fill f n (update (Classical.arbitrary (∀ i, X i)) n x)

theorem continuous_extend (n : ℕ) : Continuous (extend f n) :=
  (continuous_fill f n).comp (continuous_const.update n continuous_id)

theorem extend_mem (n : ℕ) (x : X n) : extend f n x ∈ compatibleThrough f n :=
  fill_mem_prefix f n _

@[simp]
theorem extend_last (n : ℕ) (x : X n) : extend f n x n = x := by
  unfold extend
  rw [fill_eq_above _ _ _ _ le_rfl, update_self]

theorem extend_projection (x : Limit f) {i n : ℕ} (hin : i ≤ n) :
    extend f n (projection f n x) i = projection f i x :=
  earlier f hin (extend_mem f n _) (y := x.val) (fun j _ ↦ x.property j) (extend_last f n _)

end Inverse

end TopologyByExample.CellLike
