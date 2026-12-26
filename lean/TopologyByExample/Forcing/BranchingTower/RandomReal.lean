/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.TrivialGluing.Embedding
public import TopologyByExample.Forcing.TrivialGluing.RandomSpec
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.RandomCichonBase
import TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.FSRandom.Real
import TopologyByExample.Forcing.FSRandom.TreeSpec
import TopologyByExample.Forcing.TrivialGluing.RandomTrees
import Mathlib.Algebra.Order.Ring.Star

/-!
# The random real, bounding and Souslin trees

Random forcing for one real, presented as the poset of the binary trees of positive measure, adds a
real which lies in no null set coded in the ground model. Hence the reals of the ground model form a
meagre set in the extension. The poset gives bounding extensions, since this is known for the
equivalent poset `randomPoset` with the index set `ω`, and it preserves Souslin trees, since it is
`σ`-linked.

* `makesMeagre_randomTrees`, `givesBounding_randomTrees`, `preservesSouslin_randomTrees`: the
  properties of the poset.
* `supplies_random_makesMeagre`, `supplies_random_givesBounding`,
  `supplies_random_preservesSouslin`, `randomSpec_small`: the properties of the iterands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing PartitionForcing PartitionForcing.Different

/-! ### The random real -/

section Real

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A tree in the model of positive measure contains a condition. -/
private theorem exists_condition {T : ZFSet.{u}} (hT : T ∈ N) (h : rndIsTree T)
    (hp : 0 < fsRndMeas T) : ∃ S ∈ randomTreesP N, S ⊆ T := by
  rw [fsRndMeas_eq_rndMeas] at hp
  exact ⟨rndPrune T, mem_randomTreesP.mpr ⟨rndPrune_mem hT, rndPrune_isPrunedTree_of_pos h hp,
    (rndMeas_rndPrune h).symm ▸ hp⟩, ZFSet.sep_subset⟩

/-- A condition decides each digit after an extension. -/
private theorem exists_digit {T : ZFSet.{u}} (hT : T ∈ randomTreesP N) (n : ℕ) :
    ∃ S ∈ randomTreesP N, S ⊆ T ∧ ∃ b ∈ zfNat.{u} 2, S ⊆ fsRndBitTree (zfNat n) b := by
  obtain ⟨hTN, hTp, hTm⟩ := mem_randomTreesP.mp hT
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have key {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2)
      (hp : 0 < fsRndMeas (T ∩ fsRndBitTree (zfNat n) b)) :
      ∃ S ∈ randomTreesP N, S ⊆ T ∧ ∃ b ∈ zfNat.{u} 2, S ⊆ fsRndBitTree (zfNat n) b := by
    have hbN : b ∈ N := trans (trans omega_mem (zfNat_mem_omega 2)) hb
    obtain ⟨S, hS, h⟩ := exists_condition (inter_mem hTN
      (fsRndBitTree_mem (trans omega_mem (zfNat_mem_omega n)) hbN))
      (rndIsTree_inter hTp.1 (fsRndBitTree_isPrunedTree n hb).1) hp
    exact ⟨S, hS, fun s hs ↦ (ZFSet.mem_inter.mp (h hs)).1, b, hb,
      fun s hs ↦ (ZFSet.mem_inter.mp (h hs)).2⟩
  by_contra hno
  have h2 := not_lt.mp fun h ↦ hno (key h0 h)
  have h3 := not_lt.mp fun h ↦ hno (key h1 h)
  have h4 := fsRndMeas_le_add_bitTree hTp.1 n
  rw [← fsRndMeas_eq_rndMeas] at hTm
  linarith

