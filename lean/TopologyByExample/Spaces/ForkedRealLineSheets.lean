/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ForkedRealLine
public import TopologyByExample.Spaces.FrontierSpaces3
import TopologyByExample.Theorems.EmbeddedArcs

/-!
# The forked real line as two glued sheets

The open subspace of the branching line in which the only possible switch is at time zero is
homeomorphic to two copies of the real line glued along the open negative half-line. We carry
the properties of the glued model across this homeomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ForkedRealLine

open BranchingLine

/-- The schedule followed by each of the two lines, with a switch at zero on the second. -/
def choice : Bool → Schedule
  | false => ⟨∅, finite_empty⟩
  | true => ⟨{0}, finite_singleton _⟩

theorem choice_subset (b : Bool) : (choice b).val ⊆ {0} := by
  cases b
  · exact empty_subset _
  · exact Subset.rfl

theorem zero_mem_choice (b : Bool) : (0 : ℝ) ∈ (choice b).val ↔ b = true := by
  cases b
  · exact ⟨fun h ↦ (notMem_empty (0 : ℝ) h).elim, fun h ↦ (Bool.false_ne_true h).elim⟩
  · exact ⟨fun _ ↦ rfl, fun _ ↦ mem_singleton (0 : ℝ)⟩

/-- The two lines whose union is the fork. -/
def line (b : Bool) (t : ℝ) : Space :=
  ⟨branch (choice b) t, fun _ h ↦ choice_subset b h.1⟩

theorem continuous_line (b : Bool) : Continuous (line b) :=
  (embedding (choice b)).continuous.subtype_mk _

theorem isOpenMap_line (b : Bool) : IsOpenMap (line b) := by
  intro U hU
  have he : line b '' U = Subtype.val ⁻¹' (branch (choice b) '' U) := by
    ext x
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact ⟨t, ht, rfl⟩
    · rintro ⟨t, ht, h⟩
      exact ⟨t, ht, Subtype.ext h⟩
  rw [he]
  exact ((embedding (choice b)).isOpenMap U hU).preimage continuous_subtypeVal

private theorem past_empty (b : Bool) {t : ℝ} (ht : t < 0) : (choice b).val ∩ Iic t = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun u hu ↦ ?_
  have h0 : u = 0 := choice_subset b hu.1
  have hut : u ≤ t := hu.2
  rw [h0] at hut
  exact ht.not_ge hut

theorem line_eq_of_neg (a b : Bool) {t : ℝ} (ht : t < 0) : line a t = line b t := by
  refine Subtype.ext (BranchingLine.Space.ext rfl ?_)
  change (choice a).val ∩ Iic t = (choice b).val ∩ Iic t
  rw [past_empty a ht, past_empty b ht]

theorem eq_of_line_eq {a b : Bool} {t : ℝ} (ht : 0 ≤ t) (h : line a t = line b t) : a = b := by
  have hh : (choice a).val ∩ Iic t = (choice b).val ∩ Iic t :=
    congrArg (fun z : Space ↦ z.val.hist) h
  have hm : (0 : ℝ) ∈ (choice a).val ↔ (0 : ℝ) ∈ (choice b).val :=
    ⟨fun h0 ↦ ((Set.ext_iff.mp hh 0).mp ⟨h0, ht⟩).1,
      fun h0 ↦ ((Set.ext_iff.mp hh 0).mpr ⟨h0, ht⟩).1⟩
  exact Bool.eq_iff_iff.mpr ((zero_mem_choice a).symm.trans (hm.trans (zero_mem_choice b)))

/-- The map from the glued model to the fork. -/
def ofSheets (x : TwoBranchLine) : Space :=
  line (TwoBranchLine.branchOf x) (TwoBranchLine.coord x)

theorem ofSheets_sheet (b : Bool) (t : ℝ) : ofSheets (TwoBranchLine.sheet b t) = line b t := by
  rcases lt_or_ge t 0 with ht | ht
  · change line (TwoBranchLine.branchOf (TwoBranchLine.sheet b t))
      (TwoBranchLine.coord (TwoBranchLine.sheet b t)) = line b t
    rw [TwoBranchLine.coord_sheet]
    exact line_eq_of_neg _ _ ht
  · rw [TwoBranchLine.sheet_pos_of_nonneg b ht]
    rfl

theorem ofSheets_injective : Function.Injective ofSheets := by
  intro x y h
  have ht : TwoBranchLine.coord x = TwoBranchLine.coord y :=
    congrArg (fun z : Space ↦ z.val.time) h
  have hl : line (TwoBranchLine.branchOf x) (TwoBranchLine.coord y) =
      line (TwoBranchLine.branchOf y) (TwoBranchLine.coord y) :=
    (congrArg (line (TwoBranchLine.branchOf x)) ht).symm.trans h
  calc x = TwoBranchLine.sheet (TwoBranchLine.branchOf x) (TwoBranchLine.coord x) :=
        (TwoBranchLine.sheet_branchOf_coord x).symm
    _ = TwoBranchLine.sheet (TwoBranchLine.branchOf y) (TwoBranchLine.coord y) :=
        TwoBranchLine.sheet_eq_sheet_iff.mpr ⟨ht, fun h0 ↦ eq_of_line_eq (ht ▸ h0) hl⟩
    _ = y := TwoBranchLine.sheet_branchOf_coord y

