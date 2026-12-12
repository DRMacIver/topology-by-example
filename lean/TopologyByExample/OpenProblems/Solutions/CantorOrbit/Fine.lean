/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Shell
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Move

/-!
# Arbitrarily fine products of hemispheres

Build one dimension at a time. The two opposite hemispheres in each active
factor give the boundary. Contract this boundary to a pole in many small
steps. The resulting prisms increase the diameter bound by at most `2 / K`
per dimension, where `K` is the number of steps.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

private def controlled (K : ℕ) (I : Degree n) (l : List (Block n)) : Prop :=
  (∀ x ∈ l, Good I x) ∧ ∀ x ∈ l, ∀ y ∈ l, dist x y ≤ weight I * (2 / (K : ℝ))

private def stage (K k : ℕ) (c : Chains n) : Prop :=
  c 0 = [[default]] ∧ ∀ I, (∀ j, I j ≤ 2 ^ j.val) → weight I ≤ k →
    (∀ l ∈ c I, controlled K I l) ∧
      (I ≠ 0 → ∀ h, pair (c I) (cob h) = pair (shell c I) h)

private theorem dec_bound {I : Degree n} (hb : ∀ j, I j ≤ 2 ^ j.val) (i j : Fin n) :
    dec I i j ≤ 2 ^ j.val := by
  exact le_trans (by unfold dec; split <;> simp) (hb j)

private theorem controlled_shell {K k : ℕ} {c : Chains n} (hc : stage K k c) {I : Degree n}
    (hb : ∀ j, I j ≤ 2 ^ j.val) (hi : weight I = k + 1)
    {l : List (Block n)} (hl : l ∈ shell c I) :
    (∀ x ∈ l, Good I x) ∧ ∀ x ∈ l, ∀ y ∈ l, dist x y ≤ (k : ℝ) * (2 / (K : ℝ)) := by
  obtain ⟨j, _, hj⟩ := List.mem_flatMap.mp hl
  split at hj
  next hp =>
    have hw : weight (dec I j) = k := Nat.succ.inj ((weight_dec I j hp).trans hi)
    have h := (hc.2 _ (dec_bound hb j) hw.le).1
    rcases List.mem_append.mp hj with he | he
    · obtain ⟨hg, hd⟩ := h l he
      rw [hw] at hd
      exact ⟨fun x hx ↦ (good_step hp (hg x hx)).1, hd⟩
    · obtain ⟨s, hs, rfl⟩ := List.mem_map.mp he
      obtain ⟨hg, hd⟩ := h s hs
      rw [hw] at hd
      constructor
      · intro x hx
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
        exact (good_step hp (hg a ha)).2
      · intro x hx y hy
        obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
        obtain ⟨b, hb', rfl⟩ := List.mem_map.mp hy
        rw [dist_flip]
        exact hd a ha b hb'
  next => simp at hj

