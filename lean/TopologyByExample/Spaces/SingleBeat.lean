/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileWave2
public import TopologyByExample.Theorems.ArtinianFiniteUnitBeat
public import TopologyByExample.Theorems.CutPoints

/-!
# An eight-point space with one beat point

The space contracts, but every homotopy of the identity fixing its sole
beat point is constant in time. Its symmetries and separation properties
are determined by the incidence relations of three levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set ContinuousMap

namespace TopologyByExample.SingleBeat

open FinitePoset

/-- The downsets of the points `a, b, c, d, e, f, g, h` in alphabetical order.
The middle points have strict downsets `ab, abc, bc`. Both maximal points
cover `d` and `f`, and only `h` covers `e`. -/
def code : Code := ⟨[1, 2, 4, 11, 23, 38, 111, 191], by decide +kernel⟩

/-- The eight-point space with the topology of upper sets. -/
abbrev Space := code.Space

private def a : Space := ⟨0, by decide⟩
private def b : Space := ⟨1, by decide⟩
/-- The final point of a dismantling. -/
def c : Space := ⟨2, by decide⟩
private def d : Space := ⟨3, by decide⟩
/-- The unique beat point. -/
def e : Space := ⟨4, by decide⟩
private def f : Space := ⟨5, by decide⟩
private def g : Space := ⟨6, by decide⟩
private def h : Space := ⟨7, by decide⟩

instance : Nonempty Space := ⟨a⟩

/-- Decide strict comparisons using the two entries of the order table. -/
local instance : DecidableLT Space := fun x y ↦
  decidable_of_iff (x ≤ y ∧ ¬ y ≤ x) lt_iff_le_not_ge.symm

/-- Removing beat points in the order `e,a,d,g,h,b,f` leaves just `c`. -/
theorem dismantles : Dismantles (Finset.univ : Finset Space) {c} :=
  DismantlesAlong.dismantles (l := [e, a, d, g, h, b, f]) (by decide +kernel)

/-- A dismantling gives a contraction of the space. -/
theorem contractible : ContractibleSpace Space := contractibleSpace_of_dismantles dismantles

/-- The only beat point is `e`. -/
theorem unique_beat : ∀ x : Space, IsBeatPoint x ↔ x = e := by decide +kernel

/-- The space has no pointed contraction at its unique beat point. -/
theorem not_pointed :
    ¬ ∀ x : Space, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x} := by
  intro hc
  have := subsingleton_of_pointed_contraction e (fun x ↦ (unique_beat x).mp) (hc e)
  exact (by decide : a ≠ b) (Subsingleton.elim a b)

/-- The principal upper sets of the three minima force a triple overlap. -/
theorem not_dimAtMostOne : ¬ DimAtMostOneSpace Space :=
  mt Code.checkDimAtMostOne_eq_true_iff.mpr (by decide +kernel)

/-- The two maximal points have a common lower bound. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space :=
  mt Code.checkExtremallyDisconnected_eq_true_iff.mpr (by decide +kernel)

/-- The open singleton `{h}` fails to be regular open. -/
theorem not_semiregular : ¬ SemiregularSpace Space :=
  mt Code.checkSemiregular_eq_true_iff.mpr (by decide +kernel)

/-- Swapping `a` with `c` and `d` with `f` is a nonidentity symmetry. -/
theorem not_rigid : ¬ RigidSpace Space := by
  intro hr
  let r := (Equiv.swap a c).trans (Equiv.swap d f)
  exact (by decide : r a ≠ a) (rigidSpace_iff.mp hr r (by decide +kernel) a)

