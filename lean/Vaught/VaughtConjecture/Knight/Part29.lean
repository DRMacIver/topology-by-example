/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part24
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.Knight.Part27
public import VaughtConjecture.Knight.Part28

/-!
# `VaughtConjecture.Knight.Part29`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.GrowthMixedSpareRecognition
section _Consolidated_001

/-! # Uncapped recognition on an actual mixed scope

The spare chart is extracted locally, before any hidden original is assigned
a value. Its rank-coded boundary is lawful on the whole ordered boundary.
Together with the independent grade-two leaf chart this gives lawful original
prefixes without a full-scope extension or an admission hypothesis on the input.
The one-scope argument is due to the V-C checkpoint d667dfd; the local assembly
follows growth3 and keeps the installed rows unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedSpareRecognition
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources GrowthMixedLeafRecognition
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "spare" => SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
local notation "Native" => GrowthPaddedSuccessor.carrier I X T hA hB hC
local notation "Carrier" => carrier I X T hA hB hC
local notation "Rows" => rows I X T hA hB hC

theorem eq_ladder_of_index (c : Cell Native) (hc : CellScheme.cell Native c = (A, 1)) :
    ∃ v : Pt, c = (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1 := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
  · rw [GrowthLeafRecognition.cell_old] at hc
    rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · rw [RelativeLadderLayer.old_index] at hc
      exact (GrowthOrderedBase.proper I hB hC e (congrArg Prod.fst hc)).elim
    · exact ⟨v, rfl⟩
  · have h := (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)).symm.trans
      (congrArg Prod.snd hc)
    exact (by omega : False).elim

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U) (hu : 2 ≤ U.card)
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (U, 2)
variable {p : CellScheme.below (carrier I X T hA hB hC) (U, 2) → ExtOrd}

theorem ladder_le_spareSup (hp : RespectsSemanticsBelow Rows (U, 2) p) (v : Pt) :
    p (ladderAt I X T hA hB hC U hU hm hu v) ≤ spareSup I X T hA hB hC U hU hm hu p :=
  ((ladder_lawful I X T hA hB hC U hU hm hu hp).le_parent
    (GrowthLeafRecognition.rank_le_rungs I X) (GrowthLeafRecognition.rungs_pos I) v).trans
    (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
      (Finset.mem_univ _))

theorem grade_one_le (hp : RespectsSemanticsBelow Rows (U, 2) p) (z : Occ)
    (hz : CellScheme.grade Carrier z.1 = 1) : p z ≤ spareSup I X T hA hB hC U hU hm hu p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 1 le_rfl
  obtain ⟨w, hw, hzw⟩ := hp.availability z (ladderAt I X T hA hB hC U hU hm hu (spare a₀))
    (by change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
        rw [ladder_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu _)).symm)
  have hw' := hw.trans (ladder_index I X T hA hB hC U hU hm hu _)
  have hei := ScopeReplicationCharts.erase_index Native B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) hm w.1 hw'
  obtain ⟨v, hv⟩ := eq_ladder_of_index I X T hA hB hC _ hei
  have he : p w = p (ladderAt I X T hA hB hC U hU hm hu v) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp w _
      (by change (CellScheme.cell Carrier w.1).1 ⊆ (CellScheme.cell Carrier _).1
          rw [hw', ladder_index])
      (hv.trans (erase_ladder I X T hA hB hC U hU hm hu v).symm)
  exact hzw.trans (he.trans_le (ladder_le_spareSup I X T hA hB hC U hU hm hu hp v))

theorem row_ladder_original (v : Pt) (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : CellScheme.grade Carrier z.1 ≤ 1) :
    Semantics.E Rows (ladderAt I X T hA hB hC U hU hm hu v).1
      ⟨z.1, by rw [ladder_index]; exact ⟨z.2.1, hg⟩⟩ =
      SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
        (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
  have hgd : I.boundary.grade d ≤ 1 := by
    have he := ScopeReplicationCarrier.erase_grade Native B C z.1
    change CellScheme.grade Native (erase I X T hA hB hC z.1) = CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    have hi := congrArg Prod.snd (GrowthPaddedSuccessor.original_index I X T hA hB hC d)
    exact hi.ge.trans (he.le.trans hg)
  let e : (GrowthPaddedContract.base I X T hA hB hC).below
      ((GrowthPaddedContract.base I X T hA hB hC).cell
        (RelativeLadderLayer.added I.boundary (GrowthLeafRecognition.card_pos hA) v)) :=
    ⟨RelativeLadderLayer.old I.boundary (GrowthLeafRecognition.card_pos hA) d, by
      rw [RelativeLadderLayer.old_index, RelativeLadderLayer.added_index]
      exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩⟩
  change (GrowthPaddedSuccessor.rows I X T hA hB hC).E _ _ = _
  refine ((GrowthPaddedSuccessor.rows I X T hA hB hC).E_congr
    (hd := by rw [GrowthPaddedSuccessor.original_index, GrowthLeafRecognition.cell_ladderAt]
              exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩)
    (erase_ladder I X T hA hB hC U hU hm hu v) hz).trans ?_
  refine (GrowthPaddedSuccessor.inherited_row I X T hA hB hC _ e).trans ?_
  rw [RelativeLadderLayer.row_added]
  change SupportLadderRows.source _ (RelativeLadderLayer.rankIndex _ _ _ _ _ _) = _
  rw [RelativeLadderLayer.rankIndex_old]
  rfl

/-- The actual maximal spare supplies an uncapped chart, directly at U. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC U hU hm hu (spare a)) =
        spareSup I X T hA hB hC U hU hm hu p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC U hU hm hu p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) =
        p (ladderAt I X T hA hB hC U hU hm hu v)) ∧
      ∀ (z : Occ) (d : Cell I.boundary),
        erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d →
        CellScheme.grade Carrier z.1 = 1 →
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) = p z := by
  obtain ⟨a, -, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Catalogue X 1))
    (fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
    ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl, Finset.mem_univ _⟩
  let c := ladderAt I X T hA hB hC U hU hm hu (spare a)
  have hpc : p c = spareSup I X T hA hB hC U hU hm hu p :=
    le_antisymm (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
      (Finset.mem_univ a)) (Finset.sup_le hmax)
  let self : CellScheme.below Carrier (CellScheme.cell Carrier c.1) := ⟨c.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly c).symm (hp.locality c)
  have hgrade : CellScheme.grade Carrier c.1 = 1 :=
    congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu _)
  refine ⟨a, τ, hgrade ▸ hτ, hpc, fun x => (hb x).trans_eq hpc, ?_, ?_⟩
  · intro v
    have h := hr (ladderBelow I X T hA hB hC U hU hm hu (spare a) v)
    rw [row_ladder] at h
    exact h.trans (min_eq_left
      ((ladder_le_spareSup I X T hA hB hC U hU hm hu hp v).trans_eq hpc.symm))
  · intro z d hz hg
    let e : CellScheme.below Carrier (CellScheme.cell Carrier c.1) :=
      ⟨z.1, by rw [ladder_index]; exact ⟨z.2.1, hg.le⟩⟩
    have h := hr e
    rw [row_ladder_original I X T hA hB hC U hU hm hu (spare a) z d hz hg.le,
      SupportLadderRows.ceiling_leaf] at h
    exact h.trans (min_eq_left ((grade_one_le I X T hA hB hC U hU hm hu hp z hg).trans_eq hpc.symm))

section Chart
variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC U hU hm hu v))

include hτ hread
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC U hU hm hu p f =
      τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs)
    (GrowthLeafRecognition.rank_le_rungs I X) a (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, GrowthSpareRecognition.row_spare]
  rfl

theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (hmax : p (ladderAt I X T hA hB hC U hU hm hu (spare a)) =
      spareSup I X T hA hB hC U hU hm hu p)
    (hne : spareSup I X T hA hB hC U hU hm hu p ≠ ⊥) (f : Fld) :
    τ (SupportLadderRows.source rungs (ranks₁ a f)) = ⊥ ↔
      SupportLadderRows.source rungs (ranks₁ a f) = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have hread' (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      min (p (ladderAt I X T hA hB hC U hU hm hu v))
        (spareSup I X T hA hB hC U hU hm hu p) := by
    rw [hread, min_eq_left (ladder_le_spareSup I X T hA hB hC U hU hm hu hp v)]
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC U hU hm hu p := (hread _).trans hmax
  have h := SupportLadderRows.bottom_reflection (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC U hU hm hu hp)
    (spare a) hτ.bot hne hread' hdiag (shadow a f)
  rwa [GrowthSpareRecognition.row_spare, GrowthLeafRecognition.index_shadow_self] at h
end Chart

theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : CellScheme.grade Carrier z.1 = 1) :
    p z = shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC U hU hm hu hp
  exact (horig z d hz hg).symm.trans
    (shadowSup_eq_spare I X T hA hB hC U hU hm hu hτ hread _).symm

/-- Lawfulness on the whole literal original boundary, including hidden owners.
No activation bound or admitted completion of the physical section is required. -/
theorem boundary_one (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1)) := by
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ := exists_spare_chart I X T hA hB hC U hU hm hu hp
  have hl := RelativeLadderLayer.rank_respects I.boundary I.rows (GrowthOrderedBase.field I)
    (fields X 1) a (GrowthHigherSources.anchor_lawful_at I X T a) rungs
  have he : (fun d : I.boundary.below (A, 1) =>
      shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d.1))) :=
    funext fun d => shadowSup_eq_spare I X T hA hB hC U hU hm hu hτ hread _
  rw [he]
  by_cases hz : spareSup I X T hA hB hC U hU hm hu p = ⊥
  · have ht : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hz)
    simp only [ht]
    exact respectsBelow_bot I.rows (A, 1)
  · exact map_respects_of_bottom_reflection hl (fun d => d.2.2) (boundedMap_of_witness hτ)
      (fun d => spare_bottom_reflection I X T hA hB hC U hU hm hu
        hτ hread hp hmax hz (GrowthOrderedBase.field I d.1))

theorem boundary_two (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1))
        (leafSup I X T hA hB hC U hU hm hu p)) := by
  obtain ⟨S, hs, he⟩ := exists_admitted I X T hA hB hC U hU hm hu hp
  have hl := GrowthHigherSources.boundary_lawful_at I X T hs
  simpa only [he] using hl

def height (p : Occ → ExtOrd) (j : ℕ) : ExtOrd :=
  if j ≤ 1 then ⊤ else leafSup I X T hA hB hC U hU hm hu p

theorem height_antitone (p : Occ → ExtOrd) : Antitone (height I X T hA hB hC U hU hm hu p) := by
  intro i j hij
  unfold height
  split_ifs with hj hi hi
  · exact le_rfl
  · exact absurd (hij.trans hj) hi
  · exact le_top
  · exact le_rfl

/-- One lawful original projection, retaining grade-one values above the leaf
maximum. The common root is already identified in the ordered boundary. -/
theorem boundary_projection (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1))
        (height I X T hA hB hC U hU hm hu p (I.boundary.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (sem := I.rows) (BJ := (A, 2))
    (ρ := fun d => shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
    (height_antitone I X T hA hB hC U hU hm hu p)
  intro j hj
  change j ≤ 2 at hj
  have hcases : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hcases with rfl | rfl | rfl
  · exact GrowthSpareRecognition.respectsBelow_zero I.rows _
  · simpa only [height, ite_eq_left (le_refl (1 : ℕ)), min_top_right] using
      boundary_one I X T hA hB hC U hU hm hu hp
  · exact boundary_two I X T hA hB hC U hU hm hu hp

theorem original_readback (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d) :
    p z = min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
      (height I X T hA hB hC U hU hm hu p (I.boundary.grade d)) := by
  have hg : I.boundary.grade d = CellScheme.grade Carrier z.1 := by
    have he := ScopeReplicationCarrier.erase_grade Native B C z.1
    change CellScheme.grade Native (erase I X T hA hB hC z.1) =
      CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    exact (congrArg Prod.snd (GrowthPaddedSuccessor.original_index I X T hA hB hC d)).symm.trans he
  have hc : CellScheme.grade Carrier z.1 = 1 ∨ CellScheme.grade Carrier z.1 = 2 := by
    have hpos := CellScheme.grade_pos Carrier z.1
    have hle := z.2.2
    change CellScheme.grade Carrier z.1 ≤ 2 at hle
    omega
  rcases hc with h1 | h2
  · rw [height, hg, h1, ite_eq_left le_rfl, min_top_right]
    exact original_readback_one I X T hA hB hC U hU hm hu hp z d hz h1
  · obtain ⟨a, σ, hσ, -, -, hread⟩ := exists_leaf_chart I X T hA hB hC U hU hm hu hp
    rw [height, hg, h2, ite_eq_right (by decide : ¬ (2 : ℕ) ≤ 1)]
    exact original_readback_two I X T hA hB hC U hU hm hu hp hσ hread z d hz h2

end
end VaughtConjecture.Knight.GrowthMixedSpareRecognition

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthMixedRestriction
section _Consolidated_002

/-! # Injective restriction on the actual mixed grade-two growth carrier

Individual auxiliary copies determine the shadow and leaf maxima. Exact
original readback then determines every original coordinate. Thus two lawful
sections equal on a smaller eligible mixed scope are equal on the target.
Lawful capping yields every permitted-cap version without a new repair.
This does not assert existence of a lawful extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedRestriction
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthMixedLeafRecognition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Native" => GrowthPaddedSuccessor.carrier I X T hA hB hC
local notation "Carrier" => carrier I X T hA hB hC
local notation "Rows" => rows I X T hA hB hC

theorem original_or_full (c : Cell Native) :
    (∃ d : Cell I.boundary, c = GrowthPaddedSuccessor.original I X T hA hB hC d) ∨
      CellScheme.scope Native c = A := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · exact Or.inl ⟨e, rfl⟩
    · exact Or.inr (congrArg Prod.fst (GrowthLeafRecognition.cell_added I X T hA hB hC v))
  · exact Or.inr (congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))

variable (U V : Finset ι) (hU : U ∈ R) (hV : V ∈ R)
  (hmU : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (hu : 2 ≤ U.card) (hv : 2 ≤ V.card) (hUV : U ⊆ V)
  {p q : CellScheme.below (carrier I X T hA hB hC) (V, 2) → ExtOrd}

include hU hV hmU hmV hu hv

/-- Equality on the whole prescribed lower domain, not merely field readouts,
determines a lawful target section. No extension premise occurs. -/
theorem eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, 2) p)
    (hq : RespectsSemanticsBelow Rows (V, 2) q)
    (hag : ∀ d : CellScheme.below Carrier (U, 2),
      p (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) : p = q := by
  have haux (z : CellScheme.below Carrier (V, 2))
      (hz : CellScheme.scope Native (erase I X T hA hB hC z.1) = A) : p z = q z :=
    ScopeReplicationRestriction.auxiliary_eq Native B C
      (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
      (GrowthPaddedSuccessor.rows I X T hA hB hC) hU hmU hu hV hmV hv hUV hp hq hag z hz
  have hshadow (f : Field I.right.scheme I.left.scheme) :
      shadowSup I X T hA hB hC V hV hmV hv p f =
        shadowSup I X T hA hB hC V hV hmV hv q f := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_ladder]
    exact congrArg Prod.fst (GrowthLeafRecognition.cell_ladderAt I X T hA hB hC _)
  have hleaf : leafSup I X T hA hB hC V hV hmV hv p =
      leafSup I X T hA hB hC V hV hmV hv q := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_leaf]
    exact congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)
  funext z
  rcases original_or_full I X T hA hB hC (erase I X T hA hB hC z.1) with ⟨d, hd⟩ | hz
  · rw [GrowthMixedSpareRecognition.original_readback I X T hA hB hC V hV hmV hv hp z d hd,
      GrowthMixedSpareRecognition.original_readback I X T hA hB hC V hV hmV hv hq z d hd,
      hshadow, GrowthMixedSpareRecognition.height, GrowthMixedSpareRecognition.height, hleaf]
  · exact haux z hz

/-- Capping preserves lawfulness, so restriction injectivity supplies all
permitted physical cap equations, bottom and literal top included. -/
theorem cap_eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, 2) p)
    (hq : RespectsSemanticsBelow Rows (V, 2) q) {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d : CellScheme.below Carrier (U, 2),
      min (p (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) γ =
      min (q (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) γ) :
    ∀ z, min (p z) γ = min (q z) γ :=
  congrFun (eq_of_restriction I X T hA hB hC U V hU hV hmU hmV hu hv hUV
    (hp.cap hγ) (hq.cap hγ) hag)

end
end VaughtConjecture.Knight.GrowthMixedRestriction

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthMixedGradeOne
section _Consolidated_003

/-! # The grade-one mixed case on the replicated growth carrier

On the replicated growth carrier over **any** installed layer `P` (the grade-one lower domain is
the literal padded base on every layer, through `P.baseMap`), for an eligible mixed scope `U`
(`U = A` or `Mixed B C U`, `U` in the plan) and an **arbitrary** lawful section `p` below
`(U, 1)`:

* **Recognition** (`exists_spare_chart`, `shadowSup_eq_spare`, `original_readback_one`): the
  maximal spare copy at `U` carries a chart `τ` through grade one reading every padded copy
  exactly and every present original as the rank-coded source of its field; the uncapped
  complete-field vector `B_p f` is `τ (source rungs (rank_a f))` on every field, present, hidden
  or future.
* **Extension** (`extension`, `extension_lawful`, `extension_original`, `extension_auxiliary`,
  `extension_restrict`): the section `τ ∘ ladderRow (spare a)` on the padded base — hidden
  originals receive their recognized field values, every auxiliary receives the value of its
  actual `U`-copy — is lawful on the base (`RelativeLadderLayer.ladder_respects` transported
  by finite bottom reflection), hence on `P` (`base_respects`), hence duplicated on the whole
  replicated carrier (`ScopeReplicationLifting.duplicate_lawful`); it restricts to `p` literally.
* **Uniqueness** (`eq_of_restriction`): two lawful sections below `(A, 1)` agreeing on the
  `U`-copies agree everywhere: auxiliaries by `ScopeReplicationRestriction.auxiliary_eq`,
  originals through the full-scope recognition of each.
* **The capped lift** (`cappedLift`, `cappedLift_built`): `ExtensionInjectivity` gives
  `CoatomBoundaryExtension.CappedLift` for `(U, 1) ≤ (A, 1)` at every permitted cap, bottom and
  top included, on every installed layer and in particular on every built carrier.

The zero section, literal top, unused rungs and long tips are covered: nothing is assumed of `p`
beyond lawfulness, and no admission or activation hypothesis enters.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthMixedGradeOne

open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
open GrowthPaddedContract ScopeReplicationCarrier

noncomputable section

theorem one_le_card {ι : Type*} {A B C U : Finset ι} (hA : 2 ≤ A.card)
    (hm : U = A ∨ Mixed B C U) : 1 ≤ U.card := by
  rcases hm with rfl | hm
  · omega
  · exact Finset.card_pos.mpr (Finset.ne_empty_iff_nonempty.mp
      (fun h => hm.1 (h ▸ Finset.empty_subset _)))

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  {k : ℕ} (P : Layer I X T hA hB hC k)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "spare" => SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
local notation "Base" => GrowthPaddedContract.base I X T hA hB hC
local notation "BaseRows" => GrowthPaddedContract.baseRows I X T hA hB hC
local notation "Carrier" => GrowthReplicatedRows.carrier P
local notation "Rows" => GrowthReplicatedRows.rows P
local notation "eraseP" => GrowthReplicatedRows.erase P
local notation "coverP" => GrowthReplicatedRows.proper_covered P
local notation "addedB" => RelativeLadderLayer.added I.boundary (GrowthLeafRecognition.card_pos hA)
local notation "oldB" => RelativeLadderLayer.old I.boundary (GrowthLeafRecognition.card_pos hA)
local notation "ladderRow₁" =>
  RelativeLadderLayer.ladderRow I.boundary (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1)

/-! ## The grade-one geometry of an installed layer -/

theorem base_added_cell (v : Pt) : CellScheme.cell Base (addedB v) = (A, 1) :=
  RelativeLadderLayer.added_index I.boundary (GrowthLeafRecognition.card_pos hA) v

theorem base_old_cell (d : Cell I.boundary) : CellScheme.cell Base (oldB d) = I.boundary.cell d :=
  RelativeLadderLayer.old_index I.boundary (GrowthLeafRecognition.card_pos hA) d

theorem carrier_added_cell (v : Pt) : P.carrier.cell (P.baseMap (addedB v)) = (A, 1) :=
  (P.base_index _).trans (base_added_cell I X T hA hB hC v)

theorem carrier_old_cell (d : Cell I.boundary) :
    P.carrier.cell (P.baseMap (oldB d)) = I.boundary.cell d :=
  (P.base_index _).trans (base_old_cell I X T hA hB hC d)

/-- Every cell of grade at most one is a base cell. -/
theorem eq_baseMap_of_grade_le_one (c : Cell P.carrier) (hc : P.carrier.grade c ≤ 1) :
    ∃ b, c = P.baseMap b := by
  rcases P.cases c with h | ⟨_, hg, _⟩
  · exact h
  · omega

/-- Every full-scope grade-one cell is the image of a padded point. -/
theorem eq_added_of_full_one (c : Cell P.carrier) (hc : P.carrier.cell c = (A, 1)) :
    ∃ v : Pt, c = P.baseMap (addedB v) := by
  obtain ⟨b, rfl⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P c
    (by change (P.carrier.cell _).2 ≤ 1; rw [hc])
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · exfalso
    apply GrowthOrderedBase.proper I hB hC d
    exact (congrArg Prod.fst (carrier_old_cell I X T hA hB hC P d)).symm.trans
      (congrArg Prod.fst hc)
  · exact ⟨v, rfl⟩

/-! ## Occurrences at an eligible mixed scope -/

variable (U : Finset ι) (hU : U ∈ P.carrier.plan) (hm : U = A ∨ Mixed B C U)

theorem scope_added (v : Pt) : P.carrier.scope (P.baseMap (addedB v)) = A := by
  change (P.carrier.cell _).1 = A
  rw [carrier_added_cell]

theorem grade_added (v : Pt) : P.carrier.grade (P.baseMap (addedB v)) = 1 := by
  change (P.carrier.cell _).2 = 1
  rw [carrier_added_cell]

include hm in
theorem grade_added_le (v : Pt) : P.carrier.grade (P.baseMap (addedB v)) ≤ U.card := by
  rw [grade_added]; exact one_le_card hA hm

/-- The copy at `U` of a padded point. -/
def ladderAt (v : Pt) : CellScheme.below Carrier (U, 1) :=
  ⟨atScope P.carrier B C U hU hm (P.baseMap (addedB v)) (scope_added I X T hA hB hC P v)
      (grade_added_le I X T hA hB hC P U hm v), by
    rw [atScope_index, grade_added]
    exact GradedLe.refl _⟩

theorem ladder_index (v : Pt) :
    CellScheme.cell Carrier (ladderAt I X T hA hB hC P U hU hm v).1 = (U, 1) := by
  unfold ladderAt
  rw [atScope_index, grade_added]

theorem erase_ladder (v : Pt) :
    eraseP (ladderAt I X T hA hB hC P U hU hm v).1 = P.baseMap (addedB v) :=
  erase_atScope P.carrier B C U hU hm (P.baseMap (addedB v)) (scope_added I X T hA hB hC P v)
    (grade_added_le I X T hA hB hC P U hm v)

/-- A padded copy below a padded copy. -/
def ladderBelow (c v : Pt) :
    CellScheme.below Carrier (CellScheme.cell Carrier (ladderAt I X T hA hB hC P U hU hm c).1) :=
  ⟨(ladderAt I X T hA hB hC P U hU hm v).1, by
    rw [ladder_index, ladder_index]; exact GradedLe.refl _⟩

/-- The inherited row of a padded copy at a padded copy is the actual ladder row. -/
theorem row_ladder (c v : Pt) :
    Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm c).1
      (ladderBelow I X T hA hB hC P U hU hm c v) = SupportLadderRows.row ranks₁ c v := by
  have hv : GradedLe (CellScheme.cell Base (addedB v)) (CellScheme.cell Base (addedB c)) := by
    rw [base_added_cell, base_added_cell]; exact GradedLe.refl _
  have h1 : Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm c).1
      (ladderBelow I X T hA hB hC P U hU hm c v) =
      P.rows.E (P.baseMap (addedB c)) ⟨P.baseMap (⟨addedB v, hv⟩ :
        CellScheme.below Base (CellScheme.cell Base (addedB c))).1,
        by simpa only [P.base_index] using hv⟩ :=
    P.rows.E_congr (erase_ladder I X T hA hB hC P U hU hm c)
      (erase_ladder I X T hA hB hC P U hU hm v)
  rw [h1, P.base_row (addedB c) ⟨addedB v, hv⟩]
  have h2 : ladderRow₁ c (addedB v) = SupportLadderRows.row ranks₁ c v := by
    change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ c)
      (RelativeLadderLayer.rankIndex I.boundary (GrowthLeafRecognition.card_pos hA)
        (GrowthOrderedBase.field I) (fields X 1) (SupportLadderRows.parent c) (addedB v)) = _
    rw [RelativeLadderLayer.rankIndex_added]
    rfl
  exact (RelativeLadderLayer.row_added I.boundary I.rows (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) c
    ⟨addedB v, hv⟩).trans h2

/-- The inherited row of a padded copy at a present original is the rank-coded source. -/
theorem row_ladder_original (v : Pt) (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm v).1
      ⟨z.1, by rw [ladder_index]; exact z.2⟩ =
      SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
        (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
  have hgd : I.boundary.grade d ≤ 1 := by
    have he := erase_grade P.carrier B C z.1
    change P.carrier.grade (eraseP z.1) = CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    have h1 := congrArg Prod.snd (carrier_old_cell I X T hA hB hC P d)
    change P.carrier.grade (P.baseMap (oldB d)) = I.boundary.grade d at h1
    have h2 : CellScheme.grade Carrier z.1 ≤ 1 := z.2.2
    omega
  have hd : GradedLe (CellScheme.cell Base (oldB d)) (CellScheme.cell Base (addedB v)) := by
    rw [base_old_cell, base_added_cell]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩
  have h1 : Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm v).1
      ⟨z.1, by rw [ladder_index]; exact z.2⟩ =
      P.rows.E (P.baseMap (addedB v)) ⟨P.baseMap (⟨oldB d, hd⟩ :
        CellScheme.below Base (CellScheme.cell Base (addedB v))).1,
        by simpa only [P.base_index] using hd⟩ :=
    P.rows.E_congr (erase_ladder I X T hA hB hC P U hU hm v) hz
  rw [h1, P.base_row (addedB v) ⟨oldB d, hd⟩]
  have h2 : ladderRow₁ v (oldB d) = SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
      (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
    change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
      (RelativeLadderLayer.rankIndex I.boundary (GrowthLeafRecognition.card_pos hA)
        (GrowthOrderedBase.field I) (fields X 1) (SupportLadderRows.parent v) (oldB d)) = _
    rw [RelativeLadderLayer.rankIndex_old]
  exact (RelativeLadderLayer.row_added I.boundary I.rows (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) v
    ⟨oldB d, hd⟩).trans h2

/-! ## Recognition at grade one -/

variable {p : CellScheme.below (GrowthReplicatedRows.carrier P) (U, 1) → ExtOrd}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, 1) p) :
    Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC P U hU hm v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC P U hU hm v)
    change p _ = extVisibilityReplace (p _) (CellScheme.cell Carrier _).2
      (CellScheme.cell Carrier _).2 at hv
    rw [ladder_index] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC P U hU hm c)).reindex
      (ladderBelow I X T hA hB hC P U hU hm c)
    exact transformsTo_congr
      (funext fun v => congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm v))
      (funext fun v => row_ladder I X T hA hB hC P U hU hm c v) rfl ht

