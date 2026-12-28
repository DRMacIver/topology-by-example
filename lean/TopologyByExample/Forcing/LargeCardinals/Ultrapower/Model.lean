/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Los
public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.WellFounded

/-!
# The transitive ultrapower and its embedding

The Mostowski collapse of the ultrapower of `M` is a transitive model of ZFC contained in `M`, and
countable if `M` is. The classes of the constant functions give an elementary embedding of `M` into
it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Mostowski collapse of the ultrapower -/

/-- Set-likeness of `(UltQuot, ultMem)`: the `∈_U`-predecessors of any `q` form a `Small.{u}`
type (they inject into the `M`-set `funsIn M P (insert ∅ (⋃₀ (ran q.out.val)))`). -/
instance small_ultMem_pred {κ lam U : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (q : UltQuot M hκM hlamM hU) :
    Small.{u} { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } := by
  let g := Quotient.out q
  let B := insert (∅ : ZFSet.{u}) (ZFSet.sUnion (ran g.val))
  have hBM : B ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.sUnion_mem (ran_mem g.property.1))
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  let F := TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) B
  have hExists : ∀ z : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q },
      ∃ h' : F, Quotient.mk (ultSetoid M hκM hlamM hU)
        ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2⟩ = z.val := by
    intro ⟨z, hz⟩
    have hqEq : Quotient.mk (ultSetoid M hκM hlamM hU) g = q := Quotient.out_eq q
    rw [← hqEq] at hz
    induction z using Quotient.inductionOn with
    | _ h =>
      have hAU : ultMemSet M κ lam h.val g.val ∈ U := hz
      have hInB : ∀ x ∈ ultMemSet M κ lam h.val g.val, apply h.val x ∈ B := fun x hx => by
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hx).1
        have hmem : apply h.val x ∈ apply g.val x := (ZFSet.mem_sep.mp hx).2
        have hgp := pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP)
        exact ZFSet.mem_insert_of_mem ∅
          (ZFSet.mem_sUnion.mpr ⟨apply g.val x, mem_ran.mpr ⟨x, hgp⟩, hmem⟩)
      obtain ⟨h', hh'F, hh'Eq⟩ := exists_funsIn_equiv_of_mem_range hκM hlamM hU hBM
        (ZFSet.mem_insert _ _) h hAU hInB
      exact ⟨⟨h'.val, hh'F⟩, Quotient.sound hh'Eq⟩
  let emb : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } → F :=
    fun z => Classical.choose (hExists z)
  refine small_of_injective (f := emb) fun z₁ z₂ heq => Subtype.ext ?_
  have h1 := Classical.choose_spec (hExists z₁)
  have h2 := Classical.choose_spec (hExists z₂)
  rw [← h1, ← h2]
  exact congrArg (fun h' : F => Quotient.mk (ultSetoid M hκM hlamM hU)
    ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).1,
      isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2,
      dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hBM).mp h'.property).2⟩) heq