private def sizes (x : Space) : ℕ × ℕ :=
  (Fintype.card {y : Space // y ≤ x}, Fintype.card {y : Space // x ≤ y})

private theorem sizes_apply (u : Space ≃ₜ Space) (x : Space) : sizes (u x) = sizes x := by
  have hu := preservesOrder_toEquiv u
  symm
  exact Prod.ext (Fintype.card_congr (u.toEquiv.subtypeEquiv
      (p := fun y ↦ y ≤ x) (q := fun y ↦ y ≤ u x) (fun y ↦ (hu y x).symm)))
    (Fintype.card_congr (u.toEquiv.subtypeEquiv
      (p := fun y ↦ x ≤ y) (q := fun y ↦ u x ≤ y) (fun y ↦ (hu x y).symm)))

private theorem eq_of_fix (u : Space ≃ₜ Space) (hu : u a = a) : u = Homeomorph.refl _ := by
  have key : ∀ x y : Space, sizes x = sizes y → (a ≤ x ↔ a ≤ y) → x = y := by decide +kernel
  refine Homeomorph.ext fun x ↦ key (u x) x (sizes_apply u x) ?_
  have he : u a ≤ u x ↔ a ≤ x := preservesOrder_toEquiv u a x
  rwa [hu] at he

/-- Fixing `a` determines a symmetry completely. -/
theorem trivial_stabilizer :
    ¬ ∀ x : Space, ∃ u : Space ≃ₜ Space, u x = x ∧ u ≠ Homeomorph.refl _ := by
  intro h
  obtain ⟨u, hu, hne⟩ := h a
  exact hne (eq_of_fix u hu)

/-- Evaluation at `a` is injective on self-homeomorphisms. -/
private theorem eval_injective : Function.Injective fun u : Space ≃ₜ Space ↦ u a := by
  intro u v huv
  have he : u.trans v.symm = Homeomorph.refl _ :=
    eq_of_fix _ (v.symm_apply_eq.mpr huv)
  apply Homeomorph.ext
  intro x
  exact v.symm_apply_eq.mp (DFunLike.congr_fun he x)

/-- Every homeomorphism is determined by the image of `a`, either `a` or `c`. -/
theorem abelian : AbelianHomeomorphismGroup Space := by
  have key : ∀ x : Space, sizes x = sizes a → x = a ∨ x = c := by decide +kernel
  have dichotomy (u : Space ≃ₜ Space) : u = Homeomorph.refl _ ∨ u a = c :=
    (key (u a) (sizes_apply u a)).imp_left (eq_of_fix u)
  constructor
  intro u v
  rcases dichotomy u with rfl | hu
  · rfl
  rcases dichotomy v with rfl | hv
  · rfl
  rw [eval_injective (hu.trans hv.symm)]

/-- Removing any one point leaves a connected space. -/
theorem not_hasCutPoint : ¬ HasCutPoint Space := by
  have key : ∀ z : Space, ∃ u : Space, u ≠ z ∧ ∀ x : Space, x ≠ z →
      ∃ y : Space, y ≠ z ∧ y ≤ x ∧ y ≤ u := by decide +kernel
  intro hc
  obtain ⟨z, hz⟩ := hc.exists_point
  obtain ⟨u, hu, hu'⟩ := key z
  let S := ({z}ᶜ : Set Space)
  apply hz
  rw [isPreconnected_iff_preconnectedSpace, FiniteT0.preconnectedSpace_iff_comparability]
  have chain (x : S) : Relation.EqvGen (· ≤ ·) x (⟨u, hu⟩ : S) := by
    obtain ⟨y, hy, hyx, hyu⟩ := hu' x x.property
    exact .trans _ (⟨y, hy⟩ : S) _ (.symm _ _ (.rel _ _ hyx)) (.rel _ _ hyu)
  exact fun x y ↦ .trans _ _ _ (chain x) (.symm _ _ (chain y))

open Cardinals.Unfloored

/-- The two maximal points are dense, and the three minimal points
form a closed antichain. The chains `adg`, `beh`, `cf` cover the space. -/
theorem finiteProfile : Profile Space 8 8 2 3 3 3 :=
  (Table.code code 8 rfl).profile_t0
    ![(6 : Fin 8), 7]
    ![(0 : Fin 8), 1, 2]
    ![(0 : Fin 8), 1, 2]
    ![(0 : Fin 3), 1, 2, 0, 1, 2, 0, 1]
    (by decide +kernel)

/-- The eight labels are distinct. -/
theorem size : Cardinal.mk Space = 8 := by simpa using finiteProfile.size

end TopologyByExample.SingleBeat
