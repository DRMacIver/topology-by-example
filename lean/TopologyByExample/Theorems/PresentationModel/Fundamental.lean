/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Derivative
public import TopologyByExample.Theorems.PresentationPeaks.Examples
public import TopologyByExample.Theorems.PresentationModel.Labels

/-!
# Fundamental group and asphericity of the presentation model

The edge-path presentation and the original presentation yield isomorphic
groups, even for infinite presentations. In the finite case injectivity
of the Fox boundary suffices for asphericity. A redundant relator excludes
asphericity. These constructions apply directly to integer-coded recipes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel

/-! ## The fundamental group of a presentation model

Use normalized charts to evaluate the edge-path group into any group
satisfying the relator equations. Conversely the universal edge labels
give generator images killing the relators. Their universal properties
give the required isomorphism.
-/

section

open Set Function

open FinitePoset.EdgePath PresentationHomology

namespace Diagram

variable {I J : Type} [DecidableEq I] [DecidableEq J] (D : Diagram I J)
  {G : Type*} [Group G]

open Point

/-- Universal edge labels extended by the identity to all pairs. -/
def universal : D.Point → D.Point → EdgePathGroup D.tree :=
  eps (gen D.tree)

private theorem universal_parent (v : D.Point) (h : v ≠ D.root) (he : D.tree.parent v < v) :
    D.universal (D.tree.parent v) v = 1 := by
  rw [universal, eps_of_lt _ he]
  have h' := gen_edge D.tree v h
  rwa [RootedTree.edge, dite_eq_left he] at h'

private theorem universal_child (v : D.Point) (h : v ≠ D.root) (he : v < D.tree.parent v) :
    D.universal v (D.tree.parent v) = 1 := by
  rw [universal, eps_of_lt _ he]
  have h' := gen_edge D.tree v h
  rwa [RootedTree.edge, dite_eq_right he.not_gt] at h'

theorem chart : Chart D.universal where
  cocycle _ _ _ h g := eps_mul (isCocycle_gen D.tree) h.le g.le
  up u := D.universal_child (low u) (by intro h; cases h) rfl
  across u := D.universal_child (high u) (by intro h; cases h) rfl
  base e := D.universal_parent (edge e) (by intro h; cases h) (.inl rfl)
  back i := D.universal_child (vertex (some i)) (by intro h; cases h) (.inr rfl)
  cone j := D.universal_parent (tip j) (by intro h; cases h) rfl

/-- Generator images in the edge-path presentation. -/
def generators : I → EdgePathGroup D.tree := images D.universal

theorem kills_generators : D.Kills D.generators := D.chart.forced.2

theorem ext_hom (f g : EdgePathGroup D.tree →* G)
    (h : ∀ i, f (D.generators i) = g (D.generators i)) : f = g := by
  have he : images (fun x y ↦ f (D.universal x y)) = images (fun x y ↦ g (D.universal x y)) := by
    funext i
    simpa only [generators, images, map_inv] using h i
  apply PresentedGroup.ext
  rintro ⟨⟨x, y⟩, hxy⟩
  have hf := (D.chart.map f).eq x y hxy
  have hg := (D.chart.map g).eq x y hxy
  rw [he, ← hg] at hf
  rw [universal, eps_of_lt _ hxy] at hf
  exact hf

variable {D}

private theorem Chart.tree_label {L : D.Point → D.Point → G} (h : Chart L)
    (v : D.Point) (hne : v ≠ D.root) :
    L (D.tree.edge v hne).val.1 (D.tree.edge v hne).val.2 = 1 := by
  rcases v with u | u | (_ | i) | e | j
  · simpa only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte] using h.up u
  · simpa only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte] using h.across u
  · exact (hne rfl).elim
  · simpa only [RootedTree.edge, tree, lt_iff, Below, ↓reduceDIte] using h.back i
  · have he : D.tree.parent (edge e) < edge e := .inl rfl
    rw [RootedTree.edge, dite_eq_left he]
    exact h.base e
  · have he : D.tree.parent (tip j) < tip j := rfl
    rw [RootedTree.edge, dite_eq_left he]
    exact h.cone j

