/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NoCut
public import TopologyByExample.OpenProblems.Resolved.RowCompactOpen
public import TopologyByExample.OpenProblems.Resolved.TrivialField
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.SharpCompactOpen
import TopologyByExample.OpenProblems.Resolved.ZeroModels

/-!
# Uniquely homogeneous graphs with several reflected coordinates

For every `n` there is a connected metrizable uniquely homogeneous space with `n` reflected and one
unreflected coordinate over the field with three elements. Every homeomorphism `f` satisfies
`f ^ 6 = 1`. The homeomorphism belonging to a point has one sign in each coordinate, and
`(f⁻¹ g) ^ 3 = 1` if and only if `f` and `g` have the same signs. So this relation has exactly
`2 ^ n` classes, and the spaces are pairwise not homeomorphic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ReflectedPieces

open SharpGraphs

/-- The properties of the space with `n` reflected coordinates. -/
structure Piece (n : ℕ) (A : Type) [MetricSpace A] : Prop where
  /-- The space is connected. -/
  conn : ConnectedSpace A
  /-- The homeomorphisms act transitively. -/
  hom : HomogeneousSpace A
  /-- The exponent of the homeomorphism group. -/
  exponent : ∀ f : A ≃ₜ A, (f : A → A)^[6] = id
  /-- There are many homeomorphisms whose quotients do not have order three. -/
  many : ∃ T : (Fin n → Bool) → (A ≃ₜ A), ∀ i j, i ≠ j →
    (((T i).symm.trans (T j) : A ≃ₜ A) : A → A)^[3] ≠ id
  /-- There are not more such homeomorphisms. -/
  few : ∃ s : (A ≃ₜ A) → (Fin n → Bool), ∀ f g, s f = s g →
    ((f.symm.trans g : A ≃ₜ A) : A → A)^[3] = id

private theorem Piece.le {m n : ℕ} {A B : Type} [MetricSpace A] [MetricSpace B]
    (hA : Piece m A) (hB : Piece n B) (e : A ≃ₜ B) : m ≤ n := by
  obtain ⟨T, hT⟩ := hA.many
  obtain ⟨s, hs⟩ := hB.few
  have h1 : Injective fun i ↦ s ((e.symm.trans (T i)).trans e) := fun i j hij ↦ by
    by_contra hne
    refine hT i j hne (funext fun x ↦ e.injective ?_)
    have h2 := congrFun (hs _ _ hij) (e x)
    simpa using h2
  have h2 := Fintype.card_le_of_injective _ h1
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at h2
  exact (Nat.pow_le_pow_iff_right one_lt_two).1 h2

/-- The number of reflected coordinates is determined by the space. -/
theorem Piece.unique {m n : ℕ} {A B : Type} [MetricSpace A] [MetricSpace B]
    (hA : Piece m A) (hB : Piece n B) (e : A ≃ₜ B) : m = n :=
  (hA.le hB e).antisymm (hB.le hA e.symm)

private theorem metrizable {F : Type} [NormedField F] [TrivialNorm F]
    [CompleteSpace F] {K : Type} [Finite K] {k₀ : K} (S : RowSkeleton F Unit Unit K k₀)
    (refl : K → Prop) : MetrizableSpace (Sharp S refl) := by
  have := Fintype.ofFinite K
  have h1 : MetrizableSpace (Visible F (finPairs F Unit Unit)) := inferInstance
  have h2 : MetrizableSpace (K → Visible F (finPairs F Unit Unit)) := metrizableSpace_pi
  have h3 : MetrizableSpace (finSupp F (ℕ × Unit)) := inferInstance
  have h4 : MetrizableSpace (Ambient F (finPairs F Unit Unit) K (finSupp F (ℕ × Unit))) :=
    metrizableSpace_prod
  exact IsEmbedding.subtypeVal.metrizableSpace

private theorem hc {n : ℕ} :
    Compatible (rowQuadratic F₃ Unit Unit) (fun k : Option (Fin n) ↦ k ≠ none) none :=
  compatible_row fun h ↦ h rfl

private abbrev Y {n : ℕ} (S : RowSkeleton F₃ Unit Unit (Option (Fin n)) none) : Type :=
  Sharp S fun k ↦ k ≠ none

