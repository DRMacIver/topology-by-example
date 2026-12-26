/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Projection
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Reading a table of relations in restricted preparations

A ground table assigns one relation to each cut. Interpret each relation
only with conditions supported below that cut. This produces a single
internal function whose restriction to each cut already belongs to the
corresponding preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureIteration CaptureTraces

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool}
  {G : Set ZFSet.{u}} {D E i j p A T B : ZFSet.{u}}

/-- A preparation condition lives on a smaller domain precisely when all
its assignments do. -/
theorem prep_at {hd : D ∈ V} (hp : p ∈ (prep hd wide).P) (he : E ∈ V) :
    p ∈ (prep he wide).P ↔ ∀ t ∈ p, dom t ⊆ E := by
  refine ⟨fun h _ ht ↦ dom_sub he ((mem_prep.mp h).2.1 ht), fun h ↦ ?_⟩
  obtain ⟨hm, hs, hc, ho⟩ := mem_prep.mp hp
  refine mem_prep.mpr ⟨hm, ?_, hc, ho⟩
  intro t ht
  obtain ⟨ht', hs', hf, hc⟩ := (mem_assignments hd).mp (hs ht)
  refine (mem_assignments he).mpr ⟨ht', ?_, hf, hc⟩
  intro z hz
  obtain ⟨k, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
  exact ZFSet.pair_mem_prod.mpr ⟨h _ ht (mem_dom.mpr ⟨_, hz⟩), hx⟩

/-- Nested projections of a preparation filter. -/
theorem prep_project_twice (he : E ∈ V) (hi : i ∈ V) (hs : i ⊆ E) :
    prep_project hi (prep_project he G wide) wide = prep_project hi G wide := by
  ext p
  exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, prep_mono he hs h.1, h.2⟩⟩

/-- Read the row indexed by a cut, ignoring later preparation coordinates. -/
def readAt (A T B i : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ p ∈ A, (∀ t ∈ p, dom t ⊆ i) ∧ ZFSet.pair p x ∈ apply B i) T

/-- The simultaneous reading is first order even when the table is arbitrary. -/
theorem readAt_def (ha : A ∈ V) (ht : T ∈ V) (hb : B ∈ V) :
    Definable2 V fun i y ↦ y = readAt A T B i := by
  have h : Definable2 V fun i y ↦ y ⊆ T ∧ ∀ x ∈ T,
      x ∈ y ↔ ∃ p ∈ A, (∀ t ∈ p, dom t ⊆ i) ∧ ZFSet.pair p x ∈ apply B i := by
    zfdef [apply_def (V := V), apply_internal (V := V)]
  refine h.of_iff fun _ _ ↦ ⟨fun ⟨hs, he⟩ ↦ ?_, fun e ↦ ?_⟩
  · ext x
    rw [readAt, ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨hs h, (he _ (hs h)).mp h⟩, fun h ↦ (he _ h.1).mpr h.2⟩
  rw [e]
  exact ⟨ZFSet.sep_subset, fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩

/-- This is ordinary Boolean relation reading in the projected generic. -/
theorem readAt_eq {hd : D ∈ V} (hg : IsGeneric (prep hd wide) G) (hi : i ∈ V) :
    readAt (genericSet (prep hd wide) G) T B i =
      (prep hi wide).readRelation (prep_project hi G wide) T (apply B i) := by
  ext x
  have hs : prep_project hi G wide ⊆ (prep hi wide).P := fun _ h ↦ h.1
  rw [readAt, ZFSet.mem_sep, ForcingPoset.mem_readRelation hs]
  simp only [mem_genericSet hg.subset]
  exact and_congr_right fun _ ↦ exists_congr fun p ↦
    ⟨fun ⟨hp, h, he⟩ ↦ ⟨⟨(prep_at (hg.subset hp) hi).mpr h, hp⟩, he⟩,
      fun ⟨⟨h, hp⟩, he⟩ ↦ ⟨hp, (prep_at (hg.subset hp) hi).mp h, he⟩⟩

/-- Interpret all rows in a single internal function. -/
theorem exists_readings {hd : D ∈ M.carrier} (hg : IsGeneric (prep hd wide) G)
    (ht : T ∈ M.carrier) (hb : B ∈ M.carrier) :
    ∃ f ∈ (M.extend _ hg).carrier, ZFSet.IsFunc D (powersetIn (M.extend _ hg).carrier T) f ∧
      ∀ i, ∀ hi : i ∈ D, apply f i = (prep (trans hd hi) wide).readRelation
        (prep_project (trans hd hi) G wide) T (apply B i) := by
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have ha : genericSet (prep hd wide) G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have hr := readAt_def ha (hs ht) (hs hb)
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (hs hd) (powersetIn_mem (hs ht)) hr (by
    intro i hi
    have hi' := trans (hs hd) hi
    have hv := apply_mem (hs hb) hi'
    refine ⟨_, (mem_powersetIn (hs ht)).mpr ⟨?_, ZFSet.sep_subset⟩, rfl⟩
    exact sep_mem_of_definable (by zfdef) (hs ht))
  exact ⟨_, hf, hff, fun _ hi ↦ (he _ hi).trans (readAt_eq hg (trans hd hi))⟩

/-- Any initial segment lives in the smaller preparation. -/
theorem readings_earlier {hd : D ∈ M.carrier} {f : ZFSet.{u}}
    (hg : IsGeneric (prep hd wide) G) (ht : T ∈ M.carrier) (hb : B ∈ M.carrier)
    (hf : ZFSet.IsFunc D (powersetIn (M.extend _ hg).carrier T) f)
    (hr : ∀ i, ∀ hi : i ∈ D, apply f i =
      (prep (trans hd hi) wide).readRelation (prep_project (trans hd hi) G wide) T (apply B i))
    (he : E ∈ M.carrier) (ho : E.IsOrdinal) (hs : E ⊆ D) :
    restrict f E ∈ (M.extend _ (prep_project_generic hg he hs)).carrier := by
  obtain ⟨g, hv, hgf, hval⟩ := exists_readings (prep_project_generic hg he hs) ht hb
  suffices restrict f E = g from this.symm ▸ hv
  refine func_ext (restrict_func hf hs) hgf ?_
  intro i hi
  rw [read_restrict hf hs hi, hr _ (hs hi), hval _ hi,
    prep_project_twice he (trans he hi) (ho.isTransitive _ hi)]

end TopologyByExample.Forcing.CapturePatterns
