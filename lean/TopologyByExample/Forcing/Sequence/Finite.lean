/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Finite sequences

Appending a value to a finite sequence is a bounded operation. Two sequences obtained in this way
from the same one are incomparable when the new values differ. A function on `Fin k` with sets as
values is coded by a finite sequence of length `k`.

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {t u k : ZFSet.{u}}

namespace PureDelta0

/-- Appending to a finite sequence is a bounded operation. This
formula also works on arbitrary sets by using the domain of the graph. -/
theorem isSnoc (t k v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ v = snoc (ρ t) (ρ k)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ v,
      ρ v = insert p (ρ t) ∧ ∃ d i, p = ZFSet.pair d i ∧ i = ρ k ∧
        (∀ a ∈ d, a ∈ dom (ρ t)) ∧ (∀ a ∈ dom (ρ t), a ∈ d)) :=
    bex v ((isInsert 0 (t + 1) (v + 1)).and (bex_pair 0
      ((eq 0 (k + 3)).and ((ball 1 (mem_dom 0 (t + 4))).and (ball_dom (t + 3) (mem 0 2))))))
  refine h.of_iff fun ρ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, -, hp, d, i, rfl, rfl, h1, h2⟩
    have hd := ZFSet.ext fun a ↦ ⟨h1 a, h2 a⟩
    rwa [hd] at hp
  · intro he
    refine ⟨ZFSet.pair (dom (ρ t)) (ρ k), ?_, he, _, _, rfl, rfl, fun _ h ↦ h, fun _ h ↦ h⟩
    rw [he]
    exact ZFSet.mem_insert _ _

/-- Membership of an immediate successor in a tree. -/
theorem snoc_mem (T t k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    snoc (ρ t) (ρ k) ∈ ρ T) :=
  (bex T (isSnoc (t + 1) (k + 1) 0)).of_iff fun ρ ↦ by
    change (∃ v ∈ ρ T, v = snoc (ρ t) (ρ k)) ↔ _
    simp

end PureDelta0

/-- Two immediate successors of a node on one branch agree. -/
theorem snoc_index_eq_of_subset {i j : ZFSet.{u}} (hu : u ∈ finSeqs ZFSet.omega)
    (hi : snoc t i ⊆ u) (hj : snoc t j ⊆ u) : i = j :=
  (finSeqs_isFunction hu).2 (dom t) i j (hi (mem_snoc.mpr (.inl rfl)))
    (hj (mem_snoc.mpr (.inl rfl)))

/-- A child comparable with another node must be a prefix of it,
unless that node is already a prefix of the parent. -/
theorem snoc_subset_of_comparable (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hn : ¬ u ⊆ t) (hc : snoc t k ⊆ u ∨ u ⊆ snoc t k) : snoc t k ⊆ u := by
  rcases hc with h | h
  · exact h
  rcases (subset_snoc_iff hu ht hk).mp h with rfl | h
  · exact fun _ a ↦ a
  exact (hn h).elim

theorem snoc_not_subset_self (t k : ZFSet.{u}) : ¬ snoc t k ⊆ t :=
  fun hs ↦ ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨k, hs (mem_snoc.mpr (.inl rfl))⟩)

theorem mem_zfNat_nat_iff {k : ℕ} {x : ZFSet.{u}} :
    x ∈ zfNat.{u} k ↔ ∃ m : ℕ, m < k ∧ x = zfNat.{u} m := by
  constructor
  · intro hx
    have hxW : x ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxW
    exact ⟨m, zfNat_mem_iff.mp hx, rfl⟩
  · rintro ⟨m, hmk, rfl⟩
    exact zfNat_mem_iff.mpr hmk

/-- Encode a finite tuple `f : Fin k → ZFSet` as a finite sequence in `ZFSet`. -/
def zfFinSeq : (k : ℕ) → (Fin k → ZFSet.{u}) → ZFSet.{u}
  | 0, _ => ∅
  | k + 1, f => insert (ZFSet.pair (zfNat.{u} k) (f (Fin.last k)))
      (zfFinSeq k (fun i => f i.castSucc))

theorem mem_zfFinSeq_iff : ∀ {k : ℕ} {f : Fin k → ZFSet.{u}} {pr : ZFSet.{u}},
    pr ∈ zfFinSeq k f ↔ ∃ j : Fin k, pr = ZFSet.pair (zfNat.{u} j.val) (f j)
  | 0, _, _ => ⟨fun h => (ZFSet.notMem_empty _ h).elim, fun ⟨j, _⟩ => Fin.elim0 j⟩
  | k + 1, f, pr => by
      rw [zfFinSeq, ZFSet.mem_insert_iff, mem_zfFinSeq_iff]
      constructor
      · rintro (rfl | ⟨j, rfl⟩)
        · exact ⟨Fin.last k, rfl⟩
        · exact ⟨j.castSucc, rfl⟩
      · rintro ⟨j, rfl⟩
        refine Fin.lastCases (Or.inl rfl) (fun i => Or.inr ⟨i, rfl⟩) j

end TopologyByExample.Forcing
