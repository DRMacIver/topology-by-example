/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Cells
public import TopologyByExample.Forcing.JointPoints.Decreasing
public import TopologyByExample.Forcing.JointPoints.Local
public import TopologyByExample.Forcing.JointPoints.Side

/-!
# Refining a cell on one side

Start at a centre avoiding the union of an orbit of exceptional sets.
On either side use a patch from the submodel whose relative closure
off the union fits inside a given open neighbourhood. By countable
compactness it fits after removing just one exceptional set in the orbit.
Closure of the orbit under the requested enlargement gives a new centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ T r g v F W C x G U Y : ZFSet.{u}}

/-- Further restrict the target in one of the two models. -/
def cut (T h U : ZFSet.{u}) := ZFSet.sep (fun y ↦ apply h y ∈ U) T

theorem mem_cut : x ∈ cut T h U ↔ x ∈ T ∧ apply h x ∈ U := ZFSet.mem_sep

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem map_union (hc : C ∈ K) : apply h (ZFSet.sUnion C) = ZFSet.sUnion (apply h C) := by
  have hu := S.source.sUnion_mem hc
  exact (S.transfer_list (PureDelta0.isSUnion 0 1) [C, ZFSet.sUnion C]
    (by simp [hc, hu]) hc).mp rfl

theorem avoids_union (hc : C ∈ K) (hcc : IsCountableIn V C)
    (he : G = ZFSet.sUnion C) :
    x ∉ apply h G ↔ ∀ U ∈ C, x ∉ apply h U := by
  rw [he, S.map_union hc]
  constructor
  · exact fun hn _ hu hx ↦ hn (ZFSet.mem_sUnion.mpr
      ⟨_, (S.mem_image hc hcc).mpr ⟨_, hu, rfl⟩, hx⟩)
  intro hn hx
  obtain ⟨W, hw, h⟩ := ZFSet.mem_sUnion.mp hx
  obtain ⟨U, hu, rfl⟩ := (S.mem_image hc hcc).mp hw
  exact hn U hu h

theorem thin_orbit (H : Ideal V I J) (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K)
    (hc : C ∈ ctbl V J) (hck : C ∈ K) (ho : Orbit V I r v F G C)
    (hy : Y ∈ opens V I (apply h v)) (hu : U ∈ opens V I (apply h v))
    (hs : ∀ y ∈ closure V I (apply h v) Y, y ∉ apply h G → y ∈ U) :
    ∃ W ∈ C, F ⊆ W ∧ ∀ y ∈ closure V I (apply h v) Y, y ∉ apply h W → y ∈ U := by
  obtain ⟨hcV, -, hcc⟩ := (mem_ctbl H.memJ).mp hc
  have hsub := S.source.countable_subset hck hcc
  have hd : Decreasing V I (apply h v) C (fun W x ↦ x ∉ apply h W) := by
    have hm := S.map_mem
    refine ⟨hcV, hcc, ⟨F, ho.1⟩, by zfdef, ?_, ?_⟩
    · intro A ha B hb
      obtain ⟨D, hd, hda, hdb⟩ := ho.2.2.1 _ ha _ hb
      exact ⟨D, hd, fun _ hn ↦ ⟨fun h ↦ hn ((S.subset (hsub ha) (hsub hd)).mpr hda h),
        fun h ↦ hn ((S.subset (hsub hb) (hsub hd)).mpr hdb h)⟩⟩
    intro W hw x _ hn
    exact ⟨_, S.open_map ((openAt_iff H.mem hv).mp (ho.2.1 _ hw).1) hv hk (hsub hw),
      not_not.mp hn, fun _ h h' ↦ h' h⟩
  obtain ⟨B, hb, ht⟩ := hd.thin H.toSystem (S.map_set hv hk) hy hu
    fun y h' hn ↦ hs y h' ((S.avoids_union hck hcc ho.2.2.2).mpr hn)
  obtain ⟨D, hd, hdf, hdb⟩ := ho.2.2.1 _ ho.1 _ hb
  exact ⟨D, hd, hdf, fun _ hy hn ↦ ht _ hy fun h ↦
    hn ((S.subset (hsub hb) (hsub hd)).mpr hdb h)⟩

