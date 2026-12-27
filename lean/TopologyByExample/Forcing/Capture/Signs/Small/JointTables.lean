/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Limits
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.Capture.Signs.Small.Classes
public import TopologyByExample.Forcing.Capture.Signs.Small.LettersFilter

/-!
# Comparison of germs on arbitrary alphabets

Take variable arrays on the product of the parameter space with the
letter alphabet. To test equality of two germs ask whether their
graphs agree on a filter member. Measurability of the filter gives
one binary test on the two parameters, so internal choice records all
the comparisons in a table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel Capture.Trace CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B L U E Q f g x y z : ZFSet.{u}}

/-- An ordinary filter presenting the specified family of large sets. -/
structure LetterFilter (U L : ZFSet.{u}) where
  /-- Filter of letters. -/
  filter : Filter ZFSet.{u}
  /-- Its members are nonempty. -/
  nonempty : filter.NeBot
  /-- Eventual truth means truth on a member of the given internal family. -/
  large : ∀ R, Large U R ↔ ∀ᶠ z in filter, R z
  /-- Members concentrate on the alphabet. -/
  support : ∀ᶠ z in filter, z ∈ L

attribute [instance] LetterFilter.nonempty

/-- The natural alphabet of an internal ultrafilter. -/
def naturalFilter (hu : CaptureGuides.Ultra V U) : LetterFilter U ZFSet.omega :=
  ⟨letters hu, inferInstance, fun _ ↦ Iff.rfl, natural hu⟩

/-- Arrays of tests with one entry per parameter and letter. -/
def arraysOn (S B L : ZFSet.{u}) :=
  ZFSet.sep (ZFSet.IsFunc (ZFSet.prod S L) S) B

theorem arraysOn_mem (hs : Stored V S B) (hl : L ∈ V) : arraysOn S B L ∈ V := by
  have hS := hs.domain
  have hP := prod_mem hS hl
  exact sep_mem_of_definable (by zfdef) hs.tests

theorem atLetter_mem (hf : f ∈ arraysOn S B L) (hx : x ∈ S) (hz : z ∈ L) :
    atLetter f x z ∈ S :=
  apply_mem_codomain (ZFSet.mem_sep.mp hf).2 (ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩)

theorem row_atLetter (hf : f ∈ arraysOn S B L) (hx : x ∈ S) (hz : z ∈ L) :
    row f (ZFSet.pair x z) y ↔ atLetter f x z = y := by
  have ha := (ZFSet.mem_sep.mp hf).2
  have hb := isFunction_of_isFunc ha
  exact ⟨fun h ↦ apply_eq_of_mem hb h, fun h ↦ h ▸ pair_apply_mem hb
    ((dom_eq_of_isFunc ha).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩)⟩

/-- Two internal graphs record the equality and constant tests. -/
structure TablesOn (V : Set ZFSet.{u}) (S B L U E Q : ZFSet.{u}) : Prop where
  /-- The equality table belongs to the model. -/
  eq_mem : E ∈ V
  /-- The constant table belongs to the model. -/
  fix_mem : Q ∈ V
  /-- Each pair of arrays has a test. -/
  eq_graph : ZFSet.IsFunc (ZFSet.prod (arraysOn S B L) (arraysOn S B L)) B E
  /-- Each array has a test of agreement with each constant. -/
  fix_graph : ZFSet.IsFunc (arraysOn S B L) B Q
  /-- The equality tests compare germs. -/
  eq : ∀ ⦃f g x y⦄, f ∈ arraysOn S B L → g ∈ arraysOn S B L → x ∈ S → y ∈ S →
    (same E f g x y ↔ Equal U f g x y)
  /-- The constant tests detect principal germs. -/
  fix : ∀ ⦃f x y⦄, f ∈ arraysOn S B L → x ∈ S → y ∈ S →
    (fixed Q f x y ↔ Principal U f x y)

/-- An array with a test graph has its entire input alphabet in the domain. -/
theorem array_alphabet (a : Algebra S B) (hf : f ∈ arraysOn S B L) : L ⊆ S := by
  intro z hz
  have hh := (row_atLetter hf a.empty hz).mpr rfl
  simpa only [unpack_pair] using
    (a.projections (a.projections (a.sub (ZFSet.mem_sep.mp hf).1 hh)).1).2

