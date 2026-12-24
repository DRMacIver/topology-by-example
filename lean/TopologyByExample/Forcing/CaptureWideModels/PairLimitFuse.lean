/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairLimitNoFail

/-!
# Multi-segment fusion and `limit_answers` for `PairIter`

Mirroring `CapturePure/{Fuse,CoverCuts,Limit}.lean` for pattern-guided
extra-vertex iterations `PairIter C B f δ`:

1. `PairIter.projFilter`: projection of a `K.poset`-generic filter to an
   earlier cut `I : PairIter C B f i`.
2. `PairIter.Decision.active_support`: under `K.Safe`, the conditions in a
   deciding antichain of `K.augmented` whose tails agree with `s` have a
   countable union of domains `X ⊆ δ` inside `M.carrier`.
3. `PairIter.PairMixing.fuse`: fuses an `ω`-sequence of propagating events
   along any `H : Cuts M.carrier i δ x` into a single matching condition
   `(a, p) ∈ K.poset.P` extending `(a, u)` and covering a prescribed countable
   subset `X ⊆ δ \ i`.
4. `PairIter.PairMixing.limit_answers`: at any limit ordinal `δ`, if every
   proper segment satisfies `Answers`, then `Answers I K` holds for every
   prefix cut `I = K.stage i hi`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k δ f p q r a b u v w s t T E F X A x : ZFSet.{u}} {G : Set ZFSet.{u}}
  {e : ZFSet.{u} → ZFSet.{u}}

namespace PairIter

/-- Projection of a `K.poset`-filter to an earlier cut `I : PairIter C B f i`. -/
def projFilter (K : PairIter C B f δ) (I : PairIter C B f i) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  projImage I.poset (PairIter.cutGraph K I) G

/-- Projecting a `K.poset`-generic filter yields an `I.poset`-generic filter. -/
theorem projFilter_generic (K : PairIter C B f δ) (I : PairIter C B f i)
    (h : i ⊆ δ) (hG : IsGeneric K.poset G) :
    IsGeneric I.poset (K.projFilter I G) :=
  projImage_generic (K.hasProjection_cut I h) hG

/-- Any condition `(a, u) ∈ G` restricts into `K.projFilter I G`. -/
theorem cut_mem_projFilter (K : PairIter C B f δ) (I : PairIter C B f i)
    (h : i ⊆ δ) (_hG : IsGeneric K.poset G)
    (ha : a ∈ B.P) (hu : u ∈ C.pool δ) (hpG : ZFSet.pair a u ∈ G) :
    ZFSet.pair a (restrict u i) ∈ K.projFilter I G := by
  have hrp : ZFSet.pair a (restrict u i) ∈ I.poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut I.mem)⟩
  refine ⟨hrp, ZFSet.pair a u, hpG, ?_⟩
  rw [PairIter.apply_cutGraph K I h ha hu]
  exact I.poset.le_refl _ hrp

