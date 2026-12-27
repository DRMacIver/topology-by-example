/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.PairOracle
public import TopologyByExample.Forcing.Capture.Signs.Models.SelectedExam

/-!
# Uniform changes of basis in an exam

A position map can depend on the entire input array and exam.
Every arithmetic position map gives two programs, one for positions
and one for the rational cuts on the substituted monomials.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh Germ

/-- Choose input positions from a basis, an exam, a parameter and a row. -/
abbrev Reindex := ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ℕ → ℕ → ℕ

/-- The arithmetic property needed for Borel measurability in each extension. -/
def Known (w : Reindex.{u}) :=
  ∀ m : Language.{u}, ∀ [Numerical m], ∀ v e, Germ.Array m.space m.tests v → e ∈ m.tests →
    m.Fn fun t _ (p : ℕ × ℕ) ↦ w v e t p.1 p.2

/-- The two programs use the same oracle input and the two halves of one token. -/
structure Selection.Computes (a : Selection.{u}) (k : ZFSet.{u}) (w : Reindex.{u}) : Prop where
  /-- The position for each natural number. -/
  index : ∀ v e t i n j, a.graph (unpack k).1 (input e t v t ∅)
    (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat n)) (zfNat j)) ↔ w v e t i n = j
  /-- The coefficient after a change of positions. -/
  compare : ∀ v e t i n s q, a.cut (unpack k).2 (input e t v t ∅) (entry (i, n, s) q) ↔
    fraction q < matrix (exam e t) i n (s.image (w v e t i))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

theorem Selection.compile {m : Language.{u}} [Numerical m]
    {w : Reindex.{u}} {W : Oracle.{u} → ℕ → ℕ → ℕ}
    (hs : Stored V m.space m.tests)
    (hw : m.Fn fun _ f (p : ℕ × ℕ) ↦ W f p.1 p.2)
    (he : ∀ v e t, W (pairOracle (input e t v t ∅)) = w v e t) :
    ∃ a : Selection.{u}, ∃ k ∈ V, a.Computes k w := by
  have ha := Scalar.realAt (α := ℕ × ℕ × Finset ℕ) m 0
  obtain ⟨R, hr, k, hk, hi⟩ := uniform_arith hs pair_lookup hw
  obtain ⟨T, ht, l, hl, hf⟩ := uniform_arith hs pair_lookup
    (ha.reindex (w := fun _ ↦ W) hw)
  refine ⟨⟨R, T, hr, ht⟩, _, pair_mem hk hl, ?_⟩
  constructor
  · intro v e t i n j
    have h := hi _ (pair_total m (input e t v t ∅)) ((i, n), j)
    dsimp only at h
    rw [he] at h
    simp only [unpack_pair]
    exact h
  intro v e t i n s q
  have h := hf _ (pair_total m (input e t v t ∅)) ((i, n, s), q)
  dsimp only at h
  rw [pair_exam, he] at h
  simp only [unpack_pair]
  exact h

/-- Start by adjoining the positions of the heavy monomials. -/
def chooseHeavy : Reindex.{u} := fun _ e t i ↦ selectVar id (matrix (exam e t) i)

/-- End by deleting later copies of each label. -/
def chooseFirst : Reindex.{u} := fun v _ t _ ↦ retain (seq v t)

theorem known_heavy : Known chooseHeavy.{u} := by
  intro m _ v e _ he
  exact (read_exam he).positions

theorem known_first : Known chooseFirst.{u} := by
  intro m _ v e hv _
  exact Fn.retain hv

theorem compile_heavy (F : Frame V S X B) (hs : Stored V S B) :
    ∃ a : Selection.{u}, ∃ k ∈ V, a.Computes k chooseHeavy := by
  let m := language F
  let := numerical F hs
  exact Selection.compile (m := m) (W := fun f i ↦ selectVar id (matrix (m.realAt f 0) i))
    hs (Scalar.realAt m 0).positions fun _ _ _ ↦ by rw [pair_exam]; rfl

theorem compile_first (F : Frame V S X B) (hs : Stored V S B) :
    ∃ a : Selection.{u}, ∃ k ∈ V, a.Computes k chooseFirst := by
  let m := language F
  let := numerical F hs
  exact Selection.compile (m := m) (W := fun f _ ↦ uniquePos m f) hs
    (arithmetic_uniquePos m) fun _ _ _ ↦ by rw [uniquePos_iff]; rfl

end TopologyByExample.Forcing.CaptureSmall.Program
