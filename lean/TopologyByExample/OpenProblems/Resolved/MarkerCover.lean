/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.FreeBoolean

/-!
# A cover for the marker construction

Take the modification of the real line in the Okunev–Tamano construction,
and an uncountable set of isolated points as the second factor. Use proper
opens in the first factor and finite unions of basic Euclidean sets on the
second. Restrict to rectangles meeting the diagonal in finitely many points.
Every finite rectangle lies in one of these rectangles, whereas a countable
subfamily still misses a point of the diagonal.

See O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*,
Proc. Amer. Math. Soc. 124 (1996), 2905–2916, Theorem 1.12, as formalized
in the imported module.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace TopologyByExample.FreeBoolean
open TopologyByExample.FreeBoolean.IsolatedOutside

namespace TopologyByExample.OpenProblems.Resolved.Marker

private noncomputable def window (t : Finset (countableBasis ℝ)) : Set ℝ :=
  {x | ∃ b ∈ t, x ∈ b.val}

private theorem fit {D W : Set ℝ} (hd : D.Finite) (hw : IsOpen W) (hs : D ⊆ W) :
    ∃ t : Finset (countableBasis ℝ), D ⊆ window t ∧ window t ⊆ W := by
  classical
  have hf (x : D) : ∃ b : countableBasis ℝ, x.val ∈ b.val ∧ b.val ⊆ W := by
    obtain ⟨B, hB, hx, hbw⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (hs x.property) hw
    exact ⟨⟨B, hB⟩, hx, hbw⟩
  choose b hb hbw using hf
  have : Finite D := hd.to_subtype
  have ht := finite_range b
  refine ⟨ht.toFinset, ?_, ?_⟩
  · intro x hx
    exact ⟨b ⟨x, hx⟩, ht.mem_toFinset.mpr (mem_range_self _), hb _⟩
  · rintro x ⟨B, hB, hx⟩
    obtain ⟨d, rfl⟩ := ht.mem_toFinset.mp hB
    exact hbw d hx

