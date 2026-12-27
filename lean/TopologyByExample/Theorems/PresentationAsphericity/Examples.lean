/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationExamples.FiniteT0ReductionGroupGersten
public import TopologyByExample.Theorems.PresentationExamples.FiniteT0ReductionGroupKleinAmalgam
public import TopologyByExample.Theorems.PresentationExamples.FiniteT0ReductionPendingKlein
public import TopologyByExample.Theorems.PresentationAsphericity.Aspherical

/-!
# Independent lifted relators in two finite-space examples

The presentation with rows from the Klein bottle amalgam sample and that
of the Baumslag–Gersten group have independent lifted relators. This also
settles asphericity for the 52-point space in the former case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology

/-! ## Two examples of independent lifted relators

For the Baumslag–Gersten group a derivative is a product of two differences and
two group elements. In a presentation adjoining a square root to the Klein bottle
group, the two relations admit successive regular pivots.
-/

section

open Function MonoidAlgebra TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

namespace Examples

/-- Evaluate each relation on the recipe's alphabet. -/
def rel (P : Pres) (j : Fin P.rels.length) : FreeGroup (Fin P.gens) :=
  evalWord P.gens (P.rels.get j)

/-- The generators of a recipe as elements of the group. -/
def gen (P : Pres) : Fin P.gens → (P).Group := PresentedGroup.of

theorem presents (P : Pres) : Presents (gen P) (rel P) := by
  have e : P.relSet = Set.range (rel P) := by
    ext w
    refine ⟨?_, ?_⟩
    · rintro ⟨v, hv, rfl⟩
      obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hv
      exact ⟨i, rfl⟩
    · rintro ⟨i, rfl⟩
      exact ⟨_, List.get_mem _ i, rfl⟩
  unfold gen Pres.Group
  rw [e]
  exact presents_of _

private theorem regular_neg {R : Type*} [Ring R] {x : R} (h : IsRightRegular x) :
    IsRightRegular (-x) := fun _ _ he ↦ h (by simpa only [mul_neg, neg_inj] using he)

section Gersten

local notation "P" => sample5e1dffa9
local instance : NeZero (P).gens := ⟨by decide⟩
local instance : NeZero (P).rels.length := ⟨by decide⟩
local notation "x" => FreeGroup.of (0 : Fin (Pres.gens P))
local notation "t" => FreeGroup.of (1 : Fin (Pres.gens P))

private theorem gersten_word :
    rel P 0 = (t⁻¹ * x * t)⁻¹ * (x⁻¹ * x⁻¹) * (t⁻¹ * x * t) * x := by
  rfl

private theorem gersten_period : ¬ IsOfFinOrder (FreeGroup.lift (gen P) x) := by
  rw [FreeGroup.lift_apply_of]
  exact BaumslagGersten.not_isOfFinOrder_a

/-- The Baumslag–Gersten presentation has independent lifted relators over every
commutative coefficient ring. -/
theorem gersten_injective (k : Type*) [CommRing k] :
    Injective (boundary k (gen P) (rel P)) := by
  let : Unique (Fin (P).rels.length) := inferInstanceAs (Unique (Fin 1))
  refine boundary_injective_of_one _ _ 1 ?_
  change IsRightRegular (deriv k (gen P) (rel P 0) 1)
  rw [gersten_word]
  have h : deriv k (gen P) x 1 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  refine conjugate_entry _ (conjugate_generator _ gersten_period h) ?_ ?_ h
  · rw [map_mul, map_inv, ← pow_two, isOfFinOrder_pow, isOfFinOrder_inv_iff]
    exact fun hc ↦ gersten_period (hc.resolve_right (by decide))
  · rw [deriv_mul_apply, deriv_inv_apply, h, mul_zero, neg_zero, mul_zero, add_zero]

/-- The exact historical Baumslag–Gersten recipe is torsion-free. -/
theorem gersten_torsionFree : TorsionFree (P).Group :=
  fun _ n hn he ↦ (presents P).eq_one_of_isOfFinOrder (gersten_injective ℤ)
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, he⟩)

end Gersten

section Klein

local notation "P" => sample2f2da69a
local instance : NeZero (P).gens := ⟨by decide⟩
local instance : NeZero (P).rels.length := ⟨by decide⟩
local notation "a" => FreeGroup.of (0 : Fin (Pres.gens P))
local notation "b" => FreeGroup.of (1 : Fin (Pres.gens P))
local notation "c" => FreeGroup.of (2 : Fin (Pres.gens P))
local notation "ev" => FreeGroup.lift (gen P)

