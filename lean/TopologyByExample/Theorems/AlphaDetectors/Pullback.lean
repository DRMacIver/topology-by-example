/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Resolution

/-!
# A compact resolution over a map of label spaces

If the puncture admits a continuous injection into B, resolve its
one-point compactification using any compact space K mapping onto
B. Every label occurs at most once away from infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha.Resolution

namespace Pullback

variable {Y K B : Type*} (r : Y → B) (q : K → B)

/-- Keep all labels mapping to the prescribed one. -/
def graph : Set (OnePoint Y × K) := Prod.map id q ⁻¹' Resolution.graph r

/-- The pulled-back graph as a space. -/
abbrev Source := ↥(graph r q)

/-- Map to the desired image. -/
def project (a : Source r q) : OnePoint Y := a.val.1

/-- Map to the parameter space. -/
def label (a : Source r q) : K := a.val.2

/-- The point over infinity with the given label. -/
def edge (t : K) : Source r q := ⟨(∞, t), fun _ h ↦ (coe_ne_infty _ h.symm).elim⟩

theorem fibre : project r q ⁻¹' {∞} = range (edge r q) :=
  Set.ext fun a ↦ ⟨fun h ↦ ⟨label r q a, Subtype.ext (Prod.ext (Eq.symm h) rfl)⟩,
    by rintro ⟨t, rfl⟩; rfl⟩

theorem onto [Nonempty K] (hs : Surjective q) : Surjective (project r q) := by
  intro b
  cases b using OnePoint.rec with
  | infty => exact ⟨edge r q (Classical.arbitrary K), rfl⟩
  | coe y =>
    obtain ⟨t, ht⟩ := hs (r y)
    exact ⟨⟨(↑y, t), fun _ h ↦ ht.trans (congrArg r (coe_injective h))⟩, rfl⟩

theorem small (hi : Injective r) (t : K) : (label r q ⁻¹' {t}).Countable := by
  let j (a : Source r q) : Resolution.Source r := ⟨(project r q a, q (label r q a)), a.property⟩
  have hj : InjOn j (label r q ⁻¹' {t}) :=
    fun _ ha _ hb he ↦ Subtype.ext (Prod.ext (congrArg (Resolution.project r) he)
      (Eq.trans ha (Eq.symm hb)))
  exact MapsTo.countable_of_injOn (fun _ h ↦ congrArg q h) hj
    (Resolution.countable r (fun t ↦ (countable_singleton t).preimage hi) (q t))

theorem finite (hf : ∀ t, (q ⁻¹' {t}).Finite) (b : Y) :
    (project r q ⁻¹' {(↑b : OnePoint Y)}).Finite := by
  have hi : InjOn (label r q) (project r q ⁻¹' {(↑b : OnePoint Y)}) :=
    fun _ ha _ hb h ↦ Subtype.ext (Prod.ext (Eq.trans ha (Eq.symm hb)) h)
  apply Set.Finite.of_injOn _ hi (hf (r b))
  exact fun a ha ↦ a.property b ha

variable [TopologicalSpace Y] [TopologicalSpace K]

theorem embedding : IsEmbedding (edge r q) :=
  IsEmbedding.of_comp ((continuous_const.prodMk continuous_id).subtype_mk _)
    (show Continuous (label r q) from continuous_snd.comp continuous_subtypeVal) IsEmbedding.id

theorem continuous_label : Continuous (label r q) :=
  continuous_snd.comp continuous_subtypeVal

variable [TopologicalSpace B] [T2Space Y] [WeaklyLocallyCompactSpace Y]
  [T2Space K] [CompactSpace K]
  [FirstCountableTopology K] [T2Space B] {r q}

omit [T2Space Y] [WeaklyLocallyCompactSpace Y] [T2Space K] [FirstCountableTopology K] in
theorem compact (hr : Continuous r) (hq : Continuous q) : CompactSpace (Source r q) :=
  isCompact_iff_compactSpace.mp
    ((Resolution.closed hr).preimage (continuous_id.prodMap hq)).isCompact

theorem first (hr : Continuous r) (hi : Injective r) (hq : Continuous q) :
    FirstCountableTopology (Source r q) := by
  have := compact hr hq
  exact first_countable_source (continuous_label r q) (small r q hi)

theorem firstFibres [Nonempty K] (hr : Continuous r) (hi : Injective r) (hq : Continuous q)
    (hs : Surjective q) : FirstFibres (project r q) := by
  have := compact hr hq
  have := first hr hi hq
  exact ⟨(show Continuous (project r q) from continuous_fst.comp continuous_subtypeVal).isProperMap,
    onto _ _ hs, fun _ ↦ inferInstance⟩

end Pullback

end TopologyByExample.Alpha.Resolution
