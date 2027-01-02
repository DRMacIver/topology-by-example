/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs

/-!
# Uniquely homogeneous graphs with several reflected coordinates

For every `n` we consider the uniquely homogeneous graph with `n` reflected and one unreflected
coordinate over the field with three elements. Every homeomorphism `f` satisfies `f ^ 6 = 1`. The
homeomorphism belonging to a point has one sign in each coordinate, and `(f⁻¹ g) ^ 3 = 1` if and
only if `f` and `g` have the same signs. So this relation has exactly `2 ^ n` classes, and the
spaces are pairwise not homeomorphic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.SharpGraphs

/-- The uniquely homogeneous graph over the field with three elements with `n` reflected
coordinates. -/
abbrev ReflectedGraph (n : ℕ) (L : Type) [TopologicalSpace L] [DiscreteTopology L]
    [Countable L] : Type :=
  QuadraticGraph F₃ Unit L (Fin n)

namespace ReflectedGraph

variable (L : Type) [TopologicalSpace L] [DiscreteTopology L] [Countable L] [Nonempty L]

instance connectedSpace (n : ℕ) : ConnectedSpace (ReflectedGraph n L) where
  toNonempty := inferInstance

omit [Countable L] [Nonempty L] in
private theorem hc {n : ℕ} :
    Compatible (rowQuadratic F₃ Unit L) (fun k : Option (Fin n) ↦ k ≠ none) none :=
  compatible_row fun h ↦ h rfl

private noncomputable abbrev skel (n : ℕ) : RowSkeleton F₃ Unit L (Option (Fin n)) none :=
  quadraticSkeleton F₃ Unit L (Fin n)

private theorem ha {n : ℕ} : Anchored (skel L n) (· ≠ none) :=
  anchored_row _ fun _ h ↦ h

variable {L}

private abbrev Y {n : ℕ} (S : RowSkeleton F₃ Unit L (Option (Fin n)) none) : Type :=
  Sharp S fun k ↦ k ≠ none

variable {n : ℕ} {S : RowSkeleton F₃ Unit L (Option (Fin n)) none}

/-- The quotient of the homeomorphisms belonging to two points. -/
private noncomputable abbrev quot (x y : Y S) : Y S ≃ₜ Y S :=
  (move (hc L) x).symm.trans (move (hc L) y)

private theorem three_smul_zero {V : Type} [AddCommGroup V] [Module F₃ V] (v : V) :
    v + v + v = 0 := by
  have h : (3 : F₃) • v = 0 := by
    rw [show (3 : F₃) = ((3 : ℕ) : F₃) by norm_num, F₃.three_eq_zero, zero_smul]
  rw [← h, show (3 : F₃) = 1 + 1 + 1 by norm_num, add_smul, add_smul, one_smul]

omit [Countable L] [Nonempty L] in
private theorem sign_cases (x : Y S) (k : Option (Fin n)) : sign x k = 1 ∨ sign x k = -1 :=
  (sign_eq x k).imp And.right fun h ↦ h.2.2

omit [Countable L] [Nonempty L] in
/-- The quotient of two homeomorphisms in one coordinate. -/
private theorem vis_quot (x y u : Y S) (k : Option (Fin n)) :
    vis k (quot x y u).val =
      (sign y k * sign x k) • vis k u.val + vis k (quot x y origin).val := by
  have h (u : Y S) : vis k (quot x y u).val =
      sign y k • (sign (inv x) k • vis k u.val + vis k (inv x).val) + vis k y.val := rfl
  have h0 : vis k (origin : Y S).val = 0 := vis_mkPoint _ _ _
  rw [h, h, h0, sign_inv, smul_zero, zero_add, smul_add, smul_smul, add_assoc]

omit [Countable L] [Nonempty L] in
private theorem cube_eq_id {x y : Y S} (h : ∀ k, sign x k = sign y k) :
    (quot x y : Y S → Y S)^[3] = id := by
  refine funext fun u ↦ sharp_ext fun k ↦ ?_
  have h1 (u : Y S) := vis_quot x y u k
  simp only [h k, sign_sq, one_smul] at h1
  change vis k (quot x y (quot x y (quot x y u))).val = _
  rw [h1, h1 (quot x y u), h1 u, add_assoc, add_assoc, ← add_assoc _ _ (vis k _),
    three_smul_zero, add_zero, id]

omit [Countable L] [Nonempty L] in
private theorem cube_ne_id {x y : Y S} {k : Option (Fin n)} (hk : k ≠ none)
    (h : sign x k ≠ sign y k) :
    (quot x y : Y S → Y S)^[3] ≠ id := by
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
  have h2 (u : Y S) : vis k u.val = - vis k u.val + vis k (quot x y origin).val := by
    have h4 : vis k (quot x y (quot x y (quot x y u))).val = vis k u.val :=
      congrArg (fun z : Y S ↦ vis k z.val) (congrFun h3 u)
    rw [h1, h1 (quot x y u), h1 u] at h4
    refine h4.symm.trans ?_
    abel
  have h0 : vis k (origin : Y S).val = 0 := vis_mkPoint _ _ _
  have h5 := h2 origin
  rw [h0, neg_zero, zero_add] at h5
  obtain ⟨u, hu⟩ := exists_vis_eq (S := S) (refl := fun k ↦ k ≠ none) k (theta_mem_sheet hk)
  have h6 := h2 u
  rw [← h5, add_zero, hu, eq_neg_iff_add_eq_zero, ← two_smul F₃] at h6
  exact theta_ne_zero ((smul_eq_zero.mp h6).resolve_left F₃.two_ne_zero)

variable (L) (n : ℕ)

