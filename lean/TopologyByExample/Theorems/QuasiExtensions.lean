/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.QuasiGDelta
import all TopologyByExample.Theorems.QuasiTransfers

/-!
# Quasi-metrics on open and closed extensions

Truncate distances within the old space at one. The two extensions put the
new point at distance zero in one direction and one in the other. This forces
every forward Cauchy sequence eventually to stay on one side of the partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CompatibleQuasiMetric

private noncomputable def extended (q : CompatibleQuasiMetric X) (a b : ℝ) :
    Option X → Option X → ℝ
  | none, none => 0
  | none, some _ => a
  | some _, none => b
  | some x, some y => min (q.d x y) 1

variable (q : CompatibleQuasiMetric X) {a b : ℝ} [t : TopologicalSpace (Option X)]

private noncomputable def adjoin (ha : 0 ≤ a) (hb : 0 ≤ b) (he : a + b = 1)
    (h : ∀ x : Option X, (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε)
      (fun ε ↦ {y | extended q a b x y < ε})) : CompatibleQuasiMetric (Option X) where
  d := extended q a b
  nonneg x y := by
    cases x <;> cases y <;> simp [extended, q.nonneg, ha, hb]
  self x := by cases x <;> simp [extended, q.self]
  sep x y h k := by
    cases x <;> cases y <;> simp only [extended, Option.some.injEq] at h k ⊢
    · simp [h, k] at he
    · simp [h, k] at he
    · exact cut_sep q _ _ h k
  triangle x y z := by
    have he' := (add_comm b a).trans he
    cases x <;> cases y <;> cases z <;>
      simp only [extended, add_zero, zero_add, le_refl, le_add_iff_nonneg_left,
        le_add_iff_nonneg_right, le_inf_iff, q.nonneg, zero_le_one, and_self, he, he',
        min_le_right]
    exact cut_triangle (q.nonneg _ _) (q.nonneg _ _) zero_le_one (q.triangle _ _ _)
  basis := h

