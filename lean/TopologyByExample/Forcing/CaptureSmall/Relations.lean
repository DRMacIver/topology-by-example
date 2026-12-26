/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.LettersFilter
public import TopologyByExample.Forcing.CaptureSmall.Classes

/-!
# Building the comparison tables for a countable alphabet

For an ultrafilter on the natural numbers, collect the equality and
constant tests into the two comparison tables. This uses measurability
of limits and internal choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- The arrays of variables on a countable alphabet. -/
def arrays (S B : ZFSet.{u}) :=
  ZFSet.sep (ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S) B

/-- The definition of the array collection. -/
theorem mem_arrays : f ∈ arrays S B ↔ Array S B f :=
  ZFSet.mem_sep.trans ⟨fun ⟨hf, hi⟩ ↦ ⟨hf, hi⟩, fun h ↦ ⟨h.mem, h.func⟩⟩

/-- The arrays form a set in the model. -/
theorem arrays_mem (hs : Stored V S B) : arrays S B ∈ V := by
  have hv := hs.domain
  have hp := prod_mem hv omega_mem
  exact sep_mem_of_definable (by zfdef) hs.tests

/-- The comparison tables for a countable alphabet. -/
structure Tables (V : Set ZFSet.{u}) [TransitiveModel V] (S B U E P : ZFSet.{u}) : Prop where
  /-- Internal equality table. -/
  eq_mem : E ∈ V
  /-- Internal constant tests. -/
  fix_mem : P ∈ V
  /-- The equality table takes values in the Borel algebra. -/
  eq_graph : ZFSet.IsFunc (ZFSet.prod (arrays S B) (arrays S B)) B E
  /-- The constant table takes values in the Borel algebra. -/
  fix_graph : ZFSet.IsFunc (arrays S B) B P
  /-- A comparison gives the correct answer. -/
  eq : ∀ ⦃f g x y⦄, f ∈ arrays S B → g ∈ arrays S B → x ∈ S → y ∈ S →
    (same E f g x y ↔ Equal U f g x y)
  /-- A constant test gives the correct answer. -/
  fix : ∀ ⦃f x y⦄, f ∈ arrays S B → x ∈ S → y ∈ S → (fixed P f x y ↔ Principal U f x y)

/-- A measurable ultrafilter gives comparison tables. -/
theorem tables (hs : Stored V S B) (a : Algebra S B)
    (hu : U ∈ V) (hu' : CaptureGuides.Ultra V U) (hm : Measurable S B U) :
    ∃ E P, Tables V S B U E P := by
  let A := arrays S B
  have ha : A ∈ V := arrays_mem hs
  have hS := hs.domain
  let R (i d) := ∀ f ∈ A, ∀ g ∈ A, i = ZFSet.pair f g → ∀ x ∈ S, ∀ y ∈ S,
    row d x y ↔ Equal U f g x y
  have hr : Definable2 V R := by
    unfold R row Equal Large atLetter
    zfdef [def_app, app_mem]
  have hex (i) (hi : i ∈ ZFSet.prod A A) : ∃ d ∈ B, R i d := by
    obtain ⟨f, hf, g, hg, rfl⟩ := ZFSet.mem_prod.mp hi
    have he := equal_test a hu' hm (mem_arrays.mp hf) (mem_arrays.mp hg)
    refine ⟨_, he.test, fun f' _ g' _ he x hx y hy ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact row_code a.toDomain hx hy
  obtain ⟨E, he, hef, he'⟩ := exists_selector_of_definable (prod_mem ha ha) hs.tests hr hex
  let T (f d) := ∀ x ∈ S, ∀ y ∈ S, row d x y ↔ Principal U f x y
  have ht : Definable2 V T := by
    unfold T row Principal Large atLetter
    zfdef [def_app, app_mem]
  have htx (f) (hf : f ∈ A) : ∃ d ∈ B, T f d := by
    have h := principal_test a hu' hm (mem_arrays.mp hf)
    exact ⟨_, h.test, fun _ hx _ hy ↦ row_code a.toDomain hx hy⟩
  obtain ⟨P, hp, hpf, hp'⟩ := exists_selector_of_definable ha hs.tests ht htx
  exact ⟨E, P, he, hp, hef, hpf,
    fun _ _ _ _ hf hg hx hy ↦ he' _ (ZFSet.pair_mem_prod.mpr ⟨hf, hg⟩) _ hf _ hg rfl _ hx _ hy,
    fun _ _ _ hf hx hy ↦ hp' _ hf _ hx _ hy⟩

end Germ


namespace Germ

open Filter

variable {U E P : ZFSet.{u}}

/-- Equality and principal tests from a model ultrafilter obey the class laws. -/
theorem Tables.classes (h : Tables V S B U E P) (hs : Stored V S B)
    (hu : CaptureGuides.Ultra V U) : Classes V S B (arrays S B) E P where
  arrays := arrays_mem hs
  comparisons := h.eq_mem
  constants := h.fix_mem
  test _ _ hf hg := apply_mem_codomain h.eq_graph (ZFSet.pair_mem_prod.mpr ⟨hf, hg⟩)
  test_const _ hf := apply_mem_codomain h.fix_graph hf
  refl _ _ hf hx := (h.eq hf hf hx hx).mpr ⟨_, hu.top, fun _ _ ↦ rfl⟩
  symm _ _ _ _ hf hg hx hy p := (h.eq hg hf hy hx).mpr
    (Eventually.mono (f := letters hu) ((h.eq hf hg hx hy).mp p) fun _ he ↦ he.symm)
  trans _ _ _ _ _ _ hf hg hh hx hy hz p q := (h.eq hf hh hx hz).mpr
    (Eventually.mono (Eventually.and (f := letters hu)
      ((h.eq hf hg hx hy).mp p) ((h.eq hg hh hy hz).mp q)) fun _ he ↦ he.1.trans he.2)
  unique _ _ _ _ hf hx hy hz p q := by
    obtain ⟨_, hp, hq⟩ := (Eventually.and (f := letters hu)
      ((h.fix hf hx hy).mp p) ((h.fix hf hx hz).mp q)).exists
    exact hp.symm.trans hq
  stable _ _ _ _ _ hf hg hx hy hz p q := (h.fix hg hy hz).mpr
    (Eventually.mono (Eventually.and (f := letters hu)
      ((h.eq hf hg hx hy).mp p) ((h.fix hf hx hz).mp q)) fun _ he ↦ he.1.symm.trans he.2)
  agrees _ _ _ _ _ hf hg hx hy hz p q := (h.eq hf hg hx hy).mpr
    (Eventually.mono (Eventually.and (f := letters hu)
      ((h.fix hf hx hz).mp p) ((h.fix hg hy hz).mp q)) fun _ he ↦ he.1.trans he.2.symm)

end Germ

end TopologyByExample.Forcing.CaptureSmall
