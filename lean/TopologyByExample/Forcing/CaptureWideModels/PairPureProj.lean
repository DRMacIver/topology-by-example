/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairMixGuide
public import TopologyByExample.Forcing.CaptureWideModels.LimitCutProofs
public import TopologyByExample.Forcing.CapturePure.Projection

/-!
# Augmented orders, pure truth projection, and decisions for `PairIter`

We lift the core definitions of `CapturePure/{Projection,Decision,Seen,Answers}.lean`
to pattern-guided extra-vertex iterations `PairIter C B f i` (keeping the
base condition `a ∈ B.P` alongside `u ∈ C.pool i`):

1. `PairIter.augmented`, `PairIter.augP`, `PairIter.augLe`, `PairIter.augCompat`:
   product forcing `I.poset × C.sys.tail I.mem` with uniform definability.
2. `PairIter.canMatch`, `PairIter.rho`, `PairIter.at_rho`, `PairIter.rho_code`:
   projection of open events from cut `j` to cut `i` by pure truth.
3. `PairIter.Decision`, `PairIter.decision`: maximal antichains in
   `I.augmented` deciding one column of an open event.
4. `PairIter.Seen`, `PairIter.Supported`, `PairIter.Witness`,
   `PairIter.Answers`, `PairIter.Safe.spans`, `PairIter.answers_self`:
   pure answers along a fixed tail pattern.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j f p q r a b u w s t T E F A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-! ### 1. Augmented poset `PairIter.augmented` and uniform predicates -/

/-- Any two tail patterns contained in a common function `s` are compatible in
`C.sys.tail hi`. -/
theorem tail_compat_of_sub {hi : i ∈ M.carrier} {w₁ w₂ : ZFSet.{u}}
    (hs : IsFunction s) (hw₁ : w₁ ∈ (C.sys.tail hi).P) (hw₂ : w₂ ∈ (C.sys.tail hi).P)
    (h1 : w₁ ⊆ s) (h2 : w₂ ⊆ s) :
    (C.sys.tail hi).Compat w₁ w₂ := by
  have hmem₁ := System.mem_poset.mp hw₁
  have hmem₂ := System.mem_poset.mp hw₂
  have hagree : ∀ k x y, ZFSet.pair k x ∈ w₁ → ZFSet.pair k y ∈ w₂ → x = y :=
    fun k x y hx hy ↦ hs.2 k x y (h1 hx) (h2 hy)
  have hp : w₁ ∪ w₂ ∈ patterns M.carrier C.κ C.B true :=
    PairIter.patterns_union_of_agree hmem₁.1 hmem₂.1 hagree
  have hd : dom (w₁ ∪ w₂) ⊆ C.κ \ i := fun k hk ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hk
    rcases ZFSet.mem_union.mp hy with h | h
    · exact hmem₁.2 (mem_dom.mpr ⟨y, h⟩)
    · exact hmem₂.2 (mem_dom.mpr ⟨y, h⟩)
  have hw : w₁ ∪ w₂ ∈ (C.sys.tail hi).P := System.mem_poset.mpr ⟨hp, hd⟩
  exact ⟨w₁ ∪ w₂, hw,
    System.le_iff.mpr ⟨hw, hw₁, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    System.le_iff.mpr ⟨hw, hw₂, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

namespace PairIter

/-- The augmented product forcing `I.poset × C.sys.tail I.mem`. -/
def augmented (I : PairIter C B f i) : ForcingPoset M.carrier :=
  prodPoset I.poset (C.sys.tail I.mem)

/-- Uniform carrier of `PairIter.augmented`. -/
def augP (C : Plan M.carrier true) (B : ForcingPoset M.carrier) (i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod B.P (C.pool i)) (C.tails i)

/-- `augP` agrees with `(I.augmented).P`. -/
theorem augP_eq (I : PairIter C B f i) : augP C B i = I.augmented.P :=
  rfl

/-- `augP` belongs to `M.carrier`. -/
theorem augP_mem (hi : i ∈ M.carrier) : augP C B i ∈ M.carrier :=
  prod_mem (prod_mem B.P_mem (C.pool_mem hi)) (C.tails_internal i hi)

