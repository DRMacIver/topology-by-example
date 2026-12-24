/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPush
public import TopologyByExample.Forcing.CaptureTheta.TupleZero
public import TopologyByExample.Forcing.CaptureTheta.PullName

/-!
# Base projections, Sacks-tuple names, and `S`-steps for `PairIter`

We supply three reusable building blocks connecting `PairIter C B f i`
to `ReadTableTower` and `CaptureBranch`:

1. `PairIter.baseProjGraph` and `PairIter.hasProjection_base`: the map
   `(a, p) ↦ a` is a forcing projection `HasProjection B I.poset` for
   every `PairIter C B f i`.
2. `PairIter.sacksZName`: pulling `sacksTupleName c n` along `baseProjGraph`
   gives the canonical generic `n`-tuple name in `I.poset`, satisfying both
   `z_mem_tuples` and `z_dropLast` automatically.
3. `PairIter.ofIter` and `PairIter.toIter`: exact order isomorphism between
   `C.Iter f i` and `PairIter C B f_pair i` whenever `B.P = {B.one}`
   (specifically `B = extraZero c 0`).
4. `PairIter.hasProjection_of_step`: generalized `HasProjection` from
   `I₁ : PairIter C B₁ f₁ i` to `I₀ : PairIter C B₀ f₀ i` along any
   guide-preserving coordinatewise projection `π_j : entries → entries`
   (covering `L`, Case 1 `S`, and Case 2 `C_l ↾ B` uniformly!).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CapturePatterns CaptureIteration
open CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {i j f f₀ f₁ g : ZFSet.{u}}

namespace PairIter

/-! ### 1. Base projection `(a, p) ↦ a` and `sacksZName` -/

/-- Graph of the base projection `(a, p) ↦ a` from `I.poset` to `B`. -/
def baseProjGraph (I : PairIter C B f i) : ZFSet.{u} :=
  ZFSet.pairSep (fun x a ↦ ∃ p ∈ C.pool i, x = ZFSet.pair a p) I.poset.P B.P

/-- Evaluating `baseProjGraph` on `(a, p) ∈ I.poset.P`. -/
theorem apply_baseProjGraph (I : PairIter C B f i) {a p : ZFSet.{u}}
    (ha : a ∈ B.P) (hp : p ∈ C.pool i) :
    apply I.baseProjGraph (ZFSet.pair a p) = a := by
  have hfunc : ZFSet.IsFunc I.poset.P B.P I.baseProjGraph := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨a', Filling.pair_mem_pairSep.mpr ⟨hx, ha', p', hp', rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, _, _, he⟩ := Filling.pair_mem_pairSep.mp hy
    exact (ZFSet.pair_inj.mp he).1.symm
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, ha, p, hp, rfl⟩)

/-- `(a, p) ↦ a` is a forcing projection `HasProjection B I.poset`. -/
theorem hasProjection_base (I : PairIter C B f i) :
    HasProjection B I.poset I.baseProjGraph where
  mem := by
    have _ := B.P_mem; have _ := C.pool_mem I.mem
    exact pairSep_mem (by zfdef) I.poset.P_mem B.P_mem
  func := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨a', Filling.pair_mem_pairSep.mpr ⟨hx, ha', p', hp', rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, _, _, he⟩ := Filling.pair_mem_pairSep.mp hy
    exact (ZFSet.pair_inj.mp he).1.symm
  map_one := by
    rw [show I.poset.one = ZFSet.pair B.one ∅ from rfl,
      I.apply_baseProjGraph B.one_mem_P (mem_pool.mpr (C.empty_valid i))]
  onto := fun a ha ↦
    ⟨ZFSet.pair a ∅, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (C.empty_valid i)⟩,
      I.apply_baseProjGraph ha (mem_pool.mpr (C.empty_valid i))⟩
  mono := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [I.apply_baseProjGraph ha hp, I.apply_baseProjGraph hb hq]
    exact (I.le_iff.mp hle).2.2.2.2.1
  lift := fun x hx b hb hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [I.apply_baseProjGraph ha hp] at hle
    refine ⟨ZFSet.pair b p, ZFSet.pair_mem_prod.mpr ⟨hb, hp⟩, ?_, ?_⟩
    · exact I.le_iff.mpr ⟨hb, hp, ha, hp, hle,
        I.extends_of_subset hb (mem_pool.mp hp) (mem_pool.mp hp) fun _ h ↦ h⟩
    · rw [I.apply_baseProjGraph hb hp]; exact B.le_refl b hb