/-- A condition is contained after an extension in a tree of a null code. -/
private theorem exists_avoids {T c : ZFSet.{u}} (hT : T ∈ randomTreesP N) (hc : IsNullCodeIn N c) :
    ∃ S ∈ randomTreesP N, S ⊆ T ∧ ∃ k : ℕ, S ⊆ apply c (zfNat k) := by
  obtain ⟨hTN, hTp, hTm⟩ := mem_randomTreesP.mp hT
  rw [← fsRndMeas_eq_rndMeas] at hTm
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hTm
  have hcf := ((mem_funsIn omega_mem (powersetIn_mem rndBinSeqs_mem)).mp hc.1).2
  have hU : apply c (zfNat k) ∈ N := ((mem_powersetIn rndBinSeqs_mem).mp
    (apply_mem_codomain hcf (zfNat_mem_omega k))).1
  have hm : (k : ℝ) / ((k : ℝ) + 1) ≤ fsRndMeas (apply c (zfNat k)) := by
    unfold fsRndMeas
    refine le_ciInf fun n ↦ ?_
    have h1 := (hc.2 k).2 n
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h2 : ((k * 2 ^ n : ℕ) : ℝ) ≤
        (((k + 1) * (cantorLevelSet (apply c (zfNat k)) n).card : ℕ) : ℝ) := by exact_mod_cast h1
    push_cast at h2
    linarith
  have hp : 0 < fsRndMeas (T ∩ apply c (zfNat k)) := by
    have h1 := fsRndMeas_inter_ge_sub T (apply c (zfNat k))
    have h2 : (1 : ℝ) - (k : ℝ) / ((k : ℝ) + 1) = 1 / ((k : ℝ) + 1) := by
      field_simp
      ring
    linarith
  obtain ⟨S, hS, h⟩ := exists_condition (inter_mem hTN hU)
    (rndIsTree_inter hTp.1 (hc.2 k).1.1) hp
  exact ⟨S, hS, fun s hs ↦ (ZFSet.mem_inter.mp (h hs)).1, k,
    fun s hs ↦ (ZFSet.mem_inter.mp (h hs)).2⟩