variable (p)

/-- The maximum of `p` over the copies at `U` of the shadows of a field. -/
def shadowSup (f : Fld) : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC P U hU hm (shadow b f))

/-- The maximum of `p` over the copies at `U` of the spare rungs. -/
def spareSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC P U hU hm (spare b))

variable {p}

theorem ladder_le_spareSup (hp : RespectsSemanticsBelow Rows (U, 1) p) (v : Pt) :
    p (ladderAt I X T hA hB hC P U hU hm v) ≤ spareSup I X T hA hB hC P U hU hm p :=
  ((ladder_lawful I X T hA hB hC P U hU hm hp).le_parent
    (GrowthLeafRecognition.rank_le_rungs I X) (GrowthLeafRecognition.rungs_pos I) v).trans
    (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
      (Finset.mem_univ _))

/-- Availability bounds every grade-one value at `U` by the spare maximum. -/
theorem grade_one_le (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (z : CellScheme.below Carrier (U, 1)) (hz : CellScheme.grade Carrier z.1 = 1) :
    p z ≤ spareSup I X T hA hB hC P U hU hm p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 1 le_rfl
  obtain ⟨w, hw, hzw⟩ := hp.availability z (ladderAt I X T hA hB hC P U hU hm (spare a₀))
    (by change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
        rw [ladder_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm _)).symm)
  have hw' := hw.trans (ladder_index I X T hA hB hC P U hU hm _)
  have hei := ScopeReplicationCharts.erase_index P.carrier B C coverP hm w.1 hw'
  obtain ⟨v, hv⟩ := eq_added_of_full_one I X T hA hB hC P _ hei
  have he : p w = p (ladderAt I X T hA hB hC P U hU hm v) :=
    GrowthReplicatedRows.copy_eq P hp w _
      (by change (CellScheme.cell Carrier w.1).1 ⊆ (CellScheme.cell Carrier _).1
          rw [hw', ladder_index])
      (hv.trans (erase_ladder I X T hA hB hC P U hU hm v).symm)
  exact hzw.trans (he.trans_le (ladder_le_spareSup I X T hA hB hC P U hU hm hp v))

/-- **The maximal spare chart at `U`**: it reads every padded copy exactly and every present
original as the rank-coded source of its field. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (U, 1) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC P U hU hm (spare a)) = spareSup I X T hA hB hC P U hU hm p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v)) ∧
      ∀ (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary),
        eraseP z.1 = P.baseMap (oldB d) →
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) = p z := by
  obtain ⟨a, -, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Catalogue X 1))
    (fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
    ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl, Finset.mem_univ _⟩
  let c := ladderAt I X T hA hB hC P U hU hm (spare a)
  have hpc : p c = spareSup I X T hA hB hC P U hU hm p :=
    le_antisymm (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
      (Finset.mem_univ a)) (Finset.sup_le hmax)
  let self : CellScheme.below Carrier (CellScheme.cell Carrier c.1) := ⟨c.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly c).symm (hp.locality c)
  have hgrade : CellScheme.grade Carrier c.1 = 1 :=
    congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm _)
  refine ⟨a, τ, hgrade ▸ hτ, hpc, fun x => (hb x).trans_eq hpc, ?_, ?_⟩
  · intro v
    have h := hr (ladderBelow I X T hA hB hC P U hU hm (spare a) v)
    rw [row_ladder] at h
    exact h.trans (min_eq_left
      ((ladder_le_spareSup I X T hA hB hC P U hU hm hp v).trans_eq hpc.symm))
  · intro z d hz
    have hg : CellScheme.grade Carrier z.1 = 1 := by
      have h1 : CellScheme.grade Carrier z.1 ≤ 1 := z.2.2
      have h2 := CellScheme.grade_pos Carrier z.1
      omega
    let e : CellScheme.below Carrier (CellScheme.cell Carrier c.1) :=
      ⟨z.1, by rw [ladder_index]; exact z.2⟩
    have h := hr e
    rw [row_ladder_original I X T hA hB hC P U hU hm (spare a) z d hz,
      SupportLadderRows.ceiling_leaf] at h
    exact h.trans (min_eq_left
      ((grade_one_le I X T hA hB hC P U hU hm hp z hg).trans_eq hpc.symm))

section Chart

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hread

/-- **Uncapped complete-field recognition at `U`**, on every field. -/
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC P U hU hm p f =
      τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs)
    (GrowthLeafRecognition.rank_le_rungs I X) a (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, GrowthSpareRecognition.row_spare]
  rfl

/-- **Finite bottom reflection** on every ladder value of the maximal spare, when `M₁ p ≠ ⊥`. -/
theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (hmax : p (ladderAt I X T hA hB hC P U hU hm (spare a)) =
      spareSup I X T hA hB hC P U hU hm p)
    (hne : spareSup I X T hA hB hC P U hU hm p ≠ ⊥) (v : Pt) :
    τ (SupportLadderRows.row ranks₁ (spare a) v) = ⊥ ↔
      SupportLadderRows.row ranks₁ (spare a) v = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have hread' (w : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) w) =
      min (p (ladderAt I X T hA hB hC P U hU hm w)) (spareSup I X T hA hB hC P U hU hm p) := by
    rw [hread, min_eq_left (ladder_le_spareSup I X T hA hB hC P U hU hm hp w)]
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC P U hU hm p := (hread _).trans hmax
  exact SupportLadderRows.bottom_reflection (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC P U hU hm hp)
    (spare a) hτ.bot hne hread' hdiag v

end Chart

/-- **Exact readback of present originals at `U`**: uncapped. -/
theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    p z = shadowSup I X T hA hB hC P U hU hm p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC P U hU hm hp
  exact (horig z d hz).symm.trans
    (shadowSup_eq_spare I X T hA hB hC P U hU hm hτ hread _).symm

/-! ## The lawful extension to the full scope -/

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hp hmax hb hread

/-- The chart transports the spare's whole ladder row on the padded base. -/
theorem base_section_lawful :
    RespectsSemanticsBelow BaseRows (A, 1) (fun d => τ (ladderRow₁ (spare a) d.1)) := by
  have hlad := RelativeLadderLayer.ladder_respects I.boundary I.rows
    (GrowthLeafRecognition.card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
    (GrowthOrderedBase.proper I hB hC) (GrowthOrderedBase.anchor_lawful I X T) (spare a)
  by_cases hne : spareSup I X T hA hB hC P U hU hm p = ⊥
  · have hz : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hne)
    simp only [hz]
    exact respectsBelow_bot _ (A, 1)
  · refine map_respects_of_bottom_reflection hlad (fun d => d.2.2) (boundedMap_of_witness hτ)
      fun d => ?_
    rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d.1 with
      ⟨e, he⟩ | ⟨v, hv⟩
    · rw [he, GrowthSpareRecognition.ladderRow_spare_old I X hA a e,
        ← GrowthLeafRecognition.index_shadow_self I X a, ← GrowthSpareRecognition.row_spare I X a]
      exact spare_bottom_reflection I X T hA hB hC P U hU hm hτ hread hp hmax hne _
    · rw [hv, GrowthSpareRecognition.ladderRow_spare_added I X hA a v]
      exact spare_bottom_reflection I X T hA hB hC P U hU hm hτ hread hp hmax hne v

end Extension

/-- The extension's values on the installed layer: the chart's reading of the spare's row at
base cells, `⊥` elsewhere (no other cell lies below grade one). -/
def layerSection (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) (c : Cell P.carrier) : ExtOrd := by
  classical
  exact if h : ∃ b, c = P.baseMap b then τ (ladderRow₁ (spare a) h.choose) else ⊥

theorem layerSection_baseMap (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) (b : Cell Base) :
    layerSection I X T hA hB hC P a τ (P.baseMap b) = τ (ladderRow₁ (spare a) b) := by
  classical
  unfold layerSection
  split_ifs with h
  · exact congrArg (fun x => τ (ladderRow₁ (spare a) x)) (P.base_mono.injective h.choose_spec.symm)
  · exact absurd ⟨b, rfl⟩ h

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hp hmax hb hread

/-- The layer section is lawful through grade one on the installed layer. -/
theorem layerSection_lawful :
    RespectsSemanticsBelow P.rows (A, 1) (fun d => layerSection I X T hA hB hC P a τ d.1) := by
  have hbase := base_section_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread
  have h := P.base_respects (addedB (spare a)) (layerSection I X T hA hB hC P a τ)
  have hrhs : RespectsSemanticsBelow BaseRows (CellScheme.cell Base (addedB (spare a)))
      (fun d => layerSection I X T hA hB hC P a τ (P.baseMap d.1)) := by
    have hc := GradeCutLayerRows.cast_respects Base BaseRows
      (base_added_cell I X T hA hB hC (spare a)).symm hbase
    have he : (fun d : CellScheme.below Base (CellScheme.cell Base (addedB (spare a))) =>
        τ (ladderRow₁ (spare a) d.1)) =
        fun d => layerSection I X T hA hB hC P a τ (P.baseMap d.1) :=
      funext fun d => (layerSection_baseMap I X T hA hB hC P a τ d.1).symm
    rw [← he]
    exact hc
  have hlhs := h.mpr hrhs
  have hc := GradeCutLayerRows.cast_respects P.carrier P.rows
    (carrier_added_cell I X T hA hB hC P (spare a)) hlhs
  exact hc

end Extension

/-! ## The extension on the replicated carrier -/

/-- **The extension**: the layer section duplicated to every scope copy. -/
def extension (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) :
    CellScheme.below Carrier (A, 1) → ExtOrd :=
  ScopeReplicationLifting.duplicate P.carrier B C (fun d => layerSection I X T hA hB hC P a τ d.1)

theorem extension_val (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) :
    extension I X T hA hB hC P a τ z = layerSection I X T hA hB hC P a τ (eraseP z.1) := rfl

/-- Hidden and present originals receive the chart's reading of their rank-coded field. -/
theorem extension_original (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    extension I X T hA hB hC P a τ z =
      τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) := by
  rw [extension_val, hz, layerSection_baseMap, GrowthSpareRecognition.ladderRow_spare_old I X hA]

/-- Every auxiliary copy receives the chart's reading of its prototype's ladder row. -/
theorem extension_auxiliary (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) (v : Pt) (hz : eraseP z.1 = P.baseMap (addedB v)) :
    extension I X T hA hB hC P a τ z = τ (SupportLadderRows.row ranks₁ (spare a) v) := by
  rw [extension_val, hz, layerSection_baseMap, GrowthSpareRecognition.ladderRow_spare_added I X hA]

theorem A_mem_plan : A ∈ P.carrier.plan := by
  have h := P.carrier.scope_mem_plan
    (P.baseMap (addedB (spare (GrowthLeafRecognition.zeroMember I X 1 le_rfl))))
  rwa [scope_added] at h

include hU in
theorem le_full : GradedLe ((U, 1) : Finset ι × ℕ) (A, 1) :=
  ⟨P.carrier.isPlan.subset_of_mem hU, le_rfl⟩

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))
  (horig : ∀ (z : CellScheme.below (GrowthReplicatedRows.carrier P) (U, 1)) (d : Cell I.boundary),
    GrowthReplicatedRows.erase P z.1 = P.baseMap (RelativeLadderLayer.old I.boundary
      (GrowthLeafRecognition.card_pos hA) d) →
    τ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field I.right.scheme
      I.left.scheme)) (RelativeLadderLayer.ranks (fields X 1) a (GrowthOrderedBase.field I d))) =
      p z)

include hτ hp hmax hb hread

/-- **The extension is lawful** through grade one on the whole replicated carrier. -/
theorem extension_lawful :
    RespectsSemanticsBelow Rows (A, 1) (extension I X T hA hB hC P a τ) :=
  ScopeReplicationLifting.duplicate_lawful P.carrier B C coverP P.rows
    (layerSection_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread)

omit hτ hmax hb in
include horig in
/-- **Literal retention**: the extension restricts to `p` on every occurrence below `(U, 1)`. -/
theorem extension_restrict (z : CellScheme.below Carrier (U, 1)) :
    extension I X T hA hB hC P a τ (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z) =
      p z := by
  have hg : P.carrier.grade (eraseP z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [extension_original I X T hA hB hC P a τ _ d hb]
    exact horig z d hb
  · rw [extension_auxiliary I X T hA hB hC P a τ _ v hb, hread]
    refine (GrowthReplicatedRows.copy_eq P hp z (ladderAt I X T hA hB hC P U hU hm v) ?_
      (hb.trans (erase_ladder I X T hA hB hC P U hU hm v).symm)).symm
    change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
    rw [ladder_index]
    exact z.2.1

end Extension

include hm in
/-- **Existence**: every lawful section below `(U, 1)` extends lawfully to `(A, 1)`. -/
theorem lawfulExtension :
    ExtensionInjectivity.LawfulExtension Rows (le_full I X T hA hB hC P U hU) := by
  intro p hp
  obtain ⟨a, τ, hτ, hmax, hb, hread, horig⟩ := exists_spare_chart I X T hA hB hC P U hU hm hp
  exact ⟨extension I X T hA hB hC P a τ,
    extension_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread,
    extension_restrict I X T hA hB hC P U hU hm hp hread horig⟩

/-! ## Uniqueness -/

include hm in
/-- **Restriction injectivity**: lawful sections below `(A, 1)` agreeing on the copies at `U`
agree everywhere — auxiliaries individually, originals through their full-scope recognition. -/
theorem eq_of_restriction {r r' : CellScheme.below Carrier (A, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow Rows (A, 1) r) (hr' : RespectsSemanticsBelow Rows (A, 1) r')
    (hag : ∀ z : CellScheme.below Carrier (U, 1),
      r (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z) =
        r' (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z))
    (z : CellScheme.below Carrier (A, 1)) : r z = r' z := by
  have hAm := A_mem_plan I X T hA hB hC P
  have haux (w : CellScheme.below Carrier (A, 1)) (hw : P.carrier.scope (eraseP w.1) = A) :
      r w = r' w :=
    ScopeReplicationRestriction.auxiliary_eq P.carrier B C coverP P.rows hU hm
      (one_le_card hA hm) hAm (Or.inl rfl) (by omega)
      (P.carrier.isPlan.subset_of_mem hU) hr hr' hag w hw
  have hg : P.carrier.grade (eraseP z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [original_readback_one I X T hA hB hC P A hAm (Or.inl rfl) hr z d hb,
      original_readback_one I X T hA hB hC P A hAm (Or.inl rfl) hr' z d hb]
    apply Finset.sup_congr rfl
    intro c _
    apply haux
    rw [erase_ladder]
    exact scope_added I X T hA hB hC P _
  · apply haux
    rw [hb]
    exact scope_added I X T hA hB hC P v

include hm in
theorem restrictionInjective :
    ExtensionInjectivity.RestrictionInjective Rows (le_full I X T hA hB hC P U hU) :=
  fun _ _ hr hr' hag => eq_of_restriction I X T hA hB hC P U hU hm hr hr' hag

/-! ## The grade-one mixed capped lift -/

include hm in
/-- One extension on the fixed installed layer preserves every compatible cap and ambient. -/
theorem allCapsExtension :
    ExtensionInjectivity.AllCapsExtension Rows (le_full I X T hA hB hC P U hU) :=
  ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension I X T hA hB hC P U hU hm) (restrictionInjective I X T hA hB hC P U hU hm)

include hm in
/-- **The same-grade mixed capped lift at grade one**, on every installed layer, at every
permitted cap, bottom and top included. -/
theorem cappedLift :
    CoatomBoundaryExtension.CappedLift Rows (le_full I X T hA hB hC P U hU) :=
  (allCapsExtension I X T hA hB hC P U hU hm).cappedLift

/-- The lift on the built carrier of any height, for a plan scope. -/
theorem cappedLift_built (t : ℕ) (ht : t + 2 ≤ A.card) {V : Finset ι} (hV : V ∈ I.boundary.plan)
    (hmV : V = A ∨ Mixed B C V) :
    CoatomBoundaryExtension.CappedLift
      (GrowthReplicatedRows.rows (GrowthPaddedIteration.build I X T hA hB hC t ht))
      (le_full I X T hA hB hC (GrowthPaddedIteration.build I X T hA hB hC t ht) V
        (by rw [GrowthPaddedIteration.build_plan]; exact hV)) :=
  cappedLift I X T hA hB hC _ V (by rw [GrowthPaddedIteration.build_plan]; exact hV) hmV

end
end VaughtConjecture.Knight.GrowthMixedGradeOne

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRecognition
section _Consolidated_004

/-! # Complete-field admission from arbitrary higher mixed sections

The lawful grade-one restriction provides finite bottom reflection for each
higher owner's actual chart. Each positive grade maximum therefore produces
an admitted capped complete vector; a zero maximum uses the independent zero
state. Neither admission nor a whole-section extension is an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows LadderScalarRendering
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) :
    SupportLadderRows.Lawful ranks₁
      (fun v => p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v)) := by
  exact GrowthMixedGradeOne.ladder_lawful I X T hA hB hC P U
    (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm
    (hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩))

section Owner
variable (c : Cell (tower I X T hA hB hC t ht).carrier)
  (hc : (tower I X T hA hB hC t ht).carrier.scope c = A)
  (hg : (tower I X T hA hB hC t ht).carrier.grade c ≤ j)
  (O : GrowthPaddedOwnerProvenance.Origin I X T hA hB hC t ht c)
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop ((tower I X T hA hB hC t ht).carrier.grade c)) τ)
  (hread : ∀ (z : CellScheme.below (carrier I X T hA hB hC t ht) (U, j))
      (hz : (carrier I X T hA hB hC t ht).grade z.1 ≤
        (tower I X T hA hB hC t ht).carrier.grade c),
    τ ((tower I X T hA hB hC t ht).rows.E c
      (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
        min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)))

include hread in
theorem owner_ladder_read (v : Pt) :
    τ (SupportLadderRows.image ranks₁
      (GrowthPaddedNativeRows.anchor I X T hA hB hC O.birth O.height O.member)
      (LadderScalarRendering.level (values (fields X (O.birth + 2) O.member))
        (GrowthPaddedNativeRows.ceiling I O.birth)) v) =
      min (p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v))
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  have hz : (D).grade (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 v)).le.trans
      ((P).carrier.grade_pos c)
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
      (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v) hz) =
      (P).rows.E c (O.ladderArgument v) :=
    (P).rows.E_congr rfl (erase_ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v)
  exact (congrArg τ (he.trans (O.row_ladder v)).symm).trans (hread _ hz)

include hj0 hτ hread in
/-- Reflection on every complete field, including hidden and future fields.
No global bottom-reflection property of the chart is asserted. -/
theorem owner_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, j) p)
    (hne : p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≠ ⊥) (f : Fld) :
    τ (fields X (O.birth + 2) O.member f) = ⊥ → fields X (O.birth + 2) O.member f = ⊥ := by
  let a := GrowthPaddedNativeRows.anchor I X T hA hB hC O.birth O.height O.member
  let H := GrowthPaddedNativeRows.ceiling I O.birth
  have hceil := owner_ceiling I X T hA hB hC t ht U hU hm j hj c hc hg O hread
  have hHne : H ≠ ⊥ := fun hz => hne (hceil.symm.trans ((congrArg τ hz).trans hτ.bot))
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H 0 = ⊥ :=
    level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X O.member)) hHne hi
  have hspare : τ (LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H rungs) =
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
    have he := O.row_ladder (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a)
    rw [O.row_spare] at he
    rw [SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at he
    exact (congrArg τ he.symm).trans hceil
  have hr := owner_ladder_read I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hread
  have hrefl := SupportLadderRows.bottom_reflection_image (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp)
    a h0 hf hne hr hspare (shadow a f)
  rw [SupportLadderRows.image, GrowthLeafRecognition.index_shadow_self,
    GrowthPaddedNativeRows.anchor_ranks, field_readback] at hrefl
  exact hrefl.mp

end Owner

/-- Admission of each grade-capped complete shadow vector is constructed from
the actual maximal owner's chart. There is no upward-admission step. -/
theorem exists_admitted_at (hp : RespectsSemanticsBelow Rows (U, j) p)
    (k : ℕ) (hk : 2 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X k S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p f)
        (gradeMax I X T hA hB hC t ht U j p k) := by
  by_cases hz : gradeMax I X T hA hB hC t ht U j p k = ⊥
  · exact ⟨zero, zero_admitted X k, fun f => by rw [hz, min_bot_right]; cases f <;> rfl⟩
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    k (by omega) hkj hkt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hk.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans hkj)
  have hb : O.birth + 2 = k := (congrArg Prod.snd O.owner_index).symm.trans hg
  have hτ' : Witness (gTop (O.birth + 2)) τ := hb.symm ▸ (hg ▸ hτ)
  refine ⟨(state X O.member).map τ, hb ▸ ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X O.member) hτ' (by omega) fun f hf => ?_
    rw [state_profile] at hf ⊢
    exact owner_bottom_reflection I X T hA hB hC t ht U hU hm j hj hj0 c hc
      (hg.le.trans hkj) O hτ hr hp (fun he => hz (hmax.symm.trans he)) f hf
  · rw [State.profile_map, state_profile, ← hmax]
    exact owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc (hg.le.trans hkj) O hτ hr f

/-- Lawfulness on the entire original boundary, including originals absent
from the prescribed mixed scope, follows from the constructed admitted state. -/
theorem boundary_capped_lawful (hp : RespectsSemanticsBelow Rows (U, j) p)
    (k : ℕ) (hk : 2 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    RespectsSemanticsBelow I.rows (A, k) (fun d =>
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1))
        (gradeMax I X T hA hB hC t ht U j p k)) := by
  obtain ⟨S, hS, he⟩ := exists_admitted_at I X T hA hB hC t ht U hU hm j hj hj0 hp k hk hkj hkt
  have hl := boundary_lawful_at I X T hS
  simpa only [he] using hl

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthHigherMixedProjection
section _Consolidated_005

/-! # One lawful original projection at every installed mixed cutoff

Grade one is uncapped. At every higher grade the original projection uses
that grade's actual maximum. All capped prefixes are lawful on the whole
ordered boundary, so decreasing heights splice them lawfully without requiring
one uncapped higher-grade state or identifying different chart anchors.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows LadderScalarRendering
open SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, j) p)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hg : (D).grade z.1 = 1) :
    p z = shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d) := by
  exact GrowthMixedGradeOne.original_readback_one I X T hA hB hC P U
    (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm
    (hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩))
    ⟨z.1, z.2.1, hg.le⟩ d hz

theorem boundary_one (hp : RespectsSemanticsBelow Rows (U, j) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p
        (GrowthOrderedBase.field I d.1)) := by
  have hplan : U ∈ (P).carrier.plan := by rw [GrowthPaddedIteration.build_plan]; exact hU
  let q : (D).below (U, 1) → ExtOrd := fun d => p (CellScheme.below.mono
    (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩) d)
  have hq : RespectsSemanticsBelow Rows (U, 1) q :=
    hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩)
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ :=
    GrowthMixedGradeOne.exists_spare_chart I X T hA hB hC P U hplan hm hq
  have hl := RelativeLadderLayer.rank_respects I.boundary I.rows (GrowthOrderedBase.field I)
    (fields X 1) a (GrowthHigherSources.anchor_lawful_at I X T a) rungs
  have he : (fun d : I.boundary.below (A, 1) =>
      shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d.1))) :=
    funext fun d => GrowthMixedGradeOne.shadowSup_eq_spare I X T hA hB hC P U hplan hm hτ hread _
  rw [he]
  by_cases hz : GrowthMixedGradeOne.spareSup I X T hA hB hC P U hplan hm q = ⊥
  · have htau : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hz)
    simp only [htau]
    exact respectsBelow_bot I.rows (A, 1)
  · apply map_respects_of_bottom_reflection hl (fun d => d.2.2) (boundedMap_of_witness hτ)
    intro d
    have hr := GrowthMixedGradeOne.spare_bottom_reflection I X T hA hB hC P U hplan hm
      hτ hread hq hmax hz (shadow a (GrowthOrderedBase.field I d.1))
    rwa [GrowthSpareRecognition.row_spare, GrowthLeafRecognition.index_shadow_self] at hr

/-- Heights outside the observed range are bottom only to give a globally
antitone function; no occurrence of that range is projected. -/
def height (p : (D).below (U, j) → ExtOrd) (k : ℕ) : ExtOrd :=
  if k ≤ 1 then ⊤ else if k ≤ j then gradeMax I X T hA hB hC t ht U j p k else ⊥

