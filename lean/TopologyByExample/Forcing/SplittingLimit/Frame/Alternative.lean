/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Regions
public import TopologyByExample.Forcing.SplittingLimit.Frame.Outcome
public import TopologyByExample.Forcing.SplittingLimit.Frame.Window

/-!
# Reducing each local target to one test in the submodel

Either a test close to the centre can be prevented, or every neighbourhood of the
centre meets a suitable plate. In the second case the lower limit property of the
submodel gives a plate inside the submodel with a whole fibre in each of the prescribed
neighbourhoods. It suffices to arrange one available test on this plate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K t b U C Q A : ZFSet.{u}} {w : Window P}
  (h : Frame H J P R θ K) (hg : Good V H J K {∅})
  (hw : w.Internal K) (hv : w.Visible H J R)

theorem Window.Decided.meets {g : ZFSet.{u}} {E : ZFSet.{u} → Prop}
    (hh : w.Decided (ZFSet.sep E P.P) g) (ha : w.Available E) : ∃ p ∈ g, E p := by
  obtain ⟨p, hp, he⟩ := hh.mp (w.available_sep.mpr ha)
  exact ⟨p, hp, (ZFSet.mem_sep.mp he).2⟩

theorem Window.Decided.available {g : ZFSet.{u}} {E : ZFSet.{u} → Prop}
    (hh : w.Decided (ZFSet.sep E P.P) g) (hs : g ⊆ P.P) (he : ∃ p ∈ g, E p) :
    w.Available E := by
  obtain ⟨p, hp, he⟩ := he
  exact w.available_sep.mp (hh.mpr ⟨p, hp, ZFSet.mem_sep.mpr ⟨hs hp, he⟩⟩)

include h hg

theorem common_plate (ht : t ∈ apply H (Model.height V K))
    (hb : b ∈ aleph1In V) (hab : Model.height V K ⊆ b)
    (hc : C ∈ finSubsetsIn V (basic V b))
    (hu : ∀ U ∈ C, Touches H (Model.height V K) b t U) (hA : A ∈ K) (hs : A ⊆ J)
    (hf : ∀ B ∈ basic V (Model.height V K), Hits t B → ∃ j ∈ A, Meets V H j B) :
    ∃ j ∈ A, fst j ⊆ Model.height V K ∧
      ∀ U ∈ C, Within H (Model.height V K) b (lift H (Model.height V K) j) t U := by
  have hn := adh_combined h.system h.model hA h.contact hs hf
  obtain ⟨f, hf, he⟩ := hg.lower h.system h.model hA hs t ht hn
  have hff := ((mem_funsIn omega_mem (inter_mem (h.model.trans hA) h.model.elem.1)).mp hf).2
  have hb' := basic_mem (trans aleph1In_mem hb)
  have hsc := subset_of_mem_finSubsetsIn hb' hc
  obtain ⟨k, hk, hk'⟩ := late_common
    (P := fun U n ↦ Within H (Model.height V K) b (lift H (Model.height V K) (apply f n)) t U)
    (finite_of_mem_finSubsetsIn hb' hc)
    (fun U hU ↦ he b hb hab U (hsc hU) (hu U hU))
  have hi := ZFSet.omega_succ hk
  obtain ⟨hj, hj'⟩ := ZFSet.mem_inter.mp (apply_mem_codomain hff hi)
  have hj'' := (h.system.entry_in h.model hA hs hj).mp hj'
  exact ⟨_, hj, (isOrdinal_aleph1In.mem h.model.height_mem).isTransitive _ hj'',
    hk' _ hi (ZFSet.mem_insert _ _)⟩

include hw hv

theorem point_alternative (ht : t ∈ apply H (Model.height V K))
    (hb : b ∈ aleph1In V) (hab : Model.height V K ⊆ b) (hu : U ∈ basic V b)
    (ht' : Touches H (Model.height V K) b t U)
    (hQ : Q ∈ V) (hc : Closed V (Model.height V K) Q) (hn : IsCountableIn V Q) :
    ∃ D, Test P K D ∧ ∀ g X Y, g ⊆ P.P → Outcome P H J R (Model.height V K) g X Y →
      w.Decided D g → PointHit V H (Model.height V K) b t U Q X := by
  by_cases hh : ∀ B ∈ basic V (Model.height V K), Hits t B →
      ∀ n ∈ ZFSet.omega, w.Available (Large P H J R B n)
  · have ha := h.model.height_mem
    obtain ⟨j, hj, hj', he⟩ := h.common_plate hg ht hb hab
      (singleton_mem_finSubsetsIn (basic_mem (trans aleph1In_mem hb)) hu)
      (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ht') (hw.hits h) ZFSet.sep_subset (by
        intro B hB hh'
        obtain ⟨j, hj, hy, hz⟩ := hv.point _ (basic_of_level ha hB) (hh B hB hh')
        exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hy⟩, hz⟩)
    obtain ⟨hj, hy⟩ := ZFSet.mem_sep.mp hj
    obtain ⟨B, hB, hm, he⟩ := h.system.region ha hb hab hj hj' ht hu
      (he U (ZFSet.mem_singleton.mpr rfl)) hQ hc hn
    have hB' := basic_of_level ha hB
    have hav := hy B hB' (mem_contacts.mpr ⟨hj, hB', hm⟩)
    refine ⟨_, ⟨h.hit_model (basic_mem_model h.model h.plates hB).2.2,
      ZFSet.sep_subset, fun _ hp _ hl ↦ ZFSet.mem_sep.mpr
        ⟨hl.mem_left, (ZFSet.mem_sep.mp hp).2.mono hl⟩⟩, ?_⟩
    intro g X Y _ ho hd _
    obtain ⟨p, hp, hp'⟩ := hd.meets hav
    obtain ⟨d, hd, hd'⟩ := ho.point B hB p hp hp'
    exact ⟨d, hd, he d hd'⟩
  push Not at hh
  obtain ⟨B, hB, htB, n, hn, hn'⟩ := hh
  have hnK := (ZFSet.mem_inter.mp (subset_height h.model h.plates hn)).1
  refine ⟨_, ⟨h.large_model (basic_mem_model h.model h.plates hB).2.2 hnK,
    ZFSet.sep_subset, fun _ hp _ hl ↦ ZFSet.mem_sep.mpr
      ⟨hl.mem_left, (ZFSet.mem_sep.mp hp).2.mono hl⟩⟩, ?_⟩
  intro g X Y hs ho hd ht'
  exact (hn' (hd.available hs (ho.many t ht ht' B hB htB n hn))).elim

