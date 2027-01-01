/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Interval.Sheaf
public import TopologyByExample.Theorems.Condensed.QcqsSubobjects
public import TopologyByExample.Theorems.Condensed.QuasiseparatedSpaces
public import TopologyByExample.Theorems.Condensed.FiniteCovers
public import TopologyByExample.Theorems.Condensed.LocalLifting
import Mathlib.Condensed.EffectiveEpi
import TopologyByExample.Theorems.Condensed.Monomorphisms

/-!
# Recovering interval stages as compact subobjects

Each admissible compact subset represents a quasicompact quasiseparated subobject of
the condensed interval. Conversely a compact Hausdorff cover of any such subobject
gives an admissible probe, whose image represents that subobject. This identifies
the poset of these subobjects with the original family of stages.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite Set unitInterval

namespace TopologyByExample.CondensedTopology

namespace Ordinary

universe u

/-- Surjections from compact Hausdorff spaces to Hausdorff spaces induce epimorphisms.
Pulling back along an arbitrary test gives a compact Hausdorff surjection onto that test. -/
theorem epi_map_of_surjective {K X : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [TopologicalSpace X] [T2Space X] (q : C(K, X)) (hq : Function.Surjective q) :
    Epi (map q) := by
  apply (epi_map_iff q).mpr
  intro S h
  let A : Set (S × K) := {p | q p.2 = h p.1}
  have hA : IsClosed A :=
    isClosed_eq (q.continuous.comp continuous_snd) (h.continuous.comp continuous_fst)
  have := isCompact_iff_compactSpace.mp hA.isCompact
  refine ⟨CompHaus.of A, ContinuousMap.fst.restrict A, ContinuousMap.snd.restrict A,
    fun s ↦ ?_, fun p ↦ p.property⟩
  obtain ⟨k, hk⟩ := hq (h s)
  exact ⟨⟨(s, k), hk⟩, rfl⟩

private theorem mk_eq_of_common_cover {X Y K : CondensedSet.{u}} {S : Subobject X}
    (m : Y ⟶ X) [Mono m] (e : K ⟶ (S : CondensedSet.{u})) [Epi e]
    (q : K ⟶ Y) [Epi q] (h : e ≫ S.arrow = q ≫ m) :
    Subobject.mk m = S := by
  have := strongEpi_of_epi q
  have sq : CommSq e q S.arrow m := ⟨h⟩
  have := mono_of_mono_fac sq.fac_right
  have := epi_of_epi_fac sq.fac_left
  have := isIso_of_mono_of_epi sq.lift
  exact Subobject.mk_eq_of_comm m (asIso sq.lift) sq.fac_right

end Ordinary

namespace Interval.Compactology

variable (F : Compactology)

/-- The representable subobject supplied by an admissible stage. -/
def stageArrow (A : F.stages) : Ordinary.obj A.val ⟶ F.condensed where
  hom := {
    app K := ↾fun s ↦
      let f := (Ordinary.sectionEquiv A.val K.unop).symm s
      F.sectionEquiv K.unop ⟨Subtype.val ∘ f, continuous_subtypeVal.comp f.continuous,
        A.val, A.property, fun _ ⟨x, hx⟩ ↦ hx ▸ (f x).property⟩
    naturality _ _ _ := rfl }

/-- The composite with the ordinary interval is the inclusion of the subspace. -/
theorem stageArrow_inclusion (A : F.stages) :
    F.stageArrow A ≫ F.inclusion =
      Ordinary.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(A.val, I)) :=
  rfl

/-- Stage inclusions are monomorphisms. -/
instance (A : F.stages) : Mono (F.stageArrow A) := by
  have := (Ordinary.mono_map_iff
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(A.val, I))).mpr Subtype.val_injective
  exact mono_of_mono_fac (F.stageArrow_inclusion A)

/-- The quasicompact quasiseparated subobject represented by a stage. -/
def stageSubobject (A : F.stages) : Ordinary.QcqsSubobject F.condensed :=
  have := isCompact_iff_compactSpace.mp (F.compact A.property)
  Ordinary.QcqsSubobject.mk (F.stageArrow A)
    (Ordinary.quasicompact_obj A.val) (Ordinary.quasiseparated_obj A.val)

/-- Containment of the represented subobjects is containment of stages. -/
theorem stageSubobject_le_iff (A B : F.stages) :
    F.stageSubobject A ≤ F.stageSubobject B ↔ A ≤ B := by
  change Subobject.mk (F.stageArrow A) ≤ Subobject.mk (F.stageArrow B) ↔ A.val ⊆ B.val
  constructor
  · intro h x hx
    let g := Subobject.ofMkLEMk (F.stageArrow A) (F.stageArrow B) h
    let p := Ordinary.point (⟨x, hx⟩ : A.val)
    let b := (Ordinary.pointEquiv B.val).symm (g.hom.app _ p)
    have hb : b.val = x := congrArg (fun a : Ordinary.obj A.val ⟶ F.condensed ↦
      F.pointEquiv.symm (a.hom.app _ p)) (Subobject.ofMkLEMk_comp h)
    exact hb ▸ b.property
  · intro h
    exact Subobject.mk_le_mk_of_comm
      (Ordinary.map (⟨Set.inclusion h, continuous_inclusion h⟩ : C(A.val, B.val))) rfl

/-- Every quasicompact quasiseparated subobject is represented by an admissible stage. -/
theorem stageSubobject_surjective : Function.Surjective F.stageSubobject := by
  intro S
  obtain ⟨K, e, he⟩ := S.property.1.exists_epi
  let s := Ordinary.homEquiv K F.condensed (e ≫ S.val.arrow)
  let f := (F.sectionEquiv K).symm s
  let A : F.stages := ⟨range f.val, (F.admissible_iff.mp f.property).2⟩
  let q : C(K, A.val) := ⟨Set.rangeFactorization f.val, f.property.1.subtype_mk _⟩
  have := Ordinary.epi_map_of_surjective q Set.rangeFactorization_surjective
  refine ⟨A, Subtype.ext (Ordinary.mk_eq_of_common_cover (F.stageArrow A) e (Ordinary.map q) ?_)⟩
  exact (Ordinary.homEquiv K F.condensed).injective rfl

/-- The poset of stages is the poset of quasicompact quasiseparated subobjects. -/
def stagesOrderIso : F.stages ≃o Ordinary.QcqsSubobject F.condensed :=
  OrderIso.ofBijective F.stageSubobject
    ⟨fun A B h ↦ le_antisymm ((F.stageSubobject_le_iff A B).mp h.le)
      ((F.stageSubobject_le_iff B A).mp h.ge), F.stageSubobject_surjective⟩
    F.stageSubobject_le_iff

end Interval.Compactology

end TopologyByExample.CondensedTopology
