/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Bridge
import all TopologyByExample.Forcing.CohenPairs.Bridge
import all TopologyByExample.Forcing.Bridge.CantorTreeCoding
import TopologyByExample.Forcing.Layer011

/-!
# Encoding a Luzin set on pairs as an array

Choose ω₁ distinct members and record their bits in the array. A dense
relation on pairs of strings defines a dense open union of rectangles.
The exceptions for the complement give the required exceptions for the
array. This proves the converse to the decoding theorem in the universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CohenPairs

open Set Cardinal CantorTree CohenSymmetry

private def misses (R : ZFSet.{0}) : Set (X × X) :=
  {p | ¬ ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs,
    ZFSet.pair s t ∈ R ∧ p.1 ∈ basic s ∧ p.2 ∈ basic t}

private theorem isClosed_misses (R : ZFSet.{0}) : IsClosed (misses R) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_)
  obtain ⟨s, hs, t, ht, hst, hx, hy⟩ := not_not.mp hp
  exact ⟨basic s ×ˢ basic t, fun _ h he ↦ he ⟨s, hs, t, ht, hst, h.1, h.2⟩,
    (isOpen_basic hs).prod (isOpen_basic ht), hx, hy⟩

private theorem nowhere_dense_misses {R : ZFSet.{0}} (hd : DenseRelation rndBinSeqs R) :
    IsNowhereDense (misses R) := by
  refine (isClosed_misses R).isNowhereDense_iff.mpr (eq_empty_iff_forall_notMem.mpr ?_)
  rintro ⟨x, y⟩ h
  obtain ⟨A, B, ha, hb, hx, hy, hab⟩ := isOpen_prod_iff.mp isOpen_interior x y h
  obtain ⟨m, hm⟩ := exists_initial ha hx
  obtain ⟨n, hn⟩ := exists_initial hb hy
  obtain ⟨s, hs, t, ht, hms, hnt, hst⟩ := hd _ (initial_mem x m) _ (initial_mem y n)
  obtain ⟨u, hu⟩ := exists_branch hs
  obtain ⟨v, hv⟩ := exists_branch ht
  have hmem : (u, v) ∈ A ×ˢ B :=
    ⟨hm (fun _ hp ↦ hu (hms hp)), hn (fun _ hp ↦ hv (hnt hp))⟩
  exact interior_subset (hab hmem) ⟨s, hs, t, ht, hst, hu, hv⟩

private def array (x : I → X) : ZFSet.{0} :=
  ZFSet.sep (fun p ↦ ∃ i n b, p = ZFSet.pair (ZFSet.pair (index i) n) b ∧
    ZFSet.pair n b ∈ cantor.enc (x i))
    (ZFSet.prod (ZFSet.prod (aleph1In U) ZFSet.omega) (zfNat 2))

private theorem bit_array {x : I → X} {i : I} {n b : ZFSet.{0}} :
    Bit (array x) (index i) n b ↔ ZFSet.pair n b ∈ cantor.enc (x i) := by
  constructor
  · intro h
    obtain ⟨-, j, m, c, he, hmc⟩ := ZFSet.mem_sep.mp h
    obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hij, rfl⟩ := ZFSet.pair_inj.mp hp
    exact index_injective hij ▸ hmc
  intro h
  obtain ⟨hn, hb⟩ := ZFSet.pair_mem_prod.mp ((isFunc_cantor (x i)).1 h)
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨index_mem i, hn⟩, hb⟩, i, n, b, rfl, h⟩

private theorem exists_index {i : ZFSet.{0}} (hi : i ∈ aleph1In U) :
    ∃ j : I, index j = i := by
  obtain ⟨j, hj⟩ := aleph1InUnivOrderIso.surjective ⟨i, hi⟩
  exact ⟨j, congrArg Subtype.val hj⟩

private theorem valid_array (x : I → X) : Valid ZFSet.omega (aleph1In U) (array x) := by
  intro i hi n _ b _ c _ hb hc
  obtain ⟨j, rfl⟩ := exists_index hi
  exact (isFunction_of_isFunc (isFunc_cantor (x j))).2 _ _ _ (bit_array.mp hb) (bit_array.mp hc)

private theorem countable_code {D : Set I} (h : D.Countable) :
    HasInjectionIn U (ZFSet.range (fun i : D ↦ index i)) ZFSet.omega := by
  rw [hasInjectionIn_univ_iff, card_omega]
  refine le_trans ?_ (mk_le_aleph0_iff.mpr (countable_coe_iff.mpr h))
  simpa using ZFSet.lift_card_range_le (f := fun i : D ↦ index i)

private theorem of_sequence {s : Set X} (hs : IsLuzinOnPairs s) (x : I → X)
    (hi : Function.Injective x) (hm : ∀ i, x i ∈ s) : HypothesisIn U := by
  refine ⟨_, mem_univ _, valid_array x, fun R _ hd ↦ ?_⟩
  obtain ⟨C, hc, ha⟩ := hs _ (isClosed_misses R) (nowhere_dense_misses hd)
  refine ⟨_, mem_univ _, countable_code (hc.preimage hi), ?_⟩
  intro i hi' j hj' hiC hjC hij
  obtain ⟨i, rfl⟩ := exists_index hi'
  obtain ⟨j, rfl⟩ := exists_index hj'
  have h : (x i, x j) ∉ misses R := by
    intro h'
    have hn : x i ≠ x j := fun he ↦ hij (congrArg index (hi he))
    rcases ha _ (hm i) _ (hm j) hn h' with hi | hj
    · exact hiC (ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩)
    · exact hjC (ZFSet.mem_range.mpr ⟨⟨j, hj⟩, rfl⟩)
  obtain ⟨a, ha, b, hb, hab, hia, hjb⟩ := not_not.mp h
  exact ⟨a, ha, b, hb, hab, fun _ _ _ _ h ↦ bit_array.mpr (hia h),
    fun _ _ _ _ h ↦ bit_array.mpr (hjb h)⟩

/-- The statement in the ambient universe says exactly that there is an
uncountable Luzin set on pairs of size less than the continuum. -/
public theorem hypothesisIn_univ_iff :
    HypothesisIn (Set.univ : Set ZFSet.{0}) ∧ ¬(𝔠 : Cardinal.{0}) = ℵ₁ ↔
      ExistsSmallLuzinOnPairs := by
  refine ⟨fun h ↦ exists_smallLuzinOnPairs h.1 h.2, ?_⟩
  rintro ⟨s, hs, hu, hc⟩
  have h : ℵ₁ ≤ #s := aleph_one_le_iff.mpr (lt_of_not_ge
    fun h ↦ hu (countable_coe_iff.mp (mk_le_aleph0_iff.mp h)))
  have hle : #I ≤ #s := by rwa [mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ : Nonempty (I ↪ s) := hle
  exact ⟨of_sequence hs (fun i ↦ (e i).val) (Subtype.val_injective.comp e.injective)
    (fun i ↦ (e i).property), (h.trans_lt hc).ne'⟩

end TopologyByExample.Forcing.CohenPairs
