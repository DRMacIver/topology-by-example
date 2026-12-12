/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Supports

/-!
# Matching a finite list of tests by a matrix of colors

Above a common bound γ, label the moving indices by positions in a
finite tuple. A test is recorded by its label and two basic open sets,
one in the plane and one in the real line. A matrix of colors ensures
that the later function passes the earlier tests with the same record.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- A fixed index below the bound or a position in the tuple above it. -/
abbrev Label (γ : Omega2) (k : ℕ) := Iio γ ⊕ Fin k

/-- The finite record of a neighbourhood, including the matrix to request. -/
abbrev Pattern (γ : Omega2) (k : ℕ) :=
  (Fin k → Fin k → ℕ) × Finset (Label γ k × Basic Plane × Basic ℝ)

variable {c : Omega2 → Omega2 → ℕ} {γ : Omega2} {k : ℕ}
variable {f : CpSpace (carrier c)} {U : Set (CpSpace (carrier c))}

/-- Resolve an index by looking up its position in the moving tuple if needed. -/
def labelIndex (a : Fin k → Omega2) : Label γ k → Omega2 :=
  Sum.elim Subtype.val a

/-- Every point on the indicated patch of every recorded plane meets
the corresponding scalar constraint. -/
def Passes (P : Pattern γ k) (a : Fin k → Omega2) (g : CpSpace (carrier c)) : Prop :=
  ∀ z ∈ P.2, ∀ t ∈ z.2.1.val, g.val (point c (labelIndex a z.1) t) ∈ z.2.2.val

/-- A pattern transfers membership in `U` to a scalar function on a later
tuple when its matrix is realized between the two tuples. -/
def Transfers (P : Pattern γ k) (a : Fin k → Omega2) (f : CpSpace (carrier c))
    (U : Set (CpSpace (carrier c))) : Prop :=
  (∀ g : CpSpace (carrier c), Passes P a g → g ∈ U) ∧
  ∀ b : Fin k → Omega2, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
    (∀ i j, c (b i) (a j) = P.1 i j) → Passes P b f

private theorem matrix_for (T : Tests f U) (a : Fin k → Omega2) :
    ∃ H : Fin k → Fin k → ℕ, ∀ i j (x : T.F), T.i x = a i →
      (sample (H i j)).val (T.t x) ∈ T.V x (a j) := by
  classical
  have aux (i j : Fin k) : ∃ n, ∀ x : T.F, T.i x = a i →
      (sample n).val (T.t x) ∈ T.V x (a j) := by
    let s := Finset.univ.filter (fun x ↦ T.i x = a i)
    have h (x) (hx : x ∈ s) : IsOpen (T.V x (a j)) ∧
        (composed c (a i) (a j) (T.u (a i))).val (T.t x) ∈ T.V x (a j) := by
      rw [← (Finset.mem_filter.mp hx).2]
      exact T.hit x _
    obtain ⟨n, hn⟩ := sample_hits s T.t (fun x ↦ T.V x (a j)) _ h
    exact ⟨n, fun x hx ↦ hn x (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩)⟩
  choose H hH using aux
  exact ⟨H, hH⟩

private theorem patch_for (T : Tests f U) (a : Fin k → Omega2)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j)
    (H : Fin k → Fin k → ℕ)
    (hH : ∀ i j (x : T.F), T.i x = a i → (sample (H i j)).val (T.t x) ∈ T.V x (a j))
    (x : T.F) (r : Label γ k) (hr : labelIndex a r = T.i x) :
    ∃ W : Basic Plane, T.t x ∈ W.val ∧
      ∀ b : Fin k → Omega2, (∀ i, γ ≤ b i) → (∀ i j, b i < a j) →
        (∀ i j, c (b i) (a j) = H i j) →
        ∀ t ∈ W.val, f.val (point c (labelIndex b r) t) ∈ (T.B x).val := by
  rcases r with j | i
  · have ho := (isOpen_of_mem_countableBasis (T.B x).property).preimage
      (f.property.comp (point_continuous c (T.i x)))
    obtain ⟨W, ht, hw⟩ := basic_subset ho (show T.t x ∈ _ from T.mem x)
    refine ⟨W, ht, fun b _ _ _ t h ↦ ?_⟩
    rw [show labelIndex b (.inl j) = T.i x from hr]
    exact hw h
  · change a i = T.i x at hr
    let V (j : Fin k) := (sample (H i j)).val ⁻¹' T.V x (a j)
    have ho : IsOpen (⋂ j, V j) := isOpen_iInter_of_finite fun j ↦
      (T.hit x (a j)).1.preimage (sample (H i j)).val.continuous
    have ht : T.t x ∈ ⋂ j, V j := mem_iInter.mpr fun j ↦ hH i j x hr.symm
    obtain ⟨W, ht, hw⟩ := basic_subset ho ht
    refine ⟨W, ht, fun b hb hlt hc t h ↦ T.transfer x _ fun j hj ↦ ?_⟩
    change coord c (b i) j t ∈ T.V x j
    rcases hi j hj with he | ⟨l, rfl⟩
    · have hx := (T.hit x j).2
      rw [← hr, coord_below c (he.trans_le (ha i))] at hx
      rw [coord_below c (he.trans_le (hb i))]
      exact hx
    · rw [coord_above c (hlt i l), hc]
      exact mem_iInter.mp (hw h) l

/-- The recorded matrix and patches suffice both to enforce this neighbourhood
and to meet earlier neighbourhoods having the same record. -/
theorem transfers_exist (T : Tests f U) (a : Fin k → Omega2)
    (hi : ∀ j ∈ T.s, j < γ ∨ j ∈ range a) (ha : ∀ j, γ ≤ a j) :
    ∃ P : Pattern γ k, Transfers P a f U := by
  classical
  obtain ⟨H, hH⟩ := matrix_for T a
  have aux (x : T.F) : ∃ r : Label γ k, labelIndex a r = T.i x := by
    rcases hi _ (T.rows x) with h | ⟨i, hi⟩
    · exact ⟨.inl ⟨_, h⟩, rfl⟩
    · exact ⟨.inr i, hi⟩
  choose r hr using aux
  choose W ht hw using fun x ↦ patch_for T a hi ha H hH x (r x) (hr x)
  let pack (x : T.F) := (r x, W x, T.B x)
  refine ⟨⟨H, Finset.univ.image pack⟩, ?_, ?_⟩
  · intro g hg
    refine T.suffices_mem g fun x ↦ ?_
    rw [← hr x]
    exact hg _ (Finset.mem_image_of_mem pack (Finset.mem_univ x)) _ (ht x)
  · intro b hb hlt hc z hz
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hz
    exact hw x b hb hlt hc

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