/-- Test equality at a single letter, before taking the filter limit. -/
theorem compare_rows (a : Algebra S B)
    (hf : f ∈ arraysOn S B L) (hg : g ∈ arraysOn S B L) :
    ∃ h ∈ B, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ L,
      row h (ZFSet.pair x y) z ↔ atLetter f x z = atLetter g y z := by
  let R t l := ∃ z ∈ S, row f (ZFSet.pair (unpack t).1 l) z ∧
    row g (ZFSet.pair (unpack t).2 l) z
  have hr : Binary S B R := by
    unfold R
    trace_def a [binary_row a (ZFSet.mem_sep.mp hf).1, binary_row a (ZFSet.mem_sep.mp hg).1]
  refine ⟨_, hr.test, fun x hx y hy z hz ↦ ?_⟩
  refine (row_code (Γ := R) a.toDomain (a.pair hx hy) (array_alphabet a hf hz)).trans ?_
  simp only [R, unpack_pair, row_atLetter hf hx hz, row_atLetter hg hy hz]
  exact ⟨fun ⟨_, _, hx, hy⟩ ↦ hx.trans hy.symm,
    fun h ↦ ⟨_, atLetter_mem hg hy hz, h, rfl⟩⟩

/-- Test a constant value at a single letter. -/
theorem constant_rows (a : Algebra S B) (hf : f ∈ arraysOn S B L) :
    ∃ h ∈ B, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ L, row h (ZFSet.pair x y) z ↔ atLetter f x z = y := by
  let R t l := row f (ZFSet.pair (unpack t).1 l) (unpack t).2
  have hr : Binary S B R := by
    unfold R
    trace_def a [binary_row a (ZFSet.mem_sep.mp hf).1]
  refine ⟨_, hr.test, fun x hx y hy z hz ↦ ?_⟩
  refine (row_code (Γ := R) a.toDomain (a.pair hx hy) (array_alphabet a hf hz)).trans ?_
  simpa only [R, unpack_pair] using row_atLetter (y := y) hf hx hz

namespace LetterFilter

variable (p : LetterFilter U L)

include p

/-- Equality of two array germs is a binary test. -/
theorem equal (a : Algebra S B) (hm : Measurable S B U)
    (hf : f ∈ arraysOn S B L) (hg : g ∈ arraysOn S B L) : Binary S B (Equal U f g) := by
  obtain ⟨h, hh, he⟩ := compare_rows a hf hg
  have ht := hm _ (binary_row a hh)
  refine Read.of_iff a.toDomain (ht.app (.pair (.var 0) (.var 1))) fun ρ hρ ↦ ?_
  simp only [Equal, p.large]
  exact eventually_congr (p.support.mono (he _ (hρ 0) _ (hρ 1)))

/-- Agreement with a constant is a binary test. -/
theorem principal (a : Algebra S B) (hm : Measurable S B U)
    (hf : f ∈ arraysOn S B L) : Binary S B (Principal U f) := by
  obtain ⟨h, hh, he⟩ := constant_rows a hf
  have ht := hm _ (binary_row a hh)
  refine Read.of_iff a.toDomain (ht.app (.pair (.var 0) (.var 1))) fun ρ hρ ↦ ?_
  simp only [Principal, p.large]
  exact eventually_congr (p.support.mono (he _ (hρ 0) _ (hρ 1)))

