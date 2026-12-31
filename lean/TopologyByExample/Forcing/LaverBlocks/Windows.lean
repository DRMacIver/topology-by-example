/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Generic
public import TopologyByExample.Forcing.ProperPreservation.BoundedReals
import TopologyByExample.Forcing.Cardinals.FiniteUnion
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A slalom for all earlier coordinates

Localize the list of the first n + 1 terms lying below the current
bound. There are only finitely many possible lists at this coordinate.
The union of at most n + 1 such lists has size at most (n + 1)².

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PartitionForcing ProperPreservation AgreementSlalom

variable {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V] [TransitiveModel W]
  {d g γ : ZFSet.{u}}

/-- Use the first n + 1 values which are at most d(n) as a single finite list. -/
private theorem windows (hLV : L ⊆ V) (hVW : V ⊆ W) (h : Localizes L V W)
    (hd : d ∈ omegaFunsIn V) (hg : g ∈ omegaFunsIn W) :
    ∃ S, Slim V (powersetIn L ZFSet.omega) (fun n ↦ n + 1) S ∧
      ∀ n ∈ ZFSet.omega, ∃ a ∈ lists V (apply d n) (insert n n), ZFSet.pair n a ∈ S ∧
        ∀ j ∈ insert n n, apply g j ∈ insert (apply d n) (apply d n) → apply g j ∈ a := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hwL : ZFSet.omega.{u} ∈ L := omega_mem
  let X := powersetIn L ZFSet.omega
  have hx : X ∈ L := powersetIn_mem hwL
  have hxV := hLV hx
  have hxW := hVW hxV
  obtain ⟨hdV, hdf⟩ := mem_omegaFunsIn.mp hd
  have hdW := hVW hdV
  obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
  let P (n a : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, i ∈ a ↔
    i ∈ insert (apply d n) (apply d n) ∧ ∃ j ∈ insert n n, apply g j = i
  have hp : Definable2 W P := by unfold P; zfdef
  obtain ⟨f, hf, hff, hfn⟩ := exists_selector_of_definable (hVW hw) hxW hp fun n hn ↦ by
    let a := ZFSet.sep (fun i ↦ ∃ j ∈ insert n n, apply g j = i) (insert (apply d n) (apply d n))
    have hk := ZFSet.omega_succ (apply_mem_codomain hdf hn)
    have ha : {i | i ∈ a}.Finite :=
      (finite_of_mem_omega hk).subset (fun _ hi ↦ (ZFSet.mem_sep.mp hi).1)
    have haw : a ⊆ ZFSet.omega := fun _ hi ↦
      isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sep.mp hi).1
    exact ⟨a, (mem_powersetIn hwL).mpr
      ⟨mem_of_mem_finSubsetsIn hwL (mem_finSubsetsIn_of_finite hwL ha haw), haw⟩,
      fun _ _ ↦ ZFSet.mem_sep⟩
  let F := ZFSet.pairSep (fun n a ↦ a ⊆ insert (apply d n) (apply d n) ∧
    HasInjectionIn V a (insert n n)) ZFSet.omega X
  have hF : F ∈ V := pairSep_mem (by unfold HasInjectionIn IsInjection; zfdef) hw hxV
  have hsub : F ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
    obtain ⟨n, hn, a, ha, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
  have hlist {n a} (ha : ZFSet.pair n a ∈ F) :
      a ∈ lists V (apply d n) (insert n n) := by
    obtain ⟨-, hx', hs, hi⟩ := pair_mem_pairSep.mp ha
    exact ⟨(mem_powersetIn hw).mpr
      ⟨trans hxV hx', ((mem_powersetIn hwL).mp hx').2⟩, hs, hi⟩
  have hfF : f ⊆ F := by
    intro z hz
    obtain ⟨n, hn, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    have hp' := hfn n hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) hz] at hp'
    have he (i) (hi : i ∈ a) := (hp' _ (((mem_powersetIn hwL).mp ha).2 hi)).mp hi
    have hs : {i | i ∈ a} ⊆ apply g '' {j | j ∈ insert n n} := fun i hi ↦ (he i hi).2
    have ht := ZFSet.omega_succ hn
    exact pair_mem_pairSep.mpr ⟨hn, ha, fun i hi ↦ (he i hi).1,
      (hasInjectionIn_iff_size (trans hxV ha) (trans hw ht)
        (finite_of_mem_omega ht).encard_lt_top.ne).mpr
          ((Set.encard_le_encard hs).trans (Set.encard_image_le _ _))⟩
  obtain ⟨γ, hγ⟩ := exists_width_succ (L := L)
  obtain ⟨S, hS, hfs⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _
    hx F hF hsub (fun n ↦ (finite_lists (M := V) (b := insert (zfNat n) (zfNat n))
      (apply_mem_codomain hdf (zfNat_mem_omega n))).subset fun _ h ↦ hlist h) f hf hff hfF
  refine ⟨S, hS, fun n hn ↦ ?_⟩
  have ha := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn)
  exact ⟨_, hlist (hfF ha), hfs ha, fun j hj he ↦ (hfn _ hn _
    (apply_mem_codomain hgf (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hn) hj))).mpr
      ⟨he, j, hj, rfl⟩⟩

