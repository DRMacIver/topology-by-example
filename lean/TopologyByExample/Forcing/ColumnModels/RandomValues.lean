/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.PartitionGeneric
public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomExtension.PartitionReading
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Continuous codes for sets of naturals in a random extension

Let `x` be a sequence of coin tosses which is generic over the model `M` for adding random reals
with coordinates in `W`. For an injection `e : ω → W` in `M` let `y = x ∘ e`. A level code is a set
`c` in `M` of pairs `(n, t)`, where `t` is a finite binary string whose length depends only on `n`.
It gives the set of the `n` such that some initial segment `t` of `y` satisfies `(n, t) ∈ c`. Every
set of naturals in the extension has this form for some `e` and `c`, since each function from `ω`
to `ω` is bounded by one in `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomColumns

open TransitiveModel RandomPartition BorelIn MeasureTheory

/-- The binary digit `0` or `1`. -/
noncomputable def bit (b : Bool) : ZFSet.{u} := if b then zfNat 1 else ∅

/-- The initial segment of length `n` of the sequence `y`, as a set. -/
noncomputable def word (y : ℕ → Bool) (n : ℕ) : ZFSet.{u} := rndOfFinBool fun i : Fin n ↦ y i

/-- The coordinates of `x` along the function `e`. -/
noncomputable def along (x : ZFSet.{u} → Bool) (e : ZFSet.{u}) (i : ℕ) : Bool :=
  x (apply e (zfNat i))

/-- The restriction of `x` to the set `W`, as a set of pairs. -/
noncomputable def graph (x : ZFSet.{u} → Bool) (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ b ↦ b = bit (x ξ)) W (zfNat 2)

/-- The strings in `c` over a natural number `n` have the same length. -/
def IsLevelCode (c : ZFSet.{u}) : Prop :=
  c ⊆ ZFSet.prod ZFSet.omega rndBinSeqs ∧
    ∀ n ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega, ∀ t ∈ rndBinSeqs, ZFSet.pair n t ∈ c → dom t = d

/-- The set of naturals with the code `c` at the sequence `y`. -/
def value (c : ZFSet.{u}) (y : ℕ → Bool) : Set ℕ := {n | ∃ l, ZFSet.pair (zfNat n) (word y l) ∈ c}

theorem bit_mem (b : Bool) : bit.{u} b ∈ zfNat.{u} 2 := by
  cases b
  · exact zero_mem_two
  · exact zfNat_mem_iff.mpr one_lt_two

theorem bit_injective : Function.Injective bit.{u} := by
  intro a b h
  cases a <;> cases b
  · rfl
  · exact (zfNat_one_ne_empty h.symm).elim
  · exact (zfNat_one_ne_empty h).elim
  · rfl

theorem pair_mem_word {y : ℕ → Bool} {n : ℕ} {i b : ZFSet.{u}} :
    ZFSet.pair i b ∈ word y n ↔ ∃ k < n, i = zfNat k ∧ b = bit (y k) := by
  rw [word, pair_mem_rndOfFinBool_iff]
  exact ⟨fun ⟨k, h⟩ ↦ ⟨k, k.isLt, h⟩, fun ⟨k, hk, h⟩ ↦ ⟨⟨k, hk⟩, h⟩⟩

theorem word_isFunc (y : ℕ → Bool) (n : ℕ) :
    ZFSet.IsFunc (zfNat n) (zfNat 2) (word.{u} y n) := rndOfFinBool_isFunc _

theorem word_mem (y : ℕ → Bool) (n : ℕ) : word.{u} y n ∈ rndBinSeqs :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, word_isFunc y n⟩

theorem dom_word (y : ℕ → Bool) (n : ℕ) : dom (word.{u} y n) = zfNat n :=
  dom_eq_of_isFunc (word_isFunc y n)

theorem exists_word {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs) : ∃ y n, t = word y n := by
  obtain ⟨n, -, hf⟩ := exists_dom ht
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
  refine ⟨fun i ↦ if h : i < n then v ⟨i, h⟩ else false, n, ?_⟩
  rw [word]
  congr 1
  funext i
  simp

theorem word_eq_iff {y z : ℕ → Bool} {n : ℕ} : word.{u} y n = word z n ↔ ∀ i < n, y i = z i := by
  rw [word, word, rndOfFinBool_injective.eq_iff, funext_iff]
  exact ⟨fun h i hi ↦ h ⟨i, hi⟩, fun h i ↦ h i i.isLt⟩

theorem pair_mem_graph {x : ZFSet.{u} → Bool} {W ξ b : ZFSet.{u}} :
    ZFSet.pair ξ b ∈ graph x W ↔ ξ ∈ W ∧ b = bit (x ξ) := by
  rw [graph, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨ξ', hξ, b', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hξ, h⟩
  · rintro ⟨hξ, rfl⟩
    exact ⟨ξ, hξ, _, bit_mem _, rfl, rfl⟩

theorem graph_isFunc (x : ZFSet.{u} → Bool) (W : ZFSet.{u}) :
    ZFSet.IsFunc W (zfNat 2) (graph x W) := by
  refine ⟨fun p hp ↦ ?_, fun ξ hξ ↦ ⟨bit (x ξ), pair_mem_graph.mpr ⟨hξ, rfl⟩, fun b hb ↦
    (pair_mem_graph.mp hb).2⟩⟩
  obtain ⟨ξ, hξ, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨hξ, hb⟩

theorem pair_along {W e : ZFSet.{u}} (he : IsInjection ZFSet.omega W e) (i : ℕ) :
    ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e := pair_place he i

theorem follows_word {W e : ZFSet.{u}} (he : IsInjection ZFSet.omega W e) (x : ZFSet.{u} → Bool)
    (n : ℕ) : Follows (graph x W) e (word (along x e) n) := by
  refine .mk' fun j ξ b hj ht ↦ ?_
  obtain ⟨k, -, rfl, rfl⟩ := pair_mem_word.mp ht
  exact pair_mem_graph.mpr ⟨(ZFSet.pair_mem_prod.mp (he.1.1 hj)).2,
    by rw [along, apply_eq_of_mem (isFunction_of_isFunc he.1) hj]⟩

/-- The conditions with coordinates in `W` whose tree has the branch given by `x`. -/
def pointFilter (M : CTM.{u}) {W : ZFSet.{u}} (hW : W ∈ M.carrier) (hω : ZFSet.omega ⊆ W)
    (x : ZFSet.{u} → Bool) : Set ZFSet.{u} :=
  {p | p ∈ (randomPoset M.carrier W hW hω).P ∧ x ∈ randomSet p}

/-- For almost every `x` these conditions form a generic filter. -/
theorem ae_isGeneric (M : CTM.{u}) {W : ZFSet.{u}} (hW : W ∈ M.carrier) (hω : ZFSet.omega ⊆ W) :
    ∀ᵐ x ∂coinMeasure, IsGeneric (randomPoset M.carrier W hW hω) (pointFilter M hW hω x) :=
  (randomMeasureRep hW hω).ae_isGeneric

section Generic

variable (M : CTM.{u}) {W : ZFSet.{u}} (hW : W ∈ M.carrier) (hω : ZFSet.omega ⊆ W)
  {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier W hW hω) (pointFilter M hW hω x))

/-- The model obtained by adding the coordinates of `x` in `W`. -/
noncomputable abbrev model : CTM.{u} := M.extend (randomPoset M.carrier W hW hω) hx

theorem graph_mem : graph x W ∈ (model M hW hω hx).carrier := by
  let P := randomPoset M.carrier W hW hω
  let G := pointFilter M hW hω x
  let N := (model M hW hω hx).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hx.one_mem
  have hGS : genericSet P G ∈ N := genericSet_mem_genericExtension P hx.toIsFilter
  let Q (ξ b : ZFSet.{u}) := b = zfNat 1 ∧ (∃ p ∈ genericSet P G, IsCoin M.carrier ξ p) ∨
    b = ∅ ∧ ¬ ∃ p ∈ genericSet P G, IsCoin M.carrier ξ p
  have hQx (ξ) (hξ : ξ ∈ W) (b) : Q ξ b ↔ b = bit (x ξ) := by
    have h : (∃ p ∈ genericSet P G, IsCoin M.carrier ξ p) ↔ x ξ = true := by
      constructor
      · rintro ⟨p, hp, hc⟩
        obtain ⟨hpP, hxp⟩ := (mem_genericSet hx.subset).mp hp
        have hxp : x ∈ randomSet p := hxp
        rwa [hc.randomSet hW hω hpP] at hxp
      · intro h
        obtain ⟨p, hp, hc⟩ := exists_isCoin hW hω hξ
        refine ⟨p, (mem_genericSet hx.subset).mpr ⟨hp, ?_⟩, hc⟩
        rwa [hc.randomSet hW hω hp]
    simp only [Q, h]
    cases x ξ <;> simp [bit]
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  -- The coin conditions, described without reference to the ground model.
  have hcoin : ∃ C ∈ M.carrier, ∀ ξ p, p ∈ P.P →
      (ZFSet.pair ξ p ∈ C ↔ IsCoin M.carrier ξ p ∧ ξ ∈ W) := by
    refine ⟨ZFSet.pairSep (IsCoin M.carrier) W P.P, pairSep_mem definable2_isCoin hW P.P_mem,
      fun ξ p hp ↦ ?_⟩
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨ξ', hξ, p', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h, hξ⟩
    · exact fun h ↦ ⟨ξ, h.2, p, hp, rfl, h.1⟩
  obtain ⟨C, hC, hCp⟩ := hcoin
  have hCN := hs hC
  have hWN := hs hW
  have h2 : zfNat.{u} 2 ∈ N := zfNat_two_mem
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  have he : graph x W = ZFSet.pairSep (fun ξ b ↦ b = zfNat 1 ∧
      (∃ p ∈ genericSet P G, ZFSet.pair ξ p ∈ C) ∨
        b = ∅ ∧ ¬ ∃ p ∈ genericSet P G, ZFSet.pair ξ p ∈ C) W (zfNat 2) := by
    refine ZFSet.ext fun z ↦ ?_
    rw [graph, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun b ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    rw [← hQx ξ hξ]
    have h : (∃ p ∈ genericSet P G, ZFSet.pair ξ p ∈ C) ↔
        ∃ p ∈ genericSet P G, IsCoin M.carrier ξ p :=
      exists_congr fun p ↦ and_congr_right fun hp ↦
        (hCp ξ p (hx.subset ((mem_genericSet hx.subset).mp hp))).trans (and_iff_left hξ)
    simp only [Q, h]
  rw [he]
  exact pairSep_mem (by zfdef) hWN h2

include hx in
theorem genericFun_graph : GenericFun W (genericSet (randomPoset M.carrier W hW hω)
    (pointFilter M hW hω x)) (graph x W) := by
  refine ⟨graph_isFunc x W, fun p hp e T hpe n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hpP, hxp⟩ := (mem_genericSet hx.subset).mp hp
  subst hpe
  have hxp : x ∈ randomSet (ZFSet.pair e T) := hxp
  rw [randomSet_pair] at hxp
  have hi := ((cond_iff hW hω).mp hpP).2.1
  exact ⟨word (along x e) n, hxp n, dom_word _ n, follows_word hi x n⟩

/-- Every set of naturals in the extension is the value of a level code of the ground model. -/
theorem exists_value {R : ZFSet.{u}} (hR : R ∈ (model M hW hω hx).carrier) :
    ∃ e ∈ M.carrier, IsInjection ZFSet.omega W e ∧ ∃ c ∈ M.carrier, IsLevelCode c ∧
      ∀ n : ℕ, zfNat n ∈ R ↔ n ∈ value c (along x e) := by
  let N := (model M hW hω hx).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hx.one_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hBN := hs hB
  have h2 : zfNat.{u} 2 ∈ N := zfNat_two_mem
  have h1 : zfNat.{u} 1 ∈ N := trans omega_mem (zfNat_mem_omega 1)
  -- The characteristic function of the set.
  obtain ⟨r, hr, hrf, hrs⟩ := exists_selector_of_definable (M := N) omega_mem h2
    (P := fun n b ↦ b = zfNat 1 ∧ n ∈ R ∨ b = ∅ ∧ n ∉ R) (by zfdef) fun n _ ↦ by
      by_cases h : n ∈ R
      · exact ⟨_, bit_mem true, .inl ⟨rfl, h⟩⟩
      · exact ⟨_, bit_mem false, .inr ⟨rfl, h⟩⟩
  have hrR (n : ℕ) : ZFSet.pair (zfNat n) (zfNat 1) ∈ r ↔ zfNat n ∈ R := by
    have hp := pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ zfNat_mem_omega n)
    constructor
    · intro h
      rcases hrs _ (zfNat_mem_omega n) with h' | h'
      · exact h'.2
      · rw [apply_eq_of_mem (isFunction_of_isFunc hrf) h] at h'
        exact (zfNat_one_ne_empty h'.1).elim
    · intro h
      rcases hrs _ (zfNat_mem_omega n) with h' | h'
      · rwa [h'.1] at hp
      · exact (h'.2 h).elim
  obtain ⟨e, he, hei, y, hy, H, hH, hrd⟩ := exists_read M hW hω hx
    (genericFun_graph M hW hω hx) (graph_mem M hW hω hx) (mem_cantorRealsIn.mpr ⟨hr, hrf⟩)
  have hH := ((mem_powersetIn (prod_mem hB hB)).mp hH).1
  have hHN := hs hH
  have hyN : y ∈ N := (mem_cantorRealsIn.mp hy.1).1
  have hw (l : ℕ) : word (along x e) l = str y l :=
    hy.eq_str (graph_isFunc x W) hei.1 (word_mem _ _) (follows_word hei x l) (dom_word _ l)
  -- The length at which the value at `n` is read.
  obtain ⟨a, ha, has⟩ := choose_fun (M := N) (P := fun n l ↦ ∃ s ∈ rndBinSeqs, s ⊆ y ∧
      dom s = l ∧ ∃ t ∈ rndBinSeqs, n ∈ dom t ∧ ZFSet.pair s t ∈ H) (by zfdef) fun n ↦ by
    obtain ⟨s, hsB, hsy, t, ht, htd, hst⟩ := hrd.1 _ (zfNat_mem_omega (n + 1))
    obtain ⟨l, hl, -⟩ := exists_dom hsB
    exact ⟨l, s, hsB, hsy, hl, t, ht, htd ▸ zfNat_mem_iff.mpr n.lt_succ_self, hst⟩
  obtain ⟨b, hb, hab⟩ := bounds_of_eventually (randomPoset_omega_omega_bounding M hW hω hx) a ha
  let c := ZFSet.pairSep (fun n t ↦ ZFSet.pair n (dom t) ∈ BorelIn.code b ∧
    ∃ s ∈ rndBinSeqs, s ⊆ t ∧ ∃ t' ∈ rndBinSeqs, ZFSet.pair s t' ∈ H ∧
      ZFSet.pair n (zfNat 1) ∈ t') ZFSet.omega rndBinSeqs
  have h1M : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hc : c ∈ M.carrier := pairSep_mem (by zfdef) omega_mem hB
  have hcm {n t : ZFSet.{u}} : ZFSet.pair n t ∈ c ↔ n ∈ ZFSet.omega ∧ t ∈ rndBinSeqs ∧
      ZFSet.pair n (dom t) ∈ BorelIn.code b ∧ ∃ s ∈ rndBinSeqs, s ⊆ t ∧ ∃ t' ∈ rndBinSeqs,
        ZFSet.pair s t' ∈ H ∧ ZFSet.pair n (zfNat 1) ∈ t' := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', hn, t', ht, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, ht, h⟩
    · exact fun ⟨hn, ht, h⟩ ↦ ⟨n, hn, t, ht, rfl, h⟩
  refine ⟨e, he, hei, c, hc, ⟨fun p hp ↦ ?_, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨n, hn, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ht⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, zfNat_mem_omega (b n), fun t ht h ↦ ?_⟩
    obtain ⟨l, hl, -⟩ := exists_dom ht
    have := (hcm.mp h).2.2.1
    rw [hl, pair_code] at this
    rw [hl, this]
  · rw [← hrR]
    constructor
    · intro hn
      refine ⟨b n, ?_⟩
      obtain ⟨s, hsB, hsy, hsl, t, ht, hnt, hst⟩ := has n
      refine hcm.mpr ⟨zfNat_mem_omega n, word_mem _ _, by rw [dom_word]; exact pair_code.mpr rfl,
        s, hsB, ?_, t, ht, hst, ?_⟩
      · rw [hw, eq_str_dom hy.1 hsB hsy hsl]
        exact str_mono (hab n)
      · obtain ⟨d, hd⟩ := mem_dom.mp hnt
        have := hrd.2 s hsB hsy t ht hst hd
        rwa [(isFunction_of_isFunc hrf).2 _ _ _ hn this]
    · rintro ⟨l, hl⟩
      obtain ⟨-, -, -, s, hsB, hsl, t, ht, hst, hnt⟩ := hcm.mp hl
      exact hrd.2 s hsB (fun p hp ↦ str_subset (hw l ▸ hsl hp)) t ht hst hnt

end Generic

end TopologyByExample.Forcing.RandomColumns
