/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.GuidedIter.Amalgamate
public import TopologyByExample.Forcing.Capture.Steps.Wide.Safe
public import TopologyByExample.Forcing.Capture.Steps.Wide.Coverage
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains

/-!
# Chain conditions at limits in a guided iteration

This file transfers `CaptureWide`'s `Prepared`, `Safe`, `coverage`,
`project_thin`, `project_bound`, and `limit_ccc` machinery directly to
`Iter₀ P₀ C f i`, reusing `CaptureWide.cut_family`, `coherent_total`, and
`eventually_below` without duplication.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.GuidedIter

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureWide CaptureStart
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {G H : Set ZFSet.{u}}
variable {P₀ : ForcingPoset M.carrier} {C : Plan M.carrier true}
variable {i j f A X F x y p₀ p q₀ q t B : ZFSet.{u}}

/-- The closed presentations needed at a cut of a guided iteration. -/
def Prepared₀ (I : Iter₀ P₀ C f i) : Prop :=
  ∃ N : CTM.{u}, ∃ h : ClosedOver N M, ∃ P : ForcingPoset N.carrier,
    I.poset = P.lift h.fixed.sub ∧
      ∀ H (hH : IsGeneric (C.sys.tail I.mem) H), ClosedOver N (M.extend _ hH)

/-- A prepared prefix of a guided iteration satisfying the chain condition. -/
structure Safe₀ (I : Iter₀ P₀ C f i) : Prop where
  /-- The closed presentations of the prefix. -/
  prepared : Prepared₀ I
  /-- The chain condition in the full preparation. -/
  ccc : HasCCC M.carrier I.poset

/-- The remaining patterns add no countable subsets of old sets. -/
theorem Prepared₀.noNew {I : Iter₀ P₀ C f i} (h : Prepared₀ I) :
    NoNewReals.NoNew (C.sys.tail I.mem) := by
  obtain ⟨_, h, _, -, ht⟩ := h
  exact fun _ hH ↦
    (fixed_middle h (ht _ hH) (subset_genericExtension _ hH.one_mem)).old

/-- Countability between the full preparation and the tail extension. -/
theorem Prepared₀.fixed {I : Iter₀ P₀ C f i} (h : Prepared₀ I)
    (hH : IsGeneric (C.sys.tail I.mem) H) :
    FixedCounts M.carrier (M.extend _ hH).carrier :=
  ⟨subset_genericExtension _ hH.one_mem, h.noNew _ hH⟩

/-- The earlier guided iteration remains ccc after adding a generic tail pattern. -/
theorem Safe₀.stays {I : Iter₀ P₀ C f i} (h : Safe₀ I)
    (hH : IsGeneric (C.sys.tail I.mem) H) :
    HasCCC (M.extend _ hH).carrier (I.poset.lift (subset_genericExtension _ hH.one_mem)) := by
  obtain ⟨⟨N, h, P, he, ht⟩, hc⟩ := h
  rw [he] at hc ⊢
  exact (ht _ hH).ccc (down_ccc h.fixed hc)

/-- Conversely, the remaining pattern is distributive over the prefix extension. -/
theorem Safe₀.after {I : Iter₀ P₀ C f i} (h : Safe₀ I) (hG : IsGeneric I.poset G) :
    NoNewReals.NoNew (M := M.extend _ hG)
      ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem)) :=
  noNew_after h.prepared.noNew (fun _ hH ↦ h.stays hH) hG

/-- At cut `∅`, the only valid tail condition is `∅`. -/
theorem pool_empty_eq {V : Set ZFSet.{u}} [TransitiveModel V] (C : Plan V true) :
    C.pool ∅ = {∅} := by
  ext z
  rw [mem_pool, ZFSet.mem_singleton]
  constructor
  · intro hz
    ext w
    simp only [ZFSet.notMem_empty, iff_false]
    intro hw
    obtain ⟨k, a, rfl⟩ := hz.fn.1 w hw
    exact ZFSet.notMem_empty k (hz.bound (mem_dom.mpr ⟨a, hw⟩))
  · rintro rfl
    exact C.empty_valid ∅

