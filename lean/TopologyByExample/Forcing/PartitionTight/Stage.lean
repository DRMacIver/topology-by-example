/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Row
public import TopologyByExample.Forcing.PartitionTight.Uniform

/-!
# One stage in the construction of the partition

At each stage of the construction there are given countably many closed sets and countably many
trees of finite sequences of labels, coded by one set of natural numbers. We define when another set
of natural numbers codes a line for these data, together with the new closed sets determined by the
line. This relation is arithmetical, and such a set exists.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The pair of `a` and `b` belongs to the part `k` of `S`. -/
def InRow (S : Set ℕ) (k a b : ℕ) : Prop := Nat.pair k (Nat.pair a b) ∈ S

/-- The trees of eventually vanishing points; their indices are the pairs with first component
zero. -/
def PointAt (i : ℕ) (s : Str) : Prop :=
  ∃ (k : ℕ) (σ : Str), i = Nat.pair 0 k ∧ decode k = some σ ∧ s ∈ PointTree σ

/-- The closed sets coded by `G`. The second component of the index gives the number of the set
within its stage. -/
def setsOf (G : Set ℕ) (j : ℕ) : Set Str :=
  {s | PointAt j.unpair.2 s ∨ InRow G 0 j (encode s)}

/-- The trees coded by `G`. -/
def treesOf (G : Set ℕ) (n : ℕ) : Set Node := {w | InRow G 1 n (encode w)}

/-- The graph of the sequence of bounds coded by `U`. -/
def Bound (U : Set ℕ) (m b : ℕ) : Prop := ∃ v : ℕ, InRow U 0 (m + 1) v ∧ v.unpair.2 = b

/-- The sets of a stage: the trees of eventually vanishing points and the new pieces. -/
def stageSet (c : ℕ → Set Str) (β : ℕ → ℕ → Prop) (i : ℕ) : Set Str :=
  {s | PointAt i s ∨ ∃ (k n : ℕ) (σ : Str), i = Nat.pair 1 k ∧ decode k = some (n, σ) ∧
    s ∈ Piece c β n σ}

/-- The set `U` codes a line for the data coded by `G`, and the sets given by the line. -/
structure IsStage (G U : Set ℕ) : Prop where
  total : ∀ j, ∃ v, InRow U 0 j v
  unique : ∀ j v v', InRow U 0 j v → InRow U 0 j v' → v = v'
  step : ∀ j v v', InRow U 0 j v → InRow U 0 (j + 1) v' →
    Advance (setsOf G) (treesOf G) j v.unpair.2 v'.unpair.1 v'.unpair.2
  sets : ∀ i s, InRow U 1 i s ↔ ∃ s' : Str, encode s' = s ∧
    s' ∈ stageSet (setsOf G) (Bound U) i

/-! ### Definability -/

omit [TransitiveModel V] in
/-- A uniformly arithmetical property as an unspecified predicate. -/
theorem UAr.name {α : Type*} [Primcodable α] {R : Set ℕ → Set ℕ → α → Prop} (h : UAr V R) :
    ∃ Q : Set ℕ → Set ℕ → α → Prop, UAr V Q ∧ ∀ G U a, R G U a ↔ Q G U a :=
  ⟨R, h, fun _ _ _ ↦ Iff.rfl⟩

private theorem uar_pointAt : UAr V fun _ _ (p : ℕ × Str) ↦ PointAt p.1 p.2 := by
  simp only [PointAt, PointTree, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

theorem uar_setsOf : UAr V fun G _ (p : ℕ × Str) ↦ p.2 ∈ setsOf G p.1 := by
  obtain ⟨Q, hQ, h⟩ := (uar_pointAt (V := V)).name
  have h (G U : Set ℕ) (i : ℕ) (s : Str) : PointAt i s ↔ Q G U (i, s) := h G U (i, s)
  refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦ Q G U (p.1.unpair.2, p.2) ∨
    Nat.pair 0 (Nat.pair p.1 (encode p.2)) ∈ G) ?_ fun G U p ↦ or_congr (h G U _ _).symm Iff.rfl
  uarith [hQ, Primrec₂.natPair, Primrec.unpair]

