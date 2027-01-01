/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Sites.Subsheaf
public import Mathlib.Topology.Category.CompHaus.EffectiveEpi
public import TopologyByExample.Theorems.CompactTests.IntervalCompactologies
public import TopologyByExample.Theorems.Condensed.Comparison

/-!
# Condensed sets from compactologies on the interval

Admissible probes form a subsheaf of the ordinary condensed interval. A finite jointly
surjective family detects admissibility because a finite union of stages is a stage.
Every compactology gives all points, and the family of all compact subsets gives all probes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set CategoryTheory Opposite unitInterval

namespace TopologyByExample.CondensedTopology.Interval.Compactology

variable (F : Compactology)

/-- Admissible probes form a subfunctor of the ordinary condensed interval. -/
def probes : Subfunctor (Ordinary.obj I).obj where
  obj K := {s | F.Admissible ((Ordinary.sectionEquiv I K.unop).symm s)}
  map := by
    rintro K L i s ⟨hf, A, hA, hs⟩
    exact ⟨hf.comp i.unop.hom.hom.continuous, A, hA, fun _ ⟨x, hx⟩ ↦ hs ⟨i.unop x, hx⟩⟩

/-- The admissible probes satisfy descent for the coherent topology. -/
theorem isSheaf_probes : Presheaf.IsSheaf (coherentTopology CompHaus) F.probes.toFunctor := by
  rw [isSheaf_iff_isSheaf_of_type, F.probes.isSheaf_iff
    ((isSheaf_iff_isSheaf_of_type _ _).mp (Ordinary.obj I).property)]
  intro K s h
  obtain ⟨α, hα, Y, π, he, hπ⟩ :=
    (coherentTopology.mem_sieves_iff_hasEffectiveEpiFamily _).mp h
  have hsurj := ((CompHaus.effectiveEpiFamily_tfae Y π).out 1 3).mp he
  let f := (Ordinary.sectionEquiv I K.unop).symm s
  let A := fun a ↦ range (fun x : Y a ↦ f (π a x))
  have hA : ∀ a, A a ∈ F.stages := fun a ↦
    (F.admissible_iff (f := fun x : Y a ↦ f (π a x)) |>.mp (hπ a)).2
  let := Fintype.ofFinite α
  refine ⟨f.continuous, _, F.biUnion_mem (s := Finset.univ) (A := A) (fun i _ ↦ hA i), ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨a, y, rfl⟩ := hsurj x
  exact mem_iUnion₂.mpr ⟨a, Finset.mem_univ _, y, rfl⟩

/-- The ordinary condensed set associated to an interval compactology. -/
def condensed : CondensedSet.{0} := ⟨F.probes.toFunctor, F.isSheaf_probes⟩

/-- Forgetting admissibility embeds the condensed set in the ordinary condensed interval. -/
def inclusion : F.condensed ⟶ Ordinary.obj I := ⟨F.probes.ι⟩

/-- The inclusion is monic. -/
instance : Mono F.inclusion :=
  (sheafToPresheaf _ _).mono_of_mono_map (inferInstanceAs (Mono F.probes.ι))

/-- Sections over a compact Hausdorff space are exactly its admissible probes. -/
def sectionEquiv (K : CompHaus.{0}) :
    {f : K → I // F.Admissible f} ≃ F.condensed.obj.obj (op K) where
  toFun f := ⟨Ordinary.sectionEquiv I K ⟨f.val, f.property.1⟩, f.property⟩
  invFun s := ⟨(Ordinary.sectionEquiv I K).symm s.val, s.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- Evaluation on the singleton test recovers the points of the interval. -/
def pointEquiv : I ≃ F.condensed.obj.obj (op (CompHaus.of PUnit.{1})) where
  toFun x := ⟨Ordinary.point x, continuous_const, {x}, F.singleton x,
    fun _ ⟨_, h⟩ ↦ h.symm⟩
  invFun s := (Ordinary.pointEquiv I).symm s.val
  left_inv _ := rfl
  right_inv _ := rfl

/-- The unit evaluates each section pointwise. -/
theorem unit_apply (K : CompHaus.{0}) (s : F.condensed.obj.obj (op K)) (x : K) :
    let f : C(K, condensedSetToTopCat.obj F.condensed) :=
      (CondensedSet.topCatAdjunctionUnit F.condensed).hom.app (op K) s
    f x =
      F.pointEquiv (((F.sectionEquiv K).symm s).val x) :=
  rfl

/-- Restriction of sections acts by precomposition on their underlying functions. -/
theorem sectionEquiv_symm_map {K L : CompHaus.{0}} (i : L ⟶ K)
    (s : F.condensed.obj.obj (op K)) :
    ((F.sectionEquiv L).symm (F.condensed.obj.map i.op s)).val =
      ((F.sectionEquiv K).symm s).val ∘ i :=
  rfl

/-- The inclusion takes a probe to its underlying continuous map. -/
theorem inclusion_sectionEquiv (K : CompHaus.{0}) (f : {f : K → I // F.Admissible f}) :
    F.inclusion.hom.app (op K) (F.sectionEquiv K f) =
      Ordinary.sectionEquiv I K ⟨f.val, f.property.1⟩ :=
  rfl

/-- For the family of all compact subsets every ordinary section is admissible. -/
instance : IsIso allCompacts.inclusion := by
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  intro K
  rw [isIso_iff_bijective]
  refine ⟨fun _ _ h ↦ Subtype.ext h, fun s ↦ ?_⟩
  let f := (Ordinary.sectionEquiv I K).symm s
  exact ⟨⟨s, f.continuous, _, isCompact_range f.continuous, Subset.rfl⟩, rfl⟩

/-- The compactology of all compact subsets yields the ordinary condensed interval. -/
def allCompactsIso : allCompacts.condensed ≅ Ordinary.obj I :=
  asIso allCompacts.inclusion

end TopologyByExample.CondensedTopology.Interval.Compactology