/-- Compatibility of `projFilter` across nested cuts `i ⊆ j ⊆ δ`. -/
theorem projFilter_comp (K : PairIter C B f δ) (J : PairIter C B f j) (I : PairIter C B f i)
    (hij : i ⊆ j) (hjk : j ⊆ δ) (hG : IsGeneric K.poset G) :
    J.projFilter I (K.projFilter J G) = K.projFilter I G := by
  ext z
  constructor
  · rintro ⟨hz, y, ⟨hy, x, hxG, hxy⟩, hyz⟩
    obtain ⟨ax, hax, ux, hux, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hxG)
    obtain ⟨ay, hay, uy, huy, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [PairIter.apply_cutGraph K J hjk hax hux] at hxy
    rw [PairIter.apply_cutGraph J I hij hay huy] at hyz
    refine ⟨hz, ZFSet.pair ax ux, hxG, ?_⟩
    rw [PairIter.apply_cutGraph K I (fun _ h ↦ hjk (hij h)) hax hux]
    have h1 := J.le_iff.mp hxy
    have hre : restrict (restrict ux j) i = restrict ux i := by
      ext w'; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hw', _⟩, l, hl, v', he⟩ ↦ ⟨hw', l, hl, v', he⟩,
        fun ⟨hw', l, hl, v', he⟩ ↦ ⟨⟨hw', l, hij hl, v', he⟩, l, hl, v', he⟩⟩
    have hle_i : I.poset.Le (ZFSet.pair ax (restrict ux i)) (ZFSet.pair ay (restrict uy i)) :=
      I.le_iff.mpr ⟨hax, mem_pool.mpr ((mem_pool.mp hux).cut I.mem),
        hay, mem_pool.mpr ((mem_pool.mp huy).cut I.mem), h1.2.2.2.2.1,
        by rw [← hre]; exact h1.2.2.2.2.2.cut ((mem_pool.mp hux).cut J.mem).fn
            (mem_pool.mp huy).fn I.ord⟩
    exact hle_i.trans hyz
  · rintro ⟨hz, x, hxG, hxz⟩
    obtain ⟨ax, hax, ux, hux, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hxG)
    rw [PairIter.apply_cutGraph K I (fun _ h ↦ hjk (hij h)) hax hux] at hxz
    have huj : restrict ux j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp hux).cut J.mem)
    have hre : restrict (restrict ux j) i = restrict ux i := by
      ext w'; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hw', _⟩, l, hl, v', he⟩ ↦ ⟨hw', l, hl, v', he⟩,
        fun ⟨hw', l, hl, v', he⟩ ↦ ⟨⟨hw', l, hij hl, v', he⟩, l, hl, v', he⟩⟩
    refine ⟨hz, ZFSet.pair ax (restrict ux j), K.cut_mem_projFilter J hjk hG hax hux hxG, ?_⟩
    rw [PairIter.apply_cutGraph J I hij hax huj, hre]
    exact hxz

private theorem tails_mono_sub {lo hi : ZFSet.{u}} (hlo : lo ∈ M.carrier) (hhi : hi ∈ M.carrier)
    (hsub : lo ⊆ hi) {w' : ZFSet.{u}} (hw' : w' ∈ C.tails hi) : w' ∈ C.tails lo := by
  have hp : w' ∈ (C.sys.tail hhi).P := hw'
  exact show w' ∈ (C.sys.tail hlo).P from
    System.mem_poset.mpr ⟨(System.mem_poset.mp hp).1, fun l hl ↦
      ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).1,
        fun hll ↦ (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hp).2 hl)).2 (hsub hll)⟩⟩

