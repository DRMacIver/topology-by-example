/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.QcqsDiagram
import TopologyByExample.Theorems.Condensed.FilteredCover
import TopologyByExample.Theorems.Condensed.CompactRepresentables
import Mathlib.CategoryTheory.Sites.RegularEpi
import Mathlib.CategoryTheory.EffectiveEpi.Coproduct

/-!
# Ordinary colimits of qcqs subobjects

Two pieces need no common upper bound for descent. Each section of their
intersection lies in a common lower bound, the image of its representing map.
Thus a small jointly epimorphic family of pieces suffices for the colimit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits Opposite

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : CondensedSet.{u}} {ι : Type (u + 1)}

/-- In condensed sets, jointly epimorphic families are effective. -/
theorem JointlyEpi.effective {Y : ι → CondensedSet.{u}} {f : ∀ i, Y i ⟶ X}
    (h : JointlyEpi f) : EffectiveEpiFamily Y f := by
  have epiDesc {Z : CondensedSet.{u}} {A : ι → CondensedSet.{u}} {g : ∀ i, A i ⟶ Z}
      (hg : JointlyEpi g) : Epi (Sigma.desc g) := by
    constructor
    intro W a b he
    apply hg
    intro i
    simpa only [Sigma.ι_comp_desc_assoc] using congrArg (Sigma.ι A i ≫ ·) he
  have hi : JointlyEpi (Y := Y) (Sigma.ι Y) := fun _ a b ↦ Sigma.hom_ext a b
  have := epiDesc h
  have : EffectiveEpi (Sigma.desc f) := (isRegularEpi_iff_effectiveEpi _).mp
    (IsRegularEpiCategory.regularEpiOfEpi _)
  have {Z : CondensedSet.{u}} (g : Z ⟶ ∐ Y) :
      Epi (Sigma.desc (fun i ↦ pullback.fst g (Sigma.ι Y i))) :=
    epiDesc (hi.pullback g)
  exact ⟨⟨effectiveEpiFamilyStructOfEffectiveEpiDesc Y f⟩⟩

private theorem comp_ι_eq {R S : QcqsSubobject X} (c : Cocone (qcqsDiagram X))
    {Z : CondensedSet.{u}} (g : Z ⟶ (qcqsDiagram X).obj R) (a : Z ⟶ (qcqsDiagram X).obj S)
    (le : R ≤ S) (h : g ≫ R.val.arrow = a ≫ S.val.arrow) :
    a ≫ c.ι.app S = g ≫ c.ι.app R := by
  let i : R ⟶ S := homOfLE le
  have e : a = g ≫ (qcqsDiagram X).map i := by
    apply (cancel_mono S.val.arrow).mp
    refine h.symm.trans (Eq.trans ?_ (Category.assoc _ _ _).symm)
    exact congrArg (g ≫ ·) ((qcqsCocone X).w i).symm
  rw [e, Category.assoc, c.w]

private theorem agree {Z : CondensedSet.{u}} (c : Cocone (qcqsDiagram X))
    (S T : QcqsSubobject X) (a : Z ⟶ (qcqsDiagram X).obj S) (b : Z ⟶ (qcqsDiagram X).obj T)
    (e : a ≫ S.val.arrow = b ≫ T.val.arrow) :
    a ≫ c.ι.app S = b ≫ c.ι.app T := by
  apply Condensed.hom_ext
  rintro ⟨K⟩
  ext x
  obtain ⟨f, rfl⟩ := (homEquiv K Z).surjective x
  change homEquiv K _ (f ≫ a ≫ c.ι.app S) = homEquiv K _ (f ≫ b ≫ c.ι.app T)
  apply congrArg
  let m := f ≫ a ≫ S.val.arrow
  let A : MonoFactorisation m := ⟨_, S.val.arrow, f ≫ a, Category.assoc _ _ _⟩
  let B : MonoFactorisation m :=
    ⟨_, T.val.arrow, f ≫ b, (Category.assoc _ _ _).trans (congrArg (f ≫ ·) e.symm)⟩
  let R := QcqsSubobject.mk (image.ι m) ((quasicompact_obj K).of_epi (factorThruImage m))
    (S.property.2.of_mono (image.lift A))
  have rs : R ≤ S := Subobject.mk_le_of_comm (image.lift A) (image.lift_fac A)
  have rt : R ≤ T := Subobject.mk_le_of_comm (image.lift B) (image.lift_fac B)
  let g := factorThruImage m ≫ (Subobject.underlyingIso (image.ι m)).inv
  have hg : g ≫ R.val.arrow = m := by
    exact (Category.assoc _ _ _).trans ((congrArg (factorThruImage m ≫ ·)
      (Subobject.underlyingIso_arrow (image.ι m))).trans (image.fac _))
  rw [← Category.assoc, ← Category.assoc]
  exact (comp_ι_eq c g (f ≫ a) rs (hg.trans A.fac.symm)).trans
    (comp_ι_eq c g (f ≫ b) rt (hg.trans B.fac.symm)).symm

