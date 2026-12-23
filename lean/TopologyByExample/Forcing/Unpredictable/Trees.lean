/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Swap
public import TopologyByExample.Forcing.Unpredictable.LastStep
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# The unpredictability principle in the models of Laver, Miller and Sacks forcing

Exchange the first values `0` and `1` in all finite sequences of natural numbers. This gives an
automorphism of order two of Laver, Miller and Sacks forcing. It moves the tree of all sequences
which begin with `0` to the tree of all sequences which begin with `1`, and these two conditions are
incompatible. So the unpredictability principle holds in the models of Souslin's hypothesis obtained
from these three forcings, together with their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile DiamondModels Runs

/-! ### Posets of subsets -/

/-- The set `q` is the image of `p` under the relation `c`. -/
@[expose] def IsImage (V : Set ZFSet.{u}) (p q c : ZFSet.{u}) : Prop :=
  (∀ t ∈ q, ∃ s ∈ p, ZFSet.pair s t ∈ c) ∧ ∀ t ∈ V, ∀ s ∈ p, ZFSet.pair s t ∈ c → t ∈ q

theorem isImage_def : PureFormula fun V (ρ : ℕ → ZFSet.{u}) ↦ IsImage V (ρ 0) (ρ 1) (ρ 2) :=
  (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4))).toPureFormula.and
    (PureFormula.all (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 1 4).imp
      (PureDelta0.mem 1 3))).toPureFormula)

private theorem snd_mem_of_pair {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : b ∈ V :=
  trans (trans h (y := {a, b}) (by simp [ZFSet.pair])) (by simp)

/-- A symmetric poset of subsets of `B` has an involution, if some condition is moved to an
incompatible one. -/
theorem hasInvolution_of_symmetric {N : CTM.{u}} {Q : ForcingPoset N.carrier} {B Φ e : ZFSet.{u}}
    (h : IsInvolution B Φ) (hQ : Symmetric Q B Φ) (hΦ : Φ ∈ N.carrier) (he : e ∈ Q.P)
    (hi : Q.Incompat e (img B Φ e)) : HasInvolution IsImage Φ e N Q := by
  have := N.model
  refine ⟨img B Φ, fun p hp ↦ ⟨hQ.img p hp, h.img_img (hQ.sub p hp)⟩, fun p hp q hq ↦ ?_,
    fun p q hpq ↦ ?_, he, hi⟩
  · constructor
    · rintro ⟨h1, h2⟩
      ext t
      rw [h.mem_img]
      refine ⟨h1 t, fun ⟨s, hs, hst⟩ ↦ h2 t ?_ s hs hst⟩
      exact snd_mem_of_pair (trans hΦ hst)
    · rintro rfl
      exact ⟨fun t ht ↦ h.mem_img.mp ht, fun t _ s hs hst ↦ h.mem_img.mpr ⟨s, hs, hst⟩⟩
  · obtain ⟨h1, h2, h3⟩ := (hQ.le p q).mp hpq
    exact (hQ.le _ _).mpr ⟨hQ.img p h1, hQ.img q h2, h.img_mono h3⟩

/-! ### Exchanging the first values -/

/-- At the level `0` the numbers `0` and `1` are exchanged. -/
noncomputable def exchange : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    z = ZFSet.pair n (ZFSet.pair i j) ∧ ((n = ∅ ∧ i = ∅ ∧ j = zfNat 1) ∨
      (n = ∅ ∧ i = zfNat 1 ∧ j = ∅) ∨ (i = j ∧ (n = ∅ → i ≠ ∅ ∧ i ≠ zfNat 1))))
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {n i j s t : ZFSet.{u}}

theorem exchange_mem : exchange.{u} ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  exact sep_mem_of_definable (by zfdef) (prod_mem hw (prod_mem hw hw))

