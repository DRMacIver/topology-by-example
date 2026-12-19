/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlatBase

/-!
# Two open strips in the cyclic torus bundle

Represent a point in one chart by a time between minus one half and one half,
and in the other by a time between zero and one. On the overlap there are two
choices of sign in the first chart. The positive times agree with the times
in the second chart. At negative times a change of charts advances one unit
and cycles the fibre coordinates.

The homotopy equivalences follow the product calculation in SingularHomologyMayerVietoris.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFlat

open Set Topology Function

/-- Project a strip of width at most one. -/
def project (a b : ℝ) (z : Ioo a b × T) := q (z.1, z.2)

theorem project_open (a b : ℝ) (h : b ≤ a + 1) : IsOpenEmbedding (project a b) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨?_, ?_, ?_⟩
  · exact continuous_q.comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  · intro x y he
    have eq := strip_inj a (x₁ := (x.1.val, x.2)) (x₂ := (y.1.val, y.2))
      ⟨⟨x.1.property.1.le, x.1.property.2.trans_le h⟩, trivial⟩
      ⟨⟨y.1.property.1.le, y.1.property.2.trans_le h⟩, trivial⟩ he
    exact Prod.ext (Subtype.ext (Prod.mk.inj eq).1) (Prod.mk.inj eq).2
  · exact cover.isOpenQuotientMap.isOpenMap.comp
      (isOpen_Ioo.isOpenMap_subtypeVal.prodMap IsOpenMap.id)

/-- The first chart is centred at zero. -/
def U := range (project (-1/2) (1/2))

/-- The second chart is centred at one half. -/
def V := range (project 0 1)

theorem open_U : IsOpen U := (project_open _ _ (by norm_num)).isOpen_range

theorem open_V : IsOpen V := (project_open _ _ (by norm_num)).isOpen_range

theorem charts_cover : U ∪ V = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨⟨t, x⟩, ⟨⟨h, k⟩, -⟩, rfl⟩ := surj z
  rcases h.eq_or_lt with ht | ht
  · left
    change 0 = t at ht
    subst t
    exact ⟨(⟨0, by constructor <;> norm_num⟩, x), rfl⟩
  · exact Or.inr ⟨(⟨t, ht, k⟩, x), rfl⟩

/-- A preferred time scale on either part of the overlap. -/
abbrev J := ↥(Ioo (0 : ℝ) (1/2))

/-- Signed time, positive on the second piece. -/
def signed (z : J × Bool) : ℝ := if z.2 then z.1 else -z.1.val

theorem signed_mem (z : J × Bool) : signed z ∈ Ioo (-1/2 : ℝ) (1/2) := by
  rcases z with ⟨⟨t, ht, ht'⟩, b⟩
  cases b <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, mem_Ioo] <;>
    constructor <;> linarith

theorem signed_open : IsOpenEmbedding signed := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨?_, ?_, ?_⟩
  · apply continuous_prod_of_discrete_right.mpr
    rintro (_ | _)
    · exact continuous_subtypeVal.neg
    · exact continuous_subtypeVal
  · rintro ⟨⟨t, ht, ht'⟩, b⟩ ⟨⟨s, hs, hs'⟩, c⟩ he
    cases b <;> cases c <;> simp [signed] at he ⊢ <;> linarith
  · apply isOpenMap_prod_of_discrete_right.mpr
    rintro (_ | _)
    · exact (Homeomorph.neg ℝ).isOpenMap.comp isOpen_Ioo.isOpenMap_subtypeVal
    · exact isOpen_Ioo.isOpenMap_subtypeVal

/-- Parametrize the two components of the intersection in the first chart. -/
def sheets (z : J × Bool × T) := q (signed (z.1, z.2.1), z.2.2)

theorem sheets_open : IsOpenEmbedding sheets := by
  let f : J × Bool × T → E := Prod.map signed id ∘ (Homeomorph.prodAssoc J Bool T).symm
  have hf : IsOpenEmbedding f :=
    (signed_open.prodMap IsOpenEmbedding.id).comp
      (Homeomorph.prodAssoc J Bool T).symm.isOpenEmbedding
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_q.comp hf.continuous, ?_, cover.isOpenQuotientMap.isOpenMap.comp hf.isOpenMap⟩
  have h (x : J × Bool × T) : f x ∈ Ico (-1/2 : ℝ) (-1/2 + 1) ×ˢ (univ : Set T) := by
    have ht := signed_mem (x.1, x.2.1)
    refine ⟨⟨ht.1.le, ?_⟩, trivial⟩
    change signed (x.1, x.2.1) < -1 / 2 + 1
    linarith [ht.2]
  exact fun x y e ↦ hf.injective (strip_inj _ (h x) (h y) e)

