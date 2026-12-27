/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Int.TypeTags
public import TopologyByExample.Theorems.SmallCancellation.Examples
public import TopologyByExample.Theorems.Poset749.Chart

/-!
# The fundamental group and asphericity of the 27-point example

The auxiliary order has the fundamental group of two squares with
one common generator. The two commutators satisfy small cancellation
and the Euler number matches. The fibre comparison therefore gives
asphericity of the original example.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel.Case749cf4fa

/-! ## Two commutation relations for the fundamental group

Each chart gives three elements, B, A and D, satisfying the relations
[B,A] = [B,D] = 1. Sending the universal chart to these formal labels
and conversely gives mutually inverse homomorphisms.
-/

section

open Function

open FinitePoset.EdgePath PresentationHomology Examples
open PresentationHomology.Identities.Tests (pair)

local instance : NeZero pair.gens := ⟨by decide⟩
local instance : NeZero pair.rels.length := ⟨by decide⟩

/-- The generator commuting with the two others. -/
abbrev B := gen pair 0

/-- The generator from edge 6. -/
abbrev A := gen pair 1

/-- The generator from edge 12. -/
abbrev D := gen pair 2

section

variable {G : Type*} [Group G]

private theorem relations_iff (f : Fin pair.gens → G) :
    (FreeGroup.lift f (rel pair 0) = 1 ∧ FreeGroup.lift f (rel pair 1) = 1) ↔
      Commute (f 0) (f 1) ∧ Commute (f 0) (f 2) := by
  let a := FreeGroup.of (1 : Fin pair.gens)
  let b := FreeGroup.of (0 : Fin pair.gens)
  let d := FreeGroup.of (2 : Fin pair.gens)
  have h₀ : rel pair 0 = b * a * b⁻¹ * a⁻¹ := rfl
  have h₁ : rel pair 1 = b * d * b⁻¹ * d⁻¹ := rfl
  simp only [h₀, h₁, a, b, d, map_mul, map_inv, FreeGroup.lift_apply_of,
    mul_inv_eq_iff_eq_mul, one_mul]
  exact Iff.rfl

theorem relations : Commute B A ∧ Commute B D :=
  (relations_iff (gen pair)).mp ⟨(presents _).rel 0, (presents _).rel 1⟩

theorem kills {a b d : G} (ha : Commute b a) (hd : Commute b d)
    (r : FreeGroup (Fin pair.gens)) (hr : r ∈ pair.relSet) :
    FreeGroup.lift ![b, a, d] r = 1 := by
  have h := (relations_iff ![b, a, d]).mpr ⟨ha, hd⟩
  obtain ⟨w, hw, rfl⟩ := hr
  change w ∈ [[0, 2, 1, 3], [0, 4, 1, 5]] at hw
  rcases List.mem_cons.mp hw with rfl | hw
  · exact h.1
  rw [List.mem_singleton.mp hw]
  exact h.2

/-- Evaluation at a triple satisfying the two commutation relations. -/
def lift {a b d : G} (ha : Commute b a) (hd : Commute b d) : pair.Group →* G :=
  PresentedGroup.toGroup (f := ![b, a, d]) (kills ha hd)

variable {a b d : G} (ha : Commute b a) (hd : Commute b d)

theorem lift_A : lift ha hd A = a := PresentedGroup.toGroup.of (x := 1) (kills ha hd)

theorem lift_B : lift ha hd B = b := PresentedGroup.toGroup.of (x := 0) (kills ha hd)

theorem lift_D : lift ha hd D = d := PresentedGroup.toGroup.of (x := 2) (kills ha hd)

theorem hom_ext {f g : pair.Group →* G} (h₁ : f A = g A) (h₂ : f B = g B) (h₃ : f D = g D) :
    f = g := by
  apply PresentedGroup.ext
  intro i
  rcases (show ∀ i : Fin pair.gens, i = 0 ∨ i = 1 ∨ i = 2 by decide +kernel) i with
    rfl | rfl | rfl
  · exact h₂
  · exact h₁
  · exact h₃

end

/-- The canonical chart over the presentation. -/
def toPair : EdgePathGroup tree →* pair.Group :=
  (label_chart relations.1 relations.2).eval

/-- Evaluation on the universal edge labels. -/
def fromPair : pair.Group →* EdgePathGroup tree :=
  lift chart.equations.commute_left chart.equations.commute_right