/-- Pair a ground forcing poset with the singleton `{∅}`. -/
def prodUnit {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) : ForcingPoset V where
  P := ZFSet.prod Q.P {∅}
  le := ZFSet.pairSep
    (fun a b ↦ ∃ q₁ ∈ Q.P, ∃ q₂ ∈ Q.P,
      a = ZFSet.pair q₁ ∅ ∧ b = ZFSet.pair q₂ ∅ ∧ ZFSet.pair q₁ q₂ ∈ Q.le)
    (ZFSet.prod Q.P {∅}) (ZFSet.prod Q.P {∅})
  one := ZFSet.pair Q.one ∅
  P_mem := prod_mem Q.P_mem (singleton_mem (empty_mem V))
  le_mem := by
    have hP := Q.P_mem
    have hle := Q.le_mem
    exact pairSep_mem (by zfdef) (prod_mem hP (singleton_mem (empty_mem V)))
      (prod_mem hP (singleton_mem (empty_mem V)))
  one_mem := pair_mem Q.one_mem (empty_mem V)
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, ZFSet.mem_singleton.mpr rfl⟩
  le_subset := Filling.pairSep_subset
  le_refl := by
    intro a ha
    obtain ⟨q, hq, e, he, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain rfl := ZFSet.mem_singleton.mp he
    exact Filling.pair_mem_pairSep.mpr ⟨ha, ha, q, hq, q, hq, rfl, rfl, Q.le_refl q hq⟩
  le_trans := by
    intro a b c hab hbc
    obtain ⟨ha, -, q₁, hq₁, q₂, hq₂, rfl, hb, h₁⟩ := Filling.pair_mem_pairSep.mp hab
    obtain ⟨-, hc, q₂', -, q₃, hq₃, hb', rfl, h₂⟩ := Filling.pair_mem_pairSep.mp hbc
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hb.symm.trans hb')
    exact Filling.pair_mem_pairSep.mpr ⟨ha, hc, q₁, hq₁, q₃, hq₃, rfl, rfl, Q.le_trans h₁ h₂⟩
  le_one := by
    intro a ha
    obtain ⟨q, hq, e, he, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain rfl := ZFSet.mem_singleton.mp he
    exact Filling.pair_mem_pairSep.mpr ⟨ha,
      ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, ZFSet.mem_singleton.mpr rfl⟩,
      q, hq, Q.one, Q.one_mem_P, rfl, rfl, Q.le_one q hq⟩

/-- Pairing with `{∅}` preserves the chain condition. -/
theorem prodUnit_ccc {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hc : HasCCC V Q) : HasCCC V (prodUnit Q) := by
  intro B hB hanti
  let D := ZFSet.sep (fun q ↦ ZFSet.pair q ∅ ∈ B) Q.P
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) Q.P_mem
  have hDcnt : IsCountableIn V D := by
    refine hc D hD ⟨ZFSet.sep_subset, fun q₁ h₁ q₂ h₂ hne ⟨r, hr, hr₁, hr₂⟩ ↦ ?_⟩
    have hb₁ := (ZFSet.mem_sep.mp h₁).2
    have hb₂ := (ZFSet.mem_sep.mp h₂).2
    have hrm : ZFSet.pair r ∅ ∈ (prodUnit Q).P :=
      ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.mem_singleton.mpr rfl⟩
    exact hanti.2 _ hb₁ _ hb₂ (fun he ↦ hne (ZFSet.pair_inj.mp he).1)
      ⟨ZFSet.pair r ∅, hrm,
        Filling.pair_mem_pairSep.mpr ⟨hrm, hanti.1 hb₁, r, hr, q₁, (ZFSet.mem_sep.mp h₁).1,
          rfl, rfl, hr₁⟩,
        Filling.pair_mem_pairSep.mpr ⟨hrm, hanti.1 hb₂, r, hr, q₂, (ZFSet.mem_sep.mp h₂).1,
          rfl, rfl, hr₂⟩⟩
  refine SouslinPair.countable_of_relation hB hD hDcnt
    (R := fun a q ↦ a = ZFSet.pair q ∅) (by zfdef) ?_ ?_
  · intro a ha
    obtain ⟨q, hq, e, he, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 ha)
    obtain rfl := ZFSet.mem_singleton.mp he
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ha⟩, rfl⟩
  · rintro a₁ _ a₂ _ _ - rfl he
    exact he.symm

