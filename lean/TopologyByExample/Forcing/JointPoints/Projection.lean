/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Refine

/-!
# Limiting positions on finite sets of coordinates

On each side project the possible centres and close up in the topology
of the given coordinates. As the request grows the closed sets decrease.
Their intersection is nonempty and misses every small open set belonging
to the submodel on that side. An open set meeting the intersection can
therefore be imposed on the target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ T B r s x y U W u v : ZFSet.{u}}

/-- The possible centres on one side. -/
def projected (V : Set ZFSet.{u}) [TransitiveModel V] (I J K h T r : ZFSet.{u}) :=
  ZFSet.sep (fun y ↦ ∃ x ∈ K, x ∈ centres V I J K T r ∧ apply h x = y) (tuples V I)

/-- Points which remain in the closure for every request. -/
def limitSet (V : Set ZFSet.{u}) [TransitiveModel V] (I J K h T u : ZFSet.{u}) :=
  ZFSet.sep (fun y ↦ ∀ r ∈ requests V I J K,
    y ∈ closure V I u (projected V I J K h T r)) (tuples V I)

theorem mem_limitSet : y ∈ limitSet V I J K h T u ↔ y ∈ tuples V I ∧
    ∀ r ∈ requests V I J K, y ∈ closure V I u (projected V I J K h T r) := ZFSet.mem_sep

theorem sub_projected : projected V I J K h T r ⊆ tuples V I := ZFSet.sep_subset

theorem projected_mono (hb : B ⊆ T) (hs : Above V I J s r) :
    projected V I J K h B s ⊆ projected V I J K h T r := by
  intro y hy
  obtain ⟨hy, x, hk, hx, rfl⟩ := ZFSet.mem_sep.mp hy
  exact ZFSet.mem_sep.mpr ⟨hy, x, hk, centres_mono hb hs hx, rfl⟩

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem project_centre (hx : x ∈ centres V I J K T r) :
    apply h x ∈ projected V I J K h T r := by
  obtain ⟨v, F, W, c⟩ := mem_centres.mp hx
  have hX := ((mem_opens (S.source.trans S.source.indices)).mp c.patch).2.1 c.inside
  exact ZFSet.mem_sep.mpr ⟨S.tuple hX c.centre, x, c.centre, hx, rfl⟩

theorem def_projected (ht : T ∈ V) :
    Definable2 V fun r x ↦ x ∈ projected V I J K h T r := by
  have hk := S.left.1
  have hh := S.map_mem
  have hi := S.source.trans S.source.indices
  have hX := tuples_mem hi
  have hc := def_centres hi (S.source.trans S.source.ideal) hk
  simp only [projected, ZFSet.mem_sep]
  zfdef [hc]

theorem projected_mem (ht : T ∈ V) (hr : r ∈ V) : projected V I J K h T r ∈ V := by
  have hk := S.left.1
  have hh := S.map_mem
  have hi := S.source.trans S.source.indices
  have hc := def_centres hi (S.source.trans S.source.ideal) hk
  exact sep_mem_of_definable (by zfdef [hc]) (tuples_mem hi)

theorem def_closed (ht : T ∈ V) (hu : u ∈ V) :
    Definable2 V fun r x ↦ x ∈ closure V I u (projected V I J K h T r) := by
  have hi := S.source.trans S.source.indices
  have hX := tuples_mem hi
  have hO := opens_mem hi hu
  have hp := S.def_projected ht
  have he (r U : ZFSet.{u}) :
      (∃ y ∈ projected V I J K h T r, y ∈ U) ↔
        ∃ y ∈ U, y ∈ projected V I J K h T r := by
    simp only [and_comm]
  simp only [mem_closure, he]
  zfdef [hp]

theorem limit_mem (ht : T ∈ V) (hu : u ∈ V) : limitSet V I J K h T u ∈ V := by
  have hr := S.source.requests_mem
  have hd := S.def_closed ht hu
  exact sep_mem_of_definable (by zfdef [hd]) (S.source.trans S.source.points)