theorem toPair_A : toPair (t universal 6) = A :=
  Chart.eval_apply (label_chart relations.1 relations.2) (lo (q 6)) (q 6) (by decide)

theorem toPair_B : toPair (t universal 8) = B :=
  Chart.eval_apply (label_chart relations.1 relations.2) (lo (q 8)) (q 8) (by decide)

theorem toPair_D : toPair (t universal 12) = D :=
  Chart.eval_apply (label_chart relations.1 relations.2) (lo (q 12)) (q 12) (by decide)

theorem fromPair_A : fromPair A = t universal 6 := lift_A _ _
theorem fromPair_B : fromPair B = t universal 8 := lift_B _ _
theorem fromPair_D : fromPair D = t universal 12 := lift_D _ _

/-- The fundamental group of the auxiliary order, as a presentation. -/
def fundamentalAux : FundamentalGroup Q (q 4) ≃* pair.Group := by
  refine (fundamentalGroupMulEquiv tree).trans (MonoidHom.toMulEquiv toPair fromPair ?_ ?_)
  · apply PresentedGroup.ext
    rintro ⟨⟨x, y⟩, h⟩
    let f := fromPair.comp toPair
    have he := (chart.map f).ext chart
      ((congrArg fromPair toPair_A).trans fromPair_A)
      ((congrArg fromPair toPair_B).trans fromPair_B)
      ((congrArg fromPair toPair_D).trans fromPair_D) x y h
    rw [universal, eps_of_lt _ h] at he
    exact he
  · apply hom_ext
    · exact (congrArg toPair fromPair_A).trans toPair_A
    · exact (congrArg toPair fromPair_B).trans toPair_B
    · exact (congrArg toPair fromPair_D).trans toPair_D

theorem nonabelian : ¬ ∀ a b : pair.Group, a * b = b * a := by
  intro h
  let x := FreeGroup.of false
  let y := FreeGroup.of true
  let f := lift (Commute.one_left x) (Commute.one_left y)
  have he : f A * f D = f D * f A := by rw [← map_mul, h, map_mul]
  unfold f at he
  rw [lift_A, lift_D] at he
  exact Bool.false_ne_true (FreeGroup.eq_of_commute_of_of he)

theorem verified : Peaks.Verified pair := ⟨Identities.Tests.pair_injective, nonabelian, rfl⟩

end

/-! ## The product decomposition of the two-square group

A word in the free generators A and D commutes with B. Multiplication
of a power of B by such a word realizes the presentation as a direct
product.
-/

section

open Function

open PresentationHomology.Identities.Tests (pair)
open Multiplicative

/-- The product of an infinite cyclic group and a free group of rank two. -/
abbrev ProductGroup := Multiplicative ℤ × FreeGroup Bool

/-- Inclusion of free words from the generators A and D. -/
def free : FreeGroup Bool →* pair.Group :=
  FreeGroup.lift (fun b ↦ if b then D else A)

theorem free_false : free (FreeGroup.of false) = A := FreeGroup.lift_apply_of
theorem free_true : free (FreeGroup.of true) = D := FreeGroup.lift_apply_of

theorem commute_free (w : FreeGroup Bool) : Commute B (free w) := by
  induction w with
  | one => rw [map_one]; exact Commute.one_right _
  | of b =>
    cases b
    · rw [free_false]; exact relations.1
    · rw [free_true]; exact relations.2
  | inv_of _ h => rw [map_inv]; exact h.inv_right
  | mul _ _ h g => rw [map_mul]; exact h.mul_right g

/-- Multiplying a power of B by a word in A and D. -/
def multiply : ProductGroup →* pair.Group where
  toFun p := B ^ p.1.toAdd * free p.2
  map_one' := by simp
  map_mul' := by
    intro x y
    simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, zpow_add, map_mul]
    rw [mul_assoc, ← mul_assoc _ (free x.2), (commute_free x.2).zpow_left y.1.toAdd |>.eq]
    simp only [mul_assoc]

theorem separate_commute (b : Bool) :
    Commute ((ofAdd (1 : ℤ), 1) : ProductGroup) (1, FreeGroup.of b) :=
  show _ * _ = _ * _ by simp

/-- Send B to a generator of the first factor, and A, D to generators
of the second. -/
def separate : pair.Group →* ProductGroup :=
  lift (separate_commute false) (separate_commute true)

