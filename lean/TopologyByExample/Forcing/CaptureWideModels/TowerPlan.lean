/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Ground
public import TopologyByExample.Forcing.CaptureWide.Limit
public import TopologyByExample.Forcing.CaptureTheta.ExtraStart

/-!
# Pattern-guided extra-vertex iterations (`PairIter`) and limit ccc

We lift `CaptureIteration.Plan.Iter` (at `wide := true`) to carry a fixed
ground base forcing poset `B : ForcingPoset M.carrier` (specifically
`B = extraZero c n`, the product of `n` Sacks trees from `s.ground`):

1. `PairTest f j a u e e'`: `ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply f j`.
2. `PairExtends f a p q`: `dom q ⊆ dom p` and every `j ∈ dom q` satisfies
   `PairTest f j a (restrict p j) (apply p j) (apply q j)`.
3. `PairLaw`, `PairIter`, `PairIter.poset`: conditions are pairs
   `ZFSet.pair a p ∈ ZFSet.prod B.P (C.pool i)` ordered by `B.Le a b ∧ PairExtends f a p q`.
4. `PairIter.meet_over`: amalgamation over any common stronger prefix
   `(c, r) ∈ (J.poset).P` when the tail guides agree on `i \ j` (so
   `PairIter.project_thin` and `PairIter.project_bound` work verbatim).
5. `PairIter.limit_ccc`: at any nonzero limit ordinal `i ⊆ C.κ`, if every
   earlier stage `j ∈ i` satisfies `PairIter.Safe` (exists in a closed
   sub-preparation and is ccc there), then `I.poset` satisfies
   `HasCCC M.carrier` via `CaptureWide.coverage` — avoiding any non-ccc
   unrestricted inverse limit!
