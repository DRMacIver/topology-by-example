/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Extend
public import Mathlib.CategoryTheory.SingleObj
import TopologyByExample.Slices.FiniteT0.BundlePart05
import Mathlib.Tactic.TypeStar

/-!
# Group-valued Seifert–van Kampen on an arbitrary open cover

Group-valued functors on the fundamental groupoids of the members of an
open cover extend uniquely if they agree on the overlaps. The members
and intersections can have any number of path components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Set

namespace TopologyByExample.VanKampen

variable {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X}

/-- The label assigned to a path by a groupoid representation. -/
def label (F : FundamentalGroupoid X ⥤ SingleObj G) {x y : X} (p : Path x y) : G :=
  F.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p))

/-- The representation obtained by extending a local transport to all paths. -/
def Transport.holonomy (T : Transport U G) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) : FundamentalGroupoid X ⥤ SingleObj G where
  obj _ := SingleObj.star _
  map {x y} p := Quotient.lift (T.value ho hc (x := x.as) (y := y.as))
    (T.value_homotopic ho hc) p
  map_id x := T.value_refl ho hc x.as
  map_comp p q := by
    induction p using Path.Homotopic.Quotient.ind with | mk p =>
    induction q using Path.Homotopic.Quotient.ind with | mk q =>
    exact T.value_trans ho hc p q

/-- Agreement on the paths of all pairwise intersections. -/
def Compatible (U : ι → Set X) (F : ∀ i, FundamentalGroupoid (U i) ⥤ SingleObj G) : Prop :=
  ∀ i j {x y : X} (p : Path x y) (hi : range p ⊆ U i) (hj : range p ⊆ U j),
    label (F i) (liftPath p hi) = label (F j) (liftPath p hj)

variable {F : ∀ i, FundamentalGroupoid (U i) ⥤ SingleObj G}

private theorem label_trans (A : FundamentalGroupoid X ⥤ SingleObj G) {x y z : X}
    (p : Path x y) (q : Path y z) : label A (p.trans q) = label A q * label A p :=
  A.map_comp (FundamentalGroupoid.fromPath (.mk p)) (FundamentalGroupoid.fromPath (.mk q))

private theorem liftPath_trans {x y z : X} (p : Path x y) (q : Path y z) {S : Set X}
    (hp : range p ⊆ S) (hq : range q ⊆ S) (h : range (p.trans q) ⊆ S) :
    liftPath (p.trans q) h = (liftPath p hp).trans (liftPath q hq) := by
  apply Path.ext
  funext t
  apply Subtype.ext
  exact congrArg (fun w ↦ w t) (Path.map_trans (liftPath p hp) (liftPath q hq)
    continuous_subtypeVal).symm

private theorem exists_transport (h : Compatible U F) :
    ∃ T : Transport U G, ∀ i {x y : X} (p : Path x y) (hi : range p ⊆ U i),
      T.run p = label (F i) (liftPath p hi) := by
  classical
  let run {x y : X} (p : Path x y) : G :=
    if hp : ∃ i, range p ⊆ U i then label (F hp.choose) (liftPath p hp.choose_spec) else 1
  have he (i : ι) {x y : X} (p : Path x y) (hi : range p ⊆ U i) :
      run p = label (F i) (liftPath p hi) := by
    have hp : ∃ i, range p ⊆ U i := ⟨i, hi⟩
    unfold run
    rw [dite_eq_left hp]
    exact h _ _ _ _ _
  refine ⟨⟨run, ?_, ?_⟩, he⟩
  · intro i x y z p q hp hq
    have ht : range (p.trans q) ⊆ U i := by rw [Path.trans_range]; exact union_subset hp hq
    rw [he i _ ht, he i _ hq, he i _ hp, liftPath_trans p q hp hq ht, label_trans]
  · intro i x y p q e
    have hm (r : Path x y) : range (r.map continuous_subtypeVal) ⊆ U i :=
      range_subset_iff.mpr fun t ↦ (r t).property
    rw [he i _ (hm p), he i _ (hm q)]
    change label (F i) p = label (F i) q
    unfold label
    rw [Path.Homotopic.Quotient.eq.mpr e]

/-- **Group-valued Seifert–van Kampen.** Compatible local representations on an
arbitrary open cover give a unique representation on the whole groupoid. -/
theorem glue (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) (h : Compatible U F) :
    ∃! A : FundamentalGroupoid X ⥤ SingleObj G,
      ∀ i {x y : U i} (p : Path x y), label A (p.map continuous_subtypeVal) = label (F i) p := by
  obtain ⟨T, he⟩ := exists_transport h
  refine ⟨T.holonomy ho hc, ?_, ?_⟩
  · intro i x y p
    have hp : range (p.map continuous_subtypeVal) ⊆ U i :=
      range_subset_iff.mpr fun t ↦ (p t).property
    exact (T.value_eq ho hc i _ hp).trans (he i _ hp)
  · intro B hB
    apply FinitePoset.fundamentalGroupoid_functor_ext_of_openCover U ho
      (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x))
    intro i x y p hp
    exact (hB i (liftPath p hp)).trans ((T.value_eq ho hc i _ hp).trans (he i _ hp)).symm

end TopologyByExample.VanKampen
