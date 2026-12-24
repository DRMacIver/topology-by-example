/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerPlan

/-!
# Projections, cut restrictions, and embeddings for `PairIter`

We lift forcing projections and embeddings to pattern-guided extra-vertex
iterations `PairIter C B f i` (from `CaptureWideModels/TowerPlan.lean`):

1. `PairIter.projGraph`: graph of `(a, p) ↦ (apply g a, p)`.
2. `PairIter.hasProjection_of_base`: whenever `HasProjection B₀ B₁ g` and the
   comparison books satisfy `PairTest f₁ j a u e e' ↔ PairTest f₀ j (apply g a) u e e'`,
   `projGraph` is a `HasProjection I₀.poset I₁.poset`.
3. `PairIter.cutGraph`: graph of `(a, p) ↦ (a, restrict p j)`.
4. `PairIter.hasProjection_cut`: for any cut `j ⊆ i`, `cutGraph` is a
   `HasProjection J.poset I.poset`.
5. `PairIter.forget_comp_of_base`: functoriality of `projGraph` under composition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B B₀ B₁ : ForcingPoset M.carrier}
  {i j f f₀ f₁ g h : ZFSet.{u}}

namespace PairIter

/-- Graph of `(a, p) ↦ (apply g a, p)` from `I₁.poset` to `I₀.poset`. -/
def projGraph (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i) (g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ a ∈ B₁.P, ∃ p ∈ C.pool i, x = ZFSet.pair a p ∧ y = ZFSet.pair (apply g a) p)
    I₁.poset.P I₀.poset.P

/-- Evaluation of `projGraph` on `(a, p) ∈ I₁.poset.P`. -/
theorem apply_projGraph (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i)
    (hπ : HasProjection B₀ B₁ g) {a p : ZFSet.{u}} (ha : a ∈ B₁.P) (hp : p ∈ C.pool i) :
    apply (projGraph I₀ I₁ g) (ZFSet.pair a p) = ZFSet.pair (apply g a) p := by
  have hfunc : ZFSet.IsFunc I₁.poset.P I₀.poset.P (projGraph I₀ I₁ g) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply g a') p', Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func ha', hp'⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, a'', _, p'', _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
       ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func ha, hp⟩,
       a, ha, p, hp, rfl, rfl⟩)