include hU hm hj in
theorem height_antitone (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    Antitone (height I X T hA hB hC t ht U j p) := by
  intro a b hab
  by_cases hb : b ≤ 1
  · simp only [height, ite_eq_left hb, ite_eq_left (hab.trans hb), le_refl]
  by_cases ha : a ≤ 1
  · rw [height, height, ite_eq_left ha]
    exact le_top
  by_cases hbj : b ≤ j
  · simp only [height, ite_eq_right hb, ite_eq_right ha,
      ite_eq_left hbj, ite_eq_left (hab.trans hbj)]
    exact gradeMax_antitone I X T hA hB hC t ht U hU hm j hj hp a b
      (by omega) (by omega) hab hbj (hbj.trans hjt)
  · simp only [height, ite_eq_right hb, ite_eq_right hbj, bot_le]

/-- One lawful vector on the entire original boundary, including hidden
owners, preserving lower values above later grade maxima. -/
theorem boundary_projection (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    RespectsSemanticsBelow I.rows (A, j) (fun d =>
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1))
        (height I X T hA hB hC t ht U j p (I.boundary.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (sem := I.rows) (BJ := (A, j))
    (ρ := fun d => shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
    (height_antitone I X T hA hB hC t ht U hU hm j hj hp hjt)
  intro k hkj
  by_cases hk0 : k = 0
  · subst k
    exact GrowthSpareRecognition.respectsBelow_zero I.rows _
  by_cases hk1 : k = 1
  · subst k
    simpa only [height, ite_eq_left (le_refl (1 : ℕ)), min_top_right] using
      boundary_one I X T hA hB hC t ht U hU hm j hj hj0 hp
  · simpa only [height, ite_eq_right (by omega : ¬ k ≤ 1), ite_eq_left hkj] using
      boundary_capped_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp k
        (by omega) hkj (hkj.trans hjt)

theorem projection_readback (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d) :
    p z = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
      (height I X T hA hB hC t ht U j p (I.boundary.grade d)) := by
  have hg : I.boundary.grade d = (D).grade z.1 :=
    (congrArg Prod.snd (original_index I X T hA hB hC t ht d)).symm.trans
      ((congrArg (P).carrier.grade hz).symm.trans (ScopeReplicationCarrier.erase_grade _ B C z.1))
  have hpos := (D).grade_pos z.1
  have hle : (D).grade z.1 ≤ j := z.2.2
  rw [height, hg]
  by_cases h1 : (D).grade z.1 ≤ 1
  · rw [ite_eq_left h1, min_top_right]
    exact original_readback_one I X T hA hB hC t ht U hU hm j hj hj0 hp z d hz (by omega)
  · rw [ite_eq_right h1, ite_eq_left hle]
    exact original_readback I X T hA hB hC t ht U hU hm j hj hj0 hp z d hz
      (by omega) (hle.trans hjt)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRestriction
section _Consolidated_006

/-! # Restriction injectivity at every fixed-carrier mixed cutoff

Equality of actual auxiliary copies determines all shadow maxima. Each grade
maximum is attained at an auxiliary owner, so equality of those maxima does
not presuppose equality of the still-hidden originals. Exact grade-dependent
readback then determines every original. This is uniqueness, not extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

theorem original_or_full (c : Cell (P).carrier) :
    (∃ d : Cell I.boundary, c = original I X T hA hB hC t ht d) ∨ (P).carrier.scope c = A := by
  rcases (P).cases c with ⟨b, rfl⟩ | ⟨hs, _, _⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) b with
      ⟨d, rfl⟩ | ⟨v, rfl⟩
    · exact Or.inl ⟨d, rfl⟩
    · exact Or.inr (congrArg Prod.fst (ladder_index I X T hA hB hC t ht v))
  · exact Or.inr hs

section Maxima
variable (V : Finset ι) (hV : V ∈ R)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (j : ℕ) (hjV : j ≤ V.card)
  {p q : CellScheme.below (carrier I X T hA hB hC t ht) (V, j) → ExtOrd}

include hV hmV hjV in
theorem gradeMax_eq_of_auxiliary (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q)
    (haux : ∀ z : (D).below (V, j), (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A →
      p z = q z) (k : ℕ) (hk : 1 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    gradeMax I X T hA hB hC t ht V j p k = gradeMax I X T hA hB hC t ht V j q k := by
  have hle {r s : (D).below (V, j) → ExtOrd} (hr : RespectsSemanticsBelow Rows (V, j) r)
      (heq : ∀ z : (D).below (V, j),
        (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A → r z = s z) :
      gradeMax I X T hA hB hC t ht V j r k ≤ gradeMax I X T hA hB hC t ht V j s k := by
    obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht V hV hmV j hjV
      hr k hk hkj hkt
    rw [← hmax, heq _ (by rw [erase_place]; exact hc)]
    exact le_gradeMax I X T hA hB hC t ht V j s k _
      ((congrArg Prod.snd (place_index I X T hA hB hC t ht V hV hmV j hjV _ _ _)).trans hg)
  exact le_antisymm (hle hp haux) (hle hq (fun z hz => (haux z hz).symm))

end Maxima

variable (U V : Finset ι) (hU : U ∈ R) (hV : V ∈ R)
  (hmU : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (j : ℕ) (hjU : j ≤ U.card) (hjV : j ≤ V.card) (hj0 : 1 ≤ j) (hjt : j ≤ t + 2)
  (hUV : U ⊆ V)
  {p q : CellScheme.below (carrier I X T hA hB hC t ht) (V, j) → ExtOrd}

include hU hV hmU hmV hjU hjV hj0 hjt in
/-- Every occurrence is determined, including unused auxiliary copies and
originals whose scopes are incomparable with the prescribed scope. -/
theorem eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q)
    (hag : ∀ d : (D).below (U, j),
      p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) : p = q := by
  have haux (z : (D).below (V, j))
      (hz : (P).carrier.scope (erase I X T hA hB hC t ht z.1) = A) : p z = q z :=
    ScopeReplicationRestriction.auxiliary_eq (P).carrier B C
      (GrowthReplicatedRows.proper_covered P) (P).rows
      (by rw [GrowthPaddedIteration.build_plan]; exact hU) hmU hjU
      (by rw [GrowthPaddedIteration.build_plan]; exact hV) hmV hjV hUV hp hq hag z hz
  have hshadow (f : Field I.right.scheme I.left.scheme) :
      shadowSup I X T hA hB hC t ht V hV hmV j hjV hj0 p f =
        shadowSup I X T hA hB hC t ht V hV hmV j hjV hj0 q f := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_ladderAt]
    exact congrArg Prod.fst (ladder_index I X T hA hB hC t ht _)
  have hheight (k : ℕ) : height I X T hA hB hC t ht V j p k =
      height I X T hA hB hC t ht V j q k := by
    unfold height
    split_ifs with hk hkj
    · rfl
    · exact gradeMax_eq_of_auxiliary I X T hA hB hC t ht V hV hmV j hjV hp hq haux
        k (by omega) hkj (hkj.trans hjt)
    · rfl
  funext z
  rcases original_or_full I X T hA hB hC t ht (erase I X T hA hB hC t ht z.1) with
      ⟨d, hd⟩ | hz
  · rw [projection_readback I X T hA hB hC t ht V hV hmV j hjV hj0 hp hjt z d hd,
      projection_readback I X T hA hB hC t ht V hV hmV j hjV hj0 hq hjt z d hd,
      hshadow, hheight]
  · exact haux z hz

include hU hV hmU hmV hjU hjV hj0 hjt in
/-- The same actual-domain uniqueness retains every permitted cap. This
does not assert existence of an extension or a capped lift. -/
theorem cap_eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, j) p)
    (hq : RespectsSemanticsBelow Rows (V, j) q) {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d : (D).below (U, j),
      min (p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ =
      min (q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ) :
    ∀ z, min (p z) γ = min (q z) γ :=
  congrFun (eq_of_restriction I X T hA hB hC t ht U V hU hV hmU hmV j hjU hjV hj0 hjt hUV
    (hp.cap hγ) (hq.cap hγ) hag)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthHigherMixedExtensionValue
section _Consolidated_007

/-! # Concrete mixed extension values on a fixed final growth carrier

Originals use the lawful grade-dependent boundary projection. Every relevant
auxiliary uses its own actual prescribed copy; no auxiliary is reconstructed
from complete-field readouts. Values above the observed cutoff are irrelevant.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Pt" => RelativeLadderLayer.Point
  (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)

theorem original_injective : Function.Injective (original I X T hA hB hC t ht) :=
  ((P).base_mono.comp
    (SourceLayerCarrier.old_order I.boundary Pt 1 Nat.one_pos (by omega))).injective

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  (p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd)

def boundaryValue (d : Cell I.boundary) : ExtOrd :=
  min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
    (height I X T hA hB hC t ht U j p (I.boundary.grade d))

def nativeValue (c : Cell (P).carrier) : ExtOrd := by
  classical
  exact if ho : ∃ d, c = original I X T hA hB hC t ht d then
    boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p ho.choose
  else if ha : (P).carrier.scope c = A ∧ (P).carrier.grade c ≤ j then
    p (place I X T hA hB hC t ht U hU hm j hj c ha.1 ha.2)
  else ⊥

theorem native_original (d : Cell I.boundary) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (original I X T hA hB hC t ht d) =
      boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p d := by
  classical
  unfold nativeValue
  split_ifs with ho
  · exact congrArg (boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p)
      (original_injective I X T hA hB hC t ht ho.choose_spec.symm)
  all_goals exact (ho ⟨d, rfl⟩).elim

theorem native_full (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c =
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
  classical
  unfold nativeValue
  split_ifs with ho ha
  · obtain ⟨d, rfl⟩ := ho
    exact (GrowthOrderedBase.proper I hB hC d
      ((congrArg Prod.fst (original_index I X T hA hB hC t ht d)).symm.trans hc)).elim
  · rfl
  · exact (ha ⟨hc, hg⟩).elim

def value {V : Finset ι} (z : (D).below (V, j)) : ExtOrd :=
  nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (erase I X T hA hB hC t ht z.1)

theorem literal (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    {V : Finset ι} (hUV : U ⊆ V) (z : (D).below (U, j)) :
    value I X T hA hB hC t ht U hU hm j hj hj0 p
      (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) z) = p z := by
  change nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
    (erase I X T hA hB hC t ht z.1) = p z
  rcases original_or_full I X T hA hB hC t ht (erase I X T hA hB hC t ht z.1) with
      ⟨d, hd⟩ | hz
  · rw [hd, native_original]
    exact (projection_readback I X T hA hB hC t ht U hU hm j hj hj0 hp hjt z d hd).symm
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p _ hz
      ((ScopeReplicationCarrier.erase_grade (P).carrier B C z.1).le.trans z.2.2)]
    exact (GrowthReplicatedRows.copy_eq P hp z _
      (z.2.1.trans (congrArg Prod.fst
        (place_index I X T hA hB hC t ht U hU hm j hj _ _ _)).symm.le)
      (erase_place I X T hA hB hC t ht U hU hm j hj _ _ _).symm).symm

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthHigherMixedLocality
section _Consolidated_008

/-! # Every owner of the higher mixed extension is lawful

Grade-one owners reuse the constructed uncapped base section. Original owners
use the literal inherited restriction of the lawful boundary projection.
Every higher auxiliary uses its own prescribed locality witness, with the
constructed lower-ceiling bounds protecting the grade-dependent targets.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem native_one_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) :
    RespectsSemanticsBelow (P).rows (A, 1)
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) := by
  have hplan : U ∈ (P).carrier.plan := by rw [GrowthPaddedIteration.build_plan]; exact hU
  let q : (D).below (U, 1) → ExtOrd := fun d => p (CellScheme.below.mono
    (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩) d)
  have hq : RespectsSemanticsBelow Rows (U, 1) q :=
    hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩)
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ :=
    GrowthMixedGradeOne.exists_spare_chart I X T hA hB hC P U hplan hm hq
  have hl := GrowthMixedGradeOne.layerSection_lawful I X T hA hB hC P U hplan hm
    hτ hq hmax hb hread
  have he : (fun d : (P).carrier.below (A, 1) =>
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) =
      fun d => GrowthMixedGradeOne.layerSection I X T hA hB hC P a τ d.1 := by
    funext d
    obtain ⟨b, hb⟩ := GrowthMixedGradeOne.eq_baseMap_of_grade_le_one I X T hA hB hC P d.1 d.2.2
    rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) b with
        ⟨e, rfl⟩ | ⟨v, rfl⟩
    · have hge : I.boundary.grade e ≤ 1 :=
        (congrArg Prod.snd (original_index I X T hA hB hC t ht e)).symm.le.trans
          ((congrArg (P).carrier.grade hb).symm.le.trans d.2.2)
      rw [hb]
      change nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
        (original I X T hA hB hC t ht e) = _
      rw [native_original, boundaryValue, height, ite_eq_left hge, min_top_right,
        GrowthMixedGradeOne.layerSection_baseMap,
        GrowthSpareRecognition.ladderRow_spare_old I X hA a e]
      exact GrowthMixedGradeOne.shadowSup_eq_spare I X T hA hB hC P U hplan hm hτ hread _
    · have hvs : (P).carrier.scope ((P).baseMap (RelativeLadderLayer.added
          I.boundary (by omega : 0 < A.card) v)) = A :=
        congrArg Prod.fst (ladder_index I X T hA hB hC t ht v)
      have hvg : (P).carrier.grade ((P).baseMap (RelativeLadderLayer.added
          I.boundary (by omega : 0 < A.card) v)) ≤ j :=
        (congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)).le.trans hj0
      rw [hb, native_full I X T hA hB hC t ht U hU hm j hj hj0 p _ hvs hvg,
        GrowthMixedGradeOne.layerSection_baseMap,
        GrowthSpareRecognition.ladderRow_spare_added I X hA a v]
      exact (hread v).symm
  exact he.symm ▸ hl

theorem original_respects (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell I.boundary) (hc : I.boundary.grade c ≤ j) :
    RespectsSemanticsBelow (P).rows ((P).carrier.cell (original I X T hA hB hC t ht c))
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) := by
  apply ((P).base_respects (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) c)
    (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p)).mpr
  apply (RelativeLadderLayer.old_respects_iff I.boundary I.rows (by omega : 0 < A.card)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) c _).mpr
  have hl := (boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt).mono
    (show GradedLe (I.boundary.cell c) (A, j) from
      ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan c), hc⟩)
  have he : (fun d : I.boundary.below (I.boundary.cell c) =>
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p
        (original I X T hA hB hC t ht d.1)) =
      fun d => boundaryValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1 :=
    funext fun d => native_original I X T hA hB hC t ht U hU hm j hj hj0 p d.1
  change RespectsSemanticsBelow I.rows (I.boundary.cell c) (fun d =>
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p (original I X T hA hB hC t ht d.1))
  rw [he]
  exact hl

theorem owner_le_height (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) (hg2 : 2 ≤ (P).carrier.grade c)
    (i : ℕ) (hi : i ≤ (P).carrier.grade c) :
    p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≤
      height I X T hA hB hC t ht U j p i := by
  unfold height
  by_cases hi1 : i ≤ 1
  · rw [ite_eq_left hi1]; exact le_top
  rw [ite_eq_right hi1, ite_eq_left (hi.trans hg)]
  exact (le_gradeMax I X T hA hB hC t ht U j p _ _
    (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg))).trans
      (gradeMax_antitone I X T hA hB hC t ht U hU hm j hj hp i ((P).carrier.grade c)
        (by omega) hg2 hi hg (hg.trans hjt))

theorem higher_locality (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) (hg2 : 2 ≤ (P).carrier.grade c) :
    TransformsTo (fun d : (P).carrier.below ((P).carrier.cell c) => (P).carrier.grade d.1)
      ((P).rows.E c) (fun d => min
        (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1)
        (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c)) := by
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc hg2
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp c hc hg
  apply hτ.transformsTo
  intro d
  rw [gTop_of_le (show (P).carrier.grade d.1 ≤ (P).carrier.grade c from d.2.2), min_top_right,
    native_full I X T hA hB hC t ht U hU hm j hj hj0 p c hc hg]
  rcases original_or_full I X T hA hB hC t ht d.1 with ⟨e, he⟩ | hdf
  · have hed : GradedLe (I.boundary.cell e) ((P).carrier.cell c) :=
      (original_index I X T hA hB hC t ht e) ▸ (he ▸ d.2)
    have hs : (P).rows.E c d = fields X (O.birth + 2) O.member (GrowthOrderedBase.field I e) :=
      ((P).rows.E_congr rfl he).trans (O.row_original e (O.owner_index ▸ hed))
    rw [hs, owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hτ hr,
      he, native_original, boundaryValue, min_assoc,
      min_eq_right (owner_le_height I X T hA hB hC t ht U hU hm j hj hp hjt
        c hc hg hg2 (I.boundary.grade e) hed.2)]
  · have hgd := d.2.2.trans hg
    have hz : (D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd).1 ≤
        (P).carrier.grade c :=
      (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd)).le.trans d.2.2
    have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
        (place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd) hz) = (P).rows.E c d :=
      (P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj d.1 hdf hgd)
    rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d.1 hdf hgd]
    exact (hr _ hz).symm.trans (congrArg τ he)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthHigherMixedExtension
section _Consolidated_009

/-! # Constructed mixed extension at every installed cutoff

All native owners and availability obligations are checked before duplication.
Literal extension and the independently proved restriction injectivity give
all-cap same-grade mixed lifting on one fixed final carrier. No bountifulness
of the completed carrier or supplied extension is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem native_orderly (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (d : (P).carrier.below (A, j)) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1 =
      extVisibilityReplace (nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1)
        ((P).carrier.grade d.1) ((P).carrier.grade d.1) := by
  rcases original_or_full I X T hA hB hC t ht d.1 with ⟨e, he⟩ | hd
  · have hh : GradedLe (I.boundary.cell e) (A, j) :=
      (original_index I X T hA hB hC t ht e) ▸ (he ▸ d.2)
    have hv := (boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt).orderly ⟨e, hh⟩
    simpa only [he, native_original, boundaryValue, CellScheme.grade, original_index] using hv
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d.1 hd d.2.2]
    have hv := hp.orderly (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2)
    have hi := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2)
    change (D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1 =
      (P).carrier.grade d.1 at hi
    change _ = extVisibilityReplace _
      ((D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1)
      ((D).grade (place I X T hA hB hC t ht U hU hm j hj d.1 hd d.2.2).1) at hv
    rw [hi] at hv
    exact hv

theorem native_le_gradeMax (p : (D).below (U, j) → ExtOrd)
    (d : Cell (P).carrier) (hd : (P).carrier.grade d ≤ j) :
    nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d ≤
      gradeMax I X T hA hB hC t ht U j p ((P).carrier.grade d) := by
  rcases original_or_full I X T hA hB hC t ht d with ⟨e, rfl⟩ | hf
  · have he : (P).carrier.grade (original I X T hA hB hC t ht e) = I.boundary.grade e :=
      congrArg Prod.snd (original_index I X T hA hB hC t ht e)
    rw [he] at hd ⊢
    rw [native_original, boundaryValue, height]
    split_ifs with he1
    · rw [min_top_right]
      have heq : I.boundary.grade e = 1 := le_antisymm he1 (I.boundary.grade_pos e)
      rw [heq]
      apply Finset.sup_le
      intro a _
      exact le_gradeMax I X T hA hB hC t ht U j p 1 _
        (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 _))
    · exact min_le_right _ _
  · rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p d hf hd]
    have hi := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj d hf hd)
    exact le_gradeMax I X T hA hB hC t ht U j p _ _ hi

theorem native_availability (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (c v : (P).carrier.below (A, j))
    (hs : (P).carrier.scope c.1 ⊆ (P).carrier.scope v.1)
    (hg : (P).carrier.grade c.1 = (P).carrier.grade v.1) :
    ∃ w : (P).carrier.below (A, j), (P).carrier.cell w.1 = (P).carrier.cell v.1 ∧
      nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p c.1 ≤
        nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p w.1 := by
  rcases original_or_full I X T hA hB hC t ht v.1 with ⟨e, he⟩ | hv
  · have hev : (P).carrier.cell v.1 = I.boundary.cell e :=
      he ▸ original_index I X T hA hB hC t ht e
    have hem : GradedLe (I.boundary.cell e) (A, j) := hev ▸ v.2
    rcases original_or_full I X T hA hB hC t ht c.1 with ⟨d, hd⟩ | hc
    · have hdc : (P).carrier.cell c.1 = I.boundary.cell d :=
        hd ▸ original_index I X T hA hB hC t ht d
      have hdm : GradedLe (I.boundary.cell d) (A, j) := hdc ▸ c.2
      have hb := boundary_projection I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
      obtain ⟨w, hw, hle⟩ := hb.availability
        ⟨d, hdm⟩ ⟨e, hem⟩
        ((congrArg Prod.fst hdc).symm.le.trans (hs.trans (congrArg Prod.fst hev).le))
        ((congrArg Prod.snd hdc).symm.trans (hg.trans (congrArg Prod.snd hev)))
      refine ⟨⟨original I X T hA hB hC t ht w.1,
        (original_index I X T hA hB hC t ht w.1) ▸ w.2⟩,
        (original_index I X T hA hB hC t ht w.1).trans (hw.trans hev.symm), ?_⟩
      simpa only [hd, native_original, boundaryValue] using hle
    · exact (GrowthOrderedBase.proper I hB hC e (le_antisymm
        (I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan e))
        (hc.symm.le.trans (hs.trans (congrArg Prod.fst hev).le)))).elim
  · obtain ⟨w, hw, hwg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj
      hp ((P).carrier.grade v.1) ((P).carrier.grade_pos v.1) v.2.2 (v.2.2.trans hjt)
    refine ⟨⟨w, hw.le, hwg.le.trans v.2.2⟩, Prod.ext (hw.trans hv.symm) hwg, ?_⟩
    rw [native_full I X T hA hB hC t ht U hU hm j hj hj0 p w hw (hwg.le.trans v.2.2),
      hmax, ← hg]
    exact native_le_gradeMax I X T hA hB hC t ht U hU hm j hj hj0 p c.1 c.2.2

/-- Every locality and availability obligation of the constructed native
section is proved on its actual lower domain. -/
theorem native_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    RespectsSemanticsBelow (P).rows (A, j)
      (fun d => nativeValue I X T hA hB hC t ht U hU hm j hj hj0 p d.1) where
  orderly := native_orderly I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
  locality c := by
    by_cases hc1 : (P).carrier.grade c.1 ≤ 1
    · exact (native_one_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp).locality
        ⟨c.1, c.2.1, hc1⟩
    rcases c with ⟨c, hcut⟩
    change ¬ (P).carrier.grade c ≤ 1 at hc1
    rcases original_or_full I X T hA hB hC t ht c with ⟨d, hd⟩ | hc
    · have hgd : I.boundary.grade d ≤ j :=
        (congrArg Prod.snd (original_index I X T hA hB hC t ht d)).symm.le.trans
          ((congrArg (P).carrier.grade hd).symm.le.trans hcut.2)
      subst c
      exact (original_respects I X T hA hB hC t ht U hU hm j hj hj0 hp hjt d hgd).locality
        ⟨original I X T hA hB hC t ht d, GradedLe.refl _⟩
    · exact higher_locality I X T hA hB hC t ht U hU hm j hj hj0 hp hjt c hc hcut.2 (by omega)
  availability := native_availability I X T hA hB hC t ht U hU hm j hj hj0 hp hjt

theorem lawful (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) (V : Finset ι) :
    RespectsSemanticsBelow Rows (V, j) (value I X T hA hB hC t ht U hU hm j hj hj0 p) :=
  ScopeReplicationSemantics.duplicateBelow_respects (P).carrier B C
    (GrowthReplicatedRows.proper_covered P) (P).rows (J := (V, j)) (K := (A, j))
    (fun d => ⟨(P).carrier.isPlan.subset_of_mem ((P).carrier.scope_mem_plan _),
      (ScopeReplicationCarrier.erase_grade (P).carrier B C d.1).le.trans d.2.2⟩)
    (native_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp hjt)

include hU hm hj hj0 in
theorem lawfulExtension (hjt : j ≤ t + 2) (V : Finset ι) (hUV : U ⊆ V) :
    ExtensionInjectivity.LawfulExtension Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) := by
  intro p hp
  exact ⟨value I X T hA hB hC t ht U hU hm j hj hj0 p,
    lawful I X T hA hB hC t ht U hU hm j hj hj0 hp hjt V,
    literal I X T hA hB hC t ht U hU hm j hj hj0 p hp hjt hUV⟩

include hU hm hj hj0 in
/-- At every installed cutoff on one fixed carrier, choose an extension before any cap or
ambient. Every individual auxiliary occurrence is included in the simultaneous receipts. -/
theorem allCapsExtension (hjt : j ≤ t + 2) (V : Finset ι) (hV : V ∈ R)
    (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V) (hjV : j ≤ V.card) (hUV : U ⊆ V) :
    ExtensionInjectivity.AllCapsExtension Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) := by
  apply ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension I X T hA hB hC t ht U hU hm j hj hj0 hjt V hUV)
  intro r s hr hs hag z
  exact congrFun (eq_of_restriction I X T hA hB hC t ht U V hU hV hm hmV j hj hjV hj0 hjt hUV
    hr hs hag) z

include hU hm hj hj0 in
/-- All-cap mixed lifting on one fixed final carrier, at any installed
positive cutoff. Every target occurrence retains its own cap. -/
theorem cappedLift (hjt : j ≤ t + 2) (V : Finset ι) (hV : V ∈ R)
    (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V) (hjV : j ≤ V.card) (hUV : U ⊆ V) :
    CoatomBoundaryExtension.CappedLift Rows
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) :=
  (allCapsExtension I X T hA hB hC t ht U hU hm j hj hj0 hjt V hV hmV hjV hUV).cappedLift

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GrowthMixedGradeOneLedger
section _Consolidated_010

/-! # The complete same-grade-one ledger on every built growth carrier

Three steps close grade one on the replicated growth carrier.

* **Mixed to mixed** (`cappedLift_to`): for eligible scopes `U ⊆ V`, extend the prescription to the
  full scope (`GrowthMixedGradeOne.lawfulExtension`) and restrict back to `V`; two lawful sections
  below `(V, 1)` agreeing on the `U`-copies agree everywhere, by the same recognition at `V`.
  `ExtensionInjectivity` then gives the capped lift `(U, 1) ≤ (V, 1)`.
* **Original-contained source, mixed target** (`face_to_mixed`): extend the target ambient to the
  full scope, lift the prescription there by KVC's fixed-carrier original-face lift
  (`GrowthReplicatedAllCutoff`, with the explicit strict donor-arity bound on the donor side),
  and restrict the result back to the target; every cap and the literal prescription survive.
* **The ledger** (`ledger`): every grade-one graded pair of the plan on every built carrier —
  original-contained targets by the inherited face lifts, mixed targets by the two steps above.

No row changes, no higher grade, no admission or activation hypothesis beyond KVC's explicit
donor-arity bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthMixedGradeOneLedger

open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract ScopeReplicationCarrier CoatomBoundaryExtension GrowthMixedGradeOne

noncomputable section

theorem le_target {ι : Type*} {U V : Finset ι} (hUV : U ⊆ V) :
    GradedLe ((U, 1) : Finset ι × ℕ) (V, 1) := ⟨hUV, le_rfl⟩

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-! ## Mixed source, mixed target, on any installed layer -/

section Layer

variable {k : ℕ} (P : Layer I X T hA hB hC k)
  (U V : Finset ι) (hU : U ∈ P.carrier.plan) (hV : V ∈ P.carrier.plan)
  (hmU : U = A ∨ Mixed B C U) (hmV : V = A ∨ Mixed B C V) (hUV : U ⊆ V)

local notation "Carrier" => GrowthReplicatedRows.carrier P
local notation "Rows" => GrowthReplicatedRows.rows P

include hU hV hmU in
/-- Extend to the full scope, then restrict to the target: literal on the source. -/
theorem lawfulExtension_to :
    ExtensionInjectivity.LawfulExtension Rows (le_target hUV) := by
  intro p hp
  obtain ⟨r, hr, hres⟩ := lawfulExtension I X T hA hB hC P U hU hmU p hp
  refine ⟨fun d => r (CellScheme.below.mono (le_full I X T hA hB hC P V hV) d),
    hr.mono (le_full I X T hA hB hC P V hV), fun d => ?_⟩
  exact hres d

