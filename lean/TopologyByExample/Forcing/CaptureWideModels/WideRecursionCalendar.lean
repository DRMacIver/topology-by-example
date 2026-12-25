/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursionTheta
public import TopologyByExample.Forcing.CaptureWideModels.WideCalendar
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Definable `ω₂` calendar, record packing, and `books_earlier` for `2 Q S`

Provides the internal book-packing layer for running `exists_ord_seq_of_step`
along `s.base.κ` (`= aleph2In s.middle.carrier`):

1. `wideRecSpace s c paramSpace`: the internal target set
   `{0, 1, 2} × ((ω → rowSpace s c) × paramSpace)` in `s.middle.carrier`
   bounding every single-stage `(kind, rows, param)` record.
2. `unpackKinds`, `unpackBook`, `unpackParams`: definable projections from
   a partial sequence `r : δ → wideRecSpace` to `(kinds, books n, params)`.
3. Exact restriction / insertion / function / domain lemmas
   (`unpackKinds_isFunction`, `unpackKinds_dom`, `restrict_unpackKinds`,
   `restrict_unpackBook`, `unpackKinds_insert`, `unpackBook_insert`).
4. `books_earlier_of_rec_earlier`: if every proper prefix `restrict r j`
   lies in `M₀[G_prep ↾ j]`, then `restrict (unpackBook r n) j` lies in
   `M₀[G_prep ↾ j]` for every `n : ℕ` (discharging `RemapStageData.books_earlier`
   in one shot via `mkFuncIn_mem`).
5. `wide_book_recursion`: executes `exists_ord_seq_of_step` along `s.base.κ`
   to build the full `ω₂`-length record sequence inside `s.middle.carrier`.
