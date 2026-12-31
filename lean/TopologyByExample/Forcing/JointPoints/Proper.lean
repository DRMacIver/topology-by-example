/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Common
public import TopologyByExample.Forcing.JointPoints.Shared
public import TopologyByExample.Forcing.ProperIteration.Masters
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# Paired master conditions for the joint order

If a coordinate is active on both sides, countability puts the index in
both submodels. The isomorphism fixes the index and the real assigned to
it. Thus the two descending chains agree on their shared entries and admit
a common lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows
open PartitionForcing (real_mem_heredCardLtIn)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I J K L h θ i x p : ZFSet.{u}}

theorem Context.active_mem (M : Context V I J θ K) (hp : Cond V I J p)
    (hk : p ∈ K) (hi : i ∈ active p) : i ∈ K :=
  M.countable_subset (components M.toModel hp hk).1
    ((mem_ctbl (M.trans M.indices)).mp hp.coords).2.2 hi

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem fixed_value (H : Ideal V I J) (hi : i ∈ I) (hk : i ∈ K) (hl : i ∈ L)
    (hx : x ∈ tuples V I) (hxk : x ∈ K) : apply (apply h x) i = apply x i := by
  have hxf := ((mem_tuples H.mem).mp hx).2
  have hxi := pair_apply_mem (isFunction_of_isFunc hxf) ((dom_eq_of_isFunc hxf).symm ▸ hi)
  have hr := apply_model S.model₁ hxk (S.source.sUnion_mem (S.source.sUnion_mem hxk)) hk hxi
    (ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
      ⟨_, hxi, ZFSet.mem_pair.mpr (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩)
    (isFunction_of_isFunc hxf)
  have he := (S.mem_iff (S.source.pair hk hr) hxk).mp hxi
  rw [S.map_pair hk hr, H.fixed_index S.toIsoPair hi hk hl,
    S.fix hr (real_mem_heredCardLtIn (H.val hi hx))] at he
  exact apply_eq_of_mem (isFunction_of_isFunc
    ((mem_tuples H.mem).mp (S.tuple hx hxk)).2) he

theorem coherent (H : Ideal V I J) (hp : Cond V I J p) (hk : p ∈ K) :
    Coherent p (apply h p) := by
  intro α hα _ i hi hi'
  have hiK := S.source.active_mem hp hk hi
  have hiL := S.target.active_mem (S.condition H hp hk) (S.image hk) hi'
  have hiI := ((mem_ctbl H.mem).mp hp.coords).2.1 hi
  rw [S.entry H hp hk hα]
  exact (S.fixed_value H hiI hiK hiL (hp.point hα) (S.source.point hp hk hα)).symm

end Side

/-- The joint order has paired masters, giving total properness and the
isomorphism condition without a hypothesis on the size of the continuum. -/
theorem Ideal.hasPairedMasters (H : Ideal V I J) : HasPairedMasters V H.poset := by
  intro θ K L h e hP hh hL he p hp hk
  have S := H.side e hP hL hh he hp hk
  obtain ⟨g, E, hg⟩ := S.source.identity
  obtain ⟨r, d, R, h₀⟩ := S.run E H (H.cond_iff.mp hp) hk
  have C := R.chain E fun n ↦ (R.step n).2.2.2.2.1
  have D := R.chain S fun n ↦ (R.step n).2.2.2.2.2
  have hg' : (fun n ↦ apply g (fst (r n))) = (fun n ↦ fst (r n)) :=
    funext fun n ↦ hg _ (R.member n)
  rw [hg'] at C
  obtain ⟨q, hq⟩ := C.common D H (fun n ↦ (S.project (R.cond n) (R.member n)).2.1.symm)
    fun n ↦ S.coherent H (R.cond n) (R.member n)
  refine ⟨q, h₀ ▸ (hq 0).1, fun D hD _ hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := R.meet hD hd
  exact ⟨_, hn, R.member n, hq n⟩

end TopologyByExample.Forcing.CompactPoints.Joint
