/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Windows

/-!
# Rapid selections in an extension with the Laver property

If a family captures all the block tests in the model before a Laver
step, it captures every sufficiently rapid selection in the final model.
The values of a selection need not be increasing or even distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel ProperPreservation PartitionForcing Hechler

variable {L W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel W]
  {D F d g A B N : ZFSet.{u}}

/-- Every function strictly above the bound eventually takes all its
values in one member of the family. -/
def Traps (W : Set ZFSet.{u}) [TransitiveModel W] (F d : ZFSet.{u}) : Prop :=
  ∀ g ∈ omegaFunsIn W, (∀ i ∈ ZFSet.omega, apply d i ∈ apply g i) →
    ∃ B ∈ F, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → apply g n ∈ B

/-- A term outside the capturing set would stay above the bound forever. -/
private theorem trapped (hd : ZFSet.IsFunc ZFSet.omega ZFSet.omega d)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (he : ∀ i ∈ ZFSet.omega, apply d i ∈ apply g i)
    (hu : ∀ i ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, i ⊆ n ∧ i ⊆ apply d n)
    (ha : ∀ n ∈ ZFSet.omega, ∀ j ∈ insert n n,
      apply g j ∈ insert (apply d n) (apply d n) → apply g j ∈ apply A n)
    (ht : ∀ n ∈ ZFSet.omega, N ⊆ n → ∀ i ∈ apply A (insert n n), apply d n ∈ i → i ∈ B) :
    ∀ i ∈ ZFSet.omega, N ⊆ i → apply g i ∈ B := by
  intro i hi hNi
  by_contra hnot
  have hgi := apply_mem_codomain hg hi
  obtain ⟨j, hj⟩ := mem_omega_iff.mp hi
  have later (m : ℕ) (hm : j ≤ m) : apply d (zfNat m) ∈ apply g i := by
    induction m, hm using Nat.le_induction with
    | base => rw [← hj]; exact he i hi
    | succ m hm ih =>
      have him : i ⊆ zfNat m := hj.symm ▸ zfNat_subset_iff.mpr hm
      have hn : N ⊆ zfNat m := fun _ hx ↦ him (hNi hx)
      have hw := zfNat_mem_omega.{u} (m + 1)
      by_contra hf
      have hs := omega_subset_of_not_mem (apply_mem_codomain hd hw) hgi hf
      have hx := (isOrdinal_omega.mem hgi).subset_iff_eq_or_mem
        (isOrdinal_omega.mem (apply_mem_codomain hd hw)) |>.mp hs
      have hmi : i ∈ zfNat (m + 1) := hj.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_le hm)
      exact hnot (ht _ (zfNat_mem_omega m) hn _ (ha _ hw i
        (ZFSet.mem_insert_of_mem _ hmi) (ZFSet.mem_insert_iff.mpr hx)) ih)
  obtain ⟨n, hn, hs, hl⟩ := hu _ (union_mem_omega hi hgi)
  obtain ⟨m, hm⟩ := mem_omega_iff.mp hn
  subst n
  have him : i ⊆ zfNat m := fun _ hx ↦ hs (ZFSet.mem_union.mpr (.inl hx))
  have hle : j ≤ m := zfNat_subset_iff.mp (hj ▸ him)
  exact ZFSet.mem_irrefl _ (hl (ZFSet.mem_union.mpr (.inr (later m hle))))

/-- One Laver step followed by a localization extension. -/
theorem trap_after_step (M : CTM.{u}) (hLM : L ⊆ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G)
    (hle : (M.extend _ hG).carrier ⊆ W) (hloc : Localizes L (M.extend _ hG).carrier W)
    (hd : D ∈ M.carrier) (hb : Blocks D) (hf : F ∈ M.carrier) (hc : Captures M.carrier D F) :
    ∃ d ∈ omegaFunsIn W, Traps W F d := by
  let d := val G (laverRealName M.carrier)
  have hd' := laverReal_mem_omegaFunsIn M hG
  have hdf := (mem_omegaFunsIn.mp hd').2
  have hLV : L ⊆ (M.extend _ hG).carrier :=
    hLM.trans (subset_genericExtension _ hG.one_mem)
  have hu (i) (hi : i ∈ ZFSet.omega) : ∃ n ∈ ZFSet.omega, i ⊆ n ∧ i ⊆ apply d n := by
    obtain ⟨γ, hγ⟩ := exists_width_succ (L := M.carrier)
    obtain ⟨N, hN, ht⟩ := laverReal_dominates_ground M hG (f := γ)
      (mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩)
    have hi' : i ⊆ i ∪ N := fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
    have he := ht _ (union_mem_omega hi hN) (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx))
    refine ⟨_, union_mem_omega hi hN, hi', fun x hx ↦ he ?_⟩
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (union_mem_omega hi hN)
    rw [hn, apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val n)]
    exact ZFSet.mem_insert_of_mem _ (hn ▸ hi' hx)
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hle (mem_omegaFunsIn.mp hd').1, hdf⟩, fun g hg he ↦ ?_⟩
  obtain ⟨w, hw, A, hA, hAf, hAd, ha⟩ := localize_windows hLV hle hloc hd' hg
  obtain ⟨B, hB, N, hN, ht⟩ := generic_capture M hG hd hb hf hc hA hAf hAd
    (w := w) (mem_omegaFunsIn.mpr ⟨hLM (mem_omegaFunsIn.mp hw).1, (mem_omegaFunsIn.mp hw).2⟩)
    (fun n hn ↦ ⟨(ha n hn).1, (ha n hn).2.1⟩)
  exact ⟨B, hB, N, hN, trapped hdf (mem_omegaFunsIn.mp hg).2 he hu
    (fun n hn ↦ (ha n hn).2.2) ht⟩

end TopologyByExample.Forcing.LaverBlocks
