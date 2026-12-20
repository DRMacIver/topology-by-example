/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Natural paths in ordered spaces

In the upper topology a comparable pair determines a canonical arrow of the
fundamental groupoid. Naturality of a family of paths can be checked on these
arrows, by the open-cover induction principle applied to principal upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube.Arrows

open CategoryTheory FinitePoset FinitePoset.EdgePath

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- A comparable pair gives the common class of paths in the lower endpoint's
principal upper set. -/
def up {x y : X} (h : x ≤ y) : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  chartArrow x le_rfl h

theorem up_refl (x : X) : up (le_refl x) = 𝟙 _ := chartArrow_self x le_rfl

theorem up_comp {x y z : X} (h : x ≤ y) (k : y ≤ z) :
    up h ≫ up k = up (h.trans k) := by
  unfold up
  rw [chartArrow_of_le h le_rfl k, chartArrow_comp]

theorem map_up (f : C(X, X)) (hf : Monotone f) {x y : X} (h : x ≤ y) :
    (FundamentalGroupoid.map f).map (up h) = up (hf h) := by
  let p := chartPath x le_rfl h
  have hp : Set.range (p.map f.continuous) ⊆ Set.Ici (f x) := by
    rintro _ ⟨t, rfl⟩
    exact hf (range_chartPath_subset x le_rfl h ⟨t, rfl⟩)
  exact fromPath_eq_chartArrow _ _ hp

private theorem down_square {x y u v : X} (a : u ≤ x) (a' : v ≤ y)
    (hx : x ≤ y) (hu : u ≤ v) :
    up hx ≫ inv (up a') = inv (up a) ≫ up hu := by
  apply (cancel_epi (up a)).mp
  rw [IsIso.hom_inv_id_assoc, ← Category.assoc, up_comp]
  rw [show up (a.trans hx) = up hu ≫ up a' from (up_comp hu a').symm,
    Category.assoc, IsIso.hom_inv_id, Category.comp_id]

/-- The arrow of a zigzag with three edges. -/
def zig {x u v z : X} (a : u ≤ x) (b : u ≤ v) (c : z ≤ v) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk z :=
  inv (up a) ≫ up b ≫ inv (up c)

/-- Increasing every vertex of the zigzag gives a commutative square of paths. -/
theorem zig_square {x u v z x' u' v' z' : X}
    (a : u ≤ x) (b : u ≤ v) (c : z ≤ v)
    (a' : u' ≤ x') (b' : u' ≤ v') (c' : z' ≤ v')
    (hx : x ≤ x') (hu : u ≤ u') (hv : v ≤ v') (hz : z ≤ z') :
    up hx ≫ zig a' b' c' = zig a b c ≫ up hz := by
  unfold zig
  rw [← Category.assoc, down_square a a' hx hu, Category.assoc, ← Category.assoc (up hu),
    up_comp, show up (hu.trans b') = up b ≫ up hv from (up_comp b hv).symm, Category.assoc,
    down_square c c' hv hz, Category.assoc, Category.assoc]

theorem zig_same {x u v z u' v' : X}
    (a : u ≤ x) (b : u ≤ v) (c : z ≤ v)
    (a' : u' ≤ x) (b' : u' ≤ v') (c' : z ≤ v')
    (hu : u ≤ u') (hv : v ≤ v') :
    zig a b c = zig a' b' c' := by
  have h := zig_square a b c a' b' c' le_rfl hu hv le_rfl
  rwa [up_refl, up_refl, Category.id_comp, Category.comp_id, eq_comm] at h

variable (f : C(X, X)) (hf : Monotone f)
    (e : ∀ x : X, FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk (f x))
    (he : ∀ {x y : X} (h : x ≤ y), up h ≫ e y = e x ≫ up (hf h))

include he in
theorem natural {x y : FundamentalGroupoid X} (p : x ⟶ y) :
    p ≫ e y.as = e x.as ≫ (FundamentalGroupoid.map f).map p := by
  let F := FundamentalGroupoid.map f
  refine fundamentalGroupoid_openCover_induction (fun a : X ↦ Set.Ici a)
    isOpen_Ici' iUnion_Ici (fun {a b} q ↦ q ≫ e b.as = e a.as ≫ F.map q)
    ?_ ?_ ?_ p
  · intro a
    erw [F.map_id, Category.id_comp, Category.comp_id]
  · intro a b c q r hq hr
    erw [F.map_comp, Category.assoc, hr, ← Category.assoc, hq, Category.assoc]
    rfl
  · intro i a b q hq
    have ha : i ≤ a := hq ⟨0, q.source⟩
    have hb : i ≤ b := hq ⟨1, q.target⟩
    rw [fromPath_eq_chartArrow i q hq]
    change chartArrow i ha hb ≫ e b = e a ≫ F.map (chartArrow i ha hb)
    have fac : chartArrow i ha hb = inv (up ha) ≫ up hb := by
      unfold up
      rw [inv_chartArrow, chartArrow_comp]
    rw [fac, F.map_comp, Functor.map_inv, Category.assoc, he hb]
    apply (cancel_epi (up ha)).mp
    erw [IsIso.hom_inv_id_assoc, ← Category.assoc (up ha), he ha, Category.assoc]
    erw [← map_up f hf ha, IsIso.hom_inv_id_assoc, map_up f hf hb]

/-- Naturality on comparable pairs extends to the entire fundamental groupoid. -/
def comparison (he : ∀ {x y : X} (h : x ≤ y), up h ≫ e y = e x ≫ up (hf h)) :
    𝟭 (FundamentalGroupoid X) ≅ FundamentalGroupoid.map f :=
  NatIso.ofComponents (fun x ↦ (show FundamentalGroupoid.mk x.as ≅
    FundamentalGroupoid.mk (f x.as) from asIso (e x.as))) (fun p ↦ natural f hf e he p)

end TopologyByExample.CWTube.Arrows
