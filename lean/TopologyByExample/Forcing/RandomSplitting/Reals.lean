/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.Covering
public import TopologyByExample.Forcing.RandomSplitting.Separate
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.FilledTowers.Book

/-!
# The reals of the iteration with coding

* `IsCodingSetup.not_meagreCoveringEqAleph1In`: the limit stages add Cohen reals, so that
  `cov(ℳ) > ℵ₁` in the last model;
* `IsCodingSetup.existsQSetIn`: if the function `raw` takes each value cofinally often, then the
  coded reals of the ground model form an uncountable `Q`-set in the last model.

The second proof follows the one of `Avoid.existsQSetIn`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (isOrdinal_omega)

section Real

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {H : Set ZFSet.{u}}

private theorem two_eq : two = zfNat.{u} 2 := by
  ext b
  rw [mem_two, mem_zfNat_two_iff, show ({∅} : ZFSet.{u}) = zfNat.{u} 1 from
    ZFSet.ext fun x ↦ by simp [zfNat]]

/-- Finite binary sequences are finite partial functions. -/
private theorem seq_mem_cohen {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) : t ∈ cohen N ∧
    IsFunction t ∧ t ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := by
  obtain ⟨n, hn, htf⟩ := mem_finSeqs.mp ht
  have hf := isFunction_of_isFunc htf
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hs : t ⊆ ZFSet.prod ZFSet.omega (zfNat 2) := fun z hz ↦ by
    obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hm, hb⟩
  have hfin : {x | x ∈ t}.Finite := by
    refine ((Set.finite_lt_nat n).image fun k ↦
      ZFSet.pair (zfNat.{u} k) (apply t (zfNat k))).subset fun z hz ↦ ?_
    obtain ⟨m, hm, b, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
    exact ⟨m, zfNat_mem_iff.mp hm, by dsimp only; rw [apply_eq_of_mem hf hz]⟩
  refine ⟨mem_cohen.mpr ⟨hfin, fun z hz ↦ ?_, fun ξ h1 h2 ↦ zero_ne_one (hf.2 _ _ _ h1 h2)⟩, hf, hs⟩
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, two_eq ▸ hb⟩