/-- The Mostowski collapse `ultCollapse : UltQuot → ZFSet.{u}` of the ultrapower. -/
def ultCollapse {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    UltQuot M hκM hlamM hU → ZFSet.{u} :=
  (wf_ultMem hκM hWκ hlamM hU).fix fun q ih =>
    ZFSet.range (fun z : { z : UltQuot M hκM hlamM hU // ultMem hκM hlamM hU z q } =>
      ih z.val z.property)

theorem mem_ultCollapse {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {q : UltQuot M hκM hlamM hU} {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU q ↔
      ∃ z : UltQuot M hκM hlamM hU, ultMem hκM hlamM hU z q ∧
        ultCollapse hκM hWκ hlamM hU z = w := by
  unfold ultCollapse
  rw [WellFounded.fix_eq, ZFSet.mem_range]
  exact ⟨fun ⟨⟨z, hz⟩, h⟩ => ⟨z, hz, h⟩, fun ⟨z, hz, h⟩ => ⟨⟨z, hz⟩, h⟩⟩

theorem ultCollapse_injective {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    Function.Injective (ultCollapse hκM hWκ hlamM hU) := by
  intro q₁
  induction q₁ using (wf_ultMem hκM hWκ hlamM hU).induction with
  | h q₁ ih =>
    intro q₂ heq
    apply ext_ultMem hκM hlamM hU
    intro z
    constructor
    · intro hz₁
      have hmem : ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q₂ := by
        rw [← heq, mem_ultCollapse]; exact ⟨z, hz₁, rfl⟩
      obtain ⟨w, hw₂, hwz⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hmem
      exact (ih z hz₁ hwz.symm) ▸ hw₂
    · intro hz₂
      have hmem : ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q₁ := by
        rw [heq, mem_ultCollapse]; exact ⟨z, hz₂, rfl⟩
      obtain ⟨w, hw₁, hwz⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hmem
      exact (ih w hw₁ hwz) ▸ hw₁

theorem ultCollapse_mem_iff {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {z q : UltQuot M hκM hlamM hU} :
    ultCollapse hκM hWκ hlamM hU z ∈ ultCollapse hκM hWκ hlamM hU q ↔
      ultMem hκM hlamM hU z q := by
  rw [mem_ultCollapse]
  exact ⟨fun ⟨w, hw, heq⟩ => ultCollapse_injective hκM hWκ hlamM hU heq ▸ hw,
    fun hz => ⟨z, hz, rfl⟩⟩

/-- **Exact Agreement of `ultCollapse` with `IsUltCollapseApprox`**: for any transitive `V ∈ M`
with `∅ ∈ V` and any `π` satisfying `IsUltCollapseApprox P U (funsIn M P V) π`, we have
`ultCollapse ⟦g⟧ = apply π g` for every `g ∈ funsIn M P V`. -/
theorem ultCollapse_eq_apply_approx {κ lam U V π : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hVM : V ∈ M) (hVTrans : V.IsTransitive) (h0V : (∅ : ZFSet.{u}) ∈ V)
    (hπ : IsUltCollapseApprox (pKappaLambdaIn M κ lam) U
      (TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) π)
    (g : UltFun M κ lam)
    (hgD : g.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V) :
    ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) g) = apply π g.val := by
  let P := pKappaLambdaIn M κ lam
  let D := TransitiveModel.funsIn M P V
  have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
  have hWF := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).2
  suffices h : ∀ f : ZFSet.{u}, ∀ hfD : f ∈ D,
      ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU)
        ⟨f, ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2⟩) = apply π f by
    exact h g.val hgD
  intro f
  induction f using hWF.induction with
  | h f ih =>
    intro hfD
    have hfF := ((TransitiveModel.mem_funsIn hPM hVM).mp hfD).2
    ext w
    rw [mem_ultCollapse, hπ.2.2 f hfD w]
    constructor
    · rintro ⟨z, hz, rfl⟩
      induction z using Quotient.inductionOn with
      | _ h =>
        have hAU : ultMemSet M κ lam h.val f ∈ U := hz
        have hInV : ∀ x ∈ ultMemSet M κ lam h.val f, apply h.val x ∈ V := fun x hx =>
          hVTrans (apply f x) (apply_mem_codomain hfF (ZFSet.mem_sep.mp hx).1)
            (ZFSet.mem_sep.mp hx).2
        obtain ⟨h', hh'D, hh'Eq⟩ :=
          exists_funsIn_equiv_of_mem_range hκM hlamM hU hVM h0V h hAU hInV
        have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) h =
            Quotient.mk (ultSetoid M hκM hlamM hU)
              ⟨h'.val, ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).1,
                isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2,
                dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hh'D).2⟩ :=
          (Quotient.sound hh'Eq).symm
        rw [hQuotEq] at hz ⊢
        refine ⟨h'.val, hh'D, hz, ih h'.val (pair_mem_ultRelOn.mpr ⟨hh'D, hfD, hz⟩) hh'D⟩
    · rintro ⟨h, hhD, hMemU, rfl⟩
      let hf' : UltFun M κ lam :=
        ⟨h, ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).1,
          isFunction_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).2,
          dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hPM hVM).mp hhD).2⟩
      exact ⟨Quotient.mk (ultSetoid M hκM hlamM hU) hf', hMemU,
        ih h (pair_mem_ultRelOn.mpr ⟨hhD, hfD, hMemU⟩) hhD⟩

