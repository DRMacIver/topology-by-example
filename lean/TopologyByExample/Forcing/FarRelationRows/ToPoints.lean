/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Setting
public import TopologyByExample.Forcing.FarRelationRows.Families
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# The closed sets given by a decreasing sequence

Let `ω₁` nonprincipal ultrafilters be given such that each infinite set belongs to one of them, and
let `B` be a sequence of length `ω₁` of infinite sets which decreases modulo finite sets. The
ultrafilters which contain the set with number `α` form a closed set of points, and these closed
sets decrease. So the results on decreasing sequences of closed sets of points apply to `B`
(`Setting.toPointSetting`).

* `Setting.within`: a set which almost contains the set with number `α` belongs to all points of the
  closed set with number `α`.
* `Setting.meets_iff`: a set belongs to a point of each of the first `δ` closed sets if and only if
  it has infinite intersections with the first `δ` sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset CompactPoints

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {K b δ ξ α : ZFSet.{u}}

/-- The pairs `(ξ, α)` such that the ultrafilter with number `ξ` contains the set with number `α` of
the sequence `B`. -/
@[expose] def closedSets (V : Set ZFSet.{u}) [TransitiveModel V] (k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ α ↦ In k ξ (apply B α)) (aleph1In V) (aleph1In V)

theorem at_closedSets : At (closedSets V k B) ξ α ↔
    ξ ∈ aleph1In V ∧ α ∈ aleph1In V ∧ In k ξ (apply B α) := pair_mem_pairSep

namespace Setting

variable (S : Setting V R k B)

include S

theorem within (hb : b ∈ realsIn V) (h : AlmostSubset (apply B α) b) :
    Within V k (closedSets V k B) α b := fun _ _ hα ↦ S.up (at_closedSets.mp hα).2.2 hb h

theorem meets_iff (hδ : δ ∈ aleph1In V) (hK : K ∈ realsIn V) :
    CompactPoints.Meets V k (closedSets V k B) δ K ↔ Meets B δ K := by
  refine forall₂_congr fun α hα ↦ ?_
  have hα := isOrdinal_aleph1In.isTransitive.mem_trans hα hδ
  have hB := S.seq_reals hα
  constructor
  · rintro ⟨ξ, -, h, hξ⟩
    exact S.infinite (S.inter hξ (at_closedSets.mp h).2.2)
  · intro h
    obtain ⟨ξ, hξ, h⟩ := S.exists_in (inter_reals hK hB) h
    exact ⟨ξ, hξ, at_closedSets.mpr ⟨hξ, hα, S.up h hB
      (.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2)⟩,
      S.up h hK (.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).1)⟩

/-- **The closed sets given by a decreasing sequence** satisfy the hypotheses on a decreasing
sequence of closed sets of points. -/
theorem toPointSetting : PointSetting V R k (closedSets V k B) where
  toFarRel := S.toFarRel
  far_empty := S.far_empty
  filt_mem := S.filt_mem
  filt_sub := S.filt_sub
  nonempty h := let ⟨n, hn, _⟩ := (S.infinite h).2 _ ZFSet.omega_zero; ⟨n, hn⟩
  inter := S.inter
  up h hW hs := S.up h hW (.of_subset hs)
  ultra := S.ultra
  seq_mem := by
    have h := S.filt_mem
    refine pairSep_mem ?_ aleph1In_mem aleph1In_mem
    exact .mem' (.pair (.var 0) (.apply (.const S.seq_mem) (.var 1))) (.const h)
  seq_sub z hz := by
    obtain ⟨ξ, hξ, α, hα, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩
  at_zero {ξ} hξ := at_closedSets.mpr ⟨hξ, omega_subset_aleph1In ZFSet.omega_zero, by
    rw [S.seq_zero]
    obtain h | h := S.ultra hξ omega_reals
    · exact h
    · obtain ⟨n, hn, -⟩ := (S.infinite h).2 _ ZFSet.omega_zero
      exact ((mem_co.mp hn).2 (mem_co.mp hn).1).elim⟩
  at_anti hα h := by
    obtain ⟨hξ, hβ, h⟩ := at_closedSets.mp h
    have hα' := isOrdinal_aleph1In.isTransitive.mem_trans hα hβ
    exact at_closedSets.mpr ⟨hξ, hα', S.up h (S.seq_reals hα') (S.seq_anti hβ hα)⟩
  exists_at hβ :=
    let ⟨ξ, hξ, h⟩ := S.exists_in (S.seq_reals hβ) (S.seq_infinite hβ)
    ⟨ξ, hξ, at_closedSets.mpr ⟨hξ, hβ, h⟩⟩
  common {δ K} hδ h0 hK h := by
    obtain ⟨ξ, hξ, hξK, hξB⟩ := S.exists_point hδ h0 hK ((S.meets_iff hδ hK).mp h)
    refine ⟨ξ, hξ, fun α hα ↦ at_closedSets.mpr ⟨hξ,
      isOrdinal_aleph1In.isTransitive.mem_trans hα hδ, hξB α hα⟩, fun A hA hAK hξA ↦ ?_⟩
    obtain ⟨n, hn, -⟩ := (S.infinite (S.inter hξA hξK)).2 _ ZFSet.omega_zero
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
    exact S.far.2.1 A hA K hK hAK n h1 h2

end Setting

end TopologyByExample.Forcing.FarRelationRows