/-- A condition is compatible with a finite sequence outside a given nowhere dense tree. -/
private theorem exists_seq {T p : ZFSet.{u}} (hT : IsNowhereDenseTree T) (hp : p ∈ cohen N) :
    ∃ q ∈ cohen N, p ⊆ q ∧ ∃ t ∈ rndBinSeqs.{u}, t ⊆ q ∧ t ∉ T := by
  obtain ⟨hpf, hps, hpc⟩ := mem_cohen.mp hp
  let a := ZFSet.sep (fun z ↦ z ∈ p) (ZFSet.prod ZFSet.omega.{u} (zfNat 2))
  have haf : IsFunction a := by
    refine ⟨fun z hz ↦ ?_, fun m b b' h h' ↦ ?_⟩
    · obtain ⟨m, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ⟨m, b, rfl⟩
    · have h := (ZFSet.mem_sep.mp h).2
      have h' := (ZFSet.mem_sep.mp h').2
      rcases mem_two.mp (ZFSet.pair_mem_prod.mp (hps h)).2 with rfl | rfl <;>
        rcases mem_two.mp (ZFSet.pair_mem_prod.mp (hps h')).2 with rfl | rfl
      exacts [rfl, (hpc m h h').elim, (hpc m h' h).elim, rfl]
  obtain ⟨s, hs, has⟩ := exists_binSeq_extending ZFSet.sep_subset haf
    (hpf.subset fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  obtain ⟨t, ht, hst, htT⟩ := hT.2 s hs
  obtain ⟨htc, htf, hts⟩ := seq_mem_cohen (N := N) ht
  refine ⟨p ∪ t, union_mem_cohen hp htc fun ξ j hj l _ h1 h2 ↦ ?_, fun _ h ↦
    ZFSet.mem_union.mpr (.inl h), t, ht, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), htT⟩
  exact htf.2 _ _ _ (hst (has (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.pair_mem_prod.mp (hts h2)).1, two_eq ▸ hj⟩, h1⟩))) h2

/-- The first `ω` coordinates of a generic function give a real which avoids all nowhere dense
trees. -/
theorem IsGenExt.exists_cohenReal (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) :
    ∃ y ∈ cantorRealsIn N', ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody y T := by
  obtain ⟨X, hXm, hXH⟩ := hH
  have hw := omega_mem (M := N')
  have h2 : zfNat.{u} 2 ∈ N' := trans hw (zfNat_mem_omega 2)
  have hR := rndBinSeqs_mem (M := N)
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ X, z ∈ p) (ZFSet.prod ZFSet.omega.{u} (zfNat 2))
  have hle {p q : ZFSet.{u}} (h : ZFSet.pair p q ∈ cohenLe N) : q ⊆ p := (pair_mem_cohenLe.mp h).2.2
  have hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨p, hp, i, hi, hni⟩ := hX.meets_dense (Φ := fun p ↦ ∃ i ∈ zfNat.{u} 2,
      ZFSet.pair n i ∈ p) (by
        have := trans (omega_mem (M := N)) (zfNat_mem_omega.{u} 2)
        have := trans (omega_mem (M := N)) hn
        generalize zfNat.{u} 2 = t at *
        tvdef) fun q hq ↦ by
        by_cases h : ∃ i ∈ zfNat.{u} 2, ZFSet.pair n i ∈ q
        · exact ⟨q, hq, hX.le_refl q hq, h⟩
        push Not at h
        have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := two_eq ▸ mem_two.mpr (.inl rfl)
        have h1 : ({ZFSet.pair n ∅} : ZFSet.{u}) ∈ cohen N := mem_cohen.mpr ⟨by simp, fun z hz ↦ by
          rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, mem_two.mpr (.inl rfl)⟩,
            fun ξ _ h ↦ zero_ne_one (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2.symm⟩
        have hu := union_mem_cohen hq h1 fun ξ j hj l _ h2 h3 ↦ by
          obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h3)
          exact (h j (two_eq ▸ hj) h2).elim
        exact ⟨_, hu, pair_mem_cohenLe.mpr ⟨hu, hq, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, ∅, h0,
          ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
    refine ⟨i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩, p, (hXH p).mpr hp, hni⟩,
      fun j hj ↦ ?_⟩
    obtain ⟨hj, q, hq, hnj⟩ := ZFSet.mem_sep.mp hj
    obtain ⟨r, hr, h1, h2⟩ := hX.directed p hp q ((hXH q).mp hq)
    have hrc := (mem_cohen.mp (hX.subset r hr)).2.2 n
    have h1 := hle h1 hni
    have h2 := hle h2 hnj
    rcases mem_two.mp (two_eq ▸ (ZFSet.pair_mem_prod.mp hj).2) with rfl | rfl <;>
      rcases mem_two.mp (two_eq ▸ hi) with rfl | rfl
    exacts [rfl, (hrc h2 h1).elim, (hrc h1 h2).elim, rfl]
  refine ⟨y, mem_cantorRealsIn.mpr ⟨sep_mem_of_definable ?_ (prod_mem hw h2), hy⟩,
    fun T hT hTn hb ↦ ?_⟩
  · tvdef
  obtain ⟨p, hp, t, ht, htp, htT⟩ := hX.meets_dense (Φ := fun p ↦ ∃ t ∈ rndBinSeqs.{u}, t ⊆ p ∧
    t ∉ T) (by tvdef) fun q hq ↦
      let ⟨p, hp, h1, h2⟩ := exists_seq hTn hq
      ⟨p, hp, pair_mem_cohenLe.mpr ⟨hp, hq, h1⟩, h2⟩
  exact htT (hb t ht fun z hz ↦ ZFSet.mem_sep.mpr ⟨(seq_mem_cohen (N := N) ht).2.2 hz, p,
    (hXH p).mpr hp, htp hz⟩)

end Real

namespace IsCodingSetup

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {B : Book M} {G : Set ZFSet.{u}}
  {e d c raw C L D : ZFSet.{u}}

/-- The iteration with coding adds Cohen reals cofinally often. -/
theorem not_meagreCoveringEqAleph1In (S : IsCodingSetup M V e d c raw C L D)
    (hB : IsCodingBook raw C L D B) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  rw [← st_top hG]
  rintro ⟨F, hF, hFi, hFn, hFc⟩
  have hR := rndBinSeqs_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  obtain ⟨b, hb, h⟩ := fsIter_aleph1_subset_stage M B.mem B.func hR
    (hasInjectionIn_trans hR hw aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset hw omega_subset_aleph1In)) (res_gen hG B.index_top) hF
        (fun T hT ↦ (mem_powersetIn (ground_subset hG B.index_top hR)).mpr
          ⟨trans hF hT, (hFn T hT).1⟩) hFi
  obtain ⟨a, ha, hba, hl⟩ := ProperIteration.exists_limit_stage hb
  have hFa (T : ZFSet.{u}) (hT : T ∈ F) : T ∈ St hG (B.index_lt ha) := by
    refine st_mono hG (B.index_lt ha) (B.index_lt hb) hba ?_
    have key (G' : Set ZFSet.{u}) (hG' : IsGeneric (B.poset (B.index_lt hb)) G')
        (he : G' = B.res G b) (h : T ∈ (M.extend _ hG').carrier) : T ∈ St hG (B.index_lt hb) := by
      subst he
      exact h
    exact key _ _ (res_res (B := B) (G := G) B.index_top (B.index_lt hb)
      (B.index_subset (B.index_lt hb))) (h T hT)
  obtain ⟨H, hX, hH, -⟩ := isGenExt_cohen hG S.code ha (S.good hB ha) (S.cohenAt hB ha hl.2.2)
  obtain ⟨y, hy, hyT⟩ := hX.exists_cohenReal hH
  obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
  have hi := B.index_succ ha
  obtain ⟨T, hT, hyT'⟩ := hFc y (mem_cantorRealsIn.mpr
    ⟨st_mono hG B.index_top hi (B.index_subset hi) hy, hyf⟩)
  exact hyT T (hFa T hT) (hFn T hT) hyT'

