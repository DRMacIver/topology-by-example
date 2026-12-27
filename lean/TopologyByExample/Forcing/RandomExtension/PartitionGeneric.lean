/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.PartitionReading
import TopologyByExample.Forcing.Cichon.FourModels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.Random.AvoidanceDense
import TopologyByExample.Forcing.Random.AvoidanceMeasure
import TopologyByExample.Forcing.Random.Complement
import TopologyByExample.Forcing.Random.ExhaustionSequence
import TopologyByExample.Forcing.Random.NullAvoidance
import TopologyByExample.Forcing.Random.Predense
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.Random.Uniformity

/-!
# The generic function of random forcing

Forcing with `κ` random reals adds a function `g : κ → 2`. A condition is a countable support
`e : ω → κ` with a tree `T` of positive measure, and it lies in the generic filter exactly when
the real `g ∘ e` is a branch of `T`. A tree of the ground model with the branch `g ∘ e` has
positive measure. Every real of the extension is read continuously from some `g ∘ e`, by a relation
between finite strings in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomPartition

open TransitiveModel BorelIn

/-- The string or real `t` agrees with `g` along `e`. -/
def Follows (g e t : ZFSet.{u}) : Prop :=
  ∀ j ∈ dom t, ∀ ξ ∈ ran e, ZFSet.pair j ξ ∈ e → ∀ b ∈ ran t, ZFSet.pair j b ∈ t →
    ZFSet.pair ξ b ∈ g

theorem Follows.mk' {g e t : ZFSet.{u}}
    (h : ∀ j ξ b, ZFSet.pair j ξ ∈ e → ZFSet.pair j b ∈ t → ZFSet.pair ξ b ∈ g) :
    Follows g e t := fun j _ ξ _ he b _ ht ↦ h j ξ b he ht

theorem Follows.apply {g e t j ξ b : ZFSet.{u}} (h : Follows g e t)
    (he : ZFSet.pair j ξ ∈ e) (ht : ZFSet.pair j b ∈ t) : ZFSet.pair ξ b ∈ g :=
  h j (mem_dom.mpr ⟨_, ht⟩) ξ (mem_ran.mpr ⟨_, he⟩) he b (mem_ran.mpr ⟨_, ht⟩) ht

theorem pureDelta0_follows (g e t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Follows (ρ g) (ρ e) (ρ t)) :=
  PureDelta0.ball_dom t (PureDelta0.ball_ran (e + 1) ((PureDelta0.pair_mem 1 0 (e + 2)).imp
    (PureDelta0.ball_ran (t + 2) ((PureDelta0.pair_mem 2 0 (t + 3)).imp
      (PureDelta0.pair_mem 1 0 (g + 3))))))

/-- A function `g : κ → 2` such that for each condition `(e, T)` in `G` the real `g ∘ e` is a
branch of `T`. -/
def GenericFun (κ G g : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ (zfNat 2) g ∧ ∀ p ∈ G, ∀ e T, p = ZFSet.pair e T →
    ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ T, dom t = n ∧ Follows g e t

/-- The real `y` is `g ∘ e`. -/
def Along (N : Set ZFSet.{u}) [TransitiveModel N] (g e y : ZFSet.{u}) : Prop :=
  y ∈ cantorRealsIn N ∧ Follows g e y

section Along

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ g e y t : ZFSet.{u}}

