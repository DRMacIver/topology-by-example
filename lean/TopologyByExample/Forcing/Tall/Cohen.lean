/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Transfer
import TopologyByExample.Forcing.CoherentTree.Twist
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Tall.Transfer
import all TopologyByExample.Forcing.Layer017
import all TopologyByExample.Forcing.SplittingCompacta.Cohen
import all TopologyByExample.Forcing.UniformisingRows.CodedMartin
import TopologyByExample.Forcing.UniformisingRows.ProductMartin

/-!
# Cohen reals beyond each stage

The iteration has a generic directed set for each countable poset of any earlier stage.
In particular the final model contains a real splitting every infinite set of integers
in that earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

variable {K N : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel N] {W : ZFSet.{u}}

/-- Transfer the earlier-stage filter statement to countable orders. -/
private theorem countable_filter {A : ZFSet.{u} → Prop}
    (hs : K ⊆ N) (hW : W ∈ K) (hw : ZFSet.omega ⊆ W)
    (ht : Pulls N W A (IsSigmaCentredIn N))
    (h : ∀ R ∈ N, R ⊆ ZFSet.prod W W → A R →
      ∃ H ∈ N, H ⊆ W ∧
        (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) ∧
        ∀ D ∈ K, (∀ x ∈ W, ∃ y ∈ D, y ∈ W ∧ ZFSet.pair y x ∈ R) → ∃ x ∈ H, x ∈ D)
    (Q : ForcingPoset K) (hq : IsCountableIn K Q.P) :
    ∃ H ∈ N, H ⊆ Q.P ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ K, Q.IsDense D → ∃ p ∈ H, p ∈ D := by
  have hP := Q.P_mem
  have hL := Q.le_mem
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := onto Q hW (hw ZFSet.omega_zero)
    (hasInjectionIn_trans hP omega_mem hW hq (hasInjectionIn_of_subset omega_mem hw))
  have hpf := isFunction_of_isFunc hπf
  have hpp {x} (hx : x ∈ W) : ZFSet.pair x (apply π x) ∈ π :=
    pair_apply_mem hpf ((dom_eq_of_isFunc hπf).symm ▸ hx)
  let R := ZFSet.pairSep (fun x y ↦ ∃ p ∈ Q.P, ∃ q ∈ Q.P, ZFSet.pair x p ∈ π ∧
    ZFSet.pair y q ∈ π ∧ ZFSet.pair p q ∈ Q.le) W W
  have hR : R ∈ K := pairSep_mem (by zfdef) hW hW
  have hr (x) (hx : x ∈ W) (y) (hy : y ∈ W) :
      ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y) := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨hx, hy, _, apply_mem_codomain hπf hx, _,
      apply_mem_codomain hπf hy, hpp hx, hpp hy, h⟩⟩
    rintro ⟨-, -, p, -, q, -, h1, h2, h3⟩
    rwa [apply_eq_of_mem hpf h1, apply_eq_of_mem hpf h2]
  have hRs : R ⊆ ZFSet.prod W W := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hc := (isSigmaCentredIn_of_countable (Q.lift hs)
    (HasInjectionIn.in_larger_model hq hs)).isSigmaCentredIn
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := h R (hs hR) hRs
    (ht _ hc R π (hs hπ) hπf hπ0 hπs hr)
  have hπN := hs hπ
  let B := ZFSet.sep (fun p ↦ ∃ x ∈ H, ZFSet.pair x p ∈ π) Q.P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) (hs hP)
  have hit {x} (hx : x ∈ H) : apply π x ∈ B :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπf (hHW hx), x, hx, hpp (hHW hx)⟩
  refine ⟨B, hB, ZFSet.sep_subset, fun p hp q hq ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨-, x, hx, hxp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, y, hy, hyq⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨z, hz, h1, h2⟩ := hdir x hx y hy
    rw [← apply_eq_of_mem hpf hxp, ← apply_eq_of_mem hpf hyq]
    exact ⟨_, hit hz, (hr z (hHW hz) x (hHW hx)).mp h1, (hr z (hHW hz) y (hHW hy)).mp h2⟩
  · have hE : ZFSet.sep (fun x ↦ ∃ p ∈ D, ZFSet.pair x p ∈ π) W ∈ K :=
      sep_mem_of_definable (by zfdef) hW
    obtain ⟨x, hx, he⟩ := hmeet _ hE fun x hx ↦ by
      obtain ⟨p, hp, hpx⟩ := hd _ (apply_mem_codomain hπf hx)
      obtain ⟨y, hy, rfl⟩ := hπs p hpx.mem_left
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, _, hp, hpp hy⟩, hy, (hr y hy x hx).mpr hpx⟩
    obtain ⟨-, p, hp, hxp⟩ := ZFSet.mem_sep.mp he
    exact ⟨_, hit hx, (apply_eq_of_mem hpf hxp).symm ▸ hp⟩