/-- No condition decides a digit in two ways. -/
private theorem digit_unique {T b b' : ZFSet.{u}} (hT : T ∈ randomTreesP N) {n : ℕ}
    (hb : b ∈ zfNat.{u} 2) (hb' : b' ∈ zfNat.{u} 2) (h : T ⊆ fsRndBitTree (zfNat n) b)
    (h' : T ⊆ fsRndBitTree (zfNat n) b') : b = b' := by
  obtain ⟨-, -, hTm⟩ := mem_randomTreesP.mp hT
  have key (h0 : T ⊆ fsRndBitTree (zfNat n) ∅) (h1 : T ⊆ fsRndBitTree (zfNat n) (zfNat 1)) :
      False := by
    have h2 := fsRndMeas_fsRndBitTree_disjoint.{u} n
    rw [fsRndMeas_eq_rndMeas] at h2
    have h3 : rndMeas T ≤ 0 := h2 ▸ rndMeas_mono fun s hs ↦ ZFSet.mem_inter.mpr ⟨h0 hs, h1 hs⟩
    linarith
  rcases eq_zero_or_one_of_mem_two hb with rfl | rfl <;>
    rcases eq_zero_or_one_of_mem_two hb' with rfl | rfl
  exacts [rfl, (key h h').elim, (key h' h).elim, rfl]

/-- The real given by a filter: the digits which are decided by its members. -/
private noncomputable def realOf (g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n b ↦ ∃ T ∈ g, ∀ t ∈ T, n ∈ dom t → ZFSet.pair n b ∈ t) ZFSet.omega
    (zfNat.{u} 2)

end Real

section Generic

variable {N : CTM.{u}} {H : Set ZFSet.{u}} (hH : IsGeneric (randomTrees N.carrier) H)

include hH

private theorem mem_realOf {n : ℕ} {b : ZFSet.{u}} :
    ZFSet.pair (zfNat n) b ∈ realOf (genericSet (randomTrees N.carrier) H) ↔
      b ∈ zfNat.{u} 2 ∧ ∃ T ∈ H, T ⊆ fsRndBitTree (zfNat n) b := by
  have hB {T : ZFSet.{u}} (hT : T ∈ H) : T ⊆ rndBinSeqs := randomTreesP_subset (hH.subset hT)
  constructor
  · intro h
    obtain ⟨m, -, b', hb, he, T, hT, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hT := (mem_genericSet hH.subset).mp hT
    exact ⟨hb, T, hT, fun t ht ↦ ZFSet.mem_sep.mpr ⟨hB hT ht, h t ht⟩⟩
  · rintro ⟨hb, T, hT, h⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, b, hb, rfl, T,
      (mem_genericSet hH.subset).mpr hT, fun t ht ↦ (ZFSet.mem_sep.mp (h ht)).2⟩

private theorem realOf_isFunc : ZFSet.IsFunc ZFSet.omega (zfNat.{u} 2)
    (realOf (genericSet (randomTrees N.carrier) H)) := by
  have hP := randomTreesP_mem N.carrier
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨n, hn, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hnN : zfNat.{u} n ∈ N.carrier := trans omega_mem hn
    have h2 : zfNat.{u} 2 ∈ N.carrier := trans omega_mem (zfNat_mem_omega 2)
    obtain ⟨S, hS, ⟨b, hb, h⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem
      (Q := fun S ↦ ∃ b ∈ zfNat.{u} 2, ∀ t ∈ S, n ∈ {k : ℕ | zfNat k ∈ dom t} →
        ZFSet.pair (zfNat n) b ∈ t) (by
          change Definable1 N.carrier fun S ↦ ∃ b ∈ zfNat.{u} 2, ∀ t ∈ S, zfNat n ∈ dom t →
            ZFSet.pair (zfNat n) b ∈ t
          zfdef) fun T hT _ ↦ by
        obtain ⟨S, hS, hST, b, hb, h⟩ := exists_digit hT n
        exact ⟨S, hS, (randomTrees_le _).mpr ⟨hS, hT, hST⟩, b, hb,
          fun t ht ↦ (ZFSet.mem_sep.mp (h ht)).2⟩
    have hb' := (mem_realOf hH).mpr ⟨hb, S, hS, fun t ht ↦ ZFSet.mem_sep.mpr
      ⟨randomTreesP_subset (hH.subset hS) ht, h t ht⟩⟩
    refine ⟨b, hb', fun c hc ↦ ?_⟩
    obtain ⟨hc2, T, hT, hTc⟩ := (mem_realOf hH).mp hc
    obtain ⟨-, S', hS', hSb⟩ := (mem_realOf hH).mp hb'
    obtain ⟨R, hR, hRT, hRS⟩ := hH.directed hT hS'
    exact digit_unique (hH.subset hR) hc2 hb
      (fun _ h ↦ hTc (((randomTrees_le _).mp hRT).2.2 h))
      fun _ h ↦ hSb (((randomTrees_le _).mp hRS).2.2 h)

/-- The real is a branch of the members of the filter. -/
private theorem realOf_inTreeBody {T : ZFSet.{u}} (hT : T ∈ H) :
    InTreeBody (realOf (genericSet (randomTrees N.carrier) H)) T := by
  intro s hs hsr
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  -- a condition which decides the first digits
  have key : ∀ m ≤ n, ∃ S ∈ H, S ⊆ T ∧ ∀ i < m, ∀ t ∈ S, zfNat i ∈ dom t →
      ∀ b, ZFSet.pair (zfNat i) b ∈ s → ZFSet.pair (zfNat i) b ∈ t := by
    intro m
    induction m with
    | zero => exact fun _ ↦ ⟨T, hT, fun _ h ↦ h, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
    | succ m ih =>
      intro hm
      obtain ⟨S, hS, hST, h⟩ := ih (by omega)
      obtain ⟨b, hb, hbu⟩ := hsf.2 _ (zfNat_mem_iff.mpr (show m < n by omega))
      obtain ⟨-, S', hS', h'⟩ := (mem_realOf hH).mp (hsr hb)
      obtain ⟨R, hR, hRS, hRS'⟩ := hH.directed hS hS'
      have h1 := ((randomTrees_le _).mp hRS).2.2
      have h2 := ((randomTrees_le _).mp hRS').2.2
      refine ⟨R, hR, fun _ h ↦ hST (h1 h), fun i hi t ht hit c hc ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact h i hi t (h1 ht) hit c hc
      · exact hbu c hc ▸ (ZFSet.mem_sep.mp (h' (h2 ht))).2 hit
  obtain ⟨S, hS, hST, h⟩ := key n le_rfl
  obtain ⟨-, hSp, hSm⟩ := mem_randomTreesP.mp (hH.subset hS)
  -- the condition has a member of the given length
  obtain ⟨k, hk⟩ := (rndMeas_pos_iff S).mp hSm
  obtain ⟨v, hv⟩ : (rndLevelSet S n).Nonempty := by
    rw [← Finset.card_pos]
    refine Nat.pos_of_ne_zero fun h0 ↦ ?_
    have := hk n
    rw [h0, Nat.mul_zero] at this
    exact absurd this (Nat.not_le.mpr (by positivity))
  have hvS := mem_rndLevelSet.mp hv
  have hvf := rndOfFinBool_isFunc.{u} v
  have hsub : s ⊆ rndOfFinBool.{u} v := fun z hz ↦ by
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
    obtain ⟨i, hin, rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact h i hin _ hvS ((dom_eq_of_isFunc hvf).symm ▸ hi) b hz
  have he : s = rndOfFinBool.{u} v := ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hz, fun hz ↦ by
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hvf.1 hz)
    obtain ⟨c, hc, -⟩ := hsf.2 i hi
    exact (isFunction_of_isFunc hvf).2 _ _ _ hz (hsub hc) ▸ hc⟩
  exact hST (he ▸ hvS)

/-- The real lies in no null set coded in the ground model. -/
private theorem realOf_avoids {c : ZFSet.{u}} (hc : IsNullCodeIn N.carrier c) :
    ¬ InNullCode (realOf (genericSet (randomTrees N.carrier) H)) c := by
  have hω := omega_mem (M := N.carrier)
  have hB := powersetIn_mem (rndBinSeqs_mem (M := N.carrier))
  obtain ⟨hcN, hcf⟩ := (mem_funsIn hω hB).mp hc.1
  obtain ⟨S, hS, ⟨k, hk, U, -, hkU, h⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem
    (Q := fun S ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ U ∈ powersetIn N.carrier rndBinSeqs.{u},
      ZFSet.pair k U ∈ c ∧ S ⊆ U) (by zfdef) fun T hT _ ↦ by
        obtain ⟨S, hS, hST, k, h⟩ := exists_avoids hT hc
        have hk := zfNat_mem_omega.{u} k
        exact ⟨S, hS, (randomTrees_le _).mpr ⟨hS, hT, hST⟩, _, hk, _, apply_mem_codomain hcf hk,
          pair_apply_mem (isFunction_of_isFunc hcf) ((dom_eq_of_isFunc hcf).symm ▸ hk), h⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hcf) hkU
  exact fun hn ↦ hn k fun s hs hsr ↦ h (realOf_inTreeBody hH hS s hs hsr)

end Generic

/-- **Random forcing makes the reals of the ground model a meagre set.** -/
theorem makesMeagre_randomTrees (N : CTM.{u}) : MakesMeagre N (randomTrees N.carrier) := by
  intro H hH
  have := (N.extend _ hH).model
  have hsub := subset_genericExtension (randomTrees N.carrier) hH.one_mem
  have h2 : zfNat.{u} 2 ∈ (N.extend _ hH).carrier := trans omega_mem (zfNat_mem_omega 2)
  have hg : genericSet (randomTrees N.carrier) H ∈ (N.extend _ hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  let r := realOf (genericSet (randomTrees N.carrier) H)
  have hr : r ∈ (N.extend _ hH).carrier := pairSep_mem (by zfdef) omega_mem h2
  have hrf : ZFSet.IsFunc ZFSet.omega (zfNat.{u} 2) r := realOf_isFunc hH
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  obtain ⟨c, hc, hcf, -, hca⟩ := exists_xorRothCode
    (M := (N.extend _ hH).carrier) (hsub hπ) hπi hr hrf
  have hcn := isFunction_of_isFunc hcf
  have hck (k : ℕ) : ZFSet.pair (zfNat.{u} k) (xorRothTree π r (zfNat k)) ∈ c :=
    hca k ▸ pair_apply_mem hcn ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_omega k)
  refine ⟨ran c, ran_mem hc, isCountableIn_of_hasSurjectionIn (ran_mem hc) omega_mem
    ⟨c, hc, ⟨fun z hz ↦ ?_, hcf.2⟩, fun T hT ↦ ?_⟩ isCountableIn_omega, fun T hT ↦ ?_,
    fun x hx ↦ ?_⟩
  · obtain ⟨k, hk, T, -, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hz⟩⟩
  · obtain ⟨k, hk⟩ := mem_ran.mp hT
    exact ⟨k, (ZFSet.pair_mem_prod.mp (hcf.1 hk)).1, hk⟩
  · obtain ⟨k, hkT⟩ := mem_ran.mp hT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcf.1 hkT)).1
    rw [← apply_eq_of_mem hcn hkT, hca k]
    exact xorRothTree_isNowhereDense hπi hrf (zfNat_mem_omega k)
  · obtain ⟨hxN, hxf⟩ := mem_cantorRealsIn.mp hx
    obtain ⟨d, -, -, hd, hda⟩ := exists_xorRothCode hπ hπi hxN hxf
    have h := realOf_avoids hH hd
    unfold InNullCode at h
    push Not at h
    obtain ⟨k, hk⟩ := h
    rw [hda k] at hk
    exact ⟨_, mem_ran.mpr ⟨_, hck k⟩, xorRothTree_inTreeBody_symm hrf hxf hk⟩

