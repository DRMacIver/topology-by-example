/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBase.Push
public import TopologyByExample.Theorems.PresentationMoves.Relators

/-!
# Nielsen changes on ordinary presentation complexes

A homomorphism of free groups induces a map between the bouquets.
Composition agrees with the induced map of the composite up to
homotopy. A free-group isomorphism therefore carries the associated
presentation complex to a homotopy equivalent one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.PresentationMoves

open scoped unitInterval ContinuousMap

namespace Bouquet

variable {X Y G H K : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- Map a bouquet to a given family of based loops. -/
def send (a : G → Path x x) : C(Bouquet G, X) :=
  paste x (loop ∘ a) fun _ ↦ loop_zero _

@[simp] theorem send_vertex (a : G → Path x x) : send a (vertex G) = x := rfl

@[simp] theorem send_branch (a : G → Path x x) (g : G) (s : UnitAddCircle) :
    send a (branch g s) = loop (a g) s := rfl

@[simp] theorem send_generator (a : G → Path x x) (g : G) :
    (generator g).map (send a).continuous = a g := by
  ext t
  exact loop_apply _ _

@[simp] theorem send_id (G : Type*) :
    send (generator (G := G)) = ContinuousMap.id _ := by
  refine ContinuousMap.ext (cases rfl fun g s ↦ ?_)
  rw [send_branch, loop_generator]
  rfl

theorem postcomp (a : G → Path x x) (f : C(X, Y)) :
    f.comp (send a) = send (fun g ↦ (a g).map f.continuous) := by
  refine ContinuousMap.ext (cases rfl fun g s ↦ ?_)
  rw [send_branch, loop_map]
  rfl

/-- Based homotopies on individual loops assemble to a homotopy of a
map out of the bouquet. -/
theorem homotopic {a b : G → Path x x} (h : ∀ g, (a g).Homotopic (b g)) :
    (send a).Homotopic (send b) := by
  let H (g : G) : (a g).Homotopy (b g) := Classical.choice (h g)
  let path (g : G) (u : I) := (H g).eval u
  let d (g : G) : C(UnitAddCircle, C(I, X)) := (⟨fun s : UnitAddCircle × I ↦
    loop (path g s.2) s.1, by
      have hc : Continuous fun z : I × UnitAddCircle ↦ loop (path g z.1) z.2 := by
        apply turn_quotient.continuous_lift_prod_right
        simp only [loop_apply]
        exact (H g).continuous
      exact hc.comp continuous_swap⟩ : C(UnitAddCircle × I, X)).curry
  let F := paste (ContinuousMap.const I x) d (by
    intro g
    exact ContinuousMap.ext fun t ↦ loop_zero (path g t))
  refine ⟨⟨⟨fun z ↦ F z.2 z.1, F.uncurry.continuous.comp continuous_swap⟩, ?_, ?_⟩⟩
  · refine cases rfl (fun g s ↦ ?_)
    exact DFunLike.congr_fun (congrArg loop (H g).eval_zero) s
  refine cases rfl (fun g s ↦ ?_)
  exact DFunLike.congr_fun (congrArg loop (H g).eval_one) s

/-- The image of each generator under a given homomorphism. -/
def images (f : FreeGroup G →* FreeGroup H) (g : G) : Path (vertex H) (vertex H) :=
  realize generator (f (.of g))

/-- Realize a free group homomorphism as a map between bouquets. -/
abbrev induce (f : FreeGroup G →* FreeGroup H) := send (images f)

theorem mapped_word (f : FreeGroup G →* FreeGroup H) (v : FreeGroup G) :
    ((realize generator v).map (induce f).continuous).Homotopic (realize generator (f v)) := by
  have h : (fun g ↦ (generator g).map (induce f).continuous) = images f :=
    funext (send_generator _)
  have he : (realize generator v).map (induce f).continuous = realize (images f) v :=
    (realize_map _ _ _).trans (congrArg (fun a ↦ realize a v) h)
  have hc : read (images f) = (read generator).comp f := by
    apply FreeGroup.ext_hom
    intro g
    rw [read_of, images, element_realize, MonoidHom.comp_apply]
  have hh : (realize (images f) v).Homotopic (realize generator (f v)) := by
    rw [← element_eq, element_realize, element_realize, hc, MonoidHom.comp_apply]
  exact he.symm ▸ hh

theorem mapped_attachment (f : FreeGroup G →* FreeGroup H) (v : FreeGroup G) :
    ((induce f).comp (attachMap generator v)).Homotopic (attachMap generator (f v)) := by
  rw [attachMap, ← loop_map]
  exact loop_homotopic (mapped_word f v)

theorem induce_comp (f : FreeGroup G →* FreeGroup H) (g : FreeGroup H →* FreeGroup K) :
    ((induce g).comp (induce f)).Homotopic (induce (g.comp f)) := by
  rw [induce, induce, postcomp]
  exact homotopic (a := fun i ↦ (images f i).map (induce g).continuous)
    (b := images (g.comp f)) fun i ↦ mapped_word g (f (.of i))

theorem induce_id (G : Type*) :
    (induce (MonoidHom.id (FreeGroup G))).Homotopic (.id _) := by
  rw [← send_id G]
  exact homotopic fun i ↦ realize_of generator i

/-- A free-group isomorphism gives a homotopy equivalence of the bouquets. -/
def inducedEquivalence (e : FreeGroup G ≃* FreeGroup H) : Bouquet G ≃ₕ Bouquet H where
  toFun := induce e.toMonoidHom
  invFun := induce e.symm.toMonoidHom
  left_inv := by
    refine (induce_comp _ _).trans ?_
    have he : e.symm.toMonoidHom.comp e.toMonoidHom = MonoidHom.id _ :=
      MonoidHom.ext e.symm_apply_apply
    rw [he]
    exact induce_id _
  right_inv := by
    refine (induce_comp _ _).trans ?_
    have he : e.toMonoidHom.comp e.symm.toMonoidHom = MonoidHom.id _ :=
      MonoidHom.ext e.apply_symm_apply
    rw [he]
    exact induce_id _

end Bouquet

variable {G H J : Type*}

/-- Every change of free basis, including a Nielsen move, preserves
the homotopy type of the ordinary presentation complex. -/
theorem nielsen (e : FreeGroup G ≃* FreeGroup H) (r : J → FreeGroup G) :
    Nonempty (Complex r ≃ₕ Complex (e ∘ r)) :=
  ConeFamily.base_equivalence _ (Bouquet.inducedEquivalence e)
    (fun j ↦ Bouquet.mapped_attachment e.toMonoidHom (r j))

/-- Change the free basis and match the two indexed lists of
relators up to conjugacy, reordering and sign. -/
theorem nielsen_conj {K : Type*} (e : FreeGroup G ≃* FreeGroup H)
    (r : J → FreeGroup G) (s : K → FreeGroup H) (u : J ≃ K)
    (h : ∀ j, ∃ g : FreeGroup H, ∃ i : Bool,
      e (r j) = g * (if i then (s (u j))⁻¹ else s (u j)) * g⁻¹) :
    Nonempty (Complex r ≃ₕ Complex s) := by
  obtain ⟨f⟩ := nielsen e r
  obtain ⟨d⟩ := reorient Bouquet.generator (e ∘ r) (s := s ∘ u) h
  exact ⟨f.trans (d.trans (relabel s u).toHomotopyEquiv)⟩

end TopologyByExample.PresentationMoves