theorem range_sheets : range sheets = U ∩ V := by
  ext z
  constructor
  · rintro ⟨⟨t, b, x⟩, rfl⟩
    refine ⟨⟨(⟨_, signed_mem (t, b)⟩, x), rfl⟩, ?_⟩
    cases b
    · refine ⟨(⟨1 + -t.val, ?_⟩, cycle x), turn _ _⟩
      constructor <;> linarith [t.property.1, t.property.2]
    · exact ⟨(⟨t, t.property.1, by linarith [t.property.2]⟩, x), rfl⟩
  · rintro ⟨⟨⟨⟨t, ht, ht'⟩, x⟩, rfl⟩, ⟨⟨v, y⟩, h⟩⟩
    change q (v, y) = q (t, x) at h
    rcases lt_trichotomy t 0 with hneg | rfl | hpos
    · refine ⟨(⟨-t, by constructor <;> linarith⟩, false, x), ?_⟩
      change q (- -t, x) = q (t, x)
      rw [neg_neg]
    · have he : (v.val, y) = ((0 : ℝ), x) :=
        inj ⟨⟨v.property.1.le, v.property.2⟩, trivial⟩ ⟨⟨le_rfl, zero_lt_one⟩, trivial⟩ h
      exact (ne_of_gt v.property.1 (congrArg Prod.fst he)).elim
    · exact ⟨(⟨t, hpos, ht'⟩, true, x), rfl⟩

/-- The parameter space of the two pieces is a product with an open interval. -/
def sheetChart : J × Bool × T ≃ₜ ↥(U ∩ V) :=
  sheets_open.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_sheets)

local instance narrow : ContractibleSpace J :=
  (convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr (by norm_num))

local instance leftInterval : ContractibleSpace (Ioo (-1/2 : ℝ) (1/2)) :=
  (convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr (by norm_num))

local instance rightInterval : ContractibleSpace (Ioo (0 : ℝ) 1) :=
  (convex_Ioo _ _).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)

/-- Retract the first chart to one copy of the fibre. -/
def leftEquiv : ContinuousMap.HomotopyEquiv U T :=
  (project_open _ _ (by norm_num)).isEmbedding.toHomeomorph.symm.toHomotopyEquiv.trans
    (prodContractibleSndHomotopyEquiv _ T)

/-- Retract the second chart to one copy of the fibre. -/
def rightEquiv : ContinuousMap.HomotopyEquiv V T :=
  (project_open _ _ (by norm_num)).isEmbedding.toHomeomorph.symm.toHomotopyEquiv.trans
    (prodContractibleSndHomotopyEquiv _ T)

/-- Insert one fibre into each component of the intersection. -/
def middleEquiv : ContinuousMap.HomotopyEquiv (Bool × T) ↥(U ∩ V) :=
  (prodContractibleSndHomotopyEquiv J (Bool × T)).symm.trans sheetChart.toHomotopyEquiv

/-- In the first chart neither fibre is permuted. -/
theorem left_middle (b : Bool) (x : T) :
    leftEquiv.toFun (mvInclUVToU U V (middleEquiv.toFun (b, x))) = x := by
  let t := ((prodContractibleSndHomotopyEquiv J (Bool × T)).invFun (b, x)).1
  let w : Ioo (-1/2 : ℝ) (1/2) × T := (⟨_, signed_mem (t, b)⟩, x)
  let e := (project_open (-1/2) (1/2) (by norm_num)).isEmbedding.toHomeomorph
  have h : mvInclUVToU U V (middleEquiv.toFun (b, x)) = e w := rfl
  rw [h]
  exact congrArg Prod.snd (e.symm_apply_apply w)

/-- At negative times the second chart cycles the fibre coordinates. -/
theorem right_middle (b : Bool) (x : T) :
    rightEquiv.toFun (mvInclUVToV U V (middleEquiv.toFun (b, x))) =
      if b then x else cycle x := by
  let t := ((prodContractibleSndHomotopyEquiv J (Bool × T)).invFun (b, x)).1
  let w : Ioo (0 : ℝ) 1 × T :=
    if b then (⟨t, t.property.1, by linarith [t.property.2]⟩, x)
    else (⟨1 + -t.val, by constructor <;> linarith [t.property.1, t.property.2]⟩, cycle x)
  let e := (project_open 0 1 (by norm_num)).isEmbedding.toHomeomorph
  have h : mvInclUVToV U V (middleEquiv.toFun (b, x)) = e w := by
    apply Subtype.ext
    cases b
    · exact (turn _ _).symm
    · rfl
  rw [h]
  have hr : rightEquiv.toFun (e w) = w.2 := congrArg Prod.snd (e.symm_apply_apply w)
  rw [hr]
  cases b <;> rfl

end TopologyByExample.CWFlat