/-! ### Bounding extensions and Souslin trees -/

section Push

variable {W : CTM.{u}} {Q' Q : ForcingPoset W.carrier} {I : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- A generic filter for a dense part generates one for the whole poset, with an extension which is
not smaller. -/
theorem exists_generic_of_embedding (h : DenseEmbedding Q' Q I) (hH : IsGeneric Q' H) :
    ∃ K, ∃ hK : IsGeneric Q K, (W.extend _ hH).carrier ⊆ (W.extend _ hK).carrier := by
  have hI := h.mem
  have hP := Q.P_mem
  have hP' := Q'.P_mem
  have hl := Q.le_mem
  let K : Set ZFSet.{u} := {c | ∃ T ∈ H, ∃ d, ZFSet.pair T d ∈ I ∧ Q.Le d c}
  have hK : IsGeneric Q K := by
    refine ⟨⟨fun c ⟨_, _, _, _, hd⟩ ↦ hd.mem_right, ?_, fun {c c'} ⟨T, hT, d, hd, h1⟩ _ h2 ↦
      ⟨T, hT, d, hd, h1.trans h2⟩, fun {c c'} ⟨T, hT, d, hd, h1⟩ ⟨T', hT', d', hd', h2⟩ ↦ ?_⟩,
      fun D hD hDd ↦ ?_⟩
    · obtain ⟨d, hd⟩ := h.total _ Q'.one_mem_P
      exact ⟨_, hH.one_mem, d, hd, Q.le_one _ (h.sub _ _ hd).2⟩
    · obtain ⟨R, hR, h3, h4⟩ := hH.directed hT hT'
      obtain ⟨e, he⟩ := h.total R h3.mem_left
      exact ⟨e, ⟨R, hR, e, he, Q.le_refl _ (h.sub _ _ he).2⟩,
        ((h.le_iff _ _ _ _ he hd).mp h3).trans h1, ((h.le_iff _ _ _ _ he hd').mp h4).trans h2⟩
    · obtain ⟨T, hT, ⟨c, hc, d, -, hd, hdc⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem
        (Q := fun T ↦ ∃ c ∈ D, ∃ d ∈ Q.P, ZFSet.pair T d ∈ I ∧ ZFSet.pair d c ∈ Q.le)
        (by zfdef) fun S hS _ ↦ by
          obtain ⟨d, hd⟩ := h.total S hS
          obtain ⟨c, hc, hcd⟩ := hDd d (h.sub _ _ hd).2
          obtain ⟨T, e, he, hec⟩ := h.dense c hcd.mem_left
          exact ⟨T, (h.sub _ _ he).1, (h.le_iff _ _ _ _ he hd).mpr (hec.trans hcd), c, hc, e,
            hec.mem_left, he, hec⟩
      exact ⟨c, ⟨T, hT, d, hd, hdc⟩, hc⟩
  refine ⟨K, hK, ?_⟩
  have hsub := subset_genericExtension Q hK.one_mem
  have hg : genericSet Q K ∈ (W.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  refine genericExtension_subset_of_mem Q' hH.subset hsub ?_
  have he : genericSet Q' H = ZFSet.sep (fun T ↦ ∃ c ∈ genericSet Q K, ZFSet.pair T c ∈ I)
      Q'.P := by
    ext T
    rw [mem_genericSet hH.subset, ZFSet.mem_sep]
    constructor
    · intro hT
      obtain ⟨d, hd⟩ := h.total T (hH.subset hT)
      exact ⟨hH.subset hT, d, (mem_genericSet hK.subset).mpr
        ⟨T, hT, d, hd, Q.le_refl _ (h.sub _ _ hd).2⟩, hd⟩
    · rintro ⟨hTP, c, hc, hTc⟩
      obtain ⟨S, hS, d, hd, hdc⟩ := (mem_genericSet hK.subset).mp hc
      exact hH.upward hS hTP ((h.le_iff _ _ _ _ hd hTc).mpr hdc)
  have hI' : I ∈ (W.extend _ hK).carrier := hsub hI
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hsub hP')

end Push

/-- A ccc extension is bounding if each new function of natural numbers is eventually dominated by
one of the ground model. -/
theorem bounding_of_hasCCC {W : CTM.{u}} {Q : ForcingPoset W.carrier} (hQ : HasCCC W.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    (h : ∀ g ∈ omegaFunsIn (W.extend _ hG).carrier, ∃ f ∈ omegaFunsIn W.carrier,
      EventuallyLe g f) : Bounding W.carrier (W.extend _ hG).carrier := by
  intro X hX f hf hff
  have hω := omega_mem (M := W.carrier)
  have hsub := subset_genericExtension Q hG.one_mem
  have hfn := isFunction_of_isFunc hff
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := ccc_countable_approx W Q hQ hG hω hX hf hff
  let C := ZFSet.sUnion (ran Φ)
  obtain ⟨j, hj, hji⟩ : HasInjectionIn W.carrier C ZFSet.omega :=
    hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hΦ hΦf hΦd
      fun x hx ↦ (hΦc x hx).2
  have hjn := isFunction_of_isFunc hji.1
  have hfC {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply f n ∈ C :=
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hΦf (hΦd.symm ▸ hn)⟩, hΦm n hn⟩
  have hCX : C ⊆ X := fun x hx ↦ by
    obtain ⟨B, hB, hxB⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := mem_ran.mp hB
    exact (hΦc n (hΦd ▸ mem_dom.mpr ⟨B, hn⟩)).1 ((apply_eq_of_mem hΦf hn).symm ▸ hxB)
  have hjC {x : ZFSet.{u}} (hx : x ∈ C) : ZFSet.pair x (apply j x) ∈ j :=
    pair_apply_mem hjn ((dom_eq_of_isFunc hji.1).symm ▸ hx)
  -- the numbers of the values
  let g := ZFSet.pairSep (fun n a ↦ ∃ x ∈ X, ZFSet.pair n x ∈ f ∧ ZFSet.pair x a ∈ j) ZFSet.omega
    ZFSet.omega
  have hXW : X ∈ (W.extend _ hG).carrier := hsub hX
  have hjW : j ∈ (W.extend _ hG).carrier := hsub hj
  have hg : g ∈ (W.extend _ hG).carrier := pairSep_mem (by zfdef) omega_mem omega_mem
  have hfp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply f n) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hn)
  have hgi {n a : ZFSet.{u}} : ZFSet.pair n a ∈ g ↔ n ∈ ZFSet.omega ∧ a = apply j (apply f n) := by
    constructor
    · intro h
      obtain ⟨n', hn, a', -, he, x, -, h1, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, by rw [apply_eq_of_mem hfn h1, apply_eq_of_mem hjn h2]⟩
    · rintro ⟨hn, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, apply_mem_codomain hji.1 (hfC hn), rfl, _,
        hCX (hfC hn), hfp hn, hjC (hfC hn)⟩
  have hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, hgi.mpr ⟨hn, rfl⟩, fun a ha ↦ (hgi.mp ha).2⟩⟩
    obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
  have hga {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply g n = apply j (apply f n) :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) (hgi.mpr ⟨hn, rfl⟩)
  obtain ⟨d, hd, m, hm, hdm⟩ := h g (mem_omegaFunsIn.mpr ⟨hg, hgf⟩)
  obtain ⟨hd, hdf⟩ := mem_omegaFunsIn.mp hd
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  -- a bound for the first values
  choose! v hv using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega.{u} n))
  choose! w hw using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hdf (zfNat_mem_omega.{u} n))
  let c := (Finset.range m).sup v
  have hc : zfNat.{u} c ∈ W.carrier := TransitiveModel.trans hω (zfNat_mem_omega c)
  let S := ZFSet.pairSep (fun n x ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair x a ∈ j ∧
    ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ d ∧ (a ⊆ b ∨ a ⊆ zfNat c)) ZFSet.omega X
  have hS : S ∈ W.carrier := pairSep_mem (by zfdef) hω hX
  have hSi {n x : ZFSet.{u}} (h : ZFSet.pair n x ∈ S) : ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair x a ∈ j ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ d ∧ (a ⊆ b ∨ a ⊆ zfNat c) := by
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨S, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
  · refine Set.Finite.of_finite_image (f := fun x ↦ apply j x)
      (((Finset.range (max (w n) c + 1)).finite_toSet.image zfNat.{u}).subset ?_) ?_
    · rintro _ ⟨x, hx, rfl⟩
      obtain ⟨a, ha, hxa, b, -, hnb, h⟩ := hSi hx
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hdf) hnb).symm.trans (hw n)
      refine ⟨a, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), (apply_eq_of_mem hjn hxa).symm⟩
      rcases h with h | h <;> have := zfNat_subset_iff.mp h <;> omega
    · intro x hx y hy hxy
      obtain ⟨a, ha, hxa, -⟩ := hSi hx
      obtain ⟨a', -, hya, -⟩ := hSi hy
      replace hxy : apply j x = apply j y := hxy
      rw [apply_eq_of_mem hjn hxa, apply_eq_of_mem hjn hya] at hxy
      exact hji.2 x (ZFSet.pair_mem_prod.mp (hji.1.1 hxa)).1 y
        (ZFSet.pair_mem_prod.mp (hji.1.1 hya)).1 a ha hxa (hxy ▸ hya)
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain rfl := apply_eq_of_mem hfn hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ZFSet.mem_pairSep.mpr ⟨_, hn, _, hx, rfl, _, apply_mem_codomain hji.1 (hfC hn),
      hjC (hfC hn), _, apply_mem_codomain hdf hn,
        pair_apply_mem (isFunction_of_isFunc hdf) ((dom_eq_of_isFunc hdf).symm ▸ hn), ?_⟩
    rw [← hga hn]
    by_cases hmn : m ≤ n
    · exact .inl (hdm _ hn (zfNat_subset_iff.mpr hmn))
    · rw [hv n]
      exact .inr (zfNat_subset_iff.mpr (Finset.le_sup (f := v)
        (Finset.mem_range.mpr (not_le.mp hmn))))