theorem decreasing (H : Ideal V I J) (ht : T ∈ V) (hu : u ∈ V) :
    Decreasing V I u (requests V I J K)
      (fun r x ↦ x ∈ closure V I u (projected V I J K h T r)) := by
  obtain ⟨r, hr⟩ := S.source.initial_request H
  refine ⟨S.source.requests_mem, S.source.countable_requests, ⟨r, S.source.mem_requests.mpr hr⟩,
    S.def_closed ht hu, ?_, ?_⟩
  · intro r hr s hs
    obtain ⟨t, ht, htr, hts⟩ := S.source.upper_request H
      (S.source.mem_requests.mp hr) (S.source.mem_requests.mp hs)
    exact ⟨t, S.source.mem_requests.mpr ht, fun _ h ↦
      ⟨closure_mono (projected_mono (fun _ h ↦ h) htr) h,
        closure_mono (projected_mono (fun _ h ↦ h) hts) h⟩⟩
  intro r hr x hx hn
  exact ⟨_, opens_compl_closure H.mem hu (S.projected_mem ht (trans S.source.requests_mem hr)),
    ZFSet.mem_sdiff.mpr ⟨hx, hn⟩, fun _ h ↦ (ZFSet.mem_sdiff.mp h).2⟩

theorem limit_nonempty (H : Ideal V I J) (ht : T ∈ V) (ha : Usable V I J K T)
    (hu : u ∈ finSubsetsIn V I) : ∃ x, x ∈ limitSet V I J K h T u := by
  obtain ⟨x, hx, h⟩ := (S.decreasing H ht (mem_of_mem_finSubsetsIn H.mem hu)).inter
    H.toSystem hu fun r hr ↦ by
      obtain ⟨x, hx⟩ := ha r (S.source.mem_requests.mp hr)
      have h := S.project_centre hx
      exact ⟨_, sub_projected h, subset_closure sub_projected h⟩
  exact ⟨x, mem_limitSet.mpr ⟨hx, h⟩⟩

theorem limit_avoids (H : Ideal V I J) (hu : u ∈ finSubsetsIn V I) (huk : u ∈ L)
    (hw : W ∈ J) (ho : W ∈ opens V I u) (hwk : W ∈ L)
    (hx : x ∈ limitSet V I J K h T u) : x ∉ W := by
  obtain ⟨v, hvk, rfl⟩ := S.preimage huk
  obtain ⟨A, hak, rfl⟩ := S.preimage hwk
  have hv := (S.mem_fixed hvk S.source.finite S.finite).mp hu
  have ha := (S.mem_fixed hak S.source.ideal S.ideal).mp hw
  obtain ⟨f, hfk, hf, hd⟩ := S.source.add_map H ha hak
  have hm := (mem_limitSet.mp hx).2 _ (S.source.mem_requests.mpr (request_pair hv hvk hf hfk))
  intro hx'
  obtain ⟨y, hy, hya⟩ := (mem_closure.mp hm).2 _ ho hx'
  obtain ⟨-, z, hzk, hz, rfl⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨t, F, B, c⟩ := mem_centres.mp hz
  have hvt := c.extendsSupport
  rw [fst_pair] at hvt
  apply c.outside
  rw [snd_pair]
  exact hd t c.finite F c.small c.exc (opens_mono hvt ((S.open_iff hv hvk hak).mp ho))
    ((S.mem_iff hzk hak).mpr hya)

theorem cut_usable (H : Ideal V I J) (hu : u ∈ finSubsetsIn V I) (huk : u ∈ L)
    (ho : U ∈ opens V I u) (hx : x ∈ limitSet V I J K h T u) (hxu : x ∈ U) :
    Usable V I J K (cut T h U) := by
  obtain ⟨v, hvk, rfl⟩ := S.preimage huk
  have hv := (S.mem_fixed hvk S.source.finite S.finite).mp hu
  intro r hr
  obtain ⟨s, hs, hsr, hvs⟩ := S.source.add_support H hr hv hvk
  obtain ⟨g, hgk, hg, hc⟩ := S.source.close_map H hs.func hs.graph
  have hm := (mem_limitSet.mp hx).2 _
    (S.source.mem_requests.mpr (request_pair hs.finite hs.support hg hgk))
  obtain ⟨y, hy, hyu⟩ := (mem_closure.mp hm).2 _ ho hxu
  obtain ⟨-, z, -, hz, rfl⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨t, F, B, c⟩ := mem_centres.mp hz
  have hst := c.extendsSupport
  rw [fst_pair] at hst
  have hvt := (S.subset hvk c.coords).mpr fun _ h ↦ hst (hvs h)
  obtain ⟨C, hck, hc, he⟩ := hc t c.finite c.coords F c.small c.exc c.exception
  obtain ⟨z', hz'⟩ := S.refine_cell H hs hg hgk c hc hck he (opens_mono hvt ho) hyu
  exact ⟨_, centres_mono (fun _ h ↦ h) hsr hz'⟩

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
