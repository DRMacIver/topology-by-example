/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Quasiseparated
public import TopologyByExample.Theorems.Condensed.SplitCharts
import TopologyByExample.Theorems.Condensed.EpiPoints
import TopologyByExample.Theorems.Condensed.PullbackSections
import TopologyByExample.Theorems.Condensed.SingleCover
import TopologyByExample.Theorems.Condensed.CompactRepresentables

/-!
# Closed coincidence sets and the doubled-point obstruction

Two maps from compact Hausdorff spaces to a quasiseparated condensed set have
a quasicompact pullback. Its points form a compact image in the product, so the
relation of agreeing on points is closed. For the two sheets of a doubled space
this would force the split point to be isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Limits Opposite
open scoped Topology

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

open Charts (sheet)

variable {X : CondensedSet.{u}} {K L : Type u} [TopologicalSpace K] [TopologicalSpace L]

/-- A condensed set covered by a compact Hausdorff space has compact realization. -/
theorem compactSpace_of_epi [CompactSpace K] [T2Space K] (f : obj K ⟶ X) [Epi f] :
    CompactSpace (condensedSetToTopCat.obj X) := by
  let : CompactSpace (condensedSetToTopCat.obj (obj K)) :=
    ((Kelleyfication.homeo K).symm.trans (recovery K).symm).compactSpace
  exact (surjective_of_epi f).compactSpace (condensedSetToTopCat.map f).hom.continuous

private theorem continuous_projection (f : X ⟶ obj K) :
    Continuous (show (condensedSetToTopCat.obj X) → K from
      (pointEquiv K).symm ∘ f.hom.app (op (CompHaus.of PUnit.{u + 1}))) :=
  Kelleyfication.continuous_equiv.comp
    ((recovery K).continuous.comp (condensedSetToTopCat.map f).hom.continuous)

/-- When the realization of a pullback is compact, agreement on points
is a closed relation between the two Hausdorff source spaces. -/
theorem isClosed_relation_of_compact_pullback [T2Space K] [T2Space L]
    (a : obj K ⟶ X) (b : obj L ⟶ X) [CompactSpace (condensedSetToTopCat.obj (pullback a b))] :
    IsClosed {z : K × L | a.hom.app _ (point z.1) = b.hom.app _ (point z.2)} := by
  let S := op (CompHaus.of PUnit.{u + 1})
  let F : condensedSetToTopCat.obj (pullback a b) → K × L :=
    fun x ↦ ((pointEquiv K).symm ((pullback.fst a b).hom.app S x),
      (pointEquiv L).symm ((pullback.snd a b).hom.app S x))
  have hF : Continuous F := (continuous_projection (pullback.fst a b)).prodMk
    (continuous_projection (pullback.snd a b))
  have h := isPullback_app a b (CompHaus.of PUnit.{u + 1})
  convert (isCompact_range hF).isClosed using 1
  ext ⟨k, l⟩
  constructor
  · intro he
    obtain ⟨x, hk, hl⟩ := Types.exists_of_isPullback h (point k) (point l) he
    exact ⟨x, Prod.ext ((pointEquiv K).symm_apply_eq.mpr hk)
      ((pointEquiv L).symm_apply_eq.mpr hl)⟩
  · rintro ⟨x, hx⟩
    have hk := (pointEquiv K).symm_apply_eq.mp (congrArg Prod.fst hx)
    have hl := (pointEquiv L).symm_apply_eq.mp (congrArg Prod.snd hx)
    change a.hom.app S (pointEquiv K k) = b.hom.app S (pointEquiv L l)
    rw [← hk, ← hl]
    exact ConcreteCategory.congr_hom h.w x

/-- Quasicompactness of a condensed set implies compactness of its realization. -/
theorem Quasicompact.compactSpace (h : Quasicompact X) :
    CompactSpace (condensedSetToTopCat.obj X) := by
  obtain ⟨_, f, _⟩ := h.exists_epi
  exact compactSpace_of_epi f

/-- Postcomposition with a monomorphism preserves the pointwise coincidence set.
In particular one can compute it in the original spaces for ordinary maps. -/
theorem coincidence_of_factor (f g : C(K, L)) (m : X ⟶ obj L) [Mono m]
    {a b : obj K ⟶ X} (ha : a ≫ m = map f) (hb : b ≫ m = map g) :
    {k : K | a.hom.app _ (point k) = b.hom.app _ (point k)} = {k | f k = g k} := by
  ext k
  let S := CompHaus.of PUnit.{u + 1}
  change a.hom.app (op S) (point k) = b.hom.app (op S) (point k) ↔ f k = g k
  rw [← ((mono_iff_injective_app m).mp inferInstance S).eq_iff]
  change (a ≫ m).hom.app _ (point k) = (b ≫ m).hom.app _ (point k) ↔ _
  rw [ha, hb, map_point, map_point]
  exact (pointEquiv L).injective.eq_iff

variable [CompactSpace K] [T2Space K]

/-- For a quasiseparated target the pointwise pullback relation is closed in
the product of the two compact Hausdorff sources. -/
theorem Quasiseparated.isClosed_relation (hX : Quasiseparated X) [CompactSpace L] [T2Space L]
    (a : obj K ⟶ X) (b : obj L ⟶ X) :
    IsClosed {z : K × L | a.hom.app _ (point z.1) = b.hom.app _ (point z.2)} := by
  let := (hX a b (quasicompact_obj K) (quasicompact_obj L)).compactSpace
  exact isClosed_relation_of_compact_pullback a b

/-- The pointwise coincidence set of two maps from a compact Hausdorff space
to a quasiseparated condensed set is closed. -/
theorem Quasiseparated.isClosed_coincidence (hX : Quasiseparated X) (a b : obj K ⟶ X) :
    IsClosed {k : K | a.hom.app _ (point k) = b.hom.app _ (point k)} :=
  (hX.isClosed_relation a b).preimage (continuous_id.prodMk continuous_id)

/-- No quasiseparated subobject contains both sheets when the split point is nonisolated. -/
theorem no_common_qs_factor (p : K) [(𝓝[≠] p).NeBot] {S : CondensedSet.{u}}
    (hS : Quasiseparated S) (m : S ⟶ obj (WithOrigins K p Bool)) [Mono m] :
    ¬∃ a b : obj K ⟶ S, a ≫ m = map (sheet p false) ∧ b ≫ m = map (sheet p true) := by
  rintro ⟨a, b, ha, hb⟩
  have h := hS.isClosed_coincidence a b
  rw [coincidence_of_factor _ _ m ha hb] at h
  exact Charts.not_isClosed_equalizer Bool.false_ne_true h

end TopologyByExample.CondensedTopology.Ordinary