theorem refine_cell (H : Ideal V I J) (hr : Request V I J K r)
    (hg : Enlarges V I J g) (hgk : g ∈ K)
    (c : Cell V I J K T (ZFSet.pair (fst r) g) v F W x)
    (hc : C ∈ ctbl V J) (hck : C ∈ K) (ho : Orbit V I (snd r) v F (value g v F) C)
    (hu : U ∈ opens V I (apply h v)) (hxu : apply h x ∈ U) :
    ∃ y, y ∈ centres V I J K (cut T h U) r := by
  let G := value g v F
  have hG : G ∈ K := hg.at_model S.source hgk c.finite c.coords c.small c.exception
  have hx := c.outside
  rw [snd_pair] at hx
  have hx' : apply h x ∈ tuples V I \ apply h G :=
    ZFSet.mem_sdiff.mpr ⟨S.tuple (((mem_opens H.mem).mp c.patch).2.1 c.inside) c.centre,
      fun h ↦ hx ((S.mem_iff c.centre hG).mpr h)⟩
  obtain ⟨Y, hyk, hy, ⟨y, hy', hny, hyy⟩, hs⟩ :=
    S.target.local_patch H.toSystem (S.map_set c.finite c.coords) (S.image c.coords)
      (S.target.diff S.target.points (S.image hG)) (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
      hx' (S.image c.centre)
      (opens_inter H.mem hu (S.open_map c.patch c.finite c.coords c.region))
      (ZFSet.mem_inter.mpr ⟨hxu, (S.mem_iff c.centre c.region).mp c.inside⟩)
  obtain ⟨D, hd, hdf, ht⟩ := S.thin_orbit H c.finite c.coords hc hck ho hy hu
    fun z hz hn ↦ (ZFSet.mem_inter.mp
      (hs z (ZFSet.mem_sdiff.mpr ⟨(mem_closure.mp hz).1, hn⟩) hz)).1
  have hY := ((mem_opens H.mem).mp hy).2.1
  have hyw := (ZFSet.mem_inter.mp (hs y hny (subset_closure hY hyy))).2
  have hdk := S.source.countable_subset hck ((mem_ctbl H.memJ).mp hc).2.2 hd
  obtain ⟨A, hak, rfl⟩ := S.preimage hyk
  obtain ⟨z, hzk, rfl⟩ := S.preimage hy'
  refine ⟨z, mem_centres.mpr ⟨v, D, W ∩ A, c.finite, c.coords, ?_,
    ((mem_ctbl H.memJ).mp hc).2.1 hd, (openAt_iff H.mem c.finite).mp (ho.2.1 _ hd).1, hdk,
    opens_inter H.mem c.patch ((S.open_iff c.finite c.coords hak).mp hy),
    inter_model S.source.toModel c.region hak, ?_, hzk,
    ZFSet.mem_inter.mpr ⟨(S.mem_iff hzk c.region).mpr hyw, (S.mem_iff hzk hak).mpr hyy⟩, ?_⟩⟩
  · simpa only [fst_pair] using c.extendsSupport
  · intro w hw hw' hn
    obtain ⟨hww, hwa⟩ := ZFSet.mem_inter.mp hw'
    exact mem_cut.mpr ⟨c.target w hw hww fun h ↦ hn (hdf h),
      ht _ (subset_closure hY ((S.mem_iff hw hak).mp hwa)) fun h ↦ hn ((S.mem_iff hw hdk).mpr h)⟩
  · intro h
    apply (ZFSet.mem_sdiff.mp hny).2
    apply (S.mem_iff hzk hG).mp
    rw [show G = ZFSet.sUnion C from ho.2.2.2]
    exact ZFSet.mem_sUnion.mpr ⟨_, orbit_next H hr.func ho hd, h⟩

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
