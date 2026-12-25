/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InvariantLength
public import Mathlib.Topology.Compactness.SigmaCompact
import TopologyByExample.OpenProblems.Resolved.SigmaCompactFactor

/-!
# Zero-dimensional subgroups of σ-compact groups

Let `S` be a subgroup of a σ-compact subgroup of a topological group `G`, and suppose that `S` has
a base of clopen sets. For a continuous real function `f` on `S` and `a < b` we find a subset `P` of
`S` that contains all points with `f ≤ a` and no point with `f ≥ b`, such that `P` and its
complement in `S` are open for a left invariant pseudometric that is continuous on `G`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.InvariantLength

variable {G : Type*} [Group G] [TopologicalSpace G]

omit [TopologicalSpace G] in
/-- The first set of a sequence of clopen sets that contains a point depends locally constantly on
the point. -/
private theorem exists_forall_le {μ : G → ℝ} {S : Set G} {R : ℕ → Set G} {y : G}
    (hR : ∀ n, ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → (z ∈ R n ↔ y ∈ R n)) (n : ℕ) :
    ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → ∀ m ≤ n, (z ∈ R m ↔ y ∈ R m) := by
  induction n with
  | zero =>
    obtain ⟨δ, hδ, h⟩ := hR 0
    exact ⟨δ, hδ, fun z hz hlt m hm ↦ by rw [Nat.le_zero.1 hm]; exact h z hz hlt⟩
  | succ n ih =>
    obtain ⟨δ, hδ, h⟩ := hR (n + 1)
    obtain ⟨η, hη, h'⟩ := ih
    refine ⟨min δ η, lt_min hδ hη, fun z hz hlt m hm ↦ ?_⟩
    rcases Nat.le_succ_iff.1 hm with hm | rfl
    · exact h' z hz (hlt.trans_le (min_le_right _ _)) m hm
    · exact h z hz (hlt.trans_le (min_le_left _ _))