theorem plate_alternative (ht : t ∈ apply H (Model.height V K))
    (hb : b ∈ aleph1In V) (hab : Model.height V K ⊆ b)
    (hc : C ∈ finSubsetsIn V (basic V b))
    (hu : ∀ U ∈ C, Touches H (Model.height V K) b t U) :
    ∃ D, Test P K D ∧ ∀ g X Y, g ⊆ P.P → Outcome P H J R (Model.height V K) g X Y →
      w.Decided D g → PlateHit V H (Model.height V K) b t C Y := by
  have ha := h.model.height_mem
  have hb' := basic_mem (trans aleph1In_mem ha)
  have test (E) (hE : E ∈ finSubsetsIn V (basic V (Model.height V K))) :
      Test P K (ZFSet.sep (Group P H J R E) P.P) := by
    have hs := subset_of_mem_finSubsetsIn hb' hE
    have hk := h.model.finite_mem h.plates (finite_of_mem_finSubsetsIn hb' hE)
      fun _ hu ↦ (basic_mem_model h.model h.plates (hs hu)).2.2
    exact ⟨h.group_model hk, ZFSet.sep_subset, fun _ hp _ hl ↦ ZFSet.mem_sep.mpr
      ⟨hl.mem_left, (ZFSet.mem_sep.mp hp).2.mono hl⟩⟩
  by_cases hh : ∀ B ∈ basic V (Model.height V K), Hits t B → w.Available (Group P H J R {B})
  · obtain ⟨j, hj, hj', he⟩ := h.common_plate hg ht hb hab hc hu (hw.groups h)
      ZFSet.sep_subset (by
        intro B hB hh'
        obtain ⟨j, hj, hy, hz⟩ := hv.plate _ (basic_of_level ha hB) (hh B hB hh')
        exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hy⟩, hz⟩)
    obtain ⟨hj, hy⟩ := ZFSet.mem_sep.mp hj
    obtain ⟨E, hE, hm, he⟩ := h.system.regions ha hb hab hj hj' ht hc he
    have hs (B) (hB : B ∈ E) := basic_of_level ha (subset_of_mem_finSubsetsIn hb' hE hB)
    have hE' := mem_finSubsetsIn_of_finite (basic_mem aleph1In_mem)
      (finite_of_mem_finSubsetsIn hb' hE) hs
    have hav := hy E hE' fun B hB ↦ mem_contacts.mpr ⟨hj, hs B hB, hm B hB⟩
    refine ⟨_, test E hE, fun g X Y _ ho hd _ ↦ ?_⟩
    obtain ⟨p, hp, hp'⟩ := hd.meets hav
    obtain ⟨j, hj, hj'⟩ := ho.list E hE p hp hp'
    exact ⟨j, hj, he _ hj'⟩
  push Not at hh
  obtain ⟨B, hB, htB, hn⟩ := hh
  refine ⟨_, test _ (singleton_mem_finSubsetsIn hb' hB), fun g X Y hs ho hd ht' ↦ ?_⟩
  exact (hn (hd.available hs (ho.one t ht' B hB htB))).elim

end TopologyByExample.Forcing.SplittingLimit.Frame
