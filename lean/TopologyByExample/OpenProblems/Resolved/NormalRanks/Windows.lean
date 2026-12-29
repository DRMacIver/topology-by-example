/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Persistent
import Mathlib.Tactic

/-!
# Choosing witnesses between two thresholds

For a persistent prefix with endpoint cutoff l we can bound witnesses
from above on the entire tail starting at l. We retain freedom to prescribe
arbitrarily large lower bounds at every coordinate between the prefix
and l. The point is to choose a witness for each attainable prefix of
length l, which is small enough even for the first coordinate to be bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- Between the indicated thresholds one can still witness all prefix
neighborhoods and all demands on the intermediate coordinates. -/
def Window (A : Set s.Pt) {m : ℕ} (p : s.Front m) (l : ℕ) (g b : s.Cut) : Prop :=
  ∀ V ∈ 𝓝 p, ∀ u : ℕ → Ordinal.{0},
    (∀ n ≥ m, n < l → u n < (s.κ n).ord) → (∀ n ≥ l, u n ≤ g.val n) →
    ∃ x ∈ A, s.pre m x ∈ V ∧ x ∈ s.tail m u ∧ ∀ n ≥ l, (x.seq n).val ≤ b.val n

theorem window {A m l} {p : s.Front m} (h : s.Avoid A p l) (hl : m ≤ l) (g : s.Cut) :
    ∃ b : s.Cut, s.Window A p l g b := by
  classical
  let D := {x : s.Pt | x ∈ A ∧ x ∈ s.tail l g.val ∧
    ∀ n ≥ l, (x.seq n).val < (s.κ n).ord}
  let P := s.pre l '' D
  choose y hy he using fun i : P ↦ show ∃ y ∈ D, s.pre l y = i.val from i.property
  obtain ⟨b, hb⟩ := s.cuts_bound ((Cardinal.mk_subtype_le _).trans_lt (s.mk_front l))
    (fun i : P ↦ fun n ↦ ((y i).seq n).val) (fun i ↦ (hy i).2.2)
  refine ⟨b, fun V hv u hu hgu ↦ ?_⟩
  let v (n : ℕ) := if m ≤ n ∧ n < l then u n else g.val n
  have hv' (n : ℕ) : v n < (s.κ n).ord := by
    unfold v
    split
    · exact hu n (by tauto) (by tauto)
    exact g.property n
  obtain ⟨x, hx, hp, ht, hc⟩ := h V hv ⟨v, hv'⟩
  have hd : x ∈ D := by
    refine ⟨hx, fun n hn ↦ ?_, hc⟩
    have : v n = g.val n := ite_eq_right fun h ↦ hn.not_gt h.2
    rw [← this]
    exact ht n (hl.trans hn)
  let i : P := ⟨s.pre l x, mem_image_of_mem _ hd⟩
  have eq (n : ℕ) (hn : n < l) : (y i).seq n = x.seq n :=
    congrFun (show s.pre l (y i) = s.pre l x from he i) ⟨n, hn⟩
  refine ⟨y i, (hy i).1, ?_, ?_, hb i⟩
  · rw [show s.pre m (y i) = s.pre m x from funext fun j ↦ eq j (j.isLt.trans_le hl)]
    exact hp
  intro n hn
  rcases lt_or_ge n l with hn' | hn'
  · rw [eq n hn', ← show v n = u n from ite_eq_left ⟨hn, hn'⟩]
    exact ht n hn
  exact (hgu n hn').trans_lt ((hy i).2.1 n hn')

theorem Window.mono {s : Scale} {A m l p g b c}
    (h : s.Window A (m := m) p l g b) (hb : ∀ n, b.val n ≤ c.val n) :
    s.Window A p l g c := by
  intro V hv u hu hgu
  obtain ⟨x, hx, hp, ht, he⟩ := h V hv u hu hgu
  exact ⟨x, hx, hp, ht, fun n hn ↦ (he n hn).trans (hb n)⟩

theorem Window.point {s : Scale} {A m l p g b}
    (h : s.Window A (m := m) p l g b) :
    ∃ x ∈ A, x ∈ s.tail m g.val ∧ ∀ n ≥ l, (x.seq n).val ≤ b.val n := by
  obtain ⟨x, hx, -, ht, he⟩ := h univ univ_mem g.val
    (fun n _ _ ↦ g.property n) (fun _ _ ↦ le_rfl)
  exact ⟨x, hx, ht, he⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