private theorem pool_mono_sub {lo hi : ZFSet.{u}} (hsub : lo ⊆ hi)
    {u' : ZFSet.{u}} (hu' : u' ∈ C.pool lo) : u' ∈ C.pool hi :=
  mem_pool.mpr ((mem_pool.mp hu').mono hsub)

private theorem augP_sub_amb {lo : ZFSet.{u}} (hi : i ∈ M.carrier) (hlo : lo ∈ M.carrier)
    (hilo : i ⊆ lo) (hlod : lo ⊆ δ) :
    augP C B lo ⊆ ZFSet.prod (ZFSet.prod B.P (C.pool δ)) (C.tails i) := by
  intro z hz
  obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨b', hb', r', hr', rfl⟩ := ZFSet.mem_prod.mp hp'
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hb', pool_mono_sub hlod hr'⟩,
     tails_mono_sub hi hlo hilo hw'⟩

/-! ### 1. Active support of a deciding antichain under `Safe` -/

/-- Under `K.Safe`, the conditions in a deciding antichain `A` of `K.augmented`
whose tails agree with a tail pattern `s` cover only countably many coordinates
in `M.carrier`. -/
theorem Decision.active_support {K : PairIter C B f δ} (D : K.Decision E t A)
    (hSafe : K.Safe) (hs : C.Pattern δ s) :
    ∃ X ∈ M.carrier, X ⊆ δ ∧ IsCountableIn M.carrier X ∧
      ∀ a u w, ZFSet.pair (ZFSet.pair a u) w ∈ A → w ⊆ s → dom u ⊆ X := by
  have hH := hs.generic rfl K.mem
  let W := M.extend (C.sys.tail K.mem) hH
  have hfix : FixedCounts M.carrier W.carrier := by
    obtain ⟨N, hc, -, -, htN⟩ := hSafe.prepared
    exact ⟨subset_genericExtension _ hH.one_mem,
      fun _ hG' ↦ (CaptureWide.fixed_middle hc (htN _ hH)
        (subset_genericExtension _ hH.one_mem)).old _ hG'⟩
  have hccc : HasCCC W.carrier (K.poset.lift hfix.sub) := hSafe.stays hH
  let s' := System.total hH
  have hs'W : s' ∈ W.carrier := System.total_mem hH
  let Bset := ZFSet.sep (fun z ↦ ∃ u' ∈ K.poset.P, ∃ w' ∈ (C.sys.tail K.mem).P,
    z = ZFSet.pair u' w' ∧ w' ⊆ s') A
  have hBset_m : Bset ∈ W.carrier := by
    have _ := hfix.sub K.poset.P_mem; have _ := hfix.sub (C.sys.tail K.mem).P_mem
    have _ := hfix.sub D.mem; have _ := hs'W
    exact sep_mem_of_definable (by zfdef) (hfix.sub D.mem)
  let Proj := ZFSet.sep (fun u' ↦ ∃ w' ∈ (C.sys.tail K.mem).P,
    ZFSet.pair u' w' ∈ Bset) K.poset.P
  have hProj_m : Proj ∈ W.carrier := by
    have _ := hfix.sub (C.sys.tail K.mem).P_mem; have _ := hBset_m
    exact sep_mem_of_definable (by zfdef) (hfix.sub K.poset.P_mem)
  have hProj_anti : (K.poset.lift hfix.sub).IsAntichain Proj := by
    refine ⟨ZFSet.sep_subset, fun u₁ hu₁ u₂ hu₂ hne ⟨u', hu', hu1, hu2⟩ ↦ ?_⟩
    obtain ⟨-, w₁, hw₁, hm₁⟩ := ZFSet.mem_sep.mp hu₁
    obtain ⟨-, w₂, hw₂, hm₂⟩ := ZFSet.mem_sep.mp hu₂
    obtain ⟨hm₁A, _, _, _, _, he₁, hws₁⟩ := ZFSet.mem_sep.mp hm₁
    obtain ⟨hm₂A, _, _, _, _, he₂, hws₂⟩ := ZFSet.mem_sep.mp hm₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨w', hw', hw1, hw2⟩ := tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
    have hcomp : K.augmented.Compat (ZFSet.pair u₁ w₁) (ZFSet.pair u₂ w₂) :=
      ⟨ZFSet.pair u' w', ZFSet.pair_mem_prod.mpr ⟨hu', hw'⟩,
        prodPoset_le_iff.mpr ⟨hu1, hw1⟩, prodPoset_le_iff.mpr ⟨hu2, hw2⟩⟩
    exact D.max.1.2 _ hm₁A _ hm₂A (fun h ↦ hne (ZFSet.pair_inj.mp h).1) hcomp
  have hProj_cnt : IsCountableIn W.carrier Proj := hccc Proj hProj_m hProj_anti
  let fproj := ZFSet.pairSep (fun z u' ↦ ∃ w' ∈ (C.sys.tail K.mem).P, z = ZFSet.pair u' w')
    Bset Proj
  have hfp_m : fproj ∈ W.carrier := by
    have _ := hfix.sub (C.sys.tail K.mem).P_mem
    exact pairSep_mem (by zfdef) hBset_m hProj_m
  have hfp_inj : IsInjection Bset Proj fproj := by
    refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ u' _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨_, u', hu', w', hw', rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ⟨u', Filling.pair_mem_pairSep.mpr
        ⟨hz, ZFSet.mem_sep.mpr ⟨hu', w', hw', hz⟩, w', hw', rfl⟩,
        fun u'' hu'' ↦
          (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hu'').2.2.choose_spec.2).1.symm⟩
    · obtain ⟨_, _, _, _, he₁⟩ := Filling.pair_mem_pairSep.mp h₁
      obtain ⟨_, _, _, _, he₂⟩ := Filling.pair_mem_pairSep.mp h₂
      obtain ⟨hA₁, u₁, hu₁, w₁, hw₁, he₁', hws₁⟩ := ZFSet.mem_sep.mp hz₁
      obtain ⟨hA₂, u₂, _, w₂, hw₂, he₂', hws₂⟩ := ZFSet.mem_sep.mp hz₂
      rw [he₁'] at he₁ hA₁ ⊢; rw [he₂'] at he₂ hA₂ ⊢
      have heq12 : u₁ = u₂ := (ZFSet.pair_inj.mp he₁).1.trans (ZFSet.pair_inj.mp he₂).1.symm
      rw [← heq12] at hA₂ ⊢
      obtain ⟨w', hw', hw1, hw2⟩ := tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
      by_contra hne
      exact D.max.1.2 _ hA₁ _ hA₂ hne
        ⟨ZFSet.pair u₁ w', ZFSet.pair_mem_prod.mpr ⟨hu₁, hw'⟩,
          prodPoset_le_iff.mpr ⟨K.poset.le_refl _ hu₁, hw1⟩,
          prodPoset_le_iff.mpr ⟨K.poset.le_refl _ hu₁, hw2⟩⟩
  have hBset_cnt : IsCountableIn W.carrier Bset :=
    isCountableIn_of_hasInjectionIn hBset_m hProj_m ⟨fproj, hfp_m, hfp_inj⟩ hProj_cnt
  have hBM : Bset ∈ M.carrier := hfix.old A D.mem Bset hBset_m ZFSet.sep_subset hBset_cnt
  have hBcntM : IsCountableIn M.carrier Bset := hfix.down hBM hBset_cnt
  let Doms := ZFSet.sep (fun d ↦ ∃ a ∈ B.P, ∃ u' ∈ C.pool δ, ∃ w' ∈ C.tails δ,
    ZFSet.pair (ZFSet.pair a u') w' ∈ Bset ∧ d = dom u')
    (powersetIn M.carrier δ)
  have hDoms_m : Doms ∈ M.carrier := by
    have _ := hBM; have _ := B.P_mem; have _ := C.pool_mem K.mem; have _ := C.tails_internal δ K.mem
    exact sep_mem_of_definable (by zfdef [dom_def (V := M.carrier), dom_mem])
      (powersetIn_mem K.mem)
  have hX_m : ZFSet.sUnion Doms ∈ M.carrier := sUnion_mem hDoms_m
  have hX_sub : ZFSet.sUnion Doms ⊆ δ := fun l hl ↦ by
    obtain ⟨d, hd, hld⟩ := ZFSet.mem_sUnion.mp hl
    exact ((mem_powersetIn K.mem).mp (ZFSet.mem_sep.mp hd).1).2 hld
  have hDoms_cnt : IsCountableIn M.carrier Doms := by
    let g := ZFSet.pairSep (fun z d ↦ ∃ a ∈ B.P, ∃ u' ∈ C.pool δ, ∃ w' ∈ C.tails δ,
      z = ZFSet.pair (ZFSet.pair a u') w' ∧ d = dom u')
      Bset Doms
    have hgm : g ∈ M.carrier := by
      have _ := hBM; have _ := hDoms_m; have _ := B.P_mem
      have _ := C.pool_mem K.mem; have _ := C.tails_internal δ K.mem
      exact pairSep_mem (by zfdef [dom_def (V := M.carrier), dom_mem]) hBM hDoms_m
    have hgf : ZFSet.IsFunc Bset Doms g := by
      refine ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩
      have hzp := D.max.1.1 (ZFSet.sep_subset hz)
      obtain ⟨p', hp', w', hw', rfl⟩ := ZFSet.mem_prod.mp hzp
      obtain ⟨a, ha, u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
      have hdm : dom u' ∈ powersetIn M.carrier δ :=
        (mem_powersetIn K.mem).mpr ⟨dom_mem (mem_pool.mp hu').mem, (mem_pool.mp hu').bound⟩
      have hdD : dom u' ∈ Doms := ZFSet.mem_sep.mpr ⟨hdm, a, ha, u', hu', w', hw', hz, rfl⟩
      refine ⟨dom u', Filling.pair_mem_pairSep.mpr ⟨hz, hdD, a, ha, u', hu', w', hw', rfl, rfl⟩,
        fun d' hd' ↦ ?_⟩
      obtain ⟨_, _, _, _, _, _, h1, rfl⟩ := (Filling.pair_mem_pairSep.mp hd').2.2
      obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp h1
      rw [(ZFSet.pair_inj.mp h2).2]
    have hgran : ran g = Doms := ZFSet.ext fun d ↦ by
      constructor
      · intro hd; obtain ⟨z, hz⟩ := mem_ran.mp hd; exact (ZFSet.pair_mem_prod.mp (hgf.1 hz)).2
      · intro hd
        obtain ⟨_, a, ha, u', hu', w', hw', hz, rfl⟩ := ZFSet.mem_sep.mp hd
        exact mem_ran.mpr ⟨ZFSet.pair (ZFSet.pair a u') w',
          Filling.pair_mem_pairSep.mpr ⟨hz, hd, a, ha, u', hu', w', hw', rfl, rfl⟩⟩
    rw [← hgran]
    exact countable_range hBM hBcntM hgm hgf
  have hX_cnt : IsCountableIn M.carrier (ZFSet.sUnion Doms) :=
    isCountableIn_sUnion_of_isCountableIn hDoms_m hDoms_cnt fun d hd ↦ by
      obtain ⟨_, a, _, u', hu', _, _, _, rfl⟩ := ZFSet.mem_sep.mp hd
      exact (mem_pool.mp hu').countable
  refine ⟨ZFSet.sUnion Doms, hX_m, hX_sub, hX_cnt, fun a u' w' hA hws ↦ ?_⟩
  have hzp := D.max.1.1 hA
  obtain ⟨p', hp', w'', hw'', he⟩ := ZFSet.mem_prod.mp hzp
  obtain ⟨a', ha', u'', hu'', he2⟩ := ZFSet.mem_prod.mp hp'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
  have hws' : w' ⊆ s' := fun z hz ↦ by
    have hzs : z ∈ s := hws hz
    obtain ⟨l, y', rfl⟩ := (C.sys.function (System.mem_poset.mp hw'').1).1 z hz
    have hld : l ∈ dom w' := mem_dom.mpr ⟨y', hz⟩
    obtain ⟨q', hq', hq's, hq'c⟩ := hs.covers (dom w')
      (dom_mem (C.sys.internal (System.mem_poset.mp hw'').1))
      (System.mem_poset.mp hw'').2
      (C.sys.countable (System.mem_poset.mp hw'').1)
    obtain ⟨y'', hy''⟩ := mem_dom.mp (hq'c hld)
    have heq : y'' = y' := hs.fn.2 l y'' y' (hq's hy'') hzs
    have hq'H : q' ∈ C.follows δ s := ⟨hq', hq's⟩
    exact System.sub_total hH hq'H (heq ▸ hy'')
  have hB : ZFSet.pair (ZFSet.pair a u') w' ∈ Bset :=
    ZFSet.mem_sep.mpr ⟨hA, ZFSet.pair a u', ZFSet.pair_mem_prod.mpr ⟨ha', hu''⟩,
      w', hw'', rfl, hws'⟩
  have hdm : dom u' ∈ powersetIn M.carrier δ :=
    (mem_powersetIn K.mem).mpr ⟨dom_mem (mem_pool.mp hu'').mem, (mem_pool.mp hu'').bound⟩
  have hdD : dom u' ∈ Doms := ZFSet.mem_sep.mpr ⟨hdm, a, ha', u', hu'', w', hw'', hB, rfl⟩
  exact fun l hl ↦ ZFSet.mem_sUnion.mpr ⟨dom u', hdD, hl⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
