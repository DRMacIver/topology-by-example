/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.CategoryTheory.Subobject.Basic
public import TopologyByExample.Theorems.Condensed.Interval.Morphisms
import Mathlib.Topology.MetricSpace.Perfect

/-!
# The largest compactologies excluding Cantor injections or paths

The compactologies on the interval are ordered by inclusion of their stages. This is
the order induced by the subobject lattice of the ordinary condensed interval. The family of
countable compact subsets is the largest excluding a Cantor injection. The family of nowhere
dense compact subsets is the largest excluding a nonconstant path.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Set unitInterval

namespace TopologyByExample.CondensedTopology.Interval.Compactology

variable {F G : Compactology}

/-- Enlarging the family of stages preserves admissibility of every probe. -/
theorem admissible_mono (h : F.stages ⊆ G.stages)
    {K : Type*} [TopologicalSpace K] {f : K → I} (hf : F.Admissible f) :
    G.Admissible f := by
  obtain ⟨hc, A, hA, hsub⟩ := hf
  exact ⟨hc, A, h hA, hsub⟩

/-- The interval inclusions reflect and preserve the order on stage families. -/
theorem subobject_le_iff :
    Subobject.mk F.inclusion ≤ Subobject.mk G.inclusion ↔ F.stages ⊆ G.stages := by
  constructor
  · intro h A hA
    have := isCompact_iff_compactSpace.mp (F.compact hA)
    let g := Subobject.ofMkLEMk F.inclusion G.inclusion h
    have hg : pointMap g = id := by
      funext x
      exact congrArg (fun a : F.condensed ⟶ Ordinary.obj I ↦
        (Ordinary.pointEquiv I).symm (a.hom.app _ (F.pointEquiv x))) (Subobject.ofMkLEMk_comp h)
    have hf : F.Admissible (Subtype.val : A → I) :=
      ⟨continuous_subtypeVal, A, hA, by rw [Subtype.range_val]⟩
    have hm := (G.admissible_iff.mp (admissible_of_hom g hf)).2
    rwa [hg, Function.id_comp, Subtype.range_val] at hm
  · intro h
    exact Subobject.mk_le_mk_of_comm (map (F := F) (G := G) id (admissible_mono h)) rfl

/-- An uncountable compact stage contains a copy of Cantor space. -/
theorem not_hasCantor_iff :
    ¬F.HasCantor ↔ F.stages ⊆ countableCompacts.stages := by
  constructor
  · intro h A hA
    refine ⟨F.compact hA, ?_⟩
    by_contra hc
    obtain ⟨f, hr, hf, hi⟩ :=
      (F.compact hA).isClosed.exists_nat_bool_injection_of_not_countable hc
    exact h ⟨f, ⟨hf, A, hA, hr⟩, hi⟩
  · rintro h ⟨f, hf, hi⟩
    exact not_hasCantor_countableCompacts ⟨f, admissible_mono h hf, hi⟩

/-- Compact stages with nonempty interior admit nonconstant paths. -/
theorem not_hasPath_iff :
    ¬F.HasPath ↔ F.stages ⊆ nowhereDenseCompacts.stages := by
  constructor
  · intro h A hA
    refine ⟨F.compact hA, ?_⟩
    rw [IsNowhereDense, (F.compact hA).isClosed.closure_eq]
    by_contra hne
    obtain ⟨x, y, hxy, hsub⟩ := isOpen_interior.exists_Ioo_subset (ne_empty_iff_nonempty.mp hne)
    obtain ⟨a, hxa, hay⟩ := exists_between hxy
    obtain ⟨b, hab, hby⟩ := exists_between hay
    refine h (F.hasPath_iff.mpr ⟨a, b, hab, F.subset hA ?_ isCompact_Icc⟩)
    exact fun _ hz ↦ interior_subset (hsub ⟨hxa.trans_le hz.1, hz.2.trans_lt hby⟩)
  · rintro h ⟨f, hf, hn⟩
    exact not_hasPath_nowhereDenseCompacts ⟨f, admissible_mono h hf, hn⟩

end TopologyByExample.CondensedTopology.Interval.Compactology