theorem exists_along (hg : g ∈ N) (he : e ∈ N) (hgf : ZFSet.IsFunc κ (zfNat 2) g)
    (hef : ZFSet.IsFunc ZFSet.omega κ e) : ∃ y, Along N g e y := by
  let P (i b : ZFSet.{u}) := ∃ ξ ∈ ran e, ZFSet.pair i ξ ∈ e ∧ ZFSet.pair ξ b ∈ g
  have hP : Definable2 N P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ran (ρ 2), ZFSet.pair (ρ 0) ξ ∈ ρ 2 ∧
        ZFSet.pair ξ (ρ 1) ∈ ρ 3) :=
      PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 2 4))
    exact (h.toDefinable2 (M := N) [e, g] (by simp [hg, he])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨y, hy, hyf, hys⟩ := exists_selector_of_definable (omega_mem (M := N))
    (zfNat_two_mem (M := N)) hP fun i hi ↦ by
      obtain ⟨ξ, hξ, -⟩ := hef.2 i hi
      obtain ⟨b, hb, -⟩ := hgf.2 ξ (ZFSet.pair_mem_prod.mp (hef.1 hξ)).2
      exact ⟨b, (ZFSet.pair_mem_prod.mp (hgf.1 hb)).2, ξ, mem_ran.mpr ⟨i, hξ⟩, hξ, hb⟩
  refine ⟨y, mem_cantorRealsIn.mpr ⟨hy, hyf⟩, .mk' fun j ξ b he ht ↦ ?_⟩
  obtain ⟨ξ', -, h, hb⟩ := hys j (ZFSet.pair_mem_prod.mp (hyf.1 ht)).1
  rwa [apply_eq_of_mem (isFunction_of_isFunc hyf) ht,
    (isFunction_of_isFunc hef).2 _ _ _ h he] at hb

theorem Along.mem (h : Along N g e y) (hgf : ZFSet.IsFunc κ (zfNat 2) g)
    {i ξ b : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (he : ZFSet.pair i ξ ∈ e)
    (hb : ZFSet.pair ξ b ∈ g) : ZFSet.pair i b ∈ y := by
  obtain ⟨c, hc, -⟩ := (mem_cantorRealsIn.mp h.1).2.2 i hi
  rwa [(isFunction_of_isFunc hgf).2 _ _ _ hb (h.2.apply he hc)]

theorem Along.follows (h : Along N g e y) (n : ℕ) : Follows g e (initSeg y n) :=
  .mk' fun _ _ _ he ht ↦ h.2.apply he (initSeg_subset ht)

theorem Along.eq_str (h : Along N g e y) (hgf : ZFSet.IsFunc κ (zfNat 2) g)
    (hef : ZFSet.IsFunc ZFSet.omega κ e) (ht : t ∈ rndBinSeqs) (hf : Follows g e t) {n : ℕ}
    (hn : dom t = zfNat n) : t = initSeg y n := by
  refine eq_str_dom h.1 ht (fun p hp ↦ ?_) hn
  obtain ⟨m, -, hm⟩ := exists_dom ht
  obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hm.1 hp)
  have hi := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi
  obtain ⟨ξ, hξ, -⟩ := hef.2 i hi
  exact h.mem hgf hi hξ (hf.apply hξ hp)

end Along

/-! ### Conditions -/

section Conditions

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}} (hκ : κ ∈ M)
  (hω : ZFSet.omega.{u} ⊆ κ) {e e' T S : ZFSet.{u}}

theorem cond_iff : ZFSet.pair e T ∈ (randomPoset M κ hκ hω).P ↔
    e ∈ M ∧ IsInjection ZFSet.omega κ e ∧ ZFSet.omega ⊆ ran e ∧ T ∈ M ∧ rndIsPrunedTree T ∧
      0 < rndMeas T := by
  rw [mem_randomPoset_P]
  constructor
  · rintro ⟨e', he', T', hT', he, h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨((mem_funsIn omega_mem hκ).mp he').1, h1, h2,
      ((mem_powersetIn rndBinSeqs_mem).mp hT').1, h3, h4⟩
  · exact fun ⟨h, h1, h2, h', h3, h4⟩ ↦ ⟨e, (mem_funsIn omega_mem hκ).mpr ⟨h, h1.1⟩, T,
      (mem_powersetIn rndBinSeqs_mem).mpr ⟨h', h3.1.1⟩, rfl, h1, h2, h3, h4⟩

theorem exists_eq_cond {p : ZFSet.{u}} (hp : p ∈ (randomPoset M κ hκ hω).P) :
    ∃ e T, p = ZFSet.pair e T :=
  let ⟨e, _, T, _, h, _⟩ := (mem_randomPoset_P hκ hω).mp hp
  ⟨e, T, h⟩

/-- A subtree of positive measure gives a stronger condition. -/
theorem exists_shrink (hp : ZFSet.pair e T ∈ (randomPoset M κ hκ hω).P) (hS : S ∈ M)
    (hSt : rndIsTree S) (hST : S ⊆ T) (hpos : 0 < rndMeas S) :
    ∃ R ⊆ S, ZFSet.pair e R ∈ (randomPoset M κ hκ hω).P ∧
      (randomPoset M κ hκ hω).Le (ZFSet.pair e R) (ZFSet.pair e T) := by
  obtain ⟨he, hei, hew, -, hT, -⟩ := (cond_iff hκ hω).mp hp
  have hR : ZFSet.pair e (rndPrune S) ∈ (randomPoset M κ hκ hω).P :=
    (cond_iff hκ hω).mpr ⟨he, hei, hew, rndPrune_mem hS, rndPrune_isPrunedTree_of_pos hSt hpos,
      (rndMeas_rndPrune hSt).symm ▸ hpos⟩
  exact ⟨_, ZFSet.sep_subset, hR, (randomPoset_le_iff hκ hω).mpr ⟨hR, hp, fun _ h ↦ h,
    fun t ht ↦ (rndPullbackTree_self hei hT).symm ▸ hST (ZFSet.sep_subset ht)⟩⟩

private theorem isCountableIn_ran {A : ZFSet.{u}} (he : e ∈ M)
    (hef : ZFSet.IsFunc ZFSet.omega A e) : IsCountableIn M (ran e) :=
  isCountableIn_of_hasSurjectionIn (ran_mem he) omega_mem ⟨e, he,
    ⟨fun p hp ↦ by
      obtain ⟨i, hi, x, -, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hp⟩⟩, hef.2⟩, fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hef.1 hi)).1, hi⟩⟩ isCountableIn_omega

/-- The support of a condition can be enlarged to contain a given countable set. -/
theorem exists_extend (hp : ZFSet.pair e T ∈ (randomPoset M κ hκ hω).P) (he' : e' ∈ M)
    (hef : ZFSet.IsFunc ZFSet.omega κ e') :
    ∃ d, ran e ⊆ ran d ∧ ran e' ⊆ ran d ∧
      ZFSet.pair d (rndPullbackTree e d T) ∈ (randomPoset M κ hκ hω).P ∧
      (randomPoset M κ hκ hω).Le (ZFSet.pair d (rndPullbackTree e d T)) (ZFSet.pair e T) := by
  obtain ⟨he, hei, hew, hTM, hT, hpos⟩ := (cond_iff hκ hω).mp hp
  have hr {a : ZFSet.{u}} (ha : ZFSet.IsFunc ZFSet.omega κ a) : ran a ⊆ κ := fun x hx ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (ha.1 hi)).2
  obtain ⟨d, hd, hdi, hdr⟩ := rnd_exists_enum_of_isCountableIn (U := ran e ∪ ran e') hκ
    (union_mem (ran_mem he) (ran_mem he')) (fun x hx ↦ ZFSet.mem_union.mpr (.inl (hew hx)))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hr hei.1 h) fun h ↦ hr hef h)
    (isCountableIn_union (ran_mem he) (ran_mem he') (isCountableIn_ran he hei.1)
      (isCountableIn_ran he' hef))
  have hdM := ((mem_funsIn omega_mem hκ).mp hd).1
  have h1 : ran e ⊆ ran d := fun x hx ↦ hdr ▸ ZFSet.mem_union.mpr (.inl hx)
  have hq : ZFSet.pair d (rndPullbackTree e d T) ∈ (randomPoset M κ hκ hω).P :=
    (cond_iff hκ hω).mpr ⟨hdM, hdi, fun x hx ↦ h1 (hew hx), rndPullbackTree_mem he hdM hTM,
      rndPullbackTree_isPrunedTree hei hdi hT, (rndMeas_rndPullbackTree hei hdi h1 hT).symm ▸ hpos⟩
  exact ⟨d, h1, fun x hx ↦ hdr ▸ ZFSet.mem_union.mpr (.inr hx), hq,
    (randomPoset_le_iff hκ hω).mpr ⟨hq, hp, h1, fun _ h ↦ h⟩⟩

private theorem exists_long (hp : ZFSet.pair e T ∈ (randomPoset M κ hκ hω).P) (n : ℕ) :
    ∃ t ∈ T, dom t = zfNat n := by
  obtain ⟨-, -, -, -, hT, -⟩ := (cond_iff hκ hω).mp hp
  obtain ⟨t, ht, hd, -⟩ := rnd_pruned_extend hT n (n := 0) hT.2.1 (by
    ext x
    simp [mem_dom, zfNat])
  exact ⟨t, ht, by rwa [Nat.zero_add] at hd⟩

/-- If a tree has measure zero, every positive tree has a positive subtree which misses it at
some level. -/
private theorem exists_miss {A : ZFSet.{u}} (hT : T ∈ M) (hTt : rndIsTree T) (hA : A ∈ M)
    (hAt : rndIsTree A) (hpos : 0 < rndMeas T) (h0 : rndMeas A ≤ 0) :
    ∃ S ∈ M, rndIsTree S ∧ S ⊆ T ∧ 0 < rndMeas S ∧ ∃ n : ℕ, ∀ t ∈ S, dom t = zfNat n → t ∉ A := by
  obtain ⟨n, hn⟩ := exists_rndDensity_lt (h0.trans_lt hpos)
  have hTd := down_iff.mpr hTt
  have hAd := down_iff.mpr hAt
  have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  let P (t : ZFSet.{u}) := ∃ s ∈ A, dom s = zfNat n ∧ s ⊆ t
  have hP : Definable1 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s ∈ ρ 1, dom s = ρ 2 ∧ s ⊆ ρ 0) :=
      PureDelta0.bex 1 ((rnd_pureDelta0_domEq 0 3).and (PureDelta0.subset 0 1))
    exact (h.toDefinable1 (M := M) [A, zfNat n] (by simp [hA, hnM])).of_iff fun _ _ ↦ Iff.rfl
  let S := ZFSet.sep (fun t ↦ ¬ P t) T
  let R := ZFSet.sep (fun t ↦ zfNat n ⊆ dom t → P t) T
  have hS : rndIsTree S := down_iff.mp ⟨fun t ht ↦ hTd.1 (ZFSet.sep_subset ht),
    fun t ht s hs hst ↦ ZFSet.mem_sep.mpr ⟨hTd.2 t (ZFSet.sep_subset ht) s hs hst,
      fun ⟨r, hr, hd, h⟩ ↦ (ZFSet.mem_sep.mp ht).2 ⟨r, hr, hd, fun p hp ↦ hst (h hp)⟩⟩⟩
  have hR : rndIsTree R := down_iff.mp ⟨fun t ht ↦ hTd.1 (ZFSet.sep_subset ht),
    fun t ht s hs hst ↦ ZFSet.mem_sep.mpr ⟨hTd.2 t (ZFSet.sep_subset ht) s hs hst, fun hns ↦ by
      have ht' := ZFSet.sep_subset ht
      obtain ⟨r, hr, hd, h⟩ := (ZFSet.mem_sep.mp ht).2 fun i hi ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp (hns hi)
        exact mem_dom.mpr ⟨b, hst hb⟩
      refine ⟨r, hr, hd, fun p hp ↦ ?_⟩
      obtain ⟨m, hm, hf⟩ := exists_dom (hAd.1 hr)
      obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      obtain ⟨c, hc⟩ := mem_dom.mp (hns (hd ▸ hm.symm ▸ hi))
      obtain ⟨_, -, hg⟩ := exists_dom (hTd.1 ht')
      rwa [(isFunction_of_isFunc hg).2 _ _ _ (h hp) (hst hc)]⟩⟩
  have hle : rndMeas R ≤ rndDensity A n := by
    refine (rndMeas_le_density R n).trans ?_
    unfold rndDensity
    refine div_le_div_of_nonneg_right (Nat.cast_le.mpr (Finset.card_le_card fun v hv ↦ ?_))
      (by positivity)
    have hv := mem_rndLevelSet.mp hv
    have hdv : dom (rndOfFinBool.{u} v) = zfNat n := dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    obtain ⟨r, hr, hd, h⟩ := (ZFSet.mem_sep.mp hv).2 (hdv ▸ fun _ h ↦ h)
    have he := eq_restrict (hAd.1 hr) (hTd.1 (ZFSet.sep_subset hv)) h
    rw [hd, ← hdv, ← eq_restrict (hTd.1 (ZFSet.sep_subset hv)) (hTd.1 (ZFSet.sep_subset hv))
      fun _ h ↦ h] at he
    exact mem_rndLevelSet.mpr (he ▸ hr)
  have hsub : T ⊆ S ∪ R := fun t ht ↦ by
    by_cases h : P t
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ht, fun _ ↦ h⟩))
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨ht, h⟩))
  have h1 := rndMeas_mono hsub
  have h2 := rndMeas_union_le_add hS hR
  refine ⟨S, sep_mem_of_definable (hP.not.of_iff fun _ _ ↦ Iff.rfl) hT, hS, ZFSet.sep_subset,
    by linarith, n, fun t ht hd h ↦
    (ZFSet.mem_sep.mp ht).2 ⟨t, h, hd, fun _ h ↦ h⟩⟩

end Conditions

/-! ### The generic function -/

section Generic

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)

include hG

private theorem exists_below (q : ℕ → ZFSet.{u}) {p : ZFSet.{u}} (hp : p ∈ G) (n : ℕ)
    (hq : ∀ i < n, q i ∈ G) : ∃ r ∈ G, (randomPoset M.carrier κ hκ hω).Le r p ∧
      ∀ i < n, (randomPoset M.carrier κ hκ hω).Le r (q i) := by
  induction n with
  | zero => exact ⟨p, hp, ForcingPoset.Le.refl (hG.subset hp), fun i hi ↦ by omega⟩
  | succ n ih =>
    obtain ⟨r, hr, hrp, h⟩ := ih fun i hi ↦ hq i (by omega)
    obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hr (hq n n.lt_succ_self)
    refine ⟨s, hs, hsr.trans hrp, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact hsr.trans (h i hi)
    · exact hsq

/-- Some condition in the generic filter with `ξ` in its support has value `b` at `ξ`. -/
private def Decides (GS ξ b : ZFSet.{u}) : Prop :=
  ∃ p ∈ GS, ∃ e T, p = ZFSet.pair e T ∧ ∃ i ∈ dom e, ZFSet.pair i ξ ∈ e ∧
    ∀ t ∈ T, ∀ c ∈ ran t, ZFSet.pair i c ∈ t → c = b

/-- The generic function exists in the extension. -/
theorem exists_genericFun : ∃ g ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier,
    GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g := by
  let P := randomPoset M.carrier κ hκ hω
  let N := (M.extend P hG).carrier
  let GS := genericSet P G
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hGS : GS ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hGm {p : ZFSet.{u}} : p ∈ GS ↔ p ∈ G := mem_genericSet hG.subset
  have hP : Definable2 N (Decides GS) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 2, ∃ e T, p = ZFSet.pair e T ∧
        ∃ i ∈ dom e, ZFSet.pair i (ρ 0) ∈ e ∧ ∀ t ∈ T, ∀ c ∈ ran t, ZFSet.pair i c ∈ t →
          c = ρ 1) :=
      PureDelta0.bex 2 (PureDelta0.bex_pair 0 (PureDelta0.bex_dom 1
        ((PureDelta0.pair_mem 0 4 2).and (PureDelta0.ball 1 (PureDelta0.ball_ran 0
          ((PureDelta0.pair_mem 2 0 1).imp (PureDelta0.eq 0 7)))))))
    exact (h.toDefinable2 (M := N) [GS] (by simp [hGS])).of_iff fun _ _ ↦ Iff.rfl
  have h01 : ∀ ξ, Decides GS ξ (zfNat 0) → Decides GS ξ (zfNat 1) → False := by
    rintro ξ ⟨p, hp, e, T, rfl, i, -, hi, h⟩ ⟨p', hp', e', T', rfl, i', -, hi', h'⟩
    have hf := ((cond_iff hκ hω).mp (hG.subset (hGm.mp hp))).2.1
    have hf' := ((cond_iff hκ hω).mp (hG.subset (hGm.mp hp'))).2.1
    exact rnd_forces_bit_consistent hκ hω (hG.toIsFilter.compat (hGm.mp hp') (hGm.mp hp))
      (ZFSet.pair_mem_prod.mp (hf'.1.1 hi')).1 (ZFSet.pair_mem_prod.mp (hf.1.1 hi)).1 hi' hi
      (fun s hs h0 ↦ zfNat_zero_ne_zfNat_one (h' s hs _ (mem_ran.mpr ⟨_, h0⟩) h0))
      (fun s hs h1 ↦ zfNat_zero_ne_zfNat_one (h s hs _ (mem_ran.mpr ⟨_, h1⟩) h1).symm)
  have huniq {ξ b c : ZFSet.{u}} (hb : b ∈ zfNat 2) (hc : c ∈ zfNat 2) (h : Decides GS ξ b)
      (h' : Decides GS ξ c) : b = c := by
    rcases eq_zero_or_one_of_mem_two hb with rfl | rfl <;>
      rcases eq_zero_or_one_of_mem_two hc with rfl | rfl
    · rfl
    · exact (h01 ξ h h').elim
    · exact (h01 ξ h' h).elim
    · rfl
  have hex (ξ) (hξ : ξ ∈ κ) : ∃ b ∈ zfNat.{u} 2, Decides GS ξ b := by
    obtain ⟨hD, hDd⟩ := rnd_decide_bit_dense hκ hω hξ
    obtain ⟨p, hp, hpD⟩ := hG.meets_dense _ hD hDd
    obtain ⟨hpP, e, -, T, -, rfl, i, -, hi, h⟩ := ZFSet.mem_sep.mp hpD
    have hT := ((cond_iff hκ hω).mp hpP).2.2.2.2.1.1.1
    have h2 {t c : ZFSet.{u}} (ht : t ∈ T) (hc : ZFSet.pair i c ∈ t) : c ∈ zfNat 2 := by
      obtain ⟨n, -, hf⟩ := exists_dom (hT ht)
      exact (ZFSet.pair_mem_prod.mp (hf.1 hc)).2
    rcases h with h | h
    · refine ⟨zfNat 1, zfNat_mem_iff.mpr one_lt_two, _, hGm.mpr hp, e, T, rfl, i,
        mem_dom.mpr ⟨_, hi⟩, hi, fun t ht c _ hc ↦ ?_⟩
      rcases eq_zero_or_one_of_mem_two (h2 ht hc) with rfl | rfl
      · exact (h t ht hc).elim
      · rfl
    · refine ⟨zfNat 0, zfNat_mem_iff.mpr two_pos, _, hGm.mpr hp, e, T, rfl, i,
        mem_dom.mpr ⟨_, hi⟩, hi, fun t ht c _ hc ↦ ?_⟩
      rcases eq_zero_or_one_of_mem_two (h2 ht hc) with rfl | rfl
      · rfl
      · exact (h t ht hc).elim
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (hs hκ) (zfNat_two_mem (M := N)) hP hex
  have hgm {ξ b : ZFSet.{u}} (hξ : ξ ∈ κ) (hb : b ∈ zfNat 2) (h : Decides GS ξ b) :
      ZFSet.pair ξ b ∈ g := by
    rw [huniq hb (apply_mem_codomain hgf hξ) h (hgs ξ hξ)]
    exact pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hξ)
  refine ⟨g, hg, hgf, fun p hp e T hpe n hn ↦ ?_⟩
  subst hpe
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hp := hGm.mp hp
  obtain ⟨-, hei, -, -, hTp, -⟩ := (cond_iff hκ hω).mp (hG.subset hp)
  have hξ (j : ℕ) : ZFSet.pair (zfNat.{u} j) (apply e (zfNat j)) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hei.1)
      ((dom_eq_of_isFunc hei.1).symm ▸ zfNat_mem_omega j)
  have hξκ (j : ℕ) : apply e (zfNat.{u} j) ∈ κ := apply_mem_codomain hei.1 (zfNat_mem_omega j)
  choose q hq d R hqe i _ hid hiR using fun j ↦ hgs _ (hξκ j)
  obtain ⟨r, hr, hrp, hrq⟩ := exists_below M hκ hω hG q hp n fun j _ ↦ hGm.mp (hq j)
  obtain ⟨d', T', rfl⟩ := exists_eq_cond hκ hω (hG.subset hr)
  obtain ⟨-, hdi, -⟩ := (cond_iff hκ hω).mp (hG.subset hr)
  obtain ⟨-, -, hran, hpull⟩ := (randomPoset_le_iff hκ hω).mp hrp
  have hl (j : ℕ) : ∃ l : ℕ, ZFSet.pair (zfNat.{u} l) (apply e (zfNat j)) ∈ d' := by
    obtain ⟨l, hl⟩ := mem_ran.mp (hran (mem_ran.mpr ⟨_, hξ j⟩))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hdi.1.1 hl)).1
    exact ⟨l, hl⟩
  choose l hl using hl
  let L := (Finset.range n).sup fun j ↦ l j + 1
  obtain ⟨t', ht', hdt'⟩ := exists_long hκ hω (hG.subset hr) L
  obtain ⟨-, ht2⟩ := ZFSet.mem_sep.mp (hpull ht')
  obtain ⟨t, ht, hdt, hag⟩ := ht2 _ (zfNat_mem_omega n)
  refine ⟨t, ht, hdt, .mk' fun j ξ b hjξ hjb ↦ ?_⟩
  have hjn : j ∈ zfNat n := hdt ▸ mem_dom.mpr ⟨b, hjb⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hjn)
  have hj := zfNat_mem_iff.mp hjn
  obtain rfl := (isFunction_of_isFunc hei.1).2 _ _ _ hjξ (hξ j)
  have hlL : zfNat (l j) ∈ dom t' := hdt' ▸ zfNat_mem_iff.mpr
    ((Nat.lt_succ_self _).trans_le (Finset.le_sup (f := fun j ↦ l j + 1)
      (Finset.mem_range.mpr hj)))
  obtain ⟨c, hc⟩ := mem_dom.mp hlL
  have ht'B := ((cond_iff hκ hω).mp (hG.subset hr)).2.2.2.2.1.1.1 ht'
  obtain ⟨m', -, hf'⟩ := exists_dom ht'B
  have hc2 := (ZFSet.pair_mem_prod.mp (hf'.1 hc)).2
  obtain ⟨_, -, hf⟩ := exists_dom (hTp.1.1 ht)
  have hbc := (isFunction_of_isFunc hf).2 _ _ _ hjb
    (hag _ hlL _ hjn _ (mem_ran.mpr ⟨_, hξ j⟩) (hl j) (hξ j) c hc2 hc)
  subst hbc
  have hle := hrq j hj
  rw [hqe j] at hle
  have hqj := hG.subset (hGm.mp (hq j))
  rw [hqe j] at hqj
  obtain ⟨-, hdj, -⟩ := (cond_iff hκ hω).mp hqj
  obtain ⟨-, -, -, hpull'⟩ := (randomPoset_le_iff hκ hω).mp hle
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hdj.1.1 (hid j))).1
  obtain ⟨s, hsR, -, hag'⟩ := (ZFSet.mem_sep.mp (hpull' ht')).2 _ (zfNat_mem_omega (m + 1))
  have hib := hag' _ hlL (i j) (hm ▸ zfNat_mem_iff.mpr m.lt_succ_self) _
    (mem_ran.mpr ⟨_, hid j⟩) (hl j) (hid j) b hc2 hc
  rw [hiR j s hsR b (mem_ran.mpr ⟨_, hib⟩) hib]
  exact pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hξκ j)

variable {g e T y S : ZFSet.{u}}

theorem str_mem_of_generic
    (hg : GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g)
    (hp : ZFSet.pair e T ∈ G)
    (hy : Along (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier g e y) (n : ℕ) :
    initSeg y n ∈ T := by
  obtain ⟨t, ht, hd, hf⟩ := hg.2 _ ((mem_genericSet hG.subset).mpr hp) e T rfl _ (zfNat_mem_omega n)
  obtain ⟨-, hei, -, -, hT, -⟩ := (cond_iff hκ hω).mp (hG.subset hp)
  exact hy.eq_str hg.1 hei.1 (hT.1.1 ht) hf hd ▸ ht

/-- An old tree with the branch `g ∘ e` has positive measure. -/
theorem pos_of_branch
    (hg : GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g) (he : e ∈ M.carrier)
    (hei : IsInjection ZFSet.omega κ e)
    (hy : Along (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier g e y)
    (hS : S ∈ M.carrier) (hSt : rndIsTree S) (h : ∀ n, initSeg y n ∈ S) : 0 < rndMeas S := by
  by_contra h0
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let Q (q : ZFSet.{u}) := ∃ d R, q = ZFSet.pair d R ∧ ∃ n ∈ ZFSet.omega, ∀ t ∈ R, dom t = n →
    ¬ (∀ n ∈ ZFSet.omega, ∃ s ∈ S, dom s = n ∧ ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e,
      ZFSet.pair j x ∈ d → ZFSet.pair i x ∈ e → ∀ b ∈ zfNat 2, ZFSet.pair j b ∈ t →
        ZFSet.pair i b ∈ s)
  have hQ : Definable1 M.carrier Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ d R, ρ 0 = ZFSet.pair d R ∧ ∃ n ∈ ρ 1,
        ∀ t ∈ R, dom t = n → ¬ (∀ n ∈ ρ 1, ∃ s ∈ ρ 2, dom s = n ∧ ∀ j ∈ dom t, ∀ i ∈ n,
          ∀ x ∈ ran (ρ 3), ZFSet.pair j x ∈ d → ZFSet.pair i x ∈ ρ 3 → ∀ b ∈ ρ 4,
            ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.ball 1
        ((rnd_pureDelta0_domEq 0 1).imp (rnd_pureDelta0_memPullback.reindex fun
          | 0 => 0 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 3 | _ => 8).not)))
    exact (h.toDefinable1 (M := M.carrier) [ZFSet.omega, S, e, zfNat 2]
      (by simp [omega_mem (M := M.carrier), hS, he, zfNat_two_mem (M := M.carrier)])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hqD⟩ := hG.meets_dense _
    (sep_mem_of_definable hQ (randomPoset M.carrier κ hκ hω).P_mem) fun p hp ↦ by
      obtain ⟨d₀, T, rfl⟩ := exists_eq_cond hκ hω hp
      obtain ⟨d, -, hed, hd, hle⟩ := exists_extend hκ hω hp he hei.1
      obtain ⟨hdM, hdi, -, hTM, hT, hpos⟩ := (cond_iff hκ hω).mp hd
      obtain ⟨R, hRM, hR, hRT, hRp, n, hn⟩ := exists_miss hTM hT.1
        (rndPullbackTree_mem he hdM hS) (rndPullbackTree_isTree e d S) hpos
        ((rndMeas_rndPullbackTree_le hei hdi hed hSt.1).trans (not_lt.mp h0))
      obtain ⟨R', hR', hR'P, hle'⟩ := exists_shrink hκ hω hd hRM hR hRT hRp
      refine ⟨_, ZFSet.mem_sep.mpr ⟨hR'P, d, R', rfl, zfNat n, zfNat_mem_omega n,
        fun t ht hdt h ↦ hn t (hR' ht) hdt (ZFSet.mem_sep.mpr ⟨hR.1 (hR' ht), h⟩)⟩,
        hle'.trans hle⟩
  obtain ⟨hqP, d, R, rfl, n, hn, hD⟩ := ZFSet.mem_sep.mp hqD
  obtain ⟨t, ht, hdt, hf⟩ := hg.2 _ ((mem_genericSet hG.subset).mpr hq) d R rfl n hn
  refine hD t ht hdt fun m hm ↦ ?_
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨initSeg y m, h m, dom_initSeg hy.1 m, fun j _ i hi x _ hjx hix b _ hjb ↦
    pair_mem_restrict.mpr ⟨?_, hi⟩⟩
  exact hy.mem hg.1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi) hix (hf.apply hjx hjb)

/-- A condition whose tree has the branch `g ∘ e` belongs to the generic filter. -/
theorem mem_of_branch
    (hg : GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g)
    (hgN : g ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier)
    (hp : ZFSet.pair e T ∈ (randomPoset M.carrier κ hκ hω).P)
    (hy : Along (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier g e y)
    (h : ∀ n, initSeg y n ∈ T) : ZFSet.pair e T ∈ G := by
  let P := randomPoset M.carrier κ hκ hω
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hpM := TransitiveModel.trans P.P_mem hp
  obtain ⟨he, hei, hew, hTM, hT, -⟩ := (cond_iff hκ hω).mp hp
  let Q (q : ZFSet.{u}) := P.Le q (ZFSet.pair e T) ∨ ¬ P.Compat q (ZFSet.pair e T)
  have hQ : Definable1 M.carrier Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
        ¬ ∃ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 2 ∧ ZFSet.pair r (ρ 1) ∈ ρ 2) :=
      (PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3
        ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not
    exact (h.toDefinable1 (M := M.carrier) [ZFSet.pair e T, P.le, P.P]
      (by simp [hpM, P.le_mem, P.P_mem])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hqD⟩ := hG.meets_dense _ (sep_mem_of_definable hQ P.P_mem) fun q hq ↦ by
    by_cases hc : P.Compat q (ZFSet.pair e T)
    · obtain ⟨r, hr, hrq, hrp⟩ := hc
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hrp⟩, hrq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, ForcingPoset.Le.refl hq⟩
  obtain ⟨hqP, hqle | hqc⟩ := ZFSet.mem_sep.mp hqD
  · exact hG.upward hq hp hqle
  exfalso
  let Q' (q : ZFSet.{u}) := ∃ d R, q = ZFSet.pair d R ∧ ∀ x ∈ ran e, x ∈ ran d
  have hQ' : Definable1 M.carrier Q' := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ d R, ρ 0 = ZFSet.pair d R ∧
        ∀ x ∈ ran (ρ 1), x ∈ ran d) :=
      PureDelta0.bex_pair 0 (PureDelta0.ball_ran 3 (PureDelta0.mem_ran 0 2))
    exact (h.toDefinable1 (M := M.carrier) [e] (by simp [he])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q', hq', hqD'⟩ := hG.meets_dense _ (sep_mem_of_definable hQ' P.P_mem) fun p hp ↦ by
    obtain ⟨d₀, R, rfl⟩ := exists_eq_cond hκ hω hp
    obtain ⟨d, -, hed, hd, hle⟩ := exists_extend hκ hω hp he hei.1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hd, d, _, rfl, fun x hx ↦ hed hx⟩, hle⟩
  obtain ⟨-, d₁, R₁, rfl, hed₁⟩ := ZFSet.mem_sep.mp hqD'
  obtain ⟨r, hr, hrq, hrq'⟩ := hG.directed hq hq'
  obtain ⟨d, R, rfl⟩ := exists_eq_cond hκ hω (hG.subset hr)
  obtain ⟨hdM, hdi, -, hRM, hR, -⟩ := (cond_iff hκ hω).mp (hG.subset hr)
  have hed : ran e ⊆ ran d := fun x hx ↦ ((randomPoset_le_iff hκ hω).mp hrq').2.2.1 (hed₁ x hx)
  obtain ⟨y', hy'⟩ := exists_along hgN (hs hdM) hg.1 hdi.1
  have hpos : 0 < rndMeas (rndPullbackTree d d R ∩ rndPullbackTree e d T) := by
    rw [rndPullbackTree_self hdi hR]
    refine pos_of_branch M hκ hω hG hg hdM hdi hy' (inter_mem hRM (rndPullbackTree_mem he hdM hTM))
      (rndIsTree_inter hR.1 (rndPullbackTree_isTree e d T)) fun n ↦ ZFSet.mem_inter.mpr
        ⟨str_mem_of_generic M hκ hω hG hg hr hy' n, ZFSet.mem_sep.mpr ⟨initSeg_mem hy'.1 n,
          forall_mem_omega.mpr fun m ↦ ⟨initSeg y m, h m, dom_initSeg hy.1 m,
            fun j _ i hi x _ hjx hix b _ hjb ↦ pair_mem_restrict.mpr ⟨?_, hi⟩⟩⟩⟩
    exact hy.mem hg.1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi) hix
      ((hy'.follows n).apply hjx hjb)
  obtain ⟨s, hsP, hs1, hs2⟩ := (randomPoset_compat_iff hκ hω (hG.subset hr) hp
    ((mem_funsIn omega_mem hκ).mpr ⟨hdM, hdi.1⟩) hdi (fun _ h ↦ h) hed).mpr hpos
  exact hqc ⟨s, hsP, hs1.trans hrq, hs2⟩

end Generic

theorem exists_cover {κ e d : ZFSet.{u}} (hef : ZFSet.IsFunc ZFSet.omega κ e)
    (hdf : ZFSet.IsFunc ZFSet.omega κ d) (h : ran e ⊆ ran d) (m : ℕ) :
    ∃ L : ℕ, ∀ j ∈ zfNat.{u} m, ∀ ξ, ZFSet.pair j ξ ∈ e → ∃ l ∈ zfNat L, ZFSet.pair l ξ ∈ d := by
  have hl (j : ℕ) : ∃ l : ℕ, ZFSet.pair (zfNat.{u} l) (apply e (zfNat j)) ∈ d := by
    obtain ⟨l, hl⟩ := mem_ran.mp (h (mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega j)⟩))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hdf.1 hl)).1
    exact ⟨l, hl⟩
  choose l hl using hl
  refine ⟨(Finset.range m).sup fun j ↦ l j + 1, fun j hj ξ hξ ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
  refine ⟨_, zfNat_mem_iff.mpr ((Nat.lt_succ_self _).trans_le (Finset.le_sup
    (f := fun j ↦ l j + 1) (Finset.mem_range.mpr (zfNat_mem_iff.mp hj)))), ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hξ]
  exact hl j

section Reading

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) {g e d T y : ZFSet.{u}}