6. `wide_calendar_of_small`: wrapper around `wide_requests_calendar` and
   `s.small` yielding a cofinal `WideCalendar` on `requestsWide s.middle.carrier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

/-! ### 1. Request classification on `requestsWide` -/

/-- The three request classes scheduled on `requestsWide V`. -/
inductive WideReqClass where
  /-- Speed prediction request (`w ∈ speeds`) served by an ultrafilter Laver fan `L`. -/
  | speed
  /-- Graph-coding request (`w ∈ aleph1In V`) served by an ultrafilter Laver fan `L`. -/
  | graph
  /-- Souslin-tree projection slot request (`w ∈ slots (aleph1In V)`), triggering the
  Case 1 (`S`) / Case 2 (`C_l ↾ B`) dichotomy. -/
  | tree
  deriving DecidableEq

/-- Membership of `requestsWide V` decomposes into `speeds`, `aleph1In V`, and
`slots (aleph1In V)`. -/
theorem mem_requestsWide_iff {V : Set ZFSet.{u}} [TransitiveModel V] {w : ZFSet.{u}} :
    w ∈ requestsWide V ↔ w ∈ speeds ∨ w ∈ aleph1In V ∨ w ∈ CaptureBranch.slots (aleph1In V) := by
  simp only [requestsWide, CaptureIteration.Plan.requests, ZFSet.mem_union]
  tauto

/-- Obtain a cofinal `WideCalendar` on `requestsWide s.middle.carrier` from
`2^ℵ₁ = ℵ₂` in `s.ground.carrier`. -/
theorem wide_calendar_of_small (s : WideSource.{u})
    (hsmall : HasInjectionIn s.ground.carrier
      (TransitiveModel.powersetIn s.ground.carrier (aleph1In s.ground.carrier))
      (aleph2In s.ground.carrier)) :
    ∃ b, WideCalendar s.middle.carrier s.base.reservoir (requestsWide s.middle.carrier) b :=
  s.calendar hsmall

/-! ### 2. Internal record space for `exists_ord_seq_of_step` -/

/-- The three coordinate-kind tags `{0, 1, 2}` (`tree = 0`, `fan = 1`, `borel = 2`). -/
def kindTagSet : ZFSet.{u} :=
  {CoordKind.tree.toZF, CoordKind.fan.toZF, CoordKind.borel.toZF}

/-- `kindTagSet` belongs to any transitive model `M`. -/
theorem kindTagSet_mem {M : Set ZFSet.{u}} [TransitiveModel M] : kindTagSet.{u} ∈ M :=
  have h : ∀ k : ℕ, zfNat.{u} k ∈ M := fun k ↦
    TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  insert_mem (h 0) (insert_mem (h 1) (singleton_mem (h 2)))

/-- Every `CoordKind.toZF` belongs to `kindTagSet`. -/
theorem coordKind_toZF_mem (kd : CoordKind) : kd.toZF ∈ kindTagSet.{u} := by
  cases kd <;> simp [kindTagSet, CoordKind.toZF]

/-- Ambient set containing every `(extraZeroLift s c n).P` as a subset. -/
def extraAmbient (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  TransitiveModel.powersetIn s.middle.carrier (ZFSet.prod ZFSet.omega.{u} c.J)

/-- `extraAmbient s c` belongs to `s.middle.carrier`. -/
theorem extraAmbient_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    extraAmbient s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem omega_mem (s.ground_sub c.forest.mem))

/-- Every condition of `extraZeroLift s c n` belongs to `extraAmbient s c`. -/
theorem extraZeroLift_sub_extraAmbient (s : WideSource.{u})
    (c : Construction s.ground.carrier) (n : ℕ) :
    (extraZeroLift s c n).P ⊆ extraAmbient s c := by
  intro a ha
  have haf : ZFSet.IsFunc (zfNat n) c.J a := c.forest.mem_power.mp ha
  refine (mem_powersetIn (prod_mem omega_mem (s.ground_sub c.forest.mem))).mpr
    ⟨TransitiveModel.trans (extraZeroLift s c n).P_mem ha, fun w hw ↦ ?_⟩
  obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hw)
  exact ZFSet.pair_mem_prod.mpr
    ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi, ht⟩

/-- Ambient space of single-stage `PairTest` rows across all arities `n : ℕ`. -/
def wideRowSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  TransitiveModel.powersetIn s.middle.carrier
    (ZFSet.prod (ZFSet.prod (extraAmbient s c) s.base.reservoir)
      (ZFSet.prod (entries s.middle.carrier true) (entries s.middle.carrier true)))

/-- `wideRowSpace s c` belongs to `s.middle.carrier`. -/
theorem wideRowSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    wideRowSpace s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    (prod_mem (entries_mem true) (entries_mem true)))

/-- `∅ ∈ wideRowSpace s c`. -/
theorem empty_mem_wideRowSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    (∅ : ZFSet.{u}) ∈ wideRowSpace s c :=
  (mem_powersetIn (prod_mem (prod_mem (extraAmbient_mem s c) s.base.reservoir_mem)
    (prod_mem (entries_mem true) (entries_mem true)))).mpr
    ⟨empty_mem _, ZFSet.empty_subset _⟩

/-- Space of `ω`-indexed sequences of single-stage rows (`n ↦ apply (books n) j`). -/
def wideBookRowSeqSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  funsIn s.middle.carrier ZFSet.omega.{u} (wideRowSpace s c)

/-- `wideBookRowSeqSpace s c` belongs to `s.middle.carrier`. -/
theorem wideBookRowSeqSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    wideBookRowSeqSpace s c ∈ s.middle.carrier :=
  funsIn_mem omega_mem (wideRowSpace_mem s c)

/-- The constant-empty row sequence `ω → {∅}` inside `wideBookRowSeqSpace s c`. -/
def emptyBookRowSeq (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  ZFSet.pairSep (fun _ y ↦ y = ∅) ZFSet.omega.{u} (wideRowSpace s c)

/-- `emptyBookRowSeq s c` belongs to `wideBookRowSeqSpace s c`. -/
theorem emptyBookRowSeq_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    emptyBookRowSeq s c ∈ wideBookRowSeqSpace s c := by
  have hm : emptyBookRowSeq s c ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    exact pairSep_mem (by zfdef) omega_mem (wideRowSpace_mem s c)
  refine (mem_funsIn omega_mem (wideRowSpace_mem s c)).mpr
    ⟨hm, Filling.pairSep_subset, fun i hi ↦ ?_⟩
  exact ⟨∅, Filling.pair_mem_pairSep.mpr ⟨hi, empty_mem_wideRowSpace s c, rfl⟩,
    fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩

/-- Target record space for `exists_ord_seq_of_step` along `s.base.κ`:
each stage stores `(kindTag, (n ↦ row_n, param))`. -/
def wideRecSpace (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod kindTagSet.{u} (ZFSet.prod (wideBookRowSeqSpace s c) paramSpace)

/-- `wideRecSpace s c paramSpace` belongs to `s.middle.carrier`. -/
theorem wideRecSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier) :
    wideRecSpace s c paramSpace ∈ s.middle.carrier :=
  prod_mem kindTagSet_mem (prod_mem (wideBookRowSeqSpace_mem s c) hp)

/-- Default dummy record inside `wideRecSpace s c paramSpace` (when `∅ ∈ paramSpace`). -/
def defaultWideRec (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  ZFSet.pair CoordKind.tree.toZF (ZFSet.pair (emptyBookRowSeq s c) ∅)

/-- `defaultWideRec s c ∈ wideRecSpace s c paramSpace` whenever `∅ ∈ paramSpace`. -/
theorem defaultWideRec_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace : ZFSet.{u}} (h0 : (∅ : ZFSet.{u}) ∈ paramSpace) :
    defaultWideRec s c ∈ wideRecSpace s c paramSpace :=
  ZFSet.pair_mem_prod.mpr
    ⟨coordKind_toZF_mem .tree, ZFSet.pair_mem_prod.mpr ⟨emptyBookRowSeq_mem s c, h0⟩⟩

/-! ### 3. Unpacking `kinds`, `books n`, and `params` from a record sequence -/

/-- First projection of a Kuratowski ordered pair (`∅` on non-pairs). -/
def recFst (p : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ a b, p = ZFSet.pair a b then h.choose else ∅

/-- Second projection of a Kuratowski ordered pair (`∅` on non-pairs). -/
def recSnd (p : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ a b, p = ZFSet.pair a b then h.choose_spec.choose else ∅

/-- `recFst (ZFSet.pair a b) = a`. -/
@[simp] theorem recFst_pair (a b : ZFSet.{u}) : recFst (ZFSet.pair a b) = a := by
  have h : ∃ x y, ZFSet.pair a b = ZFSet.pair x y := ⟨a, b, rfl⟩
  rw [recFst, dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).1.symm

/-- `recSnd (ZFSet.pair a b) = b`. -/
@[simp] theorem recSnd_pair (a b : ZFSet.{u}) : recSnd (ZFSet.pair a b) = b := by
  have h : ∃ x y, ZFSet.pair a b = ZFSet.pair x y := ⟨a, b, rfl⟩
  rw [recSnd, dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).2.symm

/-- `recFst p ∈ M` whenever `p ∈ M`. -/
theorem recFst_mem {M : Set ZFSet.{u}} [TransitiveModel M] {p : ZFSet.{u}} (hp : p ∈ M) :
    recFst p ∈ M := by
  unfold recFst
  split_ifs with h
  · let a := h.choose
    let b := h.choose_spec.choose
    have hEq : p = ZFSet.pair a b := h.choose_spec.choose_spec
    have hpair : ({a} : ZFSet.{u}) ∈ p :=
      Eq.mpr (congrArg (fun q ↦ ({a} : ZFSet.{u}) ∈ q) hEq) (ZFSet.mem_pair.mpr (.inl rfl))
    exact TransitiveModel.trans (TransitiveModel.trans hp hpair) (ZFSet.mem_singleton.mpr rfl)
  · exact empty_mem M

/-- `recSnd p ∈ M` whenever `p ∈ M`. -/
theorem recSnd_mem {M : Set ZFSet.{u}} [TransitiveModel M] {p : ZFSet.{u}} (hp : p ∈ M) :
    recSnd p ∈ M := by
  unfold recSnd
  split_ifs with h
  · let a := h.choose
    let b := h.choose_spec.choose
    have hEq : p = ZFSet.pair a b := h.choose_spec.choose_spec
    have hpair : ({a, b} : ZFSet.{u}) ∈ p :=
      Eq.mpr (congrArg (fun q ↦ ({a, b} : ZFSet.{u}) ∈ q) hEq) (ZFSet.mem_pair.mpr (.inr rfl))
    exact TransitiveModel.trans (TransitiveModel.trans hp hpair) (ZFSet.mem_pair.mpr (.inr rfl))
  · exact empty_mem M

/-- Extract the coordinate-kind map `j ↦ recFst (apply r j)` on `δ`. -/
def unpackKinds (δ r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j k ↦ k = recFst (apply r j)) δ kindTagSet.{u}

/-- Extract the arity-`n` iteration book `j ↦ apply (recFst (recSnd (apply r j))) (zfNat n)`. -/
def unpackBook (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (δ r : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun j row ↦ row = apply (recFst (recSnd (apply r j))) (zfNat n)) δ
    (wideRowSpace s c)

/-- Extract the per-stage parameter map `j ↦ recSnd (recSnd (apply r j))` on `δ`. -/
def unpackParams (δ r paramSpace : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j p ↦ p = recSnd (recSnd (apply r j))) δ paramSpace

/-- Internal definability of `y = recFst p`. -/
private theorem def_recFst_eq {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M fun y p ↦ y = recFst p := by
  have h : Definable2 M fun y p ↦
      ((∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → ∃ b ∈ M, p = ZFSet.pair y b) ∧
      ((¬ ∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → y = ∅) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = recFst (ρ 1)
  by_cases hp : ∃ a b, ρ 1 = ZFSet.pair a b
  · obtain ⟨a, b, hab⟩ := hp
    have ha : a ∈ M := by
      have h1 : ({a} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inl rfl)
      exact TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_singleton.mpr rfl)
    have hb : b ∈ M := by
      have h1 : ({a, b} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inr rfl)
      exact TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_pair.mpr (.inr rfl))
    have hfst : recFst (ρ 1) = a := by rw [hab, recFst_pair]
    rw [hfst]; constructor
    · rintro ⟨h1, _⟩
      obtain ⟨b', _, hEq⟩ := h1 ⟨a, ha, b, hb, hab⟩
      exact (ZFSet.pair_inj.mp (hEq.symm.trans hab)).1
    · intro h0; rw [h0]
      exact ⟨fun _ ↦ ⟨b, hb, hab⟩, fun hno ↦ (hno ⟨a, ha, b, hb, hab⟩).elim⟩
  · have hno : ¬ ∃ a ∈ M, ∃ b ∈ M, ρ 1 = ZFSet.pair a b := fun ⟨a, _, b, _, hab⟩ ↦
      hp ⟨a, b, hab⟩
    have hfst : recFst (ρ 1) = ∅ := by rw [recFst, dite_eq_right hp]
    rw [hfst]; exact ⟨fun ⟨_, h2⟩ ↦ h2 hno, fun h0 ↦ ⟨fun h ↦ (hno h).elim, fun _ ↦ h0⟩⟩

/-- Internal definability of `y = recSnd p`. -/
private theorem def_recSnd_eq {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M fun y p ↦ y = recSnd p := by
  have h : Definable2 M fun y p ↦
      ((∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → ∃ a ∈ M, p = ZFSet.pair a y) ∧
      ((¬ ∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → y = ∅) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = recSnd (ρ 1)
  by_cases hp : ∃ a b, ρ 1 = ZFSet.pair a b
  · obtain ⟨a, b, hab⟩ := hp
    have ha : a ∈ M := by
      have h1 : ({a} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inl rfl)
      exact TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_singleton.mpr rfl)
    have hb : b ∈ M := by
      have h1 : ({a, b} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inr rfl)
      exact TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_pair.mpr (.inr rfl))
    have hsnd : recSnd (ρ 1) = b := by rw [hab, recSnd_pair]
    rw [hsnd]; constructor
    · rintro ⟨h1, _⟩
      obtain ⟨a', _, hEq⟩ := h1 ⟨a, ha, b, hb, hab⟩
      exact (ZFSet.pair_inj.mp (hEq.symm.trans hab)).2
    · intro h0; rw [h0]
      exact ⟨fun _ ↦ ⟨a, ha, hab⟩, fun hno ↦ (hno ⟨a, ha, b, hb, hab⟩).elim⟩
  · have hno : ¬ ∃ a ∈ M, ∃ b ∈ M, ρ 1 = ZFSet.pair a b := fun ⟨a, _, b, _, hab⟩ ↦
      hp ⟨a, b, hab⟩
    have hsnd : recSnd (ρ 1) = ∅ := by rw [recSnd, dite_eq_right hp]
    rw [hsnd]; exact ⟨fun ⟨_, h2⟩ ↦ h2 hno, fun h0 ↦ ⟨fun h ↦ (hno h).elim, fun _ ↦ h0⟩⟩

/-- `unpackKinds δ r` belongs to any transitive model containing `δ` and `r`. -/
theorem unpackKinds_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {δ r : ZFSet.{u}} (hδ : δ ∈ M) (hr : r ∈ M) : unpackKinds δ r ∈ M :=
  pairSep_mem (by zfdef [def_app, app_mem, def_recFst_eq]) hδ kindTagSet_mem

/-- `unpackKinds δ r` is a total function `δ → kindTagSet` when `r : δ → wideRecSpace`. -/
theorem unpackKinds_isFunc {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) :
    ZFSet.IsFunc δ kindTagSet.{u} (unpackKinds δ r) := by
  refine ⟨Filling.pairSep_subset, fun j hj ↦ ?_⟩
  obtain ⟨k, hk, p, _, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hr hj)
  refine ⟨k, Filling.pair_mem_pairSep.mpr ⟨hj, hk, ?_⟩, fun k' hk' ↦ ?_⟩
  · rw [heq, recFst_pair]
  · exact (Filling.pair_mem_pairSep.mp hk').2.2.trans (by rw [heq, recFst_pair])

/-- Evaluation of `unpackKinds δ r` at `j ∈ δ`. -/
theorem apply_unpackKinds {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace j : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) (hj : j ∈ δ) :
    apply (unpackKinds δ r) j = recFst (apply r j) :=
  apply_eq_of_mem (isFunction_of_isFunc (unpackKinds_isFunc hr))
    (Filling.pair_mem_pairSep.mpr ⟨hj, by
      obtain ⟨k, hk, _, _, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hr hj)
      rw [heq, recFst_pair]; exact hk, rfl⟩)

/-- `restrict (unpackKinds δ r) j = unpackKinds j (restrict r j)` for `j ⊆ δ`. -/
theorem restrict_unpackKinds {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace j : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) (hj : j ⊆ δ) :
    restrict (unpackKinds δ r) j = unpackKinds j (restrict r j) := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hzu, l, hl, k, rfl⟩ := mem_restrict.mp hz
    obtain ⟨_, hk, heq⟩ := Filling.pair_mem_pairSep.mp hzu
    have hap : apply (restrict r j) l = apply r l :=
      apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hj hl) hl
    exact Filling.pair_mem_pairSep.mpr ⟨hl, hk, hap.symm ▸ heq⟩
  · obtain ⟨l, hl, k, hk, rfl, heq⟩ := ZFSet.mem_pairSep.mp hz
    have hap : apply (restrict r j) l = apply r l :=
      apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hj hl) hl
    exact pair_mem_restrict.mpr
      ⟨Filling.pair_mem_pairSep.mpr ⟨hj hl, hk, hap ▸ heq⟩, hl⟩

/-- `unpackBook s c δ r n` belongs to `s.middle.carrier`. -/
theorem unpackBook_mem (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {δ r : ZFSet.{u}} (hδ : δ ∈ s.middle.carrier) (hr : r ∈ s.middle.carrier) (n : ℕ) :
    unpackBook s c δ r n ∈ s.middle.carrier := by
  have _ : zfNat.{u} n ∈ s.middle.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  exact pairSep_mem (by zfdef [def_app, app_mem, def_recFst_eq, def_recSnd_eq,
      fun {x} hx ↦ recFst_mem hx, fun {x} hx ↦ recSnd_mem hx])
    hδ (wideRowSpace_mem s c)

/-- `unpackBook s c δ r n` is a total function `δ → wideRowSpace s c`. -/
theorem unpackBook_isFunc {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) (n : ℕ) :
    ZFSet.IsFunc δ (wideRowSpace s c) (unpackBook s c δ r n) := by
  refine ⟨Filling.pairSep_subset, fun j hj ↦ ?_⟩
  obtain ⟨_, _, p, hp, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hr hj)
  obtain ⟨bseq, hbseq, _, _, hpeq⟩ := ZFSet.mem_prod.mp hp
  have hb_f := ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbseq).2
  have hrow : apply (recFst (recSnd (apply r j))) (zfNat n) ∈ wideRowSpace s c := by
    rw [heq, recSnd_pair, hpeq, recFst_pair]
    exact apply_mem_codomain hb_f (zfNat_mem_omega n)
  exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj, hrow, rfl⟩,
    fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩

/-- Evaluation of `unpackBook s c δ r n` at `j ∈ δ`. -/
theorem apply_unpackBook {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace j : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) (hj : j ∈ δ) (n : ℕ) :
    apply (unpackBook s c δ r n) j = apply (recFst (recSnd (apply r j))) (zfNat n) := by
  obtain ⟨_, _, p, hp, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hr hj)
  obtain ⟨bseq, hbseq, _, _, hpeq⟩ := ZFSet.mem_prod.mp hp
  have hb_f := ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbseq).2
  have hrow : apply (recFst (recSnd (apply r j))) (zfNat n) ∈ wideRowSpace s c := by
    rw [heq, recSnd_pair, hpeq, recFst_pair]
    exact apply_mem_codomain hb_f (zfNat_mem_omega n)
  exact apply_eq_of_mem (isFunction_of_isFunc (unpackBook_isFunc hr n))
    (Filling.pair_mem_pairSep.mpr ⟨hj, hrow, rfl⟩)

/-- `restrict (unpackBook s c δ r n) j = unpackBook s c j (restrict r j) n` for `j ⊆ δ`. -/
theorem restrict_unpackBook {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace j : ZFSet.{u}}
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r) (hj : j ⊆ δ) (n : ℕ) :
    restrict (unpackBook s c δ r n) j = unpackBook s c j (restrict r j) n := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hzu, l, hl, row, rfl⟩ := mem_restrict.mp hz
    obtain ⟨_, hrow, heq⟩ := Filling.pair_mem_pairSep.mp hzu
    have hap : apply (restrict r j) l = apply r l :=
      apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hj hl) hl
    exact Filling.pair_mem_pairSep.mpr ⟨hl, hrow, hap.symm ▸ heq⟩
  · obtain ⟨l, hl, row, hrow, rfl, heq⟩ := ZFSet.mem_pairSep.mp hz
    have hap : apply (restrict r j) l = apply r l :=
      apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hj hl) hl
    exact pair_mem_restrict.mpr
      ⟨Filling.pair_mem_pairSep.mpr ⟨hj hl, hrow, hap ▸ heq⟩, hl⟩

/-- `unpackParams δ r paramSpace` belongs to `s.middle.carrier`. -/
theorem unpackParams_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {δ r paramSpace : ZFSet.{u}} (hδ : δ ∈ M) (hr : r ∈ M) (hp : paramSpace ∈ M) :
    unpackParams δ r paramSpace ∈ M :=
  pairSep_mem (by zfdef [def_app, app_mem, def_recFst_eq, def_recSnd_eq,
    fun {x} hx ↦ recFst_mem hx, fun {x} hx ↦ recSnd_mem hx]) hδ hp

/-- **`books_earlier` from prefix-record membership**: if every proper prefix
`restrict r j` lies in `M₀[G_prep ↾ j]`, then so does `restrict (unpackBook r n) j`
for every `n : ℕ` (without needing `wideRowSpace` in `M₀[G_prep ↾ j]`). -/
theorem books_earlier_of_rec_earlier {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {δ r paramSpace : ZFSet.{u}}
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r)
    (hrec_earlier : ∀ j, ∀ _hj : j ∈ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict r j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j ‹j ∈ δ› h))
          |>.earlier s.generic).carrier) :
    ∀ n, ∀ j, ∀ _hj : j ∈ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (unpackBook s c δ r n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j ‹j ∈ δ› h))
          |>.earlier s.generic).carrier := by
  intro n j hj hj₀
  let d := Division.cut (hD := aleph2In_mem) hj₀
    (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j hj h))
  let N := (d.earlier s.generic).carrier
  have hjN : j ∈ N :=
    subset_genericExtension (prep d.left true) (d.first s.generic).one_mem hj₀
  have hrjN : restrict r j ∈ N := hrec_earlier j hj hj₀
  have hdef : Definable2 N fun l row ↦
      row = apply (recFst (recSnd (apply (restrict r j) l))) (zfNat n) := by
    have _ : zfNat.{u} n ∈ N := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
    zfdef [def_app, app_mem, def_recFst_eq, def_recSnd_eq,
      fun {x} hx ↦ recFst_mem hx, fun {x} hx ↦ recSnd_mem hx]
  have hval_mem : ∀ l ∈ j, apply (recFst (recSnd (apply (restrict r j) l))) (zfNat n) ∈ N := by
    intro l hl
    have hlN : l ∈ N := TransitiveModel.trans hjN hl
    exact apply_mem (recFst_mem (recSnd_mem (apply_mem hrjN hlN)))
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  obtain ⟨f, hfN, hffn, hfd, hfa⟩ := mkFuncIn_mem (M := N) hjN hval_mem hdef
  have hfeq : f = restrict (unpackBook s c δ r n) j := by
    rw [restrict_unpackBook hr (hδ_ord.isTransitive j hj)]
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨l, y, rfl⟩ := hffn.1 z hz
      have hlj : l ∈ j := hfd ▸ mem_dom.mpr ⟨y, hz⟩
      have hy : y = apply (recFst (recSnd (apply (restrict r j) l))) (zfNat n) :=
        (apply_eq_of_mem hffn hz).symm.trans (hfa l hlj)
      have hap : apply (restrict r j) l = apply r l :=
        apply_restrict (isFunction_of_isFunc hr)
          (by rw [dom_eq_of_isFunc hr]; exact hδ_ord.isTransitive j hj hlj) hlj
      have hrow : apply (recFst (recSnd (apply (restrict r j) l))) (zfNat n) ∈
          wideRowSpace s c := by
        rw [hap]
        obtain ⟨_, _, p, hp, heq⟩ := ZFSet.mem_prod.mp
          (apply_mem_codomain hr (hδ_ord.isTransitive j hj hlj))
        obtain ⟨bseq, hbseq, _, _, hpeq⟩ := ZFSet.mem_prod.mp hp
        rw [heq, recSnd_pair, hpeq, recFst_pair]
        exact apply_mem_codomain
          ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbseq).2 (zfNat_mem_omega n)
      exact Filling.pair_mem_pairSep.mpr ⟨hlj, hy ▸ hrow, hy⟩
    · obtain ⟨l, hlj, y, _, rfl, hy⟩ := ZFSet.mem_pairSep.mp hz
      rw [hy, ← hfa l hlj]
      exact pair_apply_mem hffn (hfd.symm ▸ hlj)
  exact hfeq ▸ hfN

/-- Execute definable transfinite recursion along `s.base.κ` (`= aleph2In s.middle.carrier`)
to build the full `ω₂`-length record sequence inside `s.middle.carrier`. -/
theorem wide_book_recursion (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace : ZFSet.{u}} (hp : paramSpace ∈ s.middle.carrier)
    (h0 : (∅ : ZFSet.{u}) ∈ paramSpace)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 s.middle.carrier Step)
    (hStepEx : ∀ α ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc α (wideRecSpace s c paramSpace) r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) →
      ∃ y ∈ wideRecSpace s c paramSpace, Step α r y) :
    ∃ rec ∈ funsIn s.middle.carrier s.base.κ (wideRecSpace s c paramSpace),
      ∀ α ∈ s.base.κ, Step α (restrict rec α) (apply rec α) :=
  exists_ord_seq_of_step s.base.sys.coords s.base.ord
    (wideRecSpace_mem s c hp) (defaultWideRec_mem s c h0) hStepDef hStepEx

end TopologyByExample.Forcing.CaptureWideModels