/-- **Random forcing gives bounding extensions.** -/
theorem givesBounding_randomTrees (N : CTM.{u}) : GivesBounding N (randomTrees N.carrier) := by
  intro H hH
  obtain ⟨K, hK, hsub⟩ := exists_generic_of_embedding (denseEmbedding N.carrier) hH
  have h := bounding_of_hasCCC (randomPoset_hasCCC omega_mem fun _ h ↦ h) hK
    (randomPoset_omega_omega_bounding N omega_mem (fun _ h ↦ h) hK)
  exact fun X hX f hf ↦ h X hX f (hsub hf)

/-- **Random forcing preserves Souslin trees.** -/
theorem preservesSouslin_randomTrees (N : CTM.{u}) :
    PreservesSouslin N (randomTrees N.carrier) := by
  have hs := (separable_randomTrees N).sigmaLinkedIn
  obtain ⟨L, hL, h1, h2⟩ := id hs
  exact preservesSouslin_of_linked hs.isProperIn omega_mem isCountableIn_omega hL h1
    fun n hn p hp q hq hpn hqn ↦ h2 n hn p hp q hq hpn hqn

/-! ### The iterands -/

variable (M : CTM.{u})

/-- The iterands of random forcing make the reals of the preceding model meagre. -/
theorem supplies_random_makesMeagre : Supplies (randomSpec M) MakesMeagre :=
  (supplies_random M).mono fun N _ h ↦ h ▸ makesMeagre_randomTrees N

/-- The iterands of random forcing give bounding extensions. -/
theorem supplies_random_givesBounding : Supplies (randomSpec M) GivesBounding :=
  (supplies_random M).mono fun N _ h ↦ h ▸ givesBounding_randomTrees N

/-- The iterands of random forcing preserve Souslin trees. -/
theorem supplies_random_preservesSouslin : Supplies (randomSpec M) PreservesSouslin :=
  (supplies_random M).mono fun N _ h ↦ h ▸ preservesSouslin_randomTrees N

/-- The names of the conditions of random forcing are small. -/
theorem randomSpec_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (randomSpec M).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  exact (randomDescribed M.carrier).names_small hcc hs (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
      (rndBinSeqs_subset_finSeqs (randomDescribed_X M.carrier ▸ ht)))
    (randomDescribed_X M.carrier ▸ hasInjectionIn_trans hB hBf h1
      (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))

end TopologyByExample.Forcing.BranchingTower