private theorem fill_stage {K k : ℕ} (hK : 0 < K) {c : Chains n} (hc : stage K k c)
    {I : Degree n} (hb : ∀ j, I j ≤ 2 ^ j.val) (hi : weight I = k + 1) :
    ∃ d : List (List (Block n)), (∀ l ∈ d, controlled K I l) ∧
      ∀ h, pair d (cob h) = pair (shell c I) h := by
  obtain ⟨H, v, h₀, he, hv, hg, hd⟩ := exists_move I hb K hK
  refine ⟨fill H v K (shell c I), ?_, fill_boundary H v K h₀ _ (shell_cycle I hc.1 ?_)⟩
  · intro s hs
    rcases mem_fill he hs with heq | ⟨t, ht, l, hl, hw⟩
    · refine ⟨fun x hx ↦ heq x hx ▸ hv, ?_⟩
      intro x hx y hy
      rw [heq x hx, heq y hy, dist_self]
      positivity
    obtain ⟨ha, hdist⟩ := controlled_shell hc hb hi hl
    constructor
    · intro x hx
      obtain ⟨a, h, i, _, hi', rfl⟩ := hw x hx
      exact hg i (hi'.trans ht) a (ha a h)
    · intro x hx y hy
      obtain ⟨a, h, i, hi₁, hi₂, rfl⟩ := hw x hx
      obtain ⟨b, h', j, hj₁, hj₂, rfl⟩ := hw y hy
      rw [hi, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
      exact (hd t ht i j hi₁ hi₂ hj₁ hj₂ a b (ha a h) (ha b h')).trans
        (add_le_add_left (hdist a h b h') _)
  · intro i hpos
    have hw : weight (dec I i) = k := Nat.succ.inj ((weight_dec I i hpos).trans hi)
    exact (hc.2 _ (dec_bound hb i) hw.le).2

private theorem exists_stage (n K : ℕ) (hK : 0 < K) (k : ℕ) :
    ∃ c : Chains n, stage K k c := by
  classical
  induction k with
  | zero =>
    refine ⟨fun _ ↦ [[default]], rfl, fun I _ hi ↦ ?_⟩
    have hz := (weight_eq_zero I).mp (Nat.eq_zero_of_le_zero hi)
    subst I
    have hg : Good (0 : Degree n) (fun _ ↦ default) := good_zero
    simp [controlled, weight, hg]
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    have step (I : Degree n) : ∃ d : List (List (Block n)),
        (weight I ≤ k → d = c I) ∧
        ((∀ j, I j ≤ 2 ^ j.val) → weight I = k + 1 →
          (∀ l ∈ d, controlled K I l) ∧ ∀ h, pair d (cob h) = pair (shell c I) h) := by
      by_cases h : (∀ j, I j ≤ 2 ^ j.val) ∧ weight I = k + 1
      · obtain ⟨d, hd⟩ := fill_stage hK hc h.1 h.2
        exact ⟨d, fun h' ↦ (Nat.not_succ_le_self k (h.2.ge.trans h')).elim, fun _ _ ↦ hd⟩
      · exact ⟨c I, fun _ ↦ rfl, fun hb hi ↦ (h ⟨hb, hi⟩).elim⟩
    choose d hd using step
    refine ⟨d, ((hd 0).1 (by simp [weight])).trans hc.1, fun I hb hi ↦ ?_⟩
    have he (h : List (Block n) → ZMod 2) : pair (shell c I) h = pair (shell d I) h := by
      apply pair_shell_eq
      intro j hj
      have hw := weight_dec I j hj
      exact ((hd _).1 (by omega)).symm
    rcases Nat.eq_or_lt_of_le hi with hi | hi
    · obtain ⟨hg, hem⟩ := (hd I).2 hb hi
      exact ⟨hg, fun _ h ↦ (hem h).trans (he h)⟩
    · have hlo : weight I ≤ k := Nat.le_of_lt_succ hi
      rw [(hd I).1 hlo]
      obtain ⟨hg, hem⟩ := hc.2 _ hb hlo
      exact ⟨hg, fun hn h ↦ (hem hn h).trans (he h)⟩

/-- Arbitrarily fine ordered chains for the product of antipodal spheres, with
the boundary identity in every dimension. -/
theorem fine_chains (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ChainSystem n, ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val),
      ∀ x ∈ l, ∀ y ∈ l, dist x y < ε := by
  let D : Degree n := fun j ↦ 2 ^ j.val
  obtain ⟨K, hK⟩ := exists_nat_gt ((weight D : ℝ) * 2 / ε)
  have hpos : (0 : ℝ) < K := lt_of_le_of_lt (by positivity) hK
  have hdiam : (weight D : ℝ) * (2 / K) < ε := by
    rw [← mul_div_assoc, div_lt_iff₀ hpos, mul_comm ε]
    exact (div_lt_iff₀ hε).mp hK
  obtain ⟨c, hc⟩ := exists_stage n K (by exact_mod_cast hpos) (weight D)
  have hw (I : Degree n) (hb : ∀ j, I j ≤ 2 ^ j.val) : weight I ≤ weight D :=
    Finset.sum_le_sum fun j _ ↦ hb j
  refine ⟨⟨c, ⟨default, hc.1⟩, fun I hb hz h ↦ ?_⟩, ?_⟩
  · exact ((hc.2 _ hb (hw I hb)).2 hz h).trans (pair_shell c I h)
  · intro l hl x hx y hy
    exact lt_of_le_of_lt (((hc.2 D (fun _ ↦ le_rfl) le_rfl).1 l hl).2 x hx y hy) hdiam

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
