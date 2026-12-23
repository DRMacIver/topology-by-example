/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.Unpredictable.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.System

/-!
# The unpredictability principle in the Hechler models

A condition of Hechler forcing is a finite sequence with a function on the finite sequences. If the
sequence is not empty, then the exchange of the first values `0` and `1`, in this sequence and in
the arguments of the function, gives another condition. So the unpredictability principle holds in
the models of Souslin's hypothesis obtained from this forcing, together with their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile DiamondModels TreePoset
  CanjarIteration Hechler Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J a b c d l s u v x y : ZFSet.{u}}

/-- The set of the pairs which are coded. -/
noncomputable abbrev seqPairs : ZFSet.{u} := ZFSet.prod FS ZFSet.omega

/-- The exchange of the first values in the arguments of the function. -/
noncomputable def turnedPairs : ZFSet.{u} :=
  ZFSet.pairSep (fun a b ↦ ∃ u ∈ FS, ∃ v ∈ FS, ∃ l ∈ ZFSet.omega, a = ZFSet.pair u l ∧
    b = ZFSet.pair v l ∧ ZFSet.pair u v ∈ exchanges) seqPairs seqPairs

private theorem args_mem : turnedPairs.{u} ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : FS.{u} ∈ V := finSeqs_mem_of_mem hw
  have hE : exchanges.{u} ∈ V := exchanges_mem
  exact pairSep_mem (by zfdef) (prod_mem hF hw) (prod_mem hF hw)