/-- Jointly epimorphic qcqs subobjects suffice for the ordinary colimit, with no
directedness hypothesis. -/
noncomputable def isColimitOfQcqsCover (S : ι → QcqsSubobject X)
    (h : JointlyEpi (Y := fun i ↦ (S i).val) (fun i ↦ (S i).val.arrow)) :
    IsColimit (qcqsCocone X) := by
  let Y := fun i ↦ (qcqsDiagram X).obj (S i)
  let f : ∀ i, Y i ⟶ X := fun i ↦ (S i).val.arrow
  have : EffectiveEpiFamily Y f := h.effective
  let d (c : Cocone (qcqsDiagram X)) := EffectiveEpiFamily.desc Y f
    (fun i ↦ c.ι.app (S i)) (fun i j ↦ agree c (S i) (S j))
  have fac (c : Cocone (qcqsDiagram X)) (i : ι) : f i ≫ d c = c.ι.app (S i) :=
    EffectiveEpiFamily.fac _ _ _ _ i
  refine ⟨d, ?_, ?_⟩
  · intro c T
    apply h.pullback T.val.arrow
    intro i
    exact (Category.assoc _ _ _).symm.trans
      ((congrArg (· ≫ d c) pullback.condition).trans ((Category.assoc _ _ _).trans
        ((congrArg (_ ≫ ·) (fac c i)).trans
          (agree c T (S i) _ _ pullback.condition).symm)))
  · intro c m hm
    exact h _ _ fun i ↦ (hm (S i)).trans (fac c i).symm

/-- Whenever all qcqs subobjects jointly detect equality, a family indexed in the universe
of sections already covers the target. Choose one piece for each section which
belongs to at least one piece. -/
theorem exists_qcqs_cover_of_jointly_epi
    (h : ∀ ⦃Z : CondensedSet.{u}⦄ (a b : X ⟶ Z),
      (∀ S : QcqsSubobject X, S.val.arrow ≫ a = S.val.arrow ≫ b) → a = b) :
    ∃ (ι : Type (u + 1)) (S : ι → QcqsSubobject X),
      JointlyEpi (Y := fun i ↦ (S i).val) (fun i ↦ (S i).val.arrow) := by
  let J := {p : Σ K : CompHaus.{u}, obj K ⟶ X //
    ∃ (S : QcqsSubobject X) (a : obj p.1 ⟶ (S.val : CondensedSet.{u})),
      a ≫ S.val.arrow = p.2}
  let S := fun i : J ↦ i.property.choose
  refine ⟨J, S, ?_⟩
  intro Z a b e
  apply h
  intro T
  apply Condensed.hom_ext
  rintro ⟨K⟩
  ext t
  obtain ⟨f, rfl⟩ := (homEquiv K (T.val : CondensedSet.{u})).surjective t
  let i : J := ⟨⟨K, f ≫ T.val.arrow⟩, T, f, rfl⟩
  obtain ⟨g, hg⟩ : ∃ g : obj K ⟶ ((S i).val : CondensedSet.{u}),
      g ≫ (S i).val.arrow = f ≫ T.val.arrow := i.property.choose_spec
  change homEquiv K Z (f ≫ T.val.arrow ≫ a) = homEquiv K Z (f ≫ T.val.arrow ≫ b)
  rw [← Category.assoc, ← Category.assoc, ← hg, Category.assoc, Category.assoc, e i]

/-- The ordinary colimit criterion for the canonical diagram of qcqs pieces. -/
theorem isColimit_qcqsCocone_iff :
    Nonempty (IsColimit (qcqsCocone X)) ↔
      ∃ (ι : Type (u + 1)) (S : ι → QcqsSubobject X),
        JointlyEpi (Y := fun i ↦ (S i).val) (fun i ↦ (S i).val.arrow) :=
  ⟨fun ⟨h⟩ ↦ exists_qcqs_cover_of_jointly_epi (fun _ _ _ e ↦ h.hom_ext e),
    fun ⟨_, S, h⟩ ↦ ⟨isColimitOfQcqsCover S h⟩⟩

/-- Every quasiseparated condensed set is a colimit of its qcqs subobjects. -/
noncomputable def Quasiseparated.isColimitQcqsCocone (hX : Quasiseparated X) :
    IsColimit (qcqsCocone X) := by
  apply Classical.choice
  apply isColimit_qcqsCocone_iff.mpr
  apply exists_qcqs_cover_of_jointly_epi
  intro Z a b e
  apply Condensed.hom_ext
  intro K
  ext x
  obtain ⟨S, s, rfl⟩ := hX.exists_qcqs_section K x
  exact congrArg (fun f ↦ f.hom.app K s) (e S)

/-- The canonical diagram exhibits its target as a filtered colimit precisely
for quasiseparated condensed sets. -/
theorem quasiseparated_iff_filtered_colimit :
    Quasiseparated X ↔ IsFiltered (QcqsSubobject X) ∧ Nonempty (IsColimit (qcqsCocone X)) := by
  refine ⟨fun h ↦ ⟨h.isFiltered_qcqsSubobject, ⟨h.isColimitQcqsCocone⟩⟩, ?_⟩
  rintro ⟨hf, hc⟩
  obtain ⟨ι, S, hs⟩ := isColimit_qcqsCocone_iff.mp hc
  exact quasiseparated_of_filtered_cover S hs

end TopologyByExample.CondensedTopology.Ordinary