include hU hV hmU hmV in
/-- Two lawful sections below `(V, 1)` agreeing on the `U`-copies agree everywhere. -/
theorem eq_of_restriction_to {r r' : CellScheme.below Carrier (V, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow Rows (V, 1) r) (hr' : RespectsSemanticsBelow Rows (V, 1) r')
    (hag : ∀ z : CellScheme.below Carrier (U, 1),
      r (CellScheme.below.mono (le_target hUV) z) =
        r' (CellScheme.below.mono (le_target hUV) z))
    (z : CellScheme.below Carrier (V, 1)) : r z = r' z := by
  have haux (w : CellScheme.below Carrier (V, 1))
      (hw : P.carrier.scope (GrowthReplicatedRows.erase P w.1) = A) : r w = r' w :=
    ScopeReplicationRestriction.auxiliary_eq P.carrier B C
      (GrowthReplicatedRows.proper_covered P) P.rows hU hmU (one_le_card hA hmU) hV hmV
      (one_le_card hA hmV) hUV hr hr' hag w hw
  have hg : P.carrier.grade (GrowthReplicatedRows.erase P z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [original_readback_one I X T hA hB hC P V hV hmV hr z d hb,
      original_readback_one I X T hA hB hC P V hV hmV hr' z d hb]
    apply Finset.sup_congr rfl
    intro c _
    apply haux
    rw [erase_ladder]
    exact scope_added I X T hA hB hC P _
  · apply haux
    rw [hb]
    exact scope_added I X T hA hB hC P v

include hU hV hmU hmV in
theorem restrictionInjective_to :
    ExtensionInjectivity.RestrictionInjective Rows (le_target hUV) :=
  fun _ _ hr hr' hag => eq_of_restriction_to I X T hA hB hC P U V hU hV hmU hmV hUV hr hr' hag

include hU hV hmU hmV in
/-- Mixed-to-mixed extension is independent of all subsequently supplied caps and ambients. -/
theorem allCapsExtension_to : ExtensionInjectivity.AllCapsExtension Rows (le_target hUV) :=
  ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension_to I X T hA hB hC P U V hU hV hmU hUV)
    (restrictionInjective_to I X T hA hB hC P U V hU hV hmU hmV hUV)

include hU hV hmU hmV in
/-- **The mixed-to-mixed grade-one capped lift**, on any installed layer, every permitted cap. -/
theorem cappedLift_to : CappedLift Rows (le_target hUV) :=
  (allCapsExtension_to I X T hA hB hC P U V hU hV hmU hmV hUV).cappedLift

end Layer

/-! ## Original-contained source, mixed target, on a built carrier -/

section Fixed

variable (t : ℕ) (ht : t + 2 ≤ A.card)

local notation "Built" => GrowthPaddedIteration.build I X T hA hB hC t ht
local notation "BRows" =>
  GrowthReplicatedRows.rows (GrowthPaddedIteration.build I X T hA hB hC t ht)

theorem mem_plan_of_graded {U : Finset ι} (hU : (U, 1) ∈ Plan.gradedPlan R) :
    U ∈ (GrowthPaddedIteration.build I X T hA hB hC t ht).carrier.plan := by
  rw [GrowthPaddedIteration.build_plan]
  exact (Plan.mem_gradedPlan.mp hU).1

/-- Lift an original-contained prescription against a mixed target: extend the target ambient to
the full scope, lift there by the fixed-carrier original-face lift, restrict back. -/
theorem face_to_mixed_of_full {S V : Finset ι} (hV : (V, 1) ∈ Plan.gradedPlan R)
    (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V)
    (hfull : CappedLift BRows (show GradedLe (S, 1) (A, 1) from
      ⟨hSV.trans ((GrowthPaddedIteration.build I X T hA hB hC t ht).carrier.isPlan.subset_of_mem
        (mem_plan_of_graded I X T hA hB hC t ht hV)), le_rfl⟩)) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  have hVp := mem_plan_of_graded I X T hA hB hC t ht hV
  obtain ⟨qf, hqf, hqres⟩ := lawfulExtension I X T hA hB hC Built V hVp hmV q hq
  obtain ⟨rf, hrf, hrcap, hrres⟩ := hfull p qf γ hp hqf hγ (fun d => by
    change min (qf (CellScheme.below.mono (le_full I X T hA hB hC Built V hVp)
      (CellScheme.below.mono (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) d))) γ = _
    rw [hqres]
    exact hag d)
  refine ⟨fun d => rf (CellScheme.below.mono (le_full I X T hA hB hC Built V hVp) d),
    hrf.mono (le_full I X T hA hB hC Built V hVp), fun d => ?_, fun d => hrres d⟩
  rw [hrcap, hqres]

/-- Private-face source (inside `C`), mixed target. -/
theorem private_to_mixed {S V : Finset ι} (hS : (S, 1) ∈ Plan.gradedPlan R)
    (hSC : S ⊆ C) (hV : (V, 1) ∈ Plan.gradedPlan R) (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) :=
  face_to_mixed_of_full I X T hA hB hC t ht hV hmV hSV
    (GrowthReplicatedAllCutoff.private_subface I X T hA hB hC t ht hS hSC le_rfl (by omega))

/-- Donor-face source (inside `B`), mixed target; the strict donor-arity bound stays explicit. -/
theorem donor_to_mixed (hsmall : n + 1 < X.req.N) {S V : Finset ι}
    (hS : (S, 1) ∈ Plan.gradedPlan R) (hSB : S ⊆ B) (hV : (V, 1) ∈ Plan.gradedPlan R)
    (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) :=
  face_to_mixed_of_full I X T hA hB hC t ht hV hmV hSV
    (GrowthReplicatedAllCutoff.donor_subface I X T hA hB hC t ht hsmall hS hSB le_rfl (by omega))

/-! ## The ledger -/

/-- **The complete same-grade-one ledger** on every built carrier: every grade-one graded pair
of the plan has the capped lift at every permitted cap. -/
theorem ledger (hsmall : n + 1 < X.req.N) {U V : Finset ι}
    (hU : (U, 1) ∈ Plan.gradedPlan R) (hV : (V, 1) ∈ Plan.gradedPlan R) (hUV : U ⊆ V) :
    CappedLift BRows (show GradedLe (U, 1) (V, 1) from ⟨hUV, le_rfl⟩) := by
  by_cases hside : V ⊆ B ∨ V ⊆ C
  · exact GrowthReplicatedRows.inherited_lift t ht hU hV ⟨hUV, le_rfl⟩ hside
  have hmV : V = A ∨ Mixed B C V :=
    Or.inr ⟨fun h => hside (Or.inl h), fun h => hside (Or.inr h)⟩
  by_cases hUB : U ⊆ B
  · exact donor_to_mixed I X T hA hB hC t ht hsmall hU hUB hV hmV hUV
  by_cases hUC : U ⊆ C
  · exact private_to_mixed I X T hA hB hC t ht hU hUC hV hmV hUV
  exact cappedLift_to I X T hA hB hC Built U V (mem_plan_of_graded I X T hA hB hC t ht hU)
    (mem_plan_of_graded I X T hA hB hC t ht hV) (Or.inr ⟨hUB, hUC⟩) hmV hUV

end Fixed

end
end VaughtConjecture.Knight.GrowthMixedGradeOneLedger

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.GrowthReplicatedBountiful
section _Consolidated_011

/-! # Bountifulness of the fixed full-height replicated growth carrier

The ledger uses the constructed mixed extension, restriction injectivity,
KVC's fixed-carrier original-face lifts, and the literal inherited faces.
Every target ambient is arbitrary and every actual auxiliary keeps its own cap.
Same-grade pairs exhaust the plan; the existing grade-change reduction supplies
all graded pairs. No bountifulness of an unfinished carrier is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedBountiful
open AmalgamationPlan Transform Value ExtOrd Growth CoatomBoundaryExtension
open GrowthHigherMixed
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

section Cutoff
variable (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "Rows" => rows I X T hA hB hC t ht

/-- Extend the actual mixed-target ambient, use the constructed original-face
lift at full scope, and restrict back. This includes source grade changes. -/
theorem original_to_mixed (hsmall : n + 1 < X.req.N)
    {S V : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hV : V ∈ R) (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
    (hv : j ≤ V.card) (hjt : j ≤ t + 2)
    (h : GradedLe (S, i) (V, j)) (hs : S ⊆ B ∨ S ⊆ C) :
    CappedLift Rows h := by
  have hVA : V ⊆ A := I.isPlan.subset_of_mem hV
  have hj0 : 1 ≤ j := (Plan.mem_gradedPlan.mp hS).2.1.trans_le h.2
  have hfull : CappedLift Rows
      (show GradedLe (S, i) (A, j) from ⟨h.1.trans hVA, h.2⟩) := by
    rcases hs with hb | hc
    · exact GrowthReplicatedAllCutoff.donor_subface I X T hA hB hC t ht
        hsmall hS hb h.2 hjt
    · exact GrowthReplicatedAllCutoff.private_subface I X T hA hB hC t ht
        hS hc h.2 hjt
  intro p q γ hp hq hγ hag
  let hvA : GradedLe (V, j) (A, j) := ⟨hVA, le_rfl⟩
  obtain ⟨q', hq', hqeq⟩ := lawfulExtension I X T hA hB hC t ht
    V hV hmV j hv hj0 hjt A hVA q hq
  obtain ⟨r, hr, hcap, hread⟩ := hfull p q' γ hp hq' hγ (fun d =>
    (congrArg (fun z => min z γ) (hqeq (CellScheme.below.mono h d))).trans (hag d))
  refine ⟨fun d => r (CellScheme.below.mono hvA d), hr.mono hvA, ?_, fun d => hread d⟩
  intro d
  exact (hcap (CellScheme.below.mono hvA d)).trans (congrArg (fun z => min z γ) (hqeq d))

/-- Every same-grade pair at an installed cutoff on one fixed carrier.
The strict arity hypothesis is used only for the donor-original direction. -/
theorem same_grade (hsmall : n + 1 < X.req.N) (S V : Finset ι) (j : ℕ)
    (hS : (S, j) ∈ Plan.gradedPlan R) (hV : (V, j) ∈ Plan.gradedPlan R)
    (hjt : j ≤ t + 2) (hSV : S ⊆ V) :
    CappedLift Rows (show GradedLe (S, j) (V, j) from ⟨hSV, le_rfl⟩) := by
  by_cases htarget : V ⊆ B ∨ V ⊆ C
  · exact GrowthReplicatedRows.inherited_lift t ht hS hV _ htarget
  have hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V := Or.inr
    ⟨fun hb => htarget (Or.inl hb), fun hc => htarget (Or.inr hc)⟩
  by_cases hs : S ⊆ B ∨ S ⊆ C
  · exact original_to_mixed I X T hA hB hC t ht hsmall hS
      (Plan.mem_gradedPlan.mp hV).1 hmV (Plan.mem_gradedPlan.mp hV).2.2 hjt ⟨hSV, le_rfl⟩ hs
  · exact cappedLift I X T hA hB hC t ht S (Plan.mem_gradedPlan.mp hS).1
      (Or.inr ⟨fun hb => hs (Or.inl hb), fun hc => hs (Or.inr hc)⟩)
      j (Plan.mem_gradedPlan.mp hS).2.2 (Plan.mem_gradedPlan.mp hS).2.1 hjt
      V (Plan.mem_gradedPlan.mp hV).1 hmV (Plan.mem_gradedPlan.mp hV).2.2 hSV

end Cutoff

/-- The unchanged replicated growth rows are bountiful at full height.
Literal top, bottom caps, arbitrary lawful local ambients and all individual
auxiliary caps are included in the repository's `IsBountiful` conclusion. -/
theorem bountiful (hsmall : n + 1 < X.req.N) :
    (rows I X T hA hB hC (A.card - 2) (by omega)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_same_grade
  intro S V j hS hV hSV
  have hp : (carrier I X T hA hB hC (A.card - 2) (by omega)).plan = R :=
    GrowthPaddedIteration.build_plan I X T hA hB hC (A.card - 2) (by omega)
  have hS' : (S, j) ∈ Plan.gradedPlan R := by rwa [hp] at hS
  have hV' : (V, j) ∈ Plan.gradedPlan R := by rwa [hp] at hV
  have hj := (Plan.mem_gradedPlan.mp hV').2.2
  have hc := Finset.card_le_card (I.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hV').1)
  exact same_grade I X T hA hB hC (A.card - 2) (by omega) hsmall
    S V j hS' hV' (by omega) hSV

end
end VaughtConjecture.Knight.GrowthReplicatedBountiful

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.GrowthReplicatedOccurrences
section _Consolidated_012

/-! # Replicated growth occurrences and their capped readings

Common occurrence maps, grade bounds and projection identities, before either
positive-cap correctness or the top-cap readback specialization. Names and
proofs remain in the historical namespace for compatibility.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthReplicatedReadback

open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources GrowthHigherMixed
open GrowthPaddedContract GrowthPaddedIteration

noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)

local notation "P" => GrowthHigherMixed.tower I X T hA hB hC t ht
local notation "D" => GrowthHigherMixed.carrier I X T hA hB hC t ht
local notation "Rows" => GrowthHigherMixed.rows I X T hA hB hC t ht

/-! ## Original occurrences inside the observed section -/

/-- The boundary index of a placed private cell. -/
theorem private_cell (d : Cell I.right.scheme) :
    I.boundary.cell (I.rightFace.map d) =
      ((I.right.scheme.scope d).image I.placeRight, I.right.scheme.grade d) :=
  I.rightFace.index d

/-- The boundary index of a placed donor cell. -/
theorem donor_cell (d : Cell I.left.scheme) :
    I.boundary.cell (I.leftFace.map d) =
      ((I.left.scheme.scope d).image I.placeLeft, I.left.scheme.grade d) :=
  I.leftFace.index d

theorem private_scope_le (d : Cell I.right.scheme) :
    (I.right.scheme.scope d).image I.placeRight ⊆ C := by
  exact (Finset.image_subset_image (Finset.subset_univ _)).trans (Finset.subset_of_eq I.imageRight)

theorem donor_scope_le (d : Cell I.left.scheme) :
    (I.left.scheme.scope d).image I.placeLeft ⊆ B := by
  exact (Finset.image_subset_image (Finset.subset_univ _)).trans (Finset.subset_of_eq I.imageLeft)

variable (U : Finset ι) (j : ℕ)

/-- An original boundary cell as an occurrence of the observed section: the inherited cell
of the replicated carrier, not a copy. -/
def originalAt (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (U, j)) :
    CellScheme.below (carrier I X T hA hB hC t ht) (U, j) :=
  ScopeReplicationCarrier.oldBelow (P).carrier B C (U, j)
    ⟨original I X T hA hB hC t ht d, by rw [original_index]; exact hd⟩

theorem erase_originalAt (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (U, j)) :
    erase I X T hA hB hC t ht (originalAt I X T hA hB hC t ht U j d hd).1 =
      original I X T hA hB hC t ht d :=
  ScopeReplicationCarrier.erase_old (P).carrier B C _

variable (hBU : B ⊆ U) (hCU : C ⊆ U)

/-- The occurrence of a private original of grade at most `j`. -/
def privateAt (d : Cell I.right.scheme) (hd : I.right.scheme.grade d ≤ j) :
    CellScheme.below (carrier I X T hA hB hC t ht) (U, j) :=
  originalAt I X T hA hB hC t ht U j (I.rightFace.map d)
    (by rw [private_cell]; exact ⟨(private_scope_le I d).trans hCU, hd⟩)

/-- The occurrence of a donor original of grade at most `j`. -/
def donorAt (d : Cell I.left.scheme) (hd : I.left.scheme.grade d ≤ j) :
    CellScheme.below (carrier I X T hA hB hC t ht) (U, j) :=
  originalAt I X T hA hB hC t ht U j (I.leftFace.map d)
    (by rw [donor_cell]; exact ⟨(donor_scope_le I d).trans hBU, hd⟩)

/-! ## Readback through the whole-boundary projection -/

variable (hU : U ∈ R) (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hj : j ≤ U.card) (hj0 : 1 ≤ j) (hjt : j ≤ t + 2)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

include hjt in
/-- A private original reads its complete field capped at the height of its own grade. -/
theorem private_readback (hp : RespectsSemanticsBelow Rows (U, j) p)
    (d : Cell I.right.scheme) (hd : I.right.scheme.grade d ≤ j) :
    p (privateAt I X T hA hB hC t ht U j hCU d hd) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p
        (GrowthOrderedBase.field I (I.rightFace.map d)))
        (height I X T hA hB hC t ht U j p (I.right.scheme.grade d)) := by
  have h := projection_readback I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
    (privateAt I X T hA hB hC t ht U j hCU d hd) (I.rightFace.map d)
    (erase_originalAt I X T hA hB hC t ht U j _ _)
  rwa [show I.boundary.grade (I.rightFace.map d) = I.right.scheme.grade d from
    congrArg Prod.snd (private_cell I d)] at h

include hjt in
/-- A donor original reads its complete field capped at the height of its own grade. -/
theorem donor_readback_height (hp : RespectsSemanticsBelow Rows (U, j) p)
    (d : Cell I.left.scheme) (hd : I.left.scheme.grade d ≤ j) :
    p (donorAt I X T hA hB hC t ht U j hBU d hd) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p
        (GrowthOrderedBase.field I (I.leftFace.map d)))
        (height I X T hA hB hC t ht U j p (I.left.scheme.grade d)) := by
  have h := projection_readback I X T hA hB hC t ht U hU hm j hj hj0 hp hjt
    (donorAt I X T hA hB hC t ht U j hBU d hd) (I.leftFace.map d)
    (erase_originalAt I X T hA hB hC t ht U j _ _)
  rwa [show I.boundary.grade (I.leftFace.map d) = I.left.scheme.grade d from
    congrArg Prod.snd (donor_cell I d)] at h

variable (hN : X.req.N ≤ j)

include hN in
/-- The private cap's grade is the activation grade, so its occurrence is observed. -/
theorem cap_grade_le : I.right.scheme.grade X.req.C ≤ j := X.grade_C.trans_le hN

/-- Every donor cell has grade at most the activation grade. -/
theorem donor_grade_le (d : Cell I.left.scheme) : I.left.scheme.grade d ≤ X.req.N :=
  (X.below_top d).2.trans X.top_le_N

/-- The grade bound of a private cell below the cap. -/
theorem grade_le_of_below_cap (d : I.right.scheme.below (I.right.scheme.cell X.req.C)) :
    I.right.scheme.grade d.1 ≤ X.req.N :=
  d.2.2.trans_eq X.grade_C

include I X T hA hB hC t ht in
theorem A_mem : A ∈ R := by
  have h := GrowthMixedGradeOne.A_mem_plan I X T hA hB hC (P)
  rwa [GrowthPaddedIteration.build_plan] at h

include hC in
/-- The activation grade is the actual cap's grade, bounded by the private arity. -/
theorem threshold_le_card : X.req.N ≤ A.card := by
  have hg := I.right.scheme.grade_le_card_scope X.req.C
  rw [X.grade_C] at hg
  have h1 := Finset.card_le_card (Finset.subset_univ (I.right.scheme.scope X.req.C))
  have h2 : (Finset.univ : Finset (Fin J)).card = C.card := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
  have h3 := Finset.card_le_card (Finset.ssubset_iff_subset_ne.mp hC).1
  omega

/-- The installed private occurrence map is the inherited original occurrence. -/
theorem privateFace_map (d : Cell I.right.scheme) (hd : I.right.scheme.grade d ≤ A.card) :
    (GrowthReplicatedRows.privateFace I X T hA hB hC t ht).map d =
      (privateAt I X T hA hB hC t ht A A.card (Finset.ssubset_iff_subset_ne.mp hC).1 d hd).1 := by
  exact congrArg (ScopeReplicationCarrier.old (P).carrier B C)
    (GrowthPaddedInstallation.face_map I X T hA hB hC I.rightFace hC.not_ge t ht d)

/-- The installed donor occurrence map is the inherited original occurrence. -/
theorem donorFace_map (d : Cell I.left.scheme) (hd : I.left.scheme.grade d ≤ A.card) :
    (GrowthReplicatedRows.donorFace I X T hA hB hC t ht).map d =
      (donorAt I X T hA hB hC t ht A A.card (Finset.ssubset_iff_subset_ne.mp hB).1 d hd).1 := by
  exact congrArg (ScopeReplicationCarrier.old (P).carrier B C)
    (GrowthPaddedInstallation.face_map I X T hA hB hC I.leftFace hB.not_ge t ht d)

end
end VaughtConjecture.Knight.GrowthReplicatedReadback

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.GrowthCappedReadback
section _Consolidated_013

/-! # Physical correctness with a positive, possibly proper private cap

Recognition at the activation grade gives a capped admitted state. It need
not be the uncapped vector. Every original agrees with that state below the
grade maximum, which dominates the actual private cap. Correctness depends
only on these cap readings, so it transfers back to the actual originals.
No top-cap or supplied-admission hypothesis is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherMixed
noncomputable section

namespace Requests
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  (r : Requests DA DQ)

/-- Correctness depends only on the donor cap readings, active references and
the marker when a high request is present. Internal source choices need not agree. -/
theorem correct_of_observed_readings
    {s s' : DA.below (DA.cell r.C) → ExtOrd} {v v' : Cell DQ → ExtOrd}
    (hobs : ∀ d, d ∈ r.Z ∨ d ∈ r.F ∨ d ∈ r.T →
      min (v d) (s r.capCell) = min (v' d) (s' r.capCell))
    (href : ∀ d ∈ r.F, r.tOf s d = r.tOf s' d)
    (hmark : r.T.Nonempty → r.dOf s = r.dOf s')
    (h : r.Correct s v) : r.Correct s' v' := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    exact (hobs d (Or.inl hd)).symm.trans (h.1 d hd)
  · intro d hd
    exact (hobs d (Or.inr (Or.inl hd))).symm.trans
      ((h.2.1 d hd).trans (href d hd))
  · intro d hd
    calc
      r.dOf s' = r.dOf s := (hmark ⟨d, hd⟩).symm
      _ ≤ min (v d) (s r.capCell) := h.2.2 d hd
      _ = min (v' d) (s' r.capCell) := hobs d (Or.inr (Or.inr hd))

/-- Correctness reads only the private and donor vectors below its own
visible cap. Agreement is required on the actual cap domain, not future cells. -/
theorem correct_of_cap_agreement
    {s s' : DA.below (DA.cell r.C) → ExtOrd} {v v' : Cell DQ → ExtOrd}
    (hoff : ∀ f ∈ r.F, r.off f ≤ r.N)
    (hvis : SelfVis r.N (s' r.capCell)) (hc : s r.capCell = s' r.capCell)
    (hs : ∀ d, min (s d) (s' r.capCell) = min (s' d) (s' r.capCell))
    (hv : ∀ d, min (v d) (s' r.capCell) = min (v' d) (s' r.capCell))
    (h : r.Correct s v) : r.Correct s' v' := by
  have href (f) (hf : f ∈ r.F) : r.tOf s f = r.tOf s' f := by
    unfold tOf
    rw [hc, ← evr_min_of_selfVis hvis le_rfl (hoff f hf), hs,
      evr_min_of_selfVis hvis le_rfl (hoff f hf)]
  have hmark : r.dOf s = r.dOf s' := by
    unfold dOf
    rw [hc, ← evr_min_of_selfVis hvis le_rfl r.R_lt_N.le, hs,
      evr_min_of_selfVis hvis le_rfl r.R_lt_N.le]
  exact r.correct_of_observed_readings (fun d _ => by rw [hc]; exact hv d)
    href (fun _ => hmark) h

/-- Calibration of an exact request is a reference value strictly below
the private cap. Zero requests instead use positivity of that cap. -/
theorem Correct.read_exact
    {s : DA.below (DA.cell r.C) → ExtOrd} {v : Cell DQ → ExtOrd}
    (h : r.Correct s v) (hpos : s r.capCell ≠ ⊥) {d : Cell DQ} {a : ExtOrd}
    (hcal : (d ∈ r.Z ∧ a = ⊥) ∨
      (d ∈ r.F ∧ r.tOf s d = a ∧ a < s r.capCell)) : v d = a := by
  rcases hcal with ⟨hd, rfl⟩ | ⟨hd, he, hl⟩
  · exact eq_of_min_eq_of_lt' (h.1 d hd) (bot_lt_iff_ne_bot.mpr hpos)
  · exact eq_of_min_eq_of_lt' ((h.2.1 d hd).trans he) hl

/-- A calibrated high marker gives a strict lower bound, independently of
any singleton exact-read receipt. -/
theorem Correct.read_high
    {s : DA.below (DA.cell r.C) → ExtOrd} {v : Cell DQ → ExtOrd}
    (h : r.Correct s v) {d : Cell DQ} (hd : d ∈ r.T) {a : ExtOrd}
    (ha : a < r.dOf s) : a < v d :=
  ha.trans_le ((h.2.2 d hd).trans (min_le_left _ _))

end Requests

namespace GrowthCappedReadback
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
  (U : Finset ι) (j : ℕ) (hBU : B ⊆ U) (hCU : C ⊆ U)
  (hU : U ∈ R) (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hj : j ≤ U.card) (hj0 : 1 ≤ j) (hjt : j ≤ t + 2)
  (hsmall : n + 1 < X.req.N) (hN : X.req.N ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

open GrowthReplicatedReadback
local notation "Rows" => rows I X T hA hB hC t ht
local notation "H" => gradeMax I X T hA hB hC t ht U j p X.req.N

include hU hm hj hjt hsmall hN in
/-- Lower original heights dominate the activation-grade maximum. -/
theorem maximum_le_height (hp : RespectsSemanticsBelow Rows (U, j) p)
    (k : ℕ) (hk : k ≤ X.req.N) :
    H ≤ height I X T hA hB hC t ht U j p k := by
  have he : height I X T hA hB hC t ht U j p X.req.N = H := by
    simp only [height, ite_eq_right (by omega : ¬ X.req.N ≤ 1), ite_eq_left hN]
  rw [← he]
  exact height_antitone I X T hA hB hC t ht U hU hm j hj hp hjt hk

include hU hm hj hj0 hjt hsmall in
theorem cap_le_maximum (hp : RespectsSemanticsBelow Rows (U, j) p) :
    p (privateAt I X T hA hB hC t ht U j hCU X.req.C (cap_grade_le I X j hN)) ≤ H := by
  rw [private_readback I X T hA hB hC t ht U j hCU hU hm hj hj0 hjt hp,
    X.grade_C, height, ite_eq_right (by omega : ¬ X.req.N ≤ 1), ite_eq_left hN]
  exact min_le_right _ _

section State
variable {S : State I.right.scheme I.left.scheme} (hS : Admitted X X.req.N S)
  (hprof : ∀ f, S.profile f = min
    (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p f)
    (gradeMax I X T hA hB hC t ht U j p X.req.N))

include hjt hsmall hS hprof in
theorem private_capped (hp : RespectsSemanticsBelow Rows (U, j) p)
    (d : Cell I.right.scheme) (hd : I.right.scheme.grade d ≤ X.req.N) :
    S.privateValues d =
      min (p (privateAt I X T hA hB hC t ht U j hCU d (hd.trans hN))) H := by
  rw [private_readback I X T hA hB hC t ht U j hCU hU hm hj hj0 hjt hp,
    min_assoc, min_eq_right (maximum_le_height I X T hA hB hC t ht U j hU hm hj hjt
      hsmall hN hp _ hd)]
  exact (GrowthOrderedBase.field_private I X T hS d).symm.trans (hprof _)

include hjt hsmall hprof in
theorem donor_capped (hp : RespectsSemanticsBelow Rows (U, j) p)
    (d : Cell I.left.scheme) :
    S.donorValues d =
      min (p (donorAt I X T hA hB hC t ht U j hBU d
        ((donor_grade_le I X d).trans hN))) H := by
  rw [donor_readback_height I X T hA hB hC t ht U j hBU hU hm hj hj0 hjt hp,
    min_assoc, min_eq_right (maximum_le_height I X T hA hB hC t ht U j hU hm hj hjt
      hsmall hN hp _ (donor_grade_le I X d))]
  exact (GrowthOrderedBase.field_donor I S d).symm.trans (hprof _)

end State

include hU hm hj hj0 hjt hsmall in
/-- The actual private and donor readings satisfy correctness whenever the
private cap is positive and its bottom class is the template class. -/
theorem physical_correct (hp : RespectsSemanticsBelow Rows (U, j) p)
    (hcap : p (privateAt I X T hA hB hC t ht U j hCU X.req.C
      (cap_grade_le I X j hN)) ≠ ⊥)
    (hclass : ∀ d : I.right.scheme.below (I.right.scheme.cell X.req.C),
      p (privateAt I X T hA hB hC t ht U j hCU d.1
        ((grade_le_of_below_cap I X d).trans hN)) = ⊥ ↔ d ∈ X.ZA) :
    X.req.Correct
      (fun d => p (privateAt I X T hA hB hC t ht U j hCU d.1
        ((grade_le_of_below_cap I X d).trans hN)))
      (fun d => p (donorAt I X T hA hB hC t ht U j hBU d
        ((donor_grade_le I X d).trans hN))) := by
  obtain ⟨S, hS, he⟩ := exists_admitted_at I X T hA hB hC t ht U hU hm j hj hj0 hp
    X.req.N (by omega) hN (hN.trans hjt)
  have hbound := cap_le_maximum I X T hA hB hC t ht U j hCU hU hm hj hj0 hjt hsmall hN hp
  have hpos : H ≠ ⊥ := fun hz => hcap (le_bot_iff.mp (hbound.trans_eq hz))
  have hpriv := private_capped I X T hA hB hC t ht U j hCU hU hm hj hj0 hjt
    hsmall hN hS he hp
  have hdon := donor_capped I X T hA hB hC t ht U j hBU hU hm hj hj0 hjt
    hsmall hN he hp
  have hc : S.privateValues X.req.C =
      p (privateAt I X T hA hB hC t ht U j hCU X.req.C (cap_grade_le I X j hN)) := by
    rw [hpriv _ X.grade_C.le, min_eq_left hbound]
  have hin : InClass X.ZA S.privateValues := by
    intro d
    rw [hpriv d.1 (grade_le_of_below_cap I X d)]
    constructor
    · intro h
      exact (hclass d).mp (eq_of_min_eq_of_lt' h (bot_lt_iff_ne_bot.mpr hpos))
    · intro h
      rw [(hclass d).mpr h, min_eq_left bot_le]
  have hvis : SelfVis X.req.N
      (p (privateAt I X T hA hB hC t ht U j hCU X.req.C (cap_grade_le I X j hN))) := by
    rw [← hc]
    have ho := (hS.private_lawful.orderly (Growth.capAt X le_rfl X.req.capCell)).symm
    change SelfVis (I.right.scheme.grade X.req.C) (S.privateValues X.req.C) at ho
    rwa [X.grade_C] at ho
  apply X.req.correct_of_cap_agreement X.off_lt hvis hc _ _ (hS.correct le_rfl hin)
  · intro d
    change min (S.privateValues d.1)
      (p (privateAt I X T hA hB hC t ht U j hCU X.req.C (cap_grade_le I X j hN))) = _
    rw [hpriv d.1 (grade_le_of_below_cap I X d), min_assoc, min_eq_right hbound]
    rfl
  · intro d
    change min (S.donorValues d)
      (p (privateAt I X T hA hB hC t ht U j hCU X.req.C (cap_grade_le I X j hN))) = _
    rw [hdon d, min_assoc, min_eq_right hbound]
    rfl

section Full
variable {v : Cell (carrier I X T hA hB hC t ht) → ExtOrd}

include hsmall in
/-- Correctness on the full physical carrier with any positive retained
private cap. The cap may be proper in an independently lawful stable labelling. -/
theorem full_correct (hfull : A.card ≤ t + 2)
    (hv : RespectsSemantics (rows I X T hA hB hC t ht) v)
    (lab : Cell I.right.scheme → ExtOrd) (hclass : InClass X.ZA lab)
    (hcap : lab X.req.C ≠ ⊥)
    (hpriv : ∀ d, v ((GrowthReplicatedRows.privateFace I X T hA hB hC t ht).map d) = lab d) :
    X.req.Correct (X.req.sec lab)
      (fun d => v ((GrowthReplicatedRows.donorFace I X T hA hB hC t ht).map d)) := by
  have hN := threshold_le_card I X hC
  have hprivate (d : Cell I.right.scheme) (hd : I.right.scheme.grade d ≤ A.card) :
      v (privateAt I X T hA hB hC t ht A A.card hC.subset d hd).1 = lab d := by
    rw [← privateFace_map I X T hA hB hC t ht d hd]
    exact hpriv d
  have h := physical_correct I X T hA hB hC t ht A A.card hB.subset hC.subset
    (A_mem I X T hA hB hC t ht) (Or.inl rfl) le_rfl (by omega) hfull hsmall hN
    (hv.toBelow (A, A.card)) (by rw [hprivate]; exact hcap)
    (fun d => by rw [hprivate]; exact hclass d)
  have hps : (fun d : I.right.scheme.below (I.right.scheme.cell X.req.C) =>
      v (privateAt I X T hA hB hC t ht A A.card hC.subset d.1
        ((grade_le_of_below_cap I X d).trans hN)).1) = X.req.sec lab :=
    funext fun d => hprivate d.1 _
  have hds : (fun d : Cell I.left.scheme =>
      v (donorAt I X T hA hB hC t ht A A.card hB.subset d
        ((donor_grade_le I X d).trans hN)).1) =
      fun d => v ((GrowthReplicatedRows.donorFace I X T hA hB hC t ht).map d) :=
    funext fun d => congrArg v (donorFace_map I X T hA hB hC t ht d _).symm
  rw [hps, hds] at h
  exact h

end Full
end GrowthCappedReadback
end
end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LowOnlyOrderedLadder
section _Consolidated_014

/-! # Original-boundary premises for the LOW ladder are derived

The input is an actual ordered union of two legal cofaces, together with the
literal common-root occurrence correspondence used by the LOW family. Zero
padding is used only to prove inherited-boundary lawfulness; it does not change
the installed ladder rows or discard future fields from its catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd AmalgamationPlan CappedDonor
open LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

def field (d : Cell I.boundary) : Field I.left I.right :=
  match (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d with
  | .inl c => .inl c
  | .inr c => .inr (.inl c.1)

theorem field_read (S : State I.left I.right) (d : Cell I.boundary) :
    S.profile (field I d) = I.paste S.u S.v d := by
  unfold field WholeDonorBoundary.Input.paste OrderedFaceBoundarySemantics.paste
  change S.profile (match (OrderedFaceBoundary.enumeration
      I.leftScheme I.rightScheme I.shared).symm d with
    | .inl c => .inl c
    | .inr c => .inr (.inl c.1)) = ProfileFaceUnion.paste I.shared.g S.u S.v
      ((OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d)
  cases (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d <;> rfl

include hroot in
theorem shared {S : State I.left I.right} (hs : F.root.Shared S.u S.v)
    (i : Cell I.common.scheme) : S.u (I.shared.f i) = S.v (I.shared.g i) := by
  obtain ⟨a, ha, hb⟩ := hroot i
  exact ha ▸ hb ▸ hs a

include hroot in
theorem field_private {S : State I.left I.right} (hs : F.Admissible 1 S)
    (d : Cell I.right.scheme) : S.profile (field I (I.rightFace.map d)) = S.v d := by
  rw [field_read]
  exact I.paste_right S.u S.v (shared I F hroot hs.shared) d

/-- The boundary has no ambient-full owner; no global bound on retained grades
is imposed. -/
theorem proper (hB : B ⊂ A) (hC : C ⊂ A) (d : Cell I.boundary) : I.boundary.scope d ≠ A := by
  rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
      I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · have hs := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d)
    change I.boundary.scope (I.leftFace.map d) ≠ A
    rw [show I.boundary.scope (I.leftFace.map d) = I.leftScheme.scope d from
      congrArg Prod.fst (I.leftFace.index d)]
    exact fun he => hB.not_ge (he ▸ hs)
  · have hs := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d)
    change I.boundary.scope (I.rightFace.map d) ≠ A
    rw [show I.boundary.scope (I.rightFace.map d) = I.rightScheme.scope d from
      congrArg Prod.fst (I.rightFace.index d)]
    exact fun he => hC.not_ge (he ▸ hs)

include hroot in
/-- Every admitted grade-one vector is lawful on the actual inherited boundary.
The proof uses its two original lawful restrictions and literal root equations. -/
theorem boundary_lawful (S : State I.left I.right) (hs : F.Admissible 1 S) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => S.profile (field I d.1)) := by
  have hn : 1 ≤ n := (Nat.succ_le_of_lt F.gap.K_pos).trans F.gap.K_le
  let u := CellScheme.zeroAbove (S.lowerP 1)
  let v := CellScheme.zeroAbove (S.lowerC 1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ min 1 n
    · have he : I.right.scheme.grade (I.shared.g i) ≤ min 1 n := hg ▸ hd
      rw [show u (I.shared.f i) = S.u (I.shared.f i) from
        CellScheme.zeroAbove_low (S.lowerP 1) ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.v (I.shared.g i) from
        CellScheme.zeroAbove_low (S.lowerC 1) ⟨_, Finset.subset_univ _, he⟩]
      exact shared I F hroot hs.shared i
    · have he : ¬ I.right.scheme.grade (I.shared.g i) ≤ min 1 n := hg ▸ hd
      exact (CellScheme.zeroAbove_high (S.lowerP 1) hd).trans
        (CellScheme.zeroAbove_high (S.lowerC 1) he).symm
  have hl := (I.paste_respects hs.lawfulP.zeroAbove hs.lawfulC.zeroAbove hshared).toBelow (A, 1)
  have he : (fun d : I.boundary.below (A, 1) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ min 1 n := by
        have hi := d.2.2
        change I.boundary.grade d.1 ≤ 1 at hi
        rw [← hc] at hi
        change I.boundary.grade (I.leftFace.map c) ≤ 1 at hi
        have hgrade := congrArg Prod.snd (I.leftFace.index c)
        change I.boundary.grade (I.leftFace.map c) = I.left.scheme.grade c at hgrade
        rw [hgrade] at hi
        simpa only [min_eq_left hn] using hi
      rw [← hc]
      change I.paste S.u S.v (I.leftFace.map c) = I.paste u v (I.leftFace.map c)
      exact (I.paste_left S.u S.v c).trans
        ((CellScheme.zeroAbove_low (S.lowerP 1) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ min 1 n := by
        have hi := d.2.2
        change I.boundary.grade d.1 ≤ 1 at hi
        rw [← hc] at hi
        change I.boundary.grade (I.rightFace.map c) ≤ 1 at hi
        have hgrade := congrArg Prod.snd (I.rightFace.index c)
        change I.boundary.grade (I.rightFace.map c) = I.right.scheme.grade c at hgrade
        rw [hgrade] at hi
        simpa only [min_eq_left hn] using hi
      rw [← hc]
      change I.paste S.u S.v (I.rightFace.map c) = I.paste u v (I.rightFace.map c)
      exact (I.paste_right S.u S.v (shared I F hroot hs.shared) c).trans
        ((CellScheme.zeroAbove_low (S.lowerC 1) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

def privateIncl (d : I.right.scheme.below (effC n 1)) : I.boundary.below (A, 1) :=
  ⟨I.rightFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), by
      have hg := congrArg Prod.snd (I.rightFace.index d.1)
      change I.boundary.grade (I.rightFace.map d.1) = I.right.scheme.grade d.1 at hg
      exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

include hroot in
/-- Consistency is constructed on these same rows, independently of lifting. -/
theorem consistent (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)).IsConsistent := by
  apply RelativeLadderLayer.consistent _ _ _ _ _ _ I.consistent
  intro a
  obtain ⟨S, hs, he⟩ := a.property.2
  have hvalues : (fun d : I.boundary.below (A, 1) => F.fields 1 a (field I d.1)) =
      (fun d => S.profile (field I d.1)) := funext (fun d => (congrFun he _).symm)
  exact hvalues ▸ boundary_lawful I F hroot S hs

theorem coded (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)).IsCoded :=
  RelativeLadderLayer.coded _ _ _ _ _ _ I.coded

include hroot in
/-- A complete positive-cap physical lift on the actual ordered two-face ladder.
All semantic producer premises of `private_positive_lift` are discharged here.
The remaining inputs are the legal cofaces, their literal root correspondence,
proper placement, and the arbitrary lawful query. -/
theorem private_positive_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    {q : (RelativeLadderLayer.carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (Family.privateAt F I.boundary hA (privateIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  Family.private_positive_lift F I.boundary I.rows hA (field I) (proper I hB hC)
    (boundary_lawful I F hroot) (privateIncl I)
    (fun _ hs d => field_private I F hroot hs d.1) hp hq hγ hpos hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.LowOnlyGradeOneSupply
section _Consolidated_015

/-! # Independent physical bottom supply on the unchanged LOW ladder

Terminal properization and normalization select an installed anchor with the
same complete field ranks. Render the original numerical vector, not its proper
encoding. `renderWith_respects` handles the actual long rows directly; this is
not positive-cap transport at bottom. The scalar fibres and LOW predicate are
unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open LadderScalarRendering RelativeLadderLayer ReceivingCatalogueRanks
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Terminal insertion preserves every field rank, including literal tops.
Only membership at the source's own birth grade is asserted. -/
theorem exists_rank_anchor {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hs : F.Admissible j S) :
    ∃ a : F.Anchor j, ∀ d, fieldRank a.val d = fieldRank S.profile d := by
  let l := S.freshFloor 0
  have hl : limitPart l = l := S.freshFloor_limit 0
  let β : ExtOrd := ofOrd (l + j)
  have hv : SelfVis j β := by
    rw [selfVis_ofOrd_iff]
    have h := finitePart_limitPart_add_nat l j
    rw [hl] at h
    exact h.ge
  have hb : β ≠ ⊥ := ofOrd_ne_bot _
  let S₀ := S.map (fun x => min x β)
  have hs₀ : F.Admissible j S₀ :=
    hs.map F (capWitness hv hb) hj (capWitness_reflects_bottom hb)
  have hp : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun h => ofOrd_ne_top _ (min_eq_top.mp h).2
  have hi (d) : collapseBlock l (min (S.profile d) β) = S.profile d :=
    collapseBlock_min (ofOrd_le_ofOrd.mpr le_self_add) (S.profile_lt_freshFloor 0 d)
  have hc := collapseBlock_witness j hl
  have hr (d) : fieldRank S₀.profile d = fieldRank S.profile d := by
    have he : S₀.profile = fun d => min (S.profile d) β :=
      funext (State.profile_map _ S)
    rw [he]
    exact fieldRank_of_leftInverse S.profile (fun _ _ h => min_le_min_right _ h)
      hc.mono (min_bot_left _) hc.bot hi d
  let Q := S₀.normalize j
  refine ⟨⟨Q.profile, normalize_inventory j hp, Q, F.normalize_admissible hj hs₀, rfl⟩, ?_⟩
  intro d
  have he : Q.profile = PairedSlotEncoding.normalize j S₀.profile :=
    funext (State.profile_normalize j S₀)
  exact (congrArg (fun p => fieldRank p d) he).trans
    ((fieldRank_normalize j S₀.profile hp d).trans (hr d))

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → Field P C) (hproper : ∀ d, D.scope d ≠ A)
  (hboundary : ∀ S : State P C, F.Admissible 1 S →
    RespectsSemanticsBelow sem (A, 1) (fun d => S.profile (field d.1)))

include hboundary in
/-- Any admitted numerical vector has a lawful physical rendering with exact
old-field readback. The top ceiling fills every unused rung. -/
theorem exists_physical_section {S : State P C} (hs : F.Admissible 1 S) :
    ∃ w : (carrier D hA (X := Field P C) (Q := F.Anchor 1)).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (rows D sem hA field (F.fields 1) hproper) (A, 1) w ∧
      ∀ d : D.below (A, 1), w ⟨old D hA d.1, by rw [old_index]; exact d.2⟩ =
        S.profile (field d.1) := by
  obtain ⟨a, ha⟩ := F.exists_rank_anchor (by decide : 1 ≤ 1) hs
  have hr (d) : ranks (F.fields 1) a d = fieldRank S.profile d := ha d
  refine ⟨fun d => renderWith D hA field (F.fields 1) a S.profile ⊤ d.1,
    renderWith_respects D sem hA field (F.fields 1) hproper a S.profile hr
      (fun _ => le_top) (hs.profile_visible_one F) (extVisibilityReplace_top 1 1)
      (hboundary S hs), ?_⟩
  intro d
  exact renderWith_old D hA field (F.fields 1) a S.profile ⊤ hr d.1

end
end VaughtConjecture.Knight.LowOnly.Family

namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd CappedDonor LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

include hroot in
/-- Independent physical private supply, including literal top. No ambient,
positive-cap transport, or unfinished-output bountifulness is used. -/
theorem private_bottom_supply (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      ∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d := by
  obtain ⟨S, hs, he, _, _⟩ := F.private_bottom_supply hp
  obtain ⟨w, hw, hr⟩ := F.exists_physical_section I.boundary I.rows hA (field I)
    (proper I hB hC) (boundary_lawful I F hroot) hs
  refine ⟨w, hw, fun d => ?_⟩
  exact (hr (privateIncl I d)).trans
    ((field_private I F hroot hs d.1).trans (congrFun he d))

def donorIncl (d : I.left.scheme.below (effC n 1)) : I.boundary.below (A, 1) :=
  ⟨I.leftFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), by
      have hg := congrArg Prod.snd (I.leftFace.index d.1)
      change I.boundary.grade (I.leftFace.map d.1) = I.left.scheme.grade d.1 at hg
      exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

include hroot in
/-- Donor bottom supply consumes the donor scalar fibre, without exchanging the
two faces in the asymmetric LOW predicate. -/
theorem donor_bottom_supply (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      ∀ d, w ⟨old I.boundary hA (donorIncl I d).1,
        by rw [old_index]; exact (donorIncl I d).2⟩ = p d := by
  obtain ⟨S, hs, he, _, _⟩ := F.donor_bottom_supply hp
  obtain ⟨w, hw, hr⟩ := F.exists_physical_section I.boundary I.rows hA (field I)
    (proper I hB hC) (boundary_lawful I F hroot) hs
  refine ⟨w, hw, fun d => ?_⟩
  exact (hr (donorIncl I d)).trans ((field_read I S (I.leftFace.map d.1)).trans
    ((I.paste_left S.u S.v d.1).trans (congrFun he d)))

include hroot in
/-- All permitted original caps on this grade-one private lifting pair. Every
actual auxiliary receipt is retained; bottom supply is independent. -/
theorem private_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.right.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (Family.privateAt F I.boundary hA (privateIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.privateAt F I.boundary hA (privateIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := private_bottom_supply I F hroot hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  · exact private_positive_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.LowOnlyDonorOrderedLift
section _Consolidated_016

/-! # All-cap donor lifting on the actual ordered LOW ladder

The literal left-face occurrence map supplies donor readback. The original
ordered-boundary lawfulness theorem discharges the physical source premise.
Positive-cap lifting consumes the donor fibre; bottom supply is independent.
No LOW symmetry, replacement admission, or output lawfulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedLadder
open Transform Value ExtOrd CappedDonor LowOnly RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

theorem field_donor (S : State I.left I.right) (d : Cell I.left.scheme) :
    S.profile (field I (I.leftFace.map d)) = S.u d :=
  (field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d)

include hroot in
/-- Positive-cap donor lifting from arbitrary lawful inputs on these installed
rows. All semantic producer premises are derived from the original inputs. -/
theorem donor_positive_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (Family.donorAt F I.boundary hA (donorIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.donorAt F I.boundary hA (donorIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ :=
  Family.donor_positive_lift F I.boundary I.rows hA (field I) (proper I hB hC)
    (boundary_lawful I F hroot) (donorIncl I)
    (fun S _ d => field_donor I S d.1) hp hq hγ hpos hag

include hroot in
/-- All permitted grade-one original caps, with literal donor retention and an
individual cap equation at every actual target occurrence. -/
theorem donor_lift (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)
    {p : I.left.scheme.below (effC n 1) → ExtOrd}
    {q : (carrier I.boundary hA
      (X := Field I.left I.right) (Q := F.Anchor 1)).below (A, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 1) p)
    (hq : RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (Family.donorAt F I.boundary hA (donorIncl I) d)) γ = min (p d) γ) :
    ∃ w, RespectsSemanticsBelow
      (rows I.boundary I.rows hA (field I) (F.fields 1) (proper I hB hC)) (A, 1) w ∧
      (∀ d, w (Family.donorAt F I.boundary hA (donorIncl I) d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨w, hw, hr⟩ := donor_bottom_supply I F hroot hA hB hC hp
    exact ⟨w, hw, hr, fun _ => by simp only [hz, min_bot_right]⟩
  · exact donor_positive_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) hag

end
end VaughtConjecture.Knight.LowOnlyOrderedLadder

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.LowOnlyOrderedSources
section _Consolidated_017

/-! # LOW source lawfulness on the ordered boundary at every cutoff

The literal two-face paste is lawful on the currently present lower set.
Zero padding is only an auxiliary proof of this fact; future source fields
are unchanged. In particular this does not promote a lower admitted state
to a higher cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyOrderedSources
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)

include hroot in
theorem boundary_lawful_at (j : ℕ) (S : State I.left I.right) (hs : F.Admissible j S) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (S.lowerP j)
  let v := CellScheme.zeroAbove (S.lowerC j)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ min j n
    · have he : I.right.scheme.grade (I.shared.g i) ≤ min j n := hg ▸ hd
      rw [show u (I.shared.f i) = S.u (I.shared.f i) from
        CellScheme.zeroAbove_low (S.lowerP j) ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.v (I.shared.g i) from
        CellScheme.zeroAbove_low (S.lowerC j) ⟨_, Finset.subset_univ _, he⟩]
      exact shared I F hroot hs.shared i
    · have he : ¬ I.right.scheme.grade (I.shared.g i) ≤ min j n := hg ▸ hd
      exact (CellScheme.zeroAbove_high (S.lowerP j) hd).trans
        (CellScheme.zeroAbove_high (S.lowerC j) he).symm
  have hl := (I.paste_respects hs.lawfulP.zeroAbove hs.lawfulC.zeroAbove hshared).toBelow (A, j)
  have he : (fun d : I.boundary.below (A, j) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hi := d.2.2
      change I.boundary.grade d.1 ≤ j at hi
      rw [← hc] at hi
      have hgrade := congrArg Prod.snd (I.leftFace.index c)
      change I.boundary.grade (I.leftFace.map c) = I.left.scheme.grade c at hgrade
      have hg : I.left.scheme.grade c ≤ min j n :=
        le_min (hgrade.symm ▸ hi) (gradeC_le c)
      rw [← hc]
      change I.paste S.u S.v (I.leftFace.map c) = I.paste u v (I.leftFace.map c)
      exact (I.paste_left S.u S.v c).trans
        ((CellScheme.zeroAbove_low (S.lowerP j) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hi := d.2.2
      change I.boundary.grade d.1 ≤ j at hi
      rw [← hc] at hi
      have hgrade := congrArg Prod.snd (I.rightFace.index c)
      change I.boundary.grade (I.rightFace.map c) = I.right.scheme.grade c at hgrade
      have hg : I.right.scheme.grade c ≤ min j n :=
        le_min (hgrade.symm ▸ hi) (gradeC_le c)
      rw [← hc]
      change I.paste S.u S.v (I.rightFace.map c) = I.paste u v (I.rightFace.map c)
      exact (I.paste_right S.u S.v (shared I F hroot hs.shared) c).trans
        ((CellScheme.zeroAbove_low (S.lowerC j) ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

include hroot in
theorem anchor_lawful (j : ℕ) (a : F.Anchor j) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => F.fields j a (field I d.1)) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  have hv : (fun d : I.boundary.below (A, j) => F.fields j a (field I d.1)) =
      (fun d => S.profile (field I d.1)) := funext (fun d => (congrFun he _).symm)
  exact hv ▸ boundary_lawful_at I F hroot j S hS

end
end VaughtConjecture.Knight.LowOnlyOrderedSources

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSuccessor
section _Consolidated_018

/-! # The first LOW successor on the unchanged padded base

The birth catalogue is the existing grade-one LOW catalogue. The new layer
has exactly one ceiling leaf per grade-two admitted canonical profile: the
weighted installer is specialized to an empty weighted-node type. The actual
predecessor sections, lawfulness, and agreement are constructed from the
ordered original boundary and downward normalization, not assumed.

This is one installed higher layer with consistent rows. Neither iteration
nor unrestricted bountifulness of the output is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSuccessor
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open SourcePrefixRows PairedSlotComparison
noncomputable section

section Anchors
variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- Downward normalization chooses an existing birth anchor; numerical source
values are not identified with that anchor's normalized values. -/
def baseAnchor (a : F.Anchor 2) : F.Anchor 1 := by
  refine ⟨PairedSlotEncoding.normalize 1 a.val, ?_⟩
  obtain ⟨S, hS, he⟩ := a.property.2
  have hp : ∀ d, S.profile d ≠ ⊤ := by rw [he]; exact a.property.1.2
  have h := (LowOnlyRecursiveCoverage.normalizedAnchor F (by decide : 1 ≤ 1)
    (by decide : 1 ≤ 2) hS hp).property
  change F.fields 1 (LowOnlyRecursiveCoverage.normalizedAnchor F
    (by decide : 1 ≤ 1) (by decide : 1 ≤ 2) hS hp) ∈ F.catalogue 1 at h
  rw [LowOnlyRecursiveCoverage.normalizedAnchor_fields] at h
  simpa only [he] using h

theorem baseAnchor_ranks (a : F.Anchor 2) (d : Field P C) :
    RelativeLadderLayer.ranks (F.fields 1) (baseAnchor F a) d =
      LadderScalarRendering.fieldRank (F.fields 2 a) d :=
  ReceivingCatalogueRanks.fieldRank_normalize 1 a.val a.property.1.2 d

end Anchors

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def input : LadderWeightedSuccessor.Input
    (X := Field I.left I.right) (Q := F.Anchor 1) (U := F.Anchor 2) (V := Empty)
    I.boundary where
  sem := I.rows
  proper := proper I hB hC
  height := hA
  field := field I
  fields := F.fields 1
  birth := LowOnlyOrderedSources.anchor_lawful I F hroot 1
  anchor := baseAnchor F
  upper := F.fields 2
  rank_match := baseAnchor_ranks F
  incoming := LowOnlyOrderedSources.anchor_lawful I F hroot 2
  visible := LowOnlyRecursiveCharts.anchor_visible_one F (by decide)
  grid := RecursiveRungRendering.grid (Field I.left I.right) 2
  bot_mem := sourceGrid_bot _ _
  ceiling := RecursiveRungRendering.ceiling (Field I.left I.right) 2
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hz := CanonicalFieldLayer.grid_bound _ _ hz
  grid_visible _ hz := sourceGrid_visible hz
  bounded := LowOnlyRecursiveCharts.anchor_bound F
  nodeField v := Empty.elim v
  node_visible _ v := Empty.elim v

abbrev carrier := (input I F hroot hA hB hC).carrier
abbrev rows := (input I F hroot hA hB hC).rows
abbrev source := (input I F hroot hA hB hC).source
abbrev old := (input I F hroot hA hB hC).old
abbrev leaf (a : F.Anchor 2) := (input I F hroot hA hB hC).added (a, none)
abbrev original (d : Cell I.boundary) := old I F hroot hA hB hC
  (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

/-- The entire checked padded semantics is the literal predecessor. -/
theorem lower_rows_literal : (input I F hroot hA hB hC).lowerRows =
    RelativeLadderLayer.rows I.boundary I.rows (by omega : 0 < A.card)
      (field I) (F.fields 1) (proper I hB hC) := rfl

/-- Every new occurrence is a ceiling leaf, not a weighted node. -/
theorem cell_cases (d : Cell (carrier I F hroot hA hB hC)) :
    (∃ x, d = old I F hroot hA hB hC x) ∨
      ∃ a, d = leaf I F hroot hA hB hC a := by
  let J := input I F hroot hA hB hC
  obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA).surjective d
  change SourceLayerCarrier.toCell _ _ _ _ _ x = d at hx
  rcases x with x | ⟨a, v⟩
  · exact Or.inl ⟨x, hx.symm⟩
  · cases v with
    | none => exact Or.inr ⟨a, hx.symm⟩
    | some v => exact Empty.elim v

theorem leaf_index (a : F.Anchor 2) :
    (carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC a) = (A, 2) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem original_index (d : Cell I.boundary) :
    (carrier I F hroot hA hB hC).cell (original I F hroot hA hB hC d) =
      I.boundary.cell d := by
  rw [SourceLayerCarrier.cell_toCell]
  exact RelativeLadderLayer.old_index _ _ d

theorem consistent : (rows I F hroot hA hB hC).IsConsistent :=
  (input I F hroot hA hB hC).consistent I.consistent

theorem source_lawful (a : F.Anchor 2) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2)
      (fun d => source I F hroot hA hB hC a d.1) :=
  (input I F hroot hA hB hC).source_lawful a

/-- Every retained rung, shadow, and proper original owner keeps its own row. -/
theorem inherited_row (c : Cell (input I F hroot hA hB hC).lower)
    (d : (input I F hroot hA hB hC).lower.below
      ((input I F hroot hA hB hC).lower.cell c)) :
    (rows I F hroot hA hB hC).E (old I F hroot hA hB hC c)
      (SeparatedSourceLayerCarrier.ownerEquiv (input I F hroot hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
        2 (by decide) hA (input I F hroot hA hB hC).separation c d) =
      (input I F hroot hA hB hC).lowerRows.E c d :=
  (input I F hroot hA hB hC).inherited_row c d

theorem original_readback (a : F.Anchor 2) (d : Cell I.boundary) :
    source I F hroot hA hB hC a (original I F hroot hA hB hC d) =
      F.fields 2 a (field I d) :=
  (input I F hroot hA hB hC).source_original a d

theorem source_ceiling (a : F.Anchor 2) :
    source I F hroot hA hB hC a (leaf I F hroot hA hB hC a) =
      RecursiveRungRendering.ceiling (Field I.left I.right) 2 :=
  (input I F hroot hA hB hC).source_parent a

theorem source_prefix (a b : F.Anchor 2) {h : ExtOrd}
    (hh : h ∈ RecursiveRungRendering.grid (Field I.left I.right) 2)
    (hab : Agree (F.fields 2 a) (F.fields 2 b) h)
    (d : Cell (carrier I F hroot hA hB hC)) :
    min (source I F hroot hA hB hC a d) h = min (source I F hroot hA hB hC b d) h :=
  (input I F hroot hA hB hC).source_prefix_all a b hh hab d

theorem source_supported (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    OrbitPrefixSupport.Supported 2
      (RecursiveRungRendering.grid (Field I.left I.right) 2 : Set ExtOrd)
      (F.fields 2 a) (source I F hroot hA hB hC a d) :=
  (input I F hroot hA hB hC).source_supported_all a d

theorem source_bound (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    source I F hroot hA hB hC a d ≤
      RecursiveRungRendering.ceiling (Field I.left I.right) 2 :=
  (input I F hroot hA hB hC).source_bound_all a d

/-- Each new row is the full selected source, with no residual weight cap. -/
theorem leaf_row (a : F.Anchor 2)
    (d : (carrier I F hroot hA hB hC).below
      ((carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC a))) :
    (rows I F hroot hA hB hC).E (leaf I F hroot hA hB hC a) d =
      source I F hroot hA hB hC a d.1 := by
  let J := input I F hroot hA hB hC
  have he := WeightedSourcePrefixLayer.row_new J.data J.weight J.weight_visible
    (J.controller (a, none)) d
  have hw : J.weight (J.controller (a, none)) = J.ceiling := by
    simp only [LadderWeightedSuccessor.Input.weight,
      LadderWeightedSuccessor.Input.member_controller,
      LadderWeightedSuccessor.Input.nodeWeight]
  exact he.trans ((congrArg (min (J.source a d.1)) hw).trans
    (min_eq_left (J.source_bound_all a d.1)))

theorem source_leaf (a b : F.Anchor 2) :
    source I F hroot hA hB hC a (leaf I F hroot hA hB hC b) =
      cut (RecursiveRungRendering.grid (Field I.left I.right) 2)
        (F.fields 2 a) (F.fields 2 b) := by
  let J := input I F hroot hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data,
    LadderWeightedSuccessor.Input.member_controller,
    LadderWeightedSuccessor.Input.weight, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (cut_le J.grid_bound _ _)

end
end VaughtConjecture.Knight.LowOnlyPaddedSuccessor

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.LowOnlyPaddedDecode
section _Consolidated_019

/-! # Protected decoding on the actual padded LOW successor

Both physical source sections are constructed lawfully by the successor.
The protected inverse then retains every actual coordinate at the native cut,
including unused rungs and long tips. Its decoded output is lawful without a
shortness assumption on the inherited rows.

The two source-repair corollaries accept a lawful original-face prescription
at this native cut. They are not arbitrary-ambient lifting: constructing that
prescription from an external physical chart, and restoring above an owner,
are separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedDecode
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedSuccessor LowOnlyOrderedLadder
noncomputable section

section Grid
variable {n K j b : ℕ} {P C : SemScheme n} {F : LowOnly.Family P C K}
  {a : Field P C → ExtOrd} {S : State P C}

theorem grid_fixed_below (r : F.ProtectedRepair a S j b)
    {z : ExtOrd} (hz : z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (Field P C)))
    (hlt : z < grid j b) : r.decoder z = z := by
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact r.witness.bot
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hz
    apply r.grid_fixed
    by_contra hn
    have hi : b ≤ i := Nat.le_of_not_gt hn
    exact (not_le_of_gt hlt) (ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl))

end Grid

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem protected_caps {b : ℕ} {a : F.Anchor 2} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S 2 b)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    (d : Cell (carrier I F hroot hA hB hC)) :
    min (r.decoder (source I F hroot hA hB hC r.anchor d)) (grid 2 b) =
      min (source I F hroot hA hB hC a d) (grid 2 b) := by
  exact OrbitPrefixSupport.decode_agree r.witness (grid_visible 2 b)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches
    (fun _ hz hlt => grid_fixed_below r hz hlt) r.boundary_fixed
    (source_supported I F hroot hA hB hC a)
    (source_prefix I F hroot hA hB hC r.anchor a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq) d

theorem protected_lawful {b : ℕ} {a : F.Anchor 2} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S 2 b)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2)
      (fun d => r.decoder (source I F hroot hA hB hC r.anchor d.1)) := by
  exact (OrbitPrefixSupport.decode_respects_of_positive_cut r.witness
    (source_lawful I F hroot hA hB hC a) (source_lawful I F hroot hA hB hC r.anchor)
    (fun d => d.2.2) (grid_visible 2 b) (ofOrd_ne_bot _) r.reaches
    (fun _ hz hlt => grid_fixed_below r hz hlt) r.boundary_fixed
    (fun d => source_supported I F hroot hA hB hC a d.1)
    (fun d => source_prefix I F hroot hA hB hC r.anchor a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq d.1)).1

theorem original_decode {b : ℕ} {a : F.Anchor 2} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S 2 b) (d : Cell I.boundary) :
    r.decoder (source I F hroot hA hB hC r.anchor (original I F hroot hA hB hC d)) =
      S.profile (field I d) := by
  rw [original_readback]
  exact r.readback _

/-- Physical private occurrences in the grade-two target. -/
def privateAt (d : I.right.scheme.below (effC n 2)) :
    (carrier I F hroot hA hB hC).below (A, 2) :=
  ⟨original I F hroot hA hB hC (I.rightFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    change I.boundary.grade (I.rightFace.map d.1) = I.right.scheme.grade d.1 at hg
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

/-- Physical donor occurrences in the same target. -/
def donorAt (d : I.left.scheme.below (effC n 2)) :
    (carrier I F hroot hA hB hC).below (A, 2) :=
  ⟨original I F hroot hA hB hC (I.leftFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    change I.boundary.grade (I.leftFace.map d.1) = I.left.scheme.grade d.1 at hg
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

theorem private_source_repair {b : ℕ} {S : State I.left I.right}
    (hS : F.Admissible 2 S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    {v : I.right.scheme.below (effC n 2) → ExtOrd}
    (hv : RespectsSemanticsBelow I.right.rows (effC n 2) v)
    (hag : ∀ d, min (v d) (grid 2 b) = min (S.lowerC 2 d) (grid 2 b)) :
    ∃ w, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) w ∧
      (∀ d, w (privateAt I F hroot hA hB hC d) = v d) ∧
      ∀ d, min (w d) (grid 2 b) =
        min (source I F hroot hA hB hC ⟨S.profile, hc, S, hS, rfl⟩ d.1) (grid 2 b) := by
  obtain ⟨S', hS', he, _, _, ⟨r⟩⟩ := F.private_protected_repair (by decide) hS hc hv hag
  refine ⟨_, protected_lawful I F hroot hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps I F hroot hA hB hC
      (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source I F hroot hA hB hC r.anchor
    (original I F hroot hA hB hC (I.rightFace.map d.1))) = v d
  exact (original_decode I F hroot hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r (I.rightFace.map d.1)).trans
    ((field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by decide) (by decide) hS') d.1).trans
        (congrFun he d))

theorem donor_source_repair {b : ℕ} {S : State I.left I.right}
    (hS : F.Admissible 2 S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    {u : I.left.scheme.below (effC n 2) → ExtOrd}
    (hu : RespectsSemanticsBelow I.left.rows (effC n 2) u)
    (hag : ∀ d, min (u d) (grid 2 b) = min (S.lowerP 2 d) (grid 2 b)) :
    ∃ w, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) w ∧
      (∀ d, w (donorAt I F hroot hA hB hC d) = u d) ∧
      ∀ d, min (w d) (grid 2 b) =
        min (source I F hroot hA hB hC ⟨S.profile, hc, S, hS, rfl⟩ d.1) (grid 2 b) := by
  obtain ⟨S', hS', he, _, _, ⟨r⟩⟩ := F.donor_protected_repair (by decide) hS hc hu hag
  refine ⟨_, protected_lawful I F hroot hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps I F hroot hA hB hC
      (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source I F hroot hA hB hC r.anchor
    (original I F hroot hA hB hC (I.leftFace.map d.1))) = u d
  exact (original_decode I F hroot hA hB hC
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r (I.leftFace.map d.1)).trans
    ((field_read I S' (I.leftFace.map d.1)).trans
      ((I.paste_left S'.u S'.v d.1).trans (congrFun he d)))

end
end VaughtConjecture.Knight.LowOnlyPaddedDecode

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.LowOnlyPaddedCharts
section _Consolidated_020

/-! # Actual charts and the literal lower domain of the padded successor

No shortness is imposed on inherited rows. The selected native source values
are short at grade two, including their readings at the retained long tips.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedCharts
open Transform Value ExtOrd CappedDonor LowOnly
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem source_short (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    SharpWitnessComposition.Short 2 (source I F hroot hA hB hC a d) := by
  rcases source_supported I F hroot hA hB hC a d with hz | hg | ⟨f, i, hi, he⟩
  · exact Or.inl hz
  · rcases Finset.mem_insert.mp hg with hz | hg
    · exact Or.inl hz
    · obtain ⟨b, _, he⟩ := Finset.mem_image.mp hg
      rw [← he]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  · rw [he]
    exact PrivateRowFactorization.short_replace
      (CanonicalPairedProfiles.inventory_short _ _ a.property.1 f) le_rfl hi

/-- An arbitrary lawful ambient supplies an actual installed serving leaf.
The chart reads the complete physical vector, not just the original fields. -/
theorem exists_chart
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q) :
    ∃ a : F.Anchor 2, ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop 2) σ ∧
      (∀ d, (carrier I F hroot hA hB hC).grade d.1 = 2 → q d ≤ M) ∧
      ∀ d, σ (source I F hroot hA hB hC a d.1) = min (q d) M := by
  obtain ⟨a₀, _⟩ := F.exists_rank_anchor (by decide : 1 ≤ 2) (F.zero_admissible 2)
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨leaf I F hroot hA hB hC a₀, by rw [leaf_index]; exact GradedLe.refl _⟩,
      leaf_index I F hroot hA hB hC a₀⟩
  obtain ⟨x, hx⟩ | ⟨a, ha⟩ := LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC H.owner.1
  · have he := H.index
    rw [hx, SourceLayerCarrier.cell_toCell] at he
    exact False.elim ((input I F hroot hA hB hC).separation x
      (he.symm ▸ GradedLe.refl _))
  · refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
    intro d
    have hr := H.read_capped d d.2.2
    have he : (rows I F hroot hA hB hC).E H.owner.1
        (H.occurrence d d.2.2) = source I F hroot hA hB hC a d.1 := by
      have hr' : ∀ e : (carrier I F hroot hA hB hC).below
          ((carrier I F hroot hA hB hC).cell H.owner.1),
          (rows I F hroot hA hB hC).E H.owner.1 e =
            source I F hroot hA hB hC a e.1 := by
        rw [ha]
        exact leaf_row I F hroot hA hB hC a
      exact hr' _
    rwa [he] at hr

/-- Grade one contains precisely the unchanged padded predecessor. -/
def lowerEquiv : (input I F hroot hA hB hC).lower.below (A, 1) ≃
    (carrier I F hroot hA hB hC).below (A, 1) :=
  HighLayerBountiful.equiv (input I F hroot hA hB hC).lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA (A, 1) (fun h => by have := h.2; omega)

theorem lower_respects_iff (p : (input I F hroot hA hB hC).lower.below (A, 1) → ExtOrd) :
    RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows (A, 1) p ↔
      RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 1)
        (p ∘ (lowerEquiv I F hroot hA hB hC).symm) := by
  apply respects_iff_of_equiv (lowerEquiv I F hroot hA hB hC)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell _ _ _ _ _ _ _ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, lowerEquiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row I F hroot hA hB hC b.1 d).symm

end
end VaughtConjecture.Knight.LowOnlyPaddedCharts

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.LowOnlyPaddedDonorRepair
section _Consolidated_021

/-! # Constructed owner-capped donor repair on the installed LOW successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller. Admission consumes the donor fibre explicitly;
LOW is not exchanged between faces.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedDonorRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem donor_grade (d : I.left.scheme.below (effC n 2)) :
    (carrier I F hroot hA hB hC).grade (donorAt I F hroot hA hB hC d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I F hroot hA hB hC
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.left.scheme.below (effC n 2))
    (hc : I.left.scheme.cell c.1 = effC n 2) (hg : I.left.scheme.grade c.1 = 2)
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) u ∧
      (∀ d, u (donorAt I F hroot hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedCharts.exists_chart I F hroot hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade I F hroot hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I F hroot hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor 2) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (effC n 2)) :
      source I F hroot hA hB hC a (donorAt I F hroot hA hB hC d).1 = S.lowerP 2 d := by
    change source I F hroot hA hB hC a
      (original I F hroot hA hB hC (I.leftFace.map d.1)) = _
    rw [original_readback]
    change a.val (LowOnlyOrderedLadder.field I (I.leftFace.map d.1)) = S.u d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (effC n 2) from by rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (effC n 2) (I.left.scheme.cell c.1) from by rw [hc]; exact GradedLe.refl _)
  let s := S.lowerP 2 ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) s := hS.lawfulP.mono _
  have hp' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inl d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inl d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerP 2 (toEff d))) γ = min (p (toEff d)) γ
      rw [← hdonor]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (effC n 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair I F hroot hA hB hC hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source I F hroot hA hB hC a d.1) := by
      simpa only [hg] using source_short I F hroot hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedDonorRepair

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.LowOnlyPaddedDonorLift
section _Consolidated_022

/-! # Active positive-cap donor lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedDonorLift
open Transform Value ExtOrd CappedDonor LowOnly
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedCharts LowOnlyPaddedDonorRepair
open GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire donor lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    {u : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p)
    (hu : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (donorAt I F hroot hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I F hroot hA hB hC
  let inc := CellScheme.below.mono (D := I.left.scheme)
    (CappedDonor.Ref.effC_mono (by decide : 1 ≤ 2))
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I F hroot hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.left.scheme.below (effC n 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (Family.donorAt F I.boundary (by omega) (LowOnlyOrderedLadder.donorIncl I) d)) =
      donorAt I F hroot hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := LowOnlyOrderedLadder.donor_lift I F hroot
    (by omega) hB hC (hp.mono (CappedDonor.Ref.effC_mono (by decide : 1 ≤ 2))) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I F hroot hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.left.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I F hroot hA hB hC).grade
        (donorAt I F hroot hA hB hC d).1 ≤ 1 :=
      (donor_grade I F hroot hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.left.scheme.below (effC n 1) :=
      ⟨d.1, Finset.subset_univ _, le_min hd (gradeC_le d.1)⟩
    have he : (⟨(donorAt I F hroot hA hB hC d).1,
        (donorAt I F hroot hA hB hC d).2.1, hd'⟩ :
        (carrier I F hroot hA hB hC).below (A, 1)) =
        e (Family.donorAt F I.boundary (by omega) (LowOnlyOrderedLadder.donorIncl I) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [donor_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.left.scheme.grade d.1 ≤ 2 := d.2.2.trans (min_le_left 2 n)
    omega

/-- Arbitrary lawful donor prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_donor_lift
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (effC n 2)
    (CappedDonor.effC_mem (by decide) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.left.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = effC n 2 := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I F hroot hA hB hC c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I F hroot hA hB hC hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedDonorLift

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPrivateRepair
section _Consolidated_023

/-! # Constructed owner-capped private repair on the installed LOW successor

The three cuts remain distinct: the original external cap, the constructed
native grid cut, and the prescribed owner value. No alignment or replacement
source is supplied by the caller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPrivateRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedCharts
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_grade (d : I.right.scheme.below (effC n 2)) :
    (carrier I F hroot hA hB hC).grade (privateAt I F hroot hA hB hC d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index I F hroot hA hB hC
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (effC n 2))
    (hc : I.right.scheme.cell c.1 = effC n 2) (hg : I.right.scheme.grade c.1 = 2)
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) u ∧
      (∀ d, u (privateAt I F hroot hA hB hC d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedCharts.exists_chart I F hroot hA hB hC hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade I F hroot hA hB hC c).trans hg))
  have hchart (d) : min (σ (source I F hroot hA hB hC a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2 :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor 2) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (effC n 2)) :
      source I F hroot hA hB hC a (privateAt I F hroot hA hB hC d).1 = S.lowerC 2 d := by
    change source I F hroot hA hB hC a
      (original I F hroot hA hB hC (I.rightFace.map d.1)) = _
    rw [original_readback]
    change a.val (LowOnlyOrderedLadder.field I (I.rightFace.map d.1)) = S.v d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by decide) (by decide) hS) d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (effC n 2) from by rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (effC n 2) (I.right.scheme.cell c.1) from by rw [hc]; exact GradedLe.refl _)
  let s := S.lowerC 2 ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) s := hS.lawfulC.mono _
  have hp' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inr (.inl d.1)))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inr (.inl d.1)))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerC 2 (toEff d))) γ = min (p (toEff d)) γ
      rw [← hprivate]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change grid 2 b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (effC n 2) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair I F hroot hA hB hC hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source I F hroot hA hB hC a d.1) := by
      simpa only [hg] using source_short I F hroot hA hB hC a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop 2) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedPrivateRepair

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPrivateLift
section _Consolidated_024

/-! # Active positive-cap private lifting on the unchanged padded successor

Literal restoration uses the already-proved grade-one scope-raising lift.
The successor's bountifulness is neither assumed nor claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPrivateLift
open Transform Value ExtOrd CappedDonor LowOnly
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedCharts LowOnlyPaddedPrivateRepair
open GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Restore the entire private lower vector using the unchanged padded base.
Every lower auxiliary retains its owner cap; every upper locality target stays
unchanged. This is a proved restoration, not an input to the final endpoint. -/
theorem restore
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    {u : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p)
    (hu : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) u)
    {M : ExtOrd} (hM : SelfVis 2 M)
    (hread : ∀ d, u (privateAt I F hroot hA hB hC d) = min (p d) M)
    (hbound : ∀ d, u d ≤ M)
    (hmax : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ M) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) M = min (u d) M := by
  let e := lowerEquiv I F hroot hA hB hC
  let inc := CellScheme.below.mono (D := I.right.scheme)
    (CappedDonor.Ref.effC_mono (by decide : 1 ≤ 2))
  let u₁ := fun d => u (lowerIncl (by decide : 1 ≤ 2) (e d))
  have hu₁ : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows (A, 1) u₁ := by
    apply (lower_respects_iff I F hroot hA hB hC u₁).mpr
    have h := hu.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, by omega⟩)
    simpa only [u₁, e, Function.comp_def, Equiv.apply_symm_apply,
      lowerIncl, CellScheme.below.mono] using h
  have hid (d : I.right.scheme.below (effC n 1)) :
      lowerIncl (by decide : 1 ≤ 2)
        (e (Family.privateAt F I.boundary (by omega) (LowOnlyOrderedLadder.privateIncl I) d)) =
      privateAt I F hroot hA hB hC (inc d) := rfl
  obtain ⟨v, hv, hvread, hvcap⟩ := LowOnlyOrderedLadder.private_lift I F hroot
    (by omega) hB hC (hp.mono (CappedDonor.Ref.effC_mono (by decide : 1 ≤ 2))) hu₁
    (hM.mono (by decide : 1 ≤ 2)) (fun d => by
      change min (u (lowerIncl _ (e _))) M = min (p (inc d)) M
      rw [hid, hread, min_assoc, min_self])
  let v₁ := v ∘ e.symm
  have hv₁ : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 1) v₁ :=
    (lower_respects_iff I F hroot hA hB hC v).mp hv
  have hag (d) : min (v₁ d) M = min (u (lowerIncl (by decide : 1 ≤ 2) d)) M := by
    simpa only [u₁, v₁, Function.comp_apply, Equiv.apply_symm_apply] using hvcap (e.symm d)
  refine ⟨splice u v₁, splice_respects (by decide : 1 ≤ 2) hu hv₁
    (fun d _ => hbound d) hag, ?_, splice_cap (by decide : 1 ≤ 2) hag⟩
  intro d
  by_cases hd : I.right.scheme.grade d.1 ≤ 1
  · have hd' : (carrier I F hroot hA hB hC).grade
        (privateAt I F hroot hA hB hC d).1 ≤ 1 :=
      (private_grade I F hroot hA hB hC d).le.trans hd
    rw [splice_low u v₁ _ hd']
    let d₁ : I.right.scheme.below (effC n 1) :=
      ⟨d.1, Finset.subset_univ _, le_min hd (gradeC_le d.1)⟩
    have he : (⟨(privateAt I F hroot hA hB hC d).1,
        (privateAt I F hroot hA hB hC d).2.1, hd'⟩ :
        (carrier I F hroot hA hB hC).below (A, 1)) =
        e (Family.privateAt F I.boundary (by omega) (LowOnlyOrderedLadder.privateIncl I) d₁) := rfl
    change v (e.symm _) = p d
    rw [he, Equiv.symm_apply_apply]
    exact hvread d₁
  · rw [splice_high u v₁ _ (by simpa only [private_grade] using hd), hread]
    apply min_eq_left
    apply hmax d
    have : I.right.scheme.grade d.1 ≤ 2 := d.2.2.trans (min_le_left 2 n)
    omega

/-- Arbitrary lawful private prescription and target-local ambient, with an
active prescribed grade-two value. The maximal owner, chart, source-cut
prescription, admitted repair, and lower restoration are all constructed.
Every physical auxiliary has its own original-cap receipt, including unused
rungs and the long tips. Literal top is not excluded. -/
theorem active_private_lift
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : 2 ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (effC n 2)
    (CappedDonor.effC_mem (by decide) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.right.scheme.grade c.1 = 2 := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = effC n 2 := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped I F hroot hA hB hC c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis 2 (p c) := by simpa only [hg] using (hp.orderly c).symm
  obtain ⟨r, hr, hrr, hrc⟩ := restore I F hroot hA hB hC hp hu hM hread hbound hmax
  exact ⟨r, hr, hrr, fun e => (cap_below (hrc e) hpc.le).trans (hcap e)⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedPrivateLift

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRendering
section _Consolidated_025

/-! # Incoming rendering on the installed padded LOW successor

A proper state admitted at a cutoff at least two is normalized downward into
the fixed grade-two catalogue, rendered by its actual source row, and decoded
with fixed outer grid and ceiling. The entire retained padded table is read
back directly. Long old rows are not subjected to a short-source composition
assumption; only the native grade-two leaf rows use that composition theorem.

This is a renderer contract on the unchanged first successor, not a lifting
theorem or an assertion that independent construction grades restrict equally.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRendering
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedSuccessor SourcePrefixRows SharpWitnessComposition
open PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Native upper sources are short through two, even though the retained
grade-one semantic rows include long tips. -/
theorem source_short (a : F.Anchor 2) (d : Cell (carrier I F hroot hA hB hC)) :
    Short 2 (source I F hroot hA hB hC a d) := by
  let J := input I F hroot hA hB hC
  rcases LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC d with ⟨x, rfl⟩ | ⟨b, rfl⟩
  · change Short 2 (J.source a (J.old x))
    rw [J.source_old]
    rcases RelativeLadderLayer.renderWith_supported I.boundary J.one (field I)
        (F.fields 1) (baseAnchor F a) (F.fields 2 a) J.ceiling x with hz | ⟨f, hf⟩ | hh
    · exact Or.inl hz
    · exact (congrArg (Short 2) hf).mpr (LowOnlyRecursiveCharts.anchor_short F a f)
    · exact (congrArg (Short 2) hh).mpr
        (CanonicalFieldLayer.grid_short 2 (Field I.left I.right) (sourceGrid_endpoint le_rfl))
  · rw [source_leaf]
    exact CanonicalFieldLayer.grid_short 2 (Field I.left I.right)
      (cut_mem (sourceGrid_bot _ _) _ _)

variable {j : ℕ} (hj : 2 ≤ j) (S : State I.left I.right)
  (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)

def anchor : F.Anchor 2 :=
  LowOnlyRecursiveCoverage.normalizedAnchor F (by decide) hj hS hp

theorem anchor_fields : F.fields 2 (anchor I F hj S hS hp) =
    PairedSlotEncoding.normalize 2 S.profile :=
  LowOnlyRecursiveCoverage.normalizedAnchor_fields F (by decide) hj hS hp

theorem birth_ranks (d : Field I.left I.right) :
    RelativeLadderLayer.ranks (F.fields 1) (baseAnchor F (anchor I F hj S hS hp)) d =
      LadderScalarRendering.fieldRank S.profile d := by
  rw [baseAnchor_ranks, anchor_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize 2 S.profile hp d

def render (G : Finset ExtOrd) (H : ExtOrd) (d : Cell (carrier I F hroot hA hB hC)) : ExtOrd :=
  PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (source I F hroot hA hB hC (anchor I F hj S hS hp) d)

def baseRender (H : ExtOrd) : Cell (input I F hroot hA hB hC).lower → ExtOrd :=
  RelativeLadderLayer.renderWith I.boundary (input I F hroot hA hB hC).one
    (field I) (F.fields 1) (baseAnchor F (anchor I F hj S hS hp)) S.profile H

variable {G : Finset ExtOrd} {H : ExtOrd}

theorem render_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (d : Cell (input I F hroot hA hB hC).lower) :
    render I F hroot hA hB hC hj S hS hp G H (old I F hroot hA hB hC d) =
      baseRender I F hroot hA hB hC hj S hS hp H d := by
  let J := input I F hroot hA hB hC
  have he := congrArg (PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H)
    (J.source_old (anchor I F hj S hS hp) d)
  refine he.trans ?_
  change PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (RelativeLadderLayer.renderWith I.boundary J.one (field I) (F.fields 1)
      (baseAnchor F (anchor I F hj S hS hp)) (F.fields 2 (anchor I F hj S hS hp)) J.ceiling d) = _
  rw [anchor_fields]
  exact RelativeLadderLayer.renderWith_decode_normalized I.boundary J.one
    (field I) (F.fields 1) 2 _ S.profile hp hG hH (decode_reserved_ceiling hH hb) d

theorem render_original (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (d : Cell I.boundary) :
    render I F hroot hA hB hC hj S hS hp G H (original I F hroot hA hB hC d) =
      S.profile (field I d) := by
  unfold render
  rw [original_readback, anchor_fields]
  exact PairedSlotDecoder.decode_normalize hG hH hp _

theorem baseRender_lawful (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows (A, j)
      (fun d => baseRender I F hroot hA hB hC hj S hS hp H d.1) :=
  RelativeLadderLayer.renderWith_respects I.boundary I.rows
    (input I F hroot hA hB hC).one (field I) (F.fields 1) (proper I hB hC)
    _ _ (birth_ranks I F hj S hS hp) hb
    (LowOnlyRecursiveCharts.profile_visible_one F (by omega) hS)
    (hH.mono (by decide)) (LowOnlyOrderedSources.boundary_lawful_at I F hroot j S hS)

theorem render_below_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (c : Cell (input I F hroot hA hB hC).lower)
    (hc : GradedLe ((input I F hroot hA hB hC).lower.cell c) (A, j)) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC)
      ((carrier I F hroot hA hB hC).cell (old I F hroot hA hB hC c))
      (fun d => render I F hroot hA hB hC hj S hS hp G H d.1) := by
  let J := input I F hroot hA hB hC
  apply (WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)).mpr
  apply (SeparatedSourceLayerCarrier.base_respects_iff J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows c _).mpr
  have hl := (baseRender_lawful I F hroot hA hB hC hj S hS hp hH hb).mono hc
  simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
    render_old I F hroot hA hB hC hj S hS hp hG hH hb, CellScheme.below.mono] using hl

theorem render_lawful_two (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2)
      (fun d => render I F hroot hA hB hC hj S hS hp G H d.1) := by
  let J := input I F hroot hA hB hC
  let a := anchor I F hj S hS hp
  have hr := source_lawful I F hroot hA hB hC a
  have hν := PairedSlotDecoder.decode_witness (S := PairedSlotEncoding.values S.profile) hG hH
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hd : (carrier I F hroot hA hB hC).grade d.1 ≤ 2 := d.2.2
    have he := hν.clause5 (source I F hroot hA hB hC a d.1)
      ((carrier I F hroot hA hB hC).grade d.1)
      (le_top.trans_eq (gTop_of_le hd).symm)
      ((carrier I F hroot hA hB hC).grade d.1) le_rfl
    exact (congrArg (PairedSlotDecoder.decode 2
      (PairedSlotEncoding.values S.profile) G H) (hr.orderly d)).trans he
  · intro c
    rcases LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC c.1 with
      ⟨x, hx⟩ | ⟨b, hc⟩
    · have hxc : GradedLe (J.lower.cell x) (A, j) := by
        have hg : J.lower.grade x ≤ 2 := by
          simpa only [hx, CellScheme.grade, SourceLayerCarrier.cell_toCell,
            SourceLayerCarrier.index] using c.2.2
        exact ⟨J.lower.isPlan.subset_of_mem (J.lower.scope_mem_plan x), hg.trans hj⟩
      have hl := render_below_old I F hroot hA hB hC hj S hS hp hG hH hb x hxc
      rcases c with ⟨c, h⟩
      dsimp only at hx
      subst c
      exact hl.locality ⟨old I F hroot hA hB hC x, GradedLe.refl _⟩
    · rcases c with ⟨c, h⟩
      dsimp only at hc
      subst c
      exact map_capped_locality
        (grade := fun d : (carrier I F hroot hA hB hC).below
          ((carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC b)) =>
          (carrier I F hroot hA hB hC).grade d.1)
        (E := (rows I F hroot hA hB hC).E (leaf I F hroot hA hB hC b))
        (c := (⟨leaf I F hroot hA hB hC b, GradedLe.refl _⟩ :
          (carrier I F hroot hA hB hC).below
            ((carrier I F hroot hA hB hC).cell (leaf I F hroot hA hB hC b))))
        (p := fun d => source I F hroot hA hB hC a d.1)
        (fun d => d.2.2)
        (by simp only [CellScheme.grade, leaf_index, le_refl])
        (fun d => by
          simpa only [CellScheme.grade, leaf_index] using
            (congrArg (Short 2) (leaf_row I F hroot hA hB hC b d)).mpr
              (source_short I F hroot hA hB hC b d.1))
        (hr.orderly ⟨leaf I F hroot hA hB hC b, h⟩).symm
        (hr.locality ⟨leaf I F hroot hA hB hC b, h⟩) hν
  · intro c t hs hg
    obtain ⟨w, hw, hle⟩ := hr.availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

/-- The original owners above grade two are read literally and use their own
lawful domains. No upper-grade commutation of the grade-two decoder is needed. -/
theorem render_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, j)
      (fun d => render I F hroot hA hB hC hj S hS hp G H d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  rcases LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC c.1 with
    ⟨x, hx⟩ | ⟨a, ha⟩
  · have hxc : GradedLe ((input I F hroot hA hB hC).lower.cell x) (A, j) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact render_below_old I F hroot hA hB hC hj S hS hp hG hH hb x hxc
  · have he : (carrier I F hroot hA hB hC).cell c.1 = (A, 2) :=
      (congrArg (carrier I F hroot hA hB hC).cell ha).trans (leaf_index I F hroot hA hB hC a)
    exact GradeCutLayerRows.cast_respects _ _ he.symm
      (render_lawful_two I F hroot hA hB hC hj S hS hp hG hH hb)

theorem render_bound (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell (carrier I F hroot hA hB hC)) :
    render I F hroot hA hB hC hj S hS hp G H d ≤ H := by
  apply PairedSlotDecoder.decode_le hH
  intro v hv
  obtain ⟨x, hx⟩ := PairedSlotEncoding.mem_values.mp hv
  simpa only [hx] using hb x

theorem render_supported {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (d : Cell (carrier I F hroot hA hB hC)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile
      (render I F hroot hA hB hC hj S hS hp G H d) :=
  PairedSlotDecoder.decode_supported hl hH _

/-- At a later native catalogue grade, short fields and the native grid make
the entire rendered vector short. This does not change the retained long rows. -/
theorem render_short {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (hG : ∀ z ∈ G, Short l z) (hs : ∀ d, Short l (S.profile d))
    (d : Cell (carrier I F hroot hA hB hC)) :
    Short l (render I F hroot hA hB hC hj S hS hp G H d) :=
  PairedCoupledSections.supported_short hG hs
    (render_supported I F hroot hA hB hC hj S hS hp hl hH d)

/-- Whole-coordinate agreement at fixed outer parameters, not equality of
independently rendered sections at different construction grades. -/
theorem render_prefix {T : State I.left I.right} (hT : F.Admissible j T)
    (ht : ∀ d, T.profile d ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hh : h ∈ G) (hhH : h ≤ H) (hag : Agree S.profile T.profile h) :
    Agree (render I F hroot hA hB hC hj S hS hp G H)
      (render I F hroot hA hB hC hj T hT ht G H) h := by
  obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ :=
    exists_common_cut hG hH hH hh hhH hhH hp ht hag
  have he' : Agree (F.fields 2 (anchor I F hj S hS hp))
      (F.fields 2 (anchor I F hj T hT ht)) e := by
    rw [anchor_fields, anchor_fields]
    exact he
  have hs := source_prefix I F hroot hA hB hC
    (anchor I F hj S hS hp) (anchor I F hj T hT ht) heG he'
  exact Agree.decode hs (PairedSlotDecoder.decode_witness hG hH).mono
    (PairedSlotDecoder.decode_witness hG hH).mono hpe hqe (fun _ _ => hcompare _)

theorem render_ceiling (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    render I F hroot hA hB hC hj S hS hp G H
      (leaf I F hroot hA hB hC (anchor I F hj S hS hp)) = H := by
  unfold render
  rw [source_ceiling]
  exact decode_reserved_ceiling hH hb

/-- The retained padded base has its own actual full-scope ceiling occurrence. -/
theorem render_base_ceiling (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    ∃ c : Cell (carrier I F hroot hA hB hC),
      (carrier I F hroot hA hB hC).cell c = (A, 1) ∧
      render I F hroot hA hB hC hj S hS hp G H c = H := by
  let J := input I F hroot hA hB hC
  let a := baseAnchor F (anchor I F hj S hS hp)
  let v := SupportLadderRows.leaf
    (H := RelativeLadderLayer.rungs (X := Field I.left I.right))
    (X := Field I.left I.right) (by unfold RelativeLadderLayer.rungs; omega) a
  let c := RelativeLadderLayer.added I.boundary J.one v
  refine ⟨old I F hroot hA hB hC c, ?_, ?_⟩
  · exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans
      (RelativeLadderLayer.added_index I.boundary J.one v)
  · rw [render_old I F hroot hA hB hC hj S hS hp hG hH hb]
    change LadderScalarRendering.level (LadderScalarRendering.values S.profile) H
      (RelativeLadderLayer.rankIndex I.boundary J.one (field I) (F.fields 1) a c) = H
    rw [RelativeLadderLayer.rankIndex_added, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl]
    exact ite_eq_left (by
      have := LadderScalarRendering.values_card_le S.profile
      unfold RelativeLadderLayer.rungs
      omega)

end
end VaughtConjecture.Knight.LowOnlyPaddedRendering

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.LowOnlyPaddedContract
section _Consolidated_026

/-! # The retained-padded LOW row-and-rendering invariant

The base rows stay literal, including long grade-one tips and proper original
owners of arbitrary grade. Only higher full-scope rows are required short at
their own grade. This is an invariant of a constructed semantic layer, not a
lifting or bountifulness hypothesis.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedContract
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

section Catalogue
variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

def state {j : ℕ} (a : F.Anchor j) : State P C := State.ofProfile a.val
theorem state_eq_chosen {j : ℕ} (a : F.Anchor j) :
    state F a = Classical.choose a.property.2 := by
  apply State.profile_injective
  exact (State.profile_ofProfile a.val).trans (Classical.choose_spec a.property.2).2.symm
theorem state_admissible {j : ℕ} (a : F.Anchor j) : F.Admissible j (state F a) :=
  by
    obtain ⟨S, hS, he⟩ := a.property.2
    have hs : state F a = S := State.profile_injective
      ((State.profile_ofProfile a.val).trans he.symm)
    exact hs.symm ▸ hS
theorem state_profile {j : ℕ} (a : F.Anchor j) : (state F a).profile = F.fields j a :=
  State.profile_ofProfile a.val
theorem state_proper {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    (state F a).profile d ≠ ⊤ := by
  rw [state_profile]
  exact LowOnlyRecursiveCharts.anchor_proper F a d
end Catalogue

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev base := (LowOnlyPaddedSuccessor.input I F hroot hA hB hC).lower
abbrev baseRows := (LowOnlyPaddedSuccessor.input I F hroot hA hB hC).lowerRows

theorem base_full_grade (c : Cell (base I F hroot hA hB hC))
    (hc : (base I F hroot hA hB hC).scope c = A) :
    (base I F hroot hA hB hC).grade c = 1 := by
  rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) c with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · exact False.elim (proper I hB hC d
      ((congrArg Prod.fst (RelativeLadderLayer.old_index I.boundary (by omega) d)).symm.trans hc))
  · exact congrArg Prod.snd (RelativeLadderLayer.added_index I.boundary (by omega) v)

structure Layer (k : ℕ) where
  carrier : CellScheme A
  rows : Semantics carrier
  consistent : rows.IsConsistent
  baseMap : Cell (base I F hroot hA hB hC) → Cell carrier
  base_mono : StrictMono baseMap
  base_index : ∀ c, carrier.cell (baseMap c) = (base I F hroot hA hB hC).cell c
  base_row : ∀ c (d : (base I F hroot hA hB hC).below
      ((base I F hroot hA hB hC).cell c)),
    rows.E (baseMap c) ⟨baseMap d.1, by simpa only [base_index] using d.2⟩ =
      (baseRows I F hroot hA hB hC).E c d
  base_respects : ∀ c (p : Cell carrier → ExtOrd),
    RespectsSemanticsBelow rows (carrier.cell (baseMap c)) (fun d => p d.1) ↔
      RespectsSemanticsBelow (baseRows I F hroot hA hB hC)
        ((base I F hroot hA hB hC).cell c) (fun d => p (baseMap d.1))
  cases : ∀ d, (∃ c, d = baseMap c) ∨
    carrier.scope d = A ∧ 2 ≤ carrier.grade d ∧ carrier.grade d ≤ k
  higher_short : ∀ c, carrier.scope c = A → 2 ≤ carrier.grade c →
    ∀ d : carrier.below (carrier.cell c), Short (carrier.grade c) (rows.E c d)
  render : ∀ {j : ℕ}, k ≤ j → ∀ S : State I.left I.right,
    F.Admissible j S → (∀ d, S.profile d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell carrier → ExtOrd
  birth : ∀ {j : ℕ} (_hj : k ≤ j) (S : State I.left I.right)
    (_hS : F.Admissible j S) (_hp : ∀ d, S.profile d ≠ ⊤), F.Anchor 1
  birth_ranks : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) d,
    RelativeLadderLayer.ranks (F.fields 1) (birth hj S hS hp) d =
      LadderScalarRendering.fieldRank S.profile d
  render_base : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d,
    render hj S hS hp G H (baseMap d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (F.fields 1) (birth hj S hS hp) S.profile H d
  lawful : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
      RespectsSemanticsBelow rows (A, j) (fun d => render hj S hS hp G H d.1)
  bound : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d, render hj S hS hp G H d ≤ H
  supported : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G : Finset ExtOrd} {H : ExtOrd} {l : ℕ},
    k ≤ l → H ∈ G → ∀ d,
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile (render hj S hS hp G H d)
  agreement : ∀ {j} (hj : k ≤ j) (S T) (hS) (hT) (hp) (ht) {G H h},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → h ∈ G → h ≤ H →
    Agree S.profile T.profile h → Agree (render hj S hS hp G H) (render hj T hT ht G H) h
  ceiling_at : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
    ∀ i, 1 ≤ i → i ≤ k → ∃ c, carrier.cell c = (A, i) ∧ render hj S hS hp G H c = H

namespace Layer
variable {k : ℕ} (P : Layer I F hroot hA hB hC k)

theorem full_grade (hk : 1 ≤ k) (d : Cell P.carrier) (hd : P.carrier.scope d = A) :
    P.carrier.grade d ≤ k := by
  rcases P.cases d with ⟨c, rfl⟩ | ⟨_, _, hg⟩
  · have hs : (base I F hroot hA hB hC).scope c = A :=
      (congrArg Prod.fst (P.base_index c)).symm.trans hd
    exact (congrArg Prod.snd (P.base_index c)).le.trans
      ((base_full_grade I F hroot hA hB hC c hs).le.trans hk)
  · exact hg

theorem separated (hk : 1 ≤ k) (d : Cell P.carrier) :
    ¬ GradedLe (A, k + 1) (P.carrier.cell d) := by
  intro hd
  have hs := Finset.Subset.antisymm
    (P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan d)) hd.1
  have hg := P.full_grade I F hroot hA hB hC hk d hs
  have hk' : k + 1 ≤ P.carrier.grade d := hd.2
  omega

theorem original_readback {j : ℕ} (hj : k ≤ j) (S : State I.left I.right)
    (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤) {G H}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell I.boundary) :
    P.render hj S hS hp G H (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d)) =
      S.profile (field I d) := by
  rw [P.render_base hj S hS hp hG hH hb]
  exact RelativeLadderLayer.renderWith_old I.boundary (by omega) (field I) (F.fields 1)
    _ _ _ (P.birth_ranks hj S hS hp) d
end Layer

/-- The existing actual first successor supplies the invariant without changing its rows. -/
def initial : Layer I F hroot hA hB hC 2 where
  carrier := LowOnlyPaddedSuccessor.carrier I F hroot hA hB hC
  rows := LowOnlyPaddedSuccessor.rows I F hroot hA hB hC
  consistent := LowOnlyPaddedSuccessor.consistent I F hroot hA hB hC
  baseMap := LowOnlyPaddedSuccessor.old I F hroot hA hB hC
  base_mono := SourceLayerCarrier.old_order _ _ _ _ _
  base_index c := SourceLayerCarrier.cell_toCell _ _ _ _ _ _
  base_row := LowOnlyPaddedSuccessor.inherited_row I F hroot hA hB hC
  base_respects c p := by
    let J := LowOnlyPaddedSuccessor.input I F hroot hA hB hC
    rw [WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
      (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)]
    exact SeparatedSourceLayerCarrier.base_respects_iff J.lower
      (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
      2 (by decide) hA J.separation J.lowerRows c _
  cases d := by
    rcases LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC d with h | ⟨a, rfl⟩
    · exact Or.inl h
    · exact Or.inr ⟨congrArg Prod.fst (LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC a),
        (congrArg Prod.snd (LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC a)).ge,
        (congrArg Prod.snd (LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC a)).le⟩
  higher_short c hc hg d := by
    rcases LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC c with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · have hi := SourceLayerCarrier.cell_toCell
        (base I F hroot hA hB hC)
        (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
        2 (by decide) hA (.inl b)
      have hb := base_full_grade I F hroot hA hB hC b
        ((congrArg Prod.fst hi).symm.trans hc)
      have he := (congrArg Prod.snd hi).trans hb
      have he' : (LowOnlyPaddedSuccessor.carrier I F hroot hA hB hC).grade
          (LowOnlyPaddedSuccessor.old I F hroot hA hB hC b) = 1 := he
      exact False.elim (by omega)
    · simpa only [CellScheme.grade, LowOnlyPaddedSuccessor.leaf_index,
        LowOnlyPaddedSuccessor.leaf_row] using
        LowOnlyPaddedRendering.source_short I F hroot hA hB hC a d.1
  render := LowOnlyPaddedRendering.render I F hroot hA hB hC
  birth {j} hj S hS hp := LowOnlyPaddedSuccessor.baseAnchor F
    (LowOnlyPaddedRendering.anchor I F hj S hS hp)
  birth_ranks := LowOnlyPaddedRendering.birth_ranks I F
  render_base := LowOnlyPaddedRendering.render_old I F hroot hA hB hC
  lawful := LowOnlyPaddedRendering.render_lawful I F hroot hA hB hC
  bound := LowOnlyPaddedRendering.render_bound I F hroot hA hB hC
  supported := LowOnlyPaddedRendering.render_supported I F hroot hA hB hC
  agreement {j} hj S T hS hT hp ht :=
    LowOnlyPaddedRendering.render_prefix I F hroot hA hB hC hj S hS hp hT ht
  ceiling_at {j} hj S hS hp {G H} hG hH hb i hi hik := by
    have he : i = 1 ∨ i = 2 := by omega
    rcases he with rfl | rfl
    · exact LowOnlyPaddedRendering.render_base_ceiling I F hroot hA hB hC
        hj S hS hp hG hH hb
    · exact ⟨_, LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC _,
        LowOnlyPaddedRendering.render_ceiling I F hroot hA hB hC hj S hS hp hH hb⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedContract

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRankReadback
section _Consolidated_027

/-! # Actual padded rank-tip readback at grade one

The two anchors are constructed in the existing admitted catalogue. Only their
rank profiles are identified with the selected vector and its rank partner;
their normalized numerical values need not equal those vectors. An arbitrary
lawful section supplies its own serving leaf and monotone rank table.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRankReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LadderScalarRendering LowOnlyPaddedContract LowSeparator
noncomputable section

section Partner
variable {n : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C 1)

def partnerState (S : State P C) : State P C := ⟨S.u, S.v, F.maximum S⟩

theorem partner_profile (S : State P C) :
    (partnerState F S).profile =
      LowSeparatorRank.rankPartner (donorField F) cutoffField S.profile := by
  classical
  funext d
  rcases d with d | d | d
  · exact (Function.update_of_ne (by simp) _ _).symm
  · exact (Function.update_of_ne (by simp) _ _).symm
  · cases d
    exact (maximum_eq_donorMax F S).trans
      (LowSeparatorRank.rankPartner_apply_self (donorField F) cutoffField S.profile).symm

theorem partner_admissible {S : State P C} (hS : F.Admissible 1 S) :
    F.Admissible 1 (partnerState F S) where
  lawfulP := hS.lawfulP
  lawfulC := hS.lawfulC
  shared := hS.shared
  futureP := hS.futureP
  futureC := hS.futureC
  cutoff := by
    change SelfVis 1 (F.maximum S)
    rw [maximum_eq_donorMax]
    rcases donorMax_cases (donorField F) S.profile with hz | ⟨d, _, hd⟩
    · rw [hz]; exact selfVis_bot 1
    · rw [← hd]; exact LowOnlyRecursiveCharts.profile_visible_one F le_rfl hS d
  low _ hm _ _ := (lt_irrefl (F.maximum S) hm).elim

/-- The existing catalogue contains both rank anchors, literal-top selected
fields included. No raw vector is identified with its canonical normalization. -/
theorem exists_anchors {S : State P C} (hS : F.Admissible 1 S) :
    ∃ a b : F.Anchor 1,
      RelativeLadderLayer.ranks (F.fields 1) a = fieldRank S.profile ∧
      RelativeLadderLayer.ranks (F.fields 1) b =
        fieldRank (LowSeparatorRank.rankPartner (donorField F) cutoffField S.profile) := by
  obtain ⟨a, ha⟩ := F.exists_rank_anchor le_rfl hS
  obtain ⟨b, hb⟩ := F.exists_rank_anchor le_rfl (partner_admissible F hS)
  exact ⟨a, b, funext ha, (funext hb).trans (congrArg fieldRank (partner_profile F S))⟩
end Partner

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right 1)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "D" => RelativeLadderLayer.carrier I.boundary hA
  (X := Field I.left I.right) (Q := F.Anchor 1)
local notation "E" => RelativeLadderLayer.rows I.boundary I.rows hA
  (field I) (F.fields 1) (proper I hB hC)
local notation "H" => RelativeLadderLayer.rungs (X := Field I.left I.right)

def originalAt (d : I.boundary.below (A, 1)) : (D).below (A, 1) :=
  ⟨RelativeLadderLayer.old I.boundary hA d.1, by rw [RelativeLadderLayer.old_index]; exact d.2⟩

include hroot in
/-- Strict comparison of the actual spare tips activates the serving source.
The source, chart and LOW instance are all derived from actual lawfulness. -/
theorem donor_top_of_separator {S : State I.left I.right}
    (hlt : donorMax (donorField F) S.profile < S.b)
    {qs qt : F.Anchor 1}
    (hqs : RelativeLadderLayer.ranks (F.fields 1) qs = fieldRank S.profile)
    (hqt : RelativeLadderLayer.ranks (F.fields 1) qt =
      fieldRank (LowSeparatorRank.rankPartner (donorField F) cutoffField S.profile))
    {q : (D).below (A, 1) → ExtOrd} (hq : RespectsSemanticsBelow E (A, 1) q)
    (hsep : q (RelativeLadderLayer.leafOccurrence I.boundary hA qt) <
      q (RelativeLadderLayer.leafOccurrence I.boundary hA qs))
    (hc : q (originalAt I F hA (privateIncl I (F.gap.cC le_rfl))) = ⊤)
    (hr : q (originalAt I F hA (privateIncl I (F.gap.rC le_rfl))) = ⊤)
    (d : I.left.scheme.below (effC n 1)) (hd : F.p d.1 = ⊤) :
    q (originalAt I F hA (donorIncl I d)) = ⊤ := by
  obtain ⟨a, τ, hτ, _, hread⟩ := RelativeLadderLayer.exists_leaf_chart I.boundary I.rows hA
    (field I) (F.fields 1) (proper I hB hC) qs hq
  let g : ℕ → ExtOrd := τ ∘ SupportLadderRows.source H
  have hg : Monotone g := hτ.mono.comp (SupportLadderRows.source_mono H)
  have he (x : (D).below (A, 1)) :
      q x = g (RelativeLadderLayer.rankIndex I.boundary hA (field I) (F.fields 1) a x.1) := by
    have hx := hread x
    change τ (SupportLadderRows.source
      (SupportLadderRows.ceiling (RelativeLadderLayer.ranks (F.fields 1))
        (SupportLadderRows.leaf (Nat.succ_pos _) a))
      (RelativeLadderLayer.rankIndex I.boundary hA (field I) (F.fields 1) a x.1)) = q x at hx
    rw [SupportLadderRows.ceiling_leaf] at hx
    exact hx.symm
  have htip (b : F.Anchor 1) : q (RelativeLadderLayer.leafOccurrence I.boundary hA b) =
      g (FiniteProfileControllers.cut H (RelativeLadderLayer.ranks (F.fields 1) a)
        (RelativeLadderLayer.ranks (F.fields 1) b)) :=
    (he _).trans (congrArg g
      ((RelativeLadderLayer.rankIndex_added I.boundary hA (field I) (F.fields 1) a
        (SupportLadderRows.leaf (Nat.succ_pos _) b)).trans
        (SupportLadderRows.index_leaf (profile := RelativeLadderLayer.ranks (F.fields 1))
          (Nat.succ_pos _) a b)))
  have hcut : FiniteProfileControllers.cut H (RelativeLadderLayer.ranks (F.fields 1) a)
      (RelativeLadderLayer.ranks (F.fields 1) qt) <
      FiniteProfileControllers.cut H (RelativeLadderLayer.ranks (F.fields 1) a)
        (RelativeLadderLayer.ranks (F.fields 1) qs) := by
    apply lt_of_not_ge
    intro hh
    exact (not_lt.mpr (hg hh)) ((htip qt).symm.trans_lt (hsep.trans_eq (htip qs)))
  rw [hqs, hqt] at hcut
  obtain ⟨hlo, hb⟩ := LowSeparatorRank.activation_of_cut_lt (donorField F) cutoffField hlt
    (Nat.le_succ _) hcut
  have hact := LowSeparatorRank.activation_of_source (donorField F) cutoffField a.val hlo hb
  have hm : F.maximum (state F a) < (state F a).b := by
    rw [maximum_eq_donorMax]
    change donorMax (donorField F) (state F a).profile < (state F a).profile cutoffField
    simpa only [state_profile, Family.fields] using hact
  have hv (e : I.right.scheme.below (effC n 1)) :
      q (originalAt I F hA (privateIncl I e)) =
        g (fieldRank (state F a).profile (Sum.inr (Sum.inl e.1))) := by
    apply (he _).trans
    apply congrArg g
    apply (RelativeLadderLayer.rankIndex_old I.boundary hA (field I) (F.fields 1) a _).trans
    change fieldRank (F.fields 1 a) (field I (I.rightFace.map e.1)) = _
    rw [← state_profile]
    exact congrArg (LadderScalarRendering.rank (values (state F a).profile))
      (field_private I F hroot (state_admissible F a) e.1)
  have hu : q (originalAt I F hA (donorIncl I d)) =
      g (fieldRank (state F a).profile (Sum.inl d.1)) := by
    apply (he _).trans
    apply congrArg g
    apply (RelativeLadderLayer.rankIndex_old I.boundary hA (field I) (F.fields 1) a _).trans
    change fieldRank (F.fields 1 a) (field I (I.leftFace.map d.1)) = _
    rw [← state_profile]
    exact congrArg (LadderScalarRendering.rank (values (state F a).profile))
      (field_donor I (state F a) d.1)
  rw [hv] at hc hr
  rw [hu]
  rcases min_le_iff.mp (LowSeparatorRank.low_min_le F (state_admissible F a) hm d.1 hd) with hh | hh
  · exact top_le_iff.mp (hc ▸ hg (rank_mono (values (state F a).profile) hh))
  · exact top_le_iff.mp (hr ▸ hg (rank_mono (values (state F a).profile) hh))

include hroot in
/-- The selected grade-one display on the actual base: both original sections
are literal, the selected tip is top, and the partner tip is the non-top donor
maximum. This is section supply, not model realization of the comparison. -/
theorem exists_separated_display {S : State I.left I.right} (hS : F.Admissible 1 S)
    (hlt : donorMax (donorField F) S.profile < S.b) :
    ∃ qs qt : F.Anchor 1,
      RelativeLadderLayer.ranks (F.fields 1) qs = fieldRank S.profile ∧
      RelativeLadderLayer.ranks (F.fields 1) qt =
        fieldRank (LowSeparatorRank.rankPartner (donorField F) cutoffField S.profile) ∧
      ∃ q : (D).below (A, 1) → ExtOrd, RespectsSemanticsBelow E (A, 1) q ∧
        (∀ d, q (originalAt I F hA d) = S.profile (field I d.1)) ∧
        q (RelativeLadderLayer.leafOccurrence I.boundary hA qt) =
          donorMax (donorField F) S.profile ∧
        q (RelativeLadderLayer.leafOccurrence I.boundary hA qs) = ⊤ := by
  obtain ⟨qs, qt, hqs, hqt⟩ := exists_anchors F hS
  let q : (D).below (A, 1) → ExtOrd := fun d =>
    RelativeLadderLayer.renderWith I.boundary hA (field I) (F.fields 1) qs S.profile ⊤ d.1
  refine ⟨qs, qt, hqs, hqt, q,
    RelativeLadderLayer.renderWith_respects I.boundary I.rows hA (field I) (F.fields 1)
      (proper I hB hC) qs S.profile (congrFun hqs) (fun _ => le_top)
      (LowOnlyRecursiveCharts.profile_visible_one F le_rfl hS) (extVisibilityReplace_top 1 1)
      (boundary_lawful I F hroot S hS), ?_, ?_, ?_⟩
  · intro d
    exact RelativeLadderLayer.renderWith_old I.boundary hA (field I) (F.fields 1)
      qs S.profile ⊤ (congrFun hqs) d.1
  · change LadderScalarRendering.level (values S.profile) ⊤
      (RelativeLadderLayer.rankIndex I.boundary hA (field I) (F.fields 1) qs
        (RelativeLadderLayer.added I.boundary hA (SupportLadderRows.leaf (Nat.succ_pos _) qt))) = _
    rw [RelativeLadderLayer.rankIndex_added]
    exact LowSeparatorRank.render_tip_partner (donorField F) cutoffField
      (RelativeLadderLayer.ranks (F.fields 1)) (Nat.succ_pos _) hlt
      (Nat.le_succ _) hqs hqt ⊤
  · change LadderScalarRendering.level (values S.profile) ⊤
      (RelativeLadderLayer.rankIndex I.boundary hA (field I) (F.fields 1) qs
        (RelativeLadderLayer.added I.boundary hA (SupportLadderRows.leaf (Nat.succ_pos _) qs))) = _
    rw [RelativeLadderLayer.rankIndex_added]
    exact LowSeparatorRank.render_tip_self (RelativeLadderLayer.ranks (F.fields 1))
      (Nat.succ_pos _) S.profile (Nat.lt_succ_self _) qs ⊤

end
end VaughtConjecture.Knight.LowOnlyPaddedRankReadback

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepRows
section _Consolidated_028

/-! # A higher installed successor over the actual padded LOW predecessor

The predecessor rendering constructs each incoming source. A fresh ceiling
leaf is installed for each member of the next native LOW catalogue. Proper
old owners above that grade and the entire padded base retain their rows.
No ambient lifting or upward admission is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepRows
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k)

abbrev grid (_P : Layer I F hroot hA hB hC k) :=
  sourceGrid (k + 1) (Fintype.card (Field I.left I.right))
abbrev ceiling (_P : Layer I F hroot hA hB hC k) :=
  CanonicalFieldLayer.ceiling (k + 1) (Field I.left I.right)

def selected (a : F.Anchor (k + 1)) : Cell P.carrier → ExtOrd :=
  P.render (Nat.le_succ k) (state F a) (state_admissible F a) (state_proper F a)
    (grid P) (ceiling P)

theorem selected_lawful (a : F.Anchor (k + 1)) :
    RespectsSemanticsBelow P.rows (A, k + 1) (fun d => selected P a d.1) := by
  apply P.lawful (Nat.le_succ k) (state F a) (state_admissible F a) (state_proper F a)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro d
  rw [state_profile]
  exact LowOnlyRecursiveCharts.anchor_bound F a d

theorem selected_bound (a : F.Anchor (k + 1)) (d : Cell P.carrier) :
    selected P a d ≤ ceiling P := by
  apply P.bound (Nat.le_succ k) (state F a) (state_admissible F a) (state_proper F a)
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro f
  rw [state_profile]
  exact LowOnlyRecursiveCharts.anchor_bound F a f

theorem selected_supported (a : F.Anchor (k + 1)) (d : Cell P.carrier) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (F.fields (k + 1) a)
      (selected P a d) := by
  simpa only [selected, state_profile] using P.supported (Nat.le_succ k) (state F a)
    (state_admissible F a) (state_proper F a) (Nat.le_succ k)
    (G := grid P) (H := ceiling P) (sourceGrid_endpoint le_rfl) d

theorem selected_agreement (a b : F.Anchor (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (F.fields (k + 1) a) (F.fields (k + 1) b) h) :
    Agree (selected P a) (selected P b) h := by
  apply P.agreement (Nat.le_succ k) (state F a) (state F b)
    (state_admissible F a) (state_admissible F b) (state_proper F a) (state_proper F b)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    hh (CanonicalFieldLayer.grid_bound _ _ hh)
  simpa only [state_profile] using hab

variable (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)
abbrev carrier := SourceLayerCarrier.scheme P.carrier (F.Anchor (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev old (d : Cell P.carrier) := SourceLayerCarrier.toCell P.carrier (F.Anchor (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (.inl d)
abbrev controller := SourceLayerCarrier.controller P.carrier (F.Anchor (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv P.carrier (F.Anchor (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))).symm

theorem member_controller (a : F.Anchor (k + 1)) :
    member P hk hnext (controller P hnext a) = a :=
  (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
    (k + 1) (Nat.succ_pos k) hnext
    (P.separated I F hroot hA hB hC (by omega))).symm_apply_apply a

def lower (a : F.Anchor (k + 1)) (d : Cell (carrier P hnext)) : ExtOrd :=
  match SourceLayerCarrier.toOcc P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d with
  | .inl x => selected P a x
  | .inr _ => ⊥

theorem lower_old (a : F.Anchor (k + 1)) (d : Cell P.carrier) :
    lower P hnext a (old P hnext d) = selected P a d := by
  simp only [lower, old, SourceLayerCarrier.toOcc_toCell]

include hk in
theorem old_not_full (d : Cell P.carrier) :
    (carrier P hnext).cell (old P hnext d) ≠ (A, k + 1) :=
  SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _
    (P.separated I F hroot hA hB hC (by omega)) d

def data : ScopedSourcePrefixLayer.Data (carrier P hnext) (k + 1) (Field I.left I.right) where
  base := SeparatedSourceLayerCarrier.base P.carrier (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega)) P.rows
  separated c hc := by
    obtain ⟨d, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact P.separated I F hroot hA hB hC (by omega) d
  grid := grid P
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling P
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound _ _ hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := F.fields (k + 1) (member P hk hnext c)
  lower c := lower P hnext (member P hk hnext c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [lower_old]
    exact selected_bound P _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
      P.rows x _).mpr
    have hx : GradedLe (P.carrier.cell x) (A, k + 1) :=
      ⟨P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      lower_old, CellScheme.below.mono] using (selected_lawful P _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [lower_old] using selected_agreement P _ _ hh hag x

abbrev rows := (data P hk hnext).rows
abbrev source (a : F.Anchor (k + 1)) := (data P hk hnext).profile (controller P hnext a)

theorem source_old (a : F.Anchor (k + 1)) (d : Cell P.carrier) :
    source P hk hnext a (old P hnext d) = selected P a d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _ (old_not_full P hk hnext d)]
  change lower P hnext (member P hk hnext (controller P hnext a)) _ = _
  rw [member_controller, lower_old]

theorem source_new (a b : F.Anchor (k + 1)) :
    source P hk hnext a (controller P hnext b).1 =
      cut (grid P) (F.fields (k + 1) a) (F.fields (k + 1) b) := by
  change (data P hk hnext).profile _ _ = _
  rw [ScopedSourcePrefixLayer.Data.profile_new]
  simp only [data, member_controller]

theorem source_lawful (a : F.Anchor (k + 1)) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => source P hk hnext a d.1) := (data P hk hnext).profile_respects _

theorem source_supported (a : F.Anchor (k + 1)) (d : Cell (carrier P hnext)) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (F.fields (k + 1) a)
      (source P hk hnext a d) := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · change OrbitPrefixSupport.Supported _ _ _ ((data P hk hnext).profile _ d)
    rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ (k + 1)).1 from rfl,
      ScopedSourcePrefixLayer.Data.profile_new]
    exact Or.inr (Or.inl (cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_supported P a x

theorem source_short (a : F.Anchor (k + 1)) (d : Cell (carrier P hnext)) :
    Short (k + 1) (source P hk hnext a d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short _ _ hh)
    (LowOnlyRecursiveCharts.anchor_short F a) (source_supported P hk hnext a d)

theorem source_bound (a : F.Anchor (k + 1)) (d : Cell (carrier P hnext)) :
    source P hk hnext a d ≤ ceiling P := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_bound _ d (congrArg Prod.snd hd).le
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_bound P a x

theorem source_agreement (a b : F.Anchor (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (F.fields (k + 1) a) (F.fields (k + 1) b) h) :
    Agree (source P hk hnext a) (source P hk hnext b) h := by
  intro d
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_prefix hh
      (by simpa only [data, member_controller] using hab)
      ⟨d, hd.symm ▸ GradedLe.refl _⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [source_old] using selected_agreement P a b hh hab x

theorem inherited_row (c : Cell P.carrier) (d : P.carrier.below (P.carrier.cell c)) :
    (rows P hk hnext).E (old P hnext c) (ownerEquiv P hk hnext c d) = P.rows.E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _ (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem old_respects (c : Cell P.carrier) (p : Cell (carrier P hnext) → ExtOrd) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (old P hnext c))
      (fun d => p d.1) ↔
      RespectsSemanticsBelow P.rows (P.carrier.cell c) (fun d => p (old P hnext d.1)) := by
  rw [(data P hk hnext).old_respects_iff (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_respects_iff P.carrier (F.Anchor (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega)) P.rows c _

theorem consistent : (rows P hk hnext).IsConsistent := by
  apply (data P hk hnext).consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
    (k + 1) (Nat.succ_pos k) hnext c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (F.Anchor (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega)) P.rows x _).mpr
  have he : (data P hk hnext).base.E (old P hnext x) ∘ ownerEquiv P hk hnext x = P.rows.E x :=
    funext (SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x)
  rw [he]
  exact P.consistent x

end
end VaughtConjecture.Knight.LowOnlyPaddedStepRows

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepRendering
section _Consolidated_029

/-! # Returning the padded LOW rendering invariant after a higher step

The long padded base uses exact table decoding. Higher full-scope owners use
their proved native short rows. The successor recovers the same incoming
renderer contract on its actual installed output, without lifting premises.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepRendering
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder LowOnlyPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison LowOnlyPaddedStepRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

abbrev baseMap (d : Cell (base I F hroot hA hB hC)) := old P hnext (P.baseMap d)

theorem base_index (d : Cell (base I F hroot hA hB hC)) :
    (carrier P hnext).cell (baseMap P hnext d) = (base I F hroot hA hB hC).cell d :=
  (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (P.base_index d)

theorem base_row (c : Cell (base I F hroot hA hB hC))
    (d : (base I F hroot hA hB hC).below ((base I F hroot hA hB hC).cell c)) :
    (rows P hk hnext).E (baseMap P hnext c)
      ⟨baseMap P hnext d.1, by simpa only [base_index] using d.2⟩ =
        (baseRows I F hroot hA hB hC).E c d :=
  (inherited_row P hk hnext (P.baseMap c)
    ⟨P.baseMap d.1, by simpa only [P.base_index] using d.2⟩).trans (P.base_row c d)

theorem base_respects (c : Cell (base I F hroot hA hB hC))
    (p : Cell (carrier P hnext) → ExtOrd) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (baseMap P hnext c))
      (fun d => p d.1) ↔
      RespectsSemanticsBelow (baseRows I F hroot hA hB hC)
        ((base I F hroot hA hB hC).cell c) (fun d => p (baseMap P hnext d.1)) :=
  (old_respects P hk hnext (P.baseMap c) p).trans
    (P.base_respects c (fun d => p (old P hnext d)))

include hk in
theorem cell_cases (d : Cell (carrier P hnext)) :
    (∃ c, d = baseMap P hnext c) ∨
      (carrier P hnext).scope d = A ∧ 2 ≤ (carrier P hnext).grade d ∧
        (carrier P hnext).grade d ≤ k + 1 := by
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration P.carrier (F.Anchor (k + 1))
    (k + 1) (Nat.succ_pos k) hnext).surjective d
  rcases x with x | a
  · rcases P.cases x with ⟨c, rfl⟩ | ⟨hs, hl, hu⟩
    · exact Or.inl ⟨c, rfl⟩
    · have he := SourceLayerCarrier.cell_toCell P.carrier (F.Anchor (k + 1))
        (k + 1) (Nat.succ_pos k) hnext (.inl x)
      exact Or.inr ⟨(congrArg Prod.fst he).trans hs,
        hl.trans_eq (congrArg Prod.snd he).symm,
        (congrArg Prod.snd he).le.trans (hu.trans (Nat.le_succ k))⟩
  · have he := SourceLayerCarrier.cell_toCell P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (.inr a)
    exact Or.inr ⟨congrArg Prod.fst he,
      (show 2 ≤ k + 1 by omega).trans_eq (congrArg Prod.snd he).symm,
      (congrArg Prod.snd he).le⟩

theorem higher_short (c : Cell (carrier P hnext)) (hc : (carrier P hnext).scope c = A)
    (hg : 2 ≤ (carrier P hnext).grade c)
    (d : (carrier P hnext).below ((carrier P hnext).cell c)) :
    Short ((carrier P hnext).grade c) ((rows P hk hnext).E c d) := by
  by_cases he : (carrier P hnext).cell c = (A, k + 1)
  · let a := member P hk hnext ⟨c, he⟩
    have ha : controller P hnext a = ⟨c, he⟩ :=
      (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
        (k + 1) (Nat.succ_pos k) hnext
        (P.separated I F hroot hA hB hC (by omega))).apply_symm_apply _
    have hr := (data P hk hnext).row_new ⟨c, he⟩ d
    rw [hr, show (carrier P hnext).grade c = k + 1 from congrArg Prod.snd he]
    simpa only [source, ha] using source_short P hk hnext a d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext c he
    obtain ⟨e, rfl⟩ := (ownerEquiv P hk hnext x).surjective d
    rw [inherited_row]
    have hi := SourceLayerCarrier.cell_toCell P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (.inl x)
    change Short ((carrier P hnext).grade (old P hnext x)) _
    rw [show (carrier P hnext).grade (old P hnext x) = P.carrier.grade x from
      congrArg Prod.snd hi]
    exact P.higher_short x ((congrArg Prod.fst hi).symm.trans hc)
      (hg.trans_eq (congrArg Prod.snd hi)) e

variable {j : ℕ} (hj : k + 1 ≤ j) (S : State I.left I.right)
  (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)

def normalized : F.Anchor (k + 1) :=
  LowOnlyRecursiveCoverage.normalizedAnchor F (Nat.succ_pos k) hj hS hp

theorem normalized_fields : F.fields (k + 1) (normalized hj S hS hp) =
    PairedSlotEncoding.normalize (k + 1) S.profile :=
  LowOnlyRecursiveCoverage.normalizedAnchor_fields F (Nat.succ_pos k) hj hS hp

def birth : F.Anchor 1 := P.birth (Nat.le_succ k) (state F (normalized hj S hS hp))
  (state_admissible F _) (state_proper F _)

theorem birth_ranks (d : Field I.left I.right) :
    RelativeLadderLayer.ranks (F.fields 1) (birth P hj S hS hp) d =
      LadderScalarRendering.fieldRank S.profile d := by
  rw [birth, P.birth_ranks, state_profile, normalized_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize (k + 1) S.profile hp d

def render (G : Finset ExtOrd) (H : ExtOrd) (d : Cell (carrier P hnext)) : ExtOrd :=
  PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
    (source P hk hnext (normalized hj S hS hp) d)

variable {G : Finset ExtOrd} {H : ExtOrd}

theorem render_base (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (d : Cell (base I F hroot hA hB hC)) :
    render P hk hnext hj S hS hp G H (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (F.fields 1) (birth P hj S hS hp) S.profile H d := by
  unfold render baseMap
  rw [source_old]
  unfold selected
  have he := P.render_base (Nat.le_succ k) (state F (normalized hj S hS hp))
    (state_admissible F _) (state_proper F _) (G := grid P) (H := ceiling P)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F _ f) d
  refine (congrArg (PairedSlotDecoder.decode (k + 1)
    (PairedSlotEncoding.values S.profile) G H) he).trans ?_
  change PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
    (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (F.fields 1)
      (birth P hj S hS hp) (state F (normalized hj S hS hp)).profile (ceiling P) d) = _
  rw [state_profile, normalized_fields]
  exact RelativeLadderLayer.renderWith_decode_normalized I.boundary (by omega)
    (field I) (F.fields 1) (k + 1) _ S.profile hp hG hH (decode_reserved_ceiling hH hb) d

theorem render_base_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (c : Cell (base I F hroot hA hB hC))
    (hc : (base I F hroot hA hB hC).grade c ≤ j) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (baseMap P hnext c))
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  apply (base_respects P hk hnext c _).mpr
  simp only [render_base P hk hnext hj S hS hp hG hH hb]
  have ht := RelativeLadderLayer.renderWith_respects I.boundary I.rows (by omega : 0 < A.card)
    (field I) (F.fields 1) (proper I hB hC) (birth P hj S hS hp) S.profile
    (birth_ranks P hj S hS hp) hb (LowOnlyRecursiveCharts.profile_visible_one F (by omega) hS)
    (hH.mono (Nat.succ_pos k)) (LowOnlyOrderedSources.boundary_lawful_at I F hroot j S hS)
  exact ht.mono ⟨(base I F hroot hA hB hC).isPlan.subset_of_mem
    ((base I F hroot hA hB hC).scope_mem_plan c), hc⟩

theorem render_native_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  have hr := source_lawful P hk hnext (normalized hj S hS hp)
  have hν := PairedSlotDecoder.decode_witness (S := PairedSlotEncoding.values S.profile) hG hH
  apply map_respects_of_short_or_local hr (fun d => d.2.2) hν
  intro c
  rcases cell_cases P hk hnext c.1 with ⟨b, he⟩ | ⟨hs, hl, _⟩
  · right
    have hb' : (base I F hroot hA hB hC).grade b ≤ j := by
      have hc : (carrier P hnext).grade c.1 ≤ j := c.2.2.trans hj
      simpa only [he, CellScheme.grade, base_index] using hc
    have hrb := render_base_lawful P hk hnext hj S hS hp hG hH hb b hb'
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hrb.locality ⟨baseMap P hnext b, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hs hl)

theorem render_lawful (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows P hk hnext) (A, j)
      (fun d => render P hk hnext hj S hS hp G H d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  rcases cell_cases P hk hnext c.1 with ⟨b, he⟩ | ⟨_, _, hu⟩
  · have hb' : (base I F hroot hA hB hC).grade b ≤ j := by
      simpa only [he, CellScheme.grade, base_index] using c.2.2
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact render_base_lawful P hk hnext hj S hS hp hG hH hb b hb'
  · exact (render_native_lawful P hk hnext hj S hS hp hG hH hb).mono
      ⟨(carrier P hnext).isPlan.subset_of_mem ((carrier P hnext).scope_mem_plan c.1), hu⟩

theorem render_bound (hH : SelfVis (k + 1) H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell (carrier P hnext)) : render P hk hnext hj S hS hp G H d ≤ H := by
  apply PairedSlotDecoder.decode_le hH
  intro a ha
  obtain ⟨f, hf⟩ := PairedSlotEncoding.mem_values.mp ha
  simpa only [hf] using hb f

theorem render_supported {l : ℕ} (hl : k + 1 ≤ l) (hH : H ∈ G)
    (d : Cell (carrier P hnext)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile
      (render P hk hnext hj S hS hp G H d) := PairedSlotDecoder.decode_supported hl hH _

theorem render_agreement {T : State I.left I.right} (hT : F.Admissible j T)
    (ht : ∀ d, T.profile d ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hh : h ∈ G) (hhH : h ≤ H) (hab : Agree S.profile T.profile h) :
    Agree (render P hk hnext hj S hS hp G H) (render P hk hnext hj T hT ht G H) h := by
  obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ := exists_common_cut hG hH hH hh hhH hhH hp ht hab
  have he' : Agree (F.fields (k + 1) (normalized hj S hS hp))
      (F.fields (k + 1) (normalized hj T hT ht)) e := by
    rw [normalized_fields, normalized_fields]
    exact he
  exact Agree.decode (source_agreement P hk hnext _ _ heG he')
    (PairedSlotDecoder.decode_witness hG hH).mono (PairedSlotDecoder.decode_witness hG hH).mono
    hpe hqe (fun _ _ => hcompare _)

theorem render_ceiling (hH : SelfVis (k + 1) H) (hb : ∀ d, S.profile d ≤ H) :
    render P hk hnext hj S hS hp G H (controller P hnext (normalized hj S hS hp)).1 = H := by
  unfold render source
  rw [ScopedSourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hH hb

theorem render_ceiling_at (_hG : ∀ z ∈ G, SelfVis (k + 1) z) (hH : SelfVis (k + 1) H)
    (hb : ∀ d, S.profile d ≤ H) (i : ℕ) (hi : 1 ≤ i) (hik : i ≤ k + 1) :
    ∃ c : Cell (carrier P hnext), (carrier P hnext).cell c = (A, i) ∧
      render P hk hnext hj S hS hp G H c = H := by
  by_cases he : i = k + 1
  · subst i
    exact ⟨_, (controller P hnext (normalized hj S hS hp)).2,
      render_ceiling P hk hnext hj S hS hp hH hb⟩
  · have hil : i ≤ k := by omega
    obtain ⟨c, hc, hv⟩ := P.ceiling_at (Nat.le_succ k) (state F (normalized hj S hS hp))
      (state_admissible F _) (state_proper F _)
      (fun z (hz : z ∈ grid P) => (sourceGrid_visible hz).mono (Nat.le_succ k))
      ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
      (fun d => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F _ d) i hi hil
    refine ⟨old P hnext c, (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans hc, ?_⟩
    unfold render
    rw [source_old]
    change PairedSlotDecoder.decode (k + 1) (PairedSlotEncoding.values S.profile) G H
      (P.render _ _ _ _ _ _ c) = H
    exact (congrArg (PairedSlotDecoder.decode (k + 1)
      (PairedSlotEncoding.values S.profile) G H) hv).trans (decode_reserved_ceiling hH hb)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepRendering

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.LowOnlyPaddedIteration
section _Consolidated_030

/-! # Iterated actual padded LOW rows and incoming renderings

Each successor returns the invariant it consumes. Starting at the unchanged
checked grade-two carrier therefore constructs the actual one-scope rows and
renderings through every available finite height. This is not a bountifulness
or model-receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedIteration
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder LowOnlyPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}

def successor (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card) :
    Layer I F hroot hA hB hC (k + 1) where
  carrier := LowOnlyPaddedStepRows.carrier P hnext
  rows := LowOnlyPaddedStepRows.rows P hk hnext
  consistent := LowOnlyPaddedStepRows.consistent P hk hnext
  baseMap := LowOnlyPaddedStepRendering.baseMap P hnext
  base_mono := (SourceLayerCarrier.old_order _ _ _ _ _).comp P.base_mono
  base_index := LowOnlyPaddedStepRendering.base_index P hnext
  base_row := LowOnlyPaddedStepRendering.base_row P hk hnext
  base_respects := LowOnlyPaddedStepRendering.base_respects P hk hnext
  cases := LowOnlyPaddedStepRendering.cell_cases P hk hnext
  higher_short := LowOnlyPaddedStepRendering.higher_short P hk hnext
  render := LowOnlyPaddedStepRendering.render P hk hnext
  birth := LowOnlyPaddedStepRendering.birth P
  birth_ranks := LowOnlyPaddedStepRendering.birth_ranks P
  render_base := LowOnlyPaddedStepRendering.render_base P hk hnext
  lawful := LowOnlyPaddedStepRendering.render_lawful P hk hnext
  bound := LowOnlyPaddedStepRendering.render_bound P hk hnext
  supported := LowOnlyPaddedStepRendering.render_supported P hk hnext
  agreement {_j} hj S _T hS hT hp ht :=
    LowOnlyPaddedStepRendering.render_agreement P hk hnext hj S hS hp hT ht
  ceiling_at := LowOnlyPaddedStepRendering.render_ceiling_at P hk hnext

variable (I F hroot hA hB hC)

/-- Closed finite recursion: no layer-readiness or source-lawfulness premise. -/
def build : (t : ℕ) → t + 2 ≤ A.card → Layer I F hroot hA hB hC (t + 2)
  | 0, _ => initial I F hroot hA hB hC
  | t + 1, ht => successor (build t (by omega)) (by omega) (by omega)

theorem build_zero (ht : 0 + 2 ≤ A.card) :
    build I F hroot hA hB hC 0 ht = initial I F hroot hA hB hC := rfl

theorem build_plan (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I F hroot hA hB hC t ht).carrier.plan = I.boundary.plan := by
  induction t with
  | zero => rfl
  | succ t ih => exact ih (by omega)

theorem build_consistent (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I F hroot hA hB hC t ht).rows.IsConsistent :=
  (build I F hroot hA hB hC t ht).consistent

/-- A later step keeps every row of the preceding actual output, not only
the original boundary or its selected displays. -/
theorem build_inherited_row (t : ℕ) (ht : (t + 1) + 2 ≤ A.card)
    (c : Cell (build I F hroot hA hB hC t (by omega)).carrier)
    (d : (build I F hroot hA hB hC t (by omega)).carrier.below
      ((build I F hroot hA hB hC t (by omega)).carrier.cell c)) :
    (build I F hroot hA hB hC (t + 1) ht).rows.E
      (LowOnlyPaddedStepRows.old (build I F hroot hA hB hC t (by omega)) (by omega) c)
      (LowOnlyPaddedStepRows.ownerEquiv (build I F hroot hA hB hC t (by omega))
        (by omega) (by omega) c d) =
      (build I F hroot hA hB hC t (by omega)).rows.E c d :=
  LowOnlyPaddedStepRows.inherited_row _ _ _ c d

theorem build_render_lawful (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, j)
      (fun d => (build I F hroot hA hB hC t ht).render hj S hS hp G H d.1) :=
  (build I F hroot hA hB hC t ht).lawful hj S hS hp hG hH hb

theorem build_original_readback (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ d, S.profile d ≤ H) (d : Cell I.boundary) :
    (build I F hroot hA hB hC t ht).render hj S hS hp G H
      ((build I F hroot hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) d)) = S.profile (field I d) :=
  Layer.original_readback I F hroot hA hB hC _ hj S hS hp hG hH hb d

/-- Grade three and grade four use the same successor, without a separate
carrier or a supplied section contract. -/
def gradeThree (ht : 3 ≤ A.card) : Layer I F hroot hA hB hC 3 :=
  build I F hroot hA hB hC 1 ht

def gradeFour (ht : 4 ≤ A.card) : Layer I F hroot hA hB hC 4 :=
  build I F hroot hA hB hC 2 ht

end
end VaughtConjecture.Knight.LowOnlyPaddedIteration

end

end _Consolidated_030