/-- The covering rectangles have finite traces on an uncountable diagonal. -/
public theorem finite_diagonal :
    ∃ (X : Type) (_ : TopologicalSpace X) (Y I J : Type)
      (U : I → Set X) (V : J → Set Y) (R : Set (I × J)) (e : Y → X),
      (∀ n : ℕ, LindelofSpace (Fin n → X)) ∧ Countable J ∧
      (∀ i, IsOpen (U i)) ∧ (∀ i, U i ≠ Set.univ) ∧ (∀ j, V j ≠ Set.univ) ∧
      (∀ (F : Finset X) (D : Finset Y), ∃ p ∈ R,
        (↑F : Set X) ⊆ U p.1 ∧ (↑D : Set Y) ⊆ V p.2) ∧
      (∀ p ∈ R, {y | e y ∈ U p.1 ∧ y ∈ V p.2}.Finite) ∧
      (∀ y, IsClosed ({e y} : Set X)) ∧
      ∀ C : Set X, C.Countable → ∃ y, e y ∉ C := by
  classical
  obtain ⟨M, N, -, hm, -, -, hunc⟩ := exists_okunevTamano_partition
  let Y := (M ∪ N)ᶜ
  let e : IsolatedOutside M ≃ ℝ := toReal
  let I := {A : Set (IsolatedOutside M) // IsOpen A ∧ A ≠ univ}
  let J := {t : Finset (countableBasis ℝ) // ¬ Y ⊆ window t}
  let U (i : I) := i.val
  let V (j : J) := {y : Y | y.val ∈ window j.val}
  let diag (p : I × J) := e '' U p.1 ∩ window p.2.val
  let R := {p : I × J | (diag p).Finite}
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  refine ⟨IsolatedOutside M, inferInstance, Y, I, J, U, V, R, fun y ↦ e.symm y.val,
    lindelofSpace_fin_pi hm, inferInstance, fun i ↦ i.property.1, fun i ↦ i.property.2,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro j h
    exact j.property fun y hy ↦ (show (⟨y, hy⟩ : Y) ∈ V j by rw [h]; exact mem_univ _)
  · intro F D
    let A := e '' (F : Set (IsolatedOutside M))
    let B := Subtype.val '' (D : Set Y)
    have ha : A.Finite := F.finite_toSet.image _
    have hb : B.Finite := D.finite_toSet.image _
    obtain ⟨z, -, hza⟩ := not_subset.mp (show ¬ Y ⊆ A from
      fun h ↦ hunc (ha.countable.mono h))
    obtain ⟨w, hw, hwb⟩ := not_subset.mp (show ¬ Y ⊆ insert z B from
      fun h ↦ hunc ((hb.insert _).countable.mono h))
    have hsep : Disjoint (insert w (A ∩ M)) (insert z B) := by
      refine disjoint_left.mpr ?_
      rintro t (rfl | ht) ht'
      · exact hwb ht'
      rcases ht' with rfl | ⟨y, -, rfl⟩
      · exact hza ht.1
      · exact y.property (Or.inl ht.2)
    obtain ⟨O, W, ho, hw', ha', hb', hd⟩ := normal_separation
      ((ha.inter_of_left M).insert w).isClosed (hb.insert z).isClosed hsep
    obtain ⟨t, ht, htw⟩ := fit (hb.insert z) hw' hb'
    let S := {x : IsolatedOutside M | x ∈ F ∧ e x ∉ M}
    have hS : IsOpen S := isOpen_of_forall_notMem fun _ h ↦ h.2
    let G := e ⁻¹' O ∪ S
    have hG : IsOpen G := (ho.preimage continuous_toReal).union hS
    have hsmall : e '' G ∩ window t ⊆ A := by
      rintro x ⟨⟨u, hu, rfl⟩, hx⟩
      rcases hu with hu | hu
      · exact (disjoint_left.mp hd hu (htw hx)).elim
      · exact mem_image_of_mem e hu.1
    have hproper : G ≠ univ := by
      intro h
      apply hza
      apply hsmall
      refine ⟨⟨e.symm z, ?_, e.apply_symm_apply z⟩, ht (mem_insert _ _)⟩
      rw [h]
      exact mem_univ _
    have hproper' : ¬ Y ⊆ window t :=
      fun h ↦ disjoint_left.mp hd (ha' (mem_insert _ _)) (htw (h hw))
    refine ⟨(⟨G, hG, hproper⟩, ⟨t, hproper'⟩), ha.subset hsmall, ?_, ?_⟩
    · intro x hx
      by_cases h : e x ∈ M
      · exact Or.inl (ha' (mem_insert_of_mem _ ⟨mem_image_of_mem e hx, h⟩))
      · exact Or.inr ⟨hx, h⟩
    · intro y hy
      exact ht (mem_insert_of_mem _ (mem_image_of_mem Subtype.val hy))
  · intro p hp
    have hf : (diag p).Finite := hp
    have h : (Subtype.val ⁻¹' diag p : Set Y).Finite := hf.preimage Subtype.val_injective.injOn
    apply h.subset
    rintro y ⟨hy, hy'⟩
    exact ⟨⟨e.symm y.val, hy, e.apply_symm_apply y.val⟩, hy'⟩
  · intro y
    have h : ({e.symm y.val} : Set (IsolatedOutside M)) = e ⁻¹' {y.val} := by
      ext x
      exact e.eq_symm_apply
    rw [h]
    exact isClosed_singleton.preimage continuous_toReal
  · intro C hc
    obtain ⟨z, hz, hmiss⟩ := not_subset.mp (show ¬ Y ⊆ e '' C from
      fun h ↦ hunc ((hc.image _).mono h))
    exact ⟨⟨z, hz⟩, fun h ↦ hmiss ⟨e.symm z, h, e.apply_symm_apply z⟩⟩

/-- The two families have a simultaneous finite covering property, but no
countable subfamily of the allowed pairs covers even the singletons. -/
public theorem cover :
    ∃ (X : Type) (_ : TopologicalSpace X) (Y I J : Type)
      (U : I → Set X) (V : J → Set Y) (R : Set (I × J)),
      (∀ n : ℕ, LindelofSpace (Fin n → X)) ∧ Countable J ∧
      (∀ i, IsOpen (U i)) ∧ (∀ i, U i ≠ Set.univ) ∧ (∀ j, V j ≠ Set.univ) ∧
      (∀ (F : Finset X) (D : Finset Y), ∃ p ∈ R,
        (↑F : Set X) ⊆ U p.1 ∧ (↑D : Set Y) ⊆ V p.2) ∧
      ∀ T ⊆ R, T.Countable → ∃ (x : X) (y : Y), ∀ p ∈ T, x ∉ U p.1 ∨ y ∉ V p.2 := by
  obtain ⟨X, t, Y, I, J, U, V, R, e, hL, hj, ho, hp, hq, hs, hd, -, hu⟩ := finite_diagonal
  refine ⟨X, t, Y, I, J, U, V, R, hL, hj, ho, hp, hq, hs, ?_⟩
  intro T hT htc
  let H (p : I × J) := {y | e y ∈ U p.1 ∧ y ∈ V p.2}
  have hc : (⋃ p ∈ T, H p).Countable := htc.biUnion fun p h ↦ (hd p (hT h)).countable
  obtain ⟨z, hmiss⟩ := hu _ (hc.image e)
  refine ⟨e z, z, fun p hp ↦ or_iff_not_imp_left.mpr ?_⟩
  intro hx hy
  exact hmiss (mem_image_of_mem e (mem_iUnion₂.mpr ⟨p, hp, not_not.mp hx, hy⟩))

end TopologyByExample.OpenProblems.Resolved.Marker