/-- At cut `∅`, `I.poset` equals the lift of `prodUnit Q₀`. -/
theorem poset_zero_eq (I : Iter₀ P₀ C f ∅) {N : CTM.{u}} (h : ClosedOver N M)
    {Q₀ : ForcingPoset N.carrier} (hP₀ : P₀ = Q₀.lift h.fixed.sub) :
    I.poset = (prodUnit Q₀).lift h.fixed.sub := by
  have hPeq : I.poset.P = ((prodUnit Q₀).lift h.fixed.sub).P := by
    change ZFSet.prod P₀.P (C.pool ∅) = ZFSet.prod Q₀.P {∅}
    rw [pool_empty_eq, hP₀]
    rfl
  have hleeq : I.poset.le = ((prodUnit Q₀).lift h.fixed.sub).le := by
    ext z
    constructor
    · intro hz
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      obtain ⟨ha, hb, hext⟩ := I.le_iff.mp hz
      obtain ⟨q₁, p₁, rfl, hq₁, hp₁⟩ := ha
      obtain ⟨q₂, p₂, rfl, hq₂, hp₂⟩ := hb
      have hp₁' : p₁ = ∅ := ZFSet.mem_singleton.mp (pool_empty_eq C ▸ mem_pool.mpr hp₁)
      have hp₂' : p₂ = ∅ := ZFSet.mem_singleton.mp (pool_empty_eq C ▸ mem_pool.mpr hp₂)
      subst hp₁' hp₂'
      have hle := (extends₀_pair.mp hext).1
      rw [hP₀] at hq₁ hq₂ hle
      exact Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hq₁, ZFSet.mem_singleton.mpr rfl⟩,
         ZFSet.pair_mem_prod.mpr ⟨hq₂, ZFSet.mem_singleton.mpr rfl⟩,
         q₁, hq₁, q₂, hq₂, rfl, rfl, hle⟩
    · intro hz
      obtain ⟨a, -, b, -, rfl, q₁, hq₁, q₂, hq₂, rfl, rfl, hle⟩ := ZFSet.mem_pairSep.mp hz
      exact I.le_of_subset (by rw [hP₀]; exact hq₁) (by rw [hP₀]; exact hq₂)
        (C.empty_valid ∅) (C.empty_valid ∅) (by rw [hP₀]; exact hle) (ZFSet.empty_subset ∅)
  have honeeq : I.poset.one = ((prodUnit Q₀).lift h.fixed.sub).one := by
    change ZFSet.pair P₀.one ∅ = ZFSet.pair Q₀.one ∅
    rw [hP₀]
    rfl
  cases h1 : I.poset
  cases h2 : (prodUnit Q₀).lift h.fixed.sub
  simp only [h1, h2] at hPeq hleeq honeeq
  cases hPeq; cases hleeq; cases honeeq
  rfl

/-- At cut `∅`, a guided iteration over a lifted ground poset is prepared. -/
theorem Prepared₀.zero (I : Iter₀ P₀ C f ∅) {N : CTM.{u}} (h : ClosedOver N M)
    {Q₀ : ForcingPoset N.carrier} (hP₀ : P₀ = Q₀.lift h.fixed.sub)
    (htail : ∀ H (hH : IsGeneric (C.sys.tail (empty_mem M.carrier)) H),
      ClosedOver N (M.extend _ hH)) :
    Prepared₀ I :=
  ⟨N, h, prodUnit Q₀, poset_zero_eq I h hP₀, fun H hH ↦ htail H (by convert hH)⟩

/-- At cut `∅`, a guided iteration over a lifted ccc ground poset is safe. -/
theorem Safe₀.zero (I : Iter₀ P₀ C f ∅) {N : CTM.{u}} (h : ClosedOver N M)
    {Q₀ : ForcingPoset N.carrier} (hP₀ : P₀ = Q₀.lift h.fixed.sub)
    (hc : HasCCC N.carrier Q₀)
    (htail : ∀ H (hH : IsGeneric (C.sys.tail (empty_mem M.carrier)) H),
      ClosedOver N (M.extend _ hH)) :
    Safe₀ I :=
  ⟨Prepared₀.zero I h hP₀ htail, by rw [poset_zero_eq I h hP₀]; exact h.ccc (prodUnit_ccc hc)⟩