/-- Any `HasProjection B₀ B₁ g` lifts to `HasProjection I₀.poset I₁.poset`
whenever the comparison books agree along `g`. -/
theorem hasProjection_of_base (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i)
    (hπ : HasProjection B₀ B₁ g)
    (heq : ∀ j ∈ i, ∀ a ∈ B₁.P, ∀ u e e',
      PairTest f₁ j a u e e' ↔ PairTest f₀ j (apply g a) u e e') :
    HasProjection I₀.poset I₁.poset (projGraph I₀ I₁ g) where
  mem := by
    have hB0 : B₀.P ∈ M.carrier := B₀.P_mem
    have hB1 : B₁.P ∈ M.carrier := B₁.P_mem
    have hP : C.pool i ∈ M.carrier := C.pool_mem I₁.mem
    have hg : g ∈ M.carrier := hπ.mem
    have hd : Definable2 M.carrier fun x y ↦
        ∃ a ∈ B₁.P, ∃ b ∈ B₀.P, ∃ p ∈ C.pool i,
          x = ZFSet.pair a p ∧ ZFSet.pair a b ∈ g ∧ y = ZFSet.pair b p := by
      zfdef
    have heq_set : projGraph I₀ I₁ g = ZFSet.pairSep (fun x y ↦
        ∃ a ∈ B₁.P, ∃ b ∈ B₀.P, ∃ p ∈ C.pool i,
          x = ZFSet.pair a p ∧ ZFSet.pair a b ∈ g ∧ y = ZFSet.pair b p)
        I₁.poset.P I₀.poset.P := by
      ext z; simp only [projGraph, ZFSet.mem_pairSep]
      refine exists_congr fun x ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      constructor
      · rintro ⟨a, ha, p, hp, hx, hy⟩
        exact ⟨a, ha, apply g a, apply_mem_codomain hπ.func ha, p, hp, hx,
          pair_apply_mem (isFunction_of_isFunc hπ.func) ((dom_eq_of_isFunc hπ.func).symm ▸ ha), hy⟩
      · rintro ⟨a, ha, b, _, p, hp, hx, hab, hy⟩
        exact ⟨a, ha, p, hp, hx,
          (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hab).symm ▸ hy⟩
    rw [heq_set]
    exact pairSep_mem hd I₁.poset.P_mem I₀.poset.P_mem
  func := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair (apply g a') p', Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hπ.func ha', hp'⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, a'', _, p'', _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  map_one := by
    rw [show I₁.poset.one = ZFSet.pair B₁.one ∅ from rfl,
      apply_projGraph I₀ I₁ hπ B₁.one_mem_P (mem_pool.mpr (C.empty_valid i)), hπ.map_one]
    rfl
  onto := fun x hx ↦ by
    obtain ⟨b, hb, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨a, ha, rfl⟩ := hπ.onto b hb
    exact ⟨ZFSet.pair a p, ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
      apply_projGraph I₀ I₁ hπ ha hp⟩
  mono := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_projGraph I₀ I₁ hπ ha hp, apply_projGraph I₀ I₁ hπ hb hq]
    obtain ⟨_, _, _, _, hab, hpq⟩ := I₁.le_iff.mp hle
    exact I₀.le_iff.mpr ⟨apply_mem_codomain hπ.func ha, hp, apply_mem_codomain hπ.func hb, hq,
      hπ.mono a ha b hb hab, hpq.1, fun j hj ↦
        (heq j ((mem_pool.mp hq).bound hj) a ha _ _ _).mp (hpq.2 j hj)⟩
  lift := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b₀, hb₀, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_projGraph I₀ I₁ hπ ha hp] at hle
    obtain ⟨_, _, _, _, hb₀ga, hqp⟩ := I₀.le_iff.mp hle
    obtain ⟨c, hc, hca, hcb₀⟩ := hπ.lift a ha b₀ hb₀ hb₀ga
    refine ⟨ZFSet.pair c q, ZFSet.pair_mem_prod.mpr ⟨hc, hq⟩, ?_, ?_⟩
    · refine I₁.le_iff.mpr ⟨hc, hq, ha, hp, hca, hqp.1, fun j hj ↦ ?_⟩
      have hj_i := (mem_pool.mp hp).bound hj
      have h0 : PairTest f₀ j (apply g c) (restrict q j) (apply q j) (apply p j) :=
        (I₀.laws j hj_i).mono hcb₀ ((mem_pool.mp hq).cut (trans I₀.mem hj_i))
          ((mem_pool.mp hq).cut (trans I₀.mem hj_i))
          ((I₀.stage j hj_i).extends_of_subset (apply_mem_codomain hπ.func hc)
            ((mem_pool.mp hq).cut (trans I₀.mem hj_i))
            ((mem_pool.mp hq).cut (trans I₀.mem hj_i)) fun _ h ↦ h)
          ((mem_pool.mp hq).entry (hqp.1 hj)) ((mem_pool.mp hp).entry hj) (hqp.2 j hj)
      exact (heq j hj_i c hc _ _ _).mpr h0
    · rw [apply_projGraph I₀ I₁ hπ hc hq]
      exact I₀.le_iff.mpr ⟨apply_mem_codomain hπ.func hc, hq, hb₀, hq, hcb₀,
        I₀.extends_of_subset (apply_mem_codomain hπ.func hc)
          (mem_pool.mp hq) (mem_pool.mp hq) fun _ h ↦ h⟩

/-- Functoriality of `projGraph` under composition of base projections. -/
theorem apply_projGraph_comp {B₂ : ForcingPoset M.carrier} {f₂ : ZFSet.{u}}
    (I₀ : PairIter C B₀ f₀ i) (I₁ : PairIter C B₁ f₁ i) (I₂ : PairIter C B₂ f₂ i)
    (hπ₀₁ : HasProjection B₀ B₁ g) (hπ₁₂ : HasProjection B₁ B₂ h)
    {a p : ZFSet.{u}} (ha : a ∈ B₂.P) (hp : p ∈ C.pool i) :
    apply (projGraph I₀ I₁ g) (apply (projGraph I₁ I₂ h) (ZFSet.pair a p)) =
      ZFSet.pair (apply g (apply h a)) p := by
  rw [apply_projGraph I₁ I₂ hπ₁₂ ha hp,
    apply_projGraph I₀ I₁ hπ₀₁ (apply_mem_codomain hπ₁₂.func ha) hp]

/-- Graph of the cut restriction `(a, p) ↦ (a, restrict p j)` for `j ⊆ i`. -/
def cutGraph (I : PairIter C B f i) (J : PairIter C B f j) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ a ∈ B.P, ∃ p ∈ C.pool i, x = ZFSet.pair a p ∧ y = ZFSet.pair a (restrict p j))
    I.poset.P J.poset.P

/-- Evaluation of `cutGraph` on `(a, p) ∈ I.poset.P`. -/
theorem apply_cutGraph (I : PairIter C B f i) (J : PairIter C B f j) (hsub : j ⊆ i)
    {a p : ZFSet.{u}} (ha : a ∈ B.P) (hp : p ∈ C.pool i) :
    apply (cutGraph I J) (ZFSet.pair a p) = ZFSet.pair a (restrict p j) := by
  have hfunc : ZFSet.IsFunc I.poset.P J.poset.P (cutGraph I J) := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair a' (restrict p' j), Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hp').cut J.mem)⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, a'', _, p'', _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  have _ := hsub
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩,
       ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).cut J.mem)⟩,
       a, ha, p, hp, rfl, rfl⟩)