private theorem uar_early :
    UAr V fun G U (p : ℕ × Str) ↦ Early (setsOf G) (Bound U) p.1 p.2 := by
  obtain ⟨Q, hQ, h⟩ := (uar_setsOf (V := V)).name
  have h (G U : Set ℕ) (i : ℕ) (s : Str) : s ∈ setsOf G i ↔ Q G U (i, s) := h G U (i, s)
  refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦ ∃ (t : Str) (b : ℕ),
    (∃ v : ℕ, Nat.pair 0 (Nat.pair (p.1 + 1) v) ∈ U ∧ v.unpair.2 = b) ∧ t <+: p.2 ∧
      encode t ≤ b ∧ ¬ Q G U (p.1, t)) ?_ fun G U p ↦ by simp only [← h]; rfl
  uarith [hQ, Primrec₂.natPair, Primrec.unpair]

private theorem uar_valid :
    UAr V fun G U (p : ℕ × Str) ↦ Valid (setsOf G) (Bound U) p.1 p.2 := by
  obtain ⟨Q, hQ, h⟩ := (uar_setsOf (V := V)).name
  have h (G U : Set ℕ) (i : ℕ) (s : Str) : s ∈ setsOf G i ↔ Q G U (i, s) := h G U (i, s)
  obtain ⟨E, hE, hE'⟩ := (uar_early (V := V)).name
  have hE' (G U : Set ℕ) (i : ℕ) (s : Str) :
    Early (setsOf G) (Bound U) i s ↔ E G U (i, s) := hE' G U (i, s)
  refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦
    (∀ m : ℕ, m < p.1 → ∃ t : Str, t <+: p.2 ∧ ¬ Q G U (m, t)) ∧
      ∀ m : ℕ, p.1 = m + 1 → ∃ b : ℕ, (∃ v : ℕ, Nat.pair 0 (Nat.pair (m + 1) v) ∈ U ∧
        v.unpair.2 = b) ∧ b ≤ p.2.length ∧ ¬ E G U (m, p.2)) ?_
    fun G U p ↦ by simp only [← h, ← hE']; rfl
  uarith [hQ, hE, Primrec₂.natPair, Primrec.unpair]

theorem uar_stageSet :
    UAr V fun G U (p : ℕ × Str) ↦ p.2 ∈ stageSet (setsOf G) (Bound U) p.1 := by
  obtain ⟨Q, hQ, h⟩ := (uar_pointAt (V := V)).name
  have h (G U : Set ℕ) (i : ℕ) (s : Str) : PointAt i s ↔ Q G U (i, s) := h G U (i, s)
  obtain ⟨E, hE, hE'⟩ := (uar_early (V := V)).name
  have hE' (G U : Set ℕ) (i : ℕ) (s : Str) :
    Early (setsOf G) (Bound U) i s ↔ E G U (i, s) := hE' G U (i, s)
  obtain ⟨W, hW, hW'⟩ := (uar_valid (V := V)).name
  have hW' (G U : Set ℕ) (i : ℕ) (s : Str) :
    Valid (setsOf G) (Bound U) i s ↔ W G U (i, s) := hW' G U (i, s)
  refine UAr.of_iff (R := fun G U (p : ℕ × Str) ↦ Q G U (p.1, p.2) ∨
    ∃ (k n : ℕ) (σ : Str), p.1 = Nat.pair 1 k ∧ decode k = some (n, σ) ∧
      (W G U (n, σ) ∧ ∀ τ : Str, τ <+: σ → W G U (n, τ) → τ = σ) ∧
        (p.2 <+: σ ∨ σ <+: p.2) ∧ ∀ m b : ℕ, n ≤ m →
          (∃ v : ℕ, Nat.pair 0 (Nat.pair (m + 1) v) ∈ U ∧ v.unpair.2 = b) →
            b ≤ p.2.length → E G U (m, p.2)) ?_
    fun G U p ↦ by simp only [← h, ← hE', ← hW']; rfl
  uarith [hQ, hE, hW, Primrec₂.natPair, Primrec.unpair]

/-- Avoiding the given sets is arithmetical. -/
theorem uar_avoids :
    UAr V fun G _ (p : ℕ × ℕ × ℕ) ↦ Avoids (setsOf G p.1) p.2.1 p.2.2 := by
  obtain ⟨Q, hQ, h⟩ := (uar_setsOf (V := V)).name
  have h (G U : Set ℕ) (i : ℕ) (s : Str) : s ∈ setsOf G i ↔ Q G U (i, s) := h G U (i, s)
  refine UAr.of_iff (R := fun G U (p : ℕ × ℕ × ℕ) ↦ mark p.2.2 = p.2.1 ∧
    ∀ s : ℕ, s ∈ strs p.2.2 → ∀ t : Str, encode t = s → ¬ Q G U (p.1, t)) ?_
    fun G U p ↦ by simp only [← h]; rfl
  uarith [hQ, primrec_mark, primrec_strs]

/-- The step in the construction of the line is arithmetical. -/
theorem uar_advance : UAr V fun G _ (p : ℕ × ℕ × ℕ) ↦ Advance (setsOf G) (treesOf G) p.1
    p.2.1.unpair.2 p.2.2.unpair.1 p.2.2.unpair.2 := by
  obtain ⟨Q, hQ, h⟩ := (uar_avoids (V := V)).name
  have h (G U : Set ℕ) (i m x : ℕ) : Avoids (setsOf G i) m x ↔ Q G U (i, m, x) := h G U (i, m, x)
  refine UAr.of_iff (R := fun G U (p : ℕ × ℕ × ℕ) ↦ p.2.1.unpair.2 < p.2.2.unpair.1 ∧
    (∀ w : Node, w.length = p.1 → (∀ x : ℕ, x ∈ w → x ≤ p.2.1.unpair.2) →
      encode w ≤ p.2.2.unpair.1) ∧
    p.2.2.unpair.1 < p.2.2.unpair.2 ∧ p.1 ≤ p.2.2.unpair.2 ∧
    (∀ i : ℕ, i ≤ p.1 → ∀ w : Node, w.length = p.1 → encode w ≤ p.2.2.unpair.1 →
      Nat.pair 1 (Nat.pair i (encode w)) ∈ G →
      (∃ x : ℕ, Q G U (p.1, p.2.2.unpair.1, x) ∧
        Nat.pair 1 (Nat.pair i (encode (w ++ [x]))) ∈ G) →
      ∃ x : ℕ, x ≤ p.2.2.unpair.2 ∧ Q G U (p.1, p.2.2.unpair.1, x) ∧
        Nat.pair 1 (Nat.pair i (encode (w ++ [x]))) ∈ G) ∧
    (∀ i : ℕ, i ≤ p.1 →
      (∃ w : Node, Nat.pair 1 (Nat.pair i (encode w)) ∈ G ∧ w.length = p.1 + 1) →
      ∃ w : Node, Nat.pair 1 (Nat.pair i (encode w)) ∈ G ∧ w.length = p.1 + 1 ∧
        ∀ x : ℕ, x ∈ w → x ≤ p.2.2.unpair.2)) ?_ fun G U p ↦ by
      simp only [← h]
      exact ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩,
        fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩⟩
  uarith [hQ, Primrec₂.natPair, Primrec.unpair]

/-- **The relation is definable in the model.** -/
theorem definable_isStage : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ IsStage G U) := by
  obtain ⟨Q, hQ, h⟩ := (uar_advance (V := V)).name
  have h (G U : Set ℕ) (i m x : ℕ) : Advance (setsOf G) (treesOf G) i m.unpair.2 x.unpair.1
    x.unpair.2 ↔ Q G U (i, m, x) := h G U (i, m, x)
  obtain ⟨W, hW, hW'⟩ := (uar_stageSet (V := V)).name
  have hW' (G U : Set ℕ) (i : ℕ) (s : Str) :
    s ∈ stageSet (setsOf G) (Bound U) i ↔ W G U (i, s) := hW' G U (i, s)
  refine UAr.definable (UAr.of_iff (R := fun G U (_ : ℕ) ↦
    (∀ j : ℕ, ∃ v : ℕ, Nat.pair 0 (Nat.pair j v) ∈ U) ∧
    (∀ j v v' : ℕ, Nat.pair 0 (Nat.pair j v) ∈ U → Nat.pair 0 (Nat.pair j v') ∈ U → v = v') ∧
    (∀ j v v' : ℕ, Nat.pair 0 (Nat.pair j v) ∈ U → Nat.pair 0 (Nat.pair (j + 1) v') ∈ U →
      Q G U (j, v, v')) ∧
    ∀ i s : ℕ, Nat.pair 1 (Nat.pair i s) ∈ U ↔ ∃ s' : Str, encode s' = s ∧ W G U (i, s')) ?_
    fun G U p ↦ by
      simp only [← h, ← hW']
      exact ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩, fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩⟩)
  uarith [hQ, hW, Primrec₂.natPair]

/-! ### Existence -/

/-- **There is a stage for all data in the model**, such that the marks are taken from the rows of a
given set in the model. -/
theorem exists_isStage {G y : Set ℕ} (hG : G ∈ reals V) (hyV : y ∈ reals V)
    (hy : ∀ j m : ℕ, ∃ k ∈ {k | Nat.pair j k ∈ y}, m ≤ k) :
    ∃ U ∈ reals V, IsStage G U ∧ ∀ j v, InRow U 0 (j + 1) v →
      Nat.pair j v.unpair.1 ∈ y := by
  have hA := arithClosed_reals (V := V)
  have hyA : Ar (reals V) (fun n : ℕ ↦ n ∈ y) := by
    unfold Ar; simpa using hyV
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ i m x, Advance (setsOf G)
      (treesOf G) i m.unpair.2 x.unpair.1 x.unpair.2 ↔ Q (i, m, x) :=
    ⟨_, uar_advance.ar hG hG, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨f, hf0, hf, hfA⟩ := Ar.exists_seq hA
    (R := fun j v v' ↦ Nat.pair j v'.unpair.1 ∈ y ∧ Q (j, v, v'))
    (by arith hA [hQ, hyA, Primrec₂.natPair, Primrec.unpair]) fun j v ↦ by
      obtain ⟨z, B, hz, hs⟩ := exists_advance (setsOf G) (treesOf G) (hy j) j v.unpair.2
      exact ⟨Nat.pair z B, by simpa using hz, (h _ _ _).mp (by simpa using hs)⟩
  obtain ⟨F, hF, hFf⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals V) F ∧ ∀ j v, f j = v ↔ F (j, v) :=
    ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
  let U₀ : Set ℕ := {n | F n.unpair.2.unpair ∧ n.unpair.1 = 0}
  have hU₀ : U₀ ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ F n.unpair.2.unpair ∧ n.unpair.1 = 0) := by
      arith hA [hF, Primrec.unpair]
    unfold Ar at this
    simpa using this
  obtain ⟨W, hW, hW'⟩ : ∃ W : ℕ × Str → Prop, Ar (reals V) W ∧ ∀ i s,
      s ∈ stageSet (setsOf G) (Bound U₀) i ↔ W (i, s) :=
    ⟨_, uar_stageSet.ar hG hU₀, fun _ _ ↦ Iff.rfl⟩
  let U : Set ℕ := {n | (F n.unpair.2.unpair ∧ n.unpair.1 = 0) ∨ (n.unpair.1 = 1 ∧
    ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))}
  have hU : U ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ (F n.unpair.2.unpair ∧ n.unpair.1 = 0) ∨ (n.unpair.1 = 1 ∧
        ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))) := by
      arith hA [hF, hW, Primrec.unpair]
    unfold Ar at this
    simpa using this
  have hU0 (j v : ℕ) : InRow U 0 j v ↔ f j = v := by simp [InRow, U, hFf]
  have hU0' (j v : ℕ) : InRow U₀ 0 j v ↔ f j = v := by simp [InRow, U₀, hFf]
  have hB : Bound U = Bound U₀ := by
    funext m b
    simp only [Bound, hU0, hU0']
  refine ⟨U, hU, ⟨fun j ↦ ⟨_, (hU0 j _).mpr rfl⟩, fun j v v' hv hv' ↦ ?_, fun j v v' hv hv' ↦ ?_,
    fun i s ↦ ?_⟩, fun j v hv ↦ ?_⟩
  · exact ((hU0 _ _).mp hv).symm.trans ((hU0 _ _).mp hv')
  · rw [← (hU0 _ _).mp hv, ← (hU0 _ _).mp hv']
    exact (h _ _ _).mpr (hf j).2
  · rw [hB]
    simp [InRow, U, hW']
  · rw [← (hU0 _ _).mp hv]
    exact (hf j).1

/-- The marks and bounds coded by a stage. -/
theorem IsStage.exists_line {G U : Set ℕ} (h : IsStage G U) : ∃ num bd : ℕ → ℕ,
    (∀ j v, InRow U 0 (j + 1) v ↔ v = Nat.pair (num j) (bd j)) ∧
    (∃ H, Advance (setsOf G) (treesOf G) 0 H (num 0) (bd 0)) ∧
    ∀ j, Advance (setsOf G) (treesOf G) (j + 1) (bd j) (num (j + 1)) (bd (j + 1)) := by
  choose f hf using h.total
  refine ⟨fun j ↦ (f (j + 1)).unpair.1, fun j ↦ (f (j + 1)).unpair.2, fun j v ↦ ?_,
    ⟨_, h.step 0 _ _ (hf 0) (hf 1)⟩, fun j ↦ h.step (j + 1) _ _ (hf (j + 1)) (hf (j + 2))⟩
  rw [Nat.pair_unpair]
  exact ⟨fun hv ↦ h.unique _ _ _ hv (hf _), fun hv ↦ hv ▸ hf _⟩

end TopologyByExample.Forcing.PartitionTight