/-- Obtain a countable covering family of suffix patterns from `Prepared₀` at cut `∅`. -/
theorem coverage₀ (I : Iter₀ P₀ C f i) (h0 : ∅ ∈ i) (hl : ∀ k ∈ i, insert k k ∈ i)
    (hprep : Prepared₀ (I.stage _ h0))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M.carrier R)
    (he : ∀ j, ∀ hj : j ∈ i, ∀ H, IsGeneric (C.sys.tail (trans I.mem hj)) H →
      ∃ t ∈ H, R j t) :
    ∃ X F, Coverage C i R X F := by
  obtain ⟨G, hG, -⟩ := exists_generic M _ (C.sys.tail (empty_mem M.carrier)).one_mem_P
  let D (j t : ZFSet.{u}) := (∀ k ∈ dom t, k ∈ C.κ ∧ k ∉ j) ∧ R j t
  have hκ := C.sys.coords
  have hd : Definable2 M.carrier D := by unfold D; zfdef [hr]
  have ht := patterns_mem C.sys.coords C.sys.mem true
  have hc : ∀ t ∈ patterns M.carrier C.κ C.B true, IsCountableIn M.carrier t :=
    fun _ h ↦ assignment_countable C.sys.coords (C.sys.mem_patterns.mp h).1
  have hf := hprep.fixed hG
  obtain ⟨X, F, h⟩ := cut_family hf I.mem I.ord h0 hl ht hc (System.total_mem hG) hd
    (fun _ _ _ _ h _ hk ↦ (h.1 _ hk).2)
    fun j hj ↦ by
      have hH := System.project_generic hG (sdiff_mem C.sys.coords (trans I.mem hj))
        (interval_sub (ZFSet.empty_subset _) (fun _ h ↦ h))
      obtain ⟨t, ht', hr'⟩ := he j hj _ hH
      obtain ⟨hpt, hdt⟩ := System.mem_poset.mp ht'.1
      exact ⟨t, hpt, System.sub_total hG ht'.2, fun _ hk ↦ ZFSet.mem_sdiff.mp (hdt hk), hr'⟩
  exact ⟨X, F, h.cuts, h.sub, h.count, h.mem, h.func,
    fun j hj _ hk ↦ ZFSet.mem_sdiff.mpr ((h.good j hj).1 _ hk),
    fun j hj ↦ (h.good j hj).2, fun p hp hb ↦ h.cover p hb (coherent_total hG hp)⟩

