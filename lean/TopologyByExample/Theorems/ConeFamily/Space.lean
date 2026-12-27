/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic
public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.Homotopy.Path

/-!
# Attaching cones and homotopy invariance

For a nonempty locally compact space S, the adjunction space for a
family of cones on S is unchanged up to homotopy when each attaching
map is changed by a homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConeFamily

/-! ## Attaching a family of cones

For maps from a common space into a base, attach one cone along
each map. The quotient is tested on the base and the individual
cylinders, including for families with locally compact parameter.
The cylinders can also be specified as paths to constant maps.
-/

section

open Function Topology

open scoped unitInterval

variable {S X Y J : Type*} [TopologicalSpace S] [TopologicalSpace X] [TopologicalSpace Y]

/-- The pieces before gluing. -/
abbrev Pieces (X S J : Type*) := X ⊕ Σ _ : J, I × S

/-- The bottom is attached by the prescribed map. The top of each
cylinder is collapsed to a point. -/
inductive Glue (p : J → C(S, X)) : Pieces X S J → Pieces X S J → Prop
  | base (j : J) (s : S) : Glue p (.inr ⟨j, 0, s⟩) (.inl (p j s))
  | vertex (j : J) (s s' : S) : Glue p (.inr ⟨j, 1, s⟩) (.inr ⟨j, 1, s'⟩)

/-- Attach one cone per member of a family. -/
abbrev Space (p : J → C(S, X)) := Quot (Glue p)

variable (p : J → C(S, X))

/-- Inclusion of the old space. -/
def incl : C(X, Space p) :=
  ⟨fun x ↦ Quot.mk _ (.inl x), continuous_quot_mk.comp continuous_inl⟩

/-- The j-th cylinder. -/
def cell (j : J) : C(I × S, Space p) :=
  ⟨fun z ↦ Quot.mk _ (.inr ⟨j, z⟩),
    continuous_quot_mk.comp (continuous_inr.comp continuous_sigmaMk)⟩

@[simp] theorem cell_zero (j : J) (s : S) : cell p j (0, s) = incl p (p j s) :=
  Quot.sound (.base _ _)

theorem vertex_eq (j : J) (s s' : S) : cell p j (1, s) = cell p j (1, s') :=
  Quot.sound (.vertex _ _ _)

theorem cases {P : Space p → Prop} (b : ∀ x, P (incl p x))
    (d : ∀ j z, P (cell p j z)) (y : Space p) : P y := by
  induction y using Quot.inductionOn with
  | h y =>
    rcases y with x | ⟨j, z⟩
    · exact b x
    exact d j z

theorem ext {f g : C(Space p, Y)} (b : ∀ x, f (incl p x) = g (incl p x))
    (d : ∀ j z, f (cell p j z) = g (cell p j z)) : f = g :=
  ContinuousMap.ext (cases p b d)

theorem continuous_iff {f : Space p → Y} :
    Continuous f ↔ Continuous (f ∘ incl p) ∧ ∀ j, Continuous (f ∘ cell p j) := by
  rw [isQuotientMap_quot_mk.continuous_iff, continuous_sum_dom, continuous_sigma_iff]
  rfl

theorem continuous_family {T : Type*} [TopologicalSpace T] [LocallyCompactSpace T]
    {f : T × Space p → Y} (b : Continuous fun z : T × X ↦ f (z.1, incl p z.2))
    (d : ∀ j, Continuous fun z : T × I × S ↦ f (z.1, cell p j z.2)) : Continuous f := by
  have ht (y : Space p) : Continuous fun t ↦ f (t, y) := by
    refine cases p (P := fun z ↦ Continuous fun t ↦ f (t, z)) (fun x ↦ ?_) (fun j z ↦ ?_) y
    · exact b.comp (continuous_id.prodMk continuous_const)
    · exact (d j).comp (continuous_id.prodMk continuous_const)
  let g (y : Space p) : C(T, Y) := ⟨_, ht y⟩
  have hg : Continuous g := by
    rw [continuous_iff]
    exact ⟨ContinuousMap.continuous_of_continuous_uncurry _ (b.comp continuous_swap),
      fun j ↦ ContinuousMap.continuous_of_continuous_uncurry _ ((d j).comp continuous_swap)⟩
  exact (ContinuousMap.continuous_uncurry_of_continuous ⟨g, hg⟩).comp continuous_swap

section Pasting

variable {p} (f : C(X, Y)) (d : J → C(I × S, Y))
  (h₀ : ∀ j s, d j (0, s) = f (p j s)) (h₁ : ∀ j s s', d j (1, s) = d j (1, s'))

/-- Paste compatible maps on the old space and the cylinders. -/
def paste : C(Space p, Y) where
  toFun := Quot.lift (fun z : Pieces X S J ↦ Sum.elim f (fun u : Σ _ : J, I × S ↦
    d u.1 u.2) z) (by
    intro x y h
    cases h with
    | base j s => exact h₀ j s
    | vertex j s s' => exact h₁ j s s')
  continuous_toFun := (continuous_iff p).mpr ⟨f.continuous, fun j ↦ (d j).continuous⟩

@[simp] theorem paste_incl (x : X) : paste f d h₀ h₁ (incl p x) = f x := rfl

@[simp] theorem paste_cell (j : J) (z : I × S) :
    paste f d h₀ h₁ (cell p j z) = d j z := rfl

end Pasting

section Paths

variable [Nonempty S]

/-- The vertex of the indicated cone. -/
def tip (j : J) := cell p j (1, Classical.arbitrary S)

@[simp] theorem cell_one (j : J) (s : S) : cell p j (1, s) = tip p j :=
  vertex_eq _ _ _ _