private theorem first_word : rel P 0 = c⁻¹ * b⁻¹ * (a⁻¹ * c⁻¹ * a⁻¹) * b⁻¹ := rfl
private theorem second_word : rel P 1 = c⁻¹ * a * c⁻¹ * a⁻¹ := rfl

private def weights : ZRep := ⟨[1, -1, 0]⟩

private theorem check : weights.check P = true := by decide +kernel

private theorem first_period : ¬ IsOfFinOrder (ev (c⁻¹ * b⁻¹)) :=
  ZRep.not_isOfFinOrder check (w := [5, 3]) (by decide +kernel)

private theorem second_period : ¬ IsOfFinOrder (ev (a * c⁻¹)) :=
  ZRep.not_isOfFinOrder check (w := [0, 5]) (by decide +kernel)

variable (k : Type*) [CommRing k]

private theorem first_entry :
    deriv k (gen P) (rel P 0) 1 = -(of k (P).Group (ev (c⁻¹ * b⁻¹)) + 1) := by
  have hn : deriv k (gen P) a 1 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  have hn' : deriv k (gen P) c 1 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  have hb : deriv k (gen P) b 1 = 1 := by rw [deriv_of, Finsupp.single_eq_same]
  have hr := (presents P).rel 0
  rw [first_word] at hr ⊢
  simp only [deriv_mul_apply, deriv_inv_apply, hn, hn', hb, mul_zero, neg_zero, mul_one, zero_add,
    add_zero, mul_neg]
  rw [← map_mul, ← map_mul, ← map_inv ev, ← map_mul ev, ← map_mul ev,
    hr, map_one, neg_add]

private theorem first_other : deriv k (gen P) (rel P 1) 1 = 0 := by
  have hn : deriv k (gen P) a 1 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  have hn' : deriv k (gen P) c 1 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  simp only [second_word, deriv_mul_apply, deriv_inv_apply, hn, hn', mul_zero, neg_zero, zero_add]

private theorem second_entry :
    deriv k (gen P) (rel P 1) 2 =
      -(of k (P).Group (ev c⁻¹) * (of k (P).Group (ev (a * c⁻¹)) + 1)) := by
  have hn : deriv k (gen P) c 2 = 1 := by rw [deriv_of, Finsupp.single_eq_same]
  have hn' : deriv k (gen P) a 2 = 0 := by
    rw [deriv_of, Finsupp.single_eq_of_ne (by decide)]
  simp only [second_word, deriv_mul_apply, deriv_inv_apply, hn, hn', mul_zero, neg_zero, mul_one,
    add_zero, mul_neg]
  rw [mul_add, mul_one, neg_add, add_comm, ← map_mul, ← map_mul, ← map_inv ev,
    ← map_mul ev, mul_assoc, map_mul ev, map_inv ev]

/-- The Klein amalgam recipe has independent lifted relators over every
commutative coefficient ring. -/
theorem klein_injective : Injective (boundary k (gen P) (rel P)) := by
  refine boundary_injective_of_pivots _ _ Fin.val ?_
  change ∀ j : Fin (P).rels.length, ∃ i, IsRightRegular (deriv k (gen P) (rel P j) i) ∧
    ∀ l : Fin (P).rels.length, j.val ≤ l.val → l ≠ j → deriv k (gen P) (rel P l) i = 0
  have hx : ∀ l : Fin (P).rels.length, l ≠ 0 → l = 1 := by decide +kernel
  have hy : ∀ l : Fin (P).rels.length, (1 : Fin (P).rels.length).val ≤ l.val → l = 1 :=
    by decide +kernel
  intro j
  by_cases hj : j = 0
  · subst j
    refine ⟨1, ?_, fun l _ hl ↦ ?_⟩
    · rw [first_entry]
      exact regular_neg (right_regular_sum first_period)
    · rw [hx l hl, first_other]
  · rw [hx j hj]
    refine ⟨2, ?_, fun l h hl ↦ (hl (hy l h)).elim⟩
    rw [second_entry]
    exact regular_neg ((right_regular_unit _).mul (right_regular_sum second_period))

end Klein

end Examples

end

/-! ## Height, Euler characteristic and asphericity of finite space examples

For a poset given by down masks the triangles can be counted without listing
triples. Each comparable pair has as many extensions below it as there are lower
bits in the first vertex's mask. This yields the Euler characteristic of the
52-point space whose fundamental group is a Klein bottle amalgam.
-/