/-- The sixth power of every homeomorphism is the identity. -/
theorem exponent (f : ReflectedGraph n L ≃ₜ ReflectedGraph n L) :
    (f : ReflectedGraph n L → ReflectedGraph n L)^[6] = id := by
  let S := skel L n
  let f : Y S ≃ₜ Y S := f
  have h3 : f = move (hc L) (f origin) := eq_move (hc L) (ha L) f
  have h1 : (f : Y S → Y S)^[2] =
      ((move (hc L) (f.symm origin)).symm.trans (move (hc L) (f origin)) : Y S ≃ₜ Y S) := by
    have h2 : f.symm = move (hc L) (f.symm origin) := eq_move (hc L) (ha L) f.symm
    rw [← h2, ← h3]
    rfl
  change (f : Y S → Y S)^[6] = id
  rw [show 6 = 2 * 3 from rfl, iterate_mul, h1]
  refine cube_eq_id fun k ↦ ?_
  have h2 : f.symm origin = inv (f origin) := by
    conv_lhs => rw [h3]
    exact act_origin _
  rw [h2, sign_inv]

omit [Nonempty L] in
/-- There are `2 ^ n` homeomorphisms whose quotients do not have order three. -/
private theorem many : ∃ T : (Fin n → Bool) → (ReflectedGraph n L ≃ₜ ReflectedGraph n L),
    ∀ i j, i ≠ j → (((T i).symm.trans (T j) : ReflectedGraph n L ≃ₜ ReflectedGraph n L) :
      ReflectedGraph n L → ReflectedGraph n L)^[3] ≠ id := by
  classical
  let v (i : Fin n → Bool) (k : Option (Fin n)) : Visible F₃ (Pairs F₃ Unit L) :=
    k.elim 0 fun j ↦ if i j then theta else 0
  have hv (i : Fin n → Bool) (k : Option (Fin n)) :
      v i k ∈ Sheet (skel L n) (fun k ↦ k ≠ none) k := by
    rcases k with _ | k
    · exact zero_mem_sheet none
    · change (if i k then theta else 0) ∈ _
      split
      · exact theta_mem_sheet (Option.some_ne_none k)
      · exact zero_mem_sheet _
  refine ⟨fun i ↦ move (hc L) (mkPoint (v i) (hv i)), fun i j hij ↦ ?_⟩
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hij
  have hsign (i : Fin n → Bool) :
      sign (mkPoint (v i) (hv i) : Y (skel L n)) (some k) = if i k then -1 else 1 := by
    unfold sign
    rw [vis_mkPoint]
    change (if (if i k then theta else 0) ∈ (skel L n).B (some k) then (1 : F₃) else -1) = _
    cases i k
    · simp
    · simp [(skel L n).theta_notMem]
  refine cube_ne_id (Option.some_ne_none k) ?_
  rw [hsign, hsign]
  have h1 : (1 : F₃) ≠ -1 := fun h ↦ F₃.two_ne_zero (by
    rw [← one_add_one_eq_two]
    nth_rewrite 2 [h]
    exact add_neg_cancel 1)
  revert hk
  cases i k <;> cases j k <;> simp [h1, h1.symm]

/-- There are not more such homeomorphisms. -/
private theorem few : ∃ s : (ReflectedGraph n L ≃ₜ ReflectedGraph n L) → (Fin n → Bool),
    ∀ f g, s f = s g → ((f.symm.trans g : ReflectedGraph n L ≃ₜ ReflectedGraph n L) :
      ReflectedGraph n L → ReflectedGraph n L)^[3] = id := by
  classical
  let S := skel L n
  refine ⟨fun (f : Y S ≃ₜ Y S) k ↦ decide (sign (f origin) (some k) = 1),
    fun (f g : Y S ≃ₜ Y S) hfg ↦ ?_⟩
  rw [show f = move (hc L) (f origin) from eq_move (hc L) (ha L) f,
    show g = move (hc L) (g origin) from eq_move (hc L) (ha L) g]
  refine cube_eq_id fun k ↦ ?_
  rcases k with _ | k
  · rw [sign_of_not_refl fun h ↦ h rfl, sign_of_not_refl fun h ↦ h rfl]
  · have h1 : sign (f origin) (some k) = 1 ↔ sign (g origin) (some k) = 1 :=
      decide_eq_decide.1 (congrFun hfg k)
    rcases sign_cases (f origin) (some k) with h2 | h2
    · rw [h2, h1.1 h2]
    · rcases sign_cases (g origin) (some k) with h3 | h3
      · rw [h3, h1.2 h3]
      · rw [h2, h3]

private theorem le_of_homeomorph {m n : ℕ} (e : ReflectedGraph m L ≃ₜ ReflectedGraph n L) :
    m ≤ n := by
  obtain ⟨T, hT⟩ := many L m
  obtain ⟨s, hs⟩ := few L n
  have h1 : Injective fun i ↦ s ((e.symm.trans (T i)).trans e) := fun i j hij ↦ by
    by_contra hne
    refine hT i j hne (funext fun x ↦ e.injective ?_)
    have h2 := congrFun (hs _ _ hij) (e x)
    simpa using h2
  have h2 := Fintype.card_le_of_injective _ h1
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at h2
  exact (Nat.pow_le_pow_iff_right one_lt_two).1 h2

/-- The number of reflected coordinates is determined by the space. -/
theorem eq_of_homeomorph {m n : ℕ} (e : ReflectedGraph m L ≃ₜ ReflectedGraph n L) : m = n :=
  (le_of_homeomorph L e).antisymm (le_of_homeomorph L e.symm)

end ReflectedGraph

end TopologyByExample.SharpGraphs
