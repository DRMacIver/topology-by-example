/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.FilteredSubobjects
import TopologyByExample.Theorems.Condensed.CompactRepresentables

/-!
# The diagram of qcqs subobjects

The image of each test map is quasicompact, and quasiseparatedness passes to it from
the target. Thus every section of a quasiseparated condensed set lies in a qcqs subobject.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable (X : CondensedSet.{u})

/-- The diagram of qcqs subobjects and their inclusions. -/
@[expose] noncomputable def qcqsDiagram : QcqsSubobject X ⥤ CondensedSet.{u} where
  obj S := S.val
  map {S T} i := Subobject.ofLE S.val T.val (leOfHom i)
  map_id _ := Subobject.ofLE_refl _
  map_comp _ _ := (Subobject.ofLE_comp_ofLE _ _ _ _ _).symm

/-- The inclusions of the qcqs subobjects into the ambient condensed set. -/
@[expose] noncomputable def qcqsCocone : Cocone (qcqsDiagram X) where
  pt := X
  ι :=
    { app := fun S ↦ S.val.arrow
      naturality := by
        intro S T i
        exact (Subobject.ofLE_arrow (X := S.val) (Y := T.val) (leOfHom i)).trans
          (Category.comp_id _).symm }

variable {X}

/-- Every section of a quasiseparated condensed set is carried by a qcqs subobject. -/
theorem Quasiseparated.exists_qcqs_section (hX : Quasiseparated X)
    (K : CompHaus.{u}ᵒᵖ) (x : X.obj.obj K) :
    ∃ (S : QcqsSubobject X) (s : ((qcqsDiagram X).obj S).obj.obj K),
      S.val.arrow.hom.app K s = x := by
  obtain ⟨K⟩ := K
  obtain ⟨f, rfl⟩ := (homEquiv K X).surjective x
  let m := image.ι f
  let T := QcqsSubobject.mk m ((quasicompact_obj K).of_epi (factorThruImage f)) (hX.of_mono m)
  refine ⟨T, homEquiv K _ (factorThruImage f ≫ (Subobject.underlyingIso m).inv), ?_⟩
  change homEquiv K X ((factorThruImage f ≫ (Subobject.underlyingIso m).inv) ≫
    (Subobject.mk m).arrow) = _
  rw [Category.assoc, Subobject.underlyingIso_arrow]
  exact congrArg (homEquiv K X) (image.fac f)

end TopologyByExample.CondensedTopology.Ordinary
