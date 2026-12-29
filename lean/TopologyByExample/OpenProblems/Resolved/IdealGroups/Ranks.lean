/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Rows
public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Suitable
import Mathlib.Order.WellFounded

/-!
# Ordinal ranks on closed sets

Ranks locally decrease away from each point. To combine a countable family
of ranked sets, restrict them to successively smaller neighborhoods of a
distinguished point. The pieces are then locally finite away from that point,
where we take the maximum of the ranks that apply.

This is the rank argument for Lemma 22 of Hrušák and Shibakov,
*Invariant Ideal Axiom*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

variable {X : Type} [TopologicalSpace X]

/-- A rank locally decreases away from the given point in the set. -/
def Ranked (S : Set X) (r : X → Ordinal.{0}) : Prop :=
  ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ S → y ≠ x → r y < r x

/-- Sets with scattered closure, described by a rank on their closure. -/
def ScatteredClosure (S : Set X) : Prop :=
  ∃ r : X → Ordinal.{0}, Ranked (closure S) r

/-- Restricting a rank to a subset preserves the rank property. -/
theorem Ranked.mono {S T : Set X} {r : X → Ordinal.{0}}
    (h : Ranked T r) (hs : S ⊆ T) : Ranked S r :=
  fun x hx ↦ (h x (hs hx)).mono fun _ he hy ↦ he (hs hy)

variable {P : ℕ → Set X} {r : ℕ → X → Ordinal.{0}} {b : X}

private theorem controls (hc : ∀ n, IsClosed (P n)) (hr : ∀ n, Ranked (P n) (r n))
    {x : X} (h : ∃ k : ℕ, ∀ᶠ y in 𝓝 x, ∀ n, y ∈ P n → n < k) :
    (∀ᶠ y in 𝓝 x, ∀ n, y ∈ P n → x ∈ P n ∧ (y ≠ x → r n y < r n x)) ∧
    {n | x ∈ P n}.Finite := by
  obtain ⟨k, hk⟩ := h
  refine ⟨?_, (finite_lt_nat k).subset fun n hn ↦ hk.self_of_nhds n hn⟩
  have ht (n : ℕ) : ∀ᶠ y in 𝓝 x, y ∈ P n → x ∈ P n ∧ (y ≠ x → r n y < r n x) := by
    by_cases hx : x ∈ P n
    · exact (hr n x hx).mono fun _ he hy ↦ ⟨hx, he hy⟩
    · exact (eventually_mem_set.mpr ((hc n).isOpen_compl.mem_nhds hx)).mono
        fun _ he hy ↦ (he hy).elim
  have he : ∀ᶠ y in 𝓝 x, ∀ n < k, y ∈ P n → x ∈ P n ∧ (y ≠ x → r n y < r n x) :=
    (eventually_all_finite (finite_lt_nat k)).mpr fun n _ ↦ ht n
  filter_upwards [hk, he] with y hy hy' n hn
  exact hy' n (hy n hn) hn

/-- Glue locally finite ranked pieces away from `b` and assign the prescribed
upper bound as the rank at `b`. -/
theorem combine [T1Space X] (hc : ∀ n, IsClosed (P n)) (hr : ∀ n, Ranked (P n) (r n))
    (α : Ordinal.{0}) (hb : ∀ n, ∀ x ∈ P n, x ≠ b → r n x < α)
    (hl : ∀ x, x ≠ b → ∃ k : ℕ, ∀ᶠ y in 𝓝 x, ∀ n, y ∈ P n → n < k) :
    IsClosed (insert b (⋃ n, P n)) ∧
    ∃ q : X → Ordinal.{0}, Ranked (insert b (⋃ n, P n)) q ∧
      ∀ x ∈ insert b (⋃ n, P n), x ≠ b → q x < α := by
  classical
  let S := insert b (⋃ n, P n)
  have h (x : X) (hx : x ≠ b) := controls hc hr (hl x hx)
  have hmem {x : X} (hx : x ≠ b) (hs : x ∈ S) : ∃ n, x ∈ P n :=
    mem_iUnion.mp (hs.resolve_left hx)
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    have hxb : x ≠ b := fun he ↦ hx (.inl he)
    filter_upwards [(h x hxb).1, isClosed_singleton.isOpen_compl.mem_nhds hxb] with y hy hy' hys
    obtain ⟨n, hn⟩ := hmem hy' hys
    exact hx (.inr (mem_iUnion.mpr ⟨n, (hy n hn).1⟩))
  have aux (x : X) : ∃ v : Ordinal.{0}, (x = b → v = α) ∧
      (x ∈ S → x ≠ b → v < α ∧ (∀ n, x ∈ P n → r n x ≤ v) ∧
        ∃ n, x ∈ P n ∧ v = r n x) := by
    by_cases hs : x ∈ S ∧ x ≠ b
    · let F := (h x hs.2).2.toFinset
      have hf (n : ℕ) : n ∈ F ↔ x ∈ P n := (h x hs.2).2.mem_toFinset
      obtain ⟨m, hm⟩ := hmem hs.2 hs.1
      obtain ⟨j, hj, hj'⟩ := Finset.exists_max_image F (fun n ↦ r n x) ⟨m, (hf m).mpr hm⟩
      have hx := (hf j).mp hj
      exact ⟨r j x, fun e ↦ (hs.2 e).elim, fun _ _ ↦
        ⟨hb j x hx hs.2, fun n hn ↦ hj' n ((hf n).mpr hn), j, hx, rfl⟩⟩
    · exact ⟨α, fun _ ↦ rfl, fun h1 h2 ↦ (hs ⟨h1, h2⟩).elim⟩
  choose q hq hq' using aux
  refine ⟨q, fun x hx ↦ ?_, fun x hx hxb ↦ (hq' x hx hxb).1⟩
  by_cases hxb : x = b
  · subst x
    exact Eventually.of_forall fun y hy hyb ↦ (hq' _ hy hyb).1.trans_eq (hq b rfl).symm
  filter_upwards [(h x hxb).1, isClosed_singleton.isOpen_compl.mem_nhds hxb] with y hy hy' hys hyx
  obtain ⟨n, hn, he⟩ := (hq' y hys hy').2.2
  rw [he]
  exact ((hy n hn).2 hyx).trans_le ((hq' x hx hxb).2.1 n (hy n hn).1)

end TopologyByExample.OpenProblems.Resolved.IdealGroups