6. `PairIter.hasProjection_of_base`: any `HasProjection B₀ B₁ g` lifts to a
   `HasProjection` between coherent `PairIter` posets via `(a, p) ↦ (apply g a, p)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {i j k f f₀ f₁ g a b c p q r s t u v e e' e'' n ξ η A : ZFSet.{u}}
  {H : Set ZFSet.{u}}

/-! ### 1. Parameterized comparison tests and extension order -/

/-- Comparison test at coordinate `j` relative to a base condition `a` and
prefix condition `u`. -/
def PairTest (f j a u e e' : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ apply f j

/-- `PairTest` depends only on `apply f j`. -/
theorem pairTest_congr (h : apply f j = apply g j) :
    PairTest f j a u e e' ↔ PairTest g j a u e e' := by
  simp only [PairTest, h]

/-- Extension of iteration conditions relative to a fixed base condition `a`. -/
def PairExtends (f a p q : ZFSet.{u}) : Prop :=
  dom q ⊆ dom p ∧ ∀ j ∈ dom q, PairTest f j a (restrict p j) (apply p j) (apply q j)

/-- `PairExtends` depends only on the book strictly below `dom q`. -/
theorem pairExtends_congr (h : ∀ j ∈ dom q, apply f j = apply g j) :
    PairExtends f a p q ↔ PairExtends g a p q :=
  and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ pairTest_congr (h j hj)

/-- Restricting a `PairExtends` proof to an initial ordinal cut `j`. -/
theorem PairExtends.cut (h : PairExtends f a p q) (hpf : IsFunction p) (hqf : IsFunction q)
    (hj : j.IsOrdinal) : PairExtends f a (restrict p j) (restrict q j) := by
  have hsub : dom (restrict q j) ⊆ dom (restrict p j) := by
    rw [dom_restrict, dom_restrict]
    exact fun x hx ↦ ZFSet.mem_inter.mpr ⟨h.1 (ZFSet.mem_inter.mp hx).1, (ZFSet.mem_inter.mp hx).2⟩
  refine ⟨hsub, fun k hk ↦ ?_⟩
  rw [dom_restrict] at hk
  obtain ⟨hkq, hkj⟩ := ZFSet.mem_inter.mp hk
  have h1 : restrict (restrict p j) k = restrict p k := by
    ext z; simp only [mem_restrict]
    exact ⟨fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩,
      fun ⟨hz, l, hl, y, he⟩ ↦ ⟨⟨hz, l, hj.isTransitive k hkj hl, y, he⟩, l, hl, y, he⟩⟩
  have h2 : apply (restrict p j) k = apply p k := apply_restrict hpf (h.1 hkq) hkj
  have h3 : apply (restrict q j) k = apply q k := apply_restrict hqf hkq hkj
  rw [h1, h2, h3]
  exact h.2 k hkq

/-- Local laws for a `B`-parameterized comparison book at coordinate `j`. -/
structure PairLaw (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f j : ZFSet.{u}) : Prop where
  /-- Reflexivity of the comparison relation. -/
  refl : ∀ ⦃a u e⦄, a ∈ B.P → C.Valid j u → e ∈ entries M.carrier true →
    PairTest f j a u e e
  /-- Transitivity of the comparison relation. -/
  trans : ∀ ⦃a u e e' e''⦄, a ∈ B.P → C.Valid j u →
    e ∈ entries M.carrier true → e' ∈ entries M.carrier true → e'' ∈ entries M.carrier true →
    PairTest f j a u e e' → PairTest f j a u e' e'' → PairTest f j a u e e''
  /-- Persistence under strengthening both the base condition and the prefix. -/
  mono : ∀ ⦃a b u v e e'⦄, B.Le a b → C.Valid j u → C.Valid j v →
    PairExtends f a u v →
    e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
    PairTest f j b v e e' → PairTest f j a u e e'
  /-- Uniform binary meets at every guide index `n ∈ C.indices`. -/
  meet : ∀ ⦃n ξ η⦄, n ∈ C.indices → ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
    ∃ ζ ∈ aleph1In M.carrier, ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      PairTest f j a u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
      PairTest f j a u (ZFSet.pair n ζ) (ZFSet.pair n η)

/-- A valid `B`-parameterized iteration book over an initial segment `i ⊆ C.κ`. -/
structure PairIter (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f i : ZFSet.{u}) : Prop where
  /-- The ordinal cut belongs to `M`. -/
  mem : i ∈ M.carrier
  /-- The cut is an ordinal. -/
  ord : i.IsOrdinal
  /-- The cut sits inside `C.κ`. -/
  sub : i ⊆ C.κ
  /-- The book belongs to `M`. -/
  book : f ∈ M.carrier
  /-- The book is a function. -/
  fn : IsFunction f
  /-- The book covers all coordinates in `i`. -/
  domain : i ⊆ dom f
  /-- Every coordinate satisfies `PairLaw`. -/
  laws : ∀ j ∈ i, PairLaw C B f j

namespace PairIter

/-- Restricting a `PairIter` to any smaller ordinal cut. -/
theorem initial (I : PairIter C B f i) (hj : j ∈ M.carrier) (ho : j.IsOrdinal) (h : j ⊆ i) :
    PairIter C B f j :=
  ⟨hj, ho, fun _ hx ↦ I.sub (h hx), I.book, I.fn, fun _ hx ↦ I.domain (h hx),
    fun _ hx ↦ I.laws _ (h hx)⟩

/-- The prefix iteration at a coordinate `j ∈ i`. -/
theorem stage (I : PairIter C B f i) (j : ZFSet.{u}) (hj : j ∈ i) : PairIter C B f j :=
  I.initial (trans I.mem hj) (I.ord.mem hj) (I.ord.isTransitive j hj)

/-- Reflexivity of `PairExtends` for subset inclusions. -/
theorem extends_of_subset (I : PairIter C B f i) (ha : a ∈ B.P)
    (hp : C.Valid i p) (hq : C.Valid i q) (h : q ⊆ p) : PairExtends f a p q := by
  refine ⟨fun _ hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, h hy⟩, fun j hj ↦ ?_⟩
  rw [apply_eq_of_mem hp.fn (h (pair_apply_mem hq.fn hj))]
  exact (I.laws j (hq.bound hj)).refl ha (hp.cut (trans I.mem (hq.bound hj))) (hq.entry hj)

/-- Transitivity of `PairExtends` alongside `B.Le`. -/
theorem extends_trans (I : PairIter C B f i) (hab : B.Le a b)
    (hp : C.Valid i p) (hq : C.Valid i q) (hr : C.Valid i r)
    (hpq : PairExtends f a p q) (hqr : PairExtends f b q r) : PairExtends f a p r := by
  refine ⟨fun _ hx ↦ hpq.1 (hqr.1 hx), fun j hj ↦ ?_⟩
  have L := I.laws j (hr.bound hj)
  have hjV := trans I.mem (hr.bound hj)
  have hqj := hqr.1 hj
  have hpj := hpq.1 hqj
  have hcomp := L.mono hab (hp.cut hjV) (hq.cut hjV)
    (hpq.cut hp.fn hq.fn (I.ord.mem (hr.bound hj))) (hq.entry hqj) (hr.entry hj) (hqr.2 j hj)
  exact L.trans hab.mem_left (hp.cut hjV) (hp.entry hpj) (hq.entry hqj) (hr.entry hj)
    (hpq.2 j hqj) hcomp

/-- Internal relation of `PairIter.poset`. -/
def rel (_I : PairIter C B f i) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ a ∈ B.P, ∃ p ∈ C.pool i, ∃ b ∈ B.P, ∃ q ∈ C.pool i,
      x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ B.Le a b ∧ PairExtends f a p q)
    (ZFSet.prod B.P (C.pool i)) (ZFSet.prod B.P (C.pool i))

/-- Definability of `PairExtends`. -/
private theorem def_pairExtends (I : PairIter C B f i) :
    Definable3 M.carrier fun a p q ↦ PairExtends f a p q := by
  have _ := I.book
  have h1 : Definable3 M.carrier fun a p q ↦
      (∀ j ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair j y ∈ q) →
        ∃ y ∈ M.carrier, ZFSet.pair j y ∈ p) ∧
      ∀ j ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair j y ∈ q) →
        ∃ r ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ r ↔
          z ∈ p ∧ ∃ l ∈ j, ∃ y ∈ M.carrier, z = ZFSet.pair l y) ∧
        ZFSet.pair (ZFSet.pair a r) (ZFSet.pair (apply p j) (apply q j)) ∈ apply f j := by
    zfdef [def_app, app_mem]
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hmem_dom_iff : ∀ x ∈ M.carrier, ∀ j ∈ M.carrier,
      j ∈ dom x ↔ ∃ y ∈ M.carrier, ZFSet.pair j y ∈ x := fun x hx j _ ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, trans (ran_mem hx) (mem_ran.mpr ⟨j, hy⟩), hy⟩,
      fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
  have hres_iff : ∀ j ∈ M.carrier, ∀ r ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ r ↔ z ∈ ρ 1 ∧ ∃ l ∈ j, ∃ y ∈ M.carrier, z = ZFSet.pair l y) ↔
      r = restrict (ρ 1) j := fun j _ r hr ↦ by
    have hrm := restrict_mem (hρ 1) ‹j ∈ M.carrier›
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        rw [mem_restrict]
        exact and_congr_right fun hzp ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
            fun he ↦ ⟨trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzp⟩), he⟩⟩
      · exact ⟨fun h ↦ (hz (trans hr h)).elim, fun h ↦ (hz (trans hrm h)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzp ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨fun he' ↦ ⟨trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he' ▸ hzp⟩), he'⟩,
          And.right⟩
  constructor
  · rintro ⟨hd, hall⟩
    refine ⟨fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · have hjm : j ∈ M.carrier := trans (dom_mem (hρ 2)) hj
      exact (hmem_dom_iff (ρ 1) (hρ 1) j hjm).mpr
        (hd j hjm ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mp hj))
    · have hjm : j ∈ M.carrier := trans (dom_mem (hρ 2)) hj
      obtain ⟨r, hrm, hriff, hmem⟩ := hall j hjm ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mp hj)
      rw [← (hres_iff j hjm r hrm).mp hriff]
      exact hmem
  · rintro ⟨hd, hall⟩
    refine ⟨fun j hjm hj ↦ (hmem_dom_iff (ρ 1) (hρ 1) j hjm).mp
        (hd ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mpr hj)),
      fun j hjm hj ↦ ⟨restrict (ρ 1) j, restrict_mem (hρ 1) hjm,
        (hres_iff j hjm _ (restrict_mem (hρ 1) hjm)).mpr rfl,
        hall j ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mpr hj)⟩⟩

/-- The forcing poset of a `PairIter`. -/
def poset (I : PairIter C B f i) : ForcingPoset M.carrier where
  P := ZFSet.prod B.P (C.pool i)
  le := I.rel
  one := ZFSet.pair B.one ∅
  P_mem := prod_mem B.P_mem (C.pool_mem I.mem)
  le_mem := by
    have _ := B.le_mem
    have _ := B.P_mem
    have _ := C.pool_mem I.mem
    exact pairSep_mem (by zfdef [CapturePatterns.le_def B, I.def_pairExtends])
      (prod_mem B.P_mem (C.pool_mem I.mem)) (prod_mem B.P_mem (C.pool_mem I.mem))
  one_mem := pair_mem B.one_mem (empty_mem M.carrier)
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨B.one_mem_P, mem_pool.mpr (C.empty_valid i)⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun x hx ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    exact Filling.pair_mem_pairSep.mpr ⟨hx, hx, a, ha, p, hp, a, ha, p, hp,
      rfl, rfl, B.le_refl a ha, I.extends_of_subset ha (mem_pool.mp hp) (mem_pool.mp hp)
        fun _ h ↦ h⟩
  le_trans := fun x y z h₁ h₂ ↦ by
    obtain ⟨hx, _, a, ha, p, hp, b, hb, q, hq, he₁, he₂, hab, hpq⟩ := Filling.pair_mem_pairSep.mp h₁
    obtain ⟨_, hz, b', _, q', _, c, hc, r, hr, he₃, he₄, hbc, hqr⟩ := Filling.pair_mem_pairSep.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he₂.symm.trans he₃)
    subst he₁; subst he₄
    exact Filling.pair_mem_pairSep.mpr ⟨hx, hz, a, ha, p, hp, c, hc, r, hr, rfl, rfl,
      hab.trans hbc, I.extends_trans hab (mem_pool.mp hp) (mem_pool.mp hq) (mem_pool.mp hr) hpq hqr⟩
  le_one := fun x hx ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    have h1 := ZFSet.pair_mem_prod.mpr ⟨B.one_mem_P, mem_pool.mpr (C.empty_valid i)⟩
    exact Filling.pair_mem_pairSep.mpr ⟨hx, h1, a, ha, p, hp, B.one, B.one_mem_P,
      ∅, mem_pool.mpr (C.empty_valid i), rfl, rfl, B.le_one a ha,
      I.extends_of_subset ha (mem_pool.mp hp) (C.empty_valid i) (ZFSet.empty_subset p)⟩

/-- Unfolding the ordering of `PairIter.poset`. -/
theorem le_iff (I : PairIter C B f i) :
    I.poset.Le (ZFSet.pair a p) (ZFSet.pair b q) ↔
      a ∈ B.P ∧ p ∈ C.pool i ∧ b ∈ B.P ∧ q ∈ C.pool i ∧ B.Le a b ∧ PairExtends f a p q := by
  change ZFSet.pair (ZFSet.pair a p) (ZFSet.pair b q) ∈ I.rel ↔ _
  rw [rel, Filling.pair_mem_pairSep]
  constructor
  · rintro ⟨_, _, a₁, ha₁, p₁, hp₁, b₁, hb₁, q₁, hq₁, he₁, he₂, hle, hext⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hp₁, hb₁, hq₁, hle, hext⟩
  · rintro ⟨ha, hp, hb, hq, hle, hext⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, ZFSet.pair_mem_prod.mpr ⟨hb, hq⟩,
      a, ha, p, hp, b, hb, q, hq, rfl, rfl, hle, hext⟩

/-! ### 2. Amalgamation over a prefix cut -/

/-- Helper: splicing a stronger prefix `r ∈ C.pool j` onto `p ∈ C.pool i`
yields a strengthening in `PairIter.poset`. -/
theorem splice_le (I : PairIter C B f i) (J : PairIter C B f j) (h : j ⊆ i) {a : ZFSet.{u}}
    (ha : a ∈ B.P) (hp : C.Valid i p) (hpr : PairExtends f a r (restrict p j))
    (hr : C.Valid j r) :
    C.Valid i (splice i j p r) ∧ PairExtends f a (splice i j p r) p := by
  have hsp := hp.splice hr I.mem J.mem h
  refine ⟨hsp, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
  · by_cases hkj : k ∈ j
    · obtain ⟨y, hy⟩ := mem_dom.mp (hpr.1 (by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩))
      exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hk
      exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inr (pair_mem_restrict.mpr
        ⟨hy, ZFSet.mem_sdiff.mpr ⟨hp.bound hk, hkj⟩⟩))⟩
  · by_cases hkj : k ∈ j
    · have hcut : restrict (splice i j p r) k = restrict r k := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hz, l, hl, y, he⟩ ↦ ?_, fun ⟨hz, l, hl, y, he⟩ ↦
          ⟨ZFSet.mem_union.mpr (.inl hz), l, hl, y, he⟩⟩
        rcases ZFSet.mem_union.mp hz with hzr | hzp
        · exact ⟨hzr, l, hl, y, he⟩
        · obtain ⟨_, l', hl', _, he'⟩ := mem_restrict.mp hzp
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
          exact ((ZFSet.mem_sdiff.mp hl').2 (J.ord.isTransitive k hkj hl)).elim
      have happ : apply (splice i j p r) k = apply r k := by
        have hm := hpr.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
        exact apply_eq_of_mem hsp.fn (ZFSet.mem_union.mpr (.inl (pair_apply_mem hr.fn hm)))
      rw [hcut, happ]
      have hpr_k := hpr.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩)
      rwa [apply_restrict hp.fn hk hkj] at hpr_k
    · have happ : apply (splice i j p r) k = apply p k :=
        apply_eq_of_mem hsp.fn (ZFSet.mem_union.mpr (.inr (mem_restrict.mpr
          ⟨pair_apply_mem hp.fn hk, k, ZFSet.mem_sdiff.mpr ⟨hp.bound hk, hkj⟩, _, rfl⟩)))
      rw [happ]
      exact (I.laws k (hp.bound hk)).refl ha
        (hsp.cut (trans I.mem (hp.bound hk))) (hp.entry hk)

/-- For two conditions with the same guide, choose a common extension with this
guide preserving all entries where the two conditions agree. -/
theorem meet_same (I : PairIter C B f i) {a b c : ZFSet.{u}}
    (ha : a ∈ B.P) (hb : b ∈ B.P) (hc : c ∈ B.P)
    (hca : B.Le c a) (hcb : B.Le c b)
    (hp : C.Valid i p) (hq : C.Valid i q)
    (hg : guide p C.indices = guide q C.indices) :
    ∃ r, I.poset.Le (ZFSet.pair c r) (ZFSet.pair a p) ∧
      I.poset.Le (ZFSet.pair c r) (ZFSet.pair b q) ∧
      guide r C.indices = guide p C.indices ∧
      ∀ k ∈ dom r, apply p k = apply q k → apply r k = apply p k := by
  let R (k e : ZFSet.{u}) := (apply p k = apply q k → e = apply p k) ∧
    ∀ a₀ ∈ B.P, ∀ u ∈ C.pool k,
      PairTest f k a₀ u e (apply p k) ∧ PairTest f k a₀ u e (apply q k)
  have hpm := hp.mem; have hqm := hq.mem; have hfm := I.book; have hBm := B.P_mem
  have hR : Definable2 M.carrier R := by
    unfold R PairTest
    zfdef [C.pool_def, C.pool_internal, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  have h : ∀ k n, ZFSet.pair k n ∈ guide p C.indices →
      ∃ ξ ∈ aleph1In M.carrier, R k (ZFSet.pair n ξ) := by
    intro k n hn
    have hk : k ∈ dom p := hp.dom_eq ▸ mem_dom.mpr ⟨n, hn⟩
    have hn' := hg ▸ hn
    have hk' : k ∈ dom q := hq.dom_eq ▸ mem_dom.mpr ⟨n, hn'⟩
    obtain ⟨ξ, hξ, he⟩ := (hp.guide_iff hk).mp hn
    obtain ⟨η, hη, he'⟩ := (hq.guide_iff hk').mp hn'
    have L := I.laws k (hp.bound hk)
    by_cases heq : apply p k = apply q k
    · refine ⟨ξ, hξ, fun _ ↦ he.symm, fun a₀ ha₀ u hu ↦ ?_⟩
      rw [← he, ← heq]
      have hr := L.refl ha₀ (mem_pool.mp hu) (hp.entry hk)
      exact ⟨hr, hr⟩
    obtain ⟨ζ, hζ, hm⟩ := L.meet (pair_mem_guide.mp hn).1 hξ hη
    refine ⟨ζ, hζ, fun h ↦ (heq h).elim, ?_⟩
    rw [he, he']; exact hm
  obtain ⟨r, hr, hgr, hR'⟩ := C.select (hp.guide_mem I.mem) hR h
  have h₁ : dom r = dom p := by rw [← hr.dom_eq, hgr, hp.dom_eq]
  have h₂ : dom r = dom q := by rw [← hr.dom_eq, hgr, hg, hq.dom_eq]
  refine ⟨r, I.le_iff.mpr ⟨hc, mem_pool.mpr hr, ha, mem_pool.mpr hp, hca,
      fun _ hk ↦ h₁.symm ▸ hk, fun k hk ↦
        ((hR' k (h₁.symm ▸ hk)).2 c hc _ (mem_pool.mpr (hr.cut (trans I.mem (hp.bound hk))))).1⟩,
    I.le_iff.mpr ⟨hc, mem_pool.mpr hr, hb, mem_pool.mpr hq, hcb,
      fun _ hk ↦ h₂.symm ▸ hk, fun k hk ↦
        ((hR' k (h₂.symm ▸ hk)).2 c hc _ (mem_pool.mpr (hr.cut (trans I.mem (hq.bound hk))))).2⟩,
    hgr, fun k hk ↦ (hR' k hk).1⟩

/-- Take a common extension preserving any common restriction, with guide the union. -/
theorem meet_cut (I : PairIter C B f i) {a b c : ZFSet.{u}}
    (ha : a ∈ B.P) (hb : b ∈ B.P) (hc : c ∈ B.P)
    (hca : B.Le c a) (hcb : B.Le c b)
    (hp : C.Valid i p) (hq : C.Valid i q)
    (hag : Agree (guide p C.indices) (guide q C.indices))
    (hcut : restrict p j = restrict q j) :
    ∃ r, I.poset.Le (ZFSet.pair c r) (ZFSet.pair a p) ∧
      I.poset.Le (ZFSet.pair c r) (ZFSet.pair b q) ∧
      guide r C.indices = guide p C.indices ∪ guide q C.indices ∧
      restrict r j = restrict p j := by
  have hgu := hp.guide_union_mem hq hag I.mem
  obtain ⟨p', hp', he, hsub⟩ := hp.enlarge hgu fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  obtain ⟨q', hq', he', hsub'⟩ := hq.enlarge hgu fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨r, h₁, h₂, hr, h⟩ := I.meet_same ha hb hc hca hcb hp' hq' (he.trans he'.symm)
  have hr' : C.Valid i r := mem_pool.mp (I.le_iff.mp h₁).2.1
  have hg' := hr.trans he
  have hf (k x : ZFSet.{u}) (hk : k ∈ j) (hkx : ZFSet.pair k x ∈ p) : apply r k = x := by
    have hkx' : ZFSet.pair k x ∈ q :=
      (pair_mem_restrict.mp (show ZFSet.pair k x ∈ restrict q j by
        rw [← hcut]; exact pair_mem_restrict.mpr ⟨hkx, hk⟩)).1
    have hkr := (I.le_iff.mp h₁).2.2.2.2.2.1 (mem_dom.mpr ⟨x, hsub hkx⟩)
    have hpa := apply_eq_of_mem hp'.fn (hsub hkx)
    have hqa := apply_eq_of_mem hq'.fn (hsub' hkx')
    exact (h k hkr (hpa.trans hqa.symm)).trans hpa
  refine ⟨r,
    I.poset.le_trans h₁ (I.le_iff.mpr ⟨ha, mem_pool.mpr hp', ha, mem_pool.mpr hp,
      B.le_refl a ha, I.extends_of_subset ha hp' hp hsub⟩),
    I.poset.le_trans h₂ (I.le_iff.mpr ⟨hb, mem_pool.mpr hq', hb, mem_pool.mpr hq,
      B.le_refl b hb, I.extends_of_subset hb hq' hq hsub'⟩),
    hg', ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨hz, k, hk, x, rfl⟩ := mem_restrict.mp hz
    have hkp : k ∈ dom p := by
      have hkd := mem_dom.mpr ⟨x, hz⟩
      have hkg : ∃ n, ZFSet.pair k n ∈ guide r C.indices := mem_dom.mp (hr'.dom_eq.symm ▸ hkd)
      obtain ⟨n, hn⟩ := hkg
      rcases ZFSet.mem_union.mp (hg' ▸ hn) with hp_n | hq_n
      · exact hp.dom_eq ▸ mem_dom.mpr ⟨n, hp_n⟩
      · have hkq : k ∈ dom q := hq.dom_eq ▸ mem_dom.mpr ⟨n, hq_n⟩
        have hkm : k ∈ dom (restrict q j) := by
          rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hkq, hk⟩
        rw [← hcut, dom_restrict] at hkm
        exact (ZFSet.mem_inter.mp hkm).1
    have hx := (apply_eq_of_mem hr'.fn hz).symm.trans (hf k _ hk (pair_apply_mem hp.fn hkp))
    exact pair_mem_restrict.mpr ⟨hx ▸ pair_apply_mem hp.fn hkp, hk⟩
  · intro hz
    obtain ⟨hz, k, hk, x, rfl⟩ := mem_restrict.mp hz
    have hkr := (I.le_iff.mp h₁).2.2.2.2.2.1 (mem_dom.mpr ⟨x, hsub hz⟩)
    exact pair_mem_restrict.mpr ⟨(hf k x hk hz) ▸ pair_apply_mem hr'.fn hkr, hk⟩

/-- Two conditions with agreeing tail guides and compatible prefixes over a
base condition `c ∈ B.P` amalgamate in `PairIter.poset`. -/
theorem meet_over (I : PairIter C B f i) (J : PairIter C B f j) (h : j ⊆ i)
    (ha : a ∈ B.P) (hb : b ∈ B.P) (hc : c ∈ B.P)
    (hca : B.Le c a) (hcb : B.Le c b)
    (hp : C.Valid i p) (hq : C.Valid i q)
    (hpr : J.poset.Le (ZFSet.pair c r) (ZFSet.pair a (restrict p j)))
    (hqr : J.poset.Le (ZFSet.pair c r) (ZFSet.pair b (restrict q j)))
    (hagr : Agree (restrict (guide p C.indices) (i \ j))
      (restrict (guide q C.indices) (i \ j))) :
    ∃ s, I.poset.Le (ZFSet.pair c s) (ZFSet.pair a p) ∧
      I.poset.Le (ZFSet.pair c s) (ZFSet.pair b q) := by
  obtain ⟨-, hr_pool, -, -, -, hpre⟩ := J.le_iff.mp hpr
  obtain ⟨-, -, -, -, -, hqre⟩ := J.le_iff.mp hqr
  have hr : C.Valid j r := mem_pool.mp hr_pool
  have h1 := I.splice_le J h hc hp hpre hr
  have h2 := I.splice_le J h hc hq hqre hr
  have he : restrict (splice i j p r) j = restrict (splice i j q r) j :=
    (splice_cut hr).trans (splice_cut hr).symm
  obtain ⟨s, hsp, hsq, -, -⟩ := I.meet_cut hc hc hc (B.le_refl c hc) (B.le_refl c hc)
    h1.1 h2.1 (agree_splice hr hagr) he
  exact ⟨s,
    I.poset.le_trans hsp (I.le_iff.mpr ⟨hc, mem_pool.mpr h1.1, ha, mem_pool.mpr hp, hca, h1.2⟩),
    I.poset.le_trans hsq (I.le_iff.mpr ⟨hc, mem_pool.mpr h2.1, hb, mem_pool.mpr hq, hcb, h2.2⟩)⟩

/-! ### 3. Limit chain condition via `CaptureWide.coverage` -/

end PairIter

/-- Closed sub-preparation presentation of a `PairIter` prefix. -/
def PairIter.Prepared (J : PairIter C B f j) : Prop :=
  ∃ N : CTM.{u}, ∃ h : ClosedOver N M, ∃ P : ForcingPoset N.carrier,
    J.poset = P.lift h.fixed.sub ∧
      ∀ H (hH : IsGeneric (C.sys.tail J.mem) H), ClosedOver N (M.extend _ hH)

/-- A prepared `PairIter` prefix with `HasCCC M.carrier J.poset`. -/
structure PairIter.Safe (J : PairIter C B f j) : Prop where
  /-- The closed presentations of the prefix. -/
  prepared : J.Prepared
  /-- Its chain condition in the full preparation. -/
  ccc : HasCCC M.carrier J.poset

/-- A safe `PairIter` prefix stays ccc after forcing with any generic suffix pattern. -/
theorem PairIter.Safe.stays {J : PairIter C B f j} (hJ : J.Safe)
    (hH : IsGeneric (C.sys.tail J.mem) H) :
    HasCCC (M.extend _ hH).carrier (J.poset.lift (subset_genericExtension _ hH.one_mem)) := by
  obtain ⟨⟨N, h, P, he, ht⟩, hc⟩ := hJ
  rw [he] at hc ⊢
  exact (ht _ hH).ccc (down_ccc h.fixed hc)

private theorem sep_pair_agree_mem {W : Set ZFSet.{u}} [TransitiveModel W]
    {BP PI CI T A : ZFSet.{u}} (hBP : BP ∈ W) (hPI : PI ∈ W) (hCI : CI ∈ W) (hT : T ∈ W)
    (hA : A ∈ W) :
    ZFSet.sep (fun z ↦ ∃ a ∈ BP, ∃ p ∈ PI, z = ZFSet.pair a p ∧ Agree (guide p CI) T) A ∈ W :=
  sep_mem_of_definable (by
    zfdef [guideOn_def hCI, guideOn_internal hCI, agree_def (V := W)]) hA

namespace PairIter

variable (I : PairIter C B f i)
include I

/-- Helper: `project_thin` for `PairIter`, bounding the part of an antichain
matching a suffix pattern by a ground countable set. -/
theorem project_thin (J : PairIter C B f j) (h : j ⊆ i)
    (hJ : J.Safe) (hH : IsGeneric (C.sys.tail J.mem) H)
    (ha : A ∈ M.carrier) (ht : I.poset.IsAntichain A) :
    ∃ D ∈ M.carrier, D ⊆ A ∧ IsCountableIn M.carrier D ∧
      ∀ a p, ZFSet.pair a p ∈ A →
        Agree (guide p C.indices) (System.total hH) → ZFSet.pair a p ∈ D := by
  let W := M.extend _ hH
  have hfix : FixedCounts M.carrier W.carrier := by
    obtain ⟨⟨N, hc, -, -, htN⟩, -⟩ := hJ
    exact ⟨subset_genericExtension _ hH.one_mem,
      fun _ hG' ↦ (fixed_middle hc (htN _ hH) (subset_genericExtension _ hH.one_mem)).old _ hG'⟩
  let D := ZFSet.sep (fun z ↦ ∃ a ∈ B.P, ∃ p ∈ C.pool i,
    z = ZFSet.pair a p ∧ Agree (guide p C.indices) (System.total hH)) A
  have hD_mem : D ∈ W.carrier :=
    sep_pair_agree_mem (hfix.sub B.P_mem) (hfix.sub (C.pool_mem I.mem))
      (hfix.sub C.indices_mem) (System.total_mem hH) (hfix.sub ha)
  let Proj := ZFSet.sep (fun w ↦ ∃ a ∈ B.P, ∃ p ∈ C.pool i,
    ZFSet.pair a p ∈ D ∧ w = ZFSet.pair a (restrict p j)) J.poset.P
  have hProj_mem : Proj ∈ W.carrier := by
    have _ := hfix.sub B.P_mem
    have _ := hfix.sub (C.pool_mem I.mem)
    have _ := hfix.sub J.mem
    exact sep_mem_of_definable (by zfdef) (hfix.sub J.poset.P_mem)
  have hProj_anti : (J.poset.lift hfix.sub).IsAntichain Proj := by
    refine ⟨ZFSet.sep_subset, fun w₁ hw₁ w₂ hw₂ hne ⟨w, hw, hw₁', hw₂'⟩ ↦ ?_⟩
    obtain ⟨a, ha₁, b, hb₁, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨-, a₁, ha₁P, p₁, hp₁P, hmem₁, rfl⟩ := ZFSet.mem_sep.mp hw₁
    obtain ⟨-, a₂, ha₂P, p₂, hp₂P, hmem₂, rfl⟩ := ZFSet.mem_sep.mp hw₂
    obtain ⟨-, a₁', -, p₁', -, he₁, hp₁_ag⟩ := ZFSet.mem_sep.mp hmem₁
    obtain ⟨-, a₂', -, p₂', -, he₂, hp₂_ag⟩ := ZFSet.mem_sep.mp hmem₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    have hagr : Agree (restrict (guide p₁ C.indices) (i \ j))
        (restrict (guide p₂ C.indices) (i \ j)) := by
      intro k x y hx hy
      obtain ⟨hu, hv⟩ := ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hx).2
      have hh := System.total_func hH (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1)
      obtain ⟨z, hz, -⟩ := hh.2 k (ZFSet.mem_sdiff.mpr ⟨I.sub hu, hv⟩)
      exact (hp₁_ag k x z (pair_mem_restrict.mp hx).1 hz).trans
        (hp₂_ag k y z (pair_mem_restrict.mp hy).1 hz).symm
    obtain ⟨-, -, -, -, hca, _⟩ := J.le_iff.mp hw₁'
    obtain ⟨-, -, -, -, hcb, _⟩ := J.le_iff.mp hw₂'
    obtain ⟨s, hs₁, hs₂⟩ := I.meet_over J h ha₁P ha₂P ha₁ hca hcb
      (mem_pool.mp hp₁P) (mem_pool.mp hp₂P) hw₁' hw₂' hagr
    have heq_p : ZFSet.pair a₁ p₁ = ZFSet.pair a₂ p₂ := by
      by_contra hnp
      exact ht.2 _ (ZFSet.mem_sep.mp hmem₁).1 _ (ZFSet.mem_sep.mp hmem₂).1 hnp
        ⟨ZFSet.pair a s, hs₁.mem_left, hs₁, hs₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq_p
    exact hne rfl
  have hProj_cnt : IsCountableIn W.carrier Proj := hJ.stays hH Proj hProj_mem hProj_anti
  have hD_cnt : IsCountableIn W.carrier D := by
    have _ := hfix.sub B.P_mem; have _ := hfix.sub (C.pool_mem I.mem); have _ := hfix.sub J.mem
    refine SouslinPair.countable_of_relation hD_mem hProj_mem hProj_cnt
      (R := fun z w ↦ ∃ a ∈ B.P, ∃ p ∈ C.pool i, z = ZFSet.pair a p ∧
        w = ZFSet.pair a (restrict p j)) (by zfdef) ?_ ?_
    · intro z hz
      obtain ⟨_, a, haP, p, hpP, rfl, -⟩ := ZFSet.mem_sep.mp hz
      have hcut := mem_pool.mpr ((mem_pool.mp hpP).cut J.mem)
      exact ⟨ZFSet.pair a (restrict p j),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haP, hcut⟩, a, haP, p, hpP, hz, rfl⟩,
        a, haP, p, hpP, rfl, rfl⟩
    · rintro z₁ hz₁ z₂ hz₂ w _ ⟨a₁, ha₁P, p₁, hp₁P, rfl, rfl⟩
        ⟨a₂, ha₂P, p₂, hp₂P, rfl, heq⟩
      obtain ⟨rfl, hreq⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨-, a₁', -, p₁', -, he₁, hp₁_ag⟩ := ZFSet.mem_sep.mp hz₁
      obtain ⟨-, a₂', -, p₂', -, he₂, hp₂_ag⟩ := ZFSet.mem_sep.mp hz₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
      have hagr : Agree (restrict (guide p₁ C.indices) (i \ j))
          (restrict (guide p₂ C.indices) (i \ j)) := by
        intro k x y hx hy
        obtain ⟨hu, hv⟩ := ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hx).2
        have hh := System.total_func hH (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1)
        obtain ⟨z, hz, -⟩ := hh.2 k (ZFSet.mem_sdiff.mpr ⟨I.sub hu, hv⟩)
        exact (hp₁_ag k x z (pair_mem_restrict.mp hx).1 hz).trans
          (hp₂_ag k y z (pair_mem_restrict.mp hy).1 hz).symm
      have hr_pool := mem_pool.mpr ((mem_pool.mp hp₁P).cut J.mem)
      have hle₁ : J.poset.Le (ZFSet.pair a₁ (restrict p₁ j)) (ZFSet.pair a₁ (restrict p₁ j)) :=
        J.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨ha₁P, hr_pool⟩)
      have hle₂ : J.poset.Le (ZFSet.pair a₁ (restrict p₁ j)) (ZFSet.pair a₁ (restrict p₂ j)) := by
        rw [hreq]; exact J.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨ha₁P, hreq ▸ hr_pool⟩)
      obtain ⟨s, hs₁, hs₂⟩ := I.meet_over J h ha₁P ha₁P ha₁P
        (B.le_refl a₁ ha₁P) (B.le_refl a₁ ha₁P)
        (mem_pool.mp hp₁P) (mem_pool.mp hp₂P) hle₁ hle₂ hagr
      by_contra hnp
      exact ht.2 _ (ZFSet.mem_sep.mp hz₁).1 _ (ZFSet.mem_sep.mp hz₂).1 hnp
        ⟨ZFSet.pair a₁ s, hs₁.mem_left, hs₁, hs₂⟩
  have hDm : D ∈ M.carrier := hfix.old _ ha _ hD_mem ZFSet.sep_subset hD_cnt
  refine ⟨D, hDm, ZFSet.sep_subset, hfix.down hDm hD_cnt, fun a p hap hag ↦ ?_⟩
  obtain ⟨haP, hpP⟩ := ZFSet.pair_mem_prod.mp (ht.1 hap)
  exact ZFSet.mem_sep.mpr ⟨hap, a, haP, p, hpP, rfl, hag⟩

/-- Limit chain condition for any `PairIter` whose earlier stages are `Safe`:
uses `CaptureWide.coverage` directly on the underlying `CaptureIteration.Plan`
(passing a base `I₀ : C.Iter f₀ i` just to supply the pattern preparation). -/
theorem limit_ccc_of_coverage {f₀ : ZFSet.{u}} (I₀ : C.Iter f₀ i)
    (h0 : (∅ : ZFSet.{u}) ∈ i) (hl : ∀ k ∈ i, insert k k ∈ i)
    (hprep₀ : CaptureWide.Prepared (I₀.stage _ h0))
    (hS : ∀ j, ∀ hj : j ∈ i, (I.stage j hj).Safe) :
    HasCCC M.carrier I.poset := by
  intro A ha ht
  let D_pred (t' E : ZFSet.{u}) :=
    ∀ a ∈ B.P, ∀ p ∈ C.pool i, ZFSet.pair a p ∈ A →
      Agree (guide p C.indices) t' → ZFSet.pair a p ∈ E
  have _ := B.P_mem; have _ := C.pool_mem I.mem
  have hd : Definable2 M.carrier D_pred := by
    unfold D_pred
    zfdef [agree_def (V := M.carrier), guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
  have hb := ctbl_mem ha
  have hr : Definable2 M.carrier fun _ t' ↦ ∃ E ∈ ctbl M.carrier A, D_pred t' E := by
    zfdef [hd]
  obtain ⟨X, F, hx⟩ := coverage I₀ h0 hl hprep₀ hr fun j hj H hH ↦ by
    obtain ⟨E, hEm, hEA, hEc, hcov⟩ :=
      I.project_thin (I.stage j hj) (I.ord.isTransitive j hj) (hS j hj) hH ha ht
    have he := sdiff_mem C.sys.coords (trans I.mem hj)
    have hD1 : Definable1 M.carrier fun t' ↦
        ∀ a ∈ B.P, ∀ p ∈ C.pool i, ZFSet.pair a p ∈ A →
          restrict (guide p C.indices) (C.κ \ j) ⊆ t' → ZFSet.pair a p ∈ E := by
      zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
    obtain ⟨t', ht'H, hgood⟩ := eventually_below hH hD1 fun t' ht' a haP p hpP hap hsub ↦
      hcov a p hap fun k x y hx hy ↦ by
        have hk := (ZFSet.pair_mem_prod.mp
          ((System.total_func hH fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1).1 hy)).1
        exact (System.total_function hH).2 k x y
          (System.sub_total hH ht' (hsub (pair_mem_restrict.mpr ⟨hx, hk⟩))) hy
    refine ⟨t', ht'H, E, (mem_ctbl ha).mpr ⟨hEm, hEA, hEc⟩, fun a haP p hpP hap hag ↦ ?_⟩
    have hs := System.restriction he ((mem_pool.mp hpP).guide_mem I.mem)
    have hc := (System.compat_iff hs (hH.subset ht'H)).mpr
      (fun _ _ _ hz ↦ hag _ _ _ (pair_mem_restrict.mp hz).1)
    obtain ⟨u', hu', hus, hut⟩ := hc
    exact hgood u' hu' hut a haP p hpP hap (System.le_iff.mp hus).2.2
  have hm := hx.mem
  have he : Definable2 M.carrier fun j E ↦ D_pred (apply F j) E := by
    zfdef [hd, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨e, heM, heFunc, hh⟩ := exists_selector_of_definable hx.cuts hb he hx.good
  have hc := isCountableIn_sUnion_of_isCountableIn (ran_mem heM)
    (values_countable hx.cuts hx.count heM heFunc)
    (fun E hE ↦ ((mem_ctbl ha).mp (ZFSet.pair_mem_prod.mp
      (heFunc.1 (mem_ran.mp hE).choose_spec)).2).2.2)
  refine isCountableIn_of_subset ha (sUnion_mem (ran_mem heM)) ?_ hc
  intro z hz
  obtain ⟨a, haP, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
  have hpv := mem_pool.mp hpP
  obtain ⟨j, hj, hag⟩ := hx.cover _ hpv.pattern (hpv.dom_eq.symm ▸ hpv.bound)
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc heFunc)
    ((dom_eq_of_isFunc heFunc).symm ▸ hj)⟩, hh j hj a haP p hpP hz hag⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