private theorem complete_adjoin (hq : q.SmythComplete) (ha : a = 1 ∨ b = 1)
    (r : CompatibleQuasiMetric (Option X)) (he : r.d = extended q a b) :
    r.SmythComplete := by
  intro u hu
  obtain ⟨N, hN⟩ := hu 1 zero_lt_one
  have h : (∀ᶠ n in atTop, u n = none) ∨ (∀ᶠ n in atTop, ∃ x, u n = some x) := by
    rcases ha with ha | hb
    · by_cases h : ∃ i ≥ N, u i = none
      · obtain ⟨i, hi, hi'⟩ := h
        left
        filter_upwards [eventually_ge_atTop i] with j hj
        have ht := hN i hi j hj
        rw [he, hi'] at ht
        cases h : u j with
        | none => rfl
        | some y => simp [h, extended, ha] at ht
      · right
        filter_upwards [eventually_ge_atTop N] with j hj
        cases h' : u j with
        | none => exact (h ⟨j, hj, h'⟩).elim
        | some y => exact ⟨y, rfl⟩
    · by_cases h : ∃ i ≥ N, ∃ x, u i = some x
      · obtain ⟨i, hi, x, hi'⟩ := h
        right
        filter_upwards [eventually_ge_atTop i] with j hj
        have ht := hN i hi j hj
        rw [he, hi'] at ht
        cases h : u j with
        | none => simp [h, extended, hb] at ht
        | some y => exact ⟨y, rfl⟩
      · left
        filter_upwards [eventually_ge_atTop N] with j hj
        cases h' : u j with
        | none => rfl
        | some y => exact (h ⟨j, hj, y, h'⟩).elim
  rcases h with h | h
  · refine ⟨none, fun ε hε ↦ h.mono fun n hn ↦ ?_⟩
    rw [hn, r.self]
    exact ⟨hε, hε⟩
  · exact limit_of_eventually hq hu some (fun _ _ ↦ by rw [he]; rfl) h

end CompatibleQuasiMetric

open CompatibleQuasiMetric

namespace OpenExtension

private noncomputable def adjoinPoint (q : CompatibleQuasiMetric X) :
    CompatibleQuasiMetric (OpenExtension X) := by
  refine adjoin (t := inferInstanceAs (TopologicalSpace (OpenExtension X)))
    q le_rfl zero_le_one (zero_add _) ?_
  intro x
  constructor
  intro s
  cases x with
  | none =>
    refine (mem_nhds_point (X := X) (s := s)).trans ?_
    constructor
    · rintro rfl
      exact ⟨1, zero_lt_one, subset_univ _⟩
    · rintro ⟨ε, hε, h⟩
      apply eq_univ_of_forall
      intro y
      apply h
      cases y <;> exact hε
  | some x =>
    have hm (t : Set (OpenExtension X)) : t ∈ 𝓝 (some x : OpenExtension X) ↔
        some ⁻¹' t ∈ 𝓝 x := by rw [nhds_some, mem_map]
    refine ((hm s).trans (q.basis _).mem_iff).trans ?_
    constructor
    · rintro ⟨ε, hε, h⟩
      refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ ?_⟩
      cases y <;> simp only [extended, lt_min_iff, mem_ofPred_eq, min_lt_iff,
        lt_self_iff_false, or_false, and_false] at hy
      exact h (hy.1.elim id (hy.2.trans ·))
    · rintro ⟨ε, hε, h⟩
      exact ⟨ε, hε, fun y hy ↦ h (show min (q.d x y) 1 < ε from
        lt_of_le_of_lt (min_le_left _ _) hy)⟩

/-- The open extension preserves and reflects quasi-metrizability. -/
theorem quasiMetrizableSpace_iff :
    QuasiMetrizableSpace (OpenExtension X) ↔ QuasiMetrizableSpace X :=
  ⟨fun h ↦ h.of_embedding isEmbedding_some, fun h ↦ h.map adjoinPoint⟩

/-- In an open extension the old space is a Gδ subspace. -/
theorem completelyQuasiMetrizableSpace_iff :
    CompletelyQuasiMetrizableSpace (OpenExtension X) ↔ CompletelyQuasiMetrizableSpace X := by
  refine ⟨fun h ↦ h.of_inter isEmbedding_some isClosed_univ isOpen_range_some.isGδ
    (univ_inter _).symm, ?_⟩
  rintro ⟨q, hq⟩
  exact ⟨adjoinPoint q, complete_adjoin
    (t := inferInstanceAs (TopologicalSpace (OpenExtension X))) q hq
    (a := 0) (Or.inr rfl) (adjoinPoint q) rfl⟩

/-- The open extension preserves and reflects quasi-Polishness. -/
theorem quasiPolishSpace_iff : QuasiPolishSpace (OpenExtension X) ↔ QuasiPolishSpace X :=
  and_congr secondCountableTopology_iff completelyQuasiMetrizableSpace_iff

end OpenExtension

namespace ClosedExtension

private noncomputable def adjoinPoint (q : CompatibleQuasiMetric X) :
    CompatibleQuasiMetric (ClosedExtension X) := by
  refine adjoin (t := inferInstanceAs (TopologicalSpace (ClosedExtension X)))
    q zero_le_one le_rfl (add_zero _) ?_
  intro x
  constructor
  intro s
  cases x with
  | none =>
    have hm (t : Set (ClosedExtension X)) : t ∈ 𝓝 (point : ClosedExtension X) ↔
        point ∈ t := by rw [nhds_point, mem_pure]
    refine (hm s).trans ?_
    constructor
    · intro hs
      refine ⟨1, zero_lt_one, fun y hy ↦ ?_⟩
      cases y with
      | none => exact hs
      | some y => exact (lt_irrefl (1 : ℝ) hy).elim
    · rintro ⟨ε, hε, h⟩
      exact h (show (0 : ℝ) < ε from hε)
  | some x =>
    refine (mem_nhds_some (x := x) (s := s)).trans ?_
    rw [(q.basis _).mem_iff]
    constructor
    · rintro ⟨⟨ε, hε, h⟩, hp⟩
      refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ ?_⟩
      cases y with
      | none => exact hp
      | some y =>
        simp only [extended, lt_min_iff, mem_ofPred_eq, min_lt_iff,
          lt_self_iff_false, or_false] at hy
        exact h (hy.1.elim id (hy.2.trans ·))
    · rintro ⟨ε, hε, h⟩
      exact ⟨⟨ε, hε, fun y hy ↦ h (show min (q.d x y) 1 < ε from
        lt_of_le_of_lt (min_le_left _ _) hy)⟩, h hε⟩

/-- The closed extension preserves and reflects quasi-metrizability. -/
theorem quasiMetrizableSpace_iff :
    QuasiMetrizableSpace (ClosedExtension X) ↔ QuasiMetrizableSpace X :=
  ⟨fun h ↦ h.of_embedding isEmbedding_some, fun h ↦ h.map adjoinPoint⟩

/-- The closed extension preserves and reflects complete quasi-metrizability. -/
theorem completelyQuasiMetrizableSpace_iff :
    CompletelyQuasiMetrizableSpace (ClosedExtension X) ↔ CompletelyQuasiMetrizableSpace X := by
  refine ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_some, ?_⟩
  rintro ⟨q, hq⟩
  exact ⟨adjoinPoint q, complete_adjoin
    (t := inferInstanceAs (TopologicalSpace (ClosedExtension X))) q hq
    (b := 0) (Or.inl rfl) (adjoinPoint q) rfl⟩

/-- The closed extension preserves and reflects quasi-Polishness. -/
theorem quasiPolishSpace_iff : QuasiPolishSpace (ClosedExtension X) ↔ QuasiPolishSpace X :=
  and_congr secondCountableTopology_iff completelyQuasiMetrizableSpace_iff

end ClosedExtension

end TopologyByExample
