/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Positive
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Append
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Choosing a last entry in the generic filter

After fixing a prefix, countably many possible entries give a countable
disjunction. Unboundedly many entries yield a positive singleton section.
In both cases the chosen entry works throughout a generic condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

variable {t D : ZFSet.{u}}

/-- If a countable set of constants always supplies an answer, some one
constant supplies an answer on a member of the generic. -/
theorem constant_last (C : PositiveCone M.carrier X n) (hg : IsGeneric C.poset G)
    (hm : m ∈ ZFSet.omega) (h : BorelPair M.carrier X (more m) n R)
    (ht : t ∈ tuples M.carrier X (more m)) (hd : D ∈ cntSubsetsIn M.carrier X)
    (hp : ∀ᶠ z in C.filter hg, ∃ u ∈ tuples M.carrier X (more m),
      Same m t u ∧ apply u m ∈ D ∧ R u z) :
    ∃ u ∈ tuples M.carrier X (more m), Same m t u ∧ apply u m ∈ D ∧
      ∀ᶠ z in C.filter hg, R u z := by
  have hm' := ZFSet.omega_succ hm
  have hv := trans (omega_mem (M := M.carrier)) hm
  have hw := tuples_mem _ C.ground _ (insert_mem hv hv)
  have ht' := trans hw ht
  have htf := (mem_tuples C.ground hm').mp ht
  have hpr := isFunc_restrict_of_subset htf (old_index m)
  obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn C.ground).mp hd
  have he : Definable2 M.carrier fun y u ↦ Same m t u ∧ apply u m = y := by
    zfdef [def_same]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hd hw he fun y hy ↦ by
    have hy' := hs hy
    refine ⟨_, (mem_tuples C.ground hm').mpr (append_func hpr hy'), ?_, last_append hpr hy'⟩
    intro i hi
    rw [old_append hpr hy' hi, read_restrict htf (old_index m) hi]
  let S y z := apply f y ∈ tuples M.carrier X (more m) ∧ z ∈ tuples M.carrier X n ∧
    R (apply f y) z
  have hd' : Definable2 M.carrier S := by
    unfold S
    zfdef [h.definable C.ground hm' C.arity]
  have hb (y) (hy : y ∈ D) : Test M.carrier X n (S y) := by
    have hu := apply_mem_codomain hff hy
    exact (h.fibre C.ground hm' C.arity hu).of_iff fun z hz ↦
      ⟨fun h ↦ ⟨hu, hz, h⟩, fun h ↦ h.2.2⟩
  have hex : ∀ᶠ z in C.filter hg, ∃ y ∈ D, S y z := by
    refine ((C.eventually_tuple hg).and hp).mono ?_
    rintro z ⟨hz, u, hu, he, hy, hr⟩
    have hfu := apply_mem_codomain hff hy
    obtain ⟨hs, hl⟩ := hh _ hy
    have heq : apply f (apply u m) = u := by
      refine eq_of_apply_eq ((mem_tuples C.ground hm').mp hfu) ((mem_tuples C.ground hm').mp hu)
        fun i hi ↦ ?_
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact hl
      exact (hs _ hi).symm.trans (he _ hi)
    exact ⟨_, hy, hfu, hz, heq.symm ▸ hr⟩
  obtain ⟨y, hy, hS⟩ := (C.eventually_ex hg hd hc hd' hb).mp hex
  obtain ⟨hs, hl⟩ := hh y hy
  exact ⟨_, apply_mem_codomain hff hy, hs, hl.symm ▸ hy, hS.mono fun _ h ↦ h.2.2⟩

/-- A large final section supplies an answer on a member of the generic,
outside any old countable set of entries. -/
theorem fresh_last (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X) (hg : IsGeneric C.poset G)
    (hm : m ∈ ZFSet.omega) (h : BorelPair M.carrier X (more m) n R)
    (ht : t ∈ tuples M.carrier X (more m)) (hd : D ∈ cntSubsetsIn M.carrier X)
    (hp : ∀ᶠ z in C.filter hg, ∀ A ∈ cntSubsetsIn M.carrier X,
      ∃ u ∈ tuples M.carrier X (more m), Same m t u ∧ apply u m ∉ A ∧ R u z) :
    ∃ u ∈ tuples M.carrier X (more m), Same m t u ∧ apply u m ∉ D ∧
      ∀ᶠ z in C.filter hg, R u z := by
  have htf := (mem_tuples C.ground (ZFSet.omega_succ hm)).mp ht
  have hpr := isFunc_restrict_of_subset htf (old_index m)
  have hpre := (mem_tuples C.ground hm).mpr hpr
  have hsame : Same m (restrict t m) t := fun _ hi ↦ read_restrict htf (old_index m) hi
  have hb := h.append_last C.ground hm hpre
  obtain ⟨y, hy, -, hyD, hyR⟩ := C.fresh_parameter hr hs hf (zfNat_mem_omega 1) hb hg
    (hp.mono fun z hz ↦ positive_last C.ground hm hpre fun A hA ↦ by
      obtain ⟨u, hu, he, ha, hR⟩ := hz _ hA
      exact ⟨_, hu, hsame.trans he, ha, hR⟩) hd
  have hi : zfNat.{u} 0 ∈ zfNat 1 := index_mem (0 : Fin 1)
  have hv := apply_mem_codomain ((mem_tuples C.ground (zfNat_mem_omega 1)).mp hy) hi
  refine ⟨_, (mem_tuples C.ground (ZFSet.omega_succ hm)).mpr (append_func hpr hv), ?_, ?_, hyR⟩
  · intro i hi
    rw [old_append hpr hv hi, hsame _ hi]
  rw [last_append hpr hv]
  exact hyD _ hi

end TopologyByExample.Forcing.PositiveCone
