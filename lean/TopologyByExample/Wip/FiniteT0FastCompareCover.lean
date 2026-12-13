/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastAmalgam
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Comparing unions via the fundamental groups of their pieces

A comparison of two path-connected open covers induces an isomorphism
on fundamental groups when it is an isomorphism on each piece and
surjective on the overlap. The overlap determines the relations, so
surjectivity there suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.AsphericalUnion

open Function Set Wedge.IsOpenWedge

private theorem compare {A B C D E F X Y : Type} [Group A] [Group B] [Group C]
    [Group D] [Group E] [Group F] [Group X] [Group Y]
    (a : C →* A) (b : C →* B) (i : A →* X) (j : B →* X)
    (d : F →* D) (e : F →* E) (k : D →* Y) (l : E →* Y)
    (p : A →* D) (q : B →* E) (r : C →* F) (s : X →* Y)
    (hp : Bijective p) (hq : Bijective q) (hr : Surjective r)
    (ha : ∀ z, p (a z) = d (r z)) (hb : ∀ z, q (b z) = e (r z))
    (hi : ∀ z, s (i z) = k (p z)) (hj : ∀ z, s (j z) = l (q z))
    (hc : ∀ z, i (a z) = j (b z))
    (lift : ∀ (u : D →* X) (v : E →* X), u.comp d = v.comp e →
      ∃ t : Y →* X, t.comp k = u ∧ t.comp l = v)
    (ux : ∀ f g : X →* X, f.comp i = g.comp i → f.comp j = g.comp j → f = g)
    (uy : ∀ f g : Y →* Y, f.comp k = g.comp k → f.comp l = g.comp l → f = g) :
    Bijective s := by
  let P := MulEquiv.ofBijective p hp
  let Q := MulEquiv.ofBijective q hq
  have pp (x : A) : P.symm (p x) = x := P.symm_apply_apply x
  have qq (x : B) : Q.symm (q x) = x := Q.symm_apply_apply x
  obtain ⟨t, ht, ht'⟩ := lift (i.comp P.symm.toMonoidHom) (j.comp Q.symm.toMonoidHom) (by
    apply MonoidHom.ext
    intro w
    obtain ⟨z, rfl⟩ := hr w
    change i (P.symm (d (r z))) = j (Q.symm (e (r z)))
    rw [← ha, ← hb, pp, qq, hc])
  have tk (x : A) : t (k (p x)) = i x :=
    (DFunLike.congr_fun ht (p x)).trans (congrArg i (pp x))
  have tl (x : B) : t (l (q x)) = j x :=
    (DFunLike.congr_fun ht' (q x)).trans (congrArg j (qq x))
  have ts : t.comp s = MonoidHom.id X := by
    apply ux <;> apply MonoidHom.ext <;> intro x <;>
      simp only [MonoidHom.comp_apply, MonoidHom.id_apply, hi, hj, tk, tl]
  have st : s.comp t = MonoidHom.id Y := by
    apply uy <;> apply MonoidHom.ext <;> intro x
    · obtain ⟨y, rfl⟩ := hp.2 x
      exact (congrArg s (tk y)).trans (hi y)
    · obtain ⟨y, rfl⟩ := hq.2 x
      exact (congrArg s (tl y)).trans (hj y)
  exact ⟨LeftInverse.injective (g := t) (fun x ↦ DFunLike.congr_fun ts x),
    RightInverse.surjective (g := t) (fun x ↦ DFunLike.congr_fun st x)⟩

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict a continuous map to the indicated subspaces. -/
@[expose] def onSet (f : C(X, Y)) {A : Set X} {B : Set Y} (h : MapsTo f A B) : C(A, B) :=
  ⟨fun x ↦ ⟨f x, h x.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩

theorem bijective_of_cover [PartialOrder Y] [Topology.IsUpperSet Y]
    {U V : Set X} {D E : Set Y} [PathConnectedSpace U] [PathConnectedSpace V]
    [PathConnectedSpace (U ∩ V : Set X)] [PathConnectedSpace D] [PathConnectedSpace E]
    [PathConnectedSpace (D ∩ E : Set Y)]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hd : IsOpen D) (he : IsOpen E) (ht : D ∪ E = univ)
    (f : C(X, Y)) (p : MapsTo f U D) (q : MapsTo f V E) (x : ↥(U ∩ V))
    (hp : Bijective (FundamentalGroup.map (onSet f p) (submap inter_subset_left x)))
    (hq : Bijective (FundamentalGroup.map (onSet f q) (submap inter_subset_right x)))
    (hr : Surjective (FundamentalGroup.map (onSet f (p.inter_inter q)) x)) :
    Bijective (FundamentalGroup.map f x.val) := by
  let y := onSet f (p.inter_inter q) x
  refine compare (FundamentalGroup.map (submap inter_subset_left) x)
    (FundamentalGroup.map (submap inter_subset_right) x)
    (FundamentalGroup.map (incl U) (submap inter_subset_left x))
    (FundamentalGroup.map (incl V) (submap inter_subset_right x))
    (FundamentalGroup.map (submap inter_subset_left) y)
    (FundamentalGroup.map (submap inter_subset_right) y)
    (FundamentalGroup.map (incl D) (submap inter_subset_left y))
    (FundamentalGroup.map (incl E) (submap inter_subset_right y))
    _ _ _ _ hp hq hr ?_ ?_ ?_ ?_ ?_ (extend_loops hd he ht y)
    (unique_loops hu hv hc x) (unique_loops hd he ht y)
  all_goals
    rintro ⟨z⟩
    refine Quotient.inductionOn z fun γ ↦ ?_
    rfl

assert_standard_axioms bijective_of_cover

end TopologyByExample.AsphericalUnion