variable {n : ℕ} {S : RowSkeleton F₃ Unit Unit (Option (Fin n)) none}

private theorem three_smul_zero {V : Type} [AddCommGroup V] [Module F₃ V] (v : V) :
    v + v + v = 0 := by
  have h : (3 : F₃) • v = 0 := by
    rw [show (3 : F₃) = ((3 : ℕ) : F₃) by norm_num, F₃.three_eq_zero, zero_smul]
  rw [← h, show (3 : F₃) = 1 + 1 + 1 by norm_num, add_smul, add_smul, one_smul]

private theorem sign_cases (x : Y S) (k : Option (Fin n)) : sign x k = 1 ∨ sign x k = -1 :=
  (sign_eq x k).imp And.right fun h ↦ h.2.2

/-- The quotient of two homeomorphisms in one coordinate. -/
private theorem vis_quot (x y u : Y S) (k : Option (Fin n)) :
    vis k (((move hc x).symm.trans (move hc y)) u).val =
      (sign y k * sign x k) • vis k u.val +
        vis k (((move hc x).symm.trans (move hc y)) origin).val := by
  have h (u : Y S) : vis k (((move hc x).symm.trans (move hc y)) u).val =
      sign y k • (sign (inv x) k • vis k u.val + vis k (inv x).val) + vis k y.val := rfl
  have h0 : vis k (origin : Y S).val = 0 := vis_mkPoint _ _ _
  rw [h, h, h0, sign_inv, smul_zero, zero_add, smul_add, smul_smul, add_assoc]

private theorem cube_eq_id {x y : Y S} (h : ∀ k, sign x k = sign y k) :
    (((move hc x).symm.trans (move hc y) : Y S ≃ₜ Y S) : Y S → Y S)^[3] = id := by
  refine funext fun u ↦ sharp_ext fun k ↦ ?_
  have h1 (u : Y S) := vis_quot x y u k
  simp only [h k, sign_sq, one_smul] at h1
  change vis k (((move hc x).symm.trans (move hc y))
    (((move hc x).symm.trans (move hc y)) (((move hc x).symm.trans (move hc y)) u))).val = _
  rw [h1, h1 (((move hc x).symm.trans (move hc y)) u), h1 u, add_assoc, add_assoc, ← add_assoc _ _
    (vis k _), three_smul_zero, add_zero, id]

private theorem cube_ne_id {x y : Y S} {k : Option (Fin n)} (hk : k ≠ none)
    (h : sign x k ≠ sign y k) :
    (((move hc x).symm.trans (move hc y) : Y S ≃ₜ Y S) : Y S → Y S)^[3] ≠ id := by
  intro h3
  have hs : sign y k * sign x k = -1 := by
    rcases sign_cases x k with h1 | h1 <;> rcases sign_cases y k with h2 | h2 <;>
      rw [h1, h2] at h ⊢
    · exact (h rfl).elim
    · norm_num
    · norm_num
    · exact (h rfl).elim
  have h1 (u : Y S) := vis_quot x y u k
  simp only [hs, neg_one_smul] at h1
  have h2 (u : Y S) : vis k u.val = - vis k u.val +
      vis k (((move hc x).symm.trans (move hc y)) origin).val := by
    have h4 : vis k (((move hc x).symm.trans (move hc y)) (((move hc x).symm.trans (move hc y))
      (((move hc x).symm.trans (move hc y)) u))).val = vis k u.val :=
      congrArg (fun z : Y S ↦ vis k z.val) (congrFun h3 u)
    rw [h1, h1 (((move hc x).symm.trans (move hc y)) u), h1 u] at h4
    refine h4.symm.trans ?_
    abel
  have h0 : vis k (origin : Y S).val = 0 := vis_mkPoint _ _ _
  have h5 := h2 origin
  rw [h0, neg_zero, zero_add] at h5
  obtain ⟨u, hu⟩ := exists_vis_eq (S := S) (refl := fun k ↦ k ≠ none) k (theta_mem_sheet hk)
  have h6 := h2 u
  rw [← h5, add_zero, hu, eq_neg_iff_add_eq_zero, ← two_smul F₃] at h6
  exact theta_ne_zero ((smul_eq_zero.mp h6).resolve_left F₃.two_ne_zero)