private theorem pair_mem_args (hu : u ∈ FS) (hl : l ∈ ZFSet.omega) :
    ZFSet.pair (ZFSet.pair u l) b ∈ turnedPairs ↔
      b = ZFSet.pair (turn ZFSet.omega exchange u) l := by
  have h := exchange_isLevelwise.{u}
  rw [turnedPairs, RandomGuess.pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, u', -, v, -, l', -, he, rfl, huv⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [((pair_mem_turns h).mp huv).2]
  · rintro rfl
    have h1 := turn_mem h hu
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hl⟩, ZFSet.pair_mem_prod.mpr ⟨h1, hl⟩, u, hu, _, h1, l,
      hl, rfl, rfl, (pair_mem_turns h).mpr ⟨hu, rfl⟩⟩

private theorem args_isInvolution : IsInvolution seqPairs turnedPairs.{u} where
  sub z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  total z hz := by
    obtain ⟨u, hu, l, hl, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨_, (pair_mem_args hu hl).mpr rfl⟩
  unique {a b b'} h h' := by
    obtain ⟨u, hu, l, hl, rfl⟩ := ZFSet.mem_prod.mp (RandomGuess.pair_mem_pairSep.mp h).1
    exact ((pair_mem_args hu hl).mp h).trans ((pair_mem_args hu hl).mp h').symm
  symm {a b} h := by
    obtain ⟨u, hu, l, hl, rfl⟩ := ZFSet.mem_prod.mp (RandomGuess.pair_mem_pairSep.mp h).1
    obtain rfl := (pair_mem_args hu hl).mp h
    have h1 := exchange_isLevelwise.{u}
    exact (pair_mem_args (turn_mem h1 hu) hl).mpr (by rw [turn_turn h1 hu])

section Images

variable (hJ : IsInjection seqPairs ZFSet.omega J)

include hJ

private theorem hinv : IsInvolution ZFSet.omega (onCodes seqPairs J turnedPairs) :=
  onCodes_isInvolution hJ args_isInvolution

/-- The codes in the image of a condition. -/
private theorem exists_code_img (hu : u ∈ FS) (hl : l ∈ ZFSet.omega) (hc : Codes J u l c) :
    ∃ d ∈ ZFSet.omega, Codes J (turn ZFSet.omega exchange u) l d ∧
      ∀ x, c ∈ img base (onBase (onCodes seqPairs J turnedPairs)) x ↔ d ∈ x := by
  have h1 := turn_mem exchange_isLevelwise hu
  obtain ⟨d, hd, hdJ⟩ := exists_code hJ (ZFSet.pair_mem_prod.mpr ⟨h1, hl⟩)
  exact ⟨d, hd, hdJ, fun x ↦ code_mem_img hJ args_isInvolution
    ((pair_mem_args h1 hl).mpr (by rw [turn_turn exchange_isLevelwise hu])) hdJ hc⟩

private theorem hechlerCond_img (h : HechlerCond x ZFSet.omega FS J) :
    HechlerCond (img base (onBase (onCodes seqPairs J turnedPairs)) x) ZFSet.omega FS J := by
  obtain ⟨s, hs, hst, hc, hm⟩ := h
  have hl := exchange_isLevelwise.{u}
  refine ⟨_, turn_mem hl hs, hasStem_img (hinv hJ) hs hst, fun c hcω hcx ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨d, hd, hdc⟩ := (onBase_isInvolution (hinv hJ)).mem_img.mp hcx
    have hcd := (number_mem_onBase (hinv hJ) hcω).mp ((onBase_isInvolution (hinv hJ)).symm hdc)
    have hdω := (ZFSet.pair_mem_prod.mp ((hinv hJ).sub hcd)).2
    obtain ⟨u, hu, l, hlω, hj⟩ := hc d hdω hd
    obtain ⟨b, hb, hbc⟩ := (pair_mem_onCodes hJ hj).mp ((hinv hJ).symm hcd)
    obtain rfl := (pair_mem_args hu hlω).mp hb
    exact ⟨_, turn_mem hl hu, l, hlω, hbc⟩
  · obtain ⟨m, hmω, h⟩ := hm _ (turn_mem hl hu)
    refine ⟨m, hmω, fun l hlω c _ hj ↦ ?_⟩
    obtain ⟨d, hd, hdj, hdx⟩ := exists_code_img hJ hu hlω hj
    exact (hdx x).trans (h l hlω d hd hdj)

private theorem hechlerOrder_img (hyb : y ⊆ base) (h : HechlerOrder x y ZFSet.omega FS J)
    (hy : ∃ z ∈ y, z ∈ firsts) :
    HechlerOrder (img base (onBase (onCodes seqPairs J turnedPairs)) x)
      (img base (onBase (onCodes seqPairs J turnedPairs)) y) ZFSet.omega FS J := by
  have hl := exchange_isLevelwise.{u}
  refine ⟨(onBase_isInvolution (hinv hJ)).img_mono h.1, ?_⟩
  rintro u hu hyu k hk ⟨_, -, rfl, hvx⟩ l hlω c hc hj hcy
  obtain ⟨d, hd, hdj, hdy⟩ := exists_code_img hJ hu hlω hj
  have hmove {n i j : ZFSet.{u}} (hi : ZFSet.pair n i ∈ y) (hij : Tr exchange n i j) :
      ZFSet.pair n j ∈ u :=
    (hyu _ ((pair_mem_img (hinv hJ)).mpr ⟨i, hi, hij⟩)).resolve_left pair_notMem_omega
  have hd0 : dom u ≠ ∅ := by
    obtain ⟨z, hz, hzf⟩ := hy
    obtain ⟨i, hi, rfl⟩ := mem_firsts.mp hzf
    obtain ⟨j, hj⟩ := hl.total ∅ ZFSet.omega_zero i hi
    have h1 : ∅ ∈ dom u := mem_dom.mpr ⟨j, hmove hz hj⟩
    exact fun h0 ↦ ZFSet.notMem_empty ∅ (h0 ▸ h1)
  have hk' : Tr exchange (dom u) k k :=
    tr_exchange.mpr ⟨finSeqs_dom_mem_omega hu, hk, hk, .inr (.inr ⟨rfl, fun h ↦ absurd h hd0⟩)⟩
  refine h.2 _ (turn_mem hl hu) (fun z hz ↦ ?_) k hk
    ⟨_, snoc_mem_finSeqs (turn_mem hl hu) hk, rfl, fun z hz ↦ ?_⟩ l hlω d hd hdj ((hdy y).mp hcy)
  · rcases ZFSet.mem_union.mp (hyb hz) with hzp | hzω
    · obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp hzp
      obtain ⟨j, hj⟩ := hl.total n hn i hi
      exact .inr ((mem_turn hl hu).mpr ⟨j, hmove hz hj, hl.symm hj⟩)
    · exact .inl hzω
  · have hs := snoc_mem_finSeqs hu hk
    rw [← turn_snoc hl hu hk'] at hz
    obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (turn_mem hl hs)
    obtain ⟨n, -, j, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨i, hi, hij⟩ := (mem_turn hl hs).mp hz
    obtain ⟨i', hi', hii⟩ := (pair_mem_img (hinv hJ)).mp (hvx hi)
    exact hl.unique (hl.symm hii) hij ▸ hi'

end Images

variable (M : CTM.{u})

private theorem exists_first (hV : M.carrier ⊆ V) (hxV : x ∈ V)
    (hx : (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M)).Cond x) :
    ∃ y ∈ V, (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M)).Order y x ∧
      ∃ z ∈ y, z ∈ firsts := by
  have hJM := pairCode_mem M
  have hJ := isInjection_pairCode M
  have hxP := (BoundedPoset.mem_poset hV).mpr ⟨hxV, hx⟩
  obtain ⟨s, hs, φ, hφ, h⟩ := hechler_reads hJM hJ hV hxP
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  rcases m with _ | m
  · obtain rfl : s = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
      obtain ⟨i, hi, -⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.notMem_empty _ hi
    have hk := apply_mem_codomain ((mem_funsIn FS_mem omega_mem).mp hφ).2 hs
    obtain ⟨y, hy, h'⟩ := exists_hechler hJM hJ hV (snoc_mem_finSeqs hs hk) hφ
    have h1 := (BoundedPoset.poset_le hV).mp ((hechler_le hJM hJ hV hy hxP h' h hs hφ hφ).mpr
      (HLe.step hs hk fun _ h ↦ h))
    refine ⟨y, h1.1, h1.2.2, _, h'.1.1 (mem_snoc.mpr (.inl rfl)), mem_firsts.mpr ⟨_, hk, ?_⟩⟩
    rw [dom_eq_of_isFunc hf]
    rfl
  · obtain ⟨k, hk, -⟩ := hf.2 ∅ (zfNat_mem_iff.mpr (Nat.succ_pos m))
    exact ⟨x, hxV, ⟨hx, hx, BoundedPoset.refl _ x hx.1 hx.2⟩, _, h.1.1 hk,
      mem_firsts.mpr ⟨k, (ZFSet.pair_mem_prod.mp (hf.1 hk)).2, rfl⟩⟩

private theorem isLocalSwap_hechler :
    IsLocalSwap (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M))
      (onBase (onCodes seqPairs (pairCode M) turnedPairs)) firsts zeroPair where
  invol := onBase_isInvolution (hinv (isInjection_pairCode M))
  mem := have := M.model
    onBase_mem (onCodes_mem (prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem) (pairCode_mem M)
      args_mem)
  set_mem := have := M.model; firsts_mem
  cond_mem := have := M.model; singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  cond := by
    have h {c : ZFSet.{u}} (hc : c ∈ ZFSet.omega) : c ∉ zeroPair := fun h ↦
      pair_notMem_omega (ZFSet.mem_singleton.mp h ▸ hc)
    refine ⟨subset_base_of_mem_finSeqs zeroPair_mem_finSeqs, _, zeroPair_mem_finSeqs,
      ⟨fun _ h ↦ h, fun _ h ↦ .inl h⟩, fun c hc hcz ↦ absurd hcz (h hc), fun u _ ↦
        ⟨∅, ZFSet.omega_zero, fun l _ c hc _ ↦ iff_of_false (h hc) (ZFSet.notMem_empty l)⟩⟩
  sub _ _ h := h.2.2.1
  closed _ _ := firsts_closed (hinv (isInjection_pairCode M))
  dense _ _ hV _ := exists_first M hV
  img_cond V _ hV x _ hx _ :=
    ⟨ZFSet.sep_subset, hechlerCond_img (isInjection_pairCode M) hx.2⟩
  img_order x y h hy := hechlerOrder_img (isInjection_pairCode M) h.2.1.1 h.2.2 hy
  incompat V _ hV x _ hx := by
    obtain ⟨-, s, hs, hst, -⟩ := hx
    exact not_img_zeroPair_subset (hinv (isInjection_pairCode M)) hs hst

/-- **The unpredictability principle in the Hechler models without Souslin trees**, with
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_hechler_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine exists_unpredictable_of_hasSwap (exists_hechler_souslinFree power)
    (fun M ↦ supplies_hechler_isPicIn M _ _) (fun M ↦ supplies_hechler_addsReal M _ _)
    (fun M ↦ (isDetermined_spec _ _ _).invariant_souslinFree) fun M ↦ ?_
  obtain ⟨T, c, hT, hc, hi⟩ := (isLocalSwap_hechler M).exists_hasSwap 2 fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  exact ⟨T, c, _, hT, hc, (isLocalSwap_hechler M).cond_mem,
    Supplies.atLimits_alternate (BoundedPoset.supplies _ _ _ hi)⟩

end TopologyByExample.Forcing.Unpredictable