include hG

/-- On a larger support `e`, a condition `(d, T)` belongs to the generic filter exactly when
`g ∘ e` is a branch of the pullback of `T`. -/
private theorem mem_iff_pullback
    (hg : GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g)
    (hgN : g ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier)
    (hp : ZFSet.pair d T ∈ (randomPoset M.carrier κ hκ hω).P)
    (hei : IsInjection ZFSet.omega κ e) (hde : ran d ⊆ ran e)
    (hy : Along (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier g e y) :
    ZFSet.pair d T ∈ G ↔ ∀ n, initSeg y n ∈ rndPullbackTree d e T := by
  have hs : M.carrier ⊆ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier :=
    subset_genericExtension _ hG.one_mem
  obtain ⟨hdM, hdi, -, hTM, hT, -⟩ := (cond_iff hκ hω).mp hp
  obtain ⟨z, hz⟩ := exists_along hgN (hs hdM) hg.1 hdi.1
  constructor
  · refine fun h n ↦ ZFSet.mem_sep.mpr ⟨initSeg_mem hy.1 n, forall_mem_omega.mpr fun m ↦
      ⟨initSeg z m, str_mem_of_generic M hκ hω hG hg h hz m, dom_initSeg hz.1 m,
        fun j _ i hi x _ hjx hix b _ hjb ↦ pair_mem_restrict.mpr ⟨?_, hi⟩⟩⟩
    exact hz.mem hg.1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi) hix
      ((hy.follows n).apply hjx hjb)
  · refine fun h ↦ mem_of_branch M hκ hω hG hg hgN hp hz fun m ↦ ?_
    obtain ⟨L, hL⟩ := exists_cover hdi.1 hei.1 hde m
    obtain ⟨s, hsT, hds, hag⟩ := (ZFSet.mem_sep.mp (h L)).2 _ (zfNat_mem_omega m)
    refine hz.eq_str hg.1 hdi.1 (hT.1.1 hsT) (.mk' fun j ξ b hjξ hjb ↦ ?_) hds ▸ hsT
    have hj : j ∈ zfNat m := hds ▸ mem_dom.mpr ⟨b, hjb⟩
    obtain ⟨l, hl, hlξ⟩ := hL j hj ξ hjξ
    have hld : l ∈ dom (initSeg y L) := (dom_initSeg hy.1 L).symm ▸ hl
    obtain ⟨c, hc⟩ := mem_dom.mp hld
    have hc2 := (ZFSet.pair_mem_prod.mp ((mem_cantorRealsIn.mp hy.1).2.1 (initSeg_subset hc))).2
    obtain ⟨_, -, hf⟩ := exists_dom (hT.1.1 hsT)
    rw [(isFunction_of_isFunc hf).2 _ _ _ hjb
      (hag l hld j hj ξ (mem_ran.mpr ⟨_, hjξ⟩) hlξ hjξ c hc2 hc)]
    exact (hy.follows L).apply hlξ hc

/-- Every real of the extension is read from the generic function along a countable support, by
a relation in the ground model. -/
theorem exists_read (hg : GenericFun κ (genericSet (randomPoset M.carrier κ hκ hω) G) g)
    (hgN : g ∈ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier) {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier) :
    ∃ e ∈ M.carrier, IsInjection ZFSet.omega κ e ∧
      ∃ y, Along (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier g e y ∧
        ∃ H ∈ powersetIn M.carrier (ZFSet.prod rndBinSeqs rndBinSeqs), Reads H y x := by
  let P := randomPoset M.carrier κ hκ hω
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW := prod_mem hW hW
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := zfNat_two_mem
  have hA := antichainsIn_mem P
  obtain ⟨τ, hτ, hτn, hτv⟩ := (mem_cantorRealsIn.mp hx).1
  obtain ⟨F, hF, -, hFx⟩ := ccc_nice_antichain_map M P hWW hτ hτn
  have hFx (p) (hp : p ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega) :
      p ∈ x ↔ ∃ q ∈ apply F p, q ∈ G := hτv ▸ hFx p hp G hG
  obtain ⟨e, he, hei, -, hQM, hQP, ⟨ι, hι, hιi⟩, hQe, pm, hpm, hpme⟩ :=
    rnd_merge_F_supports hκ hω P.one_mem_P hF
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hWW hA).mp hF
  obtain ⟨heM, -⟩ := (mem_funsIn hW hκ).mp he
  obtain ⟨hpmM, hpmf⟩ := (mem_funsIn hQM (powersetIn_mem hB)).mp hpm
  obtain ⟨r, hr, hri⟩ := exists_index hιi
  obtain ⟨y, hy⟩ := exists_along hgN (hs heM) hg.1 hei.1
  let Q (z : ZFSet.{u}) := ∃ v w, z = ZFSet.pair v w ∧ ∃ k s, w = ZFSet.pair k s ∧
    ∃ A ∈ ran F, ZFSet.pair v A ∈ F ∧ ∃ t ∈ A, ZFSet.pair t k ∈ ι ∧
      ∃ S ∈ ran pm, ZFSet.pair t S ∈ pm ∧ s ∈ S
  have hQ : Definable1 M.carrier Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ v w, ρ 0 = ZFSet.pair v w ∧
        ∃ k s, w = ZFSet.pair k s ∧ ∃ A ∈ ran (ρ 1), ZFSet.pair v A ∈ ρ 1 ∧ ∃ t ∈ A,
          ZFSet.pair t k ∈ ρ 2 ∧ ∃ S ∈ ran (ρ 3), ZFSet.pair t S ∈ ρ 3 ∧ s ∈ S) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0 (PureDelta0.bex_ran 5
        ((PureDelta0.pair_mem 4 0 6).and (PureDelta0.bex 0 ((PureDelta0.pair_mem 0 3 8).and
          (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.mem 3 0))))))))
    exact (h.toDefinable1 (M := M.carrier) [F, ι, pm] (by simp [hFM, hι, hpmM])).of_iff
      fun _ _ ↦ Iff.rfl
  let Z := ZFSet.sep Q (ZFSet.prod (ZFSet.prod ZFSet.omega (zfNat 2))
    (ZFSet.prod ZFSet.omega rndBinSeqs))
  have hZ : Z ∈ M.carrier := sep_mem_of_definable hQ (prod_mem (prod_mem hW h2) (prod_mem hW hB))
  have h2ω {b : ZFSet.{u}} (hb : b ∈ zfNat 2) : b ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb
  have hall {v q : ZFSet.{u}} (hv : v ∈ ZFSet.prod ZFSet.omega ZFSet.omega)
      (hq : q ∈ apply F v) : q ∈ ZFSet.sUnion (ran F) :=
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨v, pair_apply_mem (isFunction_of_isFunc hFf)
      ((dom_eq_of_isFunc hFf).symm ▸ hv)⟩, hq⟩
  have hGm {q : ZFSet.{u}} (hq : q ∈ ZFSet.sUnion (ran F)) :
      q ∈ G ↔ ∀ n, initSeg y n ∈ apply pm q := by
    obtain ⟨d, T, rfl, hd⟩ := hQe q hq
    rw [hpme d T hq]
    exact mem_iff_pullback M hκ hω hG hg hgN (hQP hq) hei hd hy
  have hZm {n k l : ℕ} {b : ZFSet.{u}} (hb : b ∈ zfNat 2) :
      ZFSet.pair (ZFSet.pair (zfNat n) b) (ZFSet.pair (zfNat k) (initSeg y l)) ∈ Z ↔
        ∃ q ∈ apply F (ZFSet.pair (zfNat n) b), r q = k ∧ initSeg y l ∈ apply pm q := by
    have hv : ZFSet.pair (zfNat n) b ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, h2ω hb⟩
    constructor
    · intro h
      obtain ⟨-, v, w, he, k', s, he', A, -, hA, t, ht, htk, S, -, hS, hsS⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have hA := apply_eq_of_mem (isFunction_of_isFunc hFf) hA
      have hq := hall hv (hA.symm ▸ ht)
      exact ⟨t, hA.symm ▸ ht, (hr t hq k).mp htk,
        (apply_eq_of_mem (isFunction_of_isFunc hpmf) hS).symm ▸ hsS⟩
    · rintro ⟨q, hq, rfl, hl⟩
      have hqA := hall hv hq
      have hFv := pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hv)
      have hpq := pair_apply_mem (isFunction_of_isFunc hpmf) ((dom_eq_of_isFunc hpmf).symm ▸ hqA)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hb⟩,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, initSeg_mem hy.1 l⟩⟩, _, _, rfl, _, _, rfl,
        _, mem_ran.mpr ⟨_, hFv⟩, hFv, q, hq, (hr q hqA _).mpr rfl, _, mem_ran.mpr ⟨_, hpq⟩, hpq, hl⟩
  refine ⟨e, heM, hei, y, hy, exists_reading hs
    (bounds_of_eventually (randomPoset_omega_omega_bounding M hκ hω hG)) hx hy.1 hZ
    (fun n b hb hnb ↦ ?_) fun n b hb hnb k ↦ ?_⟩
  · have hv := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} n, h2ω hb⟩
    obtain ⟨q, hq, hqG⟩ := (hFx _ hv).mp hnb
    exact ⟨r q, fun l ↦ (hZm hb).mpr ⟨q, hq, rfl, (hGm (hall hv hq)).mp hqG l⟩⟩
  · have hv := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} n, h2ω hb⟩
    by_cases h : ∃ q ∈ apply F (ZFSet.pair (zfNat n) b), r q = k
    · obtain ⟨q, hq, rfl⟩ := h
      have hqA := hall hv hq
      have hqG : q ∉ G := fun hqG ↦ hnb ((hFx _ hv).mpr ⟨q, hq, hqG⟩)
      rw [hGm hqA, not_forall] at hqG
      obtain ⟨l, hl⟩ := hqG
      refine ⟨l, fun l' hl' h ↦ ?_⟩
      obtain ⟨q', hq', he, h'⟩ := (hZm hb).mp h
      obtain rfl := hri _ (hall hv hq') _ hqA he
      refine hl ?_
      obtain ⟨d, T, rfl, -⟩ := hQe q' hqA
      rw [hpme d T hqA] at h' ⊢
      exact (down_iff.mpr (rndPullbackTree_isTree d e T)).2 _ h' _ (initSeg_mem hy.1 l)
        (initSeg_mono hl')
    · exact ⟨0, fun l _ hz ↦ by
        obtain ⟨q, hq, he, -⟩ := (hZm hb).mp hz
        exact h ⟨q, hq, he⟩⟩

end Reading

end TopologyByExample.Forcing.RandomPartition