/-- For every `n` there is a space with `n` reflected coordinates. -/
theorem exists_piece (n : ℕ) : ∃ (A : Type) (_ : MetricSpace A), Piece n A := by
  classical
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ Unit Unit (Option (Fin n)) none
  have ha : Anchored S fun k ↦ k ≠ none := anchored_row S fun _ h ↦ h
  have hconn : PreconnectedSpace (Y S) := preconnectedSpace_of_compatible hc
  have : MetrizableSpace (Y S) := metrizable S _
  let m : MetricSpace (Y S) := metrizableSpaceMetric (Y S)
  have hu : UniquelyHomogeneousSpace (Y S) := uniquelyHomogeneous hc ha
  refine ⟨Y S, m, ?_⟩
  exact
    { conn := { toNonempty := ⟨origin⟩ }
      hom := ⟨fun x y ↦ (hu.out x y).exists⟩
      exponent := fun f ↦ by
        have h1 : (f : Y S → Y S)^[2] =
            ((move hc (f.symm origin)).symm.trans (move hc (f origin)) : Y S ≃ₜ Y S) := by
          have h2 : f.symm = move hc (f.symm origin) := eq_move hc ha f.symm
          have h3 : f = move hc (f origin) := eq_move hc ha f
          rw [← h2, ← h3]
          rfl
        rw [show 6 = 2 * 3 from rfl, iterate_mul, h1]
        refine cube_eq_id fun k ↦ ?_
        have h2 : f.symm origin = inv (f origin) := by
          have h3 : f = move hc (f origin) := eq_move hc ha f
          conv_lhs => rw [h3]
          exact act_origin _
        rw [h2, sign_inv]
      many := by
        let v (i : Fin n → Bool) (k : Option (Fin n)) : Visible F₃ (Pairs F₃ Unit Unit) :=
          k.elim 0 fun j ↦ if i j then theta else 0
        have hv (i : Fin n → Bool) (k : Option (Fin n)) : v i k ∈ Sheet S (fun k ↦ k ≠ none) k := by
          rcases k with _ | k
          · exact zero_mem_sheet none
          · change (if i k then theta else 0) ∈ _
            split
            · exact theta_mem_sheet (Option.some_ne_none k)
            · exact zero_mem_sheet _
        refine ⟨fun i ↦ move hc (mkPoint (v i) (hv i)), fun i j hij ↦ ?_⟩
        obtain ⟨k, hk⟩ := Function.ne_iff.1 hij
        have hsign (i : Fin n → Bool) :
            sign (mkPoint (v i) (hv i) : Y S) (some k) = if i k then -1 else 1 := by
          unfold sign
          rw [vis_mkPoint]
          change (if (if i k then theta else 0) ∈ S.B (some k) then (1 : F₃) else -1) = _
          cases i k
          · simp
          · simp [S.theta_notMem]
        refine cube_ne_id (Option.some_ne_none k) ?_
        rw [hsign, hsign]
        have h1 : (1 : F₃) ≠ -1 := fun h ↦ F₃.two_ne_zero (by
          rw [← one_add_one_eq_two]
          nth_rewrite 2 [h]
          exact add_neg_cancel 1)
        revert hk
        cases i k <;> cases j k <;> simp [h1, h1.symm]
      few := by
        refine ⟨fun f k ↦ decide (sign (f origin) (some k) = 1), fun f g hfg ↦ ?_⟩
        rw [show f = move hc (f origin) from eq_move hc ha f,
          show g = move hc (g origin) from eq_move hc ha g]
        refine cube_eq_id fun k ↦ ?_
        rcases k with _ | k
        · rw [sign_of_not_refl fun h ↦ h rfl, sign_of_not_refl fun h ↦ h rfl]
        · have h1 : sign (f origin) (some k) = 1 ↔ sign (g origin) (some k) = 1 :=
            decide_eq_decide.1 (congrFun hfg k)
          rcases sign_cases (f origin) (some k) with h2 | h2
          · rw [h2, h1.1 h2]
          · rcases sign_cases (g origin) (some k) with h3 | h3
            · rw [h3, h1.2 h3]
            · rw [h2, h3] }

end TopologyByExample.OpenProblems.Resolved.ReflectedPieces
