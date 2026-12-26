/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.EarlierTests

/-!
# Recursion in the restricted preparations

For the next row it suffices to produce an actual set in the extension
by the preparation through that cut. The earlier rows are available as
an internal function. Each of their tests holds in the smaller extension
where that row was chosen.

One table of relations in the original ground produces the required
sequences in all generic extensions. Neither the recursion hypothesis nor
the test has to refer to the table or to names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureIteration

variable {M : CTM.{u}} {D T Z f : ZFSet.{u}} {G : Set ZFSet.{u}}
  {wide : Bool} {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}

/-- A sequence of subsets of the ground label set, satisfying the test at
each cut in the appropriate restricted preparation. -/
structure PreparedSequence (hg : IsGeneric (prep hd wide) G) (ho : D.IsOrdinal)
    (α : Requirement.{u}) (T Z f : ZFSet.{u}) : Prop where
  mem : f ∈ (M.extend _ hg).carrier
  fn : ZFSet.IsFunc D (powersetIn (M.extend _ hg).carrier T) f
  earlier : EarlierTests hg ho α Z f

/-- Readiness only concerns the next object in each smaller preparation.
The test takes that proposed object, fixed parameters, the sequence so far
and the generic filter as a set. -/
def Ready (hd : D ∈ M.carrier) (ho : D.IsOrdinal) (wide : Bool)
    (α : Requirement.{u}) (T Z : ZFSet.{u}) : Prop :=
  ∀ i, ∀ hi : i ∈ D, ∀ G, ∀ hg : IsGeneric (prep (trans hd hi) wide) G, ∀ f,
    PreparedSequence hg (ho.mem hi) α T Z f →
    ∃ y ∈ (M.extend _ hg).carrier, y ⊆ T ∧
      α.test (M.extend _ hg).carrier y Z f (genericSet (prep (trans hd hi) wide) G)

/-- Construct a single ground table, valid for all preparations, by checking
the semantic successor rule in every earlier preparation. -/
theorem Ready.construct (h : Ready hd ho wide α T Z) (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier) :
    ∃ B ∈ M.carrier, ∀ G, ∀ hg : IsGeneric (prep hd wide) G, ∃ f,
      PreparedSequence hg ho α T Z f ∧ ∀ i, ∀ hi : i ∈ D,
        apply f i = (prep (trans hd hi) wide).readRelation
          (prep_project (trans hd hi) G wide) T (apply B i) := by
  let Q := prepFamily hd ho wide
  obtain ⟨B, hb, hB⟩ := Q.construct (α := readTest α) hd ho ht (pair_mem ht hz) (by
    intro i hi B hb hbf hB G hg
    obtain ⟨f, hf, hff, hr⟩ := exists_readings hg ht hb
    have hs := earlierTests_of_through hg (ho.mem hi) (ho.isTransitive _ hi)
      ht hz hb hbf hB hff hr
    obtain ⟨y, hy, hyt, hy'⟩ := h i hi G hg f ⟨hf, hff, hs⟩
    have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    exact ⟨y, hy, hyt, (readTest_iff α (hv (trans hd hi)) (hv ht) (hv hz)
      hf (interprets hg ht hff hr)).mpr hy'⟩)
  obtain ⟨hb, hbf⟩ := (mem_funsIn hd (Q.rows_mem ht)).mp hb
  refine ⟨B, hb, fun G hg ↦ ?_⟩
  obtain ⟨f, hf, hff, hr⟩ := exists_readings hg ht hb
  exact ⟨f, ⟨hf, hff, earlierTests_of_through hg ho (fun _ h ↦ h) ht hz hb hbf hB hff hr⟩, hr⟩

/-- In a particular preparation extension one may omit the underlying ground table. -/
theorem Ready.sequence (h : Ready hd ho wide α T Z) (ht : T ∈ M.carrier) (hz : Z ∈ M.carrier)
    (hg : IsGeneric (prep hd wide) G) :
    ∃ f, PreparedSequence hg ho α T Z f := by
  obtain ⟨_, _, hB⟩ := h.construct ht hz
  obtain ⟨f, hf, _⟩ := hB G hg
  exact ⟨f, hf⟩

end TopologyByExample.Forcing.CapturePatterns