/-- Uniform order relation on `PairIter.augmented`. -/
def augLe (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f i p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ B.P, ∃ u ∈ C.pool i, ∃ w₁ ∈ C.tails i,
  ∃ b ∈ B.P, ∃ v ∈ C.pool i, ∃ w₂ ∈ C.tails i,
    p = ZFSet.pair (ZFSet.pair a u) w₁ ∧
    q = ZFSet.pair (ZFSet.pair b v) w₂ ∧
    B.Le a b ∧ PairExtends f a u v ∧ w₂ ⊆ w₁

/-- Definability of `PairExtends f a u v` inside `M.carrier`. -/
theorem def_pairExtends_pp (hf : f ∈ M.carrier) :
    Definable3 M.carrier fun a u v ↦ PairExtends f a u v := by
  have h1 : Definable3 M.carrier fun a u v ↦
      (∀ l ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair l y ∈ v) →
        ∃ y ∈ M.carrier, ZFSet.pair l y ∈ u) ∧
      ∀ l ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair l y ∈ v) →
        ∃ r ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ r ↔
          z ∈ u ∧ ∃ k ∈ l, ∃ y ∈ M.carrier, z = ZFSet.pair k y) ∧
        ZFSet.pair (ZFSet.pair a r) (ZFSet.pair (apply u l) (apply v l)) ∈ apply f l := by
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hmem_dom_iff : ∀ x ∈ M.carrier, ∀ l ∈ M.carrier,
      l ∈ dom x ↔ ∃ y ∈ M.carrier, ZFSet.pair l y ∈ x := fun x hx l _ ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans (ran_mem hx) (mem_ran.mpr ⟨l, hy⟩), hy⟩,
      fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
  have hres_iff : ∀ l ∈ M.carrier, ∀ r ∈ M.carrier,
      (∀ z ∈ M.carrier, z ∈ r ↔ z ∈ ρ 1 ∧ ∃ k ∈ l, ∃ y ∈ M.carrier, z = ZFSet.pair k y) ↔
      r = restrict (ρ 1) l := fun l _ r hr ↦ by
    have hrm := restrict_mem (hρ 1) ‹l ∈ M.carrier›
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        rw [mem_restrict]
        exact and_congr_right fun hzp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
            fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he ▸ hzp⟩), he⟩⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans hr h)).elim,
          fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦
          ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he' ▸ hzp⟩), he'⟩,
           And.right⟩
  constructor
  · rintro ⟨hd, hall⟩
    refine ⟨fun l hl ↦ ?_, fun l hl ↦ ?_⟩
    · have hlm := TransitiveModel.trans (dom_mem (hρ 2)) hl
      exact (hmem_dom_iff (ρ 1) (hρ 1) l hlm).mpr
        (hd l hlm ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mp hl))
    · have hlm := TransitiveModel.trans (dom_mem (hρ 2)) hl
      obtain ⟨r, hrm, hriff, hmem⟩ := hall l hlm ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mp hl)
      rw [PairTest, ← (hres_iff l hlm r hrm).mp hriff]
      exact hmem
  · rintro ⟨hd, hall⟩
    refine ⟨fun l hlm hl ↦ (hmem_dom_iff (ρ 1) (hρ 1) l hlm).mp
        (hd ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mpr hl)),
      fun l hlm hl ↦ ⟨restrict (ρ 1) l, restrict_mem (hρ 1) hlm,
        (hres_iff l hlm _ (restrict_mem (hρ 1) hlm)).mpr rfl,
        hall l ((hmem_dom_iff (ρ 2) (hρ 2) l hlm).mpr hl)⟩⟩

/-- `augLe` agrees with `(I.augmented).Le`. -/
theorem augLe_iff (I : PairIter C B f i) :
    augLe C B f i p q ↔ I.augmented.Le p q := by
  unfold augLe
  constructor
  · rintro ⟨a, ha, u, hu, w₁, hw₁, b, hb, v, hv, w₂, hw₂, rfl, rfl, hab, huv, hsub⟩
    exact prodPoset_le_iff.mpr ⟨I.le_iff.mpr ⟨ha, hu, hb, hv, hab, huv⟩,
      System.le_iff.mpr ⟨hw₁, hw₂, hsub⟩⟩
  · intro h
    obtain ⟨u', hu', w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
    obtain ⟨v', hv', w₂, hw₂, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
    obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp h
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hu'
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hv'
    obtain ⟨_, _, _, _, hab, huv⟩ := I.le_iff.mp h1
    exact ⟨a, ha, u, hu, w₁, hw₁, b, hb, v, hv, w₂, hw₂, rfl, rfl, hab, huv,
      (System.le_iff.mp h2).2.2⟩

