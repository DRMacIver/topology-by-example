/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers

/-!
# Computing the actions on small orders

Assign images in reverse order of labels. Each image must preserve the
sizes of the two principal sets and the order relations to previously
assigned points. This includes every order automorphism. Conversely the
full lists are tested for preservation and reflection of order. The
resulting finite table determines four properties of the group action.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.SmallModels

variable {c : Code}

/-- All points of the order, by increasing label. -/
def points (c : Code) : List c.Space := List.ofFn Code.equivFin.symm

/-- Our list contains every point. -/
theorem mem_points (x : c.Space) : x ∈ points c :=
  List.mem_ofFn.mpr (Code.equivFin.symm.surjective x)

/-- Cardinalities of the principal ideal and principal filter. -/
def degrees (x : c.Space) : ℕ × ℕ :=
  (Fintype.card {y : c.Space // y ≤ x}, Fintype.card {y : c.Space // x ≤ y})

/-- An image must agree in both cardinalities and in the incidences already tested. -/
def compatible (x y : c.Space) (xs ys : List c.Space) : Bool :=
  decide (degrees x = degrees y) && (xs.zip ys).all fun p ↦
    decide ((x ≤ p.1 ↔ y ≤ p.2) ∧ (p.1 ≤ x ↔ p.2 ≤ y))

private theorem compatible_image (e : c.Space ≃ₜ c.Space) (x : c.Space) (xs : List c.Space) :
    compatible x (e x) xs (xs.map e) = true := by
  have he : ∀ a b, e a ≤ e b ↔ a ≤ b := preservesOrder_toEquiv e
  unfold compatible
  rw [Bool.and_eq_true]
  refine ⟨decide_eq_true (Markers.sizes_apply (preservesOrder_toEquiv e) x).symm, ?_⟩
  induction xs with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.zip_cons_cons, List.all_cons, Bool.and_eq_true,
      decide_eq_true_eq]
    exact ⟨⟨(he x a).symm, (he a x).symm⟩, ih⟩

/-- Enumerate possible images of the given list. -/
def candidates : List c.Space → List (List c.Space)
  | [] => [[]]
  | x :: xs => (candidates xs).flatMap fun ys ↦
      ((points c).filter (fun y ↦ compatible x y xs ys)).map (fun y ↦ y :: ys)

private theorem map_mem (e : c.Space ≃ₜ c.Space) (xs : List c.Space) :
    xs.map e ∈ candidates xs := by
  induction xs with
  | nil => exact List.mem_singleton.mpr rfl
  | cons x xs ih =>
    exact List.mem_flatMap.mpr ⟨_, ih, List.mem_map.mpr ⟨e x,
      List.mem_filter.mpr ⟨mem_points _, compatible_image e x xs⟩, rfl⟩⟩

/-- Candidate permutations, as lists of labels. -/
def maps (c : Code) : List (List ℕ) :=
  (candidates (points c)).map fun ys ↦ ys.map Code.Space.val

/-- Each candidate is an order-preserving and order-reflecting self-map. -/
def valid (c : Code) : Bool :=
  (maps c).all fun g ↦ c.isMapList g && c.monotoneList g && c.reflectsList g

private def Represents (e : c.Space ≃ₜ c.Space) (g : List ℕ) : Prop :=
  ∀ x : c.Space, (e x).val = g.getD x.val 0

private theorem complete (e : c.Space ≃ₜ c.Space) :
    ∃ g ∈ maps c, Represents e g := by
  refine ⟨((points c).map e).map Code.Space.val, ?_, ?_⟩
  · exact List.mem_map_of_mem (f := fun ys : List c.Space ↦ ys.map Code.Space.val)
      (map_mem e (points c))
  intro x
  have hx : x.val < (((points c).map e).map Code.Space.val).length := by
    simpa only [List.length_map, points, List.length_ofFn] using x.lt
  rw [List.getD_eq_getElem _ _ hx, List.getElem_map, List.getElem_map]
  simp only [points, List.getElem_ofFn]
  rfl

private theorem sound (hv : valid c = true) {g : List ℕ} (hg : g ∈ maps c) :
    ∃ e : c.Space ≃ₜ c.Space, Represents e g := by
  have hm := List.all_eq_true.mp hv _ hg
  simp only [Bool.and_eq_true] at hm
  obtain ⟨f, hf, he⟩ := Code.exists_perm_of_lists hm.1.1 hm.1.2 hm.2
  exact ⟨toHomeomorph f hf, he⟩

private theorem all_maps {P : (c.Space ≃ₜ c.Space) → Prop} {b : List ℕ → Bool}
    (hv : valid c = true) (hp : ∀ e g, Represents e g → (P e ↔ b g = true)) :
    (∀ e, P e) ↔ (maps c).all b = true := by
  rw [List.all_eq_true]
  constructor
  · intro h g hg
    obtain ⟨e, he⟩ := sound hv hg
    exact (hp e g he).mp (h e)
  intro h e
  obtain ⟨g, hg, he⟩ := complete e
  exact (hp e g he).mpr (h g hg)

private theorem any_map {P : (c.Space ≃ₜ c.Space) → Prop} {b : List ℕ → Bool}
    (hv : valid c = true) (hp : ∀ e g, Represents e g → (P e ↔ b g = true)) :
    (∃ e, P e) ↔ (maps c).any b = true := by
  rw [List.any_eq_true]
  constructor
  · rintro ⟨e, he⟩
    obtain ⟨g, hg, hr⟩ := complete e
    exact ⟨g, hg, (hp e g hr).mp he⟩
  rintro ⟨g, hg, hb⟩
  obtain ⟨e, he⟩ := sound hv hg
  exact ⟨e, (hp e g he).mpr hb⟩

private theorem all_points {P : c.Space → Prop} {b : c.Space → Bool}
    (hp : ∀ x, P x ↔ b x = true) : (∀ x, P x) ↔ (points c).all b = true := by
  rw [List.all_eq_true]
  exact ⟨fun h x _ ↦ (hp x).mp (h x), fun h x ↦ (hp x).mpr (h x (mem_points _))⟩

/-- Does the permutation fix this point? -/
def fixes (g : List ℕ) (x : c.Space) : Bool := g.getD x.val 0 == x.val

private theorem fixes_iff {e : c.Space ≃ₜ c.Space} {g : List ℕ} (he : Represents e g)
    (x : c.Space) : e x = x ↔ fixes g x = true := by
  rw [fixes, beq_iff_eq, ← he x]
  exact ⟨congrArg _, Code.Space.ext⟩

/-- Is the permutation the identity? -/
def identity (c : Code) (g : List ℕ) : Bool := (points c).all (fixes g)

private theorem identity_iff {e : c.Space ≃ₜ c.Space} {g : List ℕ} (he : Represents e g) :
    e = Homeomorph.refl c.Space ↔ identity c g = true := by
  rw [DFunLike.ext_iff]
  exact all_points (fixes_iff he)

/-- Test for rigidity. -/
def rigid (c : Code) : Bool := (maps c).all (identity c)

/-- Every self-homeomorphism fixes every point precisely when the test succeeds. -/
theorem rigid_iff (hv : valid c = true) : RigidSpace c.Space ↔ rigid c = true :=
  (show RigidSpace c.Space ↔ ∀ e : c.Space ≃ₜ c.Space, e = Homeomorph.refl c.Space from
    ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩).trans (all_maps hv fun _ _ he ↦ identity_iff he)

/-- Test for commutation on all points. -/
def commute (c : Code) (g h : List ℕ) : Bool := (points c).all fun x ↦
  h.getD (g.getD x.val 0) 0 == g.getD (h.getD x.val 0) 0

private theorem commute_iff {e f : c.Space ≃ₜ c.Space} {g h : List ℕ}
    (he : Represents e g) (hf : Represents f h) : e.trans f = f.trans e ↔ commute c g h = true := by
  rw [DFunLike.ext_iff, commute]
  apply all_points
  intro x
  change f (e x) = e (f x) ↔ _ = true
  rw [beq_iff_eq, ← he x, ← hf x, ← hf (e x), ← he (f x)]
  exact ⟨congrArg _, Code.Space.ext⟩

/-- Test for commutativity of the group. -/
def abelian (c : Code) : Bool := (maps c).all fun g ↦ (maps c).all (commute c g)

/-- The test checks each pair of self-homeomorphisms. -/
theorem abelian_iff (hv : valid c = true) :
    AbelianHomeomorphismGroup c.Space ↔ abelian c = true := by
  refine (show AbelianHomeomorphismGroup c.Space ↔
    ∀ e f : c.Space ≃ₜ c.Space, e.trans f = f.trans e from ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩).trans ?_
  unfold abelian
  exact all_maps hv fun _ _ he ↦ all_maps hv fun _ _ hf ↦ commute_iff he hf

/-- Test that every group element fixes a point. -/
def hfpp (c : Code) : Bool := (maps c).all fun g ↦ (points c).any (fixes g)

/-- The fixed point test uses exactly the permutations in the group. -/
theorem hfpp_iff (hv : valid c = true) :
    HomeomorphismFixedPointProperty c.Space ↔ hfpp c = true := by
  refine (show HomeomorphismFixedPointProperty c.Space ↔
    ∀ e : c.Space ≃ₜ c.Space, ∃ x, e x = x from ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩).trans ?_
  unfold hfpp
  refine all_maps hv fun e g he ↦ ?_
  rw [List.any_eq_true]
  exact ⟨fun ⟨x, hx⟩ ↦ ⟨x, mem_points _, (fixes_iff he x).mp hx⟩,
    fun ⟨x, _, hx⟩ ↦ ⟨x, (fixes_iff he x).mpr hx⟩⟩

/-- Test that each point is fixed by a nonidentity element. -/
def stabilizers (c : Code) : Bool :=
  (points c).all fun x ↦ (maps c).any fun g ↦ fixes g x && !identity c g

/-- The stabilizer test is exact, including when the space is empty. -/
theorem stabilizers_iff (hv : valid c = true) : Stabilizers c.Space ↔ stabilizers c = true := by
  unfold Stabilizers stabilizers
  refine all_points fun x ↦ any_map hv fun e g he ↦ ?_
  rw [Bool.and_eq_true, Bool.not_eq_true', fixes_iff he x,
    ne_eq, identity_iff he, Bool.not_eq_true]

end TopologyByExample.FinitePoset.Extended.SmallModels
