/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Attainable
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Multiplying by a sequential space with moving limits

The difference between α₄ and the strong Fréchet–Urysohn property
can be put entirely in the antecedent of a decreasing selection
test. With this formulation the same closed set of attainable limits
handles both products.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha

open CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- The decreasing selection principle with sequential closure is exactly α₄. -/
theorem four_iff_antitone :
    Selects .four x ↔ ∀ A : ℕ → Set X, Antitone A → (∀ n, x ∈ seqClosure (A n)) →
      ∃ u : ℕ → X, (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 x) := by
  rw [four_iff_paired]
  constructor
  · intro h A hd ha
    choose s hs ht using ha
    obtain ⟨t, hi, he⟩ := h s ht
    exact ⟨paired s t, fun n ↦ hd ((show n ≤ 2 * n by omega).trans (hi.id_le _)) (hs _ _), he⟩
  intro h s hs
  let A (n : ℕ) := {a | ∃ i j, n ≤ i ∧ i < j ∧ s i j = a}
  have hd : Antitone A := by
    rintro i j h _ ⟨k, l, hk, hl, rfl⟩
    exact ⟨_, _, h.trans hk, hl, rfl⟩
  have ht (n) : x ∈ seqClosure (A n) := by
    refine ⟨fun j ↦ s n (n + 1 + j), fun j ↦ ⟨n, n + 1 + j, le_rfl, by omega, rfl⟩, ?_⟩
    exact (hs n).comp (tendsto_atTop_mono (fun j ↦ Nat.le_add_left j (n + 1)) tendsto_id)
  obtain ⟨u, hu, he⟩ := h A hd ht
  obtain ⟨t, hi, -, hp⟩ := paired_of_selection (s := s) (M := univ) he fun n ↦ by
    obtain ⟨i, j, hn, hij, he'⟩ := hu n
    exact ⟨i, trivial, j, trivial, hn, hij, he'⟩
  exact ⟨t, hi, hp⟩

namespace Moving

variable [SequentialSpace X]

/-- At a point of the second factor, no condition away from that point is needed. -/
theorem prod_at (hl : Clusters X) (hx : ∀ z : X, MovingRows z) (hy : Selects .four y) :
    Selects .four (x, y) := by
  refine four_iff_antitone.mpr fun A ha hs ↦ reach hl hx hy ha fun V hd hv ↦ ?_
  choose s hm ht using hs
  choose d he using fun n ↦ ((ht n).fst_nhds.eventually (hv n)).exists_forall_of_atTop
  let t (n k : ℕ) := s n (d n + k)
  obtain ⟨a, hi, hu⟩ := four_iff_paired.mp hy (fun i j ↦ (t i j).2) fun i ↦
    (ht i).snd_nhds.comp (tendsto_atTop_mono (fun j ↦ Nat.le_add_left j (d i)) tendsto_id)
  have h (n) := (show n ≤ 2 * n by omega).trans (hi.id_le _)
  exact ⟨paired t a, fun n ↦ ha (h n) (hm _ _), fun n ↦
    hd (h n) (he _ _ (Nat.le_add_right _ _)), hu⟩

/-- Every α₄ factor is allowed. -/
theorem prod (hl : Clusters X) (hx : ∀ z : X, MovingRows z) (hy : Space .four Y) :
    Space .four (X × Y) :=
  ⟨fun _ ↦ prod_at hl hx (hy.out _)⟩

/-- Strong Fréchet–Urysohn selection on both sides of the product theorem. -/
theorem strong (hl : Clusters X) (hx : ∀ z : X, MovingRows z)
    (hy : StronglyFrechetUrysohn Y) : StronglyFrechetUrysohn (X × Y) := by
  rintro A ⟨x, y⟩ ha hs
  refine reach hl hx (hy.alphaFour.out y) ha fun V hd hv ↦ ?_
  let B (n : ℕ) := {w : Y | ∃ v ∈ V n, (v, w) ∈ A n}
  have hb : Antitone B := by
    rintro i j hij w ⟨v, hm, he⟩
    exact ⟨v, hd hij hm, ha hij he⟩
  have hc (n) : y ∈ closure (B n) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff_nhds.mp (hs n) _ (prod_mem_nhds (hv n) hw)
    exact ⟨_, hp.2, _, hp.1, hp'⟩
  obtain ⟨w, hw, ht⟩ := hy B y hb hc
  choose v hm he using hw
  exact ⟨fun i ↦ (v i, w i), he, hm, ht⟩

end Moving

end TopologyByExample.Alpha
