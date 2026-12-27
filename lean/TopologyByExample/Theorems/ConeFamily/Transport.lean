/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.Option
public import TopologyByExample.Theorems.ConeFamily.Space

/-!
# Transport and iteration of cone attachments

One can first attach any subfamily, or deform the base relative to the
images of all attaching maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConeFamily

/-! ## Maps of attaching data

Compatible maps of bases and of attaching data give maps of the
adjunction spaces. This includes homeomorphisms, changes of index
and changes of the parametrization of each cone.
-/

section

open Function Topology

open scoped unitInterval ContinuousMap

variable {S T X Y J K : Type*} [TopologicalSpace S] [TopologicalSpace T]
  [TopologicalSpace X] [TopologicalSpace Y] {p : J → C(S, X)} {q : K → C(T, Y)}

section

variable (f : C(X, Y)) (e : J → K) (u : J → C(S, T))
  (h : ∀ j s, q (e j) (u j s) = f (p j s))

/-- Map the base and the individual cylinders compatibly. -/
def map : C(Space p, Space q) :=
  paste ((incl q).comp f) (fun j ↦ ⟨fun z ↦ cell q (e j) (z.1, u j z.2), by fun_prop⟩)
    (fun j s ↦ (cell_zero q _ _).trans (congrArg (incl q) (h j s)))
    (fun j _ _ ↦ vertex_eq q (e j) _ _)

@[simp] theorem map_incl (x : X) : map f e u h (incl p x) = incl q (f x) := rfl

@[simp] theorem map_cell (j : J) (z : I × S) :
    map f e u h (cell p j z) = cell q (e j) (z.1, u j z.2) := rfl

end

section

variable (f : X ≃ₜ Y) (e : J ≃ K) (u : J → S ≃ₜ T)
  (h : ∀ j s, q (e j) (u j s) = f (p j s))

include h in
theorem inverse_eq (k : K) (t : T) :
    p (e.symm k) ((u (e.symm k)).symm t) = f.symm (q k t) := by
  apply f.injective
  rw [← h, e.apply_symm_apply, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]

/-- Compatible homeomorphisms induce a homeomorphism of the attachments. -/
def congr : Space p ≃ₜ Space q where
  toFun := map f.toContinuousMap e (fun j ↦ (u j).toContinuousMap) h
  invFun := map f.symm.toContinuousMap e.symm
    (fun k ↦ (u (e.symm k)).symm.toContinuousMap) (inverse_eq f e u h)
  left_inv := by
    intro z
    induction z using cases p with
    | b x => exact congrArg (incl p) (f.symm_apply_apply x)
    | d j z =>
      change cell p (e.symm (e j)) (z.1, (u (e.symm (e j))).symm (u j z.2)) = _
      simp
  right_inv := by
    intro z
    induction z using cases q with
    | b x => exact congrArg (incl q) (f.apply_symm_apply x)
    | d k z =>
      change cell q (e (e.symm k)) (z.1, u (e.symm k) ((u (e.symm k)).symm z.2)) = _
      simp
  continuous_toFun := ContinuousMap.continuous _
  continuous_invFun := ContinuousMap.continuous _

@[simp] theorem congr_incl (x : X) : congr f e u h (incl p x) = incl q (f x) := rfl

@[simp] theorem congr_cell (j : J) (z : I × S) :
    congr f e u h (cell p j z) = cell q (e j) (z.1, u j z.2) := rfl

end

/-- Reorder the attachments. -/
def reindex (p : J → C(S, X)) (e : K ≃ J) : Space (p ∘ e) ≃ₜ Space p :=
  congr (Homeomorph.refl X) e (fun _ ↦ Homeomorph.refl S) fun _ _ ↦ rfl

/-- Change the angular parameter in each cone independently. -/
def reparam (p : J → C(S, X)) (u : J → T ≃ₜ S) :
    Space (fun j ↦ (p j).comp (u j).toContinuousMap) ≃ₜ Space p :=
  congr (Homeomorph.refl X) (Equiv.refl J) u fun _ _ ↦ rfl

section Deform

variable (p : J → C(S, X)) (f : C(X, Y)) (g : C(Y, X))
  (hf : LeftInverse g f) (hg : (f.comp g).HomotopicRel (ContinuousMap.id Y) (Set.range f))

/-- Carry a base deformation retraction through any family attached
along maps landing in the retract. -/
def deformBase : Space p ≃ₕ Space (fun j ↦ f.comp (p j)) where
  toFun := map f id (fun _ ↦ .id _) (fun _ _ ↦ rfl)
  invFun := map g id (fun _ ↦ .id _) (fun j s ↦ (hf (p j s)).symm)
  left_inv := by
    apply (show ∀ a b : C(Space p, Space p), a = b → a.Homotopic b from
      fun a b he ↦ he ▸ ContinuousMap.Homotopic.refl _)
    apply ext
    · intro x
      exact congrArg (incl p) (hf x)
    · exact fun _ _ ↦ rfl
  right_inv := by
    obtain ⟨H⟩ := hg
    let a := fun j ↦ f.comp (p j)
    let F (u : I) : C(Space a, Space a) :=
      paste ((incl a).comp (H.toHomotopy.curry u)) (cell a)
        (fun j s ↦ (cell_zero a j s).trans (congrArg (incl a)
          (H.eq_snd u (show a j s ∈ Set.range f from ⟨p j s, rfl⟩)).symm))
        (vertex_eq a)
    refine ⟨⟨⟨fun z ↦ F z.1 z.2, ?_⟩, ?_, ?_⟩⟩
    · exact continuous_family a ((incl a).continuous.comp H.continuous)
        (fun j ↦ (cell a j).continuous.comp continuous_snd)
    · intro z
      induction z using cases a with
      | b y => exact congrArg (incl a) (H.map_zero_left y)
      | d => rfl
    · intro z
      induction z using cases a with
      | b y => exact congrArg (incl a) (H.map_one_left y)
      | d => rfl