section

open Function Set

open TopologyByExample.FinitePoset EdgePath Pi1Cert

/-- A triangle is given by its upper edge and a strict predecessor of that edge. -/
def triangleSigma (X : Type*) [PartialOrder X] :
    Triangle X ≃ Σ e : Edge X, {x : X // x < e.val.1} where
  toFun t := ⟨⟨t.val.2, t.property.2⟩, ⟨t.val.1, t.property.1⟩⟩
  invFun p := ⟨(p.2.val, p.1.val), p.2.property, p.1.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

variable {c : Code}

/-- The number of points strictly below a vertex, computed from its mask. -/
theorem card_lower (x : c.Space) :
    Nat.card {y : c.Space // y < x} = popc c.n (c.row x.val) - 1 := by
  have he : Finset.univ.filter (· < x) = (Finset.univ.filter (· ≤ x)).erase x := by
    ext y
    simp [lt_iff_le_and_ne, and_comm]
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype, he,
    Finset.card_erase_of_mem (by simp), Code.popc_eq_card_filter (P := (· ≤ x))]
  exact fun _ ↦ Iff.rfl

/-- Counting triangles from a list of edges. -/
theorem card_triangles (c : Code) :
    Nat.card (Triangle c.Space) =
      ((edgeList c).map fun e ↦ popc c.n (c.row e.1) - 1).sum := by
  classical
  rw [Nat.card_congr (triangleSigma c.Space), Nat.card_sigma,
    ← Equiv.sum_comp (edgeEquiv (c := c)).symm, ← Fin.sum_univ_fun_getElem]
  exact Finset.sum_congr rfl fun i _ ↦ card_lower _

/-- Three successive blocks of incomparable labels suffice for height at most two. -/
theorem height_of_layers {l m : ℕ}
    (h : (edgeList c).all (fun e ↦
      ((e.1 < l && l ≤ e.2) || (e.1 < m && m ≤ e.2))) = true) : HeightTwo c.Space := by
  have ht {x y : c.Space} (hxy : x < y) :
      x.val < l ∧ l ≤ y.val ∨ x.val < m ∧ m ≤ y.val := by
    simpa only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
      using List.all_eq_true.mp h (x.val, y.val) (mem_edgeList.mpr (lt_iff_ltb.mp hxy))
  intro x y z t hxy hyz hzt
  have := ht hxy
  have := ht hyz
  have := ht hzt
  omega

namespace Examples

open TopologyByExample.GroupCert.Examples TopologyByExample.FinitePoset.Pi1Cert.Examples

local notation "K" => pending2f2da69aCode

theorem klein_height : HeightTwo (K).Space := by
  apply height_of_layers (l := 20) (m := 44)
  rw [pending2f2da69aPairs_eq]
  decide +kernel

theorem klein_edges : Nat.card (Edge (K).Space) = 212 := by
  rw [Nat.card_congr edgeEquiv, Nat.card_fin, pending2f2da69aPairs_eq]
  decide +kernel

theorem klein_triangles : Nat.card (Triangle (K).Space) = 160 := by
  rw [card_triangles, pending2f2da69aPairs_eq]
  decide +kernel

/-- The 52-point Klein bottle amalgam sample is aspherical. -/
theorem pending2f2da69a_aspherical : AsphericalSpace (K).Space := by
  have := pending2f2da69a_pathConnectedSpace
  refine (presents sample2f2da69a).aspherical pending2f2da69aPi1 (klein_injective ℤ)
    klein_height ?_
  rw [klein_edges, klein_triangles, Code.natCard_space, Nat.card_fin, Nat.card_fin]
  decide +kernel

/-- The Baumslag–Gersten presentation gives asphericity for any matching
height-two finite space of Euler characteristic zero. -/
theorem gersten_aspherical {X : Type*} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Finite X] [T0Space X] [PathConnectedSpace X] {x₀ : X}
    (e : FundamentalGroup X x₀ ≃* sample5e1dffa9.Group) (h : HeightTwo X)
    (hc : Nat.card X + Nat.card (Triangle X) = Nat.card (Edge X)) :
    AsphericalSpace X := by
  refine (presents sample5e1dffa9).aspherical e (gersten_injective ℤ) h ?_
  rw [Nat.card_fin, Nat.card_fin]
  change 1 + Nat.card (Edge X) = Nat.card (Triangle X) + (Nat.card X - 1) + 2
  have := Nat.card_pos (α := X)
  omega

end Examples

end

end TopologyByExample.PresentationHomology
