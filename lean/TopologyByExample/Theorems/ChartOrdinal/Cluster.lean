/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Cuts
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Stationarily many left cluster points in a locally countable space

Given a club of indices of an injective transfinite sequence, take
an accumulation point of the corresponding points. The least initial
segment on which this happens yields a left cluster point at a cut
in the club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

universe u

variable {X : Type u}

/-- Every uncountable type contains an injective sequence indexed by
the countable ordinals. -/
theorem enumeration [Uncountable X] : ∃ a : Index → X, Injective a := by
  have hcard : Cardinal.mk Index = Cardinal.aleph 1 := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have he : Cardinal.lift.{u,0} (Cardinal.mk Index) ≤ Cardinal.lift.{0,u} (Cardinal.mk X) := by
    rw [hcard, Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
    exact Cardinal.aleph_one_le_iff.mpr (lt_of_not_ge fun h ↦
      not_countable (Cardinal.mk_le_aleph0_iff.mp h))
  obtain ⟨e⟩ := Cardinal.lift_mk_le'.mp he
  exact ⟨e,e.injective⟩

variable [TopologicalSpace X] [T1Space X]

private theorem avoid (p q : X) : ∃ V ∈ 𝓝 p, ∀ y ∈ V, y ≠ p → y ≠ q := by
  rcases eq_or_ne q p with rfl | h
  · exact ⟨univ,univ_mem,fun _ _ h ↦ h⟩
  exact ⟨{q}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds h.symm, fun _ h _ ↦ h⟩

variable {a : Index → X}

/-- An accumulation point of an injectively indexed ordinal family
is approached along tails below a single ordinal cut. -/
theorem cluster_cut [LocallyCountableSpace X] {C : Set Index} (ha : InjOn a C)
    {p : X} (hp : AccPt p (𝓟 (a '' C))) :
    ∃ c, (C ∩ Iio c).Nonempty ∧ IsLUB (C ∩ Iio c) c ∧
      ∀ b < c, p ∈ closure (a '' (C ∩ Ioo b c)) := by
  obtain ⟨U,hn,hU⟩ := LocallyCountableSpace.out p
  have hcount : (C ∩ a ⁻¹' U).Countable := by
    have hi : Injective (a ∘ (Subtype.val : C → Index)) :=
      fun x y he ↦ Subtype.ext (ha x.property y.property he)
    refine ((hU.preimage hi).image Subtype.val).mono ?_
    exact fun x h ↦ ⟨⟨x,h.1⟩,h.2,rfl⟩
  obtain ⟨d,hd⟩ := exists_bound_of_countable hcount
  let P := {c | AccPt p (𝓟 (a '' (C ∩ Iic c)))}
  have hd' : d ∈ P := by
    refine accPt_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨_, ⟨⟨h,h'⟩,⟨z,hz,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp hp _ (inter_mem hv hn)
    exact ⟨_,⟨h,z,⟨hz,(show z < d from hd ⟨hz,h'⟩).le⟩,rfl⟩,hne⟩
  obtain ⟨c,hc,hmin⟩ := wellFounded_lt.has_min P ⟨d,hd'⟩
  obtain ⟨W,hw,hW⟩ := avoid p (a c)
  have tail (b : Index) (hb : b < c) (V : Set X) (hv : V ∈ 𝓝 p) :
      ∃ z ∈ C, z ∈ Ioo b c ∧ a z ∈ V := by
    have hnot : ¬ AccPt p (𝓟 (a '' (C ∩ Iic b))) := fun h ↦ hmin b h hb
    rw [accPt_iff_nhds] at hnot
    push Not at hnot
    obtain ⟨T,ht,hT⟩ := hnot
    obtain ⟨_, ⟨⟨⟨h,h'⟩,h''⟩,⟨z,⟨hz,hz'⟩,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp hc _
      (inter_mem (inter_mem hv hw) ht)
    have hlt : z < c := (show z ≤ c from hz').lt_of_ne fun e ↦ hW _ h' hne (congrArg a e)
    have hgt : b < z := lt_of_not_ge fun hle ↦
      hne (hT _ ⟨h'',z,⟨hz,hle⟩,rfl⟩)
    exact ⟨z,hz,⟨hgt,hlt⟩,h⟩
  have hl : IsLUB (C ∩ Iio c) c := by
    refine ⟨fun _ h ↦ (show _ < c from h.2).le, fun z hz ↦ le_of_not_gt fun h ↦ ?_⟩
    obtain ⟨t,ht,⟨hl,hr⟩,-⟩ := tail z h _ univ_mem
    exact hl.not_ge (hz ⟨ht,hr⟩)
  obtain ⟨_,⟨hw',⟨t,⟨ht,ht'⟩,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp hc W hw
  have hlt : t < c := (show t ≤ c from ht').lt_of_ne fun e ↦
    hW _ hw' hne (congrArg a e)
  refine ⟨c, ⟨t,ht,hlt⟩, hl, fun b hb ↦ mem_closure_iff_nhds.mpr ?_⟩
  intro V hv
  obtain ⟨z,hz',hz,h⟩ := tail b hb V hv
  exact ⟨_,h,z,⟨hz',hz⟩,rfl⟩

/-- For every prescribed club of indices there is a cut in the club
where the corresponding left tails have a common cluster point. -/
theorem stationary_cluster [LocallyCountableSpace X]
    (extent : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) (ha : Injective a) :
    IsStationary {c | ∃ p : X, ∀ b < c, p ∈ closure (a '' Ioo b c)} := by
  intro C hC
  have hu : ¬(a '' C).Countable := fun h ↦
    uncountable_of_isStationary (hC.isStationary omegaOne_cof_ne_aleph0)
      ((h.preimage ha).mono (subset_preimage_image a C))
  obtain ⟨p,hp⟩ := extent _ hu
  obtain ⟨c,hne,hl,ht⟩ := cluster_cut ha.injOn hp
  exact ⟨c,⟨p,fun b hb ↦ closure_mono (image_mono inter_subset_right) (ht b hb)⟩,
    hC.isLUB_mem inter_subset_left hne hl⟩

end TopologyByExample.ChartOrdinal
