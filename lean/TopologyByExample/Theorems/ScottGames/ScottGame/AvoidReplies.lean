/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.StableReplies

/-!
# When every proposed survivor can be discarded

An opponent can follow clopen cylinders inside a closed subspace
mapping continuously onto Cantor space. This works even when the
choice made at each step depends on the entire finite history.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Replies

variable {Y : Type*} [TopologicalSpace Y]

/-- The output chosen after seeing the earlier sets and the current set. -/
abbrev Rule (Y : Type*) := ∀ n : ℕ, (Fin n → Set Y) → Set Y → Y

theorem discard_all (h : HasCantorImage Y) (r : Rule Y) :
    ∃ A : ℕ → Set Y, Antitone A ∧ (∀ n, IsClosed (A n)) ∧ (∀ n, (A n).Nonempty) ∧
      ∀ n, r n (fun i ↦ A i) (A n) ∉ A (n + 1) := by
  classical
  obtain ⟨D, hd, f, hf, hs⟩ := h
  let g (x : Y) (n : ℕ) := if h : x ∈ D then f ⟨x, h⟩ n else false
  let C (n : ℕ) (v : Fin n → Bool) :=
    Subtype.val '' {x : D | ∀ i : Fin n, f x i = v i}
  let b (n : ℕ) (v : Fin n → Bool) : Bool :=
    !(g (r n (fun i ↦ C i (fun j ↦ v ⟨j, j.isLt.trans i.isLt⟩)) (C n v)) n)
  let F (n : ℕ) (v : ∀ i < n, Bool) := b n (fun i ↦ v i i.isLt)
  let z := Nat.lt_wfRel.wf.fix F
  have he (n : ℕ) : z n = b n (fun i ↦ z i) := WellFounded.fix_eq _ _ _
  let A (n : ℕ) := C n (fun i ↦ z i)
  refine ⟨A, ?_, ?_, ?_, ?_⟩
  · rintro m n h _ ⟨x, hx, rfl⟩
    exact ⟨x, fun i ↦ hx ⟨i, i.isLt.trans_le h⟩, rfl⟩
  · intro n
    apply hd.isClosedMap_subtypeVal
    rw [show {x : D | ∀ i : Fin n, f x i = z i} =
        ⋂ i : Fin n, (fun x ↦ f x i) ⁻¹' {z i} by ext; simp]
    exact isClosed_iInter fun i ↦ (isClosed_discrete {z i.val}).preimage
      ((continuous_apply i.val).comp hf)
  · intro n
    obtain ⟨x, hx⟩ := hs z
    exact ⟨x.val, x, fun i ↦ congrFun hx i, rfl⟩
  intro n
  have he' : z n = !(g (r n (fun i ↦ A i) (A n)) n) := he n
  rintro ⟨x, hx, h⟩
  have hm : f x n = z n := hx ⟨n, by simp⟩
  rw [← h, show g x.val n = f x n by simp [g], hm] at he'
  exact (Bool.not_eq_self _).mp he'.symm

/-- The selector need only hit the final intersection once. -/
def Hits (Y : Type*) [TopologicalSpace Y] :=
  ∃ r : Rule Y, ∀ A : ℕ → Set Y, Antitone A → (∀ n, IsClosed (A n)) →
    (∀ n, (A n).Nonempty) → ∃ n, ∀ i, r n (fun j ↦ A j) (A n) ∈ A i

theorem hits {r : Set Y → Y} (h : Stabilizes r) : Hits Y := by
  refine ⟨fun _ _ ↦ r, fun A ha hc hn ↦ ?_⟩
  obtain ⟨y, hy⟩ := h.2 A ha hc hn
  obtain ⟨n, e⟩ := hy.exists
  refine ⟨n, fun i ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := (hy.and (eventually_ge_atTop i)).exists
  change r (A n) ∈ A i
  rw [e, ← hj]
  exact ha hj' (h.1 _ (hc _) (hn _))

theorem no_cantor (h : Hits Y) : ¬HasCantorImage Y := by
  obtain ⟨r, hr⟩ := h
  intro he
  obtain ⟨A, ha, hc, hn, hf⟩ := discard_all he r
  obtain ⟨n, h⟩ := hr A ha hc hn
  exact hf n (h (n + 1))

/-- For a nonempty compact space the absence of a closed subspace
mapping onto Cantor space exactly characterizes both selection rules. -/
theorem selector_iff [CompactSpace Y] [Nonempty Y] :
    ((∃ r : Set Y → Y, Stabilizes r) ↔ ¬HasCantorImage Y) ∧
      (Hits Y ↔ ¬HasCantorImage Y) :=
  ⟨⟨fun ⟨_, hr⟩ ↦ no_cantor (hits hr), selector⟩,
    ⟨no_cantor, fun h ↦ let ⟨_, hr⟩ := selector h; hits hr⟩⟩

end TopologyByExample.ScottGame.Replies