theorem ofSheets_surjective : Function.Surjective ofSheets := by
  intro y
  by_cases h : (0 : ℝ) ∈ y.val.hist
  · refine ⟨TwoBranchLine.sheet true y.val.time, (ofSheets_sheet _ _).trans
      (Subtype.ext (BranchingLine.Space.ext rfl ?_))⟩
    change ({0} : Set ℝ) ∩ Iic y.val.time = y.val.hist
    ext u
    constructor
    · rintro ⟨hu, -⟩
      rw [mem_singleton_iff.mp hu]
      exact h
    · exact fun hu ↦ ⟨y.property hu, y.val.past hu⟩
  · refine ⟨TwoBranchLine.sheet false y.val.time, (ofSheets_sheet _ _).trans
      (Subtype.ext (BranchingLine.Space.ext rfl ?_))⟩
    change (∅ : Set ℝ) ∩ Iic y.val.time = y.val.hist
    rw [empty_inter]
    refine (eq_empty_iff_forall_notMem.mpr fun u hu ↦ h ?_).symm
    have h0 : u = 0 := y.property hu
    rwa [h0] at hu

theorem continuous_ofSheets : Continuous ofSheets :=
  continuous_def.mpr fun U hU b ↦ by
    have he : TwoBranchLine.sheet b ⁻¹' (ofSheets ⁻¹' U) = line b ⁻¹' U := by
      ext t
      change ofSheets (TwoBranchLine.sheet b t) ∈ U ↔ line b t ∈ U
      rw [ofSheets_sheet]
    rw [he]
    exact hU.preimage (continuous_line b)

theorem isOpenMap_ofSheets : IsOpenMap ofSheets := by
  intro U hU
  have he : ofSheets '' U = ⋃ b : Bool, line b '' (TwoBranchLine.sheet b ⁻¹' U) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine mem_iUnion.mpr ⟨TwoBranchLine.branchOf x, TwoBranchLine.coord x, ?_, rfl⟩
      change TwoBranchLine.sheet (TwoBranchLine.branchOf x) (TwoBranchLine.coord x) ∈ U
      rwa [TwoBranchLine.sheet_branchOf_coord]
    · intro hy
      obtain ⟨b, t, ht, rfl⟩ := mem_iUnion.mp hy
      exact ⟨TwoBranchLine.sheet b t, ht, ofSheets_sheet b t⟩
  rw [he]
  exact isOpen_iUnion fun b ↦
    isOpenMap_line b _ (hU.preimage (TwoBranchLine.continuous_sheet b))

/-- The glued model is homeomorphic to the fork. -/
def sheetsHomeomorph : TwoBranchLine ≃ₜ Space :=
  (Equiv.ofBijective ofSheets
    ⟨ofSheets_injective, ofSheets_surjective⟩).toHomeomorphOfContinuousOpen
      continuous_ofSheets isOpenMap_ofSheets

/-- Points of the fork are closed. -/
theorem t1Space : T1Space Space :=
  have := TwoBranchLine.t1Space
  sheetsHomeomorph.t1Space

/-- The two origins have no disjoint neighbourhoods. -/
theorem not_t2Space : ¬ T2Space Space := fun _ ↦
  TwoBranchLine.not_t2Space sheetsHomeomorph.symm.t2Space

/-- The fork has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology Space :=
  have := TwoBranchLine.secondCountableTopology
  sheetsHomeomorph.symm.secondCountableTopology

/-- The fork has charts in the closed half-line. -/
theorem charts_ici : LocalModels.Charts Space (Ici (0 : ℝ)) :=
  (LocalModels.charts_iff sheetsHomeomorph).mp TwoBranchLine.charts_ici

/-- Every point disconnects the fork. -/
theorem cutPointSpace : CutPointSpace Space :=
  (Homeomorph.cutPointSpace_iff sheetsHomeomorph).mp TwoBranchLine.cutPointSpace

/-- No arc joins the two origins. -/
theorem not_arcConnectedSpace : ¬ ArcConnectedSpace Space := fun h ↦
  TwoBranchLine.not_arcConnectedSpace ((EmbeddedArcs.connected_iff sheetsHomeomorph).mpr h)

/-- Countable dense sets with and without the origins are not equivalent. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace Space := fun h ↦
  TwoBranchLine.not_countableDenseHomogeneousSpace
    ((Homeomorph.countableDenseHomogeneousSpace_iff sheetsHomeomorph).mpr h)

end TopologyByExample.ForkedRealLine