end Deform

end

/-! ## Attaching disjoint subfamilies in stages

The simultaneous and the iterated quotients have the same maps on
the base and cylinders. This also allows a single attachment to be
made last.
-/

section

open Function Topology

open scoped unitInterval

variable {S X J K : Type*} [TopologicalSpace S] [TopologicalSpace X]

section

variable (p : J → C(S, X)) (q : K → C(S, X))

/-- The second attaching family after the first attachment. -/
abbrev after (k : K) := (incl p).comp (q k)

/-- Attach the first family alone inside the joint attachment. -/
def first : C(Space p, Space (Sum.elim p q)) :=
  map (ContinuousMap.id _) Sum.inl (fun _ ↦ .id _) fun _ _ ↦ rfl

/-- Flatten two successive attachments. -/
def flatten : C(Space (after p q), Space (Sum.elim p q)) :=
  paste (first p q) (fun k ↦ cell (Sum.elim p q) (.inr k))
    (fun k ↦ cell_zero (Sum.elim p q) (.inr k))
    (fun k ↦ vertex_eq (Sum.elim p q) (.inr k))

/-- Move the second family to the new base. -/
def stage : C(Space (Sum.elim p q), Space (after p q)) :=
  paste ((incl (after p q)).comp (incl p))
    (Sum.elim (fun j ↦ (incl (after p q)).comp (cell p j)) (cell (after p q))) (by
      rintro (j | k) s
      · exact congrArg (incl _) (cell_zero p j s)
      · exact cell_zero _ k s) (by
      rintro (j | k) s t
      · exact congrArg (incl _) (vertex_eq p j s t)
      · exact vertex_eq _ k s t)

/-- Splitting a family into two successive stages is a homeomorphism. -/
def stages : Space (Sum.elim p q) ≃ₜ Space (after p q) where
  toFun := stage p q
  invFun := flatten p q
  left_inv := by
    intro z
    induction z using cases _ with
    | b => rfl
    | d i _ => cases i <;> rfl
  right_inv := by
    intro z
    induction z using cases _ with
    | b y =>
      induction y using cases p with
      | b => rfl
      | d => rfl
    | d => rfl
  continuous_toFun := (stage p q).continuous
  continuous_invFun := (flatten p q).continuous

@[simp] theorem stages_incl (x : X) : stages p q (incl _ x) = incl _ (incl p x) := rfl

@[simp] theorem stages_inl (j : J) (z : I × S) :
    stages p q (cell _ (.inl j) z) = incl _ (cell p j z) := rfl

@[simp] theorem stages_inr (k : K) (z : I × S) :
    stages p q (cell (Sum.elim p q) (.inr k) z) = cell _ k z := rfl

end

/-- Attach a single cone. -/
abbrev Single (f : C(S, X)) := Space (fun _ : Unit ↦ f)

/-- Omit one member of an attaching family. -/
abbrev except (p : J → C(S, X)) (j : J) (i : {i // i ≠ j}) := p i.val

/-- Attach every cone but one, then the last one. -/
def separate (p : J → C(S, X)) (j : J) :
    Space p ≃ₜ Single ((incl (except p j)).comp (p j)) := by
  classical
  let q := Sum.elim (except p j) (fun _ : Unit ↦ p j)
  let e : {i // i ≠ j} ⊕ Unit ≃ J := Equiv.subtypeNeSumPUnit j
  have he : ∀ i s, p (e i) s = q i s := by rintro (_ | _) s <;> rfl
  let a : Space q ≃ₜ Space p :=
    congr (Homeomorph.refl _) e (fun _ ↦ Homeomorph.refl _) he
  exact a.symm.trans (stages _ _)

/-- No attachment leaves the base unchanged. -/
def empty [IsEmpty J] (p : J → C(S, X)) : Space p ≃ₜ X where
  toFun := paste (ContinuousMap.id _) (fun j ↦ isEmptyElim j) (fun j ↦ isEmptyElim j)
    (fun j ↦ isEmptyElim j)
  invFun := incl p
  left_inv := by
    intro z
    induction z using cases p with
    | b => rfl
    | d j => exact isEmptyElim j
  right_inv _ := rfl
  continuous_toFun := ContinuousMap.continuous _
  continuous_invFun := (incl p).continuous

end

end TopologyByExample.ConeFamily