/-- A Cohen real over `K` splits the infinite sets of integers of `K`. -/
private theorem split_of_cohen (hs : K ⊆ N) {H : ZFSet.{u}} (hH : H ∈ N)
    (hP : H ⊆ (cohenPoset K ZFSet.omega omega_mem).P)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (cohenPoset K ZFSet.omega omega_mem).Le r p ∧
      (cohenPoset K ZFSet.omega omega_mem).Le r q)
    (hmeet : ∀ D ∈ K, (cohenPoset K ZFSet.omega omega_mem).IsDense D → ∃ p ∈ H, p ∈ D) :
    ∃ X ∈ powersetIn N ZFSet.omega, ∀ Y ∈ K, IsInfiniteSubOmega Y →
      IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X) := by
  have hw := omega_mem (M := K)
  have h0 := empty_mem K
  have h1 := hs (trans hw (zfNat_mem_omega 1))
  let P := cohenPoset K ZFSet.omega hw
  let X := ZFSet.sep (fun n ↦ ∃ p ∈ H, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ p) ZFSet.omega
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) omega_mem
  refine ⟨X, (mem_powersetIn omega_mem).mpr ⟨hX, ZFSet.sep_subset⟩, fun Y hY hy ↦ ?_⟩
  have key (n b : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
      ∃ m ∈ Y, n ∈ m ∧ ∃ p ∈ H, ZFSet.pair (ZFSet.pair ∅ m) b ∈ p := by
    have hnK := trans hw hn
    have hbK := trans (trans hw (zfNat_mem_omega 2)) hb
    have hD : ZFSet.sep (fun p ↦ ∃ m ∈ Y, n ∈ m ∧ ZFSet.pair (ZFSet.pair ∅ m) b ∈ p) P.P ∈ K :=
      sep_mem_of_definable (by zfdef) P.P_mem
    obtain ⟨p, hp, he⟩ := hmeet _ hD fun q hq ↦ by
      obtain ⟨k, hk, -, hu⟩ := SplittingCompacta.exists_undecided hw hq ∅ hn
      obtain ⟨m, hm, hkm⟩ := hy.2 k hk
      obtain ⟨hnm, hm'⟩ := hu m (hy.1 hm) hkm
      obtain ⟨r, hr, hqr, -, hmb⟩ := SplittingCompacta.exists_extension hw hq hq
        ⟨q, hq, P.le_refl _ hq, P.le_refl _ hq⟩ ZFSet.omega_zero (hy.1 hm) hb hm' hm'
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, m, hm, hnm, hmb⟩, (cohenPoset_le_iff hw).mpr ⟨hr, hq, hqr⟩⟩
    obtain ⟨-, m, hm, hnm, hmb⟩ := ZFSet.mem_sep.mp he
    exact ⟨m, hm, hnm, p, hp, hmb⟩
  refine ⟨⟨fun _ h ↦ hy.1 (ZFSet.mem_inter.mp h).1, fun n hn ↦ ?_⟩,
    ⟨fun _ h ↦ hy.1 (ZFSet.mem_sdiff.mp h).1, fun n hn ↦ ?_⟩⟩
  · obtain ⟨m, hm, hnm, hit⟩ := key n _ hn zfNat_one_mem_two
    exact ⟨m, ZFSet.mem_inter.mpr ⟨hm, ZFSet.mem_sep.mpr ⟨hy.1 hm, hit⟩⟩, hnm⟩
  · obtain ⟨m, hm, hnm, p, hp, h₀⟩ := key n _ hn zfNat_zero_mem_two
    refine ⟨m, ZFSet.mem_sdiff.mpr ⟨hm, fun h ↦ ?_⟩, hnm⟩
    obtain ⟨-, q, hq, h₁⟩ := ZFSet.mem_sep.mp h
    obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
    exact zfNat_zero_ne_zfNat_one (((mem_cohenPoset_P hw).mp (hP hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff hw).mp hrp).2.2 h₀) (((cohenPoset_le_iff hw).mp hrq).2.2 h₁))

/-- A single real splitting all the old infinite subsets of the integers. -/
theorem Policy.splits_stage {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
    {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    {A : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Policy I hb hbf raw A) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (href : Reflects I hb hbf hG A)
    (ht : Pulls (M.extend _ hG).carrier I.W (A (M.extend _ hG).carrier)
      (IsSigmaCentredIn (M.extend _ hG).carrier))
    {β : ZFSet.{u}} (hβ : β ∈ I.L) :
    ∃ X ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega, ∀ Y ∈ (M.extend _
      (I.isGeneric_stage hb hbf hβ hG)).carrier, IsInfiniteSubOmega Y →
        IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X) := by
  have hK := I.isGeneric_stage hb hbf hβ hG
  have hs := I.stage_subset_final hb hbf hβ hG
  have hW : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
  have hw := omega_mem (M := (M.extend _ hK).carrier)
  obtain ⟨H, hH, hP, hdir, hmeet⟩ := countable_filter hs hW hl.omega ht (fun R hR hRs hr ↦
    h.meets_earlier hl hhit hG href R hR hRs hr β hβ) (cohenPoset _ _ hw)
      (hasInjectionIn_cohenPoset_card hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h))
  exact split_of_cohen hs hH hP hdir hmeet

/-- A splitting real over each stage of the full Martin iteration. -/
theorem Book.splits_stage {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
    {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    (h : Book I hb hbf raw) (hl : Long I)
    (hhit : ∀ F ∈ I.names, ∀ β ∈ I.L, ∃ α ∈ I.L, β ∈ α ∧ apply raw α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {β : ZFSet.{u}} (hβ : β ∈ I.L) :
    ∃ X ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega, ∀ Y ∈ (M.extend _
      (I.isGeneric_stage hb hbf hβ hG)).carrier, IsInfiniteSubOmega Y →
        IsInfiniteSubOmega (Y ∩ X) ∧ IsInfiniteSubOmega (Y \ X) := by
  refine h.policy.splits_stage hl hhit hG (reflects_accept hl hG) ?_ hβ
  rw [← ccc_aleph1In_eq M _ h.ccc hG]
  exact fun Q hc ↦ pulls_accept Q (isSigmaCentredIn_implies_hasCCC Q hc)

assert_standard_axioms Book.splits_stage

end TopologyByExample.Forcing.Tall
