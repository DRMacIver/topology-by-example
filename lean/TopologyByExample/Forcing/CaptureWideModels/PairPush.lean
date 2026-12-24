/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerPlanProj
public import TopologyByExample.Forcing.CaptureTheta.WideBorelRow

/-!
# Successor step extensions for `PairIter`

We mirror `CaptureTheta/WideIter.lean` and `CaptureTheta/WideBorelRow.lean`
for pattern-guided extra-vertex iterations `PairIter C B f j`:

1. `PairIter.pushLaw`: extend `I : PairIter C B f j` by one coordinate
   `j ∈ C.κ` using any row `y ∈ M.carrier` satisfying `PairLaw`.
2. `PairIter.zero`: empty `PairIter C B ∅ ∅` at cut `0`, whose `poset` is
   order-isomorphic to `B` via `a ↦ ZFSet.pair a ∅`.
3. `pairBorelTest`: forcing test `((a, u) ⊩_{I.poset} "μ(e) ⊆ μ(e')")` for
   both Laver-fan (`L`) and Borel-cone (`C_l ↾ B`) steps.
4. `PairIter.pushBorel`: extend `I : PairIter C B f j` by a `pairBorelTest`
   row given any `I.poset`-name `μ` closed under forced binary meets within
   each guide index.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {j k f y μ a u e e' : ZFSet.{u}}

/-! ### 1. Inserting a single row into a book -/

private theorem isFunction_insert_restrict_pp (I : PairIter C B f j) (y : ZFSet.{u}) :
    IsFunction (insert (ZFSet.pair j y) (restrict f j)) := by
  refine ⟨fun z hz ↦ ?_, fun x v₁ v₂ h₁ h₂ ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨j, y, rfl⟩
    · exact I.fn.1 z (mem_restrict.mp hz).1
  · rcases ZFSet.mem_insert_iff.mp h₁ with h₁ | h₁ <;>
    rcases ZFSet.mem_insert_iff.mp h₂ with h₂ | h₂
    · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
    · have hxj : x = j := (ZFSet.pair_inj.mp h₁).1
      exact (ZFSet.mem_irrefl j (hxj ▸ (pair_mem_restrict.mp h₂).2)).elim
    · have hxj : x = j := (ZFSet.pair_inj.mp h₂).1
      exact (ZFSet.mem_irrefl j (hxj ▸ (pair_mem_restrict.mp h₁).2)).elim
    · exact I.fn.2 x v₁ v₂ (mem_restrict.mp h₁).1 (mem_restrict.mp h₂).1

/-- Evaluating `insert (pair j y) (restrict f j)` below `j` agrees with `f`. -/
theorem apply_insert_restrict_lt_pp (I : PairIter C B f j) (hk : k ∈ j) :
    apply (insert (ZFSet.pair j y) (restrict f j)) k = apply f k :=
  apply_eq_of_mem (isFunction_insert_restrict_pp I y)
    (ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem I.fn (I.domain hk), hk⟩))

/-- Evaluating `insert (pair j y) (restrict f j)` at `j` yields `y`. -/
theorem apply_insert_restrict_self_pp (I : PairIter C B f j) :
    apply (insert (ZFSet.pair j y) (restrict f j)) j = y :=
  apply_eq_of_mem (isFunction_insert_restrict_pp I y) (ZFSet.mem_insert _ _)

/-- Helper: `PairExtends` agrees when two books agree below `j`. -/
theorem pairExtends_congr_lt {g : ZFSet.{u}} (h : ∀ l ∈ j, apply f l = apply g l)
    {v : ZFSet.{u}} (hv : C.Valid j v) :
    PairExtends f a u v ↔ PairExtends g a u v :=
  pairExtends_congr fun l hl ↦ h l (hv.bound hl)

/-- Helper: transport `PairLaw` when `apply f k` and earlier rows agree. -/
theorem PairLaw.congr {g : ZFSet.{u}} (L : PairLaw C B f k)
    (hk : apply f k = apply g k)
    (hlt : ∀ l ∈ k, apply f l = apply g l) :
    PairLaw C B g k where
  refl := fun _ _ _ ha hu he ↦ (pairTest_congr hk).mp (L.refl ha hu he)
  trans := fun _ _ _ _ _ ha hu he he' he'' h1 h2 ↦ (pairTest_congr hk).mp
    (L.trans ha hu he he' he'' ((pairTest_congr hk).mpr h1) ((pairTest_congr hk).mpr h2))
  mono := fun _ _ _ _ _ _ hab hu hv huv he he' h1 ↦ (pairTest_congr hk).mp
    (L.mono hab hu hv ((pairExtends_congr_lt hlt hv).mpr huv) he he' ((pairTest_congr hk).mpr h1))
  meet := fun n _ _ hn hξ hη ↦ by
    obtain ⟨ζ, hζ, h⟩ := L.meet hn hξ hη
    exact ⟨ζ, hζ, fun a ha u hu ↦
      ⟨(pairTest_congr hk).mp (h a ha u hu).1, (pairTest_congr hk).mp (h a ha u hu).2⟩⟩

namespace PairIter

/-- Extend a `PairIter C B f j` by one coordinate `j ∈ C.κ` using any row
`y ∈ M.carrier` satisfying `PairLaw` at `j`. -/
theorem pushLaw (I : PairIter C B f j) (hj : j ∈ C.κ) (hy : y ∈ M.carrier)
    (hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j) :
    PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) := by
  let f' := insert (ZFSet.pair j y) (restrict f j)
  refine ⟨insert_mem I.mem I.mem,
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
      ⟨fun x hx z hz ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact ZFSet.mem_insert_of_mem _ hz
        · exact ZFSet.mem_insert_of_mem _ (I.ord.isTransitive x hx hz),
       fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact I.ord
        · exact I.ord.mem hx⟩,
    fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hj) (fun h ↦ I.sub h),
    insert_mem (pair_mem I.mem hy) (restrict_mem I.book I.mem),
    isFunction_insert_restrict_pp I y,
    fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
      (fun h ↦ h ▸ mem_dom.mpr ⟨y, ZFSet.mem_insert _ _⟩)
      (fun h ↦ mem_dom.mpr ⟨apply f x,
        ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem I.fn (I.domain h), h⟩)⟩),
    fun l hl ↦ (ZFSet.mem_insert_iff.mp hl).elim
      (fun h ↦ h ▸ hlaw)
      (fun h ↦ (I.laws l h).congr (apply_insert_restrict_lt_pp I h).symm
        fun r hr ↦ (apply_insert_restrict_lt_pp I (I.ord.isTransitive l h hr)).symm)⟩