/-! ### The transitive ultrapower and the elementary embedding -/

/-- The transitive class `N_U = range (ultCollapse)` of the collapsed ultrapower. -/
def ultrapowerCarrier (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) : Set ZFSet.{u} :=
  Set.range (ultCollapse hκM hWκ hlamM hU)

open Classical in
/-- The canonical elementary embedding `j_U : M ≺ N_U` sending `x ∈ M` to the Mostowski collapse
of the constant function `c_x`. -/
def ultrapowerEmb (M : Set ZFSet.{u}) [TransitiveModel M] {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) (x : ZFSet.{u}) : ZFSet.{u} :=
  if hx : x ∈ M then
    ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hx))
  else ∅

theorem ultrapowerEmb_eq {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {x : ZFSet.{u}} (hx : x ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x =
      ultCollapse hκM hWκ hlamM hU
        (Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hx)) := by
  classical
  simp only [ultrapowerEmb, hx, ↓reduceDIte]

theorem ultrapowerEmb_mem_carrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {x : ZFSet.{u}} (hx : x ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  rw [ultrapowerEmb_eq hκM hWκ hlamM hU hx]
  exact ⟨_, rfl⟩

theorem isTransitiveClass_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    IsTransitiveClass (ultrapowerCarrier M hκM hWκ hlamM hU) := by
  rintro u v ⟨q, rfl⟩ hvu
  obtain ⟨z, _, rfl⟩ := (mem_ultCollapse hκM hWκ hlamM hU).mp hvu
  exact ⟨z, rfl⟩

/-- Every element of `N_U` belongs to `M` (`N_U ⊆ M`). -/
theorem ultrapowerCarrier_subset {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    ultrapowerCarrier M hκM hWκ hlamM hU ⊆ M := by
  rintro w ⟨q, rfl⟩
  induction q using Quotient.inductionOn with
  | _ g =>
    let α := insert (ran g.val).rank.toZFSet (ran g.val).rank.toZFSet
    have hαM : α ∈ M :=
      TransitiveModel.insert_mem (rank_toZFSet_mem (ran_mem g.property.1))
        (rank_toZFSet_mem (ran_mem g.property.1))
    have hαOrd : ZFSet.IsOrdinal α := ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _)
    let V := vStageIn M α
    have hVM : V ∈ M := vStageIn_mem hαM
    have h0V : (∅ : ZFSet.{u}) ∈ V := (mem_vStageIn_iff hαM hαOrd).mpr
      ⟨TransitiveModel.empty_mem M, by
        rw [ZFSet.rank_empty]
        have hpos : (∅ : ZFSet.{u}) ∈ α := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
          · exact h
          · exfalso
            have hmem : (ran g.val).rank.toZFSet ∈ α := ZFSet.mem_insert _ _
            rw [← h] at hmem; exact ZFSet.notMem_empty _ hmem
          · exact (ZFSet.notMem_empty _ h).elim
        exact ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem hpos⟩
    have hVTrans : V.IsTransitive := fun a ha b hba => by
      obtain ⟨haM, hark⟩ := (mem_vStageIn_iff hαM hαOrd).mp ha
      exact (mem_vStageIn_iff hαM hαOrd).mpr
        ⟨TransitiveModel.trans haM hba, (ZFSet.rank_lt_of_mem hba).trans hark⟩
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hgD : g.val ∈ TransitiveModel.funsIn M (pKappaLambdaIn M κ lam) V :=
      (TransitiveModel.mem_funsIn hPM hVM).mpr ⟨g.property.1,
        ⟨fun p hp => by
          obtain ⟨x, y, rfl⟩ := g.property.2.1.1 p hp
          have hxP : x ∈ pKappaLambdaIn M κ lam := by
            rw [← g.property.2.2]; exact mem_dom.mpr ⟨y, hp⟩
          have hyRan : y ∈ ran g.val := mem_ran.mpr ⟨x, hp⟩
          have hyrk : y.rank < α.rank := by
            have h1 : y.rank < (ran g.val).rank := ZFSet.rank_lt_of_mem hyRan
            have h2 : (ran g.val).rank < α.rank := by
              have := ZFSet.rank_lt_of_mem (ZFSet.mem_insert (ran g.val).rank.toZFSet
                (ran g.val).rank.toZFSet)
              rwa [Ordinal.rank_toZFSet] at this
            exact h1.trans h2
          exact ZFSet.pair_mem_prod.mpr ⟨hxP, (mem_vStageIn_iff hαM hαOrd).mpr
            ⟨TransitiveModel.trans (ran_mem g.property.1) hyRan, hyrk⟩⟩,
         fun x hxP => ⟨apply g.val x, pair_apply_mem g.property.2.1
           (by rw [g.property.2.2]; exact hxP),
           fun y hy => (apply_eq_of_mem g.property.2.1 hy).symm⟩⟩⟩
    obtain ⟨π, hπM, hπ⟩ := (exists_ultCollapseApprox_and_wf hκM hWκ hlamM hU hVM).1
    rw [ultCollapse_eq_apply_approx hκM hWκ hlamM hU hVM hVTrans h0V hπ g hgD]
    exact apply_mem hπM g.property.1

/-- Satisfaction in `N_U` agrees with `RealizeQ` via `ultCollapse`. -/
theorem realize_ultrapowerCarrier_iff_realizeQ {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltQuot M hκM hlamM hU) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ (ultCollapse hκM hWκ hlamM hU ∘ ρ) ↔
      RealizeQ hκM hlamM hU φ ρ := by
  induction φ generalizing ρ with
  | mem i j => exact ultCollapse_mem_iff hκM hWκ hlamM hU
  | eq i j => exact (ultCollapse_injective hκM hWκ hlamM hU).eq_iff
  | not φ ih => exact not_congr (ih ρ)
  | and φ ψ ih₁ ih₂ => exact and_congr (ih₁ ρ) (ih₂ ρ)
  | ex φ ih =>
    simp only [realize_ex, RealizeQ, ultrapowerCarrier, Set.mem_range]
    constructor
    · rintro ⟨_, ⟨q, rfl⟩, hq⟩
      refine ⟨q, ?_⟩
      have hcomp : envCons (ultCollapse hκM hWκ hlamM hU q) (ultCollapse hκM hWκ hlamM hU ∘ ρ) =
          ultCollapse hκM hWκ hlamM hU ∘ (fun | 0 => q | n + 1 => ρ n) := by
        funext i; cases i <;> rfl
      rw [hcomp] at hq
      exact (ih _).mp hq
    · rintro ⟨q, hq⟩
      refine ⟨ultCollapse hκM hWκ hlamM hU q, ⟨q, rfl⟩, ?_⟩
      have hcomp : envCons (ultCollapse hκM hWκ hlamM hU q) (ultCollapse hκM hWκ hlamM hU ∘ ρ) =
          ultCollapse hκM hWκ hlamM hU ∘ (fun | 0 => q | n + 1 => ρ n) := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih _).mpr hq

/-- **Full Łoś's Theorem for the collapsed ultrapower `N_U`**. -/
theorem realize_ultrapowerCarrier_iff_los {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → UltFun M κ lam) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
      (fun i => ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (ρ i))) ↔
      ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) ∈ U :=
  (realize_ultrapowerCarrier_iff_realizeQ hκM hWκ hlamM hU φ _).trans
    (los_theorem hκM hlamM hU φ ρ)

