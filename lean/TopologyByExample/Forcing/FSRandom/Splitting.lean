/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Bounding
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Internal.Selector

/-!
# Ground-model splitting in the finite-support random iteration

For a new infinite set `Y`, take a ground bound `b` for the ground functions eventually below
the next-point function of `Y`. Colour alternating intervals so that the right endpoint of
each interval exceeds the value of `b` at its left endpoint. If `Y` were almost contained in
one colour, the next-point function of that colour would be eventually below the next-point
function of `Y`. It exceeds `b` at the left endpoints of all intervals of the opposite colour.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem exists_nextPoint_of_infinite {Y : ZFSet.{u}} (hY : Y ∈ M)
    (hi : IsInfiniteSubOmega Y) :
    ∃ g ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, apply g n ∈ Y ∧ n ∈ apply g n ∧
      ∀ m ∈ Y, n ∈ m → apply g n ⊆ m := by
  classical
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let P (n m : ZFSet.{u}) := m ∈ Y ∧ n ∈ m ∧ ∀ z ∈ Y, n ∈ z → m ⊆ z
  have hd : Definable2 M P :=
    ((Delta0Pred.mem_const hY 1).and ((Delta0Pred.mem hn 0 1).and
      (Delta0Pred.ball_const ht hY ((Delta0Pred.mem hn 1 0).imp
        (Delta0Pred.subset ht hn 2 0))))).toDefinable
  obtain ⟨g, hg, hf, he⟩ := exists_selector_of_definable hw hw hd (by
    intro n h
    have hex : ∃ j : ℕ, zfNat.{u} j ∈ Y ∧ n ∈ zfNat.{u} j := by
      obtain ⟨z, hz, hnz⟩ := hi.2 n h
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hi.1 hz)
      exact ⟨j, hz, hnz⟩
    obtain ⟨hy, hny⟩ := Nat.find_spec hex
    refine ⟨_, zfNat_mem_omega _, hy, hny, fun z hz hnz ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hi.1 hz)
    exact zfNat_subset_iff.mpr (Nat.find_min' hex ⟨hz, hnz⟩))
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hf⟩, he⟩

/-- A set missing arbitrarily late intervals cannot contain almost all of `Y`. -/
private theorem cofinal_misses_of_ground_bound {Y g b T : ZFSet.{u}}
    (hY : Y ⊆ ZFSet.omega)
    (hg : ∀ n ∈ ZFSet.omega, apply g n ∈ Y ∧ n ∈ apply g n)
    (hb : b ∈ omegaFunsIn M)
    (hbound : ∀ f ∈ omegaFunsIn M, EventuallyLe f g → EventuallyLe f b)
    (hT : T ∈ M) (hs : T ⊆ ZFSet.omega)
    (hmiss : ∀ k : ℕ, ∃ i ≥ k, ∀ j, rndIterNat b i ≤ j → j < rndIterNat b (i + 1) →
      zfNat.{u} j ∉ T) :
    ∀ N ∈ ZFSet.omega, ∃ y ∈ Y, N ∈ y ∧ y ∉ T := by
  intro N hN
  by_contra! h
  have hmem (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (hle : N ⊆ n) : apply g n ∈ T := by
    obtain ⟨hy, hny⟩ := hg n hn
    apply h _ hy
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    rcases (zfNat_subset_iff.mp hle).eq_or_lt with rfl | hlt
    · exact hny
    exact (isOrdinal_omega.mem (hY hy)).isTransitive _ hny (zfNat_mem_iff.mpr hlt)
  have hi : IsInfiniteSubOmega T := by
    refine ⟨hs, fun m hm ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
    have ht := hmem _ (zfNat_mem_omega (max k j)) (zfNat_subset_iff.mpr (le_max_left k j))
    obtain ⟨r, hr⟩ := mem_omega_iff.mp (hs ht)
    have hn := (hg _ (zfNat_mem_omega (max k j))).2
    rw [hr, zfNat_mem_iff] at hn
    exact ⟨_, ht, hr.symm ▸ zfNat_mem_iff.mpr ((le_max_right k j).trans_lt hn)⟩
  obtain ⟨f, hf, hnext⟩ := exists_nextPoint_of_infinite hT hi
  obtain ⟨K, hK, hle⟩ := hbound f hf ⟨N, hN, fun n hn hNn ↦
    (hnext n hn).2.2 _ (hmem n hn hNn) (hg n hn).2⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hK
  obtain ⟨i, hki, hno⟩ := hmiss k
  have hbf := (mem_omegaFunsIn.mp hb).2
  obtain ⟨hy, hny, -⟩ := hnext _ (zfNat_mem_omega (rndIterNat b i))
  obtain ⟨j, hj⟩ := mem_omega_iff.mp (hs hy)
  obtain ⟨r, hr, hstep⟩ := rndIterNat_step hbf i
  have hlo := hle _ (zfNat_mem_omega (rndIterNat b i))
    (zfNat_subset_iff.mpr (hki.trans (rndIterNat_ge_self hbf i)))
  rw [hj, hr, zfNat_subset_iff] at hlo
  rw [hj, zfNat_mem_iff] at hny
  exact hno j hny.le (by omega) (hj ▸ hy)

/-- In any extension preserving `ω₁` with this ground-bound property, a CH ground model
supplies a splitting family of size at most `ℵ₁`. -/
theorem splittingNumberEqAleph1In_of_ground_bound {N : Set ZFSet.{u}} [TransitiveModel N]
    (hsub : M ⊆ N) (h1 : aleph1In N = aleph1In M) (hCH : CHIn M)
    (hbound : ∀ g ∈ omegaFunsIn N, ∃ b ∈ omegaFunsIn M, ∀ f ∈ omegaFunsIn M,
      EventuallyLe f g → EventuallyLe f b) :
    SplittingNumberEqAleph1In N := by
  have hi := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem) aleph1In_mem
    rnd_hasInjectionIn_omegaFunsIn_powerset hCH
  obtain ⟨C, hC, ⟨e, he, hinj⟩, hc, hr⟩ := rnd_build_split_family omegaFunsIn_mem hi
    (fun _ h ↦ h)
  refine ⟨C, hsub hC, hc, h1 ▸ ⟨e, hsub he, hinj⟩, fun Y hY hInf ↦ ?_⟩
  obtain ⟨g, hg, hnext⟩ := exists_nextPoint_of_infinite
    ((mem_powersetIn omega_mem).mp hY).1 hInf
  obtain ⟨b, hb, hbg⟩ := hbound g hg
  obtain ⟨S, hS, hcol⟩ := hr b hb
  have hSM := trans hC hS
  have hstep (n) (hn : n ∈ ZFSet.omega) : apply g n ∈ Y ∧ n ∈ apply g n :=
    ⟨(hnext n hn).1, (hnext n hn).2.1⟩
  refine ⟨S, hS, ⟨fun _ h ↦ hInf.1 (ZFSet.mem_inter.mp h).1, fun n hn ↦ ?_⟩,
    ⟨fun _ h ↦ hInf.1 (ZFSet.mem_sdiff.mp h).1, fun n hn ↦ ?_⟩⟩
  · obtain ⟨y, hy, hny, hnot⟩ := cofinal_misses_of_ground_bound hInf.1 hstep hb hbg
      (sdiff_mem omega_mem hSM) (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) (by
        intro k
        exact ⟨2 * k, by omega, fun j hlo hhi h ↦
          (ZFSet.mem_sdiff.mp h).2 ((hcol j).mpr ⟨_, by omega, hlo, hhi⟩)⟩) n hn
    have hyS : y ∈ S := by
      by_contra h
      exact hnot (ZFSet.mem_sdiff.mpr ⟨hInf.1 hy, h⟩)
    exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyS⟩, hny⟩
  · obtain ⟨y, hy, hny, hnot⟩ := cofinal_misses_of_ground_bound hInf.1 hstep hb hbg hSM (hc S hS).1
      (by
        intro k
        refine ⟨2 * k + 1, by omega, fun j hlo hhi h ↦ ?_⟩
        obtain ⟨i, hi, hle, hlt⟩ := (hcol j).mp h
        have hmono : StrictMono (rndIterNat b) :=
          fun _ _ h ↦ rndIterNat_strictMono (mem_omegaFunsIn.mp hb).2 h
        rcases lt_or_gt_of_ne (show i ≠ 2 * k + 1 by omega) with hl | hl
        · exact (not_le.mpr hlt) ((hmono.monotone hl).trans hlo)
        exact (not_le.mpr hhi) ((hmono.monotone hl).trans hle)) n hn
    exact ⟨y, ZFSet.mem_sdiff.mpr ⟨hy, hnot⟩, hny⟩

/-- The splitting number in the finite-support iteration of random forcing over CH. -/
theorem fsRandom_splittingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {book eBook : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let P := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  exact splittingNumberEqAleph1In_of_ground_bound (subset_genericExtension P hG.one_mem)
    (ccc_aleph1In_eq M P (fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)) hG)
    hCH (fun _ hg ↦ fsRandom_ground_bound M hBookM hBookFunc heBookM heBookSpec hG hg)

end TopologyByExample.Forcing