/-- A single slalom of quadratic width catches all the bounded values up
to and including the present index. -/
theorem localize_windows (hLV : L ⊆ V) (hVW : V ⊆ W) (h : Localizes L V W)
    (hd : d ∈ omegaFunsIn V) (hg : g ∈ omegaFunsIn W) :
    ∃ w ∈ omegaFunsIn L, ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply d n) (apply d n) ∧
        HasInjectionIn V (apply A n) (apply w n) ∧
        ∀ j ∈ insert n n, apply g j ∈ insert (apply d n) (apply d n) → apply g j ∈ apply A n := by
  obtain ⟨S, hS, hlist⟩ := windows hLV hVW h hd hg
  obtain ⟨γ, hγ⟩ := exists_width_succ (L := L)
  obtain ⟨w, hw⟩ := hγ.mul hγ
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := powersetIn_mem hω
  have hdV := (mem_omegaFunsIn.mp hd).1
  have hdf := (mem_omegaFunsIn.mp hd).2
  have hSV := hS.mem
  let P (n i : ZFSet.{u}) := ∃ a ∈ powersetIn V ZFSet.omega,
    ZFSet.pair n a ∈ S ∧ a ⊆ insert (apply d n) (apply d n) ∧
      HasInjectionIn V a (insert n n) ∧ i ∈ a
  have hdef : Definable2 V P := by unfold P; zfdef [definable_hasInjectionIn (V := V)]
  have hsel : Definable2 V (fun n A ↦ ∀ i ∈ ZFSet.omega, i ∈ A ↔ P n i) := by
    zfdef [hdef]
  obtain ⟨A, hA, hAf, hi⟩ := exists_selector_of_definable hω hp hsel fun n hn ↦
    ⟨ZFSet.sep (P n) ZFSet.omega, (mem_powersetIn hω).mpr
      ⟨sep_mem_of_definable (P := P n) (hdef.spec (trans hω hn)) hω, ZFSet.sep_subset⟩,
      fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  refine ⟨w, mem_omegaFunsIn.mpr ⟨hw.mem, hw.func⟩, A, hA, isFunction_of_isFunc hAf,
    dom_eq_of_isFunc hAf, fun n hn ↦ ?_⟩
  have hAn := (mem_powersetIn hω).mp (apply_mem_codomain hAf hn)
  have he (i) (h : i ∈ apply A n) := (hi n hn i (hAn.2 h)).mp h
  refine ⟨fun i h ↦ ?_, ?_, fun j hj h ↦ ?_⟩
  · obtain ⟨a, _, _, hsub, _, hia⟩ := he i h
    exact hsub hia
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hw.func) (hw.val n)]
    refine (hasInjectionIn_iff_size hAn.1 (trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
    rw [size_zfNat]
    let T := {a ∈ slice S n | HasInjectionIn V a (zfNat (n + 1))}
    have ht : T.encard ≤ (↑(n + 1) : ℕ∞) :=
      (Set.encard_le_encard (Set.sep_subset _ _)).trans (hS.bound n)
    refine (Set.encard_le_encard ?_).trans
      (encard_biUnion_le_mul ht (f := fun a ↦ {i | i ∈ a}) (b := n + 1) ?_)
    · intro i h
      obtain ⟨a, _, ha, _, hw, hia⟩ := he i h
      exact Set.mem_biUnion ⟨ha, hw⟩ hia
    intro a ha
    exact (size_le_of_injection ha.2).trans (size_zfNat _).le
  obtain ⟨a, ⟨ha, hs, hc⟩, hsa, ht⟩ := hlist n hn
  have hiω := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ (apply_mem_codomain hdf hn)) h
  exact (hi n hn _ hiω).mpr ⟨a, ha, hsa, hs, hc, ht j hj h⟩

end TopologyByExample.Forcing.LaverBlocks