theorem tr_exchange : Tr exchange n i j ↔ n ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ j ∈ ZFSet.omega ∧
    ((n = ∅ ∧ i = ∅ ∧ j = zfNat 1) ∨ (n = ∅ ∧ i = zfNat 1 ∧ j = ∅) ∨
      (i = j ∧ (n = ∅ → i ≠ ∅ ∧ i ≠ zfNat 1))) := by
  rw [Tr, exchange, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', hn, i', hi, j', hj, he, h⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hn, hi, hj, h⟩
  · exact fun ⟨hn, hi, hj, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩,
      n, hn, i, hi, j, hj, rfl, h⟩

theorem exchange_isLevelwise : IsLevelwise ZFSet.omega exchange.{u} := by
  have h01 := empty_ne_zfNat_one.{u}
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have h1 : zfNat.{u} 1 ∈ ZFSet.omega := zfNat_mem_omega 1
  refine ⟨fun h ↦ ?_, fun n hn i hi ↦ ?_, fun {n i j j'} h h' ↦ ?_, fun {n i j} h ↦ ?_⟩
  · obtain ⟨hn, hi, hj, -⟩ := tr_exchange.mp h
    exact ⟨hn, hi, hj⟩
  · by_cases hn0 : n = ∅
    · by_cases hi0 : i = ∅
      · exact ⟨_, tr_exchange.mpr ⟨hn, hi, h1, .inl ⟨hn0, hi0, rfl⟩⟩⟩
      · by_cases hi1 : i = zfNat 1
        · exact ⟨_, tr_exchange.mpr ⟨hn, hi, h0, .inr (.inl ⟨hn0, hi1, rfl⟩)⟩⟩
        · exact ⟨i, tr_exchange.mpr ⟨hn, hi, hi, .inr (.inr ⟨rfl, fun _ ↦ ⟨hi0, hi1⟩⟩)⟩⟩
    · exact ⟨i, tr_exchange.mpr ⟨hn, hi, hi, .inr (.inr ⟨rfl, fun h ↦ (hn0 h).elim⟩)⟩⟩
  · have h2 := (tr_exchange.mp h).2.2.2
    have h3 := (tr_exchange.mp h').2.2.2
    grind
  · obtain ⟨hn, hi, hj, h⟩ := tr_exchange.mp h
    exact tr_exchange.mpr ⟨hn, hj, hi, by grind⟩

/-- The numbers above `1` are fixed. -/
theorem exchange_fix : ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
    Tr exchange n i i := fun n hn ↦ by
  refine ⟨zfNat 1, zfNat_mem_omega 1, fun i hi h ↦ tr_exchange.mpr ⟨hn, hi, hi, .inr (.inr
    ⟨rfl, fun _ ↦ ⟨?_, ?_⟩⟩)⟩⟩
  · rintro rfl
    exact ZFSet.notMem_empty _ h
  · rintro rfl
    exact ZFSet.mem_irrefl _ h

/-- The graph of the exchange of the first values in finite sequences. -/
noncomputable abbrev exchanges : ZFSet.{u} := turns ZFSet.omega exchange

theorem exchanges_mem : exchanges.{u} ∈ V := turns_mem omega_mem exchange_mem

/-- The sequence with the only term `0`. -/
noncomputable abbrev zeroSeq : ZFSet.{u} := snoc ∅ ∅

private theorem mem_zeroSeq {z : ZFSet.{u}} : z ∈ zeroSeq ↔ z = ZFSet.pair ∅ ∅ := by
  have hd : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hz
    exact ZFSet.notMem_empty _ hy
  rw [zeroSeq, mem_snoc, hd, or_iff_left (ZFSet.notMem_empty z)]

/-- The trees of the sequences which begin with `0` and with `1` are incompatible in a poset of
trees of finite sequences which have nonempty members. -/
private theorem hasInvolution_trees {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : Symmetric Q (finSeqs ZFSet.omega) exchanges) {F : ZFSet.{u}}
    (he : laverSubtree F zeroSeq ∈ Q.P) (hs : ∀ T ∈ Q.P, ∃ t ∈ T, ∃ k, snoc t k ∈ T) :
    HasInvolution IsImage exchanges (laverSubtree F zeroSeq) N Q := by
  have := N.model
  have hl := exchange_isLevelwise.{u}
  have h01 := empty_ne_zfNat_one.{u}
  refine hasInvolution_of_symmetric (turns_isInvolution hl) hQ exchanges_mem he ?_
  rintro ⟨T, hT, h1, h2⟩
  obtain ⟨-, -, h1⟩ := (hQ.le _ _).mp h1
  obtain ⟨-, -, h2⟩ := (hQ.le _ _).mp h2
  obtain ⟨t, -, k, htk⟩ := hs T hT
  have hF := hQ.sub T hT htk
  have hfst {t i : ZFSet.{u}} (ht : t ∈ laverSubtree F zeroSeq) (htF : t ∈ finSeqs ZFSet.omega)
      (hi : ZFSet.pair ∅ i ∈ t) : i = ∅ := by
    rcases (ZFSet.mem_sep.mp ht).2 with h | h
    · exact (ZFSet.pair_inj.mp (mem_zeroSeq.mp (h hi))).2
    · exact (finSeqs_isFunction htF).2 _ _ _ hi (h (mem_zeroSeq.mpr rfl))
  have hne : (∅ : ZFSet.{u}) ∈ dom (snoc t k) := by
    have hd : dom t ∈ dom (snoc t k) := mem_dom.mpr ⟨k, mem_snoc.mpr (.inl rfl)⟩
    have ho := isOrdinal_omega.mem (finSeqs_dom_mem_omega hF)
    rcases (ho.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)) with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact (ZFSet.notMem_empty _ (h ▸ hd)).elim
    · exact h
  obtain ⟨i, hi⟩ := mem_dom.mp hne
  obtain rfl := hfst (h1 htk) hF hi
  obtain ⟨-, h3⟩ := (mem_img_turns hl).mp (h2 htk)
  have h4 : ZFSet.pair ∅ (zfNat 1) ∈ turn ZFSet.omega exchange (snoc t k) :=
    (mem_turn hl hF).mpr ⟨∅, hi, tr_exchange.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero,
      zfNat_mem_omega 1, .inl ⟨rfl, rfl, rfl⟩⟩⟩
  exact h01 (hfst h3 (turn_mem hl hF) h4).symm

private theorem zeroSeq_mem : zeroSeq.{u} ∈ finSeqs ZFSet.omega :=
  snoc_mem_finSeqs empty_mem_finSeqs_omega ZFSet.omega_zero

private theorem zeroSeq_mem_bin : zeroSeq.{u} ∈ rndBinSeqs :=
  snoc_mem_rndBinSeqs empty_mem_rndBinSeqs (mem_zfNat_two_iff.mpr (.inl rfl))

/-! ### Miller forcing -/

/-- The exchange of the first values is an involution of Miller forcing. -/
theorem hasInvolution_miller (N : CTM.{u}) : letI := N.model
    HasInvolution IsImage exchanges (laverSubtree (finSeqs ZFSet.omega) zeroSeq) N
      (millerPoset N.carrier) := by
  have := N.model
  refine hasInvolution_trees (miller_symmetric exchange_isLevelwise exchange_mem exchange_fix)
    (millerSubtree_le (mem_millerP.mp (millerPoset N.carrier).one_mem_P) zeroSeq_mem).mem_left
      fun T hT ↦ ?_
  obtain ⟨-, -, h0, -, h1, -⟩ := mem_millerP.mp hT
  obtain ⟨t, ht, -, h⟩ := h1 _ h0
  obtain ⟨k, -, -, h⟩ := h _ ZFSet.omega_zero
  exact ⟨t, ht, k, h⟩

/-! ### Laver forcing -/

private theorem laver_symmetric :
    Symmetric (laverPoset V) (finSeqs ZFSet.omega) exchanges := by
  have h := exchange_isLevelwise.{u}
  refine ⟨fun T hT ↦ (mem_laverP.mp hT).2.1, fun S T ↦ laverPoset_le_iff.trans
    (and_congr mem_laverP.symm (and_congr_left' mem_laverP.symm)), fun T hT ↦ ?_⟩
  have hL := mem_laverP.mp hT
  obtain ⟨hTV, hTF, h1, s, hs, h2, h3⟩ := mem_laverP.mp hT
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hR : exchanges.{u} ∈ V := exchanges_mem
  have hsF := hTF hs
  refine mem_laverP.mpr ⟨sep_mem_of_definable (by zfdef) hF, ZFSet.sep_subset, fun t ht m hm ↦ ?_,
    turn ZFSet.omega exchange s, (mem_img_turns h).mpr ⟨turn_mem h hsF,
      (turn_turn h hsF).symm ▸ hs⟩, fun t ht ↦ ?_, fun t ht hst n hn ↦ ?_⟩
  · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
    have hd := finSeqs_dom_mem_omega h4
    have hr := restrict_mem_finSeqs h4 ((isOrdinal_omega.mem hd).isTransitive _ hm)
      (isOrdinal_omega.isTransitive _ hd hm)
    exact (mem_img_turns h).mpr ⟨hr, IsLaverTree.prefix_mem hL h5 (turn_mem h hr)
      (turn_mono h hr h4 fun _ hz ↦ (mem_restrict.mp hz).1)⟩
  · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
    refine (h2 _ h5).imp (fun h6 ↦ ?_) fun h6 ↦ ?_
    · have h7 := turn_mono h (turn_mem h h4) hsF h6
      rwa [turn_turn h h4] at h7
    · have h7 := turn_mono h hsF (turn_mem h h4) h6
      rwa [turn_turn h h4] at h7
  · obtain ⟨h4, h5⟩ := (mem_img_turns h).mp ht
    have h6 := turn_mono h (turn_mem h hsF) h4 hst
    rw [turn_turn h hsF] at h6
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk, hnk, h7⟩ := h3 _ h5 h6 (zfNat (a + 1)) (zfNat_mem_omega _)
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
    have hab := zfNat_mem_iff.mp hnk
    have hij : Tr exchange (dom t) (zfNat.{u} b) (zfNat b) := by
      refine tr_exchange.mpr ⟨finSeqs_dom_mem_omega h4, hk, hk, .inr (.inr ⟨rfl, fun _ ↦
        ⟨fun he ↦ ?_, fun he ↦ ?_⟩⟩)⟩
      · have := zfNat_injective (a₁ := b) (a₂ := 0) he
        omega
      · have := zfNat_injective he
        omega
    refine ⟨_, hk, zfNat_mem_iff.mpr (by omega),
      (mem_img_turns h).mpr ⟨snoc_mem_finSeqs h4 hk, ?_⟩⟩
    rwa [turn_snoc h h4 hij]

/-- The exchange of the first values is an involution of Laver forcing. -/
theorem hasInvolution_laver (N : CTM.{u}) : letI := N.model
    HasInvolution IsImage exchanges (laverSubtree (finSeqs ZFSet.omega) zeroSeq) N
      (laverPoset N.carrier) := by
  have := N.model
  have hs : IsLaverStem (finSeqs ZFSet.omega.{u}) ∅ :=
    ⟨empty_mem_finSeqs_omega, fun _ _ ↦ .inr (ZFSet.empty_subset _),
      fun v hv _ N hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _,
        snoc_mem_finSeqs hv (ZFSet.omega_succ hn)⟩⟩
  refine hasInvolution_trees laver_symmetric (mem_laverP.mpr (isLaverTree_laverSubtree
    (mem_laverP.mp (laverPoset N.carrier).one_mem_P) hs zeroSeq_mem
      (ZFSet.empty_subset _)).1) fun T hT ↦ ?_
  obtain ⟨-, -, -, s, hs, -, h⟩ := mem_laverP.mp hT
  obtain ⟨k, -, -, h⟩ := h s hs (fun _ h ↦ h) _ ZFSet.omega_zero
  exact ⟨s, hs, k, h⟩

/-! ### Sacks forcing -/

private theorem turn_bin (hs : s ∈ rndBinSeqs.{u}) :
    turn ZFSet.omega exchange s ∈ rndBinSeqs := by
  have h := exchange_isLevelwise.{u}
  have hsF := rndBinSeqs_subset_finSeqs hs
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m', -, hf'⟩ := mem_finSeqs.mp (turn_mem h hsF)
  have hd : m' = m := by
    rw [← dom_eq_of_isFunc hf', dom_turn h hsF, dom_eq_of_isFunc hf]
  subst hd
  refine mem_finSeqs.mpr ⟨m', hm, fun z hz ↦ ?_, hf'.2⟩
  obtain ⟨n, hn, j, -, rfl⟩ := ZFSet.mem_prod.mp (hf'.1 hz)
  refine ZFSet.pair_mem_prod.mpr ⟨hn, ?_⟩
  obtain ⟨i, hi, hij⟩ := (mem_turn h hsF).mp hz
  have hi := (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  rw [mem_zfNat_two_iff] at hi ⊢
  have := (tr_exchange.mp hij).2.2.2
  grind

private theorem sacks_symmetric :
    Symmetric (sacksPoset V) (finSeqs ZFSet.omega) exchanges := by
  have h := exchange_isLevelwise.{u}
  refine ⟨fun T hT ↦ (mem_sacksP.mp hT).subset_finSeqs, fun S T ↦ sacksPoset_le_iff.trans
    (and_congr mem_sacksP.symm (and_congr_left' mem_sacksP.symm)), fun T hT ↦ ?_⟩
  obtain ⟨hTV, hTF, h0, h1, h2⟩ := mem_sacksP.mp hT
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hR : exchanges.{u} ∈ V := exchanges_mem
  have hBF {t : ZFSet.{u}} (ht : t ∈ T) := rndBinSeqs_subset_finSeqs (hTF ht)
  have h4 := empty_mem_finSeqs_omega.{u}
  have hsplit {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (hs : SacksSplit T t) :
      SacksSplit (img (finSeqs ZFSet.omega) exchanges T) (turn ZFSet.omega exchange t) := by
    have hb {i : ZFSet.{u}} (hi : i = ∅ ∨ i = zfNat 1) :
        snoc (turn ZFSet.omega exchange t) i ∈ img (finSeqs ZFSet.omega) exchanges T := by
      have hiw : i ∈ ZFSet.omega := by
        rcases hi with rfl | rfl
        exacts [ZFSet.omega_zero, zfNat_mem_omega 1]
      have hd := finSeqs_dom_mem_omega ht
      obtain ⟨j, hj⟩ := h.total _ hd i hiw
      have hj' : j = ∅ ∨ j = zfNat 1 := by
        have := (tr_exchange.mp hj).2.2.2
        grind
      have hjT : snoc t j ∈ T := by
        rcases hj' with rfl | rfl
        exacts [hs.1, hs.2]
      refine (mem_img_turns h).mpr ⟨snoc_mem_finSeqs (turn_mem h ht) hiw, ?_⟩
      rw [turn_snoc h (turn_mem h ht) (by rw [dom_turn h ht]; exact hj), turn_turn h ht]
      exact hjT
    exact ⟨hb (.inl rfl), hb (.inr rfl)⟩
  refine mem_sacksP.mpr ⟨sep_mem_of_definable (by zfdef) hF, fun t ht ↦ ?_, ?_,
    fun t ht v hv hvt ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨h5, h6⟩ := (mem_img_turns h).mp ht
    exact turn_turn h h5 ▸ turn_bin (hTF h6)
  · refine (mem_img_turns h).mpr ⟨h4, h1 _ h0 _ (turn_mem h h4) fun z hz ↦ ?_⟩
    have hf := turn_isFunc h ZFSet.omega_zero (A := ZFSet.omega)
      ⟨ZFSet.empty_subset _, fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
    obtain ⟨n, hn, -⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact (ZFSet.notMem_empty _ hn).elim
  · obtain ⟨h5, h6⟩ := (mem_img_turns h).mp ht
    exact (mem_img_turns h).mpr ⟨hv, h1 _ h6 _ (turn_mem h hv) (turn_mono h hv h5 hvt)⟩
  · obtain ⟨h5, h6⟩ := (mem_img_turns h).mp ht
    obtain ⟨v, hv, htv, hvs⟩ := h2 _ h6
    refine ⟨_, (mem_img_turns h).mpr ⟨turn_mem h (hBF hv), (turn_turn h (hBF hv)).symm ▸ hv⟩, ?_,
      hsplit (hBF hv) hvs⟩
    have h7 := turn_mono h (turn_mem h h5) (hBF hv) htv
    rwa [turn_turn h h5] at h7

/-- The exchange of the first values is an involution of Sacks forcing. -/
theorem hasInvolution_sacks (N : CTM.{u}) : letI := N.model
    HasInvolution IsImage exchanges (laverSubtree rndBinSeqs zeroSeq) N (sacksPoset N.carrier) := by
  have := N.model
  refine hasInvolution_trees sacks_symmetric (sacksSubtree_le
    (mem_sacksP.mp (sacksPoset N.carrier).one_mem_P) zeroSeq_mem_bin).mem_left fun T hT ↦ ?_
  obtain ⟨-, -, h0, -, h1⟩ := mem_sacksP.mp hT
  obtain ⟨t, ht, -, h⟩ := h1 _ h0
  exact ⟨t, ht, _, h.1⟩

/-! ### The models -/

/-- An iterand which is a definable poset is determined by the model. -/
theorem isDetermined_of_eq {M : CTM.{u}} {κ : ZFSet.{u}} {A : CSIterSpec M κ}
    (Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ForcingPoset V)
    (h : Supplies A fun N R ↦ letI := N.model; R = Q N.carrier) : IsDetermined A := by
  classical
  refine ⟨fun V ↦ if h : TransitiveModel V then (@Q V h).P else ∅,
    fun V ↦ if h : TransitiveModel V then (@Q V h).le else ∅, h.mono fun N R h ↦ ?_⟩
  have := N.model
  subst h
  constructor <;> simp only [dite_eq_left this]

/-- **The unpredictability principle in the Miller models without Souslin trees**, with
`𝔰, 𝔟, cov(ℳ), non(ℳ) = ℵ₁` and `𝔡 > ℵ₁`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_miller_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  exists_unpredictable (exists_miller_noTree power)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
    (fun _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)
    (fun _ ↦ isDetermined_of_eq millerPoset supplies_miller) isImage_def
    (fun M ↦ have := M.model; exchanges_mem)
    (fun M ↦ have := M.model; laverSubtree_mem (finSeqs_mem_of_mem omega_mem)
      (trans (finSeqs_mem_of_mem omega_mem) zeroSeq_mem))
    fun _ ↦ supplies_miller.mono fun N _ h ↦ h ▸ hasInvolution_miller N

/-- **The unpredictability principle in the Laver models without Souslin trees**, with
`𝔰, cov(ℳ) = ℵ₁`, `𝔟, 𝔡, non(ℳ) > ℵ₁` and Borel's conjecture, and with either value of
`2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_laver_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  exists_unpredictable (exists_laver_noTree power)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)
    (fun _ ↦ isDetermined_of_eq laverPoset supplies_laver) isImage_def
    (fun M ↦ have := M.model; exchanges_mem)
    (fun M ↦ have := M.model; laverSubtree_mem (finSeqs_mem_of_mem omega_mem)
      (trans (finSeqs_mem_of_mem omega_mem) zeroSeq_mem))
    fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ hasInvolution_laver N

/-- **The unpredictability principle in the Sacks models without Souslin trees**, with
`𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) = ℵ₁` and a partition of Cantor space into `ℵ₁` closed sets, and with
either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_sacks_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  exists_unpredictable (exists_sacks_noTree power)
    (fun _ ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks)
    (fun _ ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (fun _ ↦ isDetermined_of_eq sacksPoset supplies_sacks) isImage_def
    (fun M ↦ have := M.model; exchanges_mem)
    (fun M ↦ have := M.model; laverSubtree_mem rndBinSeqs_mem
      (trans rndBinSeqs_mem zeroSeq_mem_bin))
    fun _ ↦ supplies_sacks.mono fun N _ h ↦ h ▸ hasInvolution_sacks N

end TopologyByExample.Forcing.Unpredictable
