/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part11
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part13
public import VaughtConjecture.Knight.Part14

/-!
# `VaughtConjecture.Knight.Part15`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.MixedRows
section _Consolidated_001

/-! # The mixed rows over the actual context: consistency from the recodings

The reviewer's assignment (2026-09-15, V-C item 2): use the cross-grade recoding to assemble
the actual mixed rows and prove consistency, with one common inventory of values including the
newly assigned own values, no independently chosen codebook, and the threshold `N` arbitrary.

**The rows.**  On the cell inventory over the actual context, the rows are those prescribed by
both faces (`prescribedRows`: the context's rows on old cells, the request's rows on fresh
cells) with, at every remaining-index cell of grade `j`, **the recoding at grade `j` of the
full labelling** on its lower set (`recode j S ∘ fullLabel`; `mixedRows`).  The value set `S`
is the set of all label values of both faces; the own values introduce nothing new
(`fullLabel_eq_or`), so every label is keyed and one codebook serves all rows.

**Proved.**  The rows are coded (`mixedRows_isCoded`) and **consistent** (`mixedRows_isConsistent`,
Def. 2.5.12): the old rows and the fresh rows respect their lower sets by transport of the
context's and the request's consistency along the lower-set equivalences; a recoded row is
orderly, respects locality at every cell below it — at an old cell by the inherited locality
through the recoding (`coded_locality_recode`, the fixed-key coded locality and the Cap Lemma,
as in `Knight/ContextSourceRowRespect.lean`), at a fresh cell likewise from the request's
locality, at a lower remaining-index cell by the **cross-grade recoding transformation**
(`crossGrade_transformsTo_capped`) — and satisfies availability by the own values
(`fullLabel_availability`) and the monotonicity of the recoding on keyed labels.  The full
labelling **respects the rows** (`fullLabel_respects`): it keeps the context's and the
request's labels literally, decodes each recoded row (`recode_transformsTo`), and is available.

**Not proved.**  Bountifulness (Def. 2.5.14) of these rows — the field that would make them a
`SemScheme` — is not attempted here; it is the reviewer's item 3.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd
open CellScheme.restrictFace (pushGraded)

/-! ## The recoding at a grade, generically -/

section Recode

variable (l : ℕ) (S : Finset Ordinal.{0})

/-- The recoding of a label at grade `l` over the value set `S`: `⊤` as the cap code. -/
noncomputable def recode (x : ExtOrd) : ExtOrd := min (encT l S x) (ofOrd (capCode l S))

theorem recode_bot : recode l S ⊥ = ⊥ := by
  unfold recode
  rw [encT_bot]
  exact min_eq_left bot_le

theorem recode_top : recode l S ⊤ = ofOrd (capCode l S) := by
  unfold recode
  rw [encT_top]
  exact min_eq_right le_top

theorem recode_ofOrd (v : Ordinal.{0}) : recode l S (ofOrd v) = ofOrd (code l S v) := by
  unfold recode
  rw [encT_ofOrd, encOrdK_eq_code]
  exact min_eq_left (ofOrd_le_ofOrd.mpr (code_le_capCode l S v))

/-- The recoding is coded at its grade. -/
theorem recode_isCoded (x : ExtOrd) : IsCodedLabel l (recode l S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · rw [recode_bot]; exact Or.inl rfl
  · rw [recode_top]; exact capCode_isCoded l S
  · rw [recode_ofOrd]; exact code_isCoded l S v

/-- The recoding of a label self-visible at `a ≤ l` is self-visible at `a`. -/
theorem recode_selfVis {a : ℕ} {x : ExtOrd} (hx : SelfVis a x) (hal : a ≤ l) :
    SelfVis a (recode l S x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · rw [recode_bot]; exact selfVis_bot a
  · rw [recode_top]; exact (capCode_selfVis l S).mono hal
  · rw [recode_ofOrd]; exact code_selfVis l S (selfVis_ofOrd_iff.mp hx) hal

/-- The recoding is monotone on keyed labels. -/
theorem recode_le {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) (hxy : x ≤ y) :
    recode l S x ≤ recode l S y :=
  min_le_min (encT_le_keyed l S hx hy hxy) le_rfl

/-- The recoding preserves minima of keyed labels. -/
theorem recode_min_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) :
    recode l S (min x y) = min (recode l S x) (recode l S y) := by
  unfold recode
  rw [encT_min_keyed l S hx hy, min_min_min_comm, min_self]

/-- The recoding decodes to the label at every cell of grade `≤ l`, capped at any `ρ`
self-visible at `l`. -/
theorem recode_transformsTo {D : Type*} (grade : D → ℕ) (hgr : ∀ d, grade d ≤ l) (p : D → ExtOrd)
    (hp : ∀ d, p d = ⊥ ∨ p d = ⊤ ∨ ∃ v ∈ S, p d = ofOrd v) {ρ : ExtOrd} (hρ : SelfVis l ρ) :
    TransformsTo grade (fun d => recode l S (p d)) (fun d => min (p d) ρ) := by
  have h := transformsTo_of_shift l S ⊤ grade (extVisibilityReplace_top _ _) (fun _ _ => le_top)
    (fun d => recode l S (p d)) hρ
  convert h using 1
  funext d
  rw [ite_eq_left (hgr d)]
  congr 1
  rcases hp d with h | h | ⟨v, hv, h⟩ <;> rw [h]
  · rw [recode_bot, shift_bot]
  · rw [recode_top, shift_capCode]
  · rw [recode_ofOrd, shift_code l S ⊤ hv]

/-- **Inherited locality through the recoding**: a row local toward a labelling capped at a
cell `c` of grade `≤ l` is local toward the recoding at `l` of that labelling capped at the
recoding of `p c`, when the labels are keyed. -/
theorem coded_locality_recode {D : Type*} [Finite D] (grade : D → ℕ) (E p : D → ExtOrd) (c : D)
    (hmax : ∀ d, grade d ≤ grade c) (hordp : ∀ d, SelfVis (grade d) (p d))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) (hl : grade c ≤ l)
    (hS : ∀ d, Keyed l S (p d)) :
    TransformsTo grade E (fun d => min (recode l S (p d)) (recode l S (p c))) := by
  classical
  let _ : Fintype D := Fintype.ofFinite D
  have hc := coded_locality_S grade E p c hmax hordp hloc hl S
    (fun d => keyed_min l S (hS d) (hS c))
  have ht := hc.cap (fun d => (hmax d).trans hl) (capCode_selfVis l S)
  convert ht using 1
  funext d
  rw [← recode_min_keyed l S (hS d) (hS c)]
  rfl

end Recode

/-! ## The inventory over the actual context -/

section Inventory

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)
  (rowsX : Semantics X) (rowsY : Semantics Y) (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)

/-- **The common value set**: every ordinal label of either face. -/
noncomputable def faceVals : Finset Ordinal.{0} :=
  (Finset.univ.biUnion fun d : Cell X => ContextSourceRow.ordSet (labX d)) ∪
    (Finset.univ.biUnion fun c : Cell Y => ContextSourceRow.ordSet (labY c))

theorem mem_faceVals_X {d : Cell X} {v : Ordinal.{0}} (h : labX d = ofOrd v) :
    v ∈ faceVals labX labY :=
  Finset.mem_union_left _ (Finset.mem_biUnion.mpr ⟨d, Finset.mem_univ _, by
    rw [h]; exact Finset.mem_singleton_self v⟩)

theorem mem_faceVals_Y {c : Cell Y} {v : Ordinal.{0}} (h : labY c = ofOrd v) :
    v ∈ faceVals labX labY :=
  Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨c, Finset.mem_univ _, by
    rw [h]; exact Finset.mem_singleton_self v⟩)

/-- Labels in the value set, `⊥` or `⊤`. -/
def InVals (S : Finset Ordinal.{0}) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ x = ⊤ ∨ ∃ v ∈ S, x = ofOrd v

theorem InVals.keyed {S : Finset Ordinal.{0}} {x : ExtOrd} (h : InVals S x) (l : ℕ) :
    Keyed l S x := by
  rcases h with rfl | rfl | ⟨v, hv, rfl⟩
  · exact keyed_bot l S
  · exact keyed_top l S
  · exact keyed_of_mem l S hv

theorem inVals_labX (d : Cell X) : InVals (faceVals labX labY) (labX d) := by
  rcases ExtOrd.cases (labX d) with h | h | ⟨v, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr ⟨v, mem_faceVals_X labX labY h, h⟩)

theorem inVals_labY (c : Cell Y) : InVals (faceVals labX labY) (labY c) := by
  rcases ExtOrd.cases (labY c) with h | h | ⟨v, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr ⟨v, mem_faceVals_Y labX labY h, h⟩)

/-- The full labelling takes values in the common value set: the own values add nothing. -/
theorem inVals_fullLabel (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    InVals (faceVals labX labY) (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d) := by
  rcases fullLabel_eq_or (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d with h | ⟨i, h⟩ | ⟨c, h⟩
  · exact Or.inl h
  · rw [h]; exact inVals_labX labX labY i
  · rw [h]; exact inVals_labY labX labY c

/-! ### The rows -/

/-- **The row of a remaining-index cell**: the recoding at its grade of the full labelling. -/
noncomputable def mixedCtrl (b : OutsideIndex e Rp)
    (d : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))) : ExtOrd :=
  recode b.1.2 (faceVals labX labY) (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d.1)

variable (hX : ∀ d, SelfVis (X.grade d) (labX d)) (hY : ∀ c, SelfVis (Y.grade c) (labY c))

theorem grade_le_of_below_outside {b : OutsideIndex e Rp}
    (d : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))) :
    (requestInventory X Y e Rp hR hRA hRB).grade d.1 ≤ b.1.2 :=
  calc (requestInventory X Y e Rp hR hRA hRB).grade d.1
      = ((requestInventory X Y e Rp hR hRA hRB).cell d.1).2 := rfl
    _ ≤ ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)).2 := d.2.2
    _ = b.1.2 := congrArg Prod.snd (cell_outsideCell b)

include hX hY in
theorem mixedCtrl_orderly (b : OutsideIndex e Rp) :
    IsOrderly (fun d : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (mixedCtrl labX labY b) :=
  fun d => (recode_selfVis _ _ (fullLabel_selfVis labX labY hX hY d.1)
    (grade_le_of_below_outside d)).symm

/-- **The mixed rows**: both faces' rows, and the recoded full labelling at every remaining
index. -/
noncomputable def mixedRows : Semantics (requestInventory X Y e Rp hR hRA hRB) :=
  prescribedRows hvX hvY hroot rowsX rowsY (mixedCtrl labX labY) (mixedCtrl_orderly labX labY hX hY)

theorem mixedRows_outside (b : OutsideIndex e Rp) (d) :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX hY).E
        (outsideCell b) d =
      recode b.1.2 (faceVals labX labY)
        (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d.1) :=
  prescribedRows_outside hvX hvY hroot rowsX rowsY _ (b := b) d