/-- Evaluation of the edge-path presentation from a normalized chart. -/
def Chart.eval {L : D.Point → D.Point → G} (h : Chart L) : EdgePathGroup D.tree →* G :=
  PresentedGroup.toGroup (f := fun e : Edge D.Point ↦ L e.val.1 e.val.2) (by
    rintro _ ⟨(⟨⟨x, y, z⟩, hxy, hyz⟩ | ⟨v, hv⟩), rfl⟩
    · simp only [RootedTree.relator, triangleRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [h.cocycle _ _ _ hxy hyz, mul_inv_cancel]
    · rw [RootedTree.relator, FreeGroup.lift_apply_of]
      exact h.tree_label v hv)

theorem Chart.eval_generators {L : D.Point → D.Point → G} (h : Chart L) (i : I) :
    h.eval (D.generators i) = images L i := by
  have he : (vertex (some i) : D.Point) < edge (i, true) := .inr rfl
  rw [generators, images, universal, eps_of_lt _ he, map_inv]
  exact congrArg Inv.inv (PresentedGroup.toGroup.of _)

variable (D) {a : I → G} {r : J → FreeGroup I}

/-- A presentation with the indicated words is also a presentation of the
edge-path group of the model. -/
def edgeEquiv (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (D.word j)) :
    EdgePathGroup D.tree ≃* G := by
  have ha : D.Kills a := by
    intro j
    rw [← h]
    exact p.rel j
  let f := (Chart.label_chart a ha).eval
  have hf (i : I) : f (D.generators i) = a i := by
    unfold f
    rw [Chart.eval_generators, images_label]
  have hk : (FreeGroup.lift a).ker ≤ (FreeGroup.lift D.generators).ker := by
    have he : (FreeGroup.lift a).ker = Subgroup.normalClosure (range r) := by
      ext x
      exact p.exact x
    rw [he]
    apply Subgroup.normalClosure_le_normal
    rintro _ ⟨j, rfl⟩
    change FreeGroup.lift D.generators (r j) = 1
    rw [h]
    exact D.kills_generators j
  let g := (FreeGroup.lift a).liftOfSurjective p.onto ⟨FreeGroup.lift D.generators, hk⟩
  have hg (i : I) : g (a i) = D.generators i := by
    have he : g (FreeGroup.lift a (FreeGroup.of i)) =
        FreeGroup.lift D.generators (FreeGroup.of i) :=
      MonoidHom.liftOfRightInverse_comp_apply _ _ _ _ _
    simpa only [FreeGroup.lift_apply_of] using he
  refine MonoidHom.toMulEquiv f g ?_ ?_
  · apply D.ext_hom
    intro i
    rw [MonoidHom.comp_apply, hf, hg, MonoidHom.id_apply]
  · have e : (f.comp g).comp (FreeGroup.lift a) = FreeGroup.lift a := by
      apply FreeGroup.ext_hom
      intro i
      rw [MonoidHom.comp_apply, MonoidHom.comp_apply, FreeGroup.lift_apply_of, hg, hf]
    ext y
    obtain ⟨x, rfl⟩ := p.onto y
    exact DFunLike.congr_fun e x

/-- The fundamental group of the upper-set model is the group presented
by the original family of words. -/
def fundamentalGroup (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (D.word j)) :
    FundamentalGroup D.Point D.root ≃* G :=
  (fundamentalGroupMulEquiv D.tree).trans (D.edgeEquiv p h)

/-- The canonical specialization on the original alphabet. -/
def presented :
    FundamentalGroup D.Point D.root ≃* PresentedGroup (range fun j ↦ FreeGroup.mk (D.word j)) :=
  D.fundamentalGroup (presents_of _) fun _ ↦ rfl

end Diagram

end

/-! ## Finite presentation models and the asphericity criterion

For this model the Euler characteristic is the numerical value required
by the independent-boundary test. A redundant relator obstructs
asphericity. Integer-coded presentations can be used directly.
-/

section

open Set Function

open PresentationHomology FiniteT0 GroupCert

namespace Diagram

variable {I J G : Type} [Finite I] [Finite J] [Group G]
  (D : Diagram I J) {a : I → G} {r : J → FreeGroup I}

theorem aspherical (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (D.word j))
    (hinj : Injective (boundary ℤ a r)) : AsphericalSpace D.Point := by
  classical
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  apply (p.aspherical_iff_euler (D.fundamentalGroup p h) hinj height).mpr
  rw [euler, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]

theorem not_aspherical (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (D.word j))
    (j : J) (hj : r j ∈ Subgroup.normalClosure (range fun l : {l : J // l ≠ j} ↦ r l)) :
    ¬ AsphericalSpace D.Point := by
  classical
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  refine not_aspherical_of_redundant (D.fundamentalGroup p h) p height ?_ j hj
  rw [euler, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]

end Diagram

open PresentationHomology.Examples PresentationHomology.Peaks FinitePoset.Pi1Cert

/-- The family of nonempty words decoded from a recipe. -/
def recipe (P : Pres) (h : ∀ j, 0 < (words P j).length) :
    Diagram (Fin P.gens) (Fin P.rels.length) := ⟨words P, h⟩

namespace recipe

variable (P : Pres) (h : ∀ j, 0 < (words P j).length)

/-- The fundamental group of a height-two presentation model built from
an integer-coded presentation. -/
def fundamentalGroup :
    FundamentalGroup (recipe P h).Point (recipe P h).root ≃* P.Group :=
  (recipe P h).fundamentalGroup (presents P) fun _ ↦ mk_decode _ _

theorem euler : eulerNumber (recipe P h).Point = 1 - (P.gens : ℤ) + P.rels.length := by
  rw [Diagram.euler, Fintype.card_fin, Fintype.card_fin]

theorem aspherical (hinj : Injective (boundary ℤ (gen P) (rel P))) :
    AsphericalSpace (recipe P h).Point :=
  (recipe P h).aspherical (presents P) (fun _ ↦ mk_decode _ _) hinj

theorem group_coordinates (hv : Verified P) :
    TorsionFreeFundamentalGroupSpace (recipe P h).Point ∧
    ¬ FiniteFundamentalGroupSpace (recipe P h).Point ∧
    ¬ AbelianFundamentalGroupSpace (recipe P h).Point ∧
    ¬ SimplyConnectedSpace (recipe P h).Point :=
  hv.group_coordinates (fundamentalGroup P h)

end recipe

end

end TopologyByExample.PresentationModel