omit [TopologicalSpace G] in
private theorem exists_partition {μ : G → ℝ} {S : Set G} {R : ℕ → Set G}
    (hR : ∀ y ∈ S, ∀ n, ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → (z ∈ R n ↔ y ∈ R n))
    (hcov : ∀ y ∈ S, ∃ n, y ∈ R n) (A : Set ℕ) :
    ∃ P : Set G, (∀ y ∈ S, ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → (z ∈ P ↔ y ∈ P)) ∧
      ∀ y ∈ S, ∃ n, y ∈ R n ∧ (y ∈ P ↔ n ∈ A) := by
  classical
  let P : Set G := {y | ∃ n, y ∈ R n ∧ (∀ m < n, y ∉ R m) ∧ n ∈ A}
  have hP {y : G} {n : ℕ} (hn : y ∈ R n) (hlt : ∀ m < n, y ∉ R m) : y ∈ P ↔ n ∈ A := by
    refine ⟨fun ⟨m, hm, hm', hA⟩ ↦ ?_, fun hA ↦ ⟨n, hn, hlt, hA⟩⟩
    rcases lt_trichotomy m n with h | h | h
    · exact (hlt m h hm).elim
    · exact h ▸ hA
    · exact (hm' n h hn).elim
  refine ⟨P, fun y hy ↦ ?_, fun y hy ↦
    ⟨Nat.find (hcov y hy), Nat.find_spec (hcov y hy),
      hP (Nat.find_spec (hcov y hy)) fun m hm ↦ Nat.find_min (hcov y hy) hm⟩⟩
  obtain ⟨δ, hδ, h⟩ := exists_forall_le (hR y hy) (Nat.find (hcov y hy))
  refine ⟨δ, hδ, fun z hz hlt ↦ ?_⟩
  rw [hP (Nat.find_spec (hcov y hy)) fun m hm ↦ Nat.find_min (hcov y hy) hm]
  exact hP ((h z hz hlt _ le_rfl).2 (Nat.find_spec (hcov y hy))) fun m hm hzm ↦
    Nat.find_min (hcov y hy) hm ((h z hz hlt m hm.le).1 hzm)

variable [IsTopologicalGroup G]

/-- Separation of the values of a continuous function on a subgroup with a base of clopen sets. The
characteristic functions of clopen sets are given by functions on the whole group. -/
theorem exists_separation {S Q : Subgroup G} (hQ : IsSigmaCompact (Q : Set G)) (hSQ : S ≤ Q)
    (hz : ∀ U ∈ 𝓝 (1 : G), ∃ χ : G → ℝ, ContinuousOn χ S ∧ χ 1 = 1 ∧
      ∀ g ∈ S, (χ g = 0 ∨ χ g = 1) ∧ (χ g = 1 → g ∈ U))
    {f : G → ℝ} (hf : ContinuousOn f S) {a b : ℝ} (hab : a < b) :
    ∃ μ : G → ℝ, IsLength μ ∧ ∃ P : Set G,
      (∀ y ∈ S, ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → (z ∈ P ↔ y ∈ P)) ∧
      ∀ y ∈ S, (y ∈ P → f y < b) ∧ (y ∉ P → a < f y) := by
  obtain ⟨ν, hν, hνf⟩ := exists_length_subgroup hQ hSQ hf
  choose χ hχ hχ1 hχS using fun i : ℕ ↦
    hz _ (hν.ball_mem_nhds (δ := 1 / ((i : ℝ) + 1)) (by positivity))
  choose κ hκ hκχ using fun i ↦ exists_length_subgroup hQ hSQ (hχ i)
  obtain ⟨μ, hμ, hμκ⟩ := exists_dominating κ hκ
  have hloc (i : ℕ) (y) (hy : y ∈ S) :
      ∃ δ > 0, ∀ z ∈ S, μ (y⁻¹ * z) < δ → χ i z = χ i y := by
    obtain ⟨η, hη, h1⟩ := hκχ i y hy 1 one_pos
    obtain ⟨δ, hδ, h2⟩ := hμκ i η hη
    refine ⟨δ, hδ, fun z hz hlt ↦ ?_⟩
    have h3 := h1 z hz (h2 _ hlt)
    rcases (hχS i z hz).1 with h4 | h4 <;> rcases (hχS i y hy).1 with h5 | h5 <;>
      rw [h4, h5] at h3 ⊢ <;> norm_num at h3
  choose η hη hηχ using fun i ↦ hloc i 1 S.one_mem
  have : SigmaCompactSpace Q := isSigmaCompact_iff_sigmaCompactSpace.1 hQ
  have hμQ : IsLength fun q : Q ↦ μ q.val :=
    ⟨hμ.continuous.comp continuous_subtypeVal, hμ.one, fun g ↦ hμ.inv g.val,
      fun g h ↦ hμ.mul_le g.val h.val, fun g ↦ hμ.le_one g.val⟩
  choose X hX hXS using fun i ↦
    hμQ.exists_countable (fun s : S ↦ (⟨s.val, hSQ s.property⟩ : Q)) fun _ ↦ η i
  have hXS' (i : ℕ) (y) (hy : y ∈ S) : ∃ x : X i, χ i (x.val.val⁻¹ * y) = 1 := by
    obtain ⟨x, hx, h1⟩ := hXS i ⟨y, hy⟩ ⟨y, hSQ hy⟩ (by
      change μ (y⁻¹ * y) < η i
      rw [inv_mul_cancel, hμ.one]
      exact hη i)
    refine ⟨⟨x, hx⟩, ?_⟩
    rw [hηχ i _ (S.mul_mem (S.inv_mem x.property) hy) (by rw [inv_one, one_mul]; exact h1), hχ1]
  have (i : ℕ) : Countable (X i) := (hX i).to_subtype
  have : Nonempty (Σ i, X i) := ⟨⟨0, (hXS' 0 1 S.one_mem).choose⟩⟩
  obtain ⟨s, hs⟩ := exists_surjective_nat (Σ i, X i)
  let D (j : Σ i, X i) : Set G := {y | χ j.1 (j.2.val.val⁻¹ * y) = 1}
  let Good (j : Σ i, X i) : Prop := (∀ z ∈ S, z ∈ D j → f z < b) ∨ ∀ z ∈ S, z ∈ D j → a < f z
  obtain ⟨P, hP, hPR⟩ := exists_partition (μ := μ) (S := S)
    (R := fun n ↦ {y | Good (s n) ∧ y ∈ D (s n)})
    (fun y hy n ↦ by
      obtain ⟨δ, hδ, h⟩ := hloc (s n).1 ((s n).2.val.val⁻¹ * y)
        (S.mul_mem (S.inv_mem (s n).2.val.property) hy)
      refine ⟨δ, hδ, fun z hz hlt ↦ and_congr_right fun _ ↦ ?_⟩
      change χ _ _ = 1 ↔ χ _ _ = 1
      rw [h _ (S.mul_mem (S.inv_mem (s n).2.val.property) hz) (by
        rwa [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left])])
    (fun y hy ↦ by
      obtain ⟨δ, hδ, h⟩ := hνf y hy ((b - a) / 2) (by linarith)
      obtain ⟨i, hi⟩ := exists_nat_one_div_lt (half_pos hδ)
      obtain ⟨x, hx⟩ := hXS' i y hy
      obtain ⟨n, hn⟩ := hs ⟨i, x⟩
      have h1 (z) (hz : z ∈ S) (hzD : z ∈ D (s n)) : |f z - f y| < (b - a) / 2 := by
        rw [hn] at hzD
        have h2 := (hχS i _ (S.mul_mem (S.inv_mem x.val.property) hz)).2 hzD
        have h3 := (hχS i _ (S.mul_mem (S.inv_mem x.val.property) hy)).2 hx
        have h4 := hν.triangle y x.val.val z
        rw [hν.comm y x.val.val] at h4
        change ν _ < _ at h2 h3
        exact h z hz (by linarith)
      refine ⟨n, ?_, by rw [hn]; exact hx⟩
      rcases lt_or_ge (f y) ((a + b) / 2) with h2 | h2
      · refine .inl fun z hz hzD ↦ ?_
        have := abs_sub_lt_iff.1 (h1 z hz hzD)
        linarith
      · refine .inr fun z hz hzD ↦ ?_
        have := abs_sub_lt_iff.1 (h1 z hz hzD)
        linarith)
    {n | ∀ z ∈ S, z ∈ D (s n) → f z < b}
  refine ⟨μ, hμ, P, hP, fun y hy ↦ ?_⟩
  obtain ⟨n, ⟨hg, hyD⟩, hyP⟩ := hPR y hy
  exact ⟨fun h ↦ hyP.1 h y hy hyD, fun h ↦ (hg.resolve_left fun h' ↦ h (hyP.2 h')) y hy hyD⟩

end TopologyByExample.OpenProblems.Resolved.InvariantLength