theorem mixedRows_old (i : Cell X) (d' : X.below (X.cell i)) (h) :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX hY).E
      (Fin.castAdd _ i) ⟨Fin.castAdd _ d'.1, h⟩ = rowsX.E i d' :=
  prescribedRows_old hvX hvY hroot rowsX rowsY _ i d' h

theorem mixedRows_fresh (c : FreshReq Y) (d' : Y.below (Y.cell c.1)) (h) :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX hY).E
      (freshCell c) ⟨reqCell hvX hvY hroot d'.1, h⟩ = rowsY.E c.1 d' :=
  prescribedRows_fresh hvX hvY hroot rowsX rowsY _ c d' h

/-! ### Every cell is old, an identified request cell, or a remaining-index cell -/

variable (hfresh : ∀ c : Cell Y, Fin.last n ∈ Y.scope c)

theorem scope_reqCell (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (reqCell hvX hvY hroot c) =
      (Y.scope c).image (onePointProj e) :=
  congrArg Prod.fst (cell_reqCell hvX hvY hroot c)

theorem inv_cases (s : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    (∃ i : Cell X, s = Fin.castAdd _ i) ∨ (∃ c : Cell Y, s = reqCell hvX hvY hroot c) ∨
      ∃ b, s = outsideCell b := by
  rcases requestInventory_cases s with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · exact Or.inl ⟨i, rfl⟩
  · exact Or.inr (Or.inl ⟨c.1, by rw [reqCell_of_last hvX hvY hroot c.2]⟩)
  · exact Or.inr (Or.inr ⟨b, rfl⟩)

include hfresh in
theorem mixedRows_reqCell (c : Cell Y) (d' : Y.below (Y.cell c)) (h) :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX hY).E
      (reqCell hvX hvY hroot c) ⟨reqCell hvX hvY hroot d'.1, h⟩ = rowsY.E c d' := by
  have hg : GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot d'.1))
      ((requestInventory X Y e Rp hR hRA hRB).cell (freshCell ⟨c, hfresh c⟩)) := by
    rw [← reqCell_of_last hvX hvY hroot (hfresh c)]
    exact h
  rw [Semantics.E_congr _ (reqCell_of_last hvX hvY hroot (hfresh c)) (hd := hg) rfl]
  exact mixedRows_fresh (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY
    hX hY ⟨c, hfresh c⟩ d' _

/-! ### Consistency on a face, transported -/

/-- **Transport of a respecting section of a face** into the inventory along an embedding of
cells with lower-set equivalences. -/
theorem respectsBelow_of_face_section {ι₀ : Type*} [DecidableEq ι₀] {A₀ : Finset ι₀}
    {Z : CellScheme A₀} (rowsZ : Semantics Z)
    (sem : Semantics (requestInventory X Y e Rp hR hRA hRB))
    (emb : Cell Z → Cell (requestInventory X Y e Rp hR hRA hRB))
    (eqv : ∀ i, Z.below (Z.cell i) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (emb i)))
    (heqv : ∀ i d, (eqv i d).1 = emb d.1)
    (hgrade : ∀ i, (requestInventory X Y e Rp hR hRA hRB).grade (emb i) = Z.grade i)
    (hscope : ∀ i j, (requestInventory X Y e Rp hR hRA hRB).scope (emb i) ⊆
      (requestInventory X Y e Rp hR hRA hRB).scope (emb j) ↔ Z.scope i ⊆ Z.scope j)
    (hrows : ∀ i d, sem.E (emb i) (eqv i d) = rowsZ.E i d) (i : Cell Z)
    {q : Z.below (Z.cell i) → ExtOrd} (hq : RespectsSemanticsBelow rowsZ (Z.cell i) q) :
    RespectsSemanticsBelow sem ((requestInventory X Y e Rp hR hRA hRB).cell (emb i))
      (fun a => q ((eqv i).symm a)) :=
  RespectsSemanticsBelow.of_equiv (sem := rowsZ) (sem' := sem) (eqv i).symm
    (fun a => by
      obtain ⟨d, rfl⟩ := (eqv i).surjective a
      rw [Equiv.symm_apply_apply, heqv]
      exact hgrade d.1)
    (fun a b => by
      obtain ⟨d, rfl⟩ := (eqv i).surjective a
      obtain ⟨d', rfl⟩ := (eqv i).surjective b
      rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, heqv, heqv]
      exact hscope d.1 d'.1)
    (fun Sig d hd => by
      obtain ⟨Sig', rfl⟩ := (eqv i).surjective Sig
      have hS : (eqv i Sig').1 = emb Sig'.1 := heqv i Sig'
      have hd2 : GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell d.1)
          ((requestInventory X Y e Rp hR hRA hRB).cell (emb Sig'.1)) :=
        Eq.mp (congrArg (fun x => GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell d.1)
          ((requestInventory X Y e Rp hR hRA hRB).cell x)) hS) d.2
      obtain ⟨d', hd'⟩ := (eqv Sig'.1).surjective ⟨d.1, hd2⟩
      have hd1' : d.1 = (eqv Sig'.1 d').1 := (congrArg Subtype.val hd').symm
      have hd1 : d.1 = emb d'.1 := hd1'.trans (heqv Sig'.1 d')
      have hsub : (⟨d.1, d.2.trans (eqv i Sig').2⟩ :
          (requestInventory X Y e Rp hR hRA hRB).below
            ((requestInventory X Y e Rp hR hRA hRB).cell (emb i))) =
          eqv i ⟨d'.1, d'.2.trans Sig'.2⟩ :=
        Subtype.ext (hd1.trans (heqv i ⟨d'.1, d'.2.trans Sig'.2⟩).symm)
      have hab : Sig'.1 = ((eqv i).symm (eqv i Sig')).1 := by rw [Equiv.symm_apply_apply]
      have hcd : d'.1 = ((eqv i).symm ⟨d.1, d.2.trans (eqv i Sig').2⟩).1 :=
        (congrArg Subtype.val ((eqv i).symm_apply_apply ⟨d'.1, d'.2.trans Sig'.2⟩)).symm.trans
          (congrArg (fun x => ((eqv i).symm x).1) hsub.symm)
      calc sem.E (eqv i Sig').1 d
          = sem.E (emb Sig'.1) (eqv Sig'.1 d') :=
            Semantics.E_congr sem hS (hc := d.2) (hd := (eqv Sig'.1 d').2) hd1'
        _ = rowsZ.E Sig'.1 d' := hrows Sig'.1 d'
        _ = _ := Semantics.E_congr rowsZ hab (hc := d'.2) (hd := hd) hcd)
    hq

/-- **Transport of a face's consistency** into the inventory along an embedding of cells with
lower-set equivalences. -/
theorem respectsBelow_of_face {ι₀ : Type*} [DecidableEq ι₀] {A₀ : Finset ι₀}
    {Z : CellScheme A₀} (rowsZ : Semantics Z) (hZ : rowsZ.IsConsistent)
    (sem : Semantics (requestInventory X Y e Rp hR hRA hRB))
    (emb : Cell Z → Cell (requestInventory X Y e Rp hR hRA hRB))
    (eqv : ∀ i, Z.below (Z.cell i) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (emb i)))
    (heqv : ∀ i d, (eqv i d).1 = emb d.1)
    (hgrade : ∀ i, (requestInventory X Y e Rp hR hRA hRB).grade (emb i) = Z.grade i)
    (hscope : ∀ i j, (requestInventory X Y e Rp hR hRA hRB).scope (emb i) ⊆
      (requestInventory X Y e Rp hR hRA hRB).scope (emb j) ↔ Z.scope i ⊆ Z.scope j)
    (hrows : ∀ i d, sem.E (emb i) (eqv i d) = rowsZ.E i d) (i : Cell Z) :
    RespectsSemanticsBelow sem ((requestInventory X Y e Rp hR hRA hRB).cell (emb i))
      (sem.E (emb i)) := by
  have key := respectsBelow_of_face_section rowsZ sem emb eqv heqv hgrade hscope hrows i (hZ i)
  convert key using 1
  funext a
  obtain ⟨d, rfl⟩ := (eqv i).surjective a
  rw [Equiv.symm_apply_apply, hrows]

/-! ### Consistency at the old and the request cells -/

variable (hXres : RespectsSemantics rowsX labX) (hYres : RespectsSemantics rowsY labY)
  (hXcons : rowsX.IsConsistent) (hYcons : rowsY.IsConsistent)

theorem scope_castAdd_subset_iff' (i j : Cell X) :
    (requestInventory X Y e Rp hR hRA hRB).scope (Fin.castAdd _ i) ⊆
        (requestInventory X Y e Rp hR hRA hRB).scope (Fin.castAdd _ j) ↔
      X.scope i ⊆ X.scope j := by
  unfold requestInventory
  rw [extendOneWith_scope_castAdd, extendOneWith_scope_castAdd]
  exact Finset.image_subset_image_iff Fin.castSuccEmb.injective

theorem scope_reqCell_subset_iff' (c c' : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (reqCell hvX hvY hroot c) ⊆
        (requestInventory X Y e Rp hR hRA hRB).scope (reqCell hvX hvY hroot c') ↔
      Y.scope c ⊆ Y.scope c' := by
  rw [scope_reqCell, scope_reqCell]
  exact Finset.image_subset_image_iff (onePointProj e).injective

include hXcons in
/-- The old rows respect their lower sets (the context's consistency, transported). -/
theorem mixedRows_respects_old (i : Cell X) :
    RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX
      rowsY labX labY hX hY) ((requestInventory X Y e Rp hR hRA hRB).cell (Fin.castAdd _ i))
      ((mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
        hY).E (Fin.castAdd _ i)) :=
  respectsBelow_of_face rowsX hXcons _ (Fin.castAdd _) oldBelowEquiv (fun _ _ => rfl)
    grade_castAdd scope_castAdd_subset_iff'
    (fun i d => mixedRows_old (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
      labX labY hX hY i d _) i

include hYcons hfresh in
/-- The request's rows respect their lower sets (the request's consistency, transported). -/
theorem mixedRows_respects_req (c : Cell Y) :
    RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX
      rowsY labX labY hX hY)
      ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c))
      ((mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
        hY).E (reqCell hvX hvY hroot c)) :=
  respectsBelow_of_face rowsY hYcons _ (reqCell hvX hvY hroot) (reqBelowEquiv hvX hvY hroot)
    (fun _ _ => rfl) (grade_reqCell hvX hvY hroot) (scope_reqCell_subset_iff' hvX hvY hroot)
    (fun c d => mixedRows_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
      labX labY hX hY hfresh c d _) c

/-! ### Consistency at the remaining-index cells -/

theorem fullLabel_reqCell (c : Cell Y) (hc : Fin.last n ∈ Y.scope c) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (reqCell hvX hvY hroot c) =
      labY c := by
  rw [reqCell_of_last hvX hvY hroot hc]
  exact fullLabel_freshCell labX labY ⟨c, hc⟩

theorem grade_le_of_below_outside' {b : OutsideIndex e Rp}
    {s : Cell (requestInventory X Y e Rp hR hRA hRB)}
    (hs : GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell s)
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))) :
    (requestInventory X Y e Rp hR hRA hRB).grade s ≤ b.1.2 :=
  grade_le_of_below_outside ⟨s, hs⟩

variable (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e)

include hXres hYres hfresh hn in
/-- **The recoded rows respect their lower sets**: locality at an old cell by the inherited
locality through the recoding, at a request cell likewise, at a lower remaining-index cell by
the cross-grade recoding transformation; availability by the own values. -/
theorem mixedRows_respects_outside (b : OutsideIndex e Rp) :
    RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX
      rowsY labX labY hX hY) ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))
      ((mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
        hY).E (outsideCell b)) where
  orderly := (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY
    hX hY).orderly (outsideCell b)
  locality Sig := by
    obtain ⟨s, hs⟩ := Sig
    rcases inv_cases hvX hvY hroot s with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b', rfl⟩
    · -- an old cell: the context's locality through the recoding
      have hj : X.grade i ≤ b.1.2 := by
        have := grade_le_of_below_outside' hs
        rwa [grade_castAdd] at this
      have base := coded_locality_recode b.1.2 (faceVals labX labY)
        (fun d : X.below (X.cell i) => X.grade d.1) (rowsX.E i) (fun d => labX d.1)
        ⟨i, GradedLe.refl _⟩ (fun d => d.2.2) (fun d => hX d.1) (hXres.locality i) hj
        (fun d => (inVals_labX labX labY d.1).keyed _)
      have key := base.reindex (oldBelowEquiv (Y := Y) (e := e) (hR := hR) (hRA := hRA)
        (hRB := hRB) i).symm
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        change X.grade ((oldBelowEquiv i).symm (oldBelowEquiv i d')).1 =
          (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1)
        rw [Equiv.symm_apply_apply, grade_castAdd]
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        change rowsX.E i ((oldBelowEquiv i).symm (oldBelowEquiv i d')) = _
        rw [Equiv.symm_apply_apply]
        exact (mixedRows_old (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX
          labY hX hY i d' _).symm
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        dsimp only [Function.comp]
        have h1 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          (CellScheme.below.incl ⟨Fin.castAdd _ i, hs⟩ (oldBelowEquiv i d'))
        have h2 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          ⟨Fin.castAdd _ i, hs⟩
        refine Eq.trans ?_ (congrArg₂ min h1 h2).symm
        change min (recode _ _ (labX ((oldBelowEquiv i).symm (oldBelowEquiv i d')).1))
          (recode _ _ (labX i)) = min (recode _ _ (fullLabel labX labY (Fin.castAdd _ d'.1)))
          (recode _ _ (fullLabel labX labY (Fin.castAdd _ i)))
        rw [Equiv.symm_apply_apply, fullLabel_castAdd, fullLabel_castAdd]
    · -- a request cell: the request's locality through the recoding
      have hj : Y.grade c ≤ b.1.2 := by
        have := grade_le_of_below_outside' hs
        rwa [grade_reqCell] at this
      have base := coded_locality_recode b.1.2 (faceVals labX labY)
        (fun d : Y.below (Y.cell c) => Y.grade d.1) (rowsY.E c) (fun d => labY d.1)
        ⟨c, GradedLe.refl _⟩ (fun d => d.2.2) (fun d => hY d.1) (hYres.locality c) hj
        (fun d => (inVals_labY labX labY d.1).keyed _)
      have key := base.reindex (reqBelowEquiv (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot
        c).symm
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        change Y.grade ((reqBelowEquiv hvX hvY hroot c).symm (reqBelowEquiv hvX hvY hroot c d')).1 =
          (requestInventory X Y e Rp hR hRA hRB).grade (reqCell hvX hvY hroot d'.1)
        rw [Equiv.symm_apply_apply, grade_reqCell]
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        change rowsY.E c ((reqBelowEquiv hvX hvY hroot c).symm
          (reqBelowEquiv hvX hvY hroot c d')) = _
        rw [Equiv.symm_apply_apply]
        exact (mixedRows_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
          labX labY hX hY hfresh c d' _).symm
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        dsimp only [Function.comp]
        have h1 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          (CellScheme.below.incl ⟨reqCell hvX hvY hroot c, hs⟩ (reqBelowEquiv hvX hvY hroot c d'))
        have h2 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          ⟨reqCell hvX hvY hroot c, hs⟩
        refine Eq.trans ?_ (congrArg₂ min h1 h2).symm
        change min (recode _ _ (labY ((reqBelowEquiv hvX hvY hroot c).symm
            (reqBelowEquiv hvX hvY hroot c d')).1)) (recode _ _ (labY c)) =
          min (recode _ _ (fullLabel labX labY (reqCell hvX hvY hroot d'.1)))
            (recode _ _ (fullLabel labX labY (reqCell hvX hvY hroot c)))
        rw [Equiv.symm_apply_apply, fullLabel_reqCell hvX hvY hroot labX labY _ (hfresh _),
          fullLabel_reqCell hvX hvY hroot labX labY _ (hfresh _)]
    · -- a lower remaining-index cell: the cross-grade recoding transformation
      have hjj' : b'.1.2 ≤ b.1.2 := by
        have := grade_le_of_below_outside' hs
        rwa [grade_outsideCell] at this
      have hρ : SelfVis b'.1.2 (recode b.1.2 (faceVals labX labY)
          (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (outsideCell b'))) := by
        refine recode_selfVis _ _ ?_ hjj'
        have := fullLabel_selfVis (hR := hR) (hRA := hRA) (hRB := hRB) labX labY hX hY
          (outsideCell b')
        rwa [grade_outsideCell] at this
      have base := crossGrade_transformsTo_capped b.1.2 b'.1.2 (faceVals labX labY)
        (fun d : (requestInventory X Y e Rp hR hRA hRB).below
          ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b')) =>
            (requestInventory X Y e Rp hR hRA hRB).grade d.1) hjj'
        (fun d => grade_le_of_below_outside d)
        (fun d => fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d.1)
        (fun d => inVals_fullLabel labX labY d.1) hρ
      refine transformsTo_congr rfl ?_ ?_ base
      · funext d
        simp only [mixedRows_outside]
        rfl
      · funext d
        have h1 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          (CellScheme.below.incl ⟨outsideCell b', hs⟩ d)
        have h2 := mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b
          ⟨outsideCell b', hs⟩
        exact (congrArg₂ min h1 h2).symm
  availability Sig Xi₀ hs' hg' := by
    obtain ⟨Xi, hXi, hle⟩ := fullLabel_availability labX labY hn hXres.availability
      hYres.availability Sig.1 Xi₀.1 hs' hg'
    have hmem : GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell Xi)
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) := by
      rw [hXi]; exact Xi₀.2
    refine ⟨⟨Xi, hmem⟩, hXi, ?_⟩
    calc _ = recode b.1.2 (faceVals labX labY) (fullLabel labX labY Sig.1) :=
          mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b Sig
      _ ≤ recode b.1.2 (faceVals labX labY) (fullLabel labX labY Xi) :=
          recode_le _ _ ((inVals_fullLabel labX labY _).keyed _)
            ((inVals_fullLabel labX labY _).keyed _) hle
      _ = _ := (mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b ⟨Xi, hmem⟩).symm

/-! ### The assembled properties -/

include hXres hYres hXcons hYcons hfresh hn in
/-- **The mixed rows are consistent** (Def. 2.5.12). -/
theorem mixedRows_isConsistent :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
      hY).IsConsistent := by
  intro Sig
  rcases inv_cases hvX hvY hroot Sig with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · exact mixedRows_respects_old hvX hvY hroot rowsX rowsY labX labY hX hY hXcons i
  · exact mixedRows_respects_req hvX hvY hroot rowsX rowsY labX labY hX hY hfresh hYcons c
  · exact mixedRows_respects_outside hvX hvY hroot rowsX rowsY labX labY hX hY hfresh hXres hYres
      hn b

include hfresh in
/-- **The mixed rows are coded.** -/
theorem mixedRows_isCoded (hXc : rowsX.IsCoded) (hYc : rowsY.IsCoded) :
    (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
      hY).IsCoded := by
  intro Sig d
  rcases inv_cases hvX hvY hroot Sig with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨d', rfl⟩ := (oldBelowEquiv (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB)
      i).surjective d
    rw [grade_castAdd]
    exact (mixedRows_old (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY
      hX hY i d' _) ▸ hXc i d'
  · obtain ⟨d', rfl⟩ := (reqBelowEquiv (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot
      c).surjective d
    rw [grade_reqCell]
    exact (mixedRows_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX
      labY hX hY hfresh c d' _) ▸ hYc c d'
  · rw [mixedRows_outside, grade_outsideCell]
    exact recode_isCoded _ _ _

include hXres hYres hfresh hn in
/-- **The full labelling respects the mixed rows**: it keeps the context's and the request's
labels literally, decodes every recoded row, and is available. -/
theorem fullLabel_respects :
    RespectsSemantics (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
      labX labY hX hY) (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY) where
  orderly d := (fullLabel_selfVis labX labY hX hY d).symm
  locality Sig := by
    rcases inv_cases hvX hvY hroot Sig with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
    · have key := (hXres.locality i).reindex (oldBelowEquiv (Y := Y) (e := e) (hR := hR)
        (hRA := hRA) (hRB := hRB) i).symm
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        change X.grade ((oldBelowEquiv i).symm (oldBelowEquiv i d')).1 =
          (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1)
        rw [Equiv.symm_apply_apply, grade_castAdd]
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        change rowsX.E i ((oldBelowEquiv i).symm (oldBelowEquiv i d')) = _
        rw [Equiv.symm_apply_apply]
        exact (mixedRows_old (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX
          labY hX hY i d' _).symm
      · funext d
        obtain ⟨d', rfl⟩ := (oldBelowEquiv i).surjective d
        dsimp only [Function.comp]
        change min (labX ((oldBelowEquiv i).symm (oldBelowEquiv i d')).1) (labX i) =
          min (fullLabel labX labY (Fin.castAdd _ d'.1)) (fullLabel labX labY (Fin.castAdd _ i))
        rw [Equiv.symm_apply_apply, fullLabel_castAdd, fullLabel_castAdd]
    · have key := (hYres.locality c).reindex (reqBelowEquiv (hR := hR) (hRA := hRA) (hRB := hRB)
        hvX hvY hroot c).symm
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        change Y.grade ((reqBelowEquiv hvX hvY hroot c).symm (reqBelowEquiv hvX hvY hroot c d')).1 =
          (requestInventory X Y e Rp hR hRA hRB).grade (reqCell hvX hvY hroot d'.1)
        rw [Equiv.symm_apply_apply, grade_reqCell]
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        change rowsY.E c ((reqBelowEquiv hvX hvY hroot c).symm
          (reqBelowEquiv hvX hvY hroot c d')) = _
        rw [Equiv.symm_apply_apply]
        exact (mixedRows_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
          labX labY hX hY hfresh c d' _).symm
      · funext d
        obtain ⟨d', rfl⟩ := (reqBelowEquiv hvX hvY hroot c).surjective d
        dsimp only [Function.comp]
        change min (labY ((reqBelowEquiv hvX hvY hroot c).symm
            (reqBelowEquiv hvX hvY hroot c d')).1) (labY c) =
          min (fullLabel labX labY (reqCell hvX hvY hroot d'.1))
            (fullLabel labX labY (reqCell hvX hvY hroot c))
        rw [Equiv.symm_apply_apply, fullLabel_reqCell hvX hvY hroot labX labY _ (hfresh _),
          fullLabel_reqCell hvX hvY hroot labX labY _ (hfresh _)]
    · have hρ : SelfVis b.1.2 (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY
          (outsideCell b)) := by
        have := fullLabel_selfVis (hR := hR) (hRA := hRA) (hRB := hRB) labX labY hX hY
          (outsideCell b)
        rwa [grade_outsideCell] at this
      have base := recode_transformsTo b.1.2 (faceVals labX labY)
        (fun d : (requestInventory X Y e Rp hR hRA hRB).below
          ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
            (requestInventory X Y e Rp hR hRA hRB).grade d.1)
        (fun d => grade_le_of_below_outside d)
        (fun d => fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d.1)
        (fun d => inVals_fullLabel labX labY d.1) hρ
      refine transformsTo_congr rfl ?_ rfl base
      funext d
      simp only [mixedRows_outside]
  availability := fullLabel_availability labX labY hn hXres.availability hYres.availability

/-! ### The first bountifulness obligation: what the recoded rows force -/

/-- A cell at the graded index of a remaining-index cell is that cell. -/
theorem eq_outsideCell_of_cell_eq {b : OutsideIndex e Rp}
    {Xi : Cell (requestInventory X Y e Rp hR hRA hRB)}
    (h : (requestInventory X Y e Rp hR hRA hRB).cell Xi =
      (requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) :
    Xi = outsideCell b := by
  have hs : (requestInventory X Y e Rp hR hRA hRB).scope Xi =
      (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) := congrArg Prod.fst h
  rcases requestInventory_cases Xi with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b', rfl⟩
  · exfalso
    have hlast : Fin.last m ∈ (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) := by
      rw [scope_outsideCell]; exact (Finset.mem_filter.mp b.2).2.1
    rw [← hs] at hlast
    unfold requestInventory at hlast
    rw [extendOneWith_scope_castAdd] at hlast
    obtain ⟨x, -, hx⟩ := Finset.mem_image.mp hlast
    exact Fin.castSucc_ne_last x hx
  · exfalso
    apply scope_outsideCell_not_subset b
    rw [← hs]
    exact scope_freshCell_subset c
  · rw [cell_outsideCell, cell_outsideCell] at h
    rw [Subtype.ext h]

include hX hY in
/-- **The recoded controller identifies what the full labelling identifies**: under any
respecting labelling of the lower set of a remaining-index cell, two same-grade cells below it
with equal full labels carry equal labels capped at the cell. -/
theorem capped_eq_of_fullLabel_eq (b : OutsideIndex e Rp)
    {q' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) → ExtOrd}
    (hq : RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot
      rowsX rowsY labX labY hX hY) ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))
      q')
    (d₁ d₂ : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)))
    (hF : fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d₁.1 =
      fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d₂.1)
    (hgr : (requestInventory X Y e Rp hR hRA hRB).grade d₁.1 =
      (requestInventory X Y e Rp hR hRA hRB).grade d₂.1) :
    min (q' d₁) (q' ⟨outsideCell b, GradedLe.refl _⟩) =
      min (q' d₂) (q' ⟨outsideCell b, GradedLe.refl _⟩) := by
  have hrow : (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX
      labY hX hY).E (outsideCell b) d₁ =
      (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
        hY).E (outsideCell b) d₂ := by
    rw [mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b d₁,
      mixedRows_outside hvX hvY hroot rowsX rowsY labX labY hX hY b d₂, hF]
  exact hq.capped_eq_of_row_eq' ⟨outsideCell b, GradedLe.refl _⟩ d₁ d₂ hrow hgr

/-- The constantly-`⊥` labelling respects every semantics on every lower set. -/
theorem respectsBelow_bot {ι₀ : Type*} [DecidableEq ι₀] {A₀ : Finset ι₀} {D₀ : CellScheme A₀}
    (sem : Semantics D₀) (BJ : Finset ι₀ × ℕ) :
    RespectsSemanticsBelow sem BJ (fun _ => (⊥ : ExtOrd)) :=
  RespectsSemanticsBelow.bot sem BJ

include hX hY in
/-- **Bottom-cap completion fails for a separating lawful section**: if some respecting
labelling `p` of a lower set below a remaining-index cell separates two same-grade cells that
the full labelling identifies, strictly below its own value at a cell of the remaining cell's
index, then the mixed rows are **not bountiful** — the bottom-cap instance from that lower set
into the remaining cell's has no completion.  This is the first bountifulness obligation, and
the recoded rows fail it exactly when the inherited rows admit such a section. -/
theorem not_bountiful_of_separating (b : OutsideIndex e Rp) {CI : Finset (Fin (m + 1)) × ℕ}
    (hCI : CI ∈ Plan.gradedPlan (requestInventory X Y e Rp hR hRA hRB).plan)
    (hle : GradedLe CI ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)))
    (hne : CI ≠ (requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))
    {p : (requestInventory X Y e Rp hR hRA hRB).below CI → ExtOrd}
    (hp : RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot
      rowsX rowsY labX labY hX hY) CI p)
    (d₁ d₂ cap : (requestInventory X Y e Rp hR hRA hRB).below CI)
    (hF : fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d₁.1 =
      fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d₂.1)
    (hgr : (requestInventory X Y e Rp hR hRA hRB).grade d₁.1 =
      (requestInventory X Y e Rp hR hRA hRB).grade d₂.1)
    (h12 : p d₁ < p d₂) (hcap : p d₁ < p cap)
    (hcs : (requestInventory X Y e Rp hR hRA hRB).scope cap.1 ⊆
      (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b))
    (hcg : (requestInventory X Y e Rp hR hRA hRB).grade cap.1 =
      (requestInventory X Y e Rp hR hRA hRB).grade (outsideCell b)) :
    ¬ (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
      hY).IsBountiful := by
  intro hb
  obtain ⟨q', hq', -, hres⟩ := hb CI _ hCI ((requestInventory X Y e Rp hR hRA hRB).cell_mem _)
    hle hne p (fun _ => ⊥) ⊥ hp (respectsBelow_bot _ _) (extVisibilityReplace_bot _ _)
    (fun _ => by rw [min_eq_right bot_le, min_eq_right bot_le])
  have hcapped := capped_eq_of_fullLabel_eq hvX hvY hroot rowsX rowsY labX labY hX hY b hq'
    (CellScheme.below.mono hle d₁) (CellScheme.below.mono hle d₂) hF hgr
  rw [hres, hres] at hcapped
  obtain ⟨Xi, hXi, hXile⟩ := hq'.availability (CellScheme.below.mono hle cap)
    ⟨outsideCell b, GradedLe.refl _⟩ hcs hcg
  have hXi' : Xi = ⟨outsideCell b, GradedLe.refl _⟩ := Subtype.ext (eq_outsideCell_of_cell_eq hXi)
  rw [hXi', hres] at hXile
  have hlt : p d₁ < q' ⟨outsideCell b, GradedLe.refl _⟩ := hcap.trans_le hXile
  rw [min_eq_left hlt.le] at hcapped
  exact absurd hcapped (ne_of_lt (lt_min h12 hlt))

end Inventory

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CollisionAtController
section _Consolidated_002

/-! # The collision obstruction on the actual reference context

The reviewer's assignment (2026-09-15, V-C item 1): instantiate the collision obstruction of
`Knight/MixedRows.lean` on the actual receiver reference context and request domain — exhibit
the lawful separating prescription and the exact failed graded pair, or prove why that
hypothesis cannot occur there; keep the actual threshold.

**The exact pair.**  The full-scope controller of the actual threshold `N` is the remaining
cell at `(univ, N)` (`controllerIndex`, an index of the inventory as soon as the cap has grade
`N` and no old cell is visible on the root face).  The failed bountifulness instance is
**the cap's own pair below the controller's**: `(scope cap, N) ≺ (univ, N)`, with the bottom
cap and the `⊥` ambient (`not_bountiful_of_old_separating`).  Its lower set consists of old
cells only, so the lawful prescription is a section of the **receiver's own rows** on the
cap's lower set (`p`, transported by `respectsBelow_of_face_section`): one separating two
same-grade old cells that the context's actual labels identify, strictly below its value at
the cap.  On the actual context this is `ReferenceContext.not_bountiful_of_old_separating`,
with `C.capBase` and `C.N`.

**Why only old-face collisions are live.**  Inside any lower set below a remaining cell, the
identifications the recoded rows impose between a remaining cell and a same-grade cell of
equal full label below it are **tied** by the remaining cell's own locality together with
availability (`tied_of_fullLabel_eq_remaining`: the two labels are equal under every
respecting labelling), so no section separates them.  The own value of a remaining index is
attained at a cell of one face (`ownValue_eq_or`), which is exactly such an identification.
Hence the only identification a lawful section can break is between two cells of one face
with equal actual labels and untied rows — for a one-cell request, two **old** cells.

**What the reference-context construction decides.**  Nothing about the rows beyond the cap
and representative labels: `exists_referenceContext` produces the context from the model
clauses (Uniformity and High-Grade Dominance steps) and carries no information on whether the
receiver's rows tie two equal-labelled cells.  So the obstruction is neither guaranteed nor
excluded by the construction: it **occurs** exactly when the receiver's scheme admits an
old-face separating section under the cap, and its hypothesis is **unavailable** when, for
instance, the context's labels are injective on each grade below the cap.  The first is a
property of the receiver model; deciding it for a given model is not a construction step here.
Neither direction of bountifulness is claimed beyond the refutation.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd
open CellScheme.restrictFace (pushGraded)

section Collision

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)
  (rowsX : Semantics X) (rowsY : Semantics Y) (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)
  (hX : ∀ d, SelfVis (X.grade d) (labX d)) (hY : ∀ c, SelfVis (Y.grade c) (labY c))

/-! ## The full-scope controller of the actual threshold -/

/-- Over the empty root the whole scope is not inside the request face: a point of an old
cell's scope is not in it. -/
theorem univ_not_subset_request_face (cap : Cell X)
    (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e) :
    ¬ (Finset.univ : Finset (Fin (m + 1))) ⊆ Finset.univ.image (onePointProj e) := by
  intro h
  apply hn cap
  intro x hx
  have hmem := h (Finset.mem_univ (Fin.castSucc x))
  obtain ⟨y, -, hy⟩ := Finset.mem_image.mp hmem
  induction y using Fin.lastCases with
  | last =>
    rw [onePointProj_last] at hy
    exact absurd hy (Fin.castSucc_ne_last x).symm
  | cast y =>
    rw [onePointProj_castSucc] at hy
    have hyx : e y = x := Fin.castSucc_injective _ hy
    exact Finset.mem_image.mpr ⟨y, Finset.mem_univ _, hyx⟩

include hR in
/-- **The full-scope index at the cap's grade** is a remaining index: visible (the whole
plan), containing the fresh point, not inside the request face. -/
theorem controllerIndex_mem (cap : Cell X) (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e) :
    ((Finset.univ : Finset (Fin (m + 1))), X.grade cap) ∈ (Plan.gradedPlan Rp).filter
      (fun BJ => Fin.last m ∈ BJ.1 ∧ ¬ BJ.1 ⊆ Finset.univ.image (onePointProj e)) := by
  refine Finset.mem_filter.mpr ⟨?_, Finset.mem_univ _, univ_not_subset_request_face cap hn⟩
  refine Plan.mem_gradedPlan.mpr ⟨hR.domain_mem, X.grade_pos cap, ?_⟩
  change X.grade cap ≤ (Finset.univ : Finset (Fin (m + 1))).card
  calc X.grade cap ≤ (X.scope cap).card := X.grade_le_card_scope cap
    _ ≤ Fintype.card (Fin m) := Finset.card_le_univ _
    _ ≤ (Finset.univ : Finset (Fin (m + 1))).card := by
        rw [Finset.card_univ, Fintype.card_fin, Fintype.card_fin]; exact Nat.le_succ m

include hR in
/-- The full-scope controller at the cap's grade, as a remaining index. -/
noncomputable def controllerIndex (cap : Cell X)
    (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e) : OutsideIndex e Rp :=
  ⟨((Finset.univ : Finset (Fin (m + 1))), X.grade cap), controllerIndex_mem (hR := hR) cap hn⟩

/-! ## Identifications with a remaining cell are tied -/

include hX hY in
/-- **A remaining cell and a same-grade cell of equal full label below it are tied**: under
every respecting labelling of the remaining cell's lower set they carry the same label — the
cell's own locality caps the other at it, availability lifts the other to it. -/
theorem tied_of_fullLabel_eq_remaining (b : OutsideIndex e Rp)
    {q' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) → ExtOrd}
    (hq : RespectsSemanticsBelow (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot
      rowsX rowsY labX labY hX hY) ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))
      q')
    (x : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)))
    (hF : fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY x.1 =
      fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (outsideCell b))
    (hgr : (requestInventory X Y e Rp hR hRA hRB).grade x.1 =
      (requestInventory X Y e Rp hR hRA hRB).grade (outsideCell b)) :
    q' x = q' ⟨outsideCell b, GradedLe.refl _⟩ := by
  have hcap := capped_eq_of_fullLabel_eq hvX hvY hroot rowsX rowsY labX labY hX hY b hq x
    ⟨outsideCell b, GradedLe.refl _⟩ hF hgr
  rw [min_self] at hcap
  obtain ⟨Xi, hXi, hle⟩ := hq.availability x ⟨outsideCell b, GradedLe.refl _⟩ x.2.1 hgr
  have hXi' : Xi = ⟨outsideCell b, GradedLe.refl _⟩ := Subtype.ext (eq_outsideCell_of_cell_eq hXi)
  rw [hXi'] at hle
  exact le_antisymm hle (by rw [← hcap]; exact min_le_left _ _)

/-! ## The obstruction at the cap's pair below the controller -/

include hX hY in
/-- **Bottom-cap completion from the cap's pair into the controller's fails for an old-face
separating section**: if a labelling of the cap's lower set respecting the **receiver's own
rows** separates two same-grade old cells that the actual labels identify, strictly below its
value at the cap, then the mixed rows are not bountiful — the failed pair is
`(scope cap, N) ≺ (univ, N)`. -/
theorem not_bountiful_of_old_separating (cap : Cell X)
    (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e)
    {p : X.below (X.cell cap) → ExtOrd} (hp : RespectsSemanticsBelow rowsX (X.cell cap) p)
    (d₁ d₂ : X.below (X.cell cap)) (hlab : labX d₁.1 = labX d₂.1)
    (hgr : X.grade d₁.1 = X.grade d₂.1) (h12 : p d₁ < p d₂)
    (hcap : p d₁ < p ⟨cap, GradedLe.refl _⟩) :
    ¬ (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY labX labY hX
      hY).IsBountiful := by
  set b : OutsideIndex e Rp := controllerIndex (hR := hR) cap hn with hb
  have hp' := respectsBelow_of_face_section (hR := hR) (hRA := hRA) (hRB := hRB) rowsX
    (mixedRows hvX hvY hroot rowsX rowsY labX labY hX hY) (Fin.castAdd _) oldBelowEquiv
    (fun _ _ => rfl) grade_castAdd scope_castAdd_subset_iff'
    (fun i d => mixedRows_old (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsX rowsY
      labX labY hX hY i d _) cap hp
  refine not_bountiful_of_separating hvX hvY hroot rowsX rowsY labX labY hX hY b
    ((requestInventory X Y e Rp hR hRA hRB).cell_mem (Fin.castAdd _ cap)) ?_ ?_ hp'
    (oldBelowEquiv cap d₁) (oldBelowEquiv cap d₂) (oldBelowEquiv cap ⟨cap, GradedLe.refl _⟩)
    ?_ ?_ ?_ ?_ ?_ ?_
  · -- the cap's pair lies below the controller's
    rw [cell_outsideCell]
    refine ⟨Finset.subset_univ _, ?_⟩
    change (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ cap) ≤ X.grade cap
    rw [grade_castAdd]
  · -- and is not the controller's: the fresh point is not in the cap's pushed scope
    intro h
    rw [cell_outsideCell] at h
    have hs : (requestInventory X Y e Rp hR hRA hRB).scope (Fin.castAdd _ cap) = Finset.univ :=
      congrArg Prod.fst h
    unfold requestInventory at hs
    rw [extendOneWith_scope_castAdd] at hs
    have := Finset.mem_univ (Fin.last m)
    rw [← hs] at this
    obtain ⟨x, -, hx⟩ := Finset.mem_image.mp this
    exact Fin.castSucc_ne_last x hx
  · change fullLabel labX labY (Fin.castAdd _ d₁.1) = fullLabel labX labY (Fin.castAdd _ d₂.1)
    rw [fullLabel_castAdd, fullLabel_castAdd]
    exact hlab
  · change (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d₁.1) =
      (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d₂.1)
    rw [grade_castAdd, grade_castAdd]
    exact hgr
  · simp only [Equiv.symm_apply_apply]
    exact h12
  · have e1 := (oldBelowEquiv (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB)
      cap).symm_apply_apply d₁
    have e2 := (oldBelowEquiv (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB)
      cap).symm_apply_apply ⟨cap, GradedLe.refl _⟩
    exact ((congrArg p e1).symm ▸ hcap).trans_eq (congrArg p e2).symm
  · rw [scope_outsideCell]
    exact Finset.subset_univ _
  · change (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ cap) = _
    rw [grade_castAdd, grade_outsideCell]
    rfl

end Collision

/-! ## On the actual reference context -/

namespace ReferenceContext

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs)

/-- **The collision obstruction on the actual reference context**, at the actual threshold
`C.N`: over any inventory of the context's domain with a request domain `Y`, if a labelling of
the cap's lower set respecting the context's own rows separates two same-grade cells that the
context's actual labels identify, strictly below its value at the cap, then the mixed rows are
not bountiful; the failed pair is `(scope C.capBase, C.N) ≺ (univ, C.N)`. -/
theorem not_bountiful_of_old_separating {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
    {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
    {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
      C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
    {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
      Y.plan.image (Finset.image (onePointProj C.proj))}
    (hvX : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
    (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
    (hroot : C.p₀.scheme.scheme.restrictFace C.proj hvX = Y.restrictFace Fin.castSuccEmb hvY)
    (rowsY : Semantics Y) (labY : Cell Y → ExtOrd) (hY : ∀ c, SelfVis (Y.grade c) (labY c))
    (hn : ∀ i : Cell C.p₀.scheme.scheme, ¬ C.p₀.scheme.scheme.scope i ⊆ Finset.univ.image C.proj)
    {p : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell C.capBase) → ExtOrd}
    (hp : RespectsSemanticsBelow C.p₀.scheme.rows (C.p₀.scheme.scheme.cell C.capBase) p)
    (d₁ d₂ : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell C.capBase))
    (hlab : C.p₀.label d₁.1 = C.p₀.label d₂.1)
    (hgr : C.p₀.scheme.scheme.grade d₁.1 = C.p₀.scheme.scheme.grade d₂.1) (h12 : p d₁ < p d₂)
    (hcap : p d₁ < p ⟨C.capBase, GradedLe.refl _⟩) :
    ¬ (mixedRows (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot C.p₀.scheme.rows rowsY
      C.p₀.label labY (fun d => (C.p₀.respects.orderly d).symm) hY).IsBountiful :=
  VaughtConjecture.Knight.not_bountiful_of_old_separating hvX hvY hroot C.p₀.scheme.rows rowsY
    C.p₀.label labY (fun d => (C.p₀.respects.orderly d).symm) hY C.capBase hn hp d₁ d₂ hlab hgr
    h12 hcap

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OwnerLocalEndpoint
section _Consolidated_003

/-! # The owner-local saturation endpoint (audit13 / notes40 §2.1)

The reviewer's grid-free replacement for first-cut minimality in owner alignment
(`/home/freer/work/vc-notes/audit-notes1/notes40_foundations_and_relative_generics.md` §2.1,
audit13).  Fix a grade `j`, a finite family of owner arguments `ι` with source section `s` and
target section `p`, an owner `c`, a positive cap `γ`, and a bottom-preserving monotone map `τ`
bounded by `γ` with `τ (s d) = min (p d) γ` on every argument.  A *saturated* argument is one
whose image reaches the cap, `τ (s d) = γ`; the owner is saturated because `γ < p c`.  Define

    E = { R_j (s d) | τ (s d) = γ },      h = min E,

where `R_j x = extVisibilityReplace x j j` rounds `x` up to the `j`-visible endpoint of its strip.
Then `⊥ < h`, `h` is proper and `j`-visible, `τ h = γ` (reaching), `h ≤ s c` (the owner
bound), and every saturated argument with `s d < h` has `R_j (s d) = h` — it lies in the single
short strip ending at `h` (`IsEndpoint.strip`), is `j`-invisible (`IsEndpoint.not_selfVis_of_lt`)
and shares the block floor of `h` (`IsEndpoint.blockFloor_eq_of_lt`).

There is no source-grid cardinal in the statement: the endpoint is characterised by a least-element
property over the saturated observations (`IsEndpoint`), the observations range over an arbitrary
finite type, and `exists_isEndpoint` produces it.  The wrapper `exists_isEndpoint_below` states it
on the owner's lower domain `D.below (D.cell c)` with the shapes used by owner face alignment, and
`Saturation.of_witness` derives the map hypotheses from a normalized witness with suppressor
`gTop j`.

V-C's source module retains the regression `Example`: `j = 2`, owner observations `ω·6+1` and
`ω·6+2`, and `τ` bottom on block `0` and constantly `γ = ω·10+2` on every later block.  The
full source grid already reaches `γ` at `ω+2`, but the owner-local endpoint is `ω·6+2`; no
property of the unused earlier grid point is needed. That numerical regression
is not duplicated in this dependency port.

Ported from V-C commit `7aeeea5`, with the endpoint statements and proofs retained.
The three scalar endpoint helpers use the existing KVC dependencies directly;
the source-side numerical example stays on the V-C branch.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace OwnerLocalEndpoint

/-- Rounding to the `j`-visible endpoint of the strip of `x`. -/
noncomputable abbrev endpoint (j : ℕ) (x : ExtOrd) : ExtOrd := extVisibilityReplace x j j

theorem le_endpoint (j : ℕ) (x : ExtOrd) : x ≤ endpoint j x := le_extVisibilityReplace_self x j

theorem selfVis_endpoint (j : ℕ) (x : ExtOrd) : SelfVis j (endpoint j x) := by
  unfold endpoint
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot j
  · exact extVisibilityReplace_top j j
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs <;> omega

theorem endpoint_of_selfVis {j : ℕ} {x : ExtOrd} (h : SelfVis j x) : endpoint j x = x := h

theorem endpoint_mono {j : ℕ} {x y : ExtOrd} (h : x ≤ y) : endpoint j x ≤ endpoint j y :=
  evr_mono h le_rfl

theorem endpoint_ne_top {j : ℕ} {x : ExtOrd} (h : x ≠ ⊤) : endpoint j x ≠ ⊤ := by
  unfold endpoint
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_ne_top
  · exact absurd rfl h
  · rw [extVisibilityReplace_ofOrd]; exact ofOrd_ne_top _

variable {ι : Type*}

/-- The owner-local saturation hypotheses: `τ` is bottom-preserving, monotone and bounded by the
positive cap `γ`; the owner `c` exceeds the cap under `p`; the face equation holds on every
argument; every source observation is proper; and the owner's source value is `j`-visible. -/
structure Saturation (j : ℕ) (s p : ι → ExtOrd) (c : ι) (τ : ExtOrd → ExtOrd) (γ : ExtOrd) :
    Prop where
  bot : τ ⊥ = ⊥
  mono : Monotone τ
  bound : ∀ x, τ x ≤ γ
  pos : ⊥ < γ
  cap : γ < p c
  face : ∀ d, τ (s d) = min (p d) γ
  proper : ∀ d, s d ≠ ⊤
  owner_vis : SelfVis j (s c)

/-- The endpoint `h` is the least rounded saturated observation. -/
structure IsEndpoint (j : ℕ) (s : ι → ExtOrd) (τ : ExtOrd → ExtOrd) (γ h : ExtOrd) : Prop where
  least : IsLeast {x | ∃ d, τ (s d) = γ ∧ endpoint j (s d) = x} h

theorem IsEndpoint.unique {j : ℕ} {s : ι → ExtOrd} {τ : ExtOrd → ExtOrd} {γ h h' : ExtOrd}
    (H : IsEndpoint j s τ γ h) (H' : IsEndpoint j s τ γ h') : h = h' :=
  H.least.unique H'.least

theorem IsEndpoint.le_of_saturated {j : ℕ} {s : ι → ExtOrd} {τ : ExtOrd → ExtOrd} {γ h : ExtOrd}
    (H : IsEndpoint j s τ γ h) {d : ι} (hd : τ (s d) = γ) : h ≤ endpoint j (s d) :=
  H.least.2 ⟨d, hd, rfl⟩

theorem IsEndpoint.exists_witness {j : ℕ} {s : ι → ExtOrd} {τ : ExtOrd → ExtOrd} {γ h : ExtOrd}
    (H : IsEndpoint j s τ γ h) : ∃ d, τ (s d) = γ ∧ endpoint j (s d) = h :=
  H.least.1

section Conclusions

variable {j : ℕ} {s p : ι → ExtOrd} {c : ι} {τ : ExtOrd → ExtOrd} {γ h : ExtOrd}

/-- The owner is saturated. -/
theorem Saturation.owner_saturated (S : Saturation j s p c τ γ) : τ (s c) = γ := by
  rw [S.face c, min_eq_right S.cap.le]

/-- Visibility: the endpoint is `j`-visible. -/
theorem IsEndpoint.selfVis (H : IsEndpoint j s τ γ h) : SelfVis j h := by
  obtain ⟨d, -, hd⟩ := H.exists_witness
  rw [← hd]
  exact selfVis_endpoint j (s d)

/-- Properness, from properness of the observations. -/
theorem IsEndpoint.ne_top (H : IsEndpoint j s τ γ h) (S : Saturation j s p c τ γ) : h ≠ ⊤ := by
  obtain ⟨d, -, hd⟩ := H.exists_witness
  rw [← hd]
  exact endpoint_ne_top (S.proper d)

/-- Reaching: the endpoint itself is mapped to the cap. -/
theorem IsEndpoint.reach (H : IsEndpoint j s τ γ h) (S : Saturation j s p c τ γ) : τ h = γ := by
  obtain ⟨d, hd, hdh⟩ := H.exists_witness
  refine le_antisymm (S.bound h) ?_
  calc γ = τ (s d) := hd.symm
    _ ≤ τ h := S.mono (hdh ▸ le_endpoint j (s d))

/-- Positivity: a saturated observation is not bottom, so neither is the endpoint. -/
theorem IsEndpoint.bot_lt (H : IsEndpoint j s τ γ h) (S : Saturation j s p c τ γ) : ⊥ < h := by
  refine bot_lt_iff_ne_bot.mpr fun hb ↦ ?_
  have := H.reach S
  rw [hb, S.bot] at this
  exact S.pos.ne this

/-- The owner bound: the endpoint is at most the owner's (visible) source value. -/
theorem IsEndpoint.le_owner (H : IsEndpoint j s τ γ h) (S : Saturation j s p c τ γ) : h ≤ s c :=
  (H.le_of_saturated S.owner_saturated).trans_eq (endpoint_of_selfVis S.owner_vis)

/-- The single-strip conclusion: a saturated observation below the endpoint rounds to it. -/
theorem IsEndpoint.strip (H : IsEndpoint j s τ γ h) {d : ι} (hlt : s d < h) (hd : τ (s d) = γ) :
    endpoint j (s d) = h :=
  le_antisymm ((endpoint_mono hlt.le).trans_eq (endpoint_of_selfVis H.selfVis))
    (H.le_of_saturated hd)

/-- A saturated observation strictly below the endpoint is `j`-invisible. -/
theorem IsEndpoint.not_selfVis_of_lt (H : IsEndpoint j s τ γ h) {d : ι} (hlt : s d < h)
    (hd : τ (s d) = γ) : ¬ SelfVis j (s d) := fun hv ↦
  hlt.ne (((endpoint_of_selfVis hv).symm.trans (H.strip hlt hd)))

/-- A saturated observation strictly below the endpoint lies in the block of the endpoint. -/
theorem IsEndpoint.blockFloor_eq_of_lt (H : IsEndpoint j s τ γ h) {d : ι} (hlt : s d < h)
    (hd : τ (s d) = γ) : blockFloor (s d) = blockFloor h := by
  rw [← H.strip hlt hd]
  exact (blockFloor_evr (s d) j j).symm

end Conclusions

/-- **The owner-local saturation endpoint lemma** (notes40 §2.1).  Over a finite family of owner
arguments the least rounded saturated observation exists; it is positive, proper, `j`-visible,
reaches the cap, is bounded by the owner's source value, and collects every saturated
observation below it into its own strip. -/
theorem exists_isEndpoint [Finite ι] {j : ℕ} {s p : ι → ExtOrd} {c : ι} {τ : ExtOrd → ExtOrd}
    {γ : ExtOrd} (S : Saturation j s p c τ γ) :
    ∃ h, IsEndpoint j s τ γ h ∧ ⊥ < h ∧ h ≠ ⊤ ∧ SelfVis j h ∧ τ h = γ ∧ h ≤ s c ∧
      ∀ d, s d < h → τ (s d) = γ → endpoint j (s d) = h := by
  classical
  let _ : Fintype ι := Fintype.ofFinite ι
  obtain ⟨d₀, hd₀, hmin⟩ := Finset.exists_min_image (Finset.univ.filter fun d ↦ τ (s d) = γ)
    (fun d ↦ endpoint j (s d)) ⟨c, by simp [S.owner_saturated]⟩
  have H : IsEndpoint j s τ γ (endpoint j (s d₀)) :=
    ⟨⟨⟨d₀, (Finset.mem_filter.mp hd₀).2, rfl⟩, by
      rintro x ⟨d, hd, rfl⟩
      exact hmin d (by simp [hd])⟩⟩
  exact ⟨_, H, H.bot_lt S, H.ne_top S, H.selfVis, H.reach S, H.le_owner S,
    fun d hlt hd ↦ H.strip hlt hd⟩

/-- The map hypotheses of `Saturation` from a normalized witness with suppressor `gTop j`
(the sufficient condition named in notes40 §2). -/
theorem Saturation.of_witness {j : ℕ} {s p : ι → ExtOrd} {c : ι} {τ : ExtOrd → ExtOrd}
    {γ : ExtOrd} (hτ : Witness (gTop j) τ) (bound : ∀ x, τ x ≤ γ) (pos : ⊥ < γ) (cap : γ < p c)
    (face : ∀ d, τ (s d) = min (p d) γ) (proper : ∀ d, s d ≠ ⊤) (owner_vis : SelfVis j (s c)) :
    Saturation j s p c τ γ :=
  ⟨hτ.bot, hτ.mono, bound, pos, cap, face, proper, owner_vis⟩

/-- The endpoint lemma on the owner's complete lower domain `D.below (D.cell c)`: the source
section is a full labelling `s : Cell D → ExtOrd`, the target section `p` lives on the lower
domain, and the face equation is stated on the lower domain. -/
theorem exists_isEndpoint_below {ι : Type*} [DecidableEq ι] {S : Finset ι}
    {D : CellScheme (ι := ι) S} {c : Cell D} {s : Cell D → ExtOrd}
    {p : D.below (D.cell c) → ExtOrd} {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hbot : τ ⊥ = ⊥) (hmono : Monotone τ) (hbound : ∀ x, τ x ≤ γ) (hpos : ⊥ < γ)
    (hcap : γ < p ⟨c, GradedLe.refl _⟩) (hface : ∀ e : D.below (D.cell c), τ (s e.1) = min (p e) γ)
    (hproper : ∀ e : D.below (D.cell c), s e.1 ≠ ⊤) (hvis : SelfVis (D.grade c) (s c)) :
    ∃ h, IsEndpoint (D.grade c) (fun e : D.below (D.cell c) ↦ s e.1) τ γ h ∧ ⊥ < h ∧ h ≠ ⊤ ∧
      SelfVis (D.grade c) h ∧ τ h = γ ∧ h ≤ s c ∧
      ∀ e : D.below (D.cell c), s e.1 < h → τ (s e.1) = γ → endpoint (D.grade c) (s e.1) = h :=
  exists_isEndpoint (c := ⟨c, GradedLe.refl _⟩)
    ⟨hbot, hmono, hbound, hpos, hcap, hface, hproper, hvis⟩

end OwnerLocalEndpoint

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.SlackCutPasting
section _Consolidated_004

/-! # Pasting with one grade of slack

A monotone operation fixing a cut commutes with capped pasting without input agreement
if it preserves the strict lower half of the cut. Visibility replacement has this property
when the cut is self-visible one grade higher than the thresholds in use.

This is a locality tool, not a general bountifulness theorem: sections must still be
constructed, and availability involves a choice of dominating controller. Separate
existential domination is not, by itself, preserved by coordinatewise pasting.

For actual respecting inputs, `paste_iff_high_controller_overlap` isolates the exact
availability condition. Unique graded indices suffice, but are not imposed on the
existing constructions, which genuinely have multiple cells at some indices. The
fixed repaired three-level scheme also pastes at slack cuts by its exact classification.

The extra visibility is essential for unrestricted operation commutation. It cannot
be substituted for the externally supplied cap in unrestricted bountifulness, nor
confused with the limit stage used for reduction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- Strict preservation below a fixed cut replaces the agreement hypothesis of
`map_paste_of_agree`. The two inputs here are arbitrary. -/
theorem map_paste_of_strict_cut {α : Type*} [LinearOrder α] {g q s : α}
    (f : α → α) (hf : Monotone f) (hg : f g = g)
    (hstrict : ∀ x, x < g → f x < g) :
    f (paste g q s) = paste g (f q) (f s) := by
  by_cases hq : q < g
  · rw [paste_of_lt hq, paste_of_lt (hstrict q hq)]
  · have hqg : g ≤ q := le_of_not_gt hq
    have hfg : g ≤ f q := hg ▸ hf hqg
    rw [paste_of_ge hqg, paste_of_ge hfg, hf.map_max, hg]

/-- Above the cut in both inputs, domination by a pasted controller is exactly an
overlap condition: its first value reaches the cut and its second dominates the source. -/
theorem paste_le_iff_high_overlap {α : Type*} [LinearOrder α] {g q s q' s' : α}
    (hq : g ≤ q) (hs : g < s) :
    paste g q s ≤ paste g q' s' ↔ g ≤ q' ∧ s ≤ s' := by
  rw [paste_of_ge hq, max_eq_right hs.le]
  unfold paste
  split_ifs <;> grind

/-- Replacement below a strictly higher visibility threshold cannot land on the cut. -/
theorem evr_lt_of_slack_cut {g x : ExtOrd} {K k i : ℕ}
    (hg : SelfVis (K + 1) g) (hk : k ≤ K) (hi : i ≤ k) (hx : x < g) :
    extVisibilityReplace x k i < g := by
  have hle : extVisibilityReplace x k i ≤ g :=
    extVisibilityReplace_le_of_le_selfVis hi (hg.mono (by omega)) hx.le
  refine lt_of_le_of_ne hle ?_
  intro heq
  by_cases hsame : extVisibilityReplace x k i = x
  · exact hx.ne (hsame.symm.trans heq)
  obtain ⟨a, rfl, ha⟩ := exists_of_extVisibilityReplace_ne hsame
  rw [extVisibilityReplace_of_finitePart_lt ha] at heq
  have hfp := (selfVis_ofOrd_iff.mp (heq.symm ▸ hg))
  rw [finitePart_limitPart_add_nat] at hfp
  omega

/-- One grade of slack makes every bounded replacement commute with the paste, with
no agreement of its two inputs. Bottom and top cuts are included. -/
theorem evr_paste_of_slack {g q s : ExtOrd} {K k i : ℕ}
    (hg : SelfVis (K + 1) g) (hk : k ≤ K) (hi : i ≤ k) :
    extVisibilityReplace (paste g q s) k i =
      paste g (extVisibilityReplace q k i) (extVisibilityReplace s k i) := by
  apply map_paste_of_strict_cut _ (fun _ _ h => evr_mono h hi)
  · exact evr_eq_self_of_selfVis (hg.mono (by omega)) i
  · intro x hx
    exact evr_lt_of_slack_cut hg hk hi hx

/-- The useful part of controller capping, with the bottom-controller case included:
an exact shifter with bounded-threshold commutation and all-threshold bottom propagation. -/
theorem exists_exact_capped_shifter {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    (hmax : ∀ d, grade d ≤ grade c) (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) :
    ∃ τ : ExtOrd → ExtOrd, τ ⊥ = ⊥ ∧ Monotone τ ∧
      (∀ d, τ (E d) = min (p d) (p c)) ∧
      (∀ x k i, k ≤ grade c → i ≤ k →
        τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i) ∧
      (∀ x, τ x = ⊥ → ∀ k i, i ≤ k → τ (extVisibilityReplace x k i) = ⊥) := by
  by_cases hb : p c = ⊥
  · refine ⟨fun _ => ⊥, rfl, monotone_const, ?_, ?_, ?_⟩
    · intro d
      simp only [hb, min_bot_right]
    · intro x k i _ _
      exact (extVisibilityReplace_bot k i).symm
    · intros
      rfl
  · obtain ⟨_, τ, _, _, hbot, hmono, _, _, _, hsrc, hcomm, hprop⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    exact ⟨τ, hbot, hmono, hsrc, hcomm, hprop⟩

/-- Two actual controller localities paste to a full faithful locality at a slack cut.
This includes clause 5 at every threshold, not just a bounded check or a row equation.
No agreement between the two labellings is assumed. -/
theorem TransformsTo.paste_capped_of_slack {D : Type*} {grade : D → ℕ}
    {E q s : D → ExtOrd} {c : D} {g : ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c)
    (hqvis : SelfVis (grade c) (q c)) (hsvis : SelfVis (grade c) (s c))
    (hg : SelfVis (grade c + 1) g)
    (hq : TransformsTo grade E (fun d => min (q d) (q c)))
    (hs : TransformsTo grade E (fun d => min (s d) (s c))) :
    TransformsTo grade E (fun d => min (paste g (q d) (s d)) (paste g (q c) (s c))) := by
  obtain ⟨τq, hqb, hqm, hqs, hqc, hqp⟩ := exists_exact_capped_shifter hmax hqvis hq
  obtain ⟨τs, hsb, hsm, hss, hsc, hsp⟩ := exists_exact_capped_shifter hmax hsvis hs
  refine ⟨Transform.stepSuppressor (grade c), fun x => paste g (τq x) (τs x),
    Transform.stepSuppressor_antitone _, Transform.stepSuppressor_selfVis _, ?_, ?_, ?_, ?_⟩
  · dsimp only
    rw [hqb, hsb, paste_bot]
  · exact fun _ _ h => paste_mono (hqm h) (hsm h)
  · intro x k hact i hi
    dsimp only at hact ⊢
    by_cases hk : k ≤ grade c
    · rw [hqc x k i hk hi, hsc x k i hk hi, evr_paste_of_slack hg hk hi]
    · rw [Transform.stepSuppressor_of_gt (not_le.mp hk)] at hact
      have hb := le_bot_iff.mp hact
      rw [hb, extVisibilityReplace_bot]
      exact paste_coupling (fun h => hqp x h k i hi) (fun h => hsp x h k i hi) hb
  · intro d
    dsimp only
    rw [Transform.stepSuppressor_of_le (hmax d), min_top_right, hqs, hss, paste_min]

section Locality

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {q s : D.below BJ → ExtOrd}

/-- On an arbitrary scheme, all localities of two respecting labellings paste at a
slack cut. Availability of the pasted labelling is deliberately not asserted here. -/
theorem RespectsSemanticsBelow.locality_paste_of_slack
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g) (c : D.below BJ) :
    TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1) (sem.E c.1)
      (fun d => min (paste g (q (CellScheme.below.incl c d)) (s (CellScheme.below.incl c d)))
        (paste g (q c) (s c))) := by
  let c₀ : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hqvis : SelfVis (D.grade c.1) (q (CellScheme.below.incl c c₀)) :=
    (hq.orderly c).symm
  have hsvis : SelfVis (D.grade c.1) (s (CellScheme.below.incl c c₀)) :=
    (hs.orderly c).symm
  exact TransformsTo.paste_capped_of_slack (c := c₀) (fun d => d.2.2) hqvis hsvis
    (hg.mono (Nat.add_le_add_right c.2.2 1)) (hq.locality c) (hs.locality c)

/-- At a slack cut, the precise remaining law is overlap of high-controller sets.
The first labelling's availability handles sources below the cut and sources whose
second value is at most the cut. Only the high/high case needs a joint witness.
This is an equivalence on actual respecting inputs, not a scalar sufficiency assumption. -/
theorem RespectsSemanticsBelow.paste_iff_high_controller_overlap
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) ↔
      ∀ a b : D.below BJ, D.scope a.1 ⊆ D.scope b.1 → D.grade a.1 = D.grade b.1 →
        g ≤ q a → g < s a →
        ∃ c : D.below BJ, D.cell c.1 = D.cell b.1 ∧ g ≤ q c ∧ s a ≤ s c := by
  constructor
  · intro hp a b hab hgrade hqa hsa
    obtain ⟨c, hc, hle⟩ := hp.availability a b hab hgrade
    exact ⟨c, hc, (paste_le_iff_high_overlap hqa hsa).mp hle⟩
  · intro hoverlap
    refine ⟨?_, fun c => hq.locality_paste_of_slack hs hg c, ?_⟩
    · intro d
      exact (paste_visible (hg.mono (d.2.2.trans (Nat.le_succ _)))
        (hq.orderly d).symm (hs.orderly d).symm).symm
    · intro a b hab hgrade
      obtain ⟨c, hc, hqle⟩ := hq.availability a b hab hgrade
      by_cases hqa : q a < g
      · refine ⟨c, hc, ?_⟩
        calc
          paste g (q a) (s a) = paste g (q a) ⊥ := by rw [paste_of_lt hqa, paste_of_lt hqa]
          _ ≤ paste g (q c) (s c) := paste_mono hqle bot_le
      · have hga : g ≤ q a := le_of_not_gt hqa
        by_cases hsa : s a ≤ g
        · refine ⟨c, hc, ?_⟩
          rw [paste_of_ge hga, max_eq_left hsa, paste_of_ge (hga.trans hqle)]
          exact le_max_left _ _
        · obtain ⟨d, hd, hqd, hsd⟩ := hoverlap a b hab hgrade hga (lt_of_not_ge hsa)
          exact ⟨d, hd, (paste_le_iff_high_overlap hga (lt_of_not_ge hsa)).mpr ⟨hqd, hsd⟩⟩

/-- A common dominating controller for the two inputs supplies the remaining availability
law. This is an explicit sufficient condition, not inferred from separate availability. -/
theorem RespectsSemanticsBelow.paste_of_joint_domination
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g)
    (hjoint : ∀ a b : D.below BJ, D.scope a.1 ⊆ D.scope b.1 → D.grade a.1 = D.grade b.1 →
      ∃ c : D.below BJ, D.cell c.1 = D.cell b.1 ∧ q a ≤ q c ∧ s a ≤ s c) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) := by
  apply (hq.paste_iff_high_controller_overlap hs hg).mpr
  intro a b hab hgrade hqa _
  obtain ⟨c, hc, hqle, hsle⟩ := hjoint a b hab hgrade
  exact ⟨c, hc, hqa.trans hqle, hsle⟩

/-- If a graded index has at most one cell in the lower set, the two availability
witnesses must be the same cell. No uniqueness assumption is made elsewhere. -/
theorem RespectsSemanticsBelow.paste_of_index_injective
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g)
    (hinj : Function.Injective (fun d : D.below BJ => D.cell d.1)) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) := by
  apply hq.paste_of_joint_domination hs hg
  intro a b hab hgrade
  obtain ⟨c, hc, hqle⟩ := hq.availability a b hab hgrade
  obtain ⟨d, hd, hsle⟩ := hs.availability a b hab hgrade
  have hcd : c = d := hinj (hc.trans hd.symm)
  exact ⟨c, hc, hqle, hcd ▸ hsle⟩

end Locality

/-- On the fixed repaired three-level semantics, all seven-parameter legality laws
survive arbitrary pasting at a grade-four-visible cap. At a merely grade-three-visible
cap, use the shared-proper-probe theorem instead. -/
theorem legal_paste_of_slack {g v x₀ x₁ H z₁ z₂ w v' x₀' x₁' H' z₁' z₂' w' : ExtOrd}
    (L : Legal₃ v x₀ x₁ H z₁ z₂ w) (S : Legal₃ v' x₀' x₁' H' z₁' z₂' w')
    (hg : SelfVis 4 g) :
    Legal₃ (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H') (paste g z₁ z₁')
      (paste g z₂ z₂') (paste g w w') := by
  have hg1 : SelfVis 1 g := hg.mono (by decide)
  have hg2 : SelfVis 2 g := hg.mono (by decide)
  have hg3 : SelfVis 3 g := hg.mono (by decide)
  have htwo : Legal₂ (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H') := by
    refine ⟨paste_visible hg1 L.two.visP S.two.visP,
      paste_mono L.two.vle S.two.vle, paste_mono L.two.le01 S.two.le01,
      paste_coupling L.two.coup S.two.coup,
      paste_visible hg1 L.two.vis0 S.two.vis0, paste_visible hg1 L.two.vis1 S.two.vis1,
      paste_visible hg2 L.two.visH S.two.visH, paste_mono L.two.Hle S.two.Hle, ?_⟩
    rw [← paste_min]
    exact paste_visible hg2 L.two.vismin S.two.vismin
  refine ⟨htwo, paste_mono L.z12 S.z12, paste_mono L.z2x S.z2x,
    paste_mono L.z2w S.z2w, paste_mono L.wH S.wH,
    paste_visible hg3 L.vis1 S.vis1, paste_visible hg3 L.vis2 S.vis2,
    paste_visible hg3 L.visw S.visw, ?_, ?_, ?_,
    paste_coupling L.coup₃ S.coup₃, ?_⟩
  · rw [← paste_min]
    exact paste_visible hg3 L.vismin S.vismin
  · rw [L.orbit, S.orbit, ← evr_paste_of_slack hg (by decide) le_rfl, paste_min]
  · rw [← paste_min, evr_paste_of_slack hg (by decide) (by decide), L.fix, S.fix]
  · rw [← paste_min]
    exact paste_coupling L.coup₄ S.coup₄

/-- The fixed repaired scheme needs no shared-probe hypothesis at a slack cut;
its existing necessity and sufficiency theorems discharge availability as well. -/
theorem respectsR_paste_of_slack {q s : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hs : RespectsSemanticsBelow rowsR (Finset.univ, 3) s)
    (sc : D₂.below (Finset.univ, 3)) (hsc : IsProper sc.1) (hgrade : D₂.grade sc.1 = 1)
    (s1 : D₂.below (Finset.univ, 3)) (hs1 : IsProper s1.1) (hs1c : D₂.cell s1.1 = ({1}, 1))
    {g : ExtOrd} (hg : SelfVis 4 g) :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) (fun d => paste g (q d) (s d)) := by
  obtain ⟨Q, LQ⟩ := shape_legal_of_respectsR hq sc hsc hgrade s1 hs1 hs1c
  obtain ⟨S, LS⟩ := shape_legal_of_respectsR hs sc hsc hgrade s1 hs1 hs1c
  exact respects_of_shape₃ (legal_paste_of_slack LQ LS hg) (shape_paste Q S g)

/-- The slack assumption cannot be dropped from the operation-commutation theorem.
Here the cut is grade-three visible, but replacement reaches it from strictly below. -/
theorem evr_paste_boundary_counterexample :
    SelfVis 3 (ofOrd 3) ∧
      extVisibilityReplace (paste (ofOrd 3) (ofOrd 1) ⊤) 3 3 ≠
        paste (ofOrd 3) (extVisibilityReplace (ofOrd 1) 3 3) (extVisibilityReplace ⊤ 3 3) := by
  have h13 : ofOrd 1 < ofOrd 3 := by norm_num
  have hfp : finitePart (1 : Ordinal.{0}) < 3 := by
    simpa using (show finitePart ((1 : ℕ) : Ordinal.{0}) < 3 by
      rw [Value.finitePart_natCast]
      decide)
  have hr : extVisibilityReplace (ofOrd 1) 3 3 = ofOrd 3 := by
    have hl : limitPart (1 : Ordinal.{0}) = 0 := by simpa using Value.limitPart_natCast 1
    rw [extVisibilityReplace_of_finitePart_lt hfp]
    simp only [hl, zero_add, Nat.cast_ofNat]
  refine ⟨selfVis_ofOrd_iff.mpr ?_, ?_⟩
  · have hf3 : finitePart (3 : Ordinal.{0}) = 3 := by simpa using Value.finitePart_natCast 3
    exact hf3.ge
  · rw [paste_of_lt h13, hr, extVisibilityReplace_top, paste_of_ge le_rfl, max_eq_right le_top]
    exact ofOrd_ne_top 3

/-- Separate witnesses for existential domination need not survive a paste. This is
an order-theoretic regression, not a claim that these tuples respect some semantics. -/
theorem separate_domination_does_not_paste :
    let q : Fin 3 → ℕ := ![5, 5, 0]
    let s : Fin 3 → ℕ := ![6, 0, 6]
    (q 0 ≤ q 1 ∨ q 0 ≤ q 2) ∧ (s 0 ≤ s 1 ∨ s 0 ≤ s 2) ∧
      ¬ (paste 4 (q 0) (s 0) ≤ paste 4 (q 1) (s 1) ∨
        paste 4 (q 0) (s 0) ≤ paste 4 (q 2) (s 2)) := by
  decide

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.BranchAvailability
section _Consolidated_005

/-! # Branching availability and face-aware retuning

A complete, coded, consistent and bountiful binary scheme with two controllers at the
same graded index separates locality from availability. Its controller labels `a,b`
jointly dominate a proper label `max a b`.

Two actual respecting labellings have a non-respecting cellwise paste, even at a cut
with an extra grade of visibility and agreement on both proper cells. More strongly,
no output can preserve every accidentally agreeing coordinate and retain global capped
agreement. The protected collection in that no-go is not a face.

Face-aware retuning succeeds: change the unprotected controller choices along with the
proper value. `paste_retunes_attained_cover` is the index-independent order lemma; the
binary instance gives unrestricted bountifulness of this regression domain. It does not
assert semantic sufficiency for arbitrary controller families or solve mixed-row sections.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

/-- Retune an attained upper bound across any family of branches. No branch is chosen:
all are retuned, and any old maximizing branch attains the prescribed new value.
This is order algebra, not a semantic extension theorem for arbitrary row families. -/
theorem paste_retunes_attained_cover {I α : Type*} [LinearOrder α]
    {a : I → α} {g v v' : α} (hbound : ∀ i, a i ≤ v) (hattain : ∃ i, a i = v)
    (hagree : min v g = min v' g) :
    (∀ i, paste g (a i) v' ≤ v') ∧ (∃ i, paste g (a i) v' = v') ∧
      (∀ i, min (paste g (a i) v') g = min (a i) g) := by
  have hv : paste g v v' = v' := paste_eq_of_agree hagree
  refine ⟨fun i => ?_, ?_, fun i => paste_cap _ _ _⟩
  · exact (paste_mono (hbound i) le_rfl).trans_eq hv
  · obtain ⟨i, hi⟩ := hattain
    exact ⟨i, by rw [hi, hv]⟩

namespace BranchAvailability

def indices (d : Fin 5) : Finset (Fin 2) × ℕ :=
  match d.val with
  | 0 => ({0}, 1)
  | 1 => ({1}, 1)
  | 4 => (Finset.univ, 2)
  | _ => (Finset.univ, 1)

theorem binary_plan : Plan.IsPlan (Finset.univ : Finset (Fin 2))
    {∅, {0}, {1}, Finset.univ} := by
  apply Plan.IsPlan.step (a := 0) (b := 1)
    (Q := {∅, {1}}) (R := {∅, {0}}) (by decide) (by decide) (by decide)
  · convert Plan.IsPlan.singleton (1 : Fin 2) using 1
    decide
  · convert Plan.IsPlan.singleton (0 : Fin 2) using 1
    decide
  all_goals decide

/-- Two proper singletons, two competing full grade-one controllers, and a mute top. -/
abbrev scheme : CellScheme (ι := Fin 2) Finset.univ where
  plan := {∅, {0}, {1}, Finset.univ}
  isPlan := binary_plan
  card := 5
  cell := indices
  cell_mem := by decide

theorem complete : scheme.IsComplete := by
  intro BJ h
  have hlist : ∀ BJ ∈ Plan.gradedPlan scheme.plan, ∃ d : Fin 5, indices d = BJ := by decide
  exact hlist BJ h

/-- A positive source in block `n`, visible at grade one. -/
noncomputable def source (n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * n + 1)

theorem source_visible (n : ℕ) : SelfVis 1 (source n) := by
  unfold source
  rw [selfVis_ofOrd_iff]
  simpa using (finitePart_mul_add n 1).ge

theorem source_coded (n k : ℕ) : IsCodedLabel k (source n) :=
  Or.inr ⟨n, 1, by omega, by simp [source]⟩

noncomputable def row (c d : Fin 5) : ExtOrd :=
  match c.val with
  | 0 | 1 => source 1
  | 2 => if d.val = 3 then source 1 else source 2
  | 3 => if d.val = 2 then source 1 else source 2
  | _ => ⊥

private theorem row_cases (c d : Fin 5) :
    row c d = ⊥ ∨ row c d = source 1 ∨ row c d = source 2 := by
  fin_cases c <;> fin_cases d <;> simp [row]

private theorem lower_grade_one {c d : Fin 5} (hc : c ≠ 4)
    (hd : GradedLe (scheme.cell d) (scheme.cell c)) : scheme.grade d = 1 := by
  have h : ∀ c d : Fin 5, c ≠ 4 → GradedLe (scheme.cell d) (scheme.cell c) →
      scheme.grade d = 1 := by unfold GradedLe; decide
  exact h c d hc hd

/-- The two controller rows interchange their low source at the other controller. -/
noncomputable def rows : Semantics scheme where
  E c d := row c d.1
  orderly := by
    intro c ⟨d, hd⟩
    by_cases hc : c = 4
    · subst c
      exact (extVisibilityReplace_bot _ _).symm
    change row c d = extVisibilityReplace (row c d) (scheme.grade d) (scheme.grade d)
    rw [lower_grade_one hc hd]
    rcases row_cases c d with h | h | h
    · rw [h, extVisibilityReplace_bot]
    · rw [h]; exact (source_visible 1).symm
    · rw [h]; exact (source_visible 2).symm

theorem coded : rows.IsCoded := by
  intro c d
  change IsCodedLabel _ (row c d.1)
  rcases row_cases c d.1 with h | h | h
  · exact Or.inl h
  · rw [h]; exact source_coded _ _
  · rw [h]; exact source_coded _ _

/-- Two controller values and their common proper maximum; the top cell stays mute. -/
noncomputable def label (a b : ExtOrd) (d : Fin 5) : ExtOrd :=
  match d.val with
  | 0 | 1 => max a b
  | 2 => a
  | 3 => b
  | _ => ⊥

private theorem step_source_low {a b : ExtOrd} : stepShifter 2 a b (source 1) = a := by
  apply stepShifter_of_lt (ofOrd_ne_bot _)
  rw [ofOrd_lt_ofOrd]
  simp [Ordinal.mul_two]

private theorem step_source_high {a b : ExtOrd} : stepShifter 2 a b (source 2) = b := by
  apply stepShifter_of_ge
  exact ofOrd_le_ofOrd.mpr (le_self_add)

attribute [-simp] CellScheme.cell_eq in
/-- Every pair of visible controller labels gives an actual respecting labelling. -/
theorem label_respects {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    RespectsSemantics rows (label a b) := by
  have hm : SelfVis 1 (max a b) := by
    rcases le_total a b with h | h
    · simpa only [max_eq_right h] using hb
    · simpa only [max_eq_left h] using ha
  refine { orderly := ?_, locality := ?_, availability := ?_ }
  · intro d
    fin_cases d <;> simp_all [label, indices, CellScheme.grade, SelfVis]
  · intro c
    fin_cases c
    · apply (Witness.stepLimit 1 2 (le_refl (max a b)) hm hm).transformsTo
      intro ⟨d, hd⟩
      have heq : d = 0 := by
        have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
          unfold GradedLe; decide
        exact h d hd
      subst d
      simp [rows, row, label, CellScheme.grade, indices, gTop, step_source_low]
    · apply (Witness.stepLimit 1 2 (le_refl (max a b)) hm hm).transformsTo
      intro ⟨d, hd⟩
      have heq : d = 1 := by
        have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
          unfold GradedLe; decide
        exact h d hd
      subst d
      simp [rows, row, label, CellScheme.grade, indices, gTop, step_source_low]
    · apply (Witness.stepLimit 1 2 (min_le_left a b) (selfVis_min' ha hb) ha).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, scheme, indices, GradedLe,
        CellScheme.grade, gTop, step_source_low, step_source_high, min_comm]
    · apply (Witness.stepLimit 1 2 (min_le_right a b) (selfVis_min' ha hb) hb).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, scheme, indices, GradedLe,
        CellScheme.grade, gTop, step_source_low, step_source_high]
    · simpa [label] using (TransformsTo.to_bot
        (grade := fun d : scheme.below (scheme.cell 4) => scheme.grade d.1) (rows.E 4))
  · intro c d hs hg
    have hbound : ∀ c : Fin 5, label a b c ≤ max a b := by
      intro c; fin_cases c <;> simp [label]
    have hfull : ∃ e : Fin 5, scheme.cell e = (Finset.univ, 1) ∧
        label a b c ≤ label a b e := by
      rcases le_total a b with h | h
      · refine ⟨3, rfl, ?_⟩
        change label a b c ≤ b
        simpa only [max_eq_right h] using hbound c
      · refine ⟨2, rfl, ?_⟩
        change label a b c ≤ a
        simpa only [max_eq_left h] using hbound c
    fin_cases d
    · refine ⟨0, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]
    · refine ⟨1, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]
    · exact hfull
    · exact hfull
    · refine ⟨4, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]

private theorem consistent_of_label (c : Fin 5) {a b : ExtOrd}
    (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (heq : ∀ d : scheme.below (scheme.cell c), row c d.1 = label a b d.1) :
    RespectsSemanticsBelow rows (scheme.cell c) (rows.E c) := by
  have hfun : rows.E c = fun d => label a b d.1 := funext heq
  rw [hfun]
  exact (label_respects ha hb).toBelow _

attribute [-simp] CellScheme.cell_eq in
/-- The branching rows are consistent, not merely orderly source tables. -/
theorem consistent : rows.IsConsistent := by
  have h12 : source 1 ≤ source 2 := by
    apply ofOrd_le_ofOrd.mpr
    gcongr
    norm_num
  intro c
  fin_cases c
  · apply consistent_of_label 0 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
      unfold GradedLe; decide
    have hd0 := h d hd
    subst d
    simp [row, label]
  · apply consistent_of_label 1 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
      unfold GradedLe; decide
    have hd1 := h d hd
    subst d
    simp [row, label]
  · apply consistent_of_label 2 (source_visible 2) (source_visible 1)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 2) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 3 (source_visible 1) (source_visible 2)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 3) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 4 (a := ⊥) (b := ⊥) (extVisibilityReplace_bot _ _)
      (extVisibilityReplace_bot _ _)
    intro ⟨d, hd⟩
    fin_cases d <;> simp [row, label]

/-- Every respecting labelling must choose one of the two grade-one controllers. -/
theorem proper_le_some {p : Fin 5 → ExtOrd} (hp : RespectsSemantics rows p) :
    p 0 ≤ p 2 ∨ p 0 ≤ p 3 := by
  obtain ⟨e, he, hp⟩ := hp.availability 0 2 (Finset.subset_univ _) rfl
  have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
  rcases h e he with rfl | rfl
  · exact Or.inl hp
  · exact Or.inr hp

private theorem nat_visible {k n : ℕ} (h : k ≤ n) : SelfVis k (ofOrd (n : Ordinal)) := by
  rw [selfVis_ofOrd_iff, finitePart_natCast]
  exact h

noncomputable def num (n : ℕ) : ExtOrd := ofOrd (n : Ordinal)

@[local simp] private theorem num_le (m n : ℕ) : num m ≤ num n ↔ m ≤ n := by
  simp only [num, ofOrd_le_ofOrd, Nat.cast_le]

@[local simp] private theorem num_lt (m n : ℕ) : num m < num n ↔ m < n := by
  simp only [num, ofOrd_lt_ofOrd, Nat.cast_lt]

/-- Two actual respecting labellings with different availability witnesses. -/
noncomputable def first : Fin 5 → ExtOrd := label (num 5) (num 1)

noncomputable def second : Fin 5 → ExtOrd := label (num 6) (num 7)

theorem first_respects : RespectsSemantics rows first :=
  label_respects (nat_visible (by norm_num)) (nat_visible (by norm_num))

theorem second_respects : RespectsSemantics rows second :=
  label_respects (nat_visible (by norm_num)) (nat_visible (by norm_num))

/-- The pasting cut is strictly more visible than either active controller needs. -/
theorem cut_visible : SelfVis 3 (num 4) := nat_visible (by norm_num)

/-- All localities of the failing paste still hold: availability is the only obstruction. -/
theorem pasted_locality (c : Fin 5) :
    TransformsTo (fun d : scheme.below (scheme.cell c) => scheme.grade d.1)
      (rows.E c) (fun d => min (paste (num 4) (first d.1) (second d.1))
        (paste (num 4) (first c) (second c))) := by
  have hall : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
    unfold GradedLe; decide
  exact (first_respects.toBelow (Finset.univ, 2)).locality_paste_of_slack
    (second_respects.toBelow (Finset.univ, 2)) cut_visible ⟨c, hall c⟩

/-- Actual respecting inputs can lose availability under a slack-cut paste. -/
theorem not_respects_paste :
    ¬ RespectsSemantics rows (fun d => paste (num 4) (first d) (second d)) := by
  intro h
  have hh := proper_le_some h
  norm_num [first, second, label, paste, min_def, max_def] at hh

/-- No alternative output can preserve *all* accidentally agreeing coordinates. This
set of protected coordinates is not a face, so this is not a bountifulness no-go. -/
theorem no_universal_agreement_preservation :
    ¬ ∃ r : Fin 5 → ExtOrd, RespectsSemantics rows r ∧
      (∀ d, min (r d) (num 4) = min (first d) (num 4)) ∧
      (∀ d, min (first d) (num 4) = min (second d) (num 4) → r d = second d) := by
  rintro ⟨r, hr, hcap, hlit⟩
  have h0 : r 0 = num 7 := by
    have := hlit 0 (by norm_num [first, second, label, min_def, max_def])
    simpa [second, label, max_def] using this
  have h2 : r 2 = num 6 := hlit 2 (by norm_num [first, second, label, min_def, max_def])
  have h3 : r 3 = num 1 := by
    have h := hcap 3
    have h14 : num 1 < num 4 := by simp
    have hmin : min (r 3) (num 4) = num 1 := by simpa [first, label, min_def] using h
    have hlow : r 3 < num 4 := by grind
    simpa only [min_eq_left hlow.le] using hmin
  have h := proper_le_some hr
  rw [h0, h2, h3] at h
  norm_num at h

/-- A maximum of branches can be retuned uniformly without preserving the unprotected
section's branch choices. Valid for an arbitrary linear order, including endpoint cuts. -/
theorem max_retune {α : Type*} [LinearOrder α] {g a b v : α}
    (h : min (max a b) g = min v g) :
    max (paste g a v) (paste g b v) = v := by
  have hm : max (paste g a v) (paste g b v) = paste g (max a b) v := by
    rcases le_total a b with hab | hba
    · rw [max_eq_right hab, max_eq_right (paste_mono hab le_rfl)]
    · rw [max_eq_left hba, max_eq_left (paste_mono hba le_rfl)]
  rw [hm, paste_eq_of_agree h]

/-- A proper value agreeing below the cut has a respecting extension. Only the face is
prescribed; the free controllers are chosen jointly to retain their maximum. -/
theorem face_retune {g a b v : ExtOrd} (hg : SelfVis 1 g)
    (ha : SelfVis 1 a) (hb : SelfVis 1 b) (hv : SelfVis 1 v)
    (h : min (max a b) g = min v g) :
    ∃ r : Fin 5 → ExtOrd, RespectsSemantics rows r ∧ r 0 = v ∧ r 1 = v ∧
      ∀ d, min (r d) g = min (label a b d) g := by
  refine ⟨label (paste g a v) (paste g b v),
    label_respects (paste_visible hg ha hv) (paste_visible hg hb hv), ?_, ?_, ?_⟩
  · exact max_retune h
  · exact max_retune h
  · intro d
    fin_cases d <;> simp [label, max_retune h, h, paste_cap]

def low (j : ℕ) (hj : 1 ≤ j) (d : Fin 4) : scheme.below (Finset.univ, j) :=
  ⟨d.castSucc, Finset.subset_univ _, by
    have h : ∀ d : Fin 4, scheme.grade d.castSucc = 1 := by decide
    exact (h d).le.trans hj⟩

/-- On every full lower set containing grade one, these are all respecting labellings. -/
theorem shape {j : ℕ} (hj : 1 ≤ j) {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) :
    ∀ d, q d = label (q (low j hj 2)) (q (low j hj 3)) d.1 := by
  have hproper : ∀ i : Fin 2,
      q (low j hj (Fin.castAdd 2 i)) = max (q (low j hj 2)) (q (low j hj 3)) := by
    intro i
    have h2 : q (low j hj 2) ≤ q (low j hj (Fin.castAdd 2 i)) := by
      exact hq.ge_of_row_eq_diag (low j hj 2)
        ⟨Fin.castAdd 3 i, ⟨Finset.subset_univ _, by fin_cases i <;> exact le_rfl⟩⟩
        (by fin_cases i <;> rfl) (by fin_cases i <;> exact le_rfl)
    have h3 : q (low j hj 3) ≤ q (low j hj (Fin.castAdd 2 i)) := by
      exact hq.ge_of_row_eq_diag (low j hj 3)
        ⟨Fin.castAdd 3 i, ⟨Finset.subset_univ _, by fin_cases i <;> exact le_rfl⟩⟩
        (by fin_cases i <;> rfl) (by fin_cases i <;> exact le_rfl)
    apply le_antisymm _ (max_le h2 h3)
    obtain ⟨e, he, hv⟩ := hq.availability (low j hj (Fin.castAdd 2 i)) (low j hj 2)
      (Finset.subset_univ _) (by fin_cases i <;> rfl)
    have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
    rcases h e.1 he with h | h
    · have heq : e = low j hj 2 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_left _ _)
    · have heq : e = low j hj 3 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_right _ _)
  intro ⟨d, hd⟩
  fin_cases d
  · exact hproper 0
  · exact hproper 1
  · rfl
  · rfl
  · obtain ⟨g, σ, _, _, hb, _, _, he⟩ := hq.locality ⟨4, hd⟩
    have hh := he ⟨4, GradedLe.refl _⟩
    change min (q ⟨4, hd⟩) (q ⟨4, hd⟩) = min (σ ⊥) (g 2) at hh
    change q ⟨4, hd⟩ = ⊥
    simpa only [min_self, hb, min_bot_left] using hh

/-- The exact whole-domain classification used by the discovery script. -/
theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics rows p ↔ SelfVis 1 (p 2) ∧ SelfVis 1 (p 3) ∧
      p = label (p 2) (p 3) := by
  constructor
  · intro hp
    refine ⟨(hp.orderly 2).symm, (hp.orderly 3).symm, ?_⟩
    funext d
    have hd : GradedLe (scheme.cell d) (Finset.univ, 2) := by
      have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
        unfold GradedLe; decide
      exact h d
    exact shape (by decide) (hp.toBelow (Finset.univ, 2)) ⟨d, hd⟩
  · rintro ⟨ha, hb, he⟩
    rw [he]
    exact label_respects ha hb

private theorem singleton_lift (i : Fin 2) {j : ℕ} (hj : 1 ≤ j)
    (h : GradedLe (scheme.cell (Fin.castAdd 3 i)) (Finset.univ, j))
    (p : scheme.below (scheme.cell (Fin.castAdd 3 i)) → ExtOrd)
    (q : scheme.below (Finset.univ, j) → ExtOrd) (g : ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i)) p)
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) (hg : SelfVis j g)
    (hagree : ∀ d, min (q (CellScheme.below.mono h d)) g = min (p d) g) :
    ∃ q', RespectsSemanticsBelow rows (Finset.univ, j) q' ∧
      (∀ d, min (q' d) g = min (q d) g) ∧
      (∀ d, q' (CellScheme.below.mono h d) = p d) := by
  let d0 : scheme.below (scheme.cell (Fin.castAdd 3 i)) := ⟨Fin.castAdd 3 i, GradedLe.refl _⟩
  have hv : SelfVis 1 (p d0) := by
    have hh := (hp.orderly d0).symm
    fin_cases i <;> exact hh
  have ha : SelfVis 1 (q (low j hj 2)) := (hq.orderly _).symm
  have hb : SelfVis 1 (q (low j hj 3)) := (hq.orderly _).symm
  have hcap : min (max (q (low j hj 2)) (q (low j hj 3))) g = min (p d0) g := by
    have hh := hagree d0
    rw [shape hj hq] at hh
    fin_cases i <;> exact hh
  obtain ⟨r, hr, h0, h1, hcapr⟩ := face_retune (hg.mono hj) ha hb hv hcap
  refine ⟨fun d => r d.1, hr.toBelow _, ?_, ?_⟩
  · intro d
    rw [shape hj hq d]
    exact hcapr d.1
  · intro ⟨d, hd⟩
    have heq : d = Fin.castAdd 3 i := by
      have ht : ∀ i : Fin 2, ∀ d : Fin 5,
          GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i)) → d = Fin.castAdd 3 i := by
        unfold GradedLe; decide
      exact ht i d hd
    subst d
    fin_cases i
    · exact h0
    · exact h1

/-- The regression scheme is bountiful. The availability failure of the universal paste
does not prevent a face-sensitive extension, even at bottom or top caps. -/
theorem bountiful : rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q g hp hq hg hagree
  have hc : ∀ CI ∈ Plan.gradedPlan scheme.plan, ∀ BJ ∈ Plan.gradedPlan scheme.plan,
      GradedLe CI BJ → CI ≠ BJ →
      (CI = scheme.cell 0 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 1 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 2 ∧ BJ = scheme.cell 4) := by
    unfold GradedLe
    decide
  rcases hc CI hCI BJ hBJ h hne with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
  · exact singleton_lift 0 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 0 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hg hagree
  · exact bountiful_full_scope rows h p q g hp hq hg hagree

/-- A complete, sharply coded, consistent and bountiful domain with branching availability. -/
noncomputable def domain : SemScheme 2 :=
  ⟨scheme, rows, coded, consistent, bountiful, complete⟩

end BranchAvailability

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ControllerOrderCover
section _Consolidated_006

/-! # Opposite source orders in a jointly lawful controller family

A fixed controller cannot expose opposite orders of one pair of sources in two
labellings. A bottom/nonbottom split also requires different source blocks. These
are necessary conditions, not a sufficiency test for arbitrary rows.

The binary example has two fixed controllers with opposite source orders. Every
pair of grade-one-visible proper values extends, with locality at BOTH controllers.
The controller seeing the larger value has the larger cap; the other controller
sees the capped, constant target. The rows do not depend on the input labelling.
The example does not construct mixed rows over arbitrary input semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

/-- At a maximal-grade controller, strict capped targets require strict source order,
even if the two observed cells have different grades. -/
theorem TransformsTo.source_lt_of_capped_lt {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    (hlt : min (p d) (p c) < min (p e) (p c)) : E d < E e := by
  obtain ⟨τ, _, hm, hs, _, _⟩ := exists_exact_capped_shifter hmax hvis h
  apply lt_of_not_ge
  intro he
  have hh := hm he
  rw [hs, hs] at hh
  exact (not_le_of_gt hlt) hh

/-- No one fixed row can expose a strict pair in opposite orders in two faithful
controller localities. The caps and witnesses may differ. -/
theorem TransformsTo.no_capped_order_reversal {D : Type*} {grade : D → ℕ}
    {E p q : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hpvis : SelfVis (grade c) (p c)) (hqvis : SelfVis (grade c) (q c))
    (hp : TransformsTo grade E (fun x => min (p x) (p c)))
    (hq : TransformsTo grade E (fun x => min (q x) (q c)))
    (hpord : min (p d) (p c) < min (p e) (p c)) :
    ¬ min (q e) (q c) < min (q d) (q c) := by
  intro hqord
  exact (asymm (TransformsTo.source_lt_of_capped_lt hmax hpvis hp hpord))
    (TransformsTo.source_lt_of_capped_lt hmax hqvis hq hqord)

/-- Splitting a source equality only inside its old block cannot expose a
bottom/nonbottom distinction. This uses clause 5 at every threshold. -/
theorem TransformsTo.source_blocks_ne_of_capped_bot {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    (hd : min (p d) (p c) = ⊥) (he : min (p e) (p c) ≠ ⊥) :
    blockFloor (E d) ≠ blockFloor (E e) := by
  obtain ⟨τ, _, _, hs, _, hb⟩ := exists_exact_capped_shifter hmax hvis h
  intro hblock
  have hh := bot_of_same_block hb hblock ((hs d).trans hd)
  exact he ((hs e).symm.trans hh)

namespace ControllerOrderCover

def indices (d : Fin 5) : Finset (Fin 2) × ℕ :=
  match d.val with
  | 0 => ({0}, 1)
  | 1 => ({1}, 1)
  | 4 => (Finset.univ, 2)
  | _ => (Finset.univ, 1)

/-- The same binary support plan as the branching-availability regression. -/
abbrev scheme : CellScheme (ι := Fin 2) Finset.univ where
  plan := BranchAvailability.scheme.plan
  isPlan := BranchAvailability.scheme.isPlan
  card := 5
  cell := indices
  cell_mem := by decide

theorem complete : scheme.IsComplete := by
  intro BJ h
  have hc : ∀ BJ ∈ Plan.gradedPlan scheme.plan, ∃ d : Fin 5, indices d = BJ := by decide
  exact hc BJ h

open BranchAvailability (source source_visible source_coded)

/-- Ascending at controller 2, descending at controller 3. The other controller is
always read at the lower source, so both row equations can hold simultaneously. -/
noncomputable def row (c d : Fin 5) : ExtOrd :=
  match c.val with
  | 0 | 1 => source 1
  | 2 => if d.val = 0 ∨ d.val = 3 then source 1 else source 2
  | 3 => if d.val = 1 ∨ d.val = 2 then source 1 else source 2
  | _ => ⊥

private theorem lower_grade_one {c d : Fin 5} (hc : c ≠ 4)
    (hd : GradedLe (scheme.cell d) (scheme.cell c)) : scheme.grade d = 1 := by
  have h : ∀ c d : Fin 5, c ≠ 4 → GradedLe (scheme.cell d) (scheme.cell c) →
      scheme.grade d = 1 := by unfold GradedLe; decide
  exact h c d hc hd

private theorem row_cases (c d : Fin 5) :
    row c d = ⊥ ∨ row c d = source 1 ∨ row c d = source 2 := by
  fin_cases c <;> fin_cases d <;> simp [row]

/-- The source rows are fixed before either proper value is supplied. -/
noncomputable def rows : Semantics scheme where
  E c d := row c d.1
  orderly := by
    intro c ⟨d, hd⟩
    by_cases hc : c = 4
    · subst c
      exact (extVisibilityReplace_bot _ _).symm
    change row c d = extVisibilityReplace (row c d) (scheme.grade d) (scheme.grade d)
    rw [lower_grade_one hc hd]
    rcases row_cases c d with h | h | h
    · rw [h, extVisibilityReplace_bot]
    · rw [h]; exact (source_visible 1).symm
    · rw [h]; exact (source_visible 2).symm

theorem coded : rows.IsCoded := by
  intro c d
  change IsCodedLabel _ (row c d.1)
  rcases row_cases c d.1 with h | h | h
  · exact Or.inl h
  · rw [h]; exact source_coded _ _
  · rw [h]; exact source_coded _ _

/-- Both proper labels are free; each is copied at the oppositely named controller. -/
noncomputable def label (a b : ExtOrd) (d : Fin 5) : ExtOrd :=
  match d.val with
  | 0 | 3 => a
  | 1 | 2 => b
  | _ => ⊥

private theorem step_low {a b : ExtOrd} : stepShifter 2 a b (source 1) = a := by
  apply stepShifter_of_lt (ofOrd_ne_bot _)
  rw [ofOrd_lt_ofOrd]
  simp [Ordinal.mul_two]

private theorem step_high {a b : ExtOrd} : stepShifter 2 a b (source 2) = b := by
  apply stepShifter_of_ge
  exact ofOrd_le_ofOrd.mpr (le_self_add)

attribute [-simp] CellScheme.cell_eq in
/-- Every visible pair has a section with all faithful localities and availability.
Bottom and literal top are allowed independently in either coordinate. -/
theorem label_respects {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    RespectsSemantics rows (label a b) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    fin_cases d <;> simp_all [label, indices, CellScheme.grade, SelfVis]
  · intro c
    fin_cases c
    · apply (Witness.stepLimit 1 2 (le_refl a) ha ha).transformsTo
      intro ⟨d, hd⟩
      have hc : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
        unfold GradedLe; decide
      have he := hc d hd
      subst d
      simp [rows, row, label, CellScheme.grade, indices, gTop, step_low]
    · apply (Witness.stepLimit 1 2 (le_refl b) hb hb).transformsTo
      intro ⟨d, hd⟩
      have hc : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
        unfold GradedLe; decide
      have he := hc d hd
      subst d
      simp [rows, row, label, CellScheme.grade, indices, gTop, step_low]
    · apply (Witness.stepLimit 1 2 (min_le_right a b) (selfVis_min' ha hb) hb).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, indices, GradedLe,
        CellScheme.grade, gTop, step_low, step_high]
    · apply (Witness.stepLimit 1 2 (min_le_left a b) (selfVis_min' ha hb) ha).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, indices, GradedLe,
        CellScheme.grade, gTop, step_low, step_high, min_comm]
    · simpa [label] using (TransformsTo.to_bot
        (grade := fun d : scheme.below (scheme.cell 4) => scheme.grade d.1) (rows.E 4))
  · intro c d hs hg
    let pick : Fin 5 → Fin 5 := fun c =>
      match c.val with
      | 0 => 3
      | 1 => 2
      | _ => c
    have geom : ∀ c d : Fin 5, scheme.scope c ⊆ scheme.scope d →
        scheme.grade c = scheme.grade d → c = d ∨ scheme.cell (pick c) = scheme.cell d := by
      decide
    rcases geom c d hs hg with rfl | he
    · exact ⟨c, rfl, le_rfl⟩
    · refine ⟨pick c, he, ?_⟩
      have hl : label a b (pick c) = label a b c := by fin_cases c <;> rfl
      rw [hl]

private theorem consistent_of_label (c : Fin 5) {a b : ExtOrd}
    (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (heq : ∀ d : scheme.below (scheme.cell c), row c d.1 = label a b d.1) :
    RespectsSemanticsBelow rows (scheme.cell c) (rows.E c) := by
  have hfun : rows.E c = fun d => label a b d.1 := funext heq
  rw [hfun]
  exact (label_respects ha hb).toBelow _

attribute [-simp] CellScheme.cell_eq in
/-- Both opposite-order controllers are consistent against each other. -/
theorem consistent : rows.IsConsistent := by
  intro c
  fin_cases c
  · apply consistent_of_label 0 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
      unfold GradedLe; decide
    have he := h d hd
    subst d
    rfl
  · apply consistent_of_label 1 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
      unfold GradedLe; decide
    have he := h d hd
    subst d
    rfl
  · apply consistent_of_label 2 (source_visible 1) (source_visible 2)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 2) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 3 (source_visible 2) (source_visible 1)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 3) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 4 (a := ⊥) (b := ⊥) (extVisibilityReplace_bot _ _)
      (extVisibilityReplace_bot _ _)
    intro ⟨d, hd⟩
    fin_cases d <;> rfl

/-- The two prescribed proper labels are realized literally in one fixed semantics. -/
theorem prescribed_pair_section {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    ∃ p : Fin 5 → ExtOrd, RespectsSemantics rows p ∧ p 0 = a ∧ p 1 = b :=
  ⟨label a b, label_respects ha hb, rfl, rfl⟩

/-- The ascending controller dominates both probes exactly in the ascending case. -/
theorem ascending_dominates_iff (a b : ExtOrd) : max a b ≤ label a b 2 ↔ a ≤ b := by
  change max a b ≤ b ↔ a ≤ b
  simp only [max_le_iff, le_refl, and_true]

/-- The descending controller dominates both probes exactly in the descending case. -/
theorem descending_dominates_iff (a b : ExtOrd) : max a b ≤ label a b 3 ↔ b ≤ a := by
  change max a b ≤ a ↔ b ≤ a
  simp only [max_le_iff, le_refl, true_and]

/-- Requiring both opposite controllers to dominate both probes would lose the
independent-pair property. In the actual section the smaller controller is capped low. -/
theorem both_dominate_iff (a b : ExtOrd) :
    (max a b ≤ label a b 2 ∧ max a b ≤ label a b 3) ↔ a = b := by
  rw [ascending_dominates_iff, descending_dominates_iff]
  exact le_antisymm_iff.symm

/-- The two capped probe equations and availability force coordinate copies.
No ordinal arithmetic or visibility assumption is needed for this order calculation. -/
theorem cap_pair_shape {α : Type*} [LinearOrder α] {a b u v : α}
    (hub : u ≤ b) (hva : v ≤ a)
    (h0 : min a u = min v u) (h1 : min b v = min u v)
    (ha : a ≤ max u v) (hb : b ≤ max u v) : u = b ∧ v = a := by
  grind

def low (j : ℕ) (hj : 1 ≤ j) (d : Fin 4) : scheme.below (Finset.univ, j) :=
  ⟨d.castSucc, Finset.subset_univ _, by
    have h : ∀ d : Fin 4, scheme.grade d.castSucc = 1 := by decide
    exact (h d).le.trans hj⟩

/-- Every respecting full labelling has precisely the two free proper coordinates.
The copies are forced by locality AND availability, not by graded-index equality. -/
theorem shape {j : ℕ} (hj : 1 ≤ j) {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) :
    ∀ d, q d = label (q (low j hj 0)) (q (low j hj 1)) d.1 := by
  have h2 : q (low j hj 2) ≤ q (low j hj 1) :=
    hq.ge_of_row_eq_diag (low j hj 2)
      ⟨1, by change GradedLe (scheme.cell 1) (scheme.cell 2); unfold GradedLe; decide⟩ rfl le_rfl
  have h3 : q (low j hj 3) ≤ q (low j hj 0) :=
    hq.ge_of_row_eq_diag (low j hj 3)
      ⟨0, by change GradedLe (scheme.cell 0) (scheme.cell 3); unfold GradedLe; decide⟩ rfl le_rfl
  have h0 : min (q (low j hj 0)) (q (low j hj 2)) =
      min (q (low j hj 3)) (q (low j hj 2)) :=
    hq.probe_eq_of_row_eq (low j hj 2)
      ⟨0, by change GradedLe (scheme.cell 0) (scheme.cell 2); unfold GradedLe; decide⟩
      ⟨3, GradedLe.refl _⟩ rfl rfl
  have h1 : min (q (low j hj 1)) (q (low j hj 3)) =
      min (q (low j hj 2)) (q (low j hj 3)) :=
    hq.probe_eq_of_row_eq (low j hj 3)
      ⟨1, by change GradedLe (scheme.cell 1) (scheme.cell 3); unfold GradedLe; decide⟩
      ⟨2, GradedLe.refl _⟩ rfl rfl
  have hav : ∀ i : Fin 2, q (low j hj (Fin.castAdd 2 i)) ≤
      max (q (low j hj 2)) (q (low j hj 3)) := by
    intro i
    obtain ⟨e, he, hv⟩ := hq.availability (low j hj (Fin.castAdd 2 i)) (low j hj 2)
      (Finset.subset_univ _) (by fin_cases i <;> rfl)
    have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
    rcases h e.1 he with h | h
    · have heq : e = low j hj 2 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_left _ _)
    · have heq : e = low j hj 3 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_right _ _)
  obtain ⟨hu, hv⟩ := cap_pair_shape h2 h3 h0 h1 (hav 0) (hav 1)
  intro ⟨d, hd⟩
  fin_cases d
  · rfl
  · rfl
  · exact hu
  · exact hv
  · obtain ⟨g, σ, _, _, hb, _, _, he⟩ := hq.locality ⟨4, hd⟩
    have hh := he ⟨4, GradedLe.refl _⟩
    change min (q ⟨4, hd⟩) (q ⟨4, hd⟩) = min (σ ⊥) (g 2) at hh
    change q ⟨4, hd⟩ = ⊥
    simpa only [min_self, hb, min_bot_left] using hh

/-- An exact unrestricted-ordinal characterization, including independent bottom/top values. -/
theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics rows p ↔ SelfVis 1 (p 0) ∧ SelfVis 1 (p 1) ∧
      p = label (p 0) (p 1) := by
  constructor
  · intro hp
    refine ⟨(hp.orderly 0).symm, (hp.orderly 1).symm, ?_⟩
    funext d
    have hd : GradedLe (scheme.cell d) (Finset.univ, 2) := by
      have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
        unfold GradedLe; decide
      exact h d
    exact shape (by decide) (hp.toBelow (Finset.univ, 2)) ⟨d, hd⟩
  · rintro ⟨ha, hb, he⟩
    rw [he]
    exact label_respects ha hb

private theorem singleton_lift (i : Fin 2) {j : ℕ} (hj : 1 ≤ j)
    (h : GradedLe (scheme.cell (Fin.castAdd 3 i)) (Finset.univ, j))
    (p : scheme.below (scheme.cell (Fin.castAdd 3 i)) → ExtOrd)
    (q : scheme.below (Finset.univ, j) → ExtOrd) (g : ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i)) p)
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q)
    (hagree : ∀ d, min (q (CellScheme.below.mono h d)) g = min (p d) g) :
    ∃ q', RespectsSemanticsBelow rows (Finset.univ, j) q' ∧
      (∀ d, min (q' d) g = min (q d) g) ∧
      (∀ d, q' (CellScheme.below.mono h d) = p d) := by
  let d0 : scheme.below (scheme.cell (Fin.castAdd 3 i)) :=
    ⟨Fin.castAdd 3 i, GradedLe.refl _⟩
  have hv : SelfVis 1 (p d0) := by
    have hh := (hp.orderly d0).symm
    fin_cases i <;> exact hh
  have hsingle : ∀ d : scheme.below (scheme.cell (Fin.castAdd 3 i)), d.1 = Fin.castAdd 3 i := by
    intro d
    have ht : ∀ i : Fin 2, ∀ d : Fin 5,
        GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i)) → d = Fin.castAdd 3 i := by
      unfold GradedLe; decide
    exact ht i d.1 d.2
  have ha : SelfVis 1 (q (low j hj 0)) := (hq.orderly _).symm
  have hb : SelfVis 1 (q (low j hj 1)) := (hq.orderly _).symm
  have hc := hagree d0
  fin_cases i
  · refine ⟨fun d => label (p d0) (q (low j hj 1)) d.1,
      (label_respects hv hb).toBelow _, ?_, ?_⟩
    · intro ⟨d, hd⟩
      rw [shape hj hq ⟨d, hd⟩]
      fin_cases d <;> first | exact hc.symm | rfl
    · intro d
      have he : d = d0 := Subtype.ext (hsingle d)
      subst d
      rfl
  · refine ⟨fun d => label (q (low j hj 0)) (p d0) d.1,
      (label_respects ha hv).toBelow _, ?_, ?_⟩
    · intro ⟨d, hd⟩
      rw [shape hj hq ⟨d, hd⟩]
      fin_cases d <;> first | exact hc.symm | rfl
    · intro d
      have he : d = d0 := Subtype.ext (hsingle d)
      subst d
      rfl

/-- Arbitrary singleton-face retuning is coordinatewise; full-scope grade extension is
the generic theorem. In particular the example is genuinely bountiful. -/
theorem bountiful : rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q g hp hq hg hagree
  have hc : ∀ CI ∈ Plan.gradedPlan scheme.plan, ∀ BJ ∈ Plan.gradedPlan scheme.plan,
      GradedLe CI BJ → CI ≠ BJ →
      (CI = scheme.cell 0 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 1 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 2 ∧ BJ = scheme.cell 4) := by
    unfold GradedLe
    decide
  rcases hc CI hCI BJ hBJ h hne with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
  · exact singleton_lift 0 (by decide) h p q g hp hq hagree
  · exact singleton_lift 0 (by decide) h p q g hp hq hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hagree
  · exact bountiful_full_scope rows h p q g hp hq hg hagree

/-- One fixed legal domain realizes either proper ordering, not a row chosen per input. -/
noncomputable def domain : SemScheme 2 :=
  ⟨scheme, rows, coded, consistent, bountiful, complete⟩

end ControllerOrderCover

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.ControllerPrefixFamily
section _Consolidated_007

/-! # A prefix-organized family of six controller rows

Three independent grade-one probes admit six strict orders. A controller is an
order, and its cross-entry at another controller is their first divergence.
All rows are fixed in advance. One sorted order supplies every controller label
coherently, including ties; choosing their largest caps independently fails.

This module verifies the joint row layer with actual faithful transformations.
It does not provide a support plan, arbitrary inherited rows, or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace ControllerPrefixFamily

/-- The six permutations, in lexicographic order. -/
def order : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![0, 2, 1], ![1, 0, 2], ![1, 2, 0], ![2, 0, 1], ![2, 1, 0]]

/-- The inverse position map for each order. -/
def position : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![0, 2, 1], ![1, 0, 2], ![2, 0, 1], ![1, 2, 0], ![2, 1, 0]]

/-- Zero-based first divergence; the last level is used on the diagonal. -/
def overlap (p q : Fin 6) : Fin 3 :=
  if p = q then 2 else if order p 0 = order q 0 then 1 else 0

def probe (i : Fin 3) : Fin 9 := Fin.castAdd 6 i
def controller (p : Fin 6) : Fin 9 := ⟨p.val + 3, by omega⟩

/-- Proper sources use their position; cross-controller sources use the prefix. -/
def rank (p : Fin 6) (d : Fin 9) : Fin 3 :=
  if h : d.val < 3 then position p ⟨d.val, h⟩ else overlap p ⟨d.val - 3, by omega⟩

theorem order_position (p : Fin 6) (i : Fin 3) : order p (position p i) = i := by decide +revert
theorem rank_probe (p : Fin 6) (i : Fin 3) : rank p (probe i) = position p i := by decide +revert
theorem rank_diagonal (p : Fin 6) : rank p (controller p) = 2 := by decide +revert
theorem rank_at_order (p : Fin 6) (i : Fin 3) : rank p (probe (order p i)) = i := by
  decide +revert
theorem inventory_exhaustive (d : Fin 9) : (∃ i, d = probe i) ∨ ∃ p, d = controller p := by
  decide +revert

/-- The finite prefix identity supplies every capped source readback. -/
theorem rank_capped_readback (p q : Fin 6) (d : Fin 9) :
    min (rank q d) (rank q (controller p)) =
      min (rank q (probe (order p (rank p d)))) (rank q (controller p)) := by decide +revert

/-- All three capped output levels are ordered, even when the uncapped orders differ. -/
theorem rank_capped_mono (p q : Fin 6) :
    Monotone (fun i => min (rank q (probe (order p i))) (rank q (controller p))) := by
  decide +revert

open BranchAvailability (source source_visible source_coded)

/-- Three separated source blocks, not three offsets inside one block. -/
noncomputable def row (p : Fin 6) (d : Fin 9) : ExtOrd := source ((rank p d).val + 1)

theorem row_visible (p : Fin 6) (d : Fin 9) : SelfVis 1 (row p d) := source_visible _
theorem row_coded (p : Fin 6) (d : Fin 9) : IsCodedLabel 1 (row p d) := source_coded _ _

/-- A monotone list of three visible levels, read through one chosen order. -/
noncomputable def label (q : Fin 6) (v : Fin 3 → ExtOrd) (d : Fin 9) : ExtOrd := v (rank q d)

noncomputable def threeStep (v : Fin 3 → ExtOrd) (a : ExtOrd) : ExtOrd :=
  max (stepShifter 2 (v 0) (v 1) a) (stepShifter 3 (v 0) (v 2) a)

theorem threeStep_witness {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) : Witness (gTop 1) (threeStep v) :=
  (Witness.stepLimit 1 2 (hm (by decide : (0 : Fin 3) ≤ 1)) (hv 0) (hv 1)).max
    (Witness.stepLimit 1 3 (hm (by decide : (0 : Fin 3) ≤ 2)) (hv 0) (hv 2))

private theorem source_lt_cut {i n : ℕ} (h : i < n) :
    source i < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
  change ofOrd (Ordinal.omega0 * (i : Ordinal) + 1) < _
  have hi : (i : Ordinal.{0}) < (n : Ordinal.{0}) := by exact_mod_cast h
  apply ofOrd_lt_ofOrd.mpr
  simpa only [Nat.cast_one] using code_add_lt_mul hi 1

private theorem source_ge_cut {i n : ℕ} (h : n ≤ i) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ source i := by
  apply ofOrd_le_ofOrd.mpr
  exact ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (by exact_mod_cast h)).trans (le_self_add)

theorem threeStep_source {v : Fin 3 → ExtOrd} (hm : Monotone v) (i : Fin 3) :
    threeStep v (source (i.val + 1)) = v i := by
  fin_cases i
  · change threeStep v (source 1) = v 0
    rw [threeStep,
      stepShifter_of_lt (show source 1 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 1 < 2)),
      stepShifter_of_lt (show source 1 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 1 < 3)),
      max_self]
  · change threeStep v (source 2) = v 1
    rw [threeStep, stepShifter_of_ge (source_ge_cut (by decide : 2 ≤ 2)),
      stepShifter_of_lt (show source 2 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 2 < 3)),
      max_eq_left (hm (by decide : (0 : Fin 3) ≤ 1))]
  · change threeStep v (source 3) = v 2
    rw [threeStep, stepShifter_of_ge (source_ge_cut (by decide : 2 ≤ 3)),
      stepShifter_of_ge (source_ge_cut (by decide : 3 ≤ 3)),
      max_eq_right (hm (by decide : (1 : Fin 3) ≤ 2))]

/-- Every controller has a full faithful witness on all nine entries. -/
theorem label_locality (p q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) :
    TransformsTo (fun _ : Fin 9 => 1) (row p)
      (fun d => min (label q v d) (label q v (controller p))) := by
  let w : Fin 3 → ExtOrd := fun i => v (min (rank q (probe (order p i))) (rank q (controller p)))
  have hw : Monotone w := hm.comp (rank_capped_mono p q)
  apply (threeStep_witness hw (fun i => hv _)).transformsTo
  intro d
  rw [show row p d = source ((rank p d).val + 1) from rfl, threeStep_source hw]
  simp only [gTop, ite_eq_left (le_refl 1), min_eq_left le_top]
  change min (v (rank q d)) (v (rank q (controller p))) =
    v (min (rank q (probe (order p (rank p d)))) (rank q (controller p)))
  rw [← hm.map_min, rank_capped_readback]

/-- The chosen controller dominates every entry, not just the proper probes. -/
theorem label_dominated (q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v) (d : Fin 9) :
    label q v d ≤ label q v (controller q) := by
  unfold label
  rw [rank_diagonal]
  exact hm (by omega)

/-- The joint row-layer predicate: all localities, with alternatives only for
probe availability. This is not a complete cell-scheme interface. -/
def Joint (p : Fin 9 → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧
  (∀ c, TransformsTo (fun _ : Fin 9 => 1) (row c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ i, ∃ c, p (probe i) ≤ p (controller c)

theorem label_joint (q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) : Joint (label q v) :=
  ⟨fun _ => hv _, fun p => label_locality p q hm hv,
    fun i => ⟨q, label_dominated q hm (probe i)⟩⟩

/-- Every triple has a weakly sorted order; ties may be resolved in more than one way. -/
theorem exists_sorted_order (a : Fin 3 → ExtOrd) :
    ∃ q : Fin 6, Monotone (fun i => a (order q i)) := by
  have hs : ∃ q : Fin 6, a (order q 0) ≤ a (order q 1) ∧ a (order q 1) ≤ a (order q 2) := by
    rcases le_total (a 0) (a 1) with h01 | h10
    · rcases le_total (a 1) (a 2) with h12 | h21
      · exact ⟨0, h01, h12⟩
      · rcases le_total (a 0) (a 2) with h02 | h20
        · exact ⟨1, h02, h21⟩
        · exact ⟨4, h20, h01⟩
    · rcases le_total (a 0) (a 2) with h02 | h20
      · exact ⟨2, h10, h02⟩
      · rcases le_total (a 1) (a 2) with h12 | h21
        · exact ⟨3, h12, h20⟩
        · exact ⟨5, h21, h10⟩
  obtain ⟨q, h01, h12⟩ := hs
  have h02 := h01.trans h12
  refine ⟨q, ?_⟩
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp_all

/-- Three arbitrary visible proper values have a simultaneous section through
the entire fixed family, including bottom and literal top in any coordinate. -/
theorem exists_joint_section (a : Fin 3 → ExtOrd) (ha : ∀ i, SelfVis 1 (a i)) :
    ∃ p, Joint p ∧ ∀ i, p (probe i) = a i := by
  obtain ⟨q, hm⟩ := exists_sorted_order a
  refine ⟨label q (fun i => a (order q i)), label_joint q hm (fun i => ha _), ?_⟩
  intro i
  change a (order q (rank q (probe i))) = a i
  rw [rank_probe, order_position]

private theorem source_mono : Monotone (fun i : Fin 3 => source (i.val + 1)) := by
  intro i j hij
  apply ofOrd_le_ofOrd.mpr
  apply add_le_add_left
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (by exact_mod_cast (show i.val + 1 ≤ j.val + 1 by omega))

/-- Every source row itself satisfies every other row's locality and probe
availability. This is mutual consistency of the nine-entry row layer. -/
theorem rows_joint (q : Fin 6) : Joint (row q) :=
  label_joint q source_mono (fun _ => source_visible _)

/-- A controller's diagonal shares its source with the last proper probe in its
order. Thus its label cannot exceed all the proper labels. -/
theorem Joint.controller_le_probe {p : Fin 9 → ExtOrd} (hp : Joint p) (c : Fin 6) :
    p (controller c) ≤ p (probe (order c 2)) := by
  obtain ⟨g, σ, _, _, _, _, _, he⟩ := hp.2.1 c
  have hrow : row c (controller c) = row c (probe (order c 2)) := by
    unfold row; rw [rank_diagonal, rank_at_order]
  have hc := he (controller c)
  have hd := he (probe (order c 2))
  dsimp only at hc hd
  rw [min_self, hrow, ← hd] at hc
  exact hc.le.trans (min_le_left _ _)

/-- Probe availability supplies a controller dominating the entire nine-entry
labelling, because every other controller is below its own last proper probe. -/
theorem Joint.exists_dominator {p : Fin 9 → ExtOrd} (hp : Joint p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨i, hi⟩ := Finite.exists_max (fun i : Fin 3 => p (probe i))
  obtain ⟨q, hq⟩ := hp.2.2 i
  refine ⟨q, fun d => ?_⟩
  rcases inventory_exhaustive d with ⟨j, rfl⟩ | ⟨c, rfl⟩
  · exact (hi j).trans hq
  · exact (hp.controller_le_probe c).trans ((hi _).trans hq)

/-- A dominating controller determines every entry through one ordered list.
This is necessity from actual faithful localities, not assumed scalar laws. -/
theorem Joint.exists_shape {p : Fin 9 → ExtOrd} (hp : Joint p) :
    ∃ q v, Monotone v ∧ (∀ i, SelfVis 1 (v i)) ∧ p = label q v := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  obtain ⟨τ, _, hm, hr, _, _⟩ := exists_exact_capped_shifter
    (grade := fun _ : Fin 9 => 1) (c := controller q)
    (fun _ => le_refl 1) (hp.1 _) (hp.2.1 q)
  have hr' : ∀ d, τ (row q d) = p d := by
    intro d
    rw [hr, min_eq_left (hq d)]
  let v : Fin 3 → ExtOrd := fun i => p (probe (order q i))
  have hv : ∀ i, v i = τ (source (i.val + 1)) := by
    intro i
    dsimp only [v]
    rw [← hr' (probe (order q i))]
    unfold row
    rw [rank_at_order]
  refine ⟨q, v, ?_, fun i => hp.1 _, ?_⟩
  · intro i j hij
    rw [hv i, hv j]
    exact hm (source_mono hij)
  · funext d
    change p d = v (rank q d)
    rw [hv, ← hr' d]
    rfl

/-- The row layer is exactly the union of six ordered branches. No uniqueness
of the branch, and no logical extension-spectrum theorem, is asserted. -/
theorem joint_iff (p : Fin 9 → ExtOrd) : Joint p ↔
    ∃ q v, Monotone v ∧ (∀ i, SelfVis 1 (v i)) ∧ p = label q v := by
  constructor
  · exact Joint.exists_shape
  · rintro ⟨q, v, hm, hv, rfl⟩
    exact label_joint q hm hv

/-- The individually maximal proper-probe caps at `(⊥, ⊥, a)` are not a joint
section: the first and third controllers cannot both expose `a`. -/
theorem independent_caps_not_joint {a : ExtOrd} (ha : a ≠ ⊥) :
    ¬ Joint ![⊥, ⊥, a, a, ⊥, a, ⊥, ⊥, ⊥] := by
  intro hp
  obtain ⟨g, σ, _, _, _, _, _, he⟩ := hp.2.1 0
  have h0 := he (probe 0)
  have h2 := he (controller 2)
  change min ⊥ a = min (σ (source 1)) (g 1) at h0
  change min a a = min (σ (source 1)) (g 1) at h2
  rw [min_self, ← h0, min_eq_left bot_le] at h2
  exact ha h2

/-- Equal proper probes do not force equal auxiliary sections. Arbitrarily
choosing a new sorting convention can therefore lose existing capped data. -/
theorem distinct_tied_sections {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (hab : a < b) : ∃ p q, Joint p ∧ Joint q ∧
      (∀ i, p (probe i) = q (probe i)) ∧ p ≠ q := by
  let v : Fin 3 → ExtOrd := ![a, a, b]
  have hm : Monotone v := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [v, hab.le]
  have hv : ∀ i, SelfVis 1 (v i) := by
    intro i; fin_cases i <;> assumption
  refine ⟨label 0 v, label 2 v, label_joint 0 hm hv, label_joint 2 hm hv, ?_, ?_⟩
  · intro i; fin_cases i <;> rfl
  · intro he
    have hh := congrFun he (controller 0)
    change b = a at hh
    exact (ne_of_lt hab) hh.symm

end ControllerPrefixFamily
end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.FreeDiagonal
section _Consolidated_008

/-! # A free diagonal beyond a finite source inventory

Normalize an actual maximal-grade controller locality to its capped shifter, then take
its maximum with a bottom-to-high step at a fresh limit block. This retains all old
capped targets literally and assigns any larger self-visible value to the new diagonal.
The old cap may be bottom; the new value may be top. Clause 5 holds at every threshold.

The new source is chosen from the finite coded source inventory before the labelling,
locality witness, or desired high value. This is a row extension only: it establishes
neither joint consistency with other controller rows nor availability or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace FreeDiagonal

/-- Normalized witnesses are closed under pointwise minimum as well as maximum.
The normalization is essential to this proof: below `K` both guards are automatic;
above `K` a bottom output of either factor propagates through replacement. -/
theorem min_witness {σ τ : ExtOrd → ExtOrd} {K : ℕ}
    (hσ : Witness (gTop K) σ) (hτ : Witness (gTop K) τ) :
    Witness (gTop K) (fun x => min (σ x) (τ x)) where
  anti := hσ.anti
  vis := hσ.vis
  bot := by rw [hσ.bot, hτ.bot, min_self]
  mono := fun _ _ h => min_le_min (hσ.mono h) (hτ.mono h)
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ K
    · have hm : Monotone (fun a => extVisibilityReplace a k i) := fun _ _ h => evr_mono h hi
      rw [hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
        hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi, hm.map_min]
    · rw [gTop_of_gt (not_le.mp hk)] at hact
      have hzero := le_bot_iff.mp hact
      rw [hzero, extVisibilityReplace_bot]
      rcases le_total (σ x) (τ x) with h | h
      · have hσb : σ x = ⊥ := by rwa [min_eq_left h] at hzero
        rw [hσ.clause5 x k (by rw [hσb]; exact bot_le) i hi, hσb,
          extVisibilityReplace_bot, min_bot_left]
      · have hτb : τ x = ⊥ := by rwa [min_eq_right h] at hzero
        rw [hτ.clause5 x k (by rw [hτb]; exact bot_le) i hi, hτb,
          extVisibilityReplace_bot, min_bot_right]

/-- A small proof-producing grammar for witness synthesis. There is deliberately no
composition constructor: composition of faithful transformations is not assumed. -/
inductive Circuit (ι : Type*) where
  | atom : ι → Circuit ι
  | meet : Circuit ι → Circuit ι → Circuit ι
  | join : Circuit ι → Circuit ι → Circuit ι

/-- Interpret a circuit as a pointwise minimum/maximum formula in the chosen shifters. -/
noncomputable def Circuit.eval {ι : Type*} (f : ι → ExtOrd → ExtOrd) :
    Circuit ι → ExtOrd → ExtOrd
  | .atom i => f i
  | .meet a b => fun x => min (a.eval f x) (b.eval f x)
  | .join a b => fun x => max (a.eval f x) (b.eval f x)

/-- Every circuit of normalized faithful atoms is faithful, at every threshold.
An external search need only supply the expression; the atoms and this theorem are
checked in Lean. Row readback and joint controller obligations remain separate. -/
theorem Circuit.witness {ι : Type*} {K : ℕ} {f : ι → ExtOrd → ExtOrd}
    (hf : ∀ i, Witness (gTop K) (f i)) (e : Circuit ι) :
    Witness (gTop K) (e.eval f) := by
  induction e with
  | atom i => exact hf i
  | meet _ _ ha hb => exact min_witness ha hb
  | join _ _ ha hb => exact ha.max hb

/-- With the normalized suppressor, clipping the shifter at a visible value preserves
the full witness. This is not an assertion about arbitrary suppressors. -/
theorem clip_witness {τ : ExtOrd → ExtOrd} {K : ℕ} {C : ExtOrd}
    (hτ : Witness (gTop K) τ) (hC : SelfVis K C) :
    Witness (gTop K) (fun x => min (τ x) C) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [hτ.bot, min_bot_left]
  mono := fun _ _ h => min_le_min (hτ.mono h) le_rfl
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ K
    · have hm : Monotone (fun a => extVisibilityReplace a k i) := fun _ _ h => evr_mono h hi
      rw [hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
        hm.map_min, evr_eq_self_of_selfVis (hC.mono hk)]
    · rw [gTop_of_gt (not_le.mp hk)] at hact
      by_cases hCb : C = ⊥
      · simp only [hCb, min_bot_right, extVisibilityReplace_bot]
      · have hxb : τ x = ⊥ := by
          rcases le_total (τ x) C with h | h
          · rwa [min_eq_left h, le_bot_iff] at hact
          · exact False.elim (hCb (le_bot_iff.mp (by rwa [min_eq_right h] at hact)))
        rw [hτ.clause5 x k (by rw [hxb]; exact bot_le) i hi, hxb,
          extVisibilityReplace_bot, min_bot_left, extVisibilityReplace_bot]

/-- Add a high tail at a limit block, without changing the old bottom fibre below it. -/
noncomputable def shifter (τ : ExtOrd → ExtOrd) (n : ℕ) (U : ExtOrd) : ExtOrd → ExtOrd :=
  fun x => max (τ x) (stepShifter n ⊥ U x)

/-- No nonbottom hypothesis is needed: the added step can start a new nonbottom block. -/
theorem witness {τ : ExtOrd → ExtOrd} {K n : ℕ} {U : ExtOrd}
    (hτ : Witness (gTop K) τ) (hU : SelfVis K U) :
    Witness (gTop K) (shifter τ n U) :=
  hτ.max (Witness.stepLimit K n bot_le (by exact extVisibilityReplace_bot K K) hU)

theorem shifter_below {τ : ExtOrd → ExtOrd} {n : ℕ} {U x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * (n : Ordinal))) : shifter τ n U x = τ x := by
  by_cases hb : x = ⊥
  · simp only [hb, shifter, stepShifter_bot, max_bot_right]
  · rw [shifter, stepShifter_of_lt hb hx, max_bot_right]

theorem shifter_above {τ : ExtOrd → ExtOrd} {n : ℕ} {U x : ExtOrd}
    (hx : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ x) (hbound : τ x ≤ U) :
    shifter τ n U x = U := by
  rw [shifter, stepShifter_of_ge hx, max_eq_right hbound]

/-- A source at the controller grade, in a block beyond the old inventory. -/
def source (K n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * (n : Ordinal) + K)

theorem source_coded (K n : ℕ) : IsCodedLabel K (source K n) :=
  Or.inr ⟨n, K, by omega, rfl⟩

theorem source_visible (K n : ℕ) : SelfVis K (source K n) := by
  rw [source, selfVis_ofOrd_iff, finitePart_mul_add]

theorem limit_le_source (K n : ℕ) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ source K n :=
  ofOrd_le_ofOrd.mpr le_self_add

/-- Every finite coded inventory lies below a limit block chosen without target data. -/
theorem exists_limit_above {D : Type*} [Finite D] {K : ℕ} (E : D → ExtOrd)
    (hE : ∀ d, IsCodedLabel K (E d)) :
    ∃ n : ℕ, 0 < n ∧ ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
  classical
  let _ := Fintype.ofFinite D
  have hlocal : ∀ d, ∃ n : ℕ, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
    intro d
    rcases hE d with hb | ⟨i, j, _, he⟩
    · exact ⟨1, hb ▸ bot_lt_ofOrd _⟩
    · refine ⟨i + 1, ?_⟩
      rw [he, ofOrd_lt_ofOrd]
      exact code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self i)) j
  choose n hn using hlocal
  refine ⟨Finset.univ.sup n + 1, Nat.zero_lt_succ _, ?_⟩
  intro d
  apply (hn d).trans_le
  apply ofOrd_le_ofOrd.mpr
  exact mul_le_mul_right (Nat.cast_le.mpr
    ((Finset.le_sup (Finset.mem_univ d)).trans (Nat.le_succ _)))
    _

/-- Adjoin one fresh coordinate. Old coordinates are not identified or reordered. -/
def append {D α : Type*} (f : D → α) (x : α) : Option D → α
  | none => x
  | some d => f d

/-- At a source-only cutoff, an actual controller locality extends with arbitrary larger
visible diagonal. The retained outputs are the old capped targets, not uncapped labels
that might have exceeded the old controller. -/
theorem transforms_append {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    {n : ℕ} {U : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis (grade c) U) (hCU : p c ≤ U) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (p d) (p c)) U) := by
  obtain ⟨τ, hτ, hbound, hsrc⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  apply (witness (n := n) hτ hU).transformsTo
  rintro (_ | d)
  · change U = min (shifter τ n U (source (grade c) n)) (gTop (grade c) (grade c))
    rw [shifter_above (limit_le_source _ _) ((hbound _).trans hCU),
      gTop_of_le le_rfl, min_top_right]
  · change min (p d) (p c) = min (shifter τ n U (E d)) (gTop (grade c) (grade d))
    rw [shifter_below (hcut d), hsrc, gTop_of_le (hmax d), min_top_right]

/-- The diagonal can also move downward. Then the old targets are recapped at the new
value; they are not claimed literal above it. This permits an inactive controller to
hide distinctions rather than forcing every controller to remain high. -/
theorem transforms_append_recapped {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    {n : ℕ} {U : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis (grade c) U) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (min (p d) (p c)) U) U) := by
  have hid (a b : ExtOrd) : min (min a U) (min b U) = min (min a b) U := by grind
  have hlocal : TransformsTo grade E (fun d => min (min (p d) U) (min (p c) U)) := by
    simpa only [hid] using TransformsTo.capped hmax hU hloc
  simpa only [hid] using
    transforms_append hmax (selfVis_min hvis hU) hlocal hcut hU (min_le_right _ _)

/-- Relative lifting for this single row has an explicit high value: the maximum of
the previous high and the retuned old cap. Agreement at the old controller suffices for
agreement at the new diagonal. No visibility of the external agreement cap is needed.
This is not scheme bountifulness: other controller localities and availability remain. -/
theorem relative_lift {D : Type*} {grade : D → ℕ} {E p q : D → ExtOrd} {c : D}
    {n : ℕ} {V γ : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hV : SelfVis (grade c) V) (hqV : q c ≤ V)
    (hagree : ∀ d, min (min (p d) (p c)) γ = min (min (q d) (q c)) γ) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (p d) (p c)) (max V (p c))) ∧
    ∀ d, min (append (fun d => min (p d) (p c)) (max V (p c)) d) γ =
      min (append (fun d => min (q d) (q c)) V d) γ := by
  refine ⟨transforms_append hmax hvis hloc hcut (selfVis_max hV hvis)
    (le_max_right _ _), ?_⟩
  rintro (_ | d)
  · change min (max V (p c)) γ = min V γ
    have hc : min (p c) γ = min (q c) γ := by simpa only [min_self] using hagree c
    have hdom : min (p c) γ ≤ min V γ := hc ▸ min_le_min hqV le_rfl
    grind
  · exact hagree d

/-- With a bottom old row, a fresh limit block still permits an arbitrary visible high,
including top. A bottom-preserving in-block raise alone cannot do this. -/
theorem bottom_prefix {D : Type*} {grade : D → ℕ} {E : D → ExtOrd} {K n : ℕ} {U : ExtOrd}
    (hmax : ∀ d, grade d ≤ K)
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis K U) :
    TransformsTo (append grade K) (append E (source K n)) (append (fun _ => ⊥) U) := by
  apply (Witness.stepLimit K n bot_le (selfVis_bot K) hU).transformsTo
  rintro (_ | d)
  · change U = min (stepShifter n ⊥ U (source K n)) (gTop K K)
    rw [stepShifter_of_ge (limit_le_source _ _), gTop_of_le le_rfl, min_top_right]
  · change ⊥ = min (stepShifter n ⊥ U (E d)) (gTop K (grade d))
    rw [gTop_of_le (hmax d), min_top_right]
    by_cases hb : E d = ⊥
    · rw [hb, stepShifter_bot]
    · exact (stepShifter_of_lt hb (hcut d)).symm

/-- The exposed `ω+1` probe keeps its compulsory `ω+2` orbit point, but a diagonal
in the next block is unrestricted above `ω+2`. This uses the same fixed sources
for every high value, including top. -/
theorem omega_one_regression {U : ExtOrd} (hU : SelfVis 2 U)
    (hle : ofOrd (Ordinal.omega0 + 2) ≤ U) :
    TransformsTo (fun i : Fin 3 => if i = 0 then 1 else 2)
      ![ofOrd (Ordinal.omega0 + 1), ofOrd 2, source 2 2]
      ![ofOrd (Ordinal.omega0 + 1), ofOrd 2, U] := by
  let C : ExtOrd := ofOrd (Ordinal.omega0 + 2)
  have hC : SelfVis 2 C := by
    simpa only [source, Nat.cast_one, mul_one, Nat.cast_ofNat, C] using source_visible 2 1
  have hw := witness (n := 2) (clip_witness (witness_id 2) hC) hU
  have hlow : ofOrd (Ordinal.omega0 + 1) < ofOrd (Ordinal.omega0 * (2 : ℕ)) := by
    simpa only [Nat.cast_one, mul_one, Nat.cast_ofNat] using
      ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by decide : 1 < 2)) 1)
  have htwo : ofOrd (2 : Ordinal) < ofOrd (Ordinal.omega0 * (2 : ℕ)) := by
    simpa only [Nat.cast_zero, mul_zero, zero_add, Nat.cast_ofNat] using
      ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by decide : 0 < 2)) 2)
  have hlowC : ofOrd (Ordinal.omega0 + 1) ≤ C := by
    apply ofOrd_le_ofOrd.mpr
    exact add_le_add_right (by norm_num : (1 : Ordinal) ≤ 2) _
  have htwoC : ofOrd (2 : Ordinal) ≤ C := by
    apply ofOrd_le_ofOrd.mpr
    exact le_add_self
  apply hw.transformsTo
  intro i
  fin_cases i
  · change ofOrd (Ordinal.omega0 + 1) =
      min (shifter (fun x => min x C) 2 U (ofOrd (Ordinal.omega0 + 1))) (gTop 2 1)
    rw [shifter_below hlow, min_eq_left hlowC, gTop_of_le (by decide), min_top_right]
  · change ofOrd (2 : Ordinal) =
      min (shifter (fun x => min x C) 2 U (ofOrd (2 : Ordinal))) (gTop 2 2)
    rw [shifter_below htwo, min_eq_left htwoC, gTop_of_le le_rfl, min_top_right]
  · change U = min (shifter (fun x => min x C) 2 U (source 2 2)) (gTop 2 2)
    rw [shifter_above (τ := fun x => min x C) (limit_le_source 2 2)
        ((min_le_right (source 2 2) C).trans hle),
      gTop_of_le le_rfl, min_top_right]

/-- Quantifier order: one fixed sharply coded source extension serves every actual
controller-capped input and every larger visible high. Bottom and top are included.
This uniformity is for one row, not for a jointly consistent controller family. -/
theorem exists_fixed_extension {D : Type*} [Finite D] (grade : D → ℕ) (E : D → ExtOrd)
    (c : D) (hmax : ∀ d, grade d ≤ grade c)
    (hE : ∀ d, IsCodedLabel (grade c) (E d))
    (ho : ∀ d, SelfVis (grade d) (E d)) :
    ∃ n : ℕ, 0 < n ∧
      (∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal))) ∧
      (∀ d, IsCodedLabel (grade c) (append E (source (grade c) n) d)) ∧
      (∀ d, SelfVis (append grade (grade c) d) (append E (source (grade c) n) d)) ∧
      ∀ (p : D → ExtOrd), SelfVis (grade c) (p c) →
        TransformsTo grade E (fun d => min (p d) (p c)) →
        ∀ U, SelfVis (grade c) U → p c ≤ U →
          TransformsTo (append grade (grade c)) (append E (source (grade c) n))
            (append (fun d => min (p d) (p c)) U) := by
  obtain ⟨n, hn, hcut⟩ := exists_limit_above E hE
  refine ⟨n, hn, hcut, ?_, ?_, ?_⟩
  · rintro (_ | d)
    · exact source_coded _ _
    · exact hE d
  · rintro (_ | d)
    · exact source_visible _ _
    · exact ho d
  · intro p hvis hloc U hU hCU
    exact transforms_append hmax hvis hloc hcut hU hCU

end FreeDiagonal

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.AmbientGradeCharts
section _Consolidated_009

/-! # Arbitrary ambients represented grade by grade

Availability promotes each label to a full-scope controller at the same grade.
Taking a maximum among those finitely many controllers yields one controller
dominating the entire grade. Normalizing its actual locality witness then reads
that grade exactly, and all lower grades capped at its own label. This strengthens
the per-cell availability observation in `Knight/Producer.lean` to an exact
grade-by-grade representation on arbitrary lower domains, without assuming a
bountiful scheme or that the ambient is one of its semantic rows.

At an external cap, a grade is frozen if its maximum lies strictly below the
cap. Otherwise any replacement maximum must be a controller whose *old* label
already reaches the cap. The eligible set is preserved exactly. These facts do
not assume a designated controller stays maximal, nor that one controller
dominates labels at other grades.

The charts are extracted from respect, not a converse characterization of it.
Recombining or changing charts still requires every controller locality and
availability. In particular their shifters are not asserted bottom-reflecting,
and no unrestricted composition of faithful transformations is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.AmbientGradeCharts

open Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {q : D.below BJ → ExtOrd}

/-- A normalized witness at a controller dominating its own grade. -/
structure Chart (sem : Semantics D) (BJ : Finset ι × ℕ) (q : D.below BJ → ExtOrd)
    (k : ℕ) where
  owner : D.below BJ
  index : D.cell owner.1 = (BJ.1, k)
  dominates : ∀ d : D.below BJ, D.grade d.1 = k → q d ≤ q owner
  shift : ExtOrd → ExtOrd
  witness : Witness (gTop k) shift
  bounded : ∀ x, shift x ≤ q owner
  read : ∀ d : D.below (D.cell owner.1),
    shift (sem.E owner.1 d) = min (q (CellScheme.below.incl owner d)) (q owner)

namespace Chart

variable {k : ℕ} (C : Chart sem BJ q k)

theorem grade : D.grade C.owner.1 = k := congrArg Prod.snd C.index

/-- Every occurrence of grade at most `k` lies below this full-scope owner. -/
def occurrence (d : D.below BJ) (hd : D.grade d.1 ≤ k) : D.below (D.cell C.owner.1) :=
  ⟨d.1, by rw [C.index]; exact ⟨d.2.1, hd⟩⟩

theorem read_capped (d : D.below BJ) (hd : D.grade d.1 ≤ k) :
    C.shift (sem.E C.owner.1 (C.occurrence d hd)) = min (q d) (q C.owner) :=
  C.read (C.occurrence d hd)

/-- Exact readback on the owner's grade, including all its sibling controllers. -/
theorem read_grade (d : D.below BJ) (hd : D.grade d.1 = k) :
    C.shift (sem.E C.owner.1 (C.occurrence d hd.le)) = q d := by
  rw [C.read_capped, min_eq_left (C.dominates d hd)]

/-- If this grade's maximum reaches the external cap, its one witness recovers
the externally capped labels at every lower grade as well. -/
theorem read_under_cap {γ : ExtOrd} (hactive : γ ≤ q C.owner)
    (d : D.below BJ) (hd : D.grade d.1 ≤ k) :
    min (C.shift (sem.E C.owner.1 (C.occurrence d hd))) γ = min (q d) γ := by
  rw [C.read_capped, min_assoc, min_eq_right hactive]

/-- Different choices of maximizing controller yield the same maximum value. -/
theorem maximum_eq (C' : Chart sem BJ q k) : q C.owner = q C'.owner :=
  le_antisymm (C'.dominates C.owner C.grade) (C.dominates C'.owner C'.grade)

end Chart

/-- One full-scope controller suffices to make the maximizing set nonempty.
Availability, not a cross-grade domination assumption, supplies the final bound. -/
theorem exists_maximizer (hq : RespectsSemanticsBelow sem BJ q) {k : ℕ}
    (hfull : ∃ c : D.below BJ, D.cell c.1 = (BJ.1, k)) :
    ∃ c : D.below BJ, D.cell c.1 = (BJ.1, k) ∧
      ∀ d : D.below BJ, D.grade d.1 = k → q d ≤ q c := by
  classical
  let _ := Fintype.ofFinite (D.below BJ)
  let s := Finset.univ.filter (fun c : D.below BJ => D.cell c.1 = (BJ.1, k))
  have hs : s.Nonempty := by
    obtain ⟨c, hc⟩ := hfull
    exact ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩
  obtain ⟨c, hc, hmax⟩ := Finset.exists_max_image s q hs
  have hci : D.cell c.1 = (BJ.1, k) := (Finset.mem_filter.mp hc).2
  refine ⟨c, hci, ?_⟩
  intro d hd
  have hscope : D.scope d.1 ⊆ D.scope c.1 := by
    change D.scope d.1 ⊆ (D.cell c.1).1
    rw [hci]
    exact d.2.1
  have hgrade : D.grade d.1 = D.grade c.1 := hd.trans (congrArg Prod.snd hci).symm
  obtain ⟨e, he, hde⟩ := hq.availability d c hscope hgrade
  exact hde.trans (hmax e (Finset.mem_filter.mpr ⟨Finset.mem_univ _, he.trans hci⟩))

/-- Extract an actual bounded faithful witness; bottom and literal top need no exclusion. -/
theorem exists_chart (hq : RespectsSemanticsBelow sem BJ q) {k : ℕ}
    (hfull : ∃ c : D.below BJ, D.cell c.1 = (BJ.1, k)) :
    Nonempty (Chart sem BJ q k) := by
  obtain ⟨c, hc, hmax⟩ := exists_maximizer hq hfull
  let self : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  let p : D.below (D.cell c.1) → ExtOrd := fun d => q (CellScheme.below.incl c d)
  have hm : ∀ d : D.below (D.cell c.1), D.grade d.1 ≤ D.grade self.1 := fun d => d.2.2
  have hv : SelfVis (D.grade self.1) (p self) := (hq.orderly c).symm
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness hm hv (hq.locality c)
  have hg : D.grade self.1 = k := congrArg Prod.snd hc
  exact ⟨⟨c, hc, hmax, τ, hg ▸ hτ, hb, hr⟩⟩

/-- A complete lower domain has one such chart at every positive grade it contains. -/
theorem exists_chart_of_complete (hq : RespectsSemanticsBelow sem BJ q)
    (hD : D.IsComplete) (hBJ : BJ ∈ Plan.gradedPlan D.plan)
    {k : ℕ} (hk0 : 0 < k) (hk : k ≤ BJ.2) : Nonempty (Chart sem BJ q k) := by
  obtain ⟨c, hc⟩ := hD (BJ.1, k)
    (Plan.mem_gradedPlan.mpr ⟨(Plan.mem_gradedPlan.mp hBJ).1, hk0,
      hk.trans (Plan.mem_gradedPlan.mp hBJ).2.2⟩)
  apply exists_chart hq
  exact ⟨⟨c, by rw [hc]; exact ⟨Finset.Subset.refl _, hk⟩⟩, hc⟩

/-- No separate member-row assumption is needed to obtain the whole graded representation. -/
theorem exists_family (hq : RespectsSemanticsBelow sem BJ q)
    (hD : D.IsComplete) (hBJ : BJ ∈ Plan.gradedPlan D.plan) :
    Nonempty ((k : ℕ) → 0 < k → k ≤ BJ.2 → Chart sem BJ q k) :=
  ⟨fun _ hk0 hk => Classical.choice (exists_chart_of_complete hq hD hBJ hk0 hk)⟩

/-! ## Exact cap-preservation obligations -/

/-- The literal part of a cap equation; this statement also applies at cap top. -/
theorem eq_of_cap_below {a b γ : ExtOrd} (h : min a γ = min b γ) (hb : b < γ) : a = b := by
  rw [min_eq_left hb.le] at h
  have ha : a < γ := (min_lt_iff.mp (h.trans_lt hb)).resolve_right (lt_irrefl γ)
  rwa [min_eq_left ha.le] at h

theorem cap_reaches_iff {a b γ : ExtOrd} (h : min a γ = min b γ) : γ ≤ a ↔ γ ≤ b := by
  constructor
  · intro ha
    apply min_eq_right_iff.mp
    exact h.symm.trans (min_eq_right ha)
  · intro hb
    apply min_eq_right_iff.mp
    exact h.trans (min_eq_right hb)

/-- Preserving caps means keeping the strict lower part literal and the upper part above
the cap. It does not mean keeping all upper labels literal. -/
theorem cap_iff {a b γ : ExtOrd} : min a γ = min b γ ↔
    (b < γ → a = b) ∧ (γ ≤ b → γ ≤ a) := by
  constructor
  · intro h
    exact ⟨eq_of_cap_below h, (cap_reaches_iff h).mpr⟩
  · rintro ⟨hl, hu⟩
    rcases lt_or_ge b γ with hb | hb
    · rw [hl hb]
    · rw [min_eq_right hb, min_eq_right (hu hb)]

/-- Source-side cap agreement transfers through a monotone shifter once the
image of the source cap reaches the output cap. Bottom reflection is unnecessary
for this equation; no preservation of respect is asserted. -/
theorem map_cap_agreement {τ : ExtOrd → ExtOrd} (hτ : Monotone τ)
    {a b δ γ : ExtOrd} (hab : min a δ = min b δ) (hγ : γ ≤ τ δ) :
    min (τ a) γ = min (τ b) γ := by
  calc
    min (τ a) γ = min (τ (min a δ)) γ := by
      rw [hτ.map_min, min_assoc, min_eq_right hγ]
    _ = min (τ (min b δ)) γ := by rw [hab]
    _ = min (τ b) γ := by rw [hτ.map_min, min_assoc, min_eq_right hγ]

/-- A replacement shifter may grow above the source cut. Keeping the old prefix
literal suffices to preserve the output cap, even when the new output must exceed
the old shifter's global bound. This does not construct the replacement shifter. -/
theorem map_cap_agreement_of_prefix {τ υ : ExtOrd → ExtOrd}
    (hτ : Monotone τ) (hυ : Monotone υ) {a b δ γ : ExtOrd}
    (hprefix : ∀ x, x ≤ δ → υ x = τ x)
    (hab : min a δ = min b δ) (hγ : γ ≤ τ δ) :
    min (υ a) γ = min (τ b) γ := by
  have hγ' : γ ≤ υ δ := by rwa [hprefix δ le_rfl]
  calc
    min (υ a) γ = min (υ (min a δ)) γ := by
      rw [hυ.map_min, min_assoc, min_eq_right hγ']
    _ = min (τ (min a δ)) γ := by rw [hprefix _ (min_le_right _ _)]
    _ = min (τ (min b δ)) γ := by rw [hab]
    _ = min (τ b) γ := by rw [hτ.map_min, min_assoc, min_eq_right hγ]

variable {q' : D.below BJ → ExtOrd} {γ : ExtOrd}

namespace Chart

variable {k : ℕ} (C : Chart sem BJ q k)

/-- If the ambient maximum of this grade is below the external cap, every value
at this grade is frozen, not merely the chosen maximum's value. -/
theorem frozen_grade (hcap : ∀ d, min (q' d) γ = min (q d) γ)
    (hsmall : q C.owner < γ) (d : D.below BJ) (hd : D.grade d.1 = k) : q' d = q d :=
  eq_of_cap_below (hcap d) ((C.dominates d hd).trans_lt hsmall)

/-- Full-scope replacement controllers eligible at the cap are determined by the old ambient. -/
def eligible (_C : Chart sem BJ q k) (γ : ExtOrd) : Set (D.below BJ) :=
  {c | D.cell c.1 = (BJ.1, k) ∧ γ ≤ q c}

theorem eligible_preserved (C' : Chart sem BJ q' k)
    (hcap : ∀ d, min (q' d) γ = min (q d) γ) : C'.eligible γ = C.eligible γ := by
  ext d
  exact and_congr_right (fun _ => cap_reaches_iff (hcap d))

/-- The maximum value can move, but its capped value cannot. -/
theorem maximum_cap (C' : Chart sem BJ q' k)
    (hcap : ∀ d, min (q' d) γ = min (q d) γ) :
    min (q' C'.owner) γ = min (q C.owner) γ := by
  apply le_antisymm
  · rw [hcap]
    exact min_le_min_right γ (C.dominates C'.owner C'.grade)
  · rw [← hcap]
    exact min_le_min_right γ (C'.dominates C.owner C.grade)

/-- Controller switching is allowed, but not into an old cell below the cap. -/
theorem replacement_eligible (C' : Chart sem BJ q' k)
    (hcap : ∀ d, min (q' d) γ = min (q d) γ) (hactive : γ ≤ q C.owner) :
    C'.owner ∈ C.eligible γ := by
  refine ⟨C'.index, ?_⟩
  have hnew : γ ≤ q' C'.owner := (cap_reaches_iff (C.maximum_cap C' hcap)).mpr hactive
  exact (cap_reaches_iff (hcap C'.owner)).mp hnew

/-- What preserving the external cap asks of a replacement row and witness at this grade.
All sibling occurrences at this grade are included, not only proper-face probes. -/
theorem replacement_read_iff (C' : Chart sem BJ q' k) :
    (∀ d : D.below BJ, D.grade d.1 = k → min (q' d) γ = min (q d) γ) ↔
      ∀ (d : D.below BJ) (hd : D.grade d.1 = k),
        min (C'.shift (sem.E C'.owner.1 (C'.occurrence d hd.le))) γ =
          min (C.shift (sem.E C.owner.1 (C.occurrence d hd.le))) γ := by
  constructor
  · intro h d hd
    rw [C'.read_grade d hd, C.read_grade d hd]
    exact h d hd
  · intro h d hd
    have he := h d hd
    rw [C'.read_grade d hd, C.read_grade d hd] at he
    exact he

/-- When both maxima reach the cap, comparing the two witnesses at every actual
occurrence is equivalent to capped agreement on the whole lower-grade domain.
No bottom reflection or composition of the witnesses is required. -/
theorem replacement_read_below_iff (C' : Chart sem BJ q' k)
    (hactive : γ ≤ q C.owner) (hactive' : γ ≤ q' C'.owner) :
    (∀ d : D.below BJ, D.grade d.1 ≤ k → min (q' d) γ = min (q d) γ) ↔
      ∀ (d : D.below BJ) (hd : D.grade d.1 ≤ k),
        min (C'.shift (sem.E C'.owner.1 (C'.occurrence d hd))) γ =
          min (C.shift (sem.E C.owner.1 (C.occurrence d hd))) γ := by
  constructor
  · intro h d hd
    rw [C'.read_under_cap hactive' d hd, C.read_under_cap hactive d hd]
    exact h d hd
  · intro h d hd
    have he := h d hd
    rw [C'.read_under_cap hactive' d hd, C.read_under_cap hactive d hd] at he
    exact he

end Chart

end VaughtConjecture.Knight.AmbientGradeCharts

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CapFirstScalar
section _Consolidated_010

/-! # Preserve the output cap, not the old shifter's entire range

A relative lift needs capped prefix agreement only. Clipping the old normalized
witness at a visible output cap gives a canonical representative of that prefix.
A monotone replacement agreeing with the clipped prefix preserves all output caps
as soon as the old shifter reaches the output cap at the source cut. The source
cut and output cap are distinct parameters. No replacement member is constructed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.CapFirstScalar

open Transform Value ExtOrd SharpWitnessComposition

/-- The old values above the output cap need not be retained literally. -/
theorem map_cap_agreement_of_capped_prefix {σ τ : ExtOrd → ExtOrd}
    (hσ : Monotone σ) (hτ : Monotone τ) {a x y γ : ExtOrd}
    (hprefix : ∀ z, z ≤ a → min (τ z) γ = min (σ z) γ)
    (hxy : min x a = min y a) (hactive : γ ≤ σ a) :
    min (τ x) γ = min (σ y) γ := by
  have hactive' : γ ≤ τ a := by
    have he := hprefix a le_rfl
    rw [min_eq_right hactive] at he
    exact (min_eq_right_iff.mp he)
  calc
    min (τ x) γ = min (τ (min x a)) γ := by
      rw [hτ.map_min, min_assoc, min_eq_right hactive']
    _ = min (σ (min x a)) γ := hprefix _ (min_le_right _ _)
    _ = min (σ (min y a)) γ := by rw [hxy]
    _ = min (σ y) γ := by
      rw [hσ.map_min, min_assoc, min_eq_right hactive]

/-- Keeping the clipped prefix is a sufficient, constructive form of capped agreement. -/
theorem map_cap_agreement_of_clipped_prefix {σ τ : ExtOrd → ExtOrd}
    (hσ : Monotone σ) (hτ : Monotone τ) {a x y γ : ExtOrd}
    (hprefix : ∀ z, z ≤ a → τ z = min (σ z) γ)
    (hxy : min x a = min y a) (hactive : γ ≤ σ a) :
    min (τ x) γ = min (σ y) γ := by
  apply map_cap_agreement_of_capped_prefix hσ hτ _ hxy hactive
  intro z hz
  rw [hprefix z hz, min_assoc, min_self]

/-- Clipping makes the join value exactly the external cap, even if the old value
at the source cut is larger. The old witness itself need never attain that cap. -/
theorem exists_clipped_prefix {K : ℕ} {σ : ExtOrd → ExtOrd} {a γ : ExtOrd}
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ) (hactive : γ ≤ σ a) :
    ∃ μ : ExtOrd → ExtOrd, Witness (gTop K) μ ∧ μ a = γ ∧
      (∀ x, μ x ≤ γ) ∧ (∀ x, μ x = min (σ x) γ) :=
  ⟨fun x => min (σ x) γ, FreeDiagonal.clip_witness hσ hγ,
    min_eq_right hactive, fun _ => min_le_right _ _, fun _ => rfl⟩

/-- Any faithful tail meeting the clipped prefix at the cap can be attached.
This is scalar interpolation; existence of a tail or a semantic row is not assumed
implicitly. No visibility above the owner's grade is imposed on the source cut. -/
theorem clipped_prefix_splice {K : ℕ} {σ τ : ExtOrd → ExtOrd} {a γ : ExtOrd}
    (hσ : Witness (gTop K) σ) (hτ : Witness (gTop K) τ)
    (ha : SelfVis K a) (hγ : SelfVis K γ) (hactive : γ ≤ σ a) (hta : τ a = γ) :
    Witness (gTop K) (prefixSplice a (fun x => min (σ x) γ) τ) ∧
      (∀ x, x ≤ a → prefixSplice a (fun z => min (σ z) γ) τ x = min (σ x) γ) ∧
      (∀ x, a < x → prefixSplice a (fun z => min (σ z) γ) τ x = τ x) :=
  ⟨prefixSplice_witness (FreeDiagonal.clip_witness hσ hγ) hτ ha
      ((min_eq_right hactive).trans hta.symm),
    fun _ hx => prefixSplice_of_le hx, fun _ hx => prefixSplice_of_gt hx⟩

/-- A positive-cap scalar lift is lawful once its source rows agree at a cut and
its replacement map preserves only the capped prefix. Every actual occurrence
is quantified; neither an off-row floor check nor faithful composition is used. -/
theorem respects_of_capped_prefix
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r s q : D.below BJ → ExtOrd} {K : ℕ} {σ τ : ExtOrd → ExtOrd} {a γ : ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Monotone σ) (hτ : BoundedMap K τ) (hγ : γ ≠ ⊥)
    (hprefix : ∀ x, x ≤ a → min (τ x) γ = min (σ x) γ)
    (hsource : ∀ d, min (r d) a = min (s d) a) (hactive : γ ≤ σ a)
    (hread : ∀ d, min (σ (s d)) γ = min (q d) γ) :
    RespectsSemanticsBelow sem BJ (fun d => τ (r d)) ∧
      ∀ d, min (τ (r d)) γ = min (q d) γ := by
  have hag d : min (τ (r d)) γ = min (q d) γ :=
    (map_cap_agreement_of_capped_prefix hσ hτ.mono hprefix (hsource d) hactive).trans
      (hread d)
  exact ⟨map_respects_of_positive_cap_agreement hr hq hK hτ hγ hag, hag⟩

end VaughtConjecture.Knight.CapFirstScalar

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.DonorSourceRefinement
section _Consolidated_011

/-! # Refining a display by the actual donor sources

A donor's row, rather than its displayed labels, retains the distinctions that
lawful old sections may need. Padding that row gives a coded, lawful source
profile with exactly the same faithful targets. The outgoing witness is
constructed by precomposition with the replacement-commuting inverse, not by
transitivity of faithful transformations.

At a unique index, availability removes the cap on all same-grade occurrences.
At grade one this is the entire lower domain, so the padded row covers every
lawful old section literally. The original row itself witnesses every source
distinction; no separate separating-section existence hypothesis is needed.

This does not add a fresh column or construct mixed-row incidences. In
particular, a fixed fresh source still has to meet the required order, block,
and cap constraints. No bountifulness of an enlargement is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorSourceRefinement

open Transform Value ExtOrd SourceBlockPadding

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D}

def owner (o : Cell D) : D.below (D.cell o) := ⟨o, GradedLe.refl _⟩

/-- Uniqueness is only at the donor's index, not throughout the scheme. -/
def UniqueAt (o : Cell D) : Prop :=
  ∀ w : D.below (D.cell o), D.cell w.1 = D.cell o → w.1 = o

theorem label_le_owner {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (d : D.below (D.cell o)) (hg : D.grade d.1 = D.grade o) : p d ≤ p (owner o) := by
  obtain ⟨w, hw, hle⟩ := hp.availability d (owner o) d.2.1 hg
  have he : w = owner o := Subtype.ext (hu w hw)
  rwa [he] at hle

/-- Normalize the donor's actual locality once. Every threshold clause is
part of the returned witness, including the bottom clauses above its grade. -/
theorem exact_witness {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p (owner o)) ∧
      ∀ d, τ (sem.E o d) = min (p d) (p (owner o)) := by
  have hl : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (sem.E o) (fun d => min (p d) (p (owner o))) := hp.locality (owner o)
  exact exists_bounded_exact_capped_witness (fun d => d.2.2)
    (hp.orderly (owner o)).symm hl

/-- Padding the actual row is independent of the selected display. -/
noncomputable def refined (sem : Semantics D) (o : Cell D)
    (d : D.below (D.cell o)) : ExtOrd := pad (sem.E o d)

theorem refined_respects (hc : sem.IsConsistent) :
    RespectsSemanticsBelow sem (D.cell o) (refined sem o) :=
  pad_respects (hc o) (K := D.grade o) (fun d => d.2.2)

theorem refined_coded (hc : sem.IsCoded) (d : D.below (D.cell o)) :
    IsCodedLabel (D.grade o) (refined sem o d) := pad_coded (hc o d)

theorem refined_eq_iff (d e : D.below (D.cell o)) :
    refined sem o d = refined sem o e ↔ sem.E o d = sem.E o e := by
  constructor
  · intro h
    have hh := congrArg unpad h
    simpa only [refined, unpad_pad] using hh
  · exact congrArg pad

/-- This source change gains and loses no faithful targets, even targets
that are not respecting labellings of the old semantics. -/
theorem refined_targets_iff (q : D.below (D.cell o) → ExtOrd) :
    TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (refined sem o) q ↔
      TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o) q :=
  transforms_padded_source_iff

theorem refined_witness {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p (owner o)) ∧
      ∀ d, τ (refined sem o d) = min (p d) (p (owner o)) := by
  obtain ⟨τ, hτ, hb, hr⟩ := exact_witness hp
  refine ⟨fun x => τ (unpad x), witness_precompose_unpad hτ,
    fun x => hb (unpad x), ?_⟩
  intro d
  simpa only [refined, unpad_pad] using hr d

/-- With a unique owner, its same-grade part is decoded literally. No
injectivity of the display or nonbottom label is required. -/
theorem same_grade_readback {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      ∀ d, D.grade d.1 = D.grade o → τ (refined sem o d) = p d := by
  obtain ⟨τ, hτ, _, hr⟩ := refined_witness hp
  exact ⟨τ, hτ, fun d hd => (hr d).trans (min_eq_left (label_le_owner hp hu d hd))⟩

/-- Grade one has no lower positive grades: the same fixed refined source
row faithfully covers every lawful old input on the entire lower domain. -/
theorem grade_one_covers {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) :
    TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (refined sem o) p := by
  obtain ⟨τ, hτ, hr⟩ := same_grade_readback hp hu
  apply hτ.transformsTo
  intro d
  have hg : D.grade d.1 = D.grade o := by
    have hl : D.grade d.1 ≤ D.grade o := d.2.2
    have hpos := D.grade_pos d.1
    omega
  rw [hr d hg, gTop_of_le hg.le, min_top_right]

/-- One source-only choice supplies a fresh owner diagonal for every lawful
old grade-one section and every larger visible owner label, including top.
This is a row extension, not an independent fresh request column. -/
theorem exists_free_owner (hc : sem.IsCoded) (hu : UniqueAt o)
    (ho : D.grade o = 1) :
    ∃ n : ℕ, 0 < n ∧ ∀ p, RespectsSemanticsBelow sem (D.cell o) p →
      ∀ U, SelfVis (D.grade o) U → p (owner o) ≤ U →
        TransformsTo
          (FreeDiagonal.append (fun d : D.below (D.cell o) => D.grade d.1) (D.grade o))
          (FreeDiagonal.append (refined sem o) (FreeDiagonal.source (D.grade o) n))
          (FreeDiagonal.append p U) := by
  obtain ⟨n, hn, hcut⟩ := FreeDiagonal.exists_limit_above (refined sem o)
    (refined_coded hc)
  refine ⟨n, hn, ?_⟩
  intro p hp U hU hle
  have hun : ∀ d : D.below (D.cell o), min (p d) (p (owner o)) = p d := by
    intro d
    apply min_eq_left (label_le_owner hp hu d ?_)
    have hl : D.grade d.1 ≤ D.grade o := d.2.2
    have hpos := D.grade_pos d.1
    omega
  have hl : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (refined sem o) (fun d => min (p d) (p (owner o))) :=
    transforms_padded_source (hp.locality (owner o))
  have h := FreeDiagonal.transforms_append
    (grade := fun d : D.below (D.cell o) => D.grade d.1) (c := owner o) (fun d => d.2.2)
    (hp.orderly (owner o)).symm hl hcut hU hle
  have howner : D.grade (owner o).1 = D.grade o := rfl
  simpa only [hun, howner] using h

/-- A unique donor's row gives exactly the order forced on every lawful
section of its same-grade part. The reverse direction uses the row itself. -/
theorem source_le_iff_forced (hc : sem.IsConsistent) (hu : UniqueAt o)
    (d e : D.below (D.cell o)) (hd : D.grade d.1 = D.grade o)
    (he : D.grade e.1 = D.grade o) :
    sem.E o d ≤ sem.E o e ↔
      ∀ p, RespectsSemanticsBelow sem (D.cell o) p → p d ≤ p e := by
  constructor
  · intro h p hp
    obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
    have hh := hτ.mono h
    rwa [hr d, hr e, min_eq_left (label_le_owner hp hu d hd),
      min_eq_left (label_le_owner hp hu e he)] at hh
  · intro h
    exact h (sem.E o) (hc o)

theorem source_eq_iff_forced (hc : sem.IsConsistent) (hu : UniqueAt o)
    (d e : D.below (D.cell o)) (hd : D.grade d.1 = D.grade o)
    (he : D.grade e.1 = D.grade o) :
    sem.E o d = sem.E o e ↔
      ∀ p, RespectsSemanticsBelow sem (D.cell o) p → p d = p e := by
  constructor
  · intro h p hp
    exact le_antisymm ((source_le_iff_forced hc hu d e hd he).mp h.le p hp)
      ((source_le_iff_forced hc hu e d he hd).mp h.ge p hp)
  · intro h
    exact h (sem.E o) (hc o)

/-- If a display merges distinct sources, the old row itself is a lawful
separating section. The collision is not another existence problem. -/
theorem collision_witness (hc : sem.IsConsistent)
    (p : D.below (D.cell o) → ExtOrd) (d e : D.below (D.cell o))
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e) :
    ∃ q, RespectsSemanticsBelow sem (D.cell o) q ∧ p d = p e ∧ q d ≠ q e :=
  ⟨sem.E o, hc o, hdisplay, hsource⟩

/-- No scalar recoding of a collapsed display can cover the literal old
row. Equality of sources forces equality of targets at equal grades. -/
theorem display_recoding_misses_row (p : D.below (D.cell o) → ExtOrd)
    (d e : D.below (D.cell o)) (hg : D.grade d.1 = D.grade e.1)
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e)
    (encode : ExtOrd → ExtOrd) :
    ¬ TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (fun d => encode (p d)) (sem.E o) := by
  rintro ⟨g, τ, _, _, _, _, _, hr⟩
  apply hsource
  rw [hr d, hr e]
  change min (τ (encode (p d))) (g (D.grade d.1)) =
    min (τ (encode (p e))) (g (D.grade e.1))
  rw [hdisplay, hg]

/-- The collision persists under any new controller cap dominating the old
diagonal. Non-strict domination suffices; no larger prescribed cap is needed. -/
theorem display_recoding_misses_capped_row (hc : sem.IsConsistent) (hu : UniqueAt o)
    (p : D.below (D.cell o) → ExtOrd) (d e : D.below (D.cell o))
    (hd : D.grade d.1 = D.grade o) (he : D.grade e.1 = D.grade o)
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e)
    (encode : ExtOrd → ExtOrd) {C : ExtOrd} (hC : sem.E o (owner o) ≤ C) :
    ¬ TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (fun d => encode (p d)) (fun d => min (sem.E o d) C) := by
  rintro ⟨g, τ, _, _, _, _, _, hr⟩
  have hdC := (label_le_owner (hc o) hu d hd).trans hC
  have heC := (label_le_owner (hc o) hu e he).trans hC
  have hrd := hr d
  have hre := hr e
  change min (sem.E o d) C = min (τ (encode (p d))) (g (D.grade d.1)) at hrd
  change min (sem.E o e) C = min (τ (encode (p e))) (g (D.grade e.1)) at hre
  rw [min_eq_left hdC] at hrd
  rw [min_eq_left heC] at hre
  apply hsource
  rw [hrd, hre]
  rw [hdisplay, hd, he]

end VaughtConjecture.Knight.DonorSourceRefinement

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.MixedGradeInterpolation
section _Consolidated_012

/-! # Mixed-grade interpolation: orbit blocks, not just source order

A grade-two witness can interpolate one grade-one-visible value followed by an arbitrary
finite monotone list of grade-two-visible values. The source template is fixed in advance:
`ω + 1` for the low probe and `ω * (i + 2) + 2` for the high probes. The witness is one orbit
strip and a finite maximum of limit steps. Bottom, top, and repeated high values are allowed.

This does not assemble a controller family or establish bountifulness. In particular, separate
source blocks cannot be used indiscriminately: equal capped targets that are not visible at
the controller grade must come from the same source block. The latter is a necessary law for
every actual maximal-grade controller locality, not just the interpolation template.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- A monotone map commuting with self-replacement can identify two separated source blocks
only at a self-visible output. -/
theorem selfVis_of_equal_images_separated_blocks {τ : ExtOrd → ExtOrd} {K : ℕ}
    (hm : Monotone τ)
    (hc : ∀ x, τ (extVisibilityReplace x K K) = extVisibilityReplace (τ x) K K)
    {a b : Ordinal.{0}} (hab : limitPart a < limitPart b)
    (he : τ (ofOrd a) = τ (ofOrd b)) : SelfVis K (τ (ofOrd a)) := by
  have hsrc : extVisibilityReplace (ofOrd a) K K ≤ ofOrd b := by
    by_cases ha : finitePart a < K
    · rw [extVisibilityReplace_of_finitePart_lt ha, ofOrd_le_ofOrd]
      exact (limitPart_add_nat_le_of_lt hab K).trans (limitPart_le b)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha), ofOrd_le_ofOrd,
        ← decomposition a]
      exact (limitPart_add_nat_le_of_lt hab (finitePart a)).trans (limitPart_le b)
  exact le_antisymm (by simpa only [hc, ← he] using hm hsrc)
    (le_extVisibilityReplace_self _ _)

/-- Equal non-visible capped probes must share a source block. Changing finite offsets alone
cannot rescue a source template that has put them in distinct blocks. -/
theorem TransformsTo.source_blocks_eq_of_equal_nonvisible {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    {a b : Ordinal.{0}} (hd : E d = ofOrd a) (he : E e = ofOrd b)
    (heq : min (p d) (p c) = min (p e) (p c))
    (hnv : ¬ SelfVis (grade c) (min (p d) (p c))) : limitPart a = limitPart b := by
  obtain ⟨τ, _, hm, hs, hc, _⟩ := exists_exact_capped_shifter hmax hvis h
  have htd : τ (ofOrd a) = min (p d) (p c) := hd ▸ hs d
  have hte : τ (ofOrd b) = min (p e) (p c) := he ▸ hs e
  have ht : τ (ofOrd a) = τ (ofOrd b) := htd.trans (heq.trans hte.symm)
  rcases lt_trichotomy (limitPart a) (limitPart b) with hab | hab | hab
  · exact False.elim (hnv (htd ▸ selfVis_of_equal_images_separated_blocks hm
      (fun x => hc x _ _ le_rfl le_rfl) hab ht))
  · exact hab
  · exact False.elim (hnv ((hte.trans heq.symm) ▸ selfVis_of_equal_images_separated_blocks hm
      (fun x => hc x _ _ le_rfl le_rfl) hab ht.symm))

/-- At a non-visible ordinal output, bounded replacement commutation determines the source's
finite part exactly, not just an upper bound on it. -/
theorem finitePart_eq_of_nonvisible_image {τ : ExtOrd → ExtOrd} {K : ℕ}
    (hc : ∀ x i, i ≤ K →
      τ (extVisibilityReplace x K i) = extVisibilityReplace (τ x) K i)
    {a t : Ordinal.{0}} (ht : τ (ofOrd a) = ofOrd t) (hft : finitePart t < K) :
    finitePart a = finitePart t := by
  have hfa : finitePart a < K := by
    by_contra hfa
    have hh := hc (ofOrd a) K le_rfl
    rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfa), ht] at hh
    exact (not_le_of_gt hft) (selfVis_ofOrd_iff.mp hh.symm)
  have hh := hc (ofOrd a) (finitePart a) hfa.le
  rw [extVisibilityReplace_of_finitePart_lt hfa, decomposition a, ht,
    extVisibilityReplace_of_finitePart_lt hft, ofOrd_inj] at hh
  have hf := congrArg finitePart hh
  rw [finitePart_limitPart_add_nat] at hf
  exact hf.symm

/-- A non-visible capped output has a singleton source fibre. Thus a permutation family that
keeps distinct probes in distinct source positions cannot handle all mixed-grade ties. -/
theorem TransformsTo.source_eq_of_equal_nonvisible {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    {a b t : Ordinal.{0}} (hd : E d = ofOrd a) (he : E e = ofOrd b)
    (hdt : min (p d) (p c) = ofOrd t) (het : min (p e) (p c) = ofOrd t)
    (hnt : finitePart t < grade c) : E d = E e := by
  have hnv : ¬ SelfVis (grade c) (min (p d) (p c)) := by
    rw [hdt, selfVis_ofOrd_iff]
    exact not_le_of_gt hnt
  have hblock := TransformsTo.source_blocks_eq_of_equal_nonvisible hmax hvis h hd he
    (hdt.trans het.symm) hnv
  obtain ⟨τ, _, _, hs, hc, _⟩ := exists_exact_capped_shifter hmax hvis h
  have hta : τ (ofOrd a) = ofOrd t := (hd ▸ hs d).trans hdt
  have htb : τ (ofOrd b) = ofOrd t := (he ▸ hs e).trans het
  have hfa := finitePart_eq_of_nonvisible_image (fun x i hi => hc x _ i le_rfl hi) hta hnt
  have hfb := finitePart_eq_of_nonvisible_image (fun x i hi => hc x _ i le_rfl hi) htb hnt
  rw [hd, he, ofOrd_inj, ← decomposition a, ← decomposition b, hblock, hfa, hfb]

/-- Finite pointwise suprema preserve witnesses with a common suppressor, provided the empty
supremum has a witness too. This is a construction tool, not composition of transformations. -/
theorem Witness.finset_sup {ι : Type*} {g : ℕ → ExtOrd} {f : ι → ExtOrd → ExtOrd}
    (hbot : Witness g (fun _ => ⊥)) (s : Finset ι) (hf : ∀ i ∈ s, Witness g (f i)) :
    Witness g (fun a => s.sup (fun i => f i a)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.sup_empty] using hbot
  | @insert i s hi ih =>
    simpa only [Finset.sup_insert] using
      (hf i (Finset.mem_insert_self _ _)).max
        (ih (fun j hj => hf j (Finset.mem_insert_of_mem hj)))

namespace MixedGradeInterpolation

/-- The constant-bottom shifter is a witness at every grade. -/
theorem zero_witness (K : ℕ) : Witness (gTop K) (fun _ => ⊥) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := rfl
  mono := monotone_const
  clause5 := by intros; exact (extVisibilityReplace_bot _ _).symm

/-- The grade-two sources have distinct blocks and finite part two. -/
noncomputable def highSource (i : ℕ) : ExtOrd :=
  ofOrd (Ordinal.omega0 * ((i + 2 : ℕ) : Ordinal) + 2)

theorem highSource_visible (i : ℕ) : SelfVis 2 (highSource i) := by
  rw [highSource, selfVis_ofOrd_iff]
  simpa using (finitePart_mul_add (i + 2) 2).ge

theorem highSource_coded (i : ℕ) : IsCodedLabel 2 (highSource i) :=
  Or.inr ⟨i + 2, 2, by decide, rfl⟩

private theorem source_lt_cut {i n k : ℕ} (h : i < n) :
    ofOrd (Ordinal.omega0 * (i : Ordinal) + k) <
      ofOrd (Ordinal.omega0 * (n : Ordinal)) :=
  ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr h) k)

private theorem cut_le_source {i n k : ℕ} (h : n ≤ i) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤
      ofOrd (Ordinal.omega0 * (i : Ordinal) + k) :=
  ofOrd_le_ofOrd.mpr ((mul_le_mul_right (Nat.cast_le.mpr h) _).trans le_self_add)

/-- One orbit strip plus an arbitrary finite number of visible plateaux. -/
noncomputable def shifter {n : ℕ} (m : ExtOrd) (v : Fin (n + 1) → ExtOrd) (a : ExtOrd) :
    ExtOrd := max (stripShifter m (v 0) a)
      (Finset.univ.sup (fun i : Fin (n + 1) => stepShifter (i.val + 2) ⊥ (v i) a))

theorem shifter_witness {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) (hv : ∀ i, SelfVis 2 (v i)) (hmv : m ≤ v 0) :
    Witness (gTop 2) (shifter m v) :=
  (Witness.strip hm (hv 0) hmv).max
    (Witness.finset_sup (zero_witness 2) Finset.univ
      (fun i _ => Witness.stepLimit 2 (i.val + 2) bot_le (extVisibilityReplace_bot _ _) (hv i)))

theorem shifter_low {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) : shifter m v (BranchAvailability.source 1) = m := by
  have hs : stripShifter m (v 0) (BranchAvailability.source 1) = m := by
    simpa [v₀, BranchAvailability.source] using (strip_v₀ (c := v 0) hm)
  have hsteps : Finset.univ.sup (fun i : Fin (n + 1) =>
      stepShifter (i.val + 2) ⊥ (v i) (BranchAvailability.source 1)) = ⊥ := by
    apply le_bot_iff.mp
    apply Finset.sup_le
    intro i _
    have hc : BranchAvailability.source 1 <
        ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) := by
      simpa [BranchAvailability.source] using
        source_lt_cut (k := 1) (by omega : 1 < i.val + 2)
    have hz : stepShifter (i.val + 2) ⊥ (v i) (BranchAvailability.source 1) = ⊥ :=
      stepShifter_of_lt (show BranchAvailability.source 1 ≠ ⊥ from ofOrd_ne_bot _) hc
    exact hz.le
  rw [shifter, hs, hsteps, max_eq_left bot_le]

theorem shifter_high {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hv : Monotone v) (j : Fin (n + 1)) : shifter m v (highSource j.val) = v j := by
  have hs : stripShifter m (v 0) (highSource j.val) = v 0 :=
    strip_of_ge (cut_le_source (by omega : 2 ≤ j.val + 2))
  have hself : stepShifter (j.val + 2) ⊥ (v j) (highSource j.val) = v j :=
    stepShifter_of_ge (cut_le_source le_rfl)
  rw [shifter, hs]
  apply le_antisymm
  · apply max_le (hv (Fin.zero_le j))
    apply Finset.sup_le
    intro i _
    by_cases hij : i ≤ j
    · have hc : ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) ≤ highSource j.val := by
        simpa [highSource] using
          cut_le_source (k := 2) (by omega : i.val + 2 ≤ j.val + 2)
      rw [stepShifter_of_ge hc]
      exact hv hij
    · have hc : highSource j.val < ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) := by
        simpa [highSource] using
          source_lt_cut (k := 2) (by omega : j.val + 2 < i.val + 2)
      have hz : stepShifter (i.val + 2) ⊥ (v i) (highSource j.val) = ⊥ :=
        stepShifter_of_lt (show highSource j.val ≠ ⊥ from ofOrd_ne_bot _) hc
      rw [hz]
      exact bot_le
  · calc v j = stepShifter (j.val + 2) ⊥ (v j) (highSource j.val) := hself.symm
         _ ≤ Finset.univ.sup (fun i : Fin (n + 1) =>
             stepShifter (i.val + 2) ⊥ (v i) (highSource j.val)) :=
           Finset.le_sup (f := fun i : Fin (n + 1) =>
             stepShifter (i.val + 2) ⊥ (v i) (highSource j.val)) (Finset.mem_univ j)
         _ ≤ _ := le_max_right _ _

/-- A fixed mixed-grade row, independent of the output values. -/
noncomputable def sourceRow {n : ℕ} : Option (Fin (n + 1)) → ExtOrd
  | none => BranchAvailability.source 1
  | some i => highSource i.val

/-- The low probe has grade one and every remaining probe has grade two. -/
def grade {n : ℕ} : Option (Fin (n + 1)) → ℕ
  | none => 1
  | some _ => 2

/-- The same source row is sharply coded at owner grade two at every length. -/
theorem sourceRow_coded {n : ℕ} (d : Option (Fin (n + 1))) :
    IsCodedLabel 2 (sourceRow d) := by
  cases d with
  | none => exact BranchAvailability.source_coded 1 2
  | some i => exact highSource_coded i.val

/-- Its source labels are orderly at their individual probe grades. -/
theorem sourceRow_orderly {n : ℕ} (d : Option (Fin (n + 1))) :
    SelfVis (grade d) (sourceRow d) := by
  cases d with
  | none => exact BranchAvailability.source_visible 1
  | some i => exact highSource_visible i.val

/-- Uniform interpolation of arbitrarily many ordered high classes, including ties and
bottom/top. This proves one faithful row transformation, not joint controller consistency. -/
theorem transforms_chain {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) (hv : ∀ i, SelfVis 2 (v i)) (hord : Monotone v) (hmv : m ≤ v 0) :
    TransformsTo grade sourceRow (fun d => d.elim m v) := by
  apply (shifter_witness hm hv hmv).transformsTo
  intro d
  cases d with
  | none => simp [sourceRow, grade, shifter_low hm, gTop]
  | some i => simp [sourceRow, grade, shifter_high hord, gTop]

/-- The interpolable chains are closed under cap pasting already at visibility two. No slack
grade or source-level compatibility condition is needed for this particular target class. -/
theorem transforms_pasted_chain {n : ℕ} {γ m m' : ExtOrd}
    {v v' : Fin (n + 1) → ExtOrd} (hγ : SelfVis 2 γ)
    (hm : SelfVis 1 m) (hm' : SelfVis 1 m')
    (hv : ∀ i, SelfVis 2 (v i)) (hv' : ∀ i, SelfVis 2 (v' i))
    (hord : Monotone v) (hord' : Monotone v') (hmv : m ≤ v 0) (hmv' : m' ≤ v' 0) :
    TransformsTo grade sourceRow
      (fun d => paste γ (d.elim m v) (d.elim m' v')) := by
  have h := transforms_chain (paste_visible (hγ.mono (by decide)) hm hm')
    (fun i => paste_visible hγ (hv i) (hv' i))
    (fun _ _ hij => paste_mono (hord hij) (hord' hij)) (paste_mono hmv hmv')
  convert h using 1
  funext d
  cases d <;> rfl

/-! ## A non-vacuous mixed-grade tie regression -/

/-- Two low probes and a grade-two controller. This is a row carrier, not a support plan. -/
def tieGrade (d : Fin 3) : ℕ := if d = 2 then 2 else 1

/-- The positive repair shares the low source, while the high source stays in a new block. -/
noncomputable def tiedSource (d : Fin 3) : ExtOrd :=
  if d = 2 then highSource 0 else BranchAvailability.source 1

noncomputable def tiedTarget (m c : ExtOrd) (d : Fin 3) : ExtOrd := if d = 2 then c else m

/-- Every visible low/high pair is realized by the merged-source row, including a low value
that is not grade-two-visible. -/
theorem tied_locality {m c : ExtOrd} (hm : SelfVis 1 m) (hc : SelfVis 2 c) (hmc : m ≤ c) :
    TransformsTo tieGrade tiedSource (tiedTarget m c) := by
  apply (Witness.strip hm hc hmc).transformsTo
  intro d
  by_cases hd : d = 2
  · subst d
    have hs : stripShifter m c (highSource 0) = c :=
      strip_of_ge (cut_le_source (by decide : 2 ≤ 0 + 2))
    simp [tieGrade, tiedSource, tiedTarget, hs, gTop]
  · have hs : stripShifter m c (BranchAvailability.source 1) = m := by
      simpa [v₀, BranchAvailability.source] using (strip_v₀ (c := c) hm)
    simp [tieGrade, tiedSource, tiedTarget, hd, hs, gTop]

/-- Keeping two low sources in distinct blocks cannot realize an equal non-visible pair,
however the controller source is chosen. This is an actual faithful-locality no-go. -/
theorem no_separated_tie {E : Fin 3 → ExtOrd} {a b t : Ordinal.{0}} {c : ExtOrd}
    (h0 : E 0 = ofOrd a) (h1 : E 1 = ofOrd b) (hab : limitPart a ≠ limitPart b)
    (ht : finitePart t < 2) (hc : SelfVis 2 c) (htc : ofOrd t ≤ c) :
    ¬ TransformsTo tieGrade E (tiedTarget (ofOrd t) c) := by
  intro h
  have hcap : (fun d => min (tiedTarget (ofOrd t) c d) (tiedTarget (ofOrd t) c 2)) =
      tiedTarget (ofOrd t) c := by
    funext d
    by_cases hd : d = 2 <;> simp [tiedTarget, hd, min_eq_left htc]
  have ht' : ¬ SelfVis (tieGrade 2) (min (tiedTarget (ofOrd t) c 0)
      (tiedTarget (ofOrd t) c 2)) := by
    simpa [tieGrade, tiedTarget, min_eq_left htc, selfVis_ofOrd_iff] using not_le_of_gt ht
  apply hab
  apply TransformsTo.source_blocks_eq_of_equal_nonvisible
    (c := 2) (d := 0) (e := 1) (p := tiedTarget (ofOrd t) c)
    (by intro x; by_cases hx : x = 2 <;> simp [tieGrade, hx])
    (by simpa [tieGrade, tiedTarget] using hc) (hcap ▸ h) h0 h1
  · simp [tiedTarget]
  · exact ht'

end MixedGradeInterpolation
end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.FiniteOrbitEmbedding
section _Consolidated_013

/-! # Bottom-reflecting interpolation on finitely many ordinal blocks

The map is built from affine block rays and a nonbottom baseline. Its purpose is
incoming-face transport: a lawful requested labelling remains lawful when mapped
to source columns. This is not an inverse-transformation principle.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace FiniteOrbitEmbedding

open Classical in
/-- An affine block, followed by its visible endpoint and preceded by bottom. -/
noncomputable def ray (K : ℕ) (μ ν : Ordinal.{0}) : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ofOrd (ν + K)
  | some (some ξ) =>
      if limitPart ξ < μ then ⊥
      else if limitPart ξ = μ then ofOrd (ν + (min (finitePart ξ) K : ℕ))
      else ofOrd (ν + K)

@[simp] theorem ray_bot (K : ℕ) (μ ν : Ordinal.{0}) : ray K μ ν ⊥ = ⊥ := rfl

open Classical in
theorem ray_ofOrd (K : ℕ) (μ ν ξ : Ordinal.{0}) :
    ray K μ ν (ofOrd ξ) =
      if limitPart ξ < μ then ⊥
      else if limitPart ξ = μ then ofOrd (ν + (min (finitePart ξ) K : ℕ))
      else ofOrd (ν + K) := rfl

theorem ray_le (K : ℕ) (μ ν : Ordinal.{0}) (x : ExtOrd) :
    ray K μ ν x ≤ ofOrd (ν + K) := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact bot_le
  · exact le_rfl
  · change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) ≤ _
    split_ifs
    · exact bot_le
    · exact ofOrd_le_ofOrd.mpr (add_le_add_right (Nat.cast_le.mpr (min_le_right _ _)) _)
    · exact le_rfl

theorem ray_mono (K : ℕ) (μ ν : Ordinal.{0}) : Monotone (ray K μ ν) := by
  classical
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact bot_le
  · have hy : y = ⊤ := top_le_iff.mp hxy
    rw [hy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨ζ, rfl⟩
    · exact False.elim (not_ofOrd_le_bot _ hxy)
    · exact ray_le K μ ν _
    · have hl := limitPart_mono (ofOrd_le_ofOrd.mp hxy)
      change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) ≤
        (if limitPart ζ < μ then ⊥ else if limitPart ζ = μ then _ else _)
      by_cases hx : limitPart ξ < μ
      · rw [ite_eq_left hx]; exact bot_le
      have hy : ¬ limitPart ζ < μ := fun h => hx (hl.trans_lt h)
      rw [ite_eq_right hx, ite_eq_right hy]
      by_cases he : limitPart ξ = μ
      · rw [ite_eq_left he]
        by_cases hf : limitPart ζ = μ
        · rw [ite_eq_left hf]
          apply ofOrd_le_ofOrd.mpr
          exact add_le_add_right (Nat.cast_le.mpr (min_le_min_right K
            (finitePart_le_of_le (he.trans hf.symm) (ofOrd_le_ofOrd.mp hxy)))) _
        · rw [ite_eq_right hf]
          exact ofOrd_le_ofOrd.mpr
            (add_le_add_right (Nat.cast_le.mpr (min_le_right _ _)) _)
      · have hf : ¬ limitPart ζ = μ := fun h =>
          he (le_antisymm (h ▸ hl) (not_lt.mp hx))
        rw [ite_eq_right he, ite_eq_right hf]

theorem ray_step (K : ℕ) {μ ν : Ordinal.{0}} (hν : limitPart ν = ν) :
    IsStepShifter K (ray K μ ν) where
  map_bot := rfl
  mono := ray_mono K μ ν
  selfVis := by
    classical
    intro x k hk hx
    have hfp (j : ℕ) : finitePart (ν + j) = j := by
      simpa only [hν] using finitePart_limitPart_add_nat ν j
    have hv (j : ℕ) (hj : k ≤ j) : extVisibilityReplace (ofOrd (ν + j)) k k =
        ofOrd (ν + j) := by
      apply selfVis_ofOrd_iff.mpr
      rwa [hfp j]
    rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
    · rfl
    · exact hv K hk
    · rw [ray_ofOrd]
      split_ifs
      · rfl
      · exact hv _ (le_min (selfVis_ofOrd_iff.mp hx) hk)
      · exact hv K hk
  blockwise := by
    classical
    intro ξ
    by_cases hl : limitPart ξ < μ
    · exact Or.inr ⟨⊥, rfl, fun i _ => by
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, ite_eq_left hl]⟩
    by_cases he : limitPart ξ = μ
    · refine Or.inl ⟨ν, ?_, ?_⟩
      · have h := finitePart_limitPart ν
        rwa [hν] at h
      · intro i hi
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, finitePart_limitPart_add_nat,
          ite_eq_right hl, ite_eq_left he, min_eq_left hi]
    · refine Or.inr ⟨ofOrd (ν + K), ?_, ?_⟩
      · apply selfVis_ofOrd_iff.mpr
        simpa only [hν] using (finitePart_limitPart_add_nat ν K).ge
      · intro i hi
        simp only [ray_ofOrd, limitPart_limitPart_add_nat, ite_eq_right hl, ite_eq_right he]
  bot_blocks := by
    classical
    intro ξ ζ he hx
    change (if limitPart ξ < μ then ⊥ else if limitPart ξ = μ then _ else _) = ⊥ at hx
    change (if limitPart ζ < μ then ⊥ else if limitPart ζ = μ then _ else _) = ⊥
    by_cases hl : limitPart ξ < μ
    · rw [← he, ite_eq_left hl]
    · split_ifs at hx <;> simp_all only [ofOrd_ne_bot]

/-- Exact readback on every finite offset up to the grade bound. -/
theorem ray_at (K : ℕ) {μ ν : Ordinal.{0}} (hμ : limitPart μ = μ)
    {i : ℕ} (hi : i ≤ K) : ray K μ ν (ofOrd (μ + i)) = ofOrd (ν + i) := by
  classical
  have hl : limitPart (μ + i) = μ := by
    simpa only [hμ] using limitPart_limitPart_add_nat μ i
  have hf : finitePart (μ + i) = i := by
    simpa only [hμ] using finitePart_limitPart_add_nat μ i
  rw [ray_ofOrd, hl, hf, ite_eq_right (lt_irrefl μ), ite_eq_left rfl, min_eq_left hi]

/-- The initial ray reflects bottom while retaining the finite offsets in block zero. -/
theorem baseline_reflects_bottom (K : ℕ) (x : ExtOrd)
    (hx : ray K 0 0 x = ⊥) : x = ⊥ := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · rfl
  · exact False.elim (ofOrd_ne_bot _ hx)
  · rw [ray_ofOrd, ite_eq_right (not_lt.mpr (zero_le (a := limitPart ξ)))] at hx
    split_ifs at hx <;> exact False.elim (ofOrd_ne_bot _ hx)

section Finite

variable {I : Type*} [Fintype I] (K : ℕ) (μ ν : I → Ordinal.{0})

/-- The nonbottom baseline and one ray per prescribed block. Repeated input blocks
are allowed; the agreement hypothesis of `interpolate_at` keeps their images equal. -/
noncomputable def interpolate (x : ExtOrd) : ExtOrd :=
  max (ray K 0 0 x) (Finset.univ.sup (fun i => ray K (μ i) (ν i) x))

theorem interpolate_witness (hν : ∀ i, limitPart (ν i) = ν i) :
    Witness (gTop K) (interpolate K μ ν) := by
  have h0 : limitPart (0 : Ordinal.{0}) = 0 := by
    simpa only [Nat.cast_zero] using limitPart_natCast 0
  exact (ray_step K h0).normalizedWitness.max
    (Witness.finset_sup (MixedGradeInterpolation.zero_witness K) Finset.univ
      (fun i _ => (ray_step K (hν i)).normalizedWitness))

theorem interpolate_reflects_bottom (x : ExtOrd)
    (hx : interpolate K μ ν x = ⊥) : x = ⊥ :=
  baseline_reflects_bottom K x (le_bot_iff.mp ((le_max_left _ _).trans_eq hx))

/-- Interpolation is exact on the entire prescribed low orbit, not just its sample.
Positive input blocks need room below their source block for the nonbottom baseline. -/
theorem interpolate_at
    (hμ : ∀ i, limitPart (μ i) = μ i) (hν : ∀ i, limitPart (ν i) = ν i)
    (horder : ∀ i j, μ i < μ j → ν i < ν j)
    (heq : ∀ i j, μ i = μ j → ν i = ν j)
    (hroom : ∀ i, μ i ≠ 0 → Ordinal.omega0 ≤ ν i)
    (j : I) {k : ℕ} (hk : k ≤ K) :
    interpolate K μ ν (ofOrd (μ j + k)) = ofOrd (ν j + k) := by
  classical
  apply le_antisymm
  · apply max_le
    · by_cases hzero : μ j = 0
      · rw [hzero, ray_at K (by simpa only [Nat.cast_zero] using limitPart_natCast 0) hk,
          zero_add]
        exact ofOrd_le_ofOrd.mpr le_add_self
      · calc ray K 0 0 (ofOrd (μ j + k)) ≤ ofOrd (0 + K) := ray_le _ _ _ _
             _ ≤ ofOrd (ν j + k) := ofOrd_le_ofOrd.mpr (by
               rw [zero_add]
               exact (Ordinal.natCast_lt_omega0 K).le.trans ((hroom j hzero).trans le_self_add))
    · apply Finset.sup_le
      intro i _
      have hl : limitPart (μ j + k) = μ j := by
        simpa only [hμ j] using limitPart_limitPart_add_nat (μ j) k
      rcases lt_trichotomy (μ j) (μ i) with hlt | he | hgt
      · rw [ray_ofOrd, hl, ite_eq_left hlt]; exact bot_le
      · rw [← he, ← heq j i he, ray_at K (hμ j) hk]
      · calc ray K (μ i) (ν i) (ofOrd (μ j + k)) ≤ ofOrd (ν i + K) := ray_le _ _ _ _
             _ ≤ ofOrd (ν j + k) := ofOrd_le_ofOrd.mpr (by
               have hh : limitPart (ν i) < limitPart (ν j) := by
                 rw [hν i, hν j]
                 exact horder i j hgt
               have hgap := limitPart_add_omega0_le hh
               rw [hν i, hν j] at hgap
               exact ((add_lt_add_right (Ordinal.natCast_lt_omega0 K) _).le.trans hgap).trans
                 le_self_add)
  · calc ofOrd (ν j + k) = ray K (μ j) (ν j) (ofOrd (μ j + k)) := (ray_at K (hμ j) hk).symm
         _ ≤ Finset.univ.sup (fun i => ray K (μ i) (ν i) (ofOrd (μ j + k))) :=
           Finset.le_sup (f := fun i => ray K (μ i) (ν i) (ofOrd (μ j + k)))
             (Finset.mem_univ j)
         _ ≤ interpolate K μ ν (ofOrd (μ j + k)) := le_max_right _ _

end Finite

/-- Witness form of bottom-reflecting respect transport, useful for finite maxima.
The semantic rows and availability incidences are unchanged. -/
theorem map_respects
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {σ : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Witness (gTop K) σ) (hbot : ∀ x, σ x = ⊥ → x = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => σ (r d)) where
  orderly d := by
    have h := hσ.clause5 (r d) (D.grade d.1)
      (by rw [gTop_of_le (hK d)]; exact le_top) (D.grade d.1) le_rfl
    rwa [← hr.orderly d] at h
  locality c := by
    let owner : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
    let p : D.below (D.cell c.1) → ExtOrd := fun d => r (CellScheme.below.incl c d)
    exact map_capped_locality_of_bottom_reflecting
      (c := owner) (p := p) (fun d => d.2.2) (hK c) (hr.orderly c).symm
      (hr.locality c) hσ hbot
  availability c d hs hg := by
    obtain ⟨e, he, hle⟩ := hr.availability c d hs hg
    exact ⟨e, he, hσ.mono hle⟩

/-- All incoming localities and availability follow together from the constructed map. -/
theorem incoming_respects
    {ι I : Type*} [DecidableEq ι] [Fintype I]
    {A : Finset ι} {D : CellScheme A} {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} {K : ℕ} (μ ν : I → Ordinal.{0})
    (hν : ∀ i, limitPart (ν i) = ν i)
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) :
    RespectsSemanticsBelow sem BJ (fun d => interpolate K μ ν (r d)) :=
  map_respects hr hK (interpolate_witness K μ ν hν) (interpolate_reflects_bottom K μ ν)

end FiniteOrbitEmbedding

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.FreshSourceSlots
section _Consolidated_014

/-! # A finite family of source slots for an independent grade-one reading

Old source values are ranked once, before any output labels are supplied.
Their nonbottom codes occupy even blocks; odd blocks provide fresh slots.
Every source-ordered old target and every visible fresh target fit one slot.
An explicit finite maximum of step witnesses decodes all targets literally.
Bottom, top, and ties are allowed. There is no composition of transformations.

These are row templates, not jointly consistent controllers. Simultaneous
family incidences, availability, and reference readback remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FreshSourceSlots

open Transform Value ExtOrd SeparatedGradeOne

local notation "band" => SeparatedGradeOne.band

theorem band_lt {m n : ℕ} (h : m < n) : band m < band n :=
  ofOrd_lt_ofOrd.mpr ((code_add_lt_mul (Nat.cast_lt.mpr h) 1).trans_le le_self_add)

theorem band_le_iff (m n : ℕ) : band m ≤ band n ↔ m ≤ n := by
  constructor
  · intro h
    by_contra hn
    exact (not_le_of_gt (band_lt (not_le.mp hn))) h
  · exact band_mono

noncomputable def source : Option ℕ → ExtOrd
  | none => ⊥
  | some n => band n

theorem source_visible (n : Option ℕ) : SelfVis 1 (source n) := by
  cases n with
  | none => exact selfVis_bot _
  | some n => exact band_visible n

theorem source_coded (n : Option ℕ) : IsCodedLabel 1 (source n) := by
  cases n with
  | none => exact Or.inl rfl
  | some n => exact band_coded n 1

theorem step_band (m n : ℕ) (v : ExtOrd) :
    stepShifter m ⊥ v (band n) = if m ≤ n then v else ⊥ := by
  classical
  by_cases h : m ≤ n
  · rw [ite_eq_left h]
    apply stepShifter_of_ge
    exact ofOrd_le_ofOrd.mpr ((mul_le_mul_right (Nat.cast_le.mpr h) _).trans le_self_add)
  · rw [ite_eq_right h]
    apply stepShifter_of_lt (ofOrd_ne_bot _)
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp h)) 1)

section Decoder

variable {X : Type*} [Fintype X]

noncomputable def decoder (r : X → Option ℕ) (t : X → ExtOrd) (x : ExtOrd) : ExtOrd :=
  Finset.univ.sup fun d => match r d with
    | none => ⊥
    | some n => stepShifter n ⊥ (t d) x

theorem decoder_witness (r : X → Option ℕ) (t : X → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) : Witness (gTop 1) (decoder r t) := by
  apply Witness.finset_sup (MixedGradeInterpolation.zero_witness 1)
  intro d _
  cases h : r d with
  | none => simpa only [h] using MixedGradeInterpolation.zero_witness 1
  | some n =>
    simpa only [h] using Witness.stepLimit 1 n bot_le (selfVis_bot 1) (hv d)

theorem decoder_read (r : X → Option ℕ) (t : X → ExtOrd)
    (horder : ∀ d e, source (r d) ≤ source (r e) → t d ≤ t e)
    (hbot : ∀ d, r d = none → t d = ⊥) (d : X) : decoder r t (source (r d)) = t d := by
  classical
  cases hd : r d with
  | none =>
    simp only [source, decoder, hbot d hd]
    apply le_antisymm _ bot_le
    apply Finset.sup_le
    intro e _
    cases r e <;> simp only [stepShifter_bot, le_refl]
  | some n =>
    change decoder r t (band n) = t d
    apply le_antisymm
    · apply Finset.sup_le
      intro e _
      cases he : r e with
      | none => exact bot_le
      | some m =>
        change stepShifter m ⊥ (t e) (band n) ≤ t d
        rw [step_band]
        split_ifs with h
        · exact horder e d (by rw [he, hd]; exact band_mono h)
        · exact bot_le
    · have h := Finset.le_sup (s := Finset.univ)
        (f := fun e => match r e with
          | none => (⊥ : ExtOrd)
          | some m => stepShifter m ⊥ (t e) (band n)) (Finset.mem_univ d)
      simpa only [hd, step_band, le_refl, ↓reduceIte, decoder] using h

end Decoder

section Slots

variable {X : Type*} [Fintype X]

open Classical in
/-- Rank counts occurrences, not a quotient. Equal old values still get equal ranks. -/
noncomputable def rank (E : X → ExtOrd) (d : X) : ℕ :=
  (Finset.univ.filter fun e => E e < E d).card

theorem rank_mono {E : X → ExtOrd} {d e : X} (h : E d ≤ E e) : rank E d ≤ rank E e := by
  classical
  apply Finset.card_le_card
  intro a ha
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp ha).2.trans_le h⟩

theorem rank_strict {E : X → ExtOrd} {d e : X} (h : E d < E e) : rank E d < rank E e := by
  classical
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro a ha
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp ha).2.trans h⟩
  · intro heq
    have hd : d ∈ Finset.univ.filter (fun a => E a < E e) := by
      simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using h
    rw [← heq] at hd
    exact (lt_irrefl (E d)) (Finset.mem_filter.mp hd).2

theorem rank_le_iff (E : X → ExtOrd) (d e : X) : rank E d ≤ rank E e ↔ E d ≤ E e := by
  constructor
  · intro h
    by_contra hn
    exact (not_le_of_gt (rank_strict (not_le.mp hn))) h
  · exact rank_mono

theorem rank_lt_card (E : X → ExtOrd) (d : X) : rank E d < Fintype.card X := by
  classical
  change (Finset.univ.filter fun e => E e < E d).card < Finset.univ.card
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨Finset.filter_subset _ _, ?_⟩
  intro heq
  have hd : d ∈ Finset.univ.filter (fun e => E e < E d) := heq.symm ▸ Finset.mem_univ d
  exact (lt_irrefl (E d)) (Finset.mem_filter.mp hd).2

open Classical in
noncomputable def oldBlock (E : X → ExtOrd) (d : X) : Option ℕ :=
  if E d = ⊥ then none else some (2 * rank E d + 2)

noncomputable def oldSource (E : X → ExtOrd) (d : X) : ExtOrd := source (oldBlock E d)

theorem oldSource_bot_iff (E : X → ExtOrd) (d : X) : oldSource E d = ⊥ ↔ E d = ⊥ := by
  classical
  by_cases h : E d = ⊥ <;> simp [oldSource, oldBlock, source, h, SeparatedGradeOne.band]

theorem oldSource_le_iff (E : X → ExtOrd) (d e : X) :
    oldSource E d ≤ oldSource E e ↔ E d ≤ E e := by
  classical
  by_cases hd : E d = ⊥
  · simp [oldSource, oldBlock, source, hd]
  by_cases he : E e = ⊥
  · simp [oldSource, oldBlock, source, hd, he, SeparatedGradeOne.band]
  simp only [oldSource, oldBlock, ite_eq_right hd, ite_eq_right he, source, band_le_iff]
  rw [← rank_le_iff E d e]
  omega

noncomputable def blocks (E : X → ExtOrd) (j : ℕ) : Option X → Option ℕ
  | none => some (2 * j + 1)
  | some d => oldBlock E d

noncomputable def row (E : X → ExtOrd) (j : ℕ) (d : Option X) : ExtOrd := source (blocks E j d)

theorem fresh_ne_old (E : X → ExtOrd) (j : ℕ) (d : X) : row E j none ≠ row E j (some d) := by
  classical
  by_cases hd : E d = ⊥
  · simp [row, blocks, oldBlock, source, hd, SeparatedGradeOne.band]
  · intro h
    have hf : band (2 * j + 1) = band (2 * rank E d + 2) := by
      simpa only [row, blocks, oldBlock, ite_eq_right hd, source] using h
    have h1 := (band_le_iff _ _).mp hf.le
    have h2 := (band_le_iff _ _).mp hf.ge
    omega

open Classical in
/-- The slot is computed from a finite lower cut in the output order. -/
noncomputable def chooseSlot (E q : X → ExtOrd) (v : ExtOrd) : ℕ :=
  Finset.univ.sup fun d => if E d ≠ ⊥ ∧ q d < v then rank E d + 1 else 0

theorem chooseSlot_le (E q : X → ExtOrd) (v : ExtOrd) : chooseSlot E q v ≤ Fintype.card X := by
  classical
  apply Finset.sup_le
  intro d _
  split_ifs
  · exact Nat.succ_le_of_lt (rank_lt_card E d)
  · exact Nat.zero_le _

theorem before_slot {E q : X → ExtOrd} {v : ExtOrd}
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) {d : X}
    (hd : rank E d < chooseSlot E q v) : q d ≤ v := by
  classical
  obtain ⟨e, _, he⟩ := Finset.lt_sup_iff.mp hd
  split_ifs at he with h
  · have hr : rank E d ≤ rank E e := by omega
    exact (horder d e ((rank_le_iff E d e).mp hr)).trans h.2.le
  · omega

theorem after_slot {E q : X → ExtOrd} {v : ExtOrd} {d : X}
    (hn : E d ≠ ⊥) (hd : chooseSlot E q v ≤ rank E d) : v ≤ q d := by
  classical
  by_contra h
  have ht := Finset.le_sup (s := Finset.univ)
    (f := fun e => if E e ≠ ⊥ ∧ q e < v then rank E e + 1 else 0) (Finset.mem_univ d)
  rw [ite_eq_left ⟨hn, not_le.mp h⟩] at ht
  change rank E d + 1 ≤ chooseSlot E q v at ht
  omega

/-- The computed slot fits the full old table and the independent fresh target. -/
theorem chosen_order {E q : X → ExtOrd} (v : ExtOrd)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥) :
    ∀ d e : Option X, row E (chooseSlot E q v) d ≤ row E (chooseSlot E q v) e →
      FreeDiagonal.append q v d ≤ FreeDiagonal.append q v e := by
  classical
  intro d e h
  cases d with
  | none =>
    cases e with
    | none => exact le_rfl
    | some e =>
      by_cases he : E e = ⊥
      · have hh : band (2 * chooseSlot E q v + 1) ≤ ⊥ := by
          simpa only [row, blocks, oldBlock, ite_eq_left he, source] using h
        exact False.elim ((not_ofOrd_le_bot _) hh)
      · have hh : 2 * chooseSlot E q v + 1 ≤ 2 * rank E e + 2 := by
          apply (band_le_iff _ _).mp
          simpa only [row, blocks, oldBlock, ite_eq_right he, source] using h
        change v ≤ q e
        exact after_slot he (by omega)
  | some d =>
    cases e with
    | none =>
      by_cases hd : E d = ⊥
      · change q d ≤ v
        rw [hbot d hd]
        exact bot_le
      · have hh : 2 * rank E d + 2 ≤ 2 * chooseSlot E q v + 1 := by
          apply (band_le_iff _ _).mp
          simpa only [row, blocks, oldBlock, ite_eq_right hd, source] using h
        change q d ≤ v
        exact before_slot horder (by omega)
    | some e => exact horder d e ((oldSource_le_iff E d e).mp h)

/-- A finite, prechosen family covers every ordered old input with any fresh
visible value. Slot choice changes no old source and no output label. -/
theorem exists_slot {E q : X → ExtOrd} {v : ExtOrd}
    (hq : ∀ d, SelfVis 1 (q d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥) :
    ∃ j : Fin (Fintype.card X + 1),
      TransformsTo (fun _ : Option X => 1) (row E j.val) (FreeDiagonal.append q v) := by
  classical
  let j := chooseSlot E q v
  have hbottom : ∀ d : Option X, blocks E j d = none → FreeDiagonal.append q v d = ⊥ := by
    rintro (_ | d) h
    · cases h
    · have hd : E d = ⊥ := by
        by_contra hd
        simp only [blocks, oldBlock, ite_eq_right hd, Option.some_ne_none] at h
      exact hbot d hd
  have hvisible : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append q v d) := by
    rintro (_ | d)
    · exact hv
    · exact hq d
  refine ⟨⟨j, Nat.lt_succ_of_le (chooseSlot_le E q v)⟩, ?_⟩
  apply (decoder_witness (blocks E j) (FreeDiagonal.append q v) hvisible).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right]
  exact (decoder_read (blocks E j) (FreeDiagonal.append q v)
    (chosen_order v horder hbot) hbottom d).symm

/-- A source-only diagonal strictly above every source in every allowed slot. -/
noncomputable def ownerBlock (X : Type*) [Fintype X] : ℕ := 2 * Fintype.card X + 4

theorem row_lt_owner (E : X → ExtOrd) (j : Fin (Fintype.card X + 1)) (d : Option X) :
    row E j.val d < band (ownerBlock X) := by
  classical
  cases d with
  | none =>
    apply band_lt
    have hj := j.isLt
    unfold ownerBlock
    omega
  | some d =>
    by_cases hd : E d = ⊥
    · simp only [row, blocks, oldBlock, ite_eq_left hd, source]
      exact bot_lt_ofOrd _
    · simp only [row, blocks, oldBlock, ite_eq_right hd, source]
      apply band_lt
      have hr := rank_lt_card E d
      unfold ownerBlock
      omega

/-- The same chosen slot also admits an independent dominating owner label.
This appends a row occurrence, not a controller in an enlarged scheme. -/
theorem exists_slot_with_owner {E q : X → ExtOrd} {v U : ExtOrd}
    (hq : ∀ d, SelfVis 1 (q d)) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥)
    (hqU : ∀ d, q d ≤ U) (hvU : v ≤ U) :
    ∃ j : Fin (Fintype.card X + 1),
      TransformsTo (fun _ : Option (Option X) => 1)
        (FreeDiagonal.append (row E j.val) (band (ownerBlock X)))
        (FreeDiagonal.append (FreeDiagonal.append q v) U) := by
  classical
  let j : Fin (Fintype.card X + 1) :=
    ⟨chooseSlot E q v, Nat.lt_succ_of_le (chooseSlot_le E q v)⟩
  let r := FreeDiagonal.append (blocks E j.val) (some (ownerBlock X))
  let t := FreeDiagonal.append (FreeDiagonal.append q v) U
  have hr : ∀ d, source (r d) =
      FreeDiagonal.append (row E j.val) (band (ownerBlock X)) d := by
    rintro (_ | d) <;> rfl
  have ht : ∀ d, SelfVis 1 (t d) := by
    rintro (_ | (_ | d))
    · exact hU
    · exact hv
    · exact hq d
  have hb : ∀ d, r d = none → t d = ⊥ := by
    rintro (_ | (_ | d)) h
    · cases h
    · cases h
    · change oldBlock E d = none at h
      by_cases hd : E d = ⊥
      · exact hbot d hd
      · simp only [oldBlock, ite_eq_right hd, Option.some_ne_none] at h
  have ho : ∀ d e, source (r d) ≤ source (r e) → t d ≤ t e := by
    intro d e h
    rw [hr d, hr e] at h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some e => exact False.elim ((not_le_of_gt (row_lt_owner E j e)) h)
    | some d =>
      cases e with
      | none =>
        cases d with
        | none => exact hvU
        | some d => exact hqU d
      | some e => exact chosen_order v horder hbot d e h
  refine ⟨j, (decoder_witness r t ht).transformsTo ?_⟩
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  exact (decoder_read r t ho hb d).symm

end Slots

end VaughtConjecture.Knight.FreshSourceSlots

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.DonorFreshSlots
section _Consolidated_015

/-! # Independent fresh readings over an actual grade-one donor

The even-block profile is lawful for the unchanged old semantics. This uses
bounded-map source-block repair, not composition of faithful transformations.
At a unique grade-one donor, every lawful old input follows the donor's source
order and bottom flags. The finite slot family therefore covers that entire
input and any independent visible fresh value, literally.

The family is fixed before the input is given. It is not yet a family of cells
in a consistent enlarged scheme: sibling incidences and ambient-active coverage
remain to be constructed. No reference forcing or bountiful extension is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorFreshSlots

open Transform Value ExtOrd FreshSourceSlots DonorSourceRefinement FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

omit [Fintype (D.below (D.cell o))] in
theorem grade_one (ho : D.grade o = 1) (d : D.below (D.cell o)) : D.grade d.1 = 1 := by
  have hl : D.grade d.1 ≤ D.grade o := d.2.2
  have hp := D.grade_pos d.1
  omega

/-- Recoding any lawful grade-one profile into separated even blocks preserves
respect of the old rows, including all incoming witnesses and availability. -/
theorem oldSource_respects {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (ho : D.grade o = 1) :
    RespectsSemanticsBelow sem (D.cell o) (oldSource p) := by
  have hv : ∀ d, SelfVis 1 (p d) := by
    intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  have hr := map_respects_of_bounded_reflecting
    (orderInterpolate_bounded hv (fun d => source_visible (oldBlock p d)))
    (orderInterpolate_bottom_iff (fun d h => (oldSource_bot_iff p d).mp h))
    (fun d => (grade_one ho d).le) hp
  have he : ∀ d, orderInterpolate p (oldSource p) (p d) = oldSource p d :=
    orderInterpolate_read (fun d e h => (oldSource_le_iff p d e).mpr h)
      (fun d h => (oldSource_bot_iff p d).mpr h)
  change RespectsSemanticsBelow sem (D.cell o)
    (fun d => orderInterpolate p (oldSource p) (p d)) at hr
  simpa only [he] using hr

theorem donor_profile_respects (hc : sem.IsConsistent) (ho : D.grade o = 1) :
    RespectsSemanticsBelow sem (D.cell o) (oldSource (sem.E o)) :=
  oldSource_respects (hc o) ho

theorem donor_profile_coded (d : D.below (D.cell o)) :
    IsCodedLabel 1 (oldSource (sem.E o) d) := source_coded _

omit [Fintype (D.below (D.cell o))] in
/-- No displayed ties or order are imposed: the source order is the old donor's. -/
theorem lawful_order {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (d e : D.below (D.cell o))
    (h : sem.E o d ≤ sem.E o e) : p d ≤ p e := by
  obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
  have hd : D.grade d.1 = D.grade o := (grade_one ho d).trans ho.symm
  have he : D.grade e.1 = D.grade o := (grade_one ho e).trans ho.symm
  have hh := hτ.mono h
  rwa [hr d, hr e, min_eq_left (label_le_owner hp hu d hd),
    min_eq_left (label_le_owner hp hu e he)] at hh

omit [Fintype (D.below (D.cell o))] in
theorem lawful_bottom {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (d : D.below (D.cell o)) (hd : sem.E o d = ⊥) : p d = ⊥ := by
  obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
  have hg : D.grade d.1 = D.grade o := (grade_one ho d).trans ho.symm
  have hh := hr d
  rw [hd, hτ.bot, min_eq_left (label_le_owner hp hu d hg)] at hh
  exact hh.symm

/-- A family of at most one more than the old occurrence count serves every
lawful old input and every independent fresh grade-one value. The sources are
chosen from the old row alone, not from the input or its displayed order. -/
theorem covers {p : D.below (D.cell o) → ExtOrd} {v : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) :
    ∃ j : Fin (Fintype.card (D.below (D.cell o)) + 1),
      TransformsTo (fun _ : Option (D.below (D.cell o)) => 1)
        (row (sem.E o) j.val) (FreeDiagonal.append p v) := by
  apply exists_slot
  · intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact lawful_order hp hu ho
  · exact lawful_bottom hp hu ho

/-- The old owner's bound suffices for a freely prescribed dominating owner
of the appended row; the independent fresh label is bounded separately. -/
theorem covers_with_owner {p : D.below (D.cell o) → ExtOrd} {v U : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (hpU : p (owner o) ≤ U) (hvU : v ≤ U) :
    ∃ j : Fin (Fintype.card (D.below (D.cell o)) + 1),
      TransformsTo (fun _ : Option (Option (D.below (D.cell o))) => 1)
        (FreeDiagonal.append (row (sem.E o) j.val)
          (SeparatedGradeOne.band (ownerBlock (D.below (D.cell o)))))
        (FreeDiagonal.append (FreeDiagonal.append p v) U) := by
  apply exists_slot_with_owner
  · intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hU
  · exact lawful_order hp hu ho
  · exact lawful_bottom hp hu ho
  · intro d
    exact (label_le_owner hp hu d ((grade_one ho d).trans ho.symm)).trans hpU
  · exact hvU

theorem old_reading (j : ℕ) (d : D.below (D.cell o)) :
    row (sem.E o) j (some d) = oldSource (sem.E o) d := rfl

theorem fresh_distinct (j : ℕ) (d : D.below (D.cell o)) :
    row (sem.E o) j none ≠ row (sem.E o) j (some d) := fresh_ne_old _ _ _

theorem template_coded (j : ℕ) (d : Option (D.below (D.cell o))) :
    IsCodedLabel 1 (row (sem.E o) j d) := source_coded _

end VaughtConjecture.Knight.DonorFreshSlots

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.PaddedSourceDecoder
section _Consolidated_016

/-! # A finite decoder tail above a preserved capped prefix

Reserve finitely many source blocks, decode a new finite inventory beyond them,
and take the maximum with the old shifter clipped at the output cap. The result
is an actual faithful witness, literal on the clipped prefix and exact on all
tracked new targets above the output cap, including literal top. The source
alphabet bound is explicit. This constructs a scalar map and codes, not a lawful
replacement member, available controller, or uniform source enlargement.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.PaddedSourceDecoder

open Transform Value ExtOrd SharpWitnessComposition SourceBlockPadding

/-- Move nonbottom sources by `b` whole blocks. -/
noncomputable def reserve : ℕ → ExtOrd → ExtOrd
  | 0, x => x
  | b + 1, x => pad (reserve b x)

/-- Erase the reserved blocks; every erased block is killed in its entirety. -/
noncomputable def release : ℕ → ExtOrd → ExtOrd
  | 0, x => x
  | b + 1, x => release b (unpad x)

@[simp] theorem reserve_bot (b : ℕ) : reserve b ⊥ = ⊥ := by
  induction b with
  | zero => rfl
  | succ b ih => simp only [reserve, ih, pad_bot]

@[simp] theorem release_bot (b : ℕ) : release b ⊥ = ⊥ := by
  induction b with
  | zero => rfl
  | succ b ih => simpa only [release, unpad_bot] using ih

/-- The inverse is literal at every padded source, including bottom and top. -/
theorem release_reserve (b : ℕ) (x : ExtOrd) : release b (reserve b x) = x := by
  induction b with
  | zero => rfl
  | succ b ih => simpa only [reserve, release, unpad_pad] using ih

/-- Repeated source padding preserves the finite part exactly. -/
theorem reserve_code (b u j : ℕ) : reserve b (ofOrd (Ordinal.omega0 * u + j)) =
    ofOrd (Ordinal.omega0 * (u + b : ℕ) + j) := by
  induction b with
  | zero => simp only [reserve, Nat.add_zero]
  | succ b ih => rw [reserve, ih, pad_code, Nat.add_assoc]

/-- Precomposition is justified by exact replacement commutation, not transitivity. -/
theorem witness_release {g : ℕ → ExtOrd} {τ : ExtOrd → ExtOrd}
    (hτ : Witness g τ) (b : ℕ) : Witness g (fun x => τ (release b x)) := by
  induction b with
  | zero => exact hτ
  | succ b ih => exact witness_precompose_unpad ih

private theorem unpad_lt_floor {b : ℕ} {x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * (b + 1 : ℕ))) :
    unpad x < ofOrd (Ordinal.omega0 * b) := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [unpad_bot]; exact bot_lt_ofOrd _
  · exact False.elim (not_lt_of_ge le_top hx)
  · by_cases hα : Ordinal.omega0 ≤ α
    · have he : pad (unpad (ofOrd α)) = ofOrd α := by
        rw [unpad_ofOrd, ite_eq_left hα, pad_ofOrd, Ordinal.add_sub_cancel_of_le hα]
      have hp : pad (ofOrd (Ordinal.omega0 * b)) =
          ofOrd (Ordinal.omega0 * (b + 1 : ℕ)) := by
        simpa only [Nat.cast_zero, add_zero] using pad_code b 0
      by_contra hn
      have hle := pad_mono (not_lt.mp hn)
      rw [he, hp] at hle
      exact not_lt_of_ge hle hx
    · rw [unpad_ofOrd, ite_eq_right hα]
      exact bot_lt_ofOrd _

/-- The decoder sees bottom on the entire reserved prefix, not just listed sources. -/
theorem release_eq_bot_of_lt {b : ℕ} {x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * b)) : release b x = ⊥ := by
  induction b generalizing x with
  | zero =>
    change x = ⊥
    rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
    · rfl
    · exact False.elim (not_lt_of_ge le_top hx)
    · have hα := ofOrd_lt_ofOrd.mp hx
      simp only [Nat.cast_zero, mul_zero, not_lt_zero] at hα
  | succ b ih => exact ih (unpad_lt_floor hx)

/-- An alphabet of block bound `t` moves to block bound `t + b`. -/
theorem reserve_mem_codedAlphabet {t K : ℕ} {x : ExtOrd}
    (hx : x ∈ ExtOrd.codedAlphabet t K) (b : ℕ) :
    reserve b x ∈ ExtOrd.codedAlphabet (t + b) K := by
  rcases mem_codedAlphabet_iff.mp hx with rfl | ⟨u, j, hu, hj, rfl⟩
  · exact mem_codedAlphabet_iff.mpr (Or.inl (reserve_bot b))
  · exact mem_codedAlphabet_iff.mpr
      (Or.inr ⟨u + b, j, Nat.add_le_add_right hu b, hj, reserve_code b u j⟩)

/-- The actual finite tail code. Original literal top is represented by a proper code. -/
noncomputable def encode (S : Finset Ordinal.{0}) (K b : ℕ) (y : ExtOrd) : ExtOrd :=
  reserve b (canonicalNormalizer S K y)

/-- Exact alphabet accounting: no availability of this much room in a tower is assumed. -/
theorem encode_mem (S : Finset Ordinal.{0}) (K b : ℕ) (y : ExtOrd) :
    encode S K b y ∈ ExtOrd.codedAlphabet (S.card + b) K :=
  reserve_mem_codedAlphabet (canonicalNormalizer_mem_codedAlphabet le_rfl y) b

/-- Exact readback before taking any maximum with the old witness. -/
theorem decode_encode (S : Finset Ordinal.{0}) {K b : ℕ} {y : ExtOrd}
    (hy : y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) :
    canonicalDecoder S K (release b (encode S K b y)) = y := by
  rw [encode, release_reserve, canonicalDecoder_canonicalNormalizer hy]

/-- Distinct tracked targets remain distinct even when their old capped values coincide. -/
theorem encode_eq_iff (S : Finset Ordinal.{0}) {K b : ℕ} {x y : ExtOrd}
    (hx : x = ⊥ ∨ x = ⊤ ∨ ∃ α ∈ S, x = ofOrd α)
    (hy : y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) :
    encode S K b x = encode S K b y ↔ x = y := by
  constructor
  · intro he
    have := congrArg (fun z => canonicalDecoder S K (release b z)) he
    simpa only [decode_encode S hx, decode_encode S hy] using this
  · exact congrArg (encode S K b)

/-- Every nonbottom tracked target really is placed beyond the reserved blocks. -/
theorem encode_ge_floor (S : Finset Ordinal.{0}) {K b : ℕ} {y : ExtOrd}
    (hy : y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) (hyb : y ≠ ⊥) :
    ofOrd (Ordinal.omega0 * b) ≤ encode S K b y := by
  by_contra hn
  have he := decode_encode (K := K) (b := b) S hy
  rw [release_eq_bot_of_lt (not_le.mp hn), canonicalDecoder_bot] at he
  exact hyb he.symm

/-- Even the code for literal top is a proper ordinal, not the top source. -/
theorem encode_top_proper (S : Finset Ordinal.{0}) (K b : ℕ) :
    ∃ u j : ℕ, u ≤ S.card + b ∧ j ≤ K + 1 ∧
      encode S K b ⊤ = ofOrd (Ordinal.omega0 * u + j) := by
  rcases mem_codedAlphabet_iff.mp (encode_mem S K b ⊤) with he | he
  · have hb := encode_ge_floor (K := K) (b := b) S (Or.inr (Or.inl rfl)) top_ne_bot
    rw [he] at hb
    exact False.elim (not_ofOrd_le_bot _ hb)
  · exact he

/-- Join a clipped old witness to the new decoder. The join uses existing normalized
witness closure; its decoder is precomposed only with the exact source inverse. -/
noncomputable def extend (S : Finset Ordinal.{0}) (K b : ℕ)
    (σ : ExtOrd → ExtOrd) (γ : ExtOrd) (x : ExtOrd) : ExtOrd :=
  max (min (σ x) γ) (canonicalDecoder S K (release b x))

/-- The extension is globally faithful, including the higher-threshold bottom clauses. -/
theorem extend_witness (S : Finset Ordinal.{0}) {K b : ℕ}
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ) :
    Witness (gTop K) (extend S K b σ γ) :=
  (FreeDiagonal.clip_witness hσ hγ).max
    (witness_release (isStepShifter_canonicalDecoder (S := S) (K := K)).normalizedWitness b)

/-- Every value before the tail remains exactly the old value capped at `γ`. -/
theorem extend_before (S : Finset Ordinal.{0}) {K b : ℕ}
    {σ : ExtOrd → ExtOrd} {γ x : ExtOrd} (hx : x < ofOrd (Ordinal.omega0 * b)) :
    extend S K b σ γ x = min (σ x) γ := by
  rw [extend, release_eq_bot_of_lt hx, canonicalDecoder_bot, max_bot_right]

/-- New high targets are read literally, with no restriction on their finite part.
Bottom is allowed when the cap is bottom; top is handled by its proper code. -/
theorem extend_encode (S : Finset Ordinal.{0}) {K b : ℕ}
    {σ : ExtOrd → ExtOrd} {γ y : ExtOrd}
    (hy : y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) (hγy : γ ≤ y) :
    extend S K b σ γ (encode S K b y) = y := by
  rw [extend, encode, release_reserve, canonicalDecoder_canonicalNormalizer hy]
  exact max_eq_right ((min_le_right _ _).trans hγy)

/-- The proposed new source map preserves output caps on every pair of sources
agreeing below an interior source cut. Nothing requires the old map to attain `γ`. -/
theorem extend_cap_agreement (S : Finset Ordinal.{0}) {K b : ℕ}
    {σ : ExtOrd → ExtOrd} {γ a x y : ExtOrd}
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ)
    (ha : a < ofOrd (Ordinal.omega0 * b)) (hactive : γ ≤ σ a)
    (hxy : min x a = min y a) :
    min (extend S K b σ γ x) γ = min (σ y) γ :=
  CapFirstScalar.map_cap_agreement_of_clipped_prefix hσ.mono
    (extend_witness S hσ hγ).mono
    (fun _ hz => extend_before S (hz.trans_lt ha)) hxy hactive

/-- Finite interpolation with a capped infinite prefix. The construction supplies
both the shifter and its new finite codes, with an explicit alphabet bound. The
inventory need track only the new targets, not the old witness's range. -/
theorem finite_tail (S : Finset Ordinal.{0}) {K b : ℕ}
    {σ : ExtOrd → ExtOrd} {γ a : ExtOrd}
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ)
    (ha : a < ofOrd (Ordinal.omega0 * b)) :
    ∃ τ code : ExtOrd → ExtOrd, Witness (gTop K) τ ∧
      (∀ x, x ≤ a → τ x = min (σ x) γ) ∧
      (∀ y, code y ∈ ExtOrd.codedAlphabet (S.card + b) K) ∧
      (∀ y, (y = ⊥ ∨ y = ⊤ ∨ ∃ α ∈ S, y = ofOrd α) →
        γ ≤ y → τ (code y) = y) :=
  ⟨extend S K b σ γ, encode S K b, extend_witness S hσ hγ,
    fun _ hx => extend_before S (hx.trans_lt ha), encode_mem S K b,
    fun _ hy hγy => extend_encode S hy hγy⟩

/-- Direct consumer for a proposed replacement labelling. The decoder-tail map
preserves every ambient cap and gives actual respect. The protected set may mix
old-prefix reads with the newly encoded high targets. No locality, availability,
or equality of caps is hidden in the boundary condition. -/
theorem lift_of_source_agreement
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r s q p : D.below BJ → ExtOrd} {K b : ℕ} {σ : ExtOrd → ExtOrd} {γ a : ExtOrd}
    (S : Finset Ordinal.{0}) (fixedCells : Set (D.below BJ))
    (hr : RespectsSemanticsBelow sem BJ r) (hq : RespectsSemanticsBelow sem BJ q)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hσ : Witness (gTop K) σ) (hγ : SelfVis K γ) (hγb : γ ≠ ⊥)
    (ha : a < ofOrd (Ordinal.omega0 * b)) (hactive : γ ≤ σ a)
    (hsource : ∀ d, min (r d) a = min (s d) a)
    (hread : ∀ d, min (σ (s d)) γ = min (q d) γ)
    (hfixed : ∀ d ∈ fixedCells,
      (r d < ofOrd (Ordinal.omega0 * b) ∧ p d = min (σ (r d)) γ) ∨
      (r d = encode S K b (p d) ∧ γ ≤ p d ∧
        (p d = ⊥ ∨ p d = ⊤ ∨ ∃ α ∈ S, p d = ofOrd α))) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d ∈ fixedCells, q' d = p d) ∧
      (∀ d, min (q' d) γ = min (q d) γ) := by
  let τ := extend S K b σ γ
  have hτ : Witness (gTop K) τ := extend_witness S hσ hγ
  have hag d : min (τ (r d)) γ = min (q d) γ :=
    (extend_cap_agreement S hσ hγ ha hactive (hsource d)).trans (hread d)
  refine ⟨fun d => τ (r d),
    map_respects_of_positive_cap_agreement hr hq hK (boundedMap_of_witness hτ) hγb hag,
    ?_, hag⟩
  intro d hd
  rcases hfixed d hd with ⟨hbefore, hp⟩ | ⟨hrcode, hp, htracked⟩
  · exact (extend_before S hbefore).trans hp.symm
  · change extend S K b σ γ (r d) = p d
    rw [hrcode]
    exact extend_encode S htracked hp

end VaughtConjecture.Knight.PaddedSourceDecoder

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.PairedSlotDecoder
section _Consolidated_017

/-! # Constructed right-filled decoder for the paired slots

One affine ray serves each hosted orbit and one constant step serves each point.
Their finite maximum reads the occupied slots literally. Before each next group,
a step beginning just past every preceding occupied block raises unused strips
to the greatest grid value below the next group's floor. A final step supplies
the chosen ceiling after the last group. These are genuine faithful witnesses:
clause 5 holds at every threshold, including the bottom-suppressor tail.

The resulting decoder is exact, bounded by any visible ceiling of the inventory,
and orbit-supported over the original boundary when that ceiling belongs to the
grid. It constructs the outgoing transformation of a normalized finite profile.
Bottom reflection is neither needed nor claimed. The initial-gap control shows
where right-filling improves on the occupied rays alone.

Still open: a bottom-reflecting incoming normalization witness, the decoder
comparison at the largest common source-grid cut, normalization idempotence,
and the coupled lawful-section producer. Thus this is not source-prefix
extension, semantic amalgamation, or a bountifulness theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotDecoder
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

def piece (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ExtOrd → ExtOrd := by
  classical
  exact if Orbit j S a then
    FiniteOrbitEmbedding.ray j (Ordinal.omega0 * block j S a) (limitPart a)
  else stepShifter (block j S a) ⊥ (ofOrd a)

theorem piece_witness {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : Witness (gTop j) (piece j S a) := by
  unfold piece
  split_ifs with ho
  · exact (FiniteOrbitEmbedding.ray_step j (limitPart_idem a)).normalizedWitness
  · exact Witness.stepLimit j _ bot_le (selfVis_bot j)
      (selfVis_ofOrd_iff.mpr (by
        by_contra hn
        exact ho (orbit_of_invisible ha (not_le.mp hn))))

theorem piece_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) (x : ExtOrd) :
    piece j S a x ≤ ofOrd (ceiling j S a) := by
  unfold piece ceiling
  split_ifs with ho
  · exact FiniteOrbitEmbedding.ray_le _ _ _ _
  · rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact bot_le
    · exact le_rfl
    · change (if _ then _ else _) ≤ _
      split_ifs <;> simp

theorem piece_at {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    piece j S a (encode j S b) = ofOrd b := by
  have hblock := block_eq_of_key_eq ha hb hk
  have ho := orbit_iff_of_key_eq ha hb hk
  by_cases hoa : Orbit j S a
  · have hob := ho.mp hoa
    have hl : limitPart a = limitPart b := by
      simpa only [key, ite_eq_left hoa, ite_eq_left hob] using hk
    simp only [piece, ite_eq_left hoa, encode, offset, ite_eq_left hob, hblock]
    rw [FiniteOrbitEmbedding.ray_at j (limitPart_mul_nat _) hob.1, hl,
      limitPart_add_finitePart]
  · have hob : ¬ Orbit j S b := fun h => hoa (ho.mpr h)
    have hab : a = b := by
      simpa only [key, ite_eq_right hoa, ite_eq_right hob] using hk
    simp only [piece, ite_eq_right hoa, hab]
    apply stepShifter_of_ge
    exact ofOrd_le_ofOrd.mpr le_self_add

theorem piece_before {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) :
    piece j S b (encode j S a) = ⊥ := by
  have hb := block_lt_of_key_lt ha hk
  have hbo : (block j S a : Ordinal.{0}) < block j S b := Nat.cast_lt.mpr hb
  unfold piece
  split_ifs
  · rw [encode, FiniteOrbitEmbedding.ray_ofOrd, limitPart_mul_add,
      ite_eq_left (by simpa only [Nat.cast_zero, add_zero] using code_add_lt_mul hbo 0)]
  · exact stepShifter_of_lt (ofOrd_ne_bot _)
      (ofOrd_lt_ofOrd.mpr (code_add_lt_mul hbo _))

def occupied (j : ℕ) (S : Finset Ordinal.{0}) (x : ExtOrd) : ExtOrd :=
  S.sup (fun a => piece j S a x)

theorem occupied_witness (j : ℕ) (S : Finset Ordinal.{0}) :
    Witness (gTop j) (occupied j S) :=
  Witness.finset_sup (MixedGradeInterpolation.zero_witness j) S (fun _ ha => piece_witness ha)

theorem occupied_encode {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : occupied j S (encode j S a) = ofOrd a := by
  apply le_antisymm
  · apply Finset.sup_le
    intro b hb
    rcases lt_trichotomy (key j S b) (key j S a) with hk | hk | hk
    · exact (piece_le j S b _).trans (ofOrd_le_ofOrd.mpr (ceiling_le_of_key_lt hk))
    · exact (piece_at hb ha hk).le
    · rw [piece_before ha hk]
      exact bot_le
  · rw [← piece_at ha ha rfl]
    exact Finset.le_sup (f := fun b => piece j S b (encode j S a)) ha
/-- The first source block not occupied by an earlier group. -/
def gapStart (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ :=
  S.sup (fun b => if key j S b < key j S a then block j S b + 1 else 0)

theorem gapStart_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    gapStart j S a ≤ block j S a := by
  apply Finset.sup_le
  intro b hb
  split_ifs with hk
  · exact block_lt_of_key_lt hb hk
  · exact Nat.zero_le _

theorem block_lt_gapStart {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) :
    block j S a < gapStart j S b := by
  change block j S a + 1 ≤ gapStart j S b
  unfold gapStart
  apply Finset.le_sup_of_le ha
  simp only [ite_eq_left hk, le_refl]

def gap (j : ℕ) (S : Finset Ordinal.{0}) (G : Finset ExtOrd)
    (a : Ordinal.{0}) : ExtOrd → ExtOrd :=
  stepShifter (gapStart j S a) ⊥ (RightFilledGap.floor G (ofOrd (key j S a)))

theorem step_zero_le (n : ℕ) (c x : ExtOrd) : stepShifter n ⊥ c x ≤ c := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · exact bot_le
  · exact le_rfl
  · change (if _ then _ else _) ≤ _
    split_ifs <;> simp

theorem gap_witness {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (a : Ordinal.{0}) :
    Witness (gTop j) (gap j S G a) := by
  apply Witness.stepLimit j _ bot_le (selfVis_bot j)
  rcases RightFilledGap.floor_eq_bot_or_mem G (ofOrd (key j S a)) with hb | hm
  · rw [hb]; exact selfVis_bot j
  · exact hG _ hm

theorem gap_encode_le {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {a b : Ordinal.{0}} (ha : a ∈ S) :
    gap j S G b (encode j S a) ≤ ofOrd a := by
  by_cases hk : key j S b ≤ key j S a
  · exact (step_zero_le _ _ _).trans ((RightFilledGap.floor_le _ _).trans
      (ofOrd_le_ofOrd.mpr (hk.trans (key_le j S a))))
  · have hblock := block_lt_gapStart ha (not_le.mp hk)
    have he : gap j S G b (encode j S a) = ⊥ :=
      stepShifter_of_lt (ofOrd_ne_bot _)
        (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr hblock) _))
    rw [he]
    exact bot_le

def tailStart (j : ℕ) (S : Finset Ordinal.{0}) : ℕ := S.sup (block j S) + 1

/-- Occupied pieces, right-filled gaps, and the terminal ceiling. -/
def decode (j : ℕ) (S : Finset Ordinal.{0}) (G : Finset ExtOrd)
    (C x : ExtOrd) : ExtOrd :=
  max (occupied j S x)
    (max (S.sup (fun a => gap j S G a x)) (stepShifter (tailStart j S) ⊥ C x))

theorem decode_witness {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    Witness (gTop j) (decode j S G C) :=
  (occupied_witness j S).max
    ((Witness.finset_sup (MixedGradeInterpolation.zero_witness j) S
      (fun a _ => gap_witness hG a)).max
      (Witness.stepLimit j _ bot_le (selfVis_bot j) hC))

theorem decode_encode {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    {a : Ordinal.{0}} (ha : a ∈ S) : decode j S G C (encode j S a) = ofOrd a := by
  have htail : stepShifter (tailStart j S) ⊥ C (encode j S a) = ⊥ := by
    apply stepShifter_of_lt (ofOrd_ne_bot _)
    apply ofOrd_lt_ofOrd.mpr
    apply code_add_lt_mul
    exact Nat.cast_lt.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := block j S) ha))
  rw [decode, occupied_encode ha, htail, max_eq_left bot_le]
  apply max_eq_left
  apply Finset.sup_le
  intro b _
  exact gap_encode_le ha

theorem decode_gap_reaches {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C x h : ExtOrd} {a : Ordinal.{0}}
    (ha : a ∈ S) (hh : h ∈ G) (hfloor : h ≤ ofOrd (key j S a))
    (hx : ofOrd (Ordinal.omega0 * gapStart j S a) ≤ x) :
    h ≤ decode j S G C x := by
  have hg : gap j S G a x = RightFilledGap.floor G (ofOrd (key j S a)) :=
    stepShifter_of_ge hx
  calc h ≤ gap j S G a x := hg ▸ RightFilledGap.le_floor hh hfloor
    _ ≤ S.sup (fun b => gap j S G b x) := Finset.le_sup (f := fun b => gap j S G b x) ha
    _ ≤ decode j S G C x := (le_max_left _ _).trans (le_max_right _ _)

theorem decode_tail {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd}
    {C x : ExtOrd} (hx : ofOrd (Ordinal.omega0 * tailStart j S) ≤ x) :
    C ≤ decode j S G C x := by
  have he := stepShifter_of_ge (c₀ := (⊥ : ExtOrd)) (c₁ := C) hx
  rw [decode, he]
  exact (le_max_right _ _).trans (le_max_right _ _)

theorem ceiling_eq_replace {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : ofOrd (ceiling j S a) = extVisibilityReplace (ofOrd a) j j := by
  by_cases hf : finitePart a < j
  · simp only [ceiling, ite_eq_left (orbit_of_invisible ha hf),
      extVisibilityReplace_of_finitePart_lt hf]
  · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hf)]
    unfold ceiling
    split_ifs with ho
    · have he : finitePart a = j := le_antisymm ho.1 (not_lt.mp hf)
      rw [← he, limitPart_add_finitePart]
    · rfl

theorem decode_le {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis j C) (hS : ∀ a ∈ S, ofOrd a ≤ C) (x : ExtOrd) :
    decode j S G C x ≤ C := by
  apply max_le
  · apply Finset.sup_le
    intro a ha
    apply (piece_le j S a x).trans
    rw [ceiling_eq_replace ha]
    exact extVisibilityReplace_le_of_le_selfVis le_rfl hC (hS a ha)
  · apply max_le
    · apply Finset.sup_le
      intro a ha
      exact (step_zero_le _ _ _).trans ((RightFilledGap.floor_le _ _).trans
        ((ofOrd_le_ofOrd.mpr (key_le j S a)).trans (hS a ha)))
    · exact step_zero_le _ _ _

theorem decode_top {j : ℕ} {S : Finset Ordinal.{0}} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis j C) (hS : ∀ a ∈ S, ofOrd a ≤ C) : decode j S G C ⊤ = C :=
  le_antisymm (decode_le hC hS _) (decode_tail le_top)

theorem initial_gap_reaches {j : ℕ} {a : Ordinal.{0}} {G : Finset ExtOrd}
    {C h : ExtOrd} (ha : finitePart a < j) (hh : h ∈ G)
    (hfloor : h ≤ ofOrd (limitPart a)) :
    h ≤ decode j {a} G C (ofOrd j) := by
  apply decode_gap_reaches (Finset.mem_singleton_self a) hh
  · simpa only [key, ite_eq_left (orbit_of_invisible (Finset.mem_singleton_self a) ha)]
      using hfloor
  · have hg : gapStart j {a} a = 0 := by simp [gapStart]
    rw [hg]
    apply ofOrd_le_ofOrd.mpr
    simp

theorem occupied_initial_gap {j : ℕ} {a : Ordinal.{0}} (ha : finitePart a < j) :
    occupied j {a} (ofOrd j) = ⊥ := by
  have ho := orbit_of_invisible (Finset.mem_singleton_self a) ha
  have hr : PairedSlotEncoding.rank j {a} a = 0 := by
    simp [PairedSlotEncoding.rank, PairedSlotEncoding.keys]
  have hb : block j {a} a = 2 := by simp [block, hr, ho]
  simp only [occupied, Finset.sup_singleton, piece, ite_eq_left ho, hb,
    FiniteOrbitEmbedding.ray_ofOrd, limitPart_natCast]
  have hpos : (0 : Ordinal.{0}) < ((2 : ℕ) : Ordinal.{0}) := by norm_num
  rw [ite_eq_left (mul_pos Ordinal.omega0_pos hpos)]

section Profile
variable {X : Type*} [Fintype X]

theorem decode_normalize {j : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hp : ∀ d, p d ≠ ⊤) (d : X) :
    decode j (values p) G C (PairedSlotEncoding.normalize j p d) = p d := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [PairedSlotEncoding.normalize, hb]
    exact (decode_witness hG hC).bot
  · exact (hp d ht).elim
  · rw [normalize_ofOrd ha, ha]
    exact decode_encode (mem_values.mpr ⟨d, ha⟩)

/-- An actual outgoing witness, with no pre-existing transformation assumed. -/
theorem normalized_transforms {j : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (grade : X → ℕ) (hgrade : ∀ d, grade d ≤ j)
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hp : ∀ d, p d ≠ ⊤) :
    TransformsTo grade (PairedSlotEncoding.normalize j p) p := by
  apply (decode_witness (S := values p) hG hC).transformsTo
  intro d
  rw [decode_normalize hG hC hp d, gTop_of_le (hgrade d), min_top_right]

omit [Fintype X] in
private theorem supported_max {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} {a b : ExtOrd}
    (ha : OrbitPrefixSupport.Supported K G p a)
    (hb : OrbitPrefixSupport.Supported K G p b) :
    OrbitPrefixSupport.Supported K G p (max a b) := by
  rcases le_total a b with h | h
  · rwa [max_eq_right h]
  · rwa [max_eq_left h]

omit [Fintype X] in
private theorem supported_sup {I : Type*} (s : Finset I) {K : ℕ} {G : Set ExtOrd}
    {p : X → ExtOrd} {f : I → ExtOrd}
    (hf : ∀ a ∈ s, OrbitPrefixSupport.Supported K G p (f a)) :
    OrbitPrefixSupport.Supported K G p (s.sup f) := by
  classical
  apply Finset.sup_induction (p := OrbitPrefixSupport.Supported K G p)
  · exact Or.inl rfl
  · intro a ha b hb
    exact supported_max ha hb
  · exact hf

omit [Fintype X] in
private theorem supported_boundary {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} (d : X) :
    OrbitPrefixSupport.Supported K G p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

theorem piece_supported {j K : ℕ} {p : X → ExtOrd} {G : Set ExtOrd}
    (hj : j ≤ K) {a : Ordinal.{0}} (ha : a ∈ values p) (x : ExtOrd) :
    OrbitPrefixSupport.Supported K G p (piece j (values p) a x) := by
  unfold piece
  split_ifs with ho
  · obtain ⟨b, hb, hbj, hba⟩ := ho.2
    obtain ⟨d, hd⟩ := mem_values.mp hb
    have hs (i : ℕ) (hi : i ≤ j) :
        OrbitPrefixSupport.Supported K G p (ofOrd (limitPart a + i)) :=
      Or.inr (Or.inr ⟨d, i, hi.trans hj, by
        rw [hd, extVisibilityReplace_of_finitePart_lt (hbj.trans_le hj), hba]⟩)
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact Or.inl rfl
    · exact hs j le_rfl
    · rw [FiniteOrbitEmbedding.ray_ofOrd]
      split_ifs
      · exact Or.inl rfl
      · exact hs _ (min_le_right _ _)
      · exact hs j le_rfl
  · obtain ⟨d, hd⟩ := mem_values.mp ha
    have hs : OrbitPrefixSupport.Supported K G p (ofOrd a) := hd ▸ supported_boundary d
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · exact Or.inl rfl
    · exact hs
    · change OrbitPrefixSupport.Supported K G p (if _ then _ else _)
      split_ifs <;> first | exact Or.inl rfl | exact hs

/-- Every output, not only the represented boundary values, has orbit support. -/
theorem decode_supported {j K : ℕ} {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hj : j ≤ K) (hC : C ∈ G) (x : ExtOrd) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (decode j (values p) G C x) := by
  apply supported_max
  · exact supported_sup _ (fun a ha => piece_supported hj ha x)
  · apply supported_max
    · apply supported_sup
      intro a _
      have hs : OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
          (RightFilledGap.floor G (ofOrd (key j (values p) a))) := by
        rcases RightFilledGap.floor_eq_bot_or_mem G _ with hb | hm
        · exact Or.inl hb
        · exact Or.inr (Or.inl hm)
      rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · exact Or.inl rfl
      · exact hs
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (if _ then _ else _)
        split_ifs <;> first | exact Or.inl rfl | exact hs
    · rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl hC)
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (if _ then _ else _)
        split_ifs <;> first | exact Or.inl rfl | exact Or.inr (Or.inl hC)
theorem decode_other_prefix {j : ℕ} {p q : X → ExtOrd} {G : Finset ExtOrd}
    {C : ExtOrd} {h : Ordinal.{0}}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hq : ∀ d, q d ≠ ⊤)
    (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (d : X) (hd : p d < ofOrd h) :
    decode j (values q) G C (PairedSlotEncoding.normalize j p d) = p d := by
  rw [normalize_prefix hh hpq d hd, decode_normalize hG hC hq d]
  exact (eq_of_cap_eq_lt (hpq d) hd).symm

end Profile

end
end VaughtConjecture.Knight.PairedSlotDecoder

end

end _Consolidated_017