/-- The path from an attaching map to its cone point. -/
def cap (j : J) :
    Path ((incl p).comp (p j)) (ContinuousMap.const S (tip p j)) where
  toContinuousMap := (cell p j).curry
  source' := ContinuousMap.ext (cell_zero _ _)
  target' := ContinuousMap.ext (cell_one _ _)

theorem cap_apply (j : J) (t : I) (s : S) : cap p j t s = cell p j (t, s) := rfl

end Paths

section Filling

variable {p} [LocallyCompactSpace S] (f : C(X, Y)) (v : J → Y)
  (r : ∀ j, Path (f.comp (p j)) (ContinuousMap.const S (v j)))

/-- Fill the cones by paths in the compact-open function space. -/
def fill : C(Space p, Y) :=
  paste f (fun j ↦ (r j).toContinuousMap.uncurry)
    (fun j s ↦ DFunLike.congr_fun (r j).source s)
    (fun j s s' ↦ (DFunLike.congr_fun (r j).target s).trans
      (DFunLike.congr_fun (r j).target s').symm)

@[simp] theorem fill_incl (x : X) : fill f v r (incl p x) = f x := rfl

@[simp] theorem fill_cell (j : J) (t : I) (s : S) :
    fill f v r (cell p j (t, s)) = r j t s := rfl

/-- A homotopy through paths relative to both ends gives a homotopy
over the old space, fixing the cone points. -/
theorem fill_homotopic (r' : ∀ j, Path (f.comp (p j)) (ContinuousMap.const S (v j)))
    (h : ∀ j, (r j).Homotopic (r' j)) :
    (fill f v r).Homotopic (fill f v r') := by
  let H (j : J) : (r j).Homotopy (r' j) := Classical.choice (h j)
  let F (u : I) := fill f v (fun j ↦ (H j).eval u)
  refine ⟨⟨⟨fun z ↦ F z.1 z.2, ?_⟩, ?_, ?_⟩⟩
  · refine continuous_family p (f.continuous.comp continuous_snd) (fun j ↦ ?_)
    change Continuous fun z : I × I × S ↦ H j (z.1, z.2.1) z.2.2
    fun_prop
  · intro y
    change F 0 y = _
    simp only [F, Path.Homotopy.eval_zero]
  · intro y
    change F 1 y = _
    simp only [F, Path.Homotopy.eval_one]

end Filling

end

/-! ## Homotopic attaching maps give equivalent adjunction spaces

Add a collar on every cone by postcomposing the corresponding
attaching homotopy with the inclusion. The composite with the reverse
construction cancels the two paths in the space of maps.
-/

section

open Function Topology

open scoped unitInterval ContinuousMap

variable {X S J : Type*} [TopologicalSpace X] [TopologicalSpace S]
  [Nonempty S] [LocallyCompactSpace S] {p q : J → C(S, X)}

private theorem cancel {Y : Type*} [TopologicalSpace Y]
    {a b c : Y} (u : Path a b) (v : Path a c) : (u.trans (u.symm.trans v)).Homotopic v :=
  (Path.Homotopic.trans_assoc u u.symm v).symm.trans
    (((Path.Homotopic.trans_symm u).hcomp (.refl v)).trans (.refl_trans v))

variable (H : ∀ j, Path (p j) (q j))

/-- Traverse the attaching homotopy and then the new cylinder. -/
def slide : C(Space p, Space q) :=
  fill (incl q) (tip q) fun j ↦
    ((H j).map (ContinuousMap.continuous_postcomp (incl q))).trans (cap q j)

@[simp] theorem slide_incl (x : X) : slide H (incl p x) = incl q x := rfl

theorem slide_cell (j : J) (t : I) (s : S) :
    slide H (cell p j (t, s)) =
      (((H j).map (ContinuousMap.continuous_postcomp (incl q))).trans (cap q j)) t s := rfl

theorem slide_left :
    ((slide (fun j ↦ (H j).symm)).comp (slide H)).Homotopic (ContinuousMap.id _) := by
  let r (j : J) := (H j).map (ContinuousMap.continuous_postcomp (incl p))
  let d (j : J) := (r j).trans ((r j).symm.trans (cap p j))
  have hc : (slide (fun j ↦ (H j).symm)).comp (slide H) = fill (incl p) (tip p) d := by
    refine ext p (fun _ ↦ rfl) ?_
    rintro j ⟨t, s⟩
    have he := Path.map_trans ((H j).map (ContinuousMap.continuous_postcomp (incl q)))
      (cap q j) (ContinuousMap.continuous_postcomp (slide (fun j ↦ (H j).symm)))
    exact DFunLike.congr_fun (DFunLike.congr_fun he t) s
  have hi : ContinuousMap.id (Space p) = fill (incl p) (tip p) (cap p) :=
    ext p (fun _ ↦ rfl) (fun _ _ ↦ rfl)
  rw [hc, hi]
  exact fill_homotopic _ _ _ _ fun j ↦ cancel (r j) (cap p j)

/-- The homotopy equivalence over the old space determined by paths
of attaching maps. -/
def change : Space p ≃ₕ Space q where
  toFun := slide H
  invFun := slide (fun j ↦ (H j).symm)
  left_inv := slide_left H
  right_inv := by simpa only [Path.symm_symm] using slide_left (fun j ↦ (H j).symm)

/-- Homotopic maps may be used in place of the original family of
attaching maps. -/
theorem equivalent (h : ∀ j, (p j).Homotopic (q j)) : Nonempty (Space p ≃ₕ Space q) := by
  let F (j : J) : (p j).Homotopy (q j) := Classical.choice (h j)
  refine ⟨change (fun j ↦ ⟨(F j).toContinuousMap.curry, ?_, ?_⟩)⟩
  · ext s
    exact (F j).map_zero_left _
  · ext s
    exact (F j).map_one_left _

end

end TopologyByExample.ConeFamily