/-- Base `PairIter C B ∅ ∅` at cut `0`. -/
theorem zero (C : Plan M.carrier true) (B : ForcingPoset M.carrier) :
    PairIter C B ∅ ∅ :=
  ⟨empty_mem M.carrier, ZFSet.isOrdinal_empty, ZFSet.empty_subset _, empty_mem M.carrier,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Ordering of `PairIter.zero` coincides with `B.Le`. -/
theorem zero_le_iff (C : Plan M.carrier true) (B : ForcingPoset M.carrier)
    {a b : ZFSet.{u}} :
    (zero C B).poset.Le (ZFSet.pair a ∅) (ZFSet.pair b ∅) ↔ B.Le a b := by
  rw [le_iff]
  constructor
  · rintro ⟨_, _, _, _, hle, _⟩; exact hle
  · intro hle
    refine ⟨hle.mem_left, mem_pool.mpr (C.empty_valid ∅), hle.mem_right,
      mem_pool.mpr (C.empty_valid ∅), hle,
      (zero C B).extends_of_subset hle.mem_left (C.empty_valid ∅) (C.empty_valid ∅) fun _ h ↦ h⟩

end PairIter

/-! ### 2. Entry-inclusion rows (`L` fan and `C_l ↾ B` Borel steps) for `PairIter` -/

/-- Entry-inclusion comparison test relative to a base condition `a` and prefix `u`. -/
def pairBorelTest (I : PairIter C B f j) (μ a u e e' : ZFSet.{u}) : Prop :=
  borelTest I.poset μ (ZFSet.pair a u) e e'

/-- Definability of `pairBorelTest` as a 4-ary relation `(a, u, e, e')`. -/
theorem pairBorelTest_def (I : PairIter C B f j) {μ : ZFSet.{u}} (hμ : Name I.poset μ) :
    Definable3 M.carrier fun p e e' ↦
      ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ pairBorelTest I μ a u e e' := by
  have _ := B.P_mem
  have _ := C.pool_mem I.mem
  have hd := borelTest_def I.poset hμ
  exact (by zfdef [hd] : Definable3 M.carrier fun p e e' ↦
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ borelTest I.poset μ p e e').of_iff
    fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun hp ↦ by rw [hp]; exact Iff.rfl

/-- Extend `I : PairIter C B f j` by an entry-inclusion coordinate (`L` fan or
`C_l ↾ B` Borel step) given an `I.poset`-name `μ` closed under forced binary
meets within each guide index. -/
theorem PairIter.pushBorel (I : PairIter C B f j) (hj : j ∈ C.κ)
    {μ : ZFSet.{u}} (hμ : Name I.poset μ)
    (hmeet : ∀ n ∈ C.indices, ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∃ ζ ∈ aleph1In M.carrier, ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        pairBorelTest I μ a u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
        pairBorelTest I μ a u (ZFSet.pair n ζ) (ZFSet.pair n η)) :
    ∃ y ∈ M.carrier,
      PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      ∀ a ∈ B.P, ∀ u ∈ C.pool j,
        ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          pairBorelTest I μ a u e e' := by
  have hd := pairBorelTest_def I hμ
  have hP := I.poset.P_mem
  have hE := entries_mem (V := M.carrier) true
  have hEE := prod_mem hE hE
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, p = ZFSet.pair a u ∧ pairBorelTest I μ a u e e')
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) (prod_mem hP hEE)
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔ pairBorelTest I μ a u e e') := by
    intro a u e e' ha hu he he'
    simp only [y, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, a₁, _, u₁, _, hpu, ht⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpu
      exact ht
    · intro ht
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl,
        a, ha, u, hu, rfl, ht⟩
  have hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, fun _ _ _ _ hx ↦ hx⟩
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      exact ⟨h1.1, fun G hG hGmem x hx ↦ h2.2 G hG hGmem (h1.2 G hG hGmem hx)⟩
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l ∈ j, apply f l = apply (insert (ZFSet.pair j y) (restrict f j)) l :=
        fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩,
        fun G hG hGmem ↦ h1.2 G hG (hG.upward hGmem h1.1 hle)⟩
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, h⟩ := hmeet n hn ξ hξ η hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe : ZFSet.pair n ξ ∈ entries M.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe : ZFSet.pair n η ∈ entries M.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe : ZFSet.pair n ζ ∈ entries M.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact h a ha u hu
  refine ⟨y, hy_mem, I.pushLaw hj hy_mem hlaw, fun a ha u hu e he e' he' ↦ ?_⟩
  rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

end TopologyByExample.Forcing.CaptureWideModels