/-- Uniform definability of `augLe`. -/
theorem def_augLe (hf : f ∈ M.carrier) :
    Definable3 M.carrier (augLe C B f) := by
  unfold augLe
  have _ := B.P_mem
  zfdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal,
    CapturePatterns.le_def B, def_pairExtends_pp hf]

/-- Uniform compatibility in `PairIter.augmented`. -/
def augCompat (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f i p q : ZFSet.{u}) : Prop :=
  ∃ r ∈ augP C B i, augLe C B f i r p ∧ augLe C B f i r q

/-- `augCompat` agrees with `I.augmented.Compat`. -/
theorem augCompat_iff (I : PairIter C B f i) :
    augCompat C B f i p q ↔ I.augmented.Compat p q := by
  unfold augCompat
  simp only [I.augP_eq, I.augLe_iff]
  rfl

/-! ### 2. Pure truth projection `PairIter.rho` -/

/-- Uniform forcing predicate for `PairIter.augmented`. -/
def augForces (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f j E p t : ZFSet.{u}) : Prop :=
  ∀ q ∈ augP C B j, augLe C B f j q p →
    ∃ r ∈ augP C B j, augLe C B f j r q ∧ At E r t

/-- `augForces` agrees with `CaptureEvents.Forces I.augmented`. -/
theorem augForces_iff (I : PairIter C B f j) :
    augForces C B f j E p t ↔ CaptureEvents.Forces I.augmented E p t := by
  unfold augForces CaptureEvents.Forces
  simp only [I.augP_eq, I.augLe_iff]

/-- Definability of `augP`. -/
theorem def_augP (C : Plan M.carrier true) (B : ForcingPoset M.carrier) :
    Definable2 M.carrier fun y i ↦ y = augP C B i := by
  have _ := B.P_mem
  have h : Definable2 M.carrier fun y i ↦ ∀ z ∈ M.carrier, z ∈ y ↔
      ∃ a ∈ B.P, ∃ u ∈ C.pool i, ∃ w ∈ C.tails i, z = ZFSet.pair (ZFSet.pair a u) w := by
    zfdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hm := augP_mem (C := C) (B := B) (hρ 1)
  have hiff : ∀ z, z ∈ augP C B (ρ 1) ↔
      ∃ a ∈ B.P, ∃ u ∈ C.pool (ρ 1), ∃ w ∈ C.tails (ρ 1),
        z = ZFSet.pair (ZFSet.pair a u) w := fun z ↦ by
    simp only [augP, ZFSet.mem_prod]
    constructor
    · rintro ⟨x, ⟨a, ha, u, hu, rfl⟩, w, hw, rfl⟩; exact ⟨a, ha, u, hu, w, hw, rfl⟩
    · rintro ⟨a, ha, u, hu, w, hw, rfl⟩
      exact ⟨ZFSet.pair a u, ⟨a, ha, u, hu, rfl⟩, w, hw, rfl⟩
  change _ ↔ ρ 0 = augP C B (ρ 1)
  rw [internal_ext (hρ 0) hm]
  exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (hiff z).symm

/-- Definability of `augForces` inside `M.carrier`. -/
theorem def_augForces (hf : f ∈ M.carrier) :
    Def4 M.carrier (augForces C B f) := by
  unfold augForces
  bookdef [def_augP C B, fun i hi ↦ augP_mem (C := C) (B := B) hi, def_augLe hf, def_at]

/-- Pure-truth matching predicate from cut `j` to cut `i` for `PairIter`. -/
def canMatch (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f i j E p t : ZFSet.{u}) : Prop :=
  ∃ b ∈ B.P, ∃ u ∈ C.pool i, ∃ w ∈ C.tails i, p = ZFSet.pair (ZFSet.pair b u) w ∧
  ∃ a ∈ B.P, ∃ v ∈ C.pool j, ∃ w' ∈ C.tails j,
    augForces C B f j E (ZFSet.pair (ZFSet.pair a v) w') t ∧
    augLe C B f i (ZFSet.pair (ZFSet.pair b u) w) (ZFSet.pair (ZFSet.pair a (restrict v i)) w) ∧
    w' ⊆ w ∧ restrict (guide v C.indices) (j \ i) ⊆ w

/-- Uniform definability of `canMatch`. -/
theorem def_canMatch (hf : f ∈ M.carrier) : Def5 M.carrier (canMatch C B f) := by
  unfold canMatch
  have _ := B.P_mem
  bookdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal,
    def_augForces hf, def_augLe hf,
    guideOn_def C.indices_mem, guideOn_internal C.indices_mem,
    diff_def (V := M.carrier), diff_internal (V := M.carrier)]