/-- Canonical generic `n`-tuple name in a `PairIter` over `extraZero c n`. -/
def sacksZName {c : Construction M.carrier} {n : ℕ} (I : PairIter C (extraZero c n) f i) :
    ZFSet.{u} :=
  pullName I.poset (extraZero c n) I.baseProjGraph (sacksTupleName c n)

/-- `sacksZName` is a valid `I.poset`-name. -/
theorem sacksZName_isName {c : Construction M.carrier} {n : ℕ}
    (I : PairIter C (extraZero c n) f i) :
    Name I.poset I.sacksZName :=
  ⟨pullName_mem I.hasProjection_base (sacksTupleName_mem c n),
   isName_pullName _ _ _ (sacksTupleName_isName c n)⟩

/-- `sacksZName` evaluates to an `n`-tuple of Cantor reals in every generic extension. -/
theorem sacksZName_mem_tuples {c : Construction M.carrier} {n : ℕ}
    (I : PairIter C (extraZero c n) f i) {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) :
    val G I.sacksZName ∈
      tuples (M.extend I.poset hG).carrier
        (cantorRealsIn (M.extend I.poset hG).carrier) (zfNat n) := by
  rw [sacksZName, val_pullName hG (sacksTupleName_isName c n)]
  have hG₀ := projImage_generic I.hasProjection_base hG
  have hz₀ := (TupleTower.zero' c).z_mem_tuples n _ hG₀
  exact cantor_tuples_sub (projImage_ext_sub I.hasProjection_base hG) n hz₀

/-- Dropping the last `k` coordinates of `sacksZName` recovers the `n`-tuple name
under any `projGraph` lifting `forgetZero c n k`. -/
theorem sacksZName_dropLast {c : Construction M.carrier} {n k : ℕ}
    (I₀ : PairIter C (extraZero c n) f₀ i)
    (I₁ : PairIter C (extraZero c (n + k)) f₁ i)
    (hπ : HasProjection (extraZero c n) (extraZero c (n + k)) (forgetZero c n k))
    (hπ_p : HasProjection I₀.poset I₁.poset (projGraph I₀ I₁ (forgetZero c n k)))
    {G : Set ZFSet.{u}} (hG : IsGeneric I₁.poset G) :
    dropLast n (val G I₁.sacksZName) =
      val (projImage I₀.poset (projGraph I₀ I₁ (forgetZero c n k)) G) I₀.sacksZName := by
  rw [sacksZName, sacksZName, val_pullName hG (sacksTupleName_isName c (n + k)),
    val_pullName (projImage_generic hπ_p hG) (sacksTupleName_isName c n)]
  have hG_nk := projImage_generic I₁.hasProjection_base hG
  have hdrop := (TupleTower.zero' c).z_dropLast n k _ hG_nk
  change dropLast n (val (projImage (extraZero c (n + k)) I₁.baseProjGraph G)
      (sacksTupleName c (n + k))) =
    val (projImage (extraZero c n) (forgetZero c n k)
      (projImage (extraZero c (n + k)) I₁.baseProjGraph G)) (sacksTupleName c n) at hdrop
  rw [hdrop]
  refine congrArg (fun H ↦ val H (sacksTupleName c n)) ?_
  ext b; constructor
  · rintro ⟨hb, a, ⟨ha, x, hxG, hxle⟩, hle⟩
    obtain ⟨a', ha', p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hxG)
    rw [I₁.apply_baseProjGraph ha' hp] at hxle
    refine ⟨hb, ZFSet.pair (apply (forgetZero c n k) a') p,
      ⟨ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func ha', hp⟩,
       ZFSet.pair a' p, hxG, by
        rw [apply_projGraph I₀ I₁ hπ ha' hp]
        exact I₀.poset.le_refl _
          (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func ha', hp⟩)⟩, ?_⟩
    rw [I₀.apply_baseProjGraph (apply_mem_codomain hπ.func ha') hp]
    exact (hπ.mono a' ha' a ha hxle).trans hle
  · rintro ⟨hb, x, ⟨hx, y, hyG, hyle⟩, hle⟩
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hyG)
    obtain ⟨b', hb', q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [apply_projGraph I₀ I₁ hπ ha hp] at hyle
    rw [I₀.apply_baseProjGraph hb' hq] at hle
    exact ⟨hb, a, ⟨ha, ZFSet.pair a p, hyG, by
        rw [I₁.apply_baseProjGraph ha hp]; exact (extraZero c (n + k)).le_refl a ha⟩,
      (I₀.le_iff.mp hyle).2.2.2.2.1.trans hle⟩

/-! ### 2. `PairIter` over a trivial base poset matches `CaptureIteration.Plan.Iter` -/

/-- Helper: unpack a `C.Iter f i` into a `PairIter C B f' i` over a trivial base
poset `B` (`∀ a ∈ B.P, a = B.one`). -/
theorem ofIter_pairLaw (I : C.Iter f i) (_hB : ∀ a ∈ B.P, a = B.one)
    {j : ZFSet.{u}} (hj : j ∈ i) {f' : ZFSet.{u}}
    (hf' : ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true, PairTest f' j a u e e' ↔ Test f j u e e')
    (hf'_lt : ∀ k ∈ j, ∀ a ∈ B.P, ∀ u ∈ C.pool k, ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true, PairTest f' k a u e e' ↔ Test f k u e e') :
    PairLaw C B f' j := by
  have L := I.laws j hj
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a u e ha hu he
    exact (hf' a ha u (mem_pool.mpr hu) e he e he).mpr (L.refl hu he)
  · intro a u e e' e'' ha hu he he' he'' h1 h2
    exact (hf' a ha u (mem_pool.mpr hu) e he e'' he'').mpr
      (L.trans hu he he' he''
        ((hf' a ha u (mem_pool.mpr hu) e he e' he').mp h1)
        ((hf' a ha u (mem_pool.mpr hu) e' he' e'' he'').mp h2))
  · intro a b u v e e' hab hu hv huv he he' h1
    have h_eq : ∀ k ∈ dom v, PairTest f' k a (restrict u k) (apply u k) (apply v k) ↔
        Test f k (restrict u k) (apply u k) (apply v k) := fun k hk ↦
      hf'_lt k (hv.bound hk) a hab.mem_left (restrict u k)
        (mem_pool.mpr (hu.cut (TransitiveModel.trans I.mem
          (I.ord.isTransitive j hj (hv.bound hk)))))
        (apply u k) (hu.entry (huv.1 hk)) (apply v k) (hv.entry hk)
    exact (hf' a hab.mem_left u (mem_pool.mpr hu) e he e' he').mpr
      (L.mono hu hv ⟨huv.1, fun k hk ↦ (h_eq k hk).mp (huv.2 k hk)⟩ he he'
        ((hf' b hab.mem_right v (mem_pool.mpr hv) e he e' he').mp h1))
  · intro n ξ η hn hξ hη
    obtain ⟨ζ, hζ, hm⟩ := L.meet hn hξ hη
    refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
    have hidx : n ∈ letters M.carrier true := hn
    have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    have hηe : ZFSet.pair n η ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
    have hζe : ZFSet.pair n ζ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
    exact ⟨(hf' a ha u hu (ZFSet.pair n ζ) hζe (ZFSet.pair n ξ) hξe).mpr (hm u hu).1,
      (hf' a ha u hu (ZFSet.pair n ζ) hζe (ZFSet.pair n η) hηe).mpr (hm u hu).2⟩

/-! ### 3. Generalized `HasProjection` along guide-preserving coordinate maps -/

/-- Apply a coordinatewise entry map `π : i → (entries → entries)` to a
condition `p ∈ C.pool i`. -/
def mapCond (M : CTM.{u}) (π : ZFSet.{u}) (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j e' ↦ j ∈ dom p ∧ e' = apply (apply π j) (apply p j))
    (dom p) (entries M.carrier true)

/-- Guide-preserving coordinatewise projection data between two `PairIter`s
over a base forcing projection `g : B₁ → B₀`. -/
structure StepProjData (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i)
    (g π : ZFSet.{u}) : Prop where
  /-- The base map is a forcing projection. -/
  base : HasProjection B₀ B₁ g
  /-- The coordinatewise map table belongs to `M.carrier`. -/
  mem : π ∈ M.carrier
  /-- For each `j ∈ i`, `apply π j` is a total function on `entries`. -/
  func : ∀ j ∈ i,
    ZFSet.IsFunc (entries M.carrier true) (entries M.carrier true) (apply π j)
  /-- Each `apply π j` preserves the guide index (first component of `e`). -/
  pres_guide : ∀ j ∈ i, ∀ n ∈ letters M.carrier true, ∀ ξ ∈ aleph1In M.carrier,
    ∃ ξ' ∈ aleph1In M.carrier,
      apply (apply π j) (ZFSet.pair n ξ) = ZFSet.pair n ξ'
  /-- Forward monotonicity of the comparison relation along `(g, π)`. -/
  mono : ∀ j ∈ i, ∀ a ∈ B₁.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
    ∀ e' ∈ entries M.carrier true,
    PairTest f₁ j a u e e' →
    PairTest f₀ j (apply g a) (mapCond M π u)
      (apply (apply π j) e) (apply (apply π j) e')
  /-- Backward lifting of any strengthening in `I₀.poset` below `(g a, mapCond M π p)`. -/
  lift_cond : ∀ a ∈ B₁.P, ∀ p ∈ C.pool i, ∀ b₀ ∈ B₀.P, ∀ q ∈ C.pool i,
    I₀.poset.Le (ZFSet.pair b₀ q) (ZFSet.pair (apply g a) (mapCond M π p)) →
    ∃ c ∈ B₁.P, ∃ r ∈ C.pool i,
      I₁.poset.Le (ZFSet.pair c r) (ZFSet.pair a p) ∧
      I₀.poset.Le (ZFSet.pair (apply g c) (mapCond M π r)) (ZFSet.pair b₀ q)

namespace StepProjData

variable {I₀ : PairIter C B₀ f₀ i} {I₁ : PairIter C B₁ f₁ i} {π : ZFSet.{u}}

/-- `mapCond M π` maps `C.pool i` into `C.pool i` preserving `dom` and `guide`. -/
theorem mapCond_valid (S : StepProjData I₀ I₁ g π) {p : ZFSet.{u}} (hp : C.Valid i p) :
    C.Valid i (mapCond M π p) ∧ dom (mapCond M π p) = dom p ∧
      guide (mapCond M π p) C.indices = guide p C.indices := by
  have hd_mem : dom p ∈ M.carrier := dom_mem hp.mem
  have hdef : Definable2 M.carrier fun j e' ↦
      j ∈ dom p ∧ e' = apply (apply π j) (apply p j) := by
    have _ := S.mem; have _ := hp.mem
    zfdef [def_app, app_mem]
  have hmem : mapCond M π p ∈ M.carrier :=
    pairSep_mem hdef hd_mem (entries_mem (V := M.carrier) true)
  have hfn : IsFunction (mapCond M π p) :=
    ⟨fun z hz ↦ by
        obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦
        (Filling.pair_mem_pairSep.mp h1).2.2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hsub : mapCond M π p ⊆ ZFSet.prod C.κ (entries M.carrier true) := by
    intro z hz
    obtain ⟨j, hj, e', he', rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨I₁.sub (hp.bound hj), he'⟩
  have hdom : dom (mapCond M π p) = dom p := ZFSet.ext fun j ↦ by
    rw [mem_dom]
    constructor
    · rintro ⟨_, hj⟩; exact (Filling.pair_mem_pairSep.mp hj).1
    · intro hj
      exact ⟨apply (apply π j) (apply p j), Filling.pair_mem_pairSep.mpr
        ⟨hj, apply_mem_codomain (S.func j (hp.bound hj)) (hp.entry hj), hj, rfl⟩⟩
  have hguide : guide (mapCond M π p) C.indices = guide p C.indices := ZFSet.ext fun z ↦ by
    rw [guide, guide, ZFSet.mem_pairSep, ZFSet.mem_pairSep, hdom]
    refine exists_congr fun j ↦ and_congr_right fun hj ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦ ?_
    have happ : apply (mapCond M π p) j = apply (apply π j) (apply p j) :=
      apply_eq_of_mem hfn (Filling.pair_mem_pairSep.mpr
        ⟨hj, apply_mem_codomain (S.func j (hp.bound hj)) (hp.entry hj), hj, rfl⟩)
    constructor
    · rintro ⟨ξ', hξ'⟩
      obtain ⟨n₀, hn₀, ξ₀, hξ₀, he⟩ := ZFSet.mem_prod.mp (hp.entry hj)
      obtain ⟨ξ₁, _, hπe⟩ := S.pres_guide j (hp.bound hj) n₀ hn₀ ξ₀ hξ₀
      have heq := (apply_eq_of_mem hfn hξ').symm.trans happ
      rw [he, hπe] at heq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
      exact ⟨ξ₀, by
        have hm := pair_apply_mem hp.fn hj
        rwa [he] at hm⟩
    · rintro ⟨ξ, hξ⟩
      have hpa : apply p j = ZFSet.pair n ξ := apply_eq_of_mem hp.fn hξ
      have hξm : ξ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp (hpa ▸ hp.entry hj)).2
      obtain ⟨ξ', _, hπe⟩ := S.pres_guide j (hp.bound hj) n hn ξ hξm
      exact ⟨ξ', by
        have hm := pair_apply_mem hfn (hdom.symm ▸ hj)
        rwa [happ, hpa, hπe] at hm⟩
  exact ⟨⟨hmem, hsub, hfn, hdom.symm ▸ hp.bound, hguide.symm ▸ hp.pattern⟩, hdom, hguide⟩

/-- Evaluating `mapCond M π p` on `j ∈ dom p`. -/
theorem apply_mapCond (S : StepProjData I₀ I₁ g π) {p : ZFSet.{u}}
    (hp : C.Valid i p) (hj : j ∈ dom p) :
    apply (mapCond M π p) j = apply (apply π j) (apply p j) :=
  apply_eq_of_mem (S.mapCond_valid hp).1.fn (Filling.pair_mem_pairSep.mpr
    ⟨hj, apply_mem_codomain (S.func j (hp.bound hj)) (hp.entry hj), hj, rfl⟩)

/-- `mapCond M π` commutes with restriction to any ordinal cut `j ⊆ i`. -/
theorem mapCond_restrict (_S : StepProjData I₀ I₁ g π) {p : ZFSet.{u}} (hp : C.Valid i p) :
    restrict (mapCond M π p) j = mapCond M π (restrict p j) := ZFSet.ext fun z ↦ by
  have hdom_mem : dom (restrict p j) = dom p ∩ j := dom_restrict
  rw [mem_restrict, mapCond, mapCond, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨⟨k', hk', e'', he'', heq, _, hval⟩, k, hk, e', rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hkr : k ∈ dom (restrict p j) := hdom_mem ▸ ZFSet.mem_inter.mpr ⟨hk', hk⟩
    exact ⟨k, hkr, e', he'', rfl, hkr, by rwa [apply_restrict hp.fn hk' hk]⟩
  · rintro ⟨k, hk, e', he', rfl, _, hval⟩
    rw [hdom_mem] at hk
    obtain ⟨hkp, hkj⟩ := ZFSet.mem_inter.mp hk
    rw [apply_restrict hp.fn hkp hkj] at hval
    exact ⟨⟨k, hkp, e', he', rfl, hkp, hval⟩, k, hkj, e', rfl⟩

/-- Graph of `(a, p) ↦ (apply g a, mapCond M π p)`. -/
def graph (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i)
    (g π : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ a ∈ B₁.P, ∃ p ∈ C.pool i, x = ZFSet.pair a p ∧
      y = ZFSet.pair (apply g a) (mapCond M π p))
    I₁.poset.P I₀.poset.P

/-- Evaluation of `StepProjData.graph`. -/
theorem apply_graph (S : StepProjData I₀ I₁ g π) {a p : ZFSet.{u}}
    (ha : a ∈ B₁.P) (hp : p ∈ C.pool i) :
    apply (graph I₀ I₁ g π) (ZFSet.pair a p) = ZFSet.pair (apply g a) (mapCond M π p) := by
  have hfunc : ZFSet.IsFunc I₁.poset.P I₀.poset.P (graph I₀ I₁ g π) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply g a') (mapCond M π p'), Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr
        ⟨apply_mem_codomain S.base.func ha', mem_pool.mpr (S.mapCond_valid (mem_pool.mp hp')).1⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, _, _, _, _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
       ZFSet.pair_mem_prod.mpr
        ⟨apply_mem_codomain S.base.func ha, mem_pool.mpr (S.mapCond_valid (mem_pool.mp hp)).1⟩,
       a, ha, p, hp, rfl, rfl⟩)

/-- Every `StepProjData` induces a forcing projection `HasProjection I₀.poset I₁.poset`
(assuming `onto` on the pool). -/
theorem hasProjection (S : StepProjData I₀ I₁ g π)
    (honto : ∀ q ∈ C.pool i, ∃ p ∈ C.pool i, mapCond M π p = q) :
    HasProjection I₀.poset I₁.poset (graph I₀ I₁ g π) where
  mem := by
    have _ := B₁.P_mem; have _ := C.pool_mem I₁.mem
    have _ := S.base.mem; have _ := S.mem
    have hd_mc : Definable2 M.carrier fun q p ↦ p ∈ C.pool i ∧ q = mapCond M π p := by
      have _ := C.pool_mem I₁.mem; have _ := S.mem
      have h1 : Definable2 M.carrier fun q p ↦ p ∈ C.pool i ∧
          ∀ z ∈ M.carrier, z ∈ q ↔
            ∃ k ∈ dom p, ∃ e' ∈ entries M.carrier true,
              z = ZFSet.pair k e' ∧ e' = apply (apply π k) (apply p k) := by
        have _ := entries_mem (V := M.carrier) true
        zfdef [def_app, app_mem]
      refine h1.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ ?_
      have hmp := (S.mapCond_valid (mem_pool.mp hp)).1.mem
      exact ⟨fun hall ↦ ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ M.carrier
          · refine (hall z hz).trans ?_
            rw [mapCond, ZFSet.mem_pairSep]
            exact exists_congr fun k ↦ and_congr_right fun hk ↦
              exists_congr fun e' ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, And.right⟩
          · exact ⟨fun h ↦ (hz (trans (hρ 0) h)).elim, fun h ↦ (hz (trans hmp h)).elim⟩,
        fun he z _ ↦ by
          rw [he, mapCond, ZFSet.mem_pairSep]
          exact exists_congr fun k ↦ and_congr_right fun hk ↦
            exists_congr fun e' ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦ ⟨And.right, fun h ↦ ⟨hk, h⟩⟩⟩
    have hd : Definable2 M.carrier fun x y ↦
        ∃ a ∈ B₁.P, ∃ p ∈ C.pool i, ∃ q ∈ C.pool i,
          x = ZFSet.pair a p ∧ (p ∈ C.pool i ∧ q = mapCond M π p) ∧
          y = ZFSet.pair (apply g a) q := by
      zfdef [def_app, app_mem, hd_mc]
    refine (show graph I₀ I₁ g π = ZFSet.pairSep (fun x y ↦
        ∃ a ∈ B₁.P, ∃ p ∈ C.pool i, ∃ q ∈ C.pool i,
          x = ZFSet.pair a p ∧ (p ∈ C.pool i ∧ q = mapCond M π p) ∧
          y = ZFSet.pair (apply g a) q) I₁.poset.P I₀.poset.P from ?_) ▸
      pairSep_mem hd I₁.poset.P_mem I₀.poset.P_mem
    ext z; simp only [graph, ZFSet.mem_pairSep]
    refine exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨a, ha, p, hp, hx, hy⟩
      exact ⟨a, ha, p, hp, mapCond M π p, mem_pool.mpr (S.mapCond_valid (mem_pool.mp hp)).1,
        hx, ⟨hp, rfl⟩, hy⟩
    · rintro ⟨a, ha, p, hp, _, _, hx, ⟨_, rfl⟩, hy⟩
      exact ⟨a, ha, p, hp, hx, hy⟩
  func := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply g a') (mapCond M π p'), Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr
        ⟨apply_mem_codomain S.base.func ha', mem_pool.mpr (S.mapCond_valid (mem_pool.mp hp')).1⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, _, _, _, _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  map_one := by
    rw [show I₁.poset.one = ZFSet.pair B₁.one ∅ from rfl,
      S.apply_graph B₁.one_mem_P (mem_pool.mpr (C.empty_valid i)), S.base.map_one]
    have hmc0 : mapCond M π ∅ = ∅ := ZFSet.ext fun z ↦
      ⟨fun h ↦ by
          obtain ⟨_, hk, _, _, _, _⟩ := ZFSet.mem_pairSep.mp h
          obtain ⟨_, hy⟩ := mem_dom.mp hk; exact (ZFSet.notMem_empty _ hy).elim,
       fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    rw [hmc0]; rfl
  mono := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [S.apply_graph ha hp, S.apply_graph hb hq]
    obtain ⟨_, _, _, _, hab, hdom, hall⟩ := I₁.le_iff.mp hle
    have hmp := S.mapCond_valid (mem_pool.mp hp)
    have hmq := S.mapCond_valid (mem_pool.mp hq)
    refine I₀.le_iff.mpr ⟨apply_mem_codomain S.base.func ha, mem_pool.mpr hmp.1,
      apply_mem_codomain S.base.func hb, mem_pool.mpr hmq.1, S.base.mono a ha b hb hab,
      by rw [hmq.2.1, hmp.2.1]; exact hdom, fun k hk ↦ ?_⟩
    rw [hmq.2.1] at hk
    rw [S.mapCond_restrict (mem_pool.mp hp), S.apply_mapCond (mem_pool.mp hp) (hdom hk),
      S.apply_mapCond (mem_pool.mp hq) hk]
    exact S.mono k ((mem_pool.mp hq).bound hk) a ha (restrict p k)
      (mem_pool.mpr ((mem_pool.mp hp).cut (trans I₁.mem ((mem_pool.mp hq).bound hk))))
      (apply p k) ((mem_pool.mp hp).entry (hdom hk))
      (apply q k) ((mem_pool.mp hq).entry hk) (hall k hk)
  onto := fun y hy ↦ by
    obtain ⟨b₀, hb₀, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨a, ha, rfl⟩ := S.base.onto b₀ hb₀
    obtain ⟨p, hp, rfl⟩ := honto q hq
    exact ⟨ZFSet.pair a p, ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, S.apply_graph ha hp⟩
  lift := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b₀, hb₀, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [S.apply_graph ha hp] at hle
    obtain ⟨c, hc, r, hr, h1, h2⟩ := S.lift_cond a ha p hp b₀ hb₀ q hq hle
    exact ⟨ZFSet.pair c r, ZFSet.pair_mem_prod.mpr ⟨hc, hr⟩, h1,
      by rwa [S.apply_graph hc hr]⟩

end StepProjData

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