/-- **The coded reals form an uncountable `Q`-set.** -/
theorem existsQSetIn {x i fam s : ZFSet.{u}} (hs : IsCodingList V s)
    (hY : Avoid.Codes V x i fam)
    (S : IsCodingSetup M V e d c raw C (codingRel V fam s) (codingSup V s))
    (hB : IsCodingBook raw C (codingRel V fam s) (codingSup V s) B)
    (hhit : ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ a ∈ aleph2In M.carrier, α₀ ∈ a ∧ ZFSet.pair a F₀ ∈ raw)
    (hG : IsGeneric (B.poset B.index_top) G) : ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hVN : V ⊆ N := S.ground.trans hsub
  have e1 : aleph1In N = aleph1In V :=
    (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ _) hG).trans S.aleph1
  have h1V := aleph1In_mem (M := V)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have hxN := hVN hY.x_mem
  have hxF := isFunction_of_isFunc hY.func
  have hxp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply x ξ) ∈ x :=
    pair_apply_mem hxF ((dom_eq_of_isFunc hY.func).symm ▸ hξ)
  refine ⟨ran x, ran_mem hxN, fun hc ↦ not_isCountableIn_aleph1In (M := N) ?_, fun y hy ↦ ?_,
    fun A hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hVN h1V) (ran_mem hxN) ⟨x, hxN, ⟨fun z hz ↦ ?_,
      hY.func.2⟩, fun a ha b hb y _ h h' ↦ hY.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hY.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hY.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hVN hyM, hyf⟩
  -- the relation which codes `A`
  let R := ZFSet.pairSep (fun z ξ ↦ z = ∅ ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ x) (aleph1In V) (aleph1In V)
  have hR : R ∈ N := pairSep_mem ((((PureDelta0.isEmpty 0).and (PureDelta0.bex 2
    (PureDelta0.pair_mem 2 0 4))).toDefinable2 (M := N) [A, x]
      (by simpa using ⟨hA, hxN⟩)).of_iff fun _ _ ↦ Iff.rfl) (hVN h1V) (hVN h1V)
  have hRm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ∅ ξ ∈ R ↔ apply x ξ ∈ A := by
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨h0, hξ, rfl, _, h, hxp hξ⟩⟩
    rintro ⟨-, -, -, y, hy, hp⟩
    rwa [apply_eq_of_mem hxF hp]
  have hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := by
    rw [S.aleph1]
    exact Filling.pairSep_subset
  obtain ⟨F₀, hF₀, α₀, hα₀, h⟩ := FilteredBook.exists_name B.mem B.func (Φ := fun _ _ ↦ True)
    (σ := fun _ ↦ ∅) ((PureDelta0.eq 0 0).toPureFormula.of_iff
      fun _ _ _ _ ↦ iff_of_true rfl trivial) (fun _ ↦ empty_mem M.carrier) (fun _ _ _ _ _ h ↦
      h) (fun _ _ _ _ ↦ trivial) hG hR hRs trivial
  obtain ⟨a, ha, hαa, haF⟩ := hhit F₀ hF₀ α₀ hα₀
  have hα := succ_mem_aleph2In ha
  have hv : fsEvalRel M.carrier F₀ (gs (G := G) (B.index_lt hα)) = R :=
    (h _ hα (ZFSet.mem_insert_of_mem _ hαa)).2
  have hX := isGenExt_succ hG hα (S.good hB hα)
  have hH := exists_filter_succ hG hα
  have hrel : B.rel hα (B.res G (insert a a)) =
      twist (aleph1In V) (codingRel V fam s) (codingSup V s) R := by
    rcases hB _ hα _ (res_gen hG (B.index_lt hα)) with ⟨hl, -⟩ | ⟨a', -, h1, F₁, hF₁, h2⟩
    · exact (not_isLim_succ hl).elim
    obtain rfl := TopologyByExample.Forcing.Book.succ_inj h1
    obtain rfl := (isFunction_of_isFunc S.raw_func).2 _ _ _ hF₁ haF
    refine h2.trans ?_
    rw [S.aleph1]
    exact congrArg _ hv
  rw [hrel, S.aleph1] at hX
  rw [hrel, S.aleph1] at hH
  have hRK : R ∈ St hG (B.index_lt hα) := hv ▸ fsEvalRel_mem_ext (N := St hG (B.index_lt hα))
    (ground_subset hG _) hF₀ (gs_mem hG _)
  obtain ⟨Y, hYm, hYs⟩ := hs.exists_separating hY (S.ground.trans (ground_subset hG _)) hRK hX hH
  have hi := B.index_succ hα
  have hYN : Y ∈ N := (congrArg (fun N : CTM.{u} ↦ N.carrier) (st_top hG)).subset
    (st_mono hG B.index_top hi (B.index_subset hi) hYm)
  exact hY.exists_family hVN hYN fun ξ hξ ↦ (hRm hξ).symm.trans (hYs ξ hξ)

end IsCodingSetup

end TopologyByExample.IndependentSplitting