/-- Projection onto a shorter guided iteration counts pairwise incompatible sets. -/
theorem count_project₀ {W : Set ZFSet.{u}} [TransitiveModel W] (hv : M.carrier ⊆ W)
    (J : Iter₀ P₀ C f j) (hc : HasCCC W (J.poset.lift hv)) (hb : B ∈ W)
    (hpairs : ∀ z ∈ B, ∃ q₀ q, z = ZFSet.pair q₀ q)
    (hs : ∀ z ∈ B, cut₀ j z ∈ J.poset.P)
    (ha : ∀ z ∈ B, ∀ w ∈ B, J.poset.Compat (cut₀ j z) (cut₀ j w) → z = w) :
    IsCountableIn W B := by
  have hj := hv J.mem
  let D := ZFSet.sep (fun a ↦ ∃ z ∈ B, a = cut₀ j z) J.poset.P
  let R (z a : ZFSet.{u}) : Prop :=
    ∃ s ∈ z, ∃ q₀ ∈ s, ∃ t ∈ z, ∃ q ∈ t,
      z = ZFSet.pair q₀ q ∧ a = ZFSet.pair q₀ (restrict q j)
  have hrel : Definable2 W R := by
    unfold R
    zfdef
  have hcut_iff (z a : ZFSet.{u}) (hz : z ∈ B) : a = cut₀ j z ↔ R z a := by
    obtain ⟨q₀, q, rfl⟩ := hpairs z hz
    rw [cut₀_pair]
    constructor
    · rintro rfl
      obtain ⟨s, hs', hq₀⟩ := ZFSet.mem_sUnion.mp (left_mem_sUnion_pair q₀ q)
      obtain ⟨t, ht', hq⟩ := ZFSet.mem_sUnion.mp (right_mem_sUnion_pair q₀ q)
      exact ⟨s, hs', q₀, hq₀, t, ht', q, hq, rfl, rfl⟩
    · rintro ⟨_, -, a₀, -, _, -, a', -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have hd : D ∈ W := by
    have hD' : D = ZFSet.sep (fun a ↦ ∃ z ∈ B, R z a) J.poset.P := by
      ext a
      simp only [D, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun z ↦ and_congr_right fun hz ↦
        hcut_iff z a hz
    rw [hD']
    exact sep_mem_of_definable (by zfdef [hrel]) (hv J.poset.P_mem)
  have ht : IsCountableIn W D := by
    refine hc D hd ⟨ZFSet.sep_subset, fun a ha' b hb' hn h ↦ ?_⟩
    obtain ⟨-, z, hz, rfl⟩ := ZFSet.mem_sep.mp ha'
    obtain ⟨-, w, hw, rfl⟩ := ZFSet.mem_sep.mp hb'
    exact hn (congrArg (cut₀ j) (ha z hz w hw h))
  refine SouslinPair.countable_of_relation hb hd ht (R := R) hrel
    (fun z hz ↦ ⟨cut₀ j z, ZFSet.mem_sep.mpr ⟨hs z hz, z, hz, rfl⟩,
      (hcut_iff z _ hz).mp rfl⟩) ?_
  intro z hz w hw a haD ha' hw'
  have h1 := (hcut_iff z a hz).mpr ha'
  have h2 := (hcut_iff w a hw).mpr hw'
  have haP : a ∈ J.poset.P := (ZFSet.mem_sep.mp haD).1
  exact ha z hz w hw ⟨a, haP,
    h1 ▸ J.poset.le_refl a haP, h2 ▸ J.poset.le_refl a haP⟩

/-- The part of an antichain agreeing with a generic suffix is an old countable set. -/
theorem project_thin₀ (I : Iter₀ P₀ C f i) (J : Iter₀ P₀ C f j) (h : j ⊆ i)
    (hj : Safe₀ J) (hH : IsGeneric (C.sys.tail J.mem) H)
    (ha : A ∈ M.carrier) (ht : I.poset.IsAntichain A) :
    ∃ B ∈ M.carrier, B ⊆ A ∧ IsCountableIn M.carrier B ∧
      ∀ z ∈ A, Agree (guide₀ C z) (System.total hH) → z ∈ B := by
  have hf := hj.prepared.fixed hH
  have hP₀ : P₀.P ∈ (M.extend _ hH).carrier := hf.sub P₀.P_mem
  have hpool : C.pool i ∈ (M.extend _ hH).carrier := hf.sub (C.pool_mem I.mem)
  have hd : C.indices ∈ (M.extend _ hH).carrier := hf.sub C.indices_mem
  have htot : System.total hH ∈ (M.extend _ hH).carrier := System.total_mem hH
  let B := ZFSet.sep (fun z ↦ ∃ q₀ ∈ P₀.P, ∃ q ∈ C.pool i,
    z = ZFSet.pair q₀ q ∧ Agree (guide q C.indices) (System.total hH)) A
  have hB_iff {z : ZFSet.{u}} (hz : z ∈ A) :
      z ∈ B ↔ Agree (guide₀ C z) (System.total hH) := by
    obtain ⟨q₀, q, rfl, hq₀, hq⟩ := I.mem_iff.mp (ht.1 hz)
    simp only [B, ZFSet.mem_sep, guide₀_pair, hz, true_and]
    constructor
    · rintro ⟨a₀, -, a, -, he, hagr⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hagr
    · intro hagr
      exact ⟨q₀, hq₀, q, mem_pool.mpr hq, rfl, hagr⟩
  have hb : B ∈ (M.extend _ hH).carrier :=
    sep_mem_of_definable (by
      zfdef [guideOn_def hd, guideOn_internal hd, agree_def (V := (M.extend _ hH).carrier)])
      (hf.sub ha)
  have hc : IsCountableIn (M.extend _ hH).carrier B := by
    refine count_project₀ hf.sub J (hj.stays hH) hb
      (fun z hz ↦ let ⟨q₀, q, hze, _, _⟩ := I.mem_iff.mp (ht.1 (ZFSet.mem_sep.mp hz).1)
        ⟨q₀, q, hze⟩)
      (fun z hz ↦
      J.mem_iff.mpr ((I.mem_iff.mp (ht.1 (ZFSet.mem_sep.mp hz).1)).cut J.mem)) ?_
    intro z hz w hw hcomp
    have hzA := (ZFSet.mem_sep.mp hz).1
    have hwA := (ZFSet.mem_sep.mp hw).1
    have hza := (hB_iff hzA).mp hz
    have hwa := (hB_iff hwA).mp hw
    obtain ⟨q₁, p₁, rfl, hq₁, hp₁⟩ := I.mem_iff.mp (ht.1 hzA)
    obtain ⟨q₂, p₂, rfl, hq₂, hp₂⟩ := I.mem_iff.mp (ht.1 hwA)
    rw [guide₀_pair] at hza hwa
    rw [cut₀_pair, cut₀_pair] at hcomp
    obtain ⟨r, hr, hr₁, hr₂⟩ := hcomp
    obtain ⟨r₀, rp, rfl, -, -⟩ := J.mem_iff.mp hr
    have hagr : Agree (restrict (guide p₁ C.indices) (i \ j))
        (restrict (guide p₂ C.indices) (i \ j)) := by
      intro k a b hk hk'
      obtain ⟨hu, hv⟩ := ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hk).2
      have hh := System.total_func hH (fun _ h' ↦ (ZFSet.mem_sdiff.mp h').1)
      obtain ⟨c, hc', -⟩ := hh.2 k (ZFSet.mem_sdiff.mpr ⟨I.sub hu, hv⟩)
      exact (hza k a c (pair_mem_restrict.mp hk).1 hc').trans
        (hwa k b c (pair_mem_restrict.mp hk').1 hc').symm
    obtain ⟨s, hs₁, hs₂, -, -⟩ := I.meet_over J h hq₁ hp₁ hq₂ hp₂ hr₁ hr₂ hagr
    exact Classical.byContradiction fun hn ↦
      ht.2 _ hzA _ hwA hn ⟨ZFSet.pair r₀ s, hs₁.mem_left, hs₁, hs₂⟩
  have hm := hf.old _ ha _ hb ZFSet.sep_subset hc
  exact ⟨B, hm, ZFSet.sep_subset, hf.down hm hc, fun z hz hagr ↦ (hB_iff hz).mpr hagr⟩

/-- One member of the generic suffix filter suffices to bound the matching part. -/
theorem project_bound₀ (I : Iter₀ P₀ C f i) (J : Iter₀ P₀ C f j) (h : j ⊆ i)
    (hj : Safe₀ J) (hH : IsGeneric (C.sys.tail J.mem) H)
    (ha : A ∈ M.carrier) (ht : I.poset.IsAntichain A) :
    ∃ t ∈ H, ∃ B ∈ ctbl M.carrier A, ∀ z ∈ A, Agree (guide₀ C z) t → z ∈ B := by
  obtain ⟨B, hb, hba, hbc, hh⟩ := project_thin₀ I J h hj hH ha ht
  have he := sdiff_mem C.sys.coords J.mem
  have hd : Definable1 M.carrier fun t ↦
      ∀ z ∈ A, ∃ q₀ ∈ P₀.P, ∃ q ∈ C.pool i, z = ZFSet.pair q₀ q ∧
        (restrict (guide q C.indices) (C.κ \ j) ⊆ t → z ∈ B) := by
    have hP₀ := P₀.P_mem
    have hpool := C.pool_mem I.mem
    have hκ := C.sys.coords
    zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  obtain ⟨t, ht', hsub⟩ := eventually_below hH hd fun t ht' z hz ↦ by
    obtain ⟨q₀, q, rfl, hq₀, hq⟩ := I.mem_iff.mp (ht.1 hz)
    refine ⟨q₀, hq₀, q, mem_pool.mpr hq, rfl, fun hqsub ↦ hh _ hz ?_⟩
    rw [guide₀_pair]
    intro k a b ha' hb'
    have hk := (ZFSet.pair_mem_prod.mp
      ((System.total_func hH fun _ h' ↦ (ZFSet.mem_sdiff.mp h').1).1 hb')).1
    exact (System.total_function hH).2 k a b
      (System.sub_total hH ht' (hqsub (pair_mem_restrict.mpr ⟨ha', hk⟩))) hb'
  refine ⟨t, ht', B, (mem_ctbl ha).mpr ⟨hb, hba, hbc⟩, fun z hz hpt ↦ ?_⟩
  obtain ⟨q₀, q, rfl, -, hq⟩ := I.mem_iff.mp (ht.1 hz)
  rw [guide₀_pair] at hpt
  have hs := System.restriction he (hq.guide_mem I.mem)
  have hc := (System.compat_iff hs (hH.subset ht')).mpr
    (fun _ _ _ ha' ↦ hpt _ _ _ (pair_mem_restrict.mp ha').1)
  obtain ⟨u, hu, hus, hut⟩ := hc
  obtain ⟨a₀, -, a, -, heq, hsub'⟩ := hsub u hu hut _ hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact hsub' (System.le_iff.mp hus).2.2

/-- An antichain at the limit of a chain of safe prefixes is countable. -/
theorem limit_ccc₀ (I : Iter₀ P₀ C f i) (h0 : ∅ ∈ i) (hl : ∀ k ∈ i, insert k k ∈ i)
    (hs : ∀ j, ∀ h : j ∈ i, Safe₀ (I.stage j h)) : HasCCC M.carrier I.poset := by
  intro A ha ht
  let D (t B : ZFSet.{u}) := ∀ z ∈ A, ∃ q₀ ∈ P₀.P, ∃ q ∈ C.pool i, z = ZFSet.pair q₀ q ∧
    (Agree (guide q C.indices) t → z ∈ B)
  have hP₀ := P₀.P_mem
  have hpool := C.pool_mem I.mem
  have hd : Definable2 M.carrier D := by
    unfold D
    zfdef [agree_def (V := M.carrier), guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  have hb := ctbl_mem ha
  have hr : Definable2 M.carrier fun _ t ↦ ∃ B ∈ ctbl M.carrier A, D t B := by zfdef [hd]
  obtain ⟨X, F, hx⟩ := coverage₀ I h0 hl (hs _ h0).prepared hr fun j hj _ hH ↦ by
    obtain ⟨t, ht', B, hB, hcov⟩ :=
      project_bound₀ I (I.stage j hj) (I.ord.isTransitive j hj) (hs _ hj) hH ha ht
    refine ⟨t, ht', B, hB, fun z hz ↦ ?_⟩
    obtain ⟨q₀, q, rfl, hq₀, hq⟩ := I.mem_iff.mp (ht.1 hz)
    exact ⟨q₀, hq₀, q, mem_pool.mpr hq, rfl, fun hagr ↦
      hcov _ hz (by rwa [guide₀_pair])⟩
  have hm := hx.mem
  have he : Definable2 M.carrier fun j B ↦ D (apply F j) B := by
    zfdef [hd, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨g, hg, hgg, hh⟩ := exists_selector_of_definable hx.cuts hb he hx.good
  have hc := isCountableIn_sUnion_of_isCountableIn (ran_mem hg)
    (values_countable hx.cuts hx.count hg hgg)
    (fun B h' ↦ ((mem_ctbl ha).mp (ZFSet.pair_mem_prod.mp
      (hgg.1 (mem_ran.mp h').choose_spec)).2).2.2)
  refine isCountableIn_of_subset ha (sUnion_mem (ran_mem hg)) ?_ hc
  intro z hz
  obtain ⟨q₀, q, rfl, -, hq⟩ := I.mem_iff.mp (ht.1 hz)
  obtain ⟨j, hj, hag⟩ := hx.cover _ hq.pattern (hq.dom_eq.symm ▸ hq.bound)
  obtain ⟨a₀, -, a, -, heq, himp⟩ := hh _ hj _ hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgg)
    ((dom_eq_of_isFunc hgg).symm ▸ hj)⟩, himp hag⟩

end TopologyByExample.Forcing.Boolean.GuidedIter