/-- Project an open relation from cut `j` to cut `i` by pure truth. -/
def rho (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    (f i j T E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (canMatch C B f i j E) (augP C B i) T

/-- `rho` belongs to `M.carrier`. -/
theorem rho_mem (hf : f ∈ M.carrier) (hi : i ∈ M.carrier) (hj : j ∈ M.carrier)
    (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    rho C B f i j T E ∈ M.carrier := by
  refine pairSep_mem ?_ (augP_mem hi) hT
  bookdef [def_canMatch hf]

/-- Membership in `PairIter.rho`. -/
theorem at_rho (I : PairIter C B f i) (J : PairIter C B f j)
    (hp : ZFSet.pair u w ∈ I.augmented.P) (ht : t ∈ T) :
    At (rho C B f i j T E) (ZFSet.pair u w) t ↔
      ∃ a ∈ B.P, ∃ v ∈ C.pool j, ∃ w' ∈ (C.sys.tail J.mem).P,
        CaptureEvents.Forces J.augmented E (ZFSet.pair (ZFSet.pair a v) w') t ∧
        I.poset.Le u (ZFSet.pair a (restrict v i)) ∧
        w' ⊆ w ∧ restrict (guide v C.indices) (j \ i) ⊆ w := by
  rw [At, rho, Filling.pair_mem_pairSep,
    and_iff_right (show ZFSet.pair u w ∈ augP C B i from hp), and_iff_right ht]
  obtain ⟨hu, hw⟩ := ZFSet.pair_mem_prod.mp hp
  obtain ⟨b, hb, u₀, hu₀, rfl⟩ := ZFSet.mem_prod.mp hu
  constructor
  · rintro ⟨b', -, u', -, w', -, he, a, ha, v, hv, w₁, hw₁, hf, hle, hsub, hgd⟩
    obtain ⟨hbu, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbu
    exact ⟨a, ha, v, hv, w₁, hw₁, J.augForces_iff.mp hf,
      (prodPoset_le_iff.mp (I.augLe_iff.mp hle)).1, hsub, hgd⟩
  · rintro ⟨a, ha, v, hv, w₁, hw₁, hf, hle, hsub, hgd⟩
    exact ⟨b, hb, u₀, hu₀, w, hw, rfl, a, ha, v, hv, w₁, hw₁, J.augForces_iff.mpr hf,
      I.augLe_iff.mpr (prodPoset_le_iff.mpr ⟨hle, (C.sys.tail I.mem).le_refl w hw⟩), hsub, hgd⟩

/-- `rho` is an open code for `I.augmented`. -/
theorem rho_code (I : PairIter C B f i) (J : PairIter C B f j)
    (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code I.augmented T (rho C B f i j T E) := by
  refine ⟨rho_mem I.book I.mem J.mem hT hE, Filling.pairSep_subset, ?_⟩
  intro p q t h ha
  have ht := (Filling.pair_mem_pairSep.mp ha).2.1
  obtain ⟨u, -, w, -, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
  obtain ⟨u', _, w', _, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
  obtain ⟨a, ha, v, hv, w₁, hw₁, hf, hle, hsub, hgd⟩ := (I.at_rho J h.mem_right ht).mp ha
  obtain ⟨hlu, hlw⟩ := prodPoset_le_iff.mp h
  have hsub' : w₁ ⊆ w' := hsub.trans (System.le_iff.mp hlw).2.2
  have hgd' : restrict (guide v C.indices) (j \ i) ⊆ w' := hgd.trans (System.le_iff.mp hlw).2.2
  exact (I.at_rho J h.mem_left ht).mpr
    ⟨a, ha, v, hv, w₁, hw₁, hf, hlu.trans hle, hsub', hgd'⟩

/-! ### 3. Deciding antichains and pure answers -/

/-- A maximal antichain in `I.augmented` deciding one column of `E`. -/
structure Decision (I : PairIter C B f i) (E t A : ZFSet.{u}) : Prop where
  /-- The antichain belongs to `M.carrier`. -/
  mem : A ∈ M.carrier
  /-- Maximality in `I.augmented`. -/
  max : I.augmented.IsMaxAntichain A
  /-- Every member either satisfies or refutes `E` at `t`. -/
  verdict : ∀ p ∈ A, At E p t ∨ Refutes I.augmented E p t

/-- Every internal relation admits a deciding antichain in `I.augmented`. -/
theorem decision (I : PairIter C B f i) (he : E ∈ M.carrier) (ht : t ∈ M.carrier) :
    ∃ A, I.Decision E t A := by
  let D p := At E p t ∨ Refutes I.augmented E p t
  have hd : Definable1 M.carrier D := by unfold D; zfdef [def_at, def_refutes I.augmented]
  obtain ⟨A, ha, hs, hm⟩ := exists_max_antichain_in_subset I.augmented
    (sep_mem_of_definable hd I.augmented.P_mem) ZFSet.sep_subset
  obtain ⟨hA, hant⟩ := (mem_antichainsIn I.augmented).mp ha
  refine ⟨A, hA, ⟨hant, ?_⟩, fun _ hp ↦ (ZFSet.mem_sep.mp (hs hp)).2⟩
  intro p hp
  by_cases h : Refutes I.augmented E p t
  · obtain ⟨q, hq, hqp⟩ := hm p (ZFSet.mem_sep.mpr ⟨hp, .inr h⟩)
    exact ⟨q, hq, hqp⟩
  · unfold Refutes at h
    push Not at h
    obtain ⟨r, hr, hrp, hat⟩ := h
    obtain ⟨q, hq, z, hz, hzr, hzq⟩ := hm r (ZFSet.mem_sep.mpr ⟨hr, .inl hat⟩)
    exact ⟨q, hq, z, hz, hzr.trans hrp, hzq⟩

/-- An event is seen by the prefix generic along the fixed tail pattern `s`. -/
def Seen (I : PairIter C B f i) (s E : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) : Prop :=
  ∃ u ∈ G, ∃ w ∈ (C.sys.tail I.mem).P, w ⊆ s ∧
    CaptureEvents.Forces I.augmented E (ZFSet.pair u w) t

/-- A condition supports an event along `s`. -/
def Supported (I : PairIter C B f i) (s E u t : ZFSet.{u}) : Prop :=
  ∃ w ∈ (C.sys.tail I.mem).P, w ⊆ s ∧ CaptureEvents.Forces I.augmented E (ZFSet.pair u w) t

/-- Pure truth of `E` along `s` at cut `i`. -/
def Witness (J : PairIter C B f j) (i : ZFSet.{u}) (G : Set ZFSet.{u})
    (s E t : ZFSet.{u}) : Prop :=
  ∃ a ∈ B.P, ∃ u ∈ C.pool j, ZFSet.pair a (restrict u i) ∈ G ∧
    CaptureIteration.Plan.Matches i j s u C.indices ∧
    ∃ w ∈ (C.sys.tail J.mem).P, w ⊆ s ∧
      CaptureEvents.Forces J.augmented E (ZFSet.pair (ZFSet.pair a u) w) t

/-- Pure answers for a segment from cut `i` to cut `j`. -/
def Answers (I : PairIter C B f i) (K : PairIter C B f j) : Prop :=
  ∀ ⦃s⦄, C.Pattern i s → ∀ ⦃G⦄, IsGeneric I.poset G →
    ∀ ⦃T E t⦄, T ∈ M.carrier → t ∈ T → Code K.augmented T E →
      K.Witness i G s E t ∨ K.Witness i G s (opposite K.augmented T E) t

/-- Under `I.Safe`, one condition `y ∈ H` below a tail pattern `s` spans the
tail coordinates of any deciding antichain `A` of `I.augmented`. -/
theorem Safe.spans {I : PairIter C B f i} (hSafe : I.Safe) (hs : C.Pattern i s)
    (D : I.Decision E t A) :
    ∃ y ∈ (C.sys.tail I.mem).P, y ⊆ s ∧ Spans (ran A) y := by
  have hH := hs.generic rfl I.mem
  let W := M.extend (C.sys.tail I.mem) hH
  have hfix : FixedCounts M.carrier W.carrier := by
    obtain ⟨N, hc, -, -, htN⟩ := hSafe.prepared
    exact ⟨subset_genericExtension _ hH.one_mem,
      fun _ hG' ↦ (CaptureWide.fixed_middle hc (htN _ hH)
        (subset_genericExtension _ hH.one_mem)).old _ hG'⟩
  have hccc : HasCCC W.carrier (I.poset.lift hfix.sub) := hSafe.stays hH
  let s' := System.total hH
  have hs'W : s' ∈ W.carrier := System.total_mem hH
  let Bset := ZFSet.sep (fun z ↦ ∃ u ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
    z = ZFSet.pair u w ∧ w ⊆ s') A
  have hBset_m : Bset ∈ W.carrier := by
    have _ := hfix.sub I.poset.P_mem; have _ := hfix.sub (C.sys.tail I.mem).P_mem
    have _ := hfix.sub D.mem; have _ := hs'W
    exact sep_mem_of_definable (by zfdef) (hfix.sub D.mem)
  let Proj := ZFSet.sep (fun u ↦ ∃ w ∈ (C.sys.tail I.mem).P,
    ZFSet.pair u w ∈ Bset) I.poset.P
  have hProj_m : Proj ∈ W.carrier := by
    have _ := hfix.sub (C.sys.tail I.mem).P_mem; have _ := hBset_m
    exact sep_mem_of_definable (by zfdef) (hfix.sub I.poset.P_mem)
  have hProj_anti : (I.poset.lift hfix.sub).IsAntichain Proj := by
    refine ⟨ZFSet.sep_subset, fun u₁ hu₁ u₂ hu₂ hne ⟨u, hu, hu1, hu2⟩ ↦ ?_⟩
    obtain ⟨-, w₁, hw₁, hm₁⟩ := ZFSet.mem_sep.mp hu₁
    obtain ⟨-, w₂, hw₂, hm₂⟩ := ZFSet.mem_sep.mp hu₂
    obtain ⟨hm₁A, _, _, _, _, he₁, hws₁⟩ := ZFSet.mem_sep.mp hm₁
    obtain ⟨hm₂A, _, _, _, _, he₂, hws₂⟩ := ZFSet.mem_sep.mp hm₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨w, hw, hw1, hw2⟩ := tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
    have hcomp : I.augmented.Compat (ZFSet.pair u₁ w₁) (ZFSet.pair u₂ w₂) :=
      ⟨ZFSet.pair u w, ZFSet.pair_mem_prod.mpr ⟨hu, hw⟩,
        prodPoset_le_iff.mpr ⟨hu1, hw1⟩, prodPoset_le_iff.mpr ⟨hu2, hw2⟩⟩
    exact D.max.1.2 _ hm₁A _ hm₂A (fun h ↦ hne (ZFSet.pair_inj.mp h).1) hcomp
  have hProj_cnt : IsCountableIn W.carrier Proj := hccc Proj hProj_m hProj_anti
  let fproj := ZFSet.pairSep (fun z u ↦ ∃ w ∈ (C.sys.tail I.mem).P, z = ZFSet.pair u w) Bset Proj
  have hfp_m : fproj ∈ W.carrier := by
    have _ := hfix.sub (C.sys.tail I.mem).P_mem
    exact pairSep_mem (by zfdef) hBset_m hProj_m
  have hfp_inj : IsInjection Bset Proj fproj := by
    refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ u _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨_, u, hu, w, hw, rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ⟨u, Filling.pair_mem_pairSep.mpr
        ⟨hz, ZFSet.mem_sep.mpr ⟨hu, w, hw, hz⟩, w, hw, rfl⟩,
        fun u' hu' ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hu').2.2.choose_spec.2).1.symm⟩
    · obtain ⟨_, _, _, _, he₁⟩ := Filling.pair_mem_pairSep.mp h₁
      obtain ⟨_, _, _, _, he₂⟩ := Filling.pair_mem_pairSep.mp h₂
      obtain ⟨hA₁, u₁, hu₁, w₁, hw₁, he₁', hws₁⟩ := ZFSet.mem_sep.mp hz₁
      obtain ⟨hA₂, u₂, _, w₂, hw₂, he₂', hws₂⟩ := ZFSet.mem_sep.mp hz₂
      rw [he₁'] at he₁ hA₁ ⊢
      rw [he₂'] at he₂ hA₂ ⊢
      have heu₁ := (ZFSet.pair_inj.mp he₁).1
      have heu₂ := (ZFSet.pair_inj.mp he₂).1
      have heq12 : u₁ = u₂ := heu₁.trans heu₂.symm
      rw [← heq12] at hA₂ ⊢
      obtain ⟨w, hw, hw1, hw2⟩ := tail_compat_of_sub (System.total_function hH) hw₁ hw₂ hws₁ hws₂
      have hcomp : I.augmented.Compat (ZFSet.pair u₁ w₁) (ZFSet.pair u₁ w₂) :=
        ⟨ZFSet.pair u₁ w, ZFSet.pair_mem_prod.mpr ⟨hu₁, hw⟩,
          prodPoset_le_iff.mpr ⟨I.poset.le_refl u₁ hu₁, hw1⟩,
          prodPoset_le_iff.mpr ⟨I.poset.le_refl u₁ hu₁, hw2⟩⟩
      by_contra hne
      exact D.max.1.2 _ hA₁ _ hA₂ hne hcomp
  have hBset_cnt : IsCountableIn W.carrier Bset :=
    isCountableIn_of_hasInjectionIn hBset_m hProj_m ⟨fproj, hfp_m, hfp_inj⟩ hProj_cnt
  have hBM : Bset ∈ M.carrier := hfix.old A D.mem Bset hBset_m ZFSet.sep_subset hBset_cnt
  have hBcntM : IsCountableIn M.carrier Bset := hfix.down hBM hBset_cnt
  have hr : ran Bset ⊆ (C.sys.tail I.mem).P := fun _ h ↦
    (ZFSet.pair_mem_prod.mp (D.max.1.1 (ZFSet.sep_subset (mem_ran.mp h).choose_spec))).2
  have hcnt : IsCountableIn M.carrier (support (ran Bset)) :=
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (ran_mem hBM) (ran_countable hBM hBcntM)
      (fun _ h ↦ C.sys.countable (System.mem_poset.mp (hr h)).1)
  have hsub : support (ran Bset) ⊆ C.κ \ i := by
    intro k hk
    obtain ⟨_, hw, hk⟩ := mem_support.mp hk
    exact (System.mem_poset.mp (hr hw)).2 hk
  obtain ⟨q, hq, hq'⟩ := System.covers hH (support_mem (ran_mem hBM))
    (fun _ h ↦ (ZFSet.mem_sdiff.mp (hsub h)).1) hsub hcnt
  have _ := ran_mem hBM
  have _ := ran_mem D.mem
  have hd : Definable1 M.carrier fun t ↦ ∀ w ∈ ran A, w ⊆ t → w ∈ ran Bset := by zfdef
  obtain ⟨r, hr', hr''⟩ := eventually_below hH hd fun _ ht w hw h ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hw
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_mem_prod.mp (D.max.1.1 hp)
    exact mem_ran.mpr ⟨p, ZFSet.mem_sep.mpr
      ⟨hp, p, hp1, w, hp2, rfl, fun _ hx ↦ System.sub_total hH ht (h hx)⟩⟩
  obtain ⟨y, hy, hyq, hyr⟩ := hH.directed hq hr'
  refine ⟨_, hy.1, hy.2, fun w hw h ↦ ?_⟩
  have hw' := (ZFSet.pair_mem_prod.mp (D.max.1.1 (mem_ran.mp hw).choose_spec)).2
  obtain ⟨u, hu, huy, huw⟩ := (System.compat_iff (hH.subset hy) hw').mpr h
  have hB' := hr'' u hu (huy.trans hyr) w hw (System.le_iff.mp huw).2.2
  have hqy : q ⊆ y := (System.le_iff.mp hyq).2.2
  have hwq : (C.sys.tail I.mem).Le q w :=
    System.le_of_compat (hH.subset hq) hw' ⟨u, hu, huy.trans hyq, huw⟩
      (fun _ hk ↦ hq' (mem_support.mpr ⟨w, hB', hk⟩))
  exact fun _ h ↦ hqy ((System.le_iff.mp hwq).2.2 h)

/-- A prefix generic filter chooses exactly one side of a decision over a pattern. -/
theorem seen_opposite_of_not_seen (I : PairIter C B f i) (hSafe : I.Safe)
    (hG : IsGeneric I.poset G) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E) :
    I.Seen s (opposite I.augmented T E) G t ↔ ¬ I.Seen s E G t := by
  constructor
  · rintro ⟨p, hpG, w, hw, hws, hf⟩ ⟨q, hqG, v, hv, hvs, hg⟩
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
    obtain ⟨z, hz, hzw, hzv⟩ := tail_compat_of_sub hs.fn hw hv hws hvs
    have hpz : I.augmented.Le (ZFSet.pair r z) (ZFSet.pair p w) :=
      prodPoset_le_iff.mpr ⟨hrp, hzw⟩
    have hqz : I.augmented.Le (ZFSet.pair r z) (ZFSet.pair q v) :=
      prodPoset_le_iff.mpr ⟨hrq, hzv⟩
    obtain ⟨a, ha, har, hna⟩ := hf (ZFSet.pair r z)
      (ZFSet.pair_mem_prod.mpr ⟨hG.subset hrG, hz⟩) hpz
    obtain ⟨b, hb, hba, hbt⟩ := hg a ha (har.trans hqz)
    exact (at_opposite.mp hna).2.2 b hb hba hbt
  · intro hn
    obtain ⟨A, D⟩ := I.decision hE.mem (TransitiveModel.trans hT ht)
    obtain ⟨y, hy, hys, hd⟩ := hSafe.spans hs D
    have hpred : ∀ q ∈ I.poset.P, ∃ r ∈ I.poset.P, I.poset.Le r q ∧
        ∃ u ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
          ZFSet.pair u w ∈ A ∧ w ⊆ y ∧ I.poset.Le r u := by
      intro q hq
      obtain ⟨a, ha, b, hb, h1, h2⟩ := D.max.2 (ZFSet.pair q y) (ZFSet.pair_mem_prod.mpr ⟨hq, hy⟩)
      obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 ha)
      obtain ⟨r, hr, v, hv, rfl⟩ := ZFSet.mem_prod.mp hb
      obtain ⟨hrq, hvy⟩ := prodPoset_le_iff.mp h1
      obtain ⟨hru, hvw⟩ := prodPoset_le_iff.mp h2
      have hwy : w ⊆ y :=
        hd w (mem_ran.mpr ⟨u, ha⟩) ((System.compat_iff hy hw).mp ⟨v, hv, hvy, hvw⟩)
      exact ⟨r, hr, hrq, u, hu, w, hw, ha, hwy, hru⟩
    have hDm : ZFSet.sep (fun q ↦ ∃ u ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
        ZFSet.pair u w ∈ A ∧ w ⊆ y ∧ I.poset.Le q u) I.poset.P ∈ M.carrier := by
      have _ := I.poset.P_mem; have _ := (C.sys.tail I.mem).P_mem
      have _ := D.mem; have _ := TransitiveModel.trans (C.sys.tail I.mem).P_mem hy
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset]) I.poset.P_mem
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDm fun r hr ↦ by
      obtain ⟨r', hr', hr'r, h⟩ := hpred r hr
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', h⟩, hr'r⟩
    obtain ⟨u, hu, w, hw, haw, hwy, hqu⟩ := (ZFSet.mem_sep.mp hqD).2
    have huG := hG.upward hqG hu hqu
    have hws : w ⊆ s := hwy.trans hys
    rcases D.verdict _ haw with h | h
    · exact (hn ⟨u, huG, w, hw, hws, hE.forces h⟩).elim
    · exact ⟨u, huG, w, hw, hws, (opposite_code _ hT hE.mem).forces
        (at_opposite.mpr ⟨D.max.1.1 haw, ht, h⟩)⟩

/-- A segment of zero length gives pure answers whenever `I.Safe` holds. -/
theorem answers_self (I : PairIter C B f i) (hSafe : I.Safe) : Answers I I := by
  intro s hs G hG T E t hT ht hE
  have hiff : ∀ F, Code I.augmented T F → (I.Witness i G s F t ↔ I.Seen s F G t) := by
    intro F _
    constructor
    · rintro ⟨a, ha, u, hu, hres, -, w, hw, hws, hf⟩
      rw [(mem_pool.mp hu).cut_eq (fun _ x ↦ x)] at hres
      exact ⟨ZFSet.pair a u, hres, w, hw, hws, hf⟩
    · rintro ⟨p, hpG, w, hw, hws, hf⟩
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hpG)
      refine ⟨a, ha, u, hu, ?_, matches_refl, w, hw, hws, hf⟩
      rwa [(mem_pool.mp hu).cut_eq (fun _ x ↦ x)]
  rw [hiff E hE, hiff (opposite I.augmented T E) (opposite_code I.augmented hT hE.mem),
      I.seen_opposite_of_not_seen hSafe hG hs hT ht hE]
  exact Classical.em _

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