/-- Assemble both tables by internal choice. -/
theorem tables (hs : Stored V S B) (a : Algebra S B) (hl : L ∈ V) (hu : U ∈ V)
    (hm : Measurable S B U) : ∃ E Q, TablesOn V S B L U E Q := by
  let A := arraysOn S B L
  have ha : A ∈ V := arraysOn_mem hs hl
  have hS := hs.domain
  let R (i d) := ∀ f ∈ A, ∀ g ∈ A, i = ZFSet.pair f g → ∀ x ∈ S, ∀ y ∈ S,
    row d x y ↔ Equal U f g x y
  have hr : Definable2 V R := by
    unfold R row Equal Large atLetter
    zfdef [def_app, app_mem]
  have hex (i) (hi : i ∈ ZFSet.prod A A) : ∃ d ∈ B, R i d := by
    obtain ⟨f, hf, g, hg, rfl⟩ := ZFSet.mem_prod.mp hi
    refine ⟨_, (p.equal a hm hf hg).test, fun _ _ _ _ he _ hx _ hy ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact row_code a.toDomain hx hy
  obtain ⟨E, he, hef, he'⟩ := exists_selector_of_definable (prod_mem ha ha) hs.tests hr hex
  let T (f d) := ∀ x ∈ S, ∀ y ∈ S, row d x y ↔ Principal U f x y
  have ht : Definable2 V T := by
    unfold T row Principal Large atLetter
    zfdef [def_app, app_mem]
  have htx (f) (hf : f ∈ A) : ∃ d ∈ B, T f d :=
    ⟨_, (p.principal a hm hf).test, fun _ hx _ hy ↦ row_code a.toDomain hx hy⟩
  obtain ⟨Q, hq, hqf, hq'⟩ := exists_selector_of_definable ha hs.tests ht htx
  exact ⟨E, Q, he, hq, hef, hqf,
    fun _ _ _ _ hf hg hx hy ↦ he' _ (ZFSet.pair_mem_prod.mpr ⟨hf, hg⟩) _ hf _ hg rfl _ hx _ hy,
    fun _ _ _ hf hx hy ↦ hq' _ hf _ hx _ hy⟩

end LetterFilter

namespace TablesOn

variable (h : TablesOn V S B L U E Q) (p : LetterFilter U L)

include h p

omit [TransitiveModel V] in
theorem same_iff (hf : f ∈ arraysOn S B L) (hg : g ∈ arraysOn S B L) (hx : x ∈ S)
    (hy : y ∈ S) : same E f g x y ↔ ∀ᶠ l in p.filter, atLetter f x l = atLetter g y l :=
  (h.eq hf hg hx hy).trans (p.large _)

omit [TransitiveModel V] in
theorem fixed_iff (hf : f ∈ arraysOn S B L) (hx : x ∈ S) (hy : y ∈ S) :
    fixed Q f x y ↔ ∀ᶠ l in p.filter, atLetter f x l = y :=
  (h.fix hf hx hy).trans (p.large _)

/-- Equality and constant tests obey the laws required for a labelling catalogue. -/
theorem classes (hs : Stored V S B) (hl : L ∈ V) :
    Classes V S B (arraysOn S B L) E Q where
  arrays := arraysOn_mem hs hl
  comparisons := h.eq_mem
  constants := h.fix_mem
  test _ _ hf hg := apply_mem_codomain h.eq_graph (ZFSet.pair_mem_prod.mpr ⟨hf, hg⟩)
  test_const _ hf := apply_mem_codomain h.fix_graph hf
  refl _ _ hf hx := (h.same_iff p hf hf hx hx).mpr (.of_forall fun _ ↦ rfl)
  symm _ _ _ _ hf hg hx hy r := (h.same_iff p hg hf hy hx).mpr
    (((h.same_iff p hf hg hx hy).mp r).mono fun _ he ↦ he.symm)
  trans _ _ _ _ _ _ hf hg hh hx hy hz r s := (h.same_iff p hf hh hx hz).mpr
    ((((h.same_iff p hf hg hx hy).mp r).and ((h.same_iff p hg hh hy hz).mp s)).mono
      fun _ he ↦ he.1.trans he.2)
  unique _ _ _ _ hf hx hy hz r s := by
    obtain ⟨_, hr, hs⟩ := (((h.fixed_iff p hf hx hy).mp r).and
      ((h.fixed_iff p hf hx hz).mp s)).exists
    exact hr.symm.trans hs
  stable _ _ _ _ _ hf hg hx hy hz r s := (h.fixed_iff p hg hy hz).mpr
    ((((h.same_iff p hf hg hx hy).mp r).and ((h.fixed_iff p hf hx hz).mp s)).mono
      fun _ he ↦ he.1.symm.trans he.2)
  agrees _ _ _ _ _ hf hg hx hy hz r s := (h.same_iff p hf hg hx hy).mpr
    ((((h.fixed_iff p hf hx hz).mp r).and ((h.fixed_iff p hg hy hz).mp s)).mono
      fun _ he ↦ he.1.trans he.2.symm)

end TablesOn

end TopologyByExample.Forcing.CaptureSmall.Germ