/-- **Elementarity of `j_U : M ≺ N_U`**: for every `ZFFormula` and assignment in `M`,
`Realize M φ ρ ↔ Realize N_U φ (j_U ∘ ρ)`. -/
theorem ultrapowerEmb_elementary {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔
      Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ
        (ultrapowerEmb M hκM hWκ hlamM hU ∘ ρ) := by
  let gρ : ℕ → UltFun M κ lam := fun i => constUltFun hκM hlamM (hρ i)
  have hcomp : ultrapowerEmb M hκM hWκ hlamM hU ∘ ρ =
      (fun i => ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i))) := by
    funext i; exact ultrapowerEmb_eq hκM hWκ hlamM hU (hρ i)
  rw [hcomp, realize_ultrapowerCarrier_iff_los]
  by_cases h : Realize M φ ρ
  · have hEq : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
        (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
      intro hxP
      refine (realize_congr fun i _ => ?_).mp h
      exact (apply_mkConstFunc hxP).symm
    rw [hEq]
    exact ⟨fun _ => hU.top_mem, fun _ => h⟩
  · have hEq : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
        (pKappaLambdaIn M κ lam) = ∅ := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
      intro hxP hreal
      apply h
      refine (realize_congr fun i _ => ?_).mp hreal
      exact apply_mkConstFunc hxP
    rw [hEq]
    exact ⟨fun hh => (h hh).elim, fun h0 => (hU.empty_notMem h0).elim⟩

/-- Transfer helper: if a formula holds in `M` for all assignments in `M`, then it holds in `N_U`
for all assignments in `N_U`. -/
private theorem ultrapower_transfer_all {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {φ : ZFFormula} (hM : ∀ σ : ℕ → ZFSet.{u}, (∀ i, σ i ∈ M) → Realize M φ σ)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ ultrapowerCarrier M hκM hWκ hlamM hU) :
    Realize (ultrapowerCarrier M hκM hWκ hlamM hU) φ ρ := by
  let gρ : ℕ → UltFun M κ lam := fun i => Quotient.out (Classical.choose (hρ i))
  have hEq : ρ = fun i =>
      ultCollapse hκM hWκ hlamM hU (Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i)) := by
    funext i
    have h1 := Classical.choose_spec (hρ i)
    have h2 : Quotient.mk (ultSetoid M hκM hlamM hU) (gρ i) = Classical.choose (hρ i) :=
      Quotient.out_eq _
    rw [h2, h1]
  rw [hEq, realize_ultrapowerCarrier_iff_los]
  have hTop : ZFSet.sep (fun x => Realize M φ (fun i => apply (gρ i).val x))
      (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
    ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
    intro hxP
    exact hM _ fun i => apply_mem (gρ i).property.1
      (TransitiveModel.trans (pKappaLambdaIn_mem hκM hlamM) hxP)
  rw [hTop]
  exact hU.top_mem

/-- The collapsed ultrapower `N_U` is a `TransitiveModel` of all of ZFC. -/
theorem transitiveModel_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    TransitiveModel (ultrapowerCarrier M hκM hWκ hlamM hU) := by
  set N := ultrapowerCarrier M hκM hWκ hlamM hU
  have hTrans : IsTransitiveClass N := isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU
  have hMT := TransitiveModel.trans (M := M)
  have hEmptyN : (∅ : ZFSet.{u}) ∈ N := by
    have h0 := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isEmpty 0))
      (fun _ _ => ⟨∅, TransitiveModel.empty_mem M,
        (realize_isEmpty hMT (TransitiveModel.empty_mem M)).mpr rfl⟩)
      (fun _ => ultrapowerEmb M hκM hWκ hlamM hU ∅)
      (fun _ => ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (TransitiveModel.empty_mem M))
    obtain ⟨e, heN, he0⟩ := h0
    rw [realize_isEmpty hTrans heN] at he0
    exact he0 ▸ heN
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmptyN⟩
      upair_mem := fun x y hx hy => by
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isUPair 1 2 0))
          (fun σ hσ => ⟨{σ 0, σ 1}, TransitiveModel.upair_mem (hσ 0) (hσ 1),
            (realize_isUPair hMT (TransitiveModel.upair_mem (hσ 0) (hσ 1))).mpr rfl⟩)
          (envCons x (envCons y (fun _ => ∅))) (fun i => by rcases i with _ | _ | i <;> assumption)
        obtain ⟨u, huN, hu⟩ := h
        rw [realize_isUPair hTrans huN] at hu
        simpa only using hu ▸ huN
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := sUnionF)
          (fun σ hσ => by
            refine ⟨ZFSet.sUnion (σ 0), TransitiveModel.sUnion_mem (hσ 0), ?_⟩
            rw [realize_and, realize_ball_of_transitive hMT (by simpa using hσ 0),
              realize_ball_of_transitive hMT (TransitiveModel.sUnion_mem (hσ 0))]
            refine ⟨fun w hw => ?_, fun z hz => ?_⟩
            · rw [realize_ball_of_transitive hMT (hMT (hσ 0) hw)]
              intro z hzw; exact ZFSet.mem_sUnion.mpr ⟨w, hw, hzw⟩
            · rw [realize_bex_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
              exact ZFSet.mem_sUnion.mp hz)
          (envCons x (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨u, huN, hu⟩ := h
        rw [realize_and, realize_ball_of_transitive hTrans (by simpa using hx),
          realize_ball_of_transitive hTrans huN] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z; rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans (by simpa using hx)] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huN
      omega_mem := by
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := .ex (isOmega 0))
          (fun _ _ => ⟨ZFSet.omega, TransitiveModel.omega_mem,
            (realize_isOmega_iff hMT TransitiveModel.omega_mem).mpr rfl⟩)
          (fun _ => ∅) (fun _ => hEmptyN)
        obtain ⟨w, hwN, hw⟩ := h
        rw [realize_isOmega_iff hTrans hwN] at hw
        exact hw ▸ hwN
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := powF)
          (fun σ hσ => by
            refine ⟨TransitiveModel.powersetIn M (σ 0),
              TransitiveModel.powersetIn_mem (hσ 0), ?_⟩
            rw [realize_all]; intro y hyM
            rw [realize_iff, realize_mem, realize_subset hMT hyM]
            simp only [envCons_zero, envCons_succ, TransitiveModel.mem_powersetIn (hσ 0),
              hyM, true_and])
          (envCons x (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨p, hpN, hp⟩ := h
        rw [realize_all] at hp
        refine ⟨p, hpN, fun y => ?_⟩
        constructor
        · intro hyp
          have hyN := hTrans hpN hyp
          have hy := hp y hyN
          rw [realize_iff, realize_mem, realize_subset hTrans hyN] at hy
          exact ⟨hyN, hy.mp hyp⟩
        · rintro ⟨hyN, hsub⟩
          have hy := hp y hyN
          rw [realize_iff, realize_mem, realize_subset hTrans hyN] at hy
          exact hy.mpr hsub
      separation := fun φ ρ hρ a ha => by
        let sepF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := sepF)
          (fun σ hσ => by
            obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ (fun i => σ (i + 1))
              (fun i => hσ (i + 1)) (σ 0) (hσ 0)
            refine ⟨b, hbM, ?_⟩
            rw [realize_all]; intro x hxM
            rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
            simp only [envCons_zero, envCons_succ]
            rw [hb x]
            refine and_congr_right fun _ => realize_congr fun i _ => ?_
            cases i <;> rfl)
          (envCons a ρ) (fun i => by cases i <;> [exact ha; exact hρ _])
        obtain ⟨b, hbN, hb⟩ := h
        rw [realize_all] at hb
        refine ⟨b, hbN, fun x => ?_⟩
        constructor
        · intro hxb
          have hxN := hTrans hbN hxb
          have hx := hb x hxN
          rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
          have hcongr : Realize N φ (envCons x (envCons b (envCons a ρ)) ∘
              fun | 0 => 0 | n + 1 => n + 3) ↔ Realize N φ (envCons x ρ) :=
            realize_congr fun i _ => by cases i <;> rfl
          rw [hcongr] at hx; exact hx.mp hxb
        · rintro ⟨hxa, hφx⟩
          have hxN := hTrans ha hxa
          have hx := hb x hxN
          rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
          have hcongr : Realize N φ (envCons x (envCons b (envCons a ρ)) ∘
              fun | 0 => 0 | n + 1 => n + 3) ↔ Realize N φ (envCons x ρ) :=
            realize_congr fun i _ => by cases i <;> rfl
          rw [hcongr] at hx; exact hx.mpr ⟨hxa, hφx⟩
      collection := fun φ ρ hρ a ha hex => by
        let antF : ZFFormula :=
          ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
        let consF : ZFFormula :=
          .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := antF.imp consF)
          (fun σ hσ => by
            rw [realize_imp]; intro hant
            rw [realize_ball_of_transitive hMT (hσ 0)] at hant
            have hex' : ∀ x ∈ σ 0, ∃ y ∈ M,
                Realize M φ (envCons x (envCons y (fun i => σ (i + 1)))) := fun x hx => by
              obtain ⟨y, hyM, hy⟩ := hant x hx
              rw [realize_reindex] at hy
              exact ⟨y, hyM, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hy⟩
            obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection φ (fun i => σ (i + 1))
              (fun i => hσ (i + 1)) (σ 0) (hσ 0) hex'
            refine ⟨b, hbM, ?_⟩
            rw [realize_ball_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
            intro x hx
            rw [realize_bex_of_transitive hMT (by simpa using hbM)]
            obtain ⟨y, hyb, hxy⟩ := hb x hx
            refine ⟨y, hyb, ?_⟩
            rw [realize_reindex]
            exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy)
          (envCons a ρ) (fun i => by cases i <;> [exact ha; exact hρ _])
        rw [realize_imp] at h
        have hNant : Realize N antF (envCons a ρ) := by
          rw [realize_ball_of_transitive hTrans ha]
          intro x hx
          obtain ⟨y, hyN, hxy⟩ := hex x hx
          refine ⟨y, hyN, ?_⟩
          rw [realize_reindex]
          exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
        obtain ⟨b, hbN, hb⟩ := h hNant
        rw [realize_ball_of_transitive hTrans (by simpa using ha)] at hb
        refine ⟨b, hbN, fun x hx => ?_⟩
        have hbx := hb x hx
        rw [realize_bex_of_transitive hTrans (by simpa using hbN)] at hbx
        obtain ⟨y, hyb, hxy⟩ := hbx
        rw [realize_reindex] at hxy
        exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩
      choice := fun a ha => by
        let choiceF : ZFFormula :=
          .ex (.and (isOrdinal 0)
            (.ex (.and (isFunc 1 2 0) (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
        have h := ultrapower_transfer_all hκM hWκ hlamM hU (φ := choiceF)
          (fun σ hσ => by
            obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := TransitiveModel.choice (hσ 0)
            refine ⟨α, hαM, (realize_isOrdinal hMT hαM).mpr hord, f, hfM,
              (realize_isFunc hMT (by simpa using hαM) (by simpa using hσ 0) hfM).mpr hfunc, ?_⟩
            rw [realize_ball_of_transitive hMT (by simpa only [envCons_succ] using hσ 0)]
            intro y hy
            rw [realize_bex_of_transitive hMT (by simpa using hαM)]
            obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
            refine ⟨ξ, hξα, ?_⟩
            rw [realize_bex_of_transitive hMT (by simpa using hfM)]
            exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair hMT (hMT hfM hξy)).mpr rfl⟩)
          (envCons a (fun _ => ∅)) (fun i => by cases i <;> assumption)
        obtain ⟨α, hαN, hord, f, hfN, hfunc, hsurj⟩ := h
        rw [realize_isOrdinal hTrans hαN] at hord
        rw [realize_isFunc hTrans (by simpa using hαN) (by simpa using ha) hfN] at hfunc
        rw [realize_ball_of_transitive hTrans (by simpa using ha)] at hsurj
        refine ⟨α, hαN, hord, f, hfN, hfunc, fun y hy => ?_⟩
        have hy' := hsurj y hy
        rw [realize_bex_of_transitive hTrans (by simpa using hαN)] at hy'
        obtain ⟨ξ, hξα, hξ'⟩ := hy'
        rw [realize_bex_of_transitive hTrans (by simpa using hfN)] at hξ'
        obtain ⟨p, hpf, hp⟩ := hξ'
        rw [realize_isPair hTrans (hTrans hfN hpf)] at hp
        simp only [envCons_zero, envCons_succ] at hp
        exact ⟨ξ, hξα, hp ▸ hpf⟩ }

/-- Bundled countable transitive model `N_U` obtained as the collapsed ultrapower of a `CTM`. -/
def ultrapowerCTM (M : CTM.{u}) {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) : CTM.{u} where
  carrier := ultrapowerCarrier M.carrier hκM hWκ hlamM hU
  model := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  countable := M.countable.mono (ultrapowerCarrier_subset hκM hWκ hlamM hU)

end TopologyByExample.Forcing