theorem separate_A : separate A = (1, FreeGroup.of false) := lift_A _ _
theorem separate_B : separate B = (ofAdd 1, 1) := lift_B _ _
theorem separate_D : separate D = (1, FreeGroup.of true) := lift_D _ _

theorem separate_free (w : FreeGroup Bool) : separate (free w) = (1, w) := by
  have e : separate.comp free = MonoidHom.inr _ _ := by
    apply FreeGroup.ext_hom
    intro i
    cases i
    · exact (congrArg separate free_false).trans separate_A
    · exact (congrArg separate free_true).trans separate_D
  exact DFunLike.congr_fun e w

/-- The two commutators present the direct product. -/
def productEquiv : pair.Group ≃* ProductGroup := by
  refine MonoidHom.toMulEquiv separate multiply ?_ ?_
  · apply hom_ext
    · change multiply (separate A) = A
      rw [separate_A]
      simp [multiply, free_false]
    · change multiply (separate B) = B
      rw [separate_B]
      simp [multiply]
    · change multiply (separate D) = D
      rw [separate_D]
      simp [multiply, free_true]
  · apply MonoidHom.ext
    intro p
    change separate (B ^ p.1.toAdd * free p.2) = p
    rw [map_mul, map_zpow, separate_B, separate_free]
    ext
    · simp
    · simp

end

/-! ## Asphericity of the 27-point example

The auxiliary poset has height two and Euler characteristic zero.
Its two-square presentation satisfies the small cancellation
criterion, so the matching Euler number gives asphericity. The fibre
comparison transfers the result to the order of height three.
-/

section

open Function

open FiniteT0 FinitePoset FinitePoset.EdgePath FinitePoset.Pi1Cert PresentationHomology
open PresentationHomology.Identities.Tests (pair)

theorem card : Nat.card code.Space = 27 := by rw [Code.natCard_space]; rfl

theorem edges : Nat.card (Edge code.Space) = 101 := by
  rw [Nat.card_congr edgeEquiv, Nat.card_fin]
  decide +kernel

theorem height : ¬ HeightTwo code.Space := by
  intro h
  exact h (inclusion (q 2)) (inclusion (q 16)) (inclusion (q 22)) (inclusion (q 24))
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem height_aux : HeightTwo Q := by
  intro x y z w h g e
  have := level_lt x y h
  have := level_lt y z g
  have := level_lt z w e
  have := level_le w
  omega

theorem edges_aux : Nat.card (Edge Q) = 97 := by
  rw [Nat.card_congr edgeEquiv, Nat.card_fin]
  decide +kernel

theorem triangles_aux : Nat.card (Triangle Q) = 70 := by
  rw [card_triangles]
  decide +kernel

theorem euler_aux : eulerNumber Q = 0 := by
  rw [height_aux.euler, edges_aux, triangles_aux, Code.natCard_space]
  decide +kernel

theorem aspherical_aux : AsphericalSpace Q := by
  have := pathConnected_aux
  exact (verified.aspherical_iff fundamentalAux height_aux).mpr euler_aux

/-- The two-square presentation of the fundamental group at any point of
the exact 27-point order. -/
def fundamentalGroup (x : code.Space) : FundamentalGroup code.Space x ≃* pair.Group :=
  (compare x).trans fundamentalAux

/-- The group is the product of an infinite cyclic group and a free
group of rank two. -/
def product (x : code.Space) : FundamentalGroup code.Space x ≃* Multiplicative ℤ × FreeGroup Bool :=
  (fundamentalGroup x).trans productEquiv

theorem group_coordinates :
    TorsionFreeFundamentalGroupSpace code.Space ∧ ¬ FiniteFundamentalGroupSpace code.Space ∧
    ¬ AbelianFundamentalGroupSpace code.Space ∧ ¬ SimplyConnectedSpace code.Space := by
  have := pathConnected
  exact verified.group_coordinates (fundamentalGroup (inclusion (q 4)))

/-- Asphericity of 749cf4fa210b. -/
theorem aspherical : AsphericalSpace code.Space := aspherical_iff.mp aspherical_aux

theorem euler : eulerNumber code.Space = 0 := by
  have := pathConnected
  have := aspherical
  rw [(Examples.presents pair).euler (fundamentalGroup (inclusion (q 4))) verified.independent,
    Nat.card_fin, Nat.card_fin]
  decide +kernel

end

end TopologyByExample.PresentationModel.Case749cf4fa