/-- Restricting `(a, p) ↦ (a, restrict p j)` to any initial cut `j ⊆ i` is a
forcing projection `HasProjection J.poset I.poset`. -/
theorem hasProjection_cut (I : PairIter C B f i) (J : PairIter C B f j) (hsub : j ⊆ i) :
    HasProjection J.poset I.poset (cutGraph I J) where
  mem := by
    have _ := I.poset.P_mem; have _ := J.poset.P_mem
    have _ := B.P_mem; have _ := C.pool_mem I.mem; have _ := J.mem
    exact pairSep_mem (by zfdef) I.poset.P_mem J.poset.P_mem
  func := by
    refine ⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩
    obtain ⟨a', ha', p', hp', rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨ZFSet.pair a' (restrict p' j), Filling.pair_mem_pairSep.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr ((mem_pool.mp hp').cut J.mem)⟩,
       a', ha', p', hp', rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, _, a'', _, p'', _, he₁, he₂⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    exact he₂
  map_one := by
    rw [show I.poset.one = ZFSet.pair B.one ∅ from rfl,
      apply_cutGraph I J hsub B.one_mem_P (mem_pool.mpr (C.empty_valid i))]
    have hres0 : restrict (∅ : ZFSet.{u}) j = ∅ :=
      ZFSet.ext fun z ↦ ⟨fun h ↦ (ZFSet.notMem_empty z (mem_restrict.mp h).1).elim,
        fun h ↦ (ZFSet.notMem_empty z h).elim⟩
    rw [hres0]; rfl
  onto := fun x hx ↦ by
    obtain ⟨a, ha, r, hr, rfl⟩ := ZFSet.mem_prod.mp hx
    have hrv := mem_pool.mp hr
    have hr_i : r ∈ C.pool i := mem_pool.mpr
      ⟨hrv.mem, hrv.sub, hrv.fn, fun x hx ↦ hsub (hrv.bound hx), hrv.pattern⟩
    have hreq : restrict r j = r := ZFSet.ext fun z ↦ by
      rw [mem_restrict]
      exact ⟨And.left, fun hz ↦ by
        obtain ⟨k, y, he⟩ := hrv.fn.1 z hz
        exact ⟨hz, k, hrv.bound (mem_dom.mpr ⟨y, he ▸ hz⟩), y, he⟩⟩
    exact ⟨ZFSet.pair a r, ZFSet.pair_mem_prod.mpr ⟨ha, hr_i⟩, by
      rw [apply_cutGraph I J hsub ha hr_i, hreq]⟩
  mono := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_cutGraph I J hsub ha hp, apply_cutGraph I J hsub hb hq]
    obtain ⟨_, _, _, _, hab, hpq⟩ := I.le_iff.mp hle
    exact J.le_iff.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hp).cut J.mem),
      hb, mem_pool.mpr ((mem_pool.mp hq).cut J.mem), hab,
      hpq.cut (mem_pool.mp hp).fn (mem_pool.mp hq).fn J.ord⟩
  lift := fun x hx y hy hle ↦ by
    obtain ⟨a, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, r, hr, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [apply_cutGraph I J hsub ha hp] at hle
    obtain ⟨_, _, _, _, hba, hrext⟩ := J.le_iff.mp hle
    obtain ⟨hsp_v, hsp_ext⟩ := I.splice_le J hsub hb (mem_pool.mp hp) hrext (mem_pool.mp hr)
    refine ⟨ZFSet.pair b (splice i j p r), ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr hsp_v⟩,
      I.le_iff.mpr ⟨hb, mem_pool.mpr hsp_v, ha, hp, hba, hsp_ext⟩, ?_⟩
    rw [apply_cutGraph I J hsub hb (mem_pool.mpr hsp_v)]
    have hreq : restrict (splice i j p r) j = r := by
      ext z; simp only [mem_restrict]
      constructor
      · rintro ⟨hz, l, hl, y, he⟩
        rcases ZFSet.mem_union.mp hz with hzr | hzp
        · exact hzr
        · obtain ⟨_, l', hl', _, he'⟩ := mem_restrict.mp hzp
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
          exact ((ZFSet.mem_sdiff.mp hl').2 hl).elim
      · intro hz
        obtain ⟨l, y, he⟩ := (mem_pool.mp hr).fn.1 z hz
        exact ⟨ZFSet.mem_union.mpr (.inl hz), l,
          (mem_pool.mp hr).bound (mem_dom.mpr ⟨y, he ▸ hz⟩), y, he⟩
    rw [hreq]
    exact J.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨hb, hr⟩)

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
