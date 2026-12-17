/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer118
public import VaughtConjecture.Layer123

/-!
# `VaughtConjecture.Layer124`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthBaseSupply
section _Consolidated_001

/-! # Independent physical supply on the growth padded base

As in `LowOnlyGradeOneSupply`, terminal insertion retains complete field ranks,
then the actual numerical table is rendered on the installed anchor. Long-row
lawfulness is proved directly, not by positive-cap transport at bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd CappedDonor.Ref CanonicalPairedInverse
open LadderScalarRendering ReceivingCatalogueRanks
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem exists_rank_anchor {j : ℕ} (hj : 1 ≤ j) {S : State DA DQ}
    (hs : Admitted X j S) :
    ∃ a : Catalogue X j, ∀ d, fieldRank a.val d = fieldRank S.profile d := by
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
  have hs₀ : Admitted X j S₀ :=
    hs.map X (capWitness hv hb) hj (capWitness_reflects_bottom hb)
  have hp : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun h => ofOrd_ne_top _ (min_eq_top.mp h).2
  have hi (d) : collapseBlock l (min (S.profile d) β) = S.profile d :=
    collapseBlock_min (ofOrd_le_ofOrd.mpr le_self_add) (S.profile_lt_freshFloor 0 d)
  have hc := collapseBlock_witness j hl
  have hr (d) : fieldRank S₀.profile d = fieldRank S.profile d := by
    have he : S₀.profile = fun d => min (S.profile d) β := funext (State.profile_map _ S)
    rw [he]
    exact fieldRank_of_leftInverse S.profile (fun _ _ h => min_le_min_right _ h)
      hc.mono (min_bot_left _) hc.bot hi d
  let U := S₀.normalize j
  refine ⟨⟨U.profile, normalize_inventory j hp, U, normalize_admitted X hj hs₀, rfl⟩, ?_⟩
  intro d
  have he : U.profile = PairedSlotEncoding.normalize j S₀.profile :=
    funext (State.profile_normalize j S₀)
  exact (congrArg (fun p => fieldRank p d) he).trans
    ((fieldRank_normalize j S₀.profile hp d).trans (hr d))

end
end VaughtConjecture.Knight.Growth

namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth RelativeLadderLayer
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev scheme := carrier I.boundary hA
  (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)
abbrev semantics := rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)

def privateIncl (d : I.right.scheme.below (Finset.univ, 1)) : I.boundary.below (A, 1) :=
  ⟨I.rightFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.rightFace.index d.1)).le.trans d.2.2⟩

def donorIncl (d : I.left.scheme.below (Finset.univ, 1)) : I.boundary.below (A, 1) :=
  ⟨I.leftFace.map d.1,
    I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.leftFace.index d.1)).le.trans d.2.2⟩

def oldAt (d : I.boundary.below (A, 1)) : (scheme I X hA).below (A, 1) :=
  ⟨old I.boundary hA d.1, by rw [old_index]; exact d.2⟩
abbrev privateAt (d : I.right.scheme.below (Finset.univ, 1)) := oldAt I X hA (privateIncl I d)
abbrev donorAt (d : I.left.scheme.below (Finset.univ, 1)) := oldAt I X hA (donorIncl I d)

/-- Even inherited owners above grade one keep their entire original row. -/
theorem inherited_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (semantics I X hA hB hC).E (old I.boundary hA c)
      (ownerEquiv I.boundary hA (proper I hB hC) c d) = I.rows.E c d :=
  RelativeLadderLayer.inherited_row _ _ _ _ _ _ c d

def renderingAnchor (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S) :
    Catalogue X 1 := (exists_rank_anchor X (by decide : 1 ≤ 1) hs).choose

theorem renderingAnchor_rank (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (f : Field I.right.scheme I.left.scheme) :
    LadderScalarRendering.fieldRank (renderingAnchor I X S hs).val f =
      LadderScalarRendering.fieldRank S.profile f :=
  (exists_rank_anchor X (by decide : 1 ≤ 1) hs).choose_spec f

/-- The ceiling-filled complete table, including spare and foreign rungs. -/
def render (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S) (β : ExtOrd) :
    Cell (scheme I X hA) → ExtOrd :=
  renderWith I.boundary hA (field I) (fields I X) (renderingAnchor I X S hs) S.profile β

theorem render_old (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (β : ExtOrd) (d : Cell I.boundary) :
    render I X hA S hs β (old I.boundary hA d) = S.profile (field I d) :=
  renderWith_old _ _ _ _ _ _ _ (renderingAnchor_rank I X S hs) d

include T in
theorem render_lawful (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    {β : ExtOrd} (hβ : ∀ f, S.profile f ≤ β) (hv : SelfVis 1 β) :
    RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1)
      (fun d => render I X hA S hs β d.1) :=
  renderWith_respects _ _ _ _ _ _ _ _ (renderingAnchor_rank I X S hs)
    hβ hs.visible hv (boundary_lawful I X T hs)

theorem render_bound (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    {β : ExtOrd} (hβ : ∀ f, S.profile f ≤ β) (d : Cell (scheme I X hA)) :
    render I X hA S hs β d ≤ β := renderWith_bound _ _ _ _ _ _ hβ d

theorem render_supported (S : State I.right.scheme I.left.scheme) (hs : Admitted X 1 S)
    (β : ExtOrd) (d : Cell (scheme I X hA)) :
    render I X hA S hs β d = ⊥ ∨
      (∃ f, render I X hA S hs β d = S.profile f) ∨ render I X hA S hs β d = β :=
  renderWith_supported _ _ _ _ _ _ _ d

/-- Agreement is at fixed outer ceiling and every physical coordinate. No
cross-grade exact restriction or upward admission is asserted. -/
theorem render_prefix {S U : State I.right.scheme I.left.scheme}
    (hs : Admitted X 1 S) (hu : Admitted X 1 U) {β γ : ExtOrd}
    (hS : ∀ f, S.profile f ≤ β) (hU : ∀ f, U.profile f ≤ β) (hγ : γ ≤ β)
    (hag : ∀ f, min (S.profile f) γ = min (U.profile f) γ)
    (d : Cell (scheme I X hA)) :
    min (render I X hA S hs β d) γ = min (render I X hA U hu β d) γ :=
  renderWith_agreement _ _ _ _ (renderingAnchor_rank I X S hs)
    (renderingAnchor_rank I X U hu) hS hU hγ hag d

include T in
theorem exists_physical_section {S : State I.right.scheme I.left.scheme}
    (hs : Admitted X 1 S) :
    ∃ w : (scheme I X hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d : I.boundary.below (A, 1), w (oldAt I X hA d) = S.profile (field I d.1) := by
  obtain ⟨a, ha⟩ := exists_rank_anchor X (by decide : 1 ≤ 1) hs
  refine ⟨fun d => renderWith I.boundary hA (field I) (fields I X) a S.profile ⊤ d.1,
    renderWith_respects I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)
      a S.profile ha (fun _ => le_top) hs.visible (extVisibilityReplace_top 1 1)
      (boundary_lawful I X T hs), ?_⟩
  intro d
  exact renderWith_old I.boundary hA (field I) (fields I X) a S.profile ⊤ ha d.1

include T in
theorem private_bottom_supply {p : I.right.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (Finset.univ, 1) p) :
    ∃ w, RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d, w (privateAt I X hA d) = p d := by
  obtain ⟨S, hs, he, _, _, _⟩ := T.private_all (zero_admitted X 1) hp
    (selfVis_bot 1) (fun _ => by simp)
  obtain ⟨w, hw, hr⟩ := exists_physical_section I X T hA hB hC hs
  exact ⟨w, hw, fun d => (hr (privateIncl I d)).trans
    ((field_private I X T hs d.1).trans (he d))⟩

include T in
theorem donor_bottom_supply (hN : 1 < X.req.N)
    {p : I.left.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (Finset.univ, 1) p) :
    ∃ w, RespectsSemanticsBelow (semantics I X hA hB hC) (A, 1) w ∧
      ∀ d, w (donorAt I X hA d) = p d := by
  obtain ⟨S, hs, he, _, _, _⟩ := T.donor_before hN (zero_admitted X 1) hp
    (selfVis_bot 1) (fun _ => by simp)
  obtain ⟨w, hw, hr⟩ := exists_physical_section I X T hA hB hC hs
  exact ⟨w, hw, fun d => (hr (donorIncl I d)).trans
    ((field_donor I S d.1).trans (he d))⟩

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthHigherSources
section _Consolidated_002

/-! # Lawful growth boundary sources at every present cutoff

Extend the grade-one boundary argument to the whole currently present original
boundary. Only the proof's temporary zero tails are discarded: all future
fields remain in the actual catalogue vector. Normalization is used downward,
never to admit a source at a higher cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherSources
open Transform Value ExtOrd Growth GrowthOrderedBase
noncomputable section

section Catalogue
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

instance (j : ℕ) : Fintype (Catalogue X j) := Fintype.ofFinite _

abbrev fields (j : ℕ) (a : Catalogue X j) : Field DA DQ → ExtOrd := a.val

theorem anchor_proper {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    fields X j a f ≠ ⊤ := a.property.1.2 f

theorem anchor_bound {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    fields X j a f ≤ CanonicalFieldLayer.ceiling j (Field DA DQ) := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem anchor_short {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    SharpWitnessComposition.Short j (fields X j a f) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 f

theorem anchor_visible_one {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    SelfVis 1 (fields X j a f) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change SelfVis 1 (a.val f)
  rw [← he]
  exact hs.visible f

/-- The state is admitted at its own cutoff. No upward admission is used. -/
def state {j : ℕ} (a : Catalogue X j) : State DA DQ := State.ofProfile a.val

theorem state_eq_chosen {j : ℕ} (a : Catalogue X j) :
    state X a = a.property.2.choose := by
  apply State.profile_injective
  exact (State.profile_ofProfile a.val).trans a.property.2.choose_spec.2.symm

theorem state_admitted {j : ℕ} (a : Catalogue X j) :
    Admitted X j (state X a) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  have hs : state X a = S := State.profile_injective
    ((State.profile_ofProfile a.val).trans he.symm)
  exact hs.symm ▸ hS

theorem state_profile {j : ℕ} (a : Catalogue X j) :
    (state X a).profile = fields X j a := State.profile_ofProfile a.val

theorem state_proper {j : ℕ} (a : Catalogue X j) (f : Field DA DQ) :
    (state X a).profile f ≠ ⊤ := by
  rw [state_profile]
  exact anchor_proper X a f

def normalized {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    (S : State DA DQ) (hs : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) :
    Catalogue X i := normalizedMember X hi (hs.down X hij) hp

theorem normalized_fields {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    (S : State DA DQ) (hs : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) :
    fields X i (normalized X hi hij S hs hp) = PairedSlotEncoding.normalize i S.profile :=
  funext (State.profile_normalize i S)

end Catalogue

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)

include T in
theorem boundary_lawful_at {j : ℕ} {S : State I.right.scheme I.left.scheme} (hs : Admitted X j S) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (fun d : I.left.scheme.below (Finset.univ, j) => S.donorValues d.1)
  let v := CellScheme.zeroAbove
    (fun d : I.right.scheme.below (Finset.univ, j) => S.privateValues d.1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ j
    · have he : I.right.scheme.grade (I.shared.g i) ≤ j := hg ▸ hd
      rw [show u (I.shared.f i) = S.donorValues (I.shared.f i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.privateValues (I.shared.g i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, he⟩]
      exact shared I X T hs i
    · exact (CellScheme.zeroAbove_high _ hd).trans
        (CellScheme.zeroAbove_high _ (hg ▸ hd)).symm
  have hl := (I.paste_respects hs.donor_lawful.zeroAbove
    hs.private_lawful.zeroAbove hshared).toBelow (A, j)
  have he : (fun d : I.boundary.below (A, j) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ j := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.leftFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_left _ _ c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.left.scheme.below (Finset.univ, j) => S.donorValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ j := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.rightFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_right _ _ (shared I X T hs) c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.right.scheme.below (Finset.univ, j) => S.privateValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

include T in
theorem anchor_lawful_at {j : ℕ} (a : Catalogue X j) :
    RespectsSemanticsBelow I.rows (A, j)
      (fun d => fields X j a (field I d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  change RespectsSemanticsBelow I.rows (A, j) (fun d => a.val (field I d.1))
  rw [← he]
  exact boundary_lawful_at I X T hs

end
end VaughtConjecture.Knight.GrowthHigherSources

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedSuccessor
section _Consolidated_003

/-! # The installed second growth layer over the checked padded base

Specialize the existing weighted installer to ceiling leaves indexed by the
complete grade-two growth catalogue. Downward normalization supplies the
birth anchor, while the numerical source remains the original grade-two
vector. Original-owner lawfulness and whole-coordinate agreement are derived
from the actual boundary and rank renderer.

The construction follows the checked LOW initializer, without changing LOW,
the growth relation, or the padded base. This is consistency and selected
source lawfulness at one scope, not bountifulness or mixed-scope iteration.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedSuccessor
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open SourcePrefixRows PairedSlotComparison
noncomputable section

section Anchors
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

def baseAnchor (a : Catalogue X 2) : Catalogue X 1 :=
  normalized X (by decide) (by decide : 1 ≤ 2)
    (state X a) (state_admitted X a) (state_proper X a)

theorem baseAnchor_fields (a : Catalogue X 2) :
    fields X 1 (baseAnchor X a) = PairedSlotEncoding.normalize 1 (fields X 2 a) := by
  rw [baseAnchor, normalized_fields, state_profile]

theorem baseAnchor_ranks (a : Catalogue X 2) (d : Field DA DQ) :
    RelativeLadderLayer.ranks (fields X 1) (baseAnchor X a) d =
      LadderScalarRendering.fieldRank (fields X 2 a) d := by
  change LadderScalarRendering.fieldRank (fields X 1 (baseAnchor X a)) d = _
  rw [baseAnchor_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize 1 a.val a.property.1.2 d

end Anchors

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def input : LadderWeightedSuccessor.Input
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1) (U := Catalogue X 2) (V := Empty)
    I.boundary where
  sem := I.rows
  proper := proper I hB hC
  height := hA
  field := field I
  fields := fields X 1
  birth := GrowthOrderedBase.anchor_lawful I X T
  anchor := baseAnchor X
  upper := fields X 2
  rank_match := baseAnchor_ranks X
  incoming := anchor_lawful_at I X T
  visible := anchor_visible_one X
  grid := RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2
  bot_mem := sourceGrid_bot _ _
  ceiling := RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hz := CanonicalFieldLayer.grid_bound _ _ hz
  grid_visible _ hz := sourceGrid_visible hz
  bounded := anchor_bound X
  nodeField v := Empty.elim v
  node_visible _ v := Empty.elim v

abbrev carrier := (input I X T hA hB hC).carrier
abbrev rows := (input I X T hA hB hC).rows
abbrev source := (input I X T hA hB hC).source
abbrev old := (input I X T hA hB hC).old
abbrev leaf (a : Catalogue X 2) := (input I X T hA hB hC).added (a, none)
abbrev original (d : Cell I.boundary) := old I X T hA hB hC
  (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

/-- The entire checked padded semantics is the literal predecessor. -/
theorem lower_rows_literal : (input I X T hA hB hC).lowerRows =
    RelativeLadderLayer.rows I.boundary I.rows (by omega : 0 < A.card)
      (field I) (fields X 1) (proper I hB hC) := rfl

/-- The predecessor is KVC's checked growth base, not an equivalent new carrier. -/
theorem lower_eq_checked_base : (input I X T hA hB hC).lower =
    GrowthOrderedBase.scheme I X (by omega : 0 < A.card) := rfl

theorem lower_rows_eq_checked_base : (input I X T hA hB hC).lowerRows =
    GrowthOrderedBase.semantics I X (by omega : 0 < A.card) hB hC := rfl

/-- Every new occurrence is a ceiling leaf, not a weighted node. -/
theorem cell_cases (d : Cell (carrier I X T hA hB hC)) :
    (∃ x, d = old I X T hA hB hC x) ∨
      ∃ a, d = leaf I X T hA hB hC a := by
  let J := input I X T hA hB hC
  obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA).surjective d
  change SourceLayerCarrier.toCell _ _ _ _ _ x = d at hx
  rcases x with x | ⟨a, v⟩
  · exact Or.inl ⟨x, hx.symm⟩
  · cases v with
    | none => exact Or.inr ⟨a, hx.symm⟩
    | some v => exact Empty.elim v

theorem leaf_index (a : Catalogue X 2) :
    (carrier I X T hA hB hC).cell (leaf I X T hA hB hC a) = (A, 2) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem original_index (d : Cell I.boundary) :
    (carrier I X T hA hB hC).cell (original I X T hA hB hC d) =
      I.boundary.cell d := by
  rw [SourceLayerCarrier.cell_toCell]
  exact RelativeLadderLayer.old_index _ _ d

theorem consistent : (rows I X T hA hB hC).IsConsistent :=
  (input I X T hA hB hC).consistent I.consistent

theorem source_lawful (a : Catalogue X 2) :
    RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2)
      (fun d => source I X T hA hB hC a d.1) :=
  (input I X T hA hB hC).source_lawful a

/-- Every retained rung, shadow, and proper original owner keeps its own row. -/
theorem inherited_row (c : Cell (input I X T hA hB hC).lower)
    (d : (input I X T hA hB hC).lower.below
      ((input I X T hA hB hC).lower.cell c)) :
    (rows I X T hA hB hC).E (old I X T hA hB hC c)
      (SeparatedSourceLayerCarrier.ownerEquiv (input I X T hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (input I X T hA hB hC).separation c d) =
      (input I X T hA hB hC).lowerRows.E c d :=
  (input I X T hA hB hC).inherited_row c d

theorem original_readback (a : Catalogue X 2) (d : Cell I.boundary) :
    source I X T hA hB hC a (original I X T hA hB hC d) =
      fields X 2 a (field I d) :=
  (input I X T hA hB hC).source_original a d

theorem source_ceiling (a : Catalogue X 2) :
    source I X T hA hB hC a (leaf I X T hA hB hC a) =
      RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2 :=
  (input I X T hA hB hC).source_parent a

theorem source_prefix (a b : Catalogue X 2) {h : ExtOrd}
    (hh : h ∈ RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2)
    (hab : Agree (fields X 2 a) (fields X 2 b) h)
    (d : Cell (carrier I X T hA hB hC)) :
    min (source I X T hA hB hC a d) h = min (source I X T hA hB hC b d) h :=
  (input I X T hA hB hC).source_prefix_all a b hh hab d

theorem source_supported (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    OrbitPrefixSupport.Supported 2
      (RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2 : Set ExtOrd)
      (fields X 2 a) (source I X T hA hB hC a d) :=
  (input I X T hA hB hC).source_supported_all a d

theorem source_bound (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) :
    source I X T hA hB hC a d ≤
      RecursiveRungRendering.ceiling (Field I.right.scheme I.left.scheme) 2 :=
  (input I X T hA hB hC).source_bound_all a d

/-- Each new row is the full selected source, with no residual weight cap. -/
theorem leaf_row (a : Catalogue X 2)
    (d : (carrier I X T hA hB hC).below
      ((carrier I X T hA hB hC).cell (leaf I X T hA hB hC a))) :
    (rows I X T hA hB hC).E (leaf I X T hA hB hC a) d =
      source I X T hA hB hC a d.1 := by
  let J := input I X T hA hB hC
  have he := WeightedSourcePrefixLayer.row_new J.data J.weight J.weight_visible
    (J.controller (a, none)) d
  have hw : J.weight (J.controller (a, none)) = J.ceiling := by
    simp only [LadderWeightedSuccessor.Input.weight,
      LadderWeightedSuccessor.Input.member_controller,
      LadderWeightedSuccessor.Input.nodeWeight]
  exact he.trans ((congrArg (min (J.source a d.1)) hw).trans
    (min_eq_left (J.source_bound_all a d.1)))

theorem source_leaf (a b : Catalogue X 2) :
    source I X T hA hB hC a (leaf I X T hA hB hC b) =
      cut (RecursiveRungRendering.grid (Field I.right.scheme I.left.scheme) 2)
        (fields X 2 a) (fields X 2 b) := by
  let J := input I X T hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data,
    LadderWeightedSuccessor.Input.member_controller,
    LadderWeightedSuccessor.Input.weight, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (cut_le J.grid_bound _ _)

end
end VaughtConjecture.Knight.GrowthPaddedSuccessor

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyLadderRepair
section _Consolidated_004

/-! # LOW repairs retain the entire padded ladder prefix

The fixed index set is the full canonical admitted catalogue at the chosen birth
grade. Replacement membership is constructed by the existing LOW fibres and the
protected inverse. The installed rank rows are not changed or filtered by a
lifting request. All coordinates, including unused and foreign rungs, use the
same external ceiling before and after repair.

This proves physical source receipts, not extraction from an arbitrary ambient
or unrestricted lifting on a higher LOW tower. It does not promote birth-grade
profiles to higher-grade admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd AmalgamationPlan CappedDonor CanonicalPairedInverse
open RelativeLadderLayer
noncomputable section
variable {n K j B : ℕ} {P C : SemScheme n} (F : Family P C K)

def catalogue (j : ℕ) : Set (Field P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
    ∃ S : State P C, F.Admissible j S ∧ S.profile = a}

theorem catalogue_finite (j : ℕ) : (F.catalogue j).Finite :=
  (CanonicalPairedProfiles.inventory_finite (Field P C) j).subset (fun _ h => h.1)

abbrev Anchor (j : ℕ) := {a // a ∈ F.catalogue j}

instance (j : ℕ) : Fintype (F.Anchor j) := (F.catalogue_finite j).fintype

def fields (j : ℕ) (a : F.Anchor j) : Field P C → ExtOrd := a.val

/-- The same ceiling is used by both physical renderings, even at unused ranks. -/
def ladderCeiling (j B : ℕ) : ExtOrd :=
  max (grid j B) (PairedSlotProfiles.sourceCeiling j (Field P C))

theorem anchor_bound (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≤ ladderCeiling (P := P) (C := C) j B :=
  (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 d).trans (le_max_right _ _)

variable {F}

def ProtectedRepair.anchor {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) : F.Anchor j :=
  ⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩

section Physical
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (hA : 0 < A.card) (field : Cell D → Field P C)

/-- Actual original occurrences decode literally, including top. -/
theorem ProtectedRepair.ladder_readback {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) (d : Cell D) :
    r.decoder (selected D hA field (F.fields j) r.anchor
      (ladderCeiling (P := P) (C := C) j B) (old D hA d)) = S.profile (field d) := by
  rw [selected_old]
  exact r.readback _

/-- No caller-supplied physical support or physical agreement: both are derived
from the full rank table on the unchanged carrier. -/
theorem ProtectedRepair.ladder_caps {a : F.Anchor j} {S : State P C}
    (r : F.ProtectedRepair a.val S j B)
    (d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j))) :
    min (r.decoder (selected D hA field (F.fields j) r.anchor
      (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
    min (selected D hA field (F.fields j) a
      (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  exact renderWith_decoded_agreement D hA field (F.fields j)
    (a := a) (b := r.anchor) (fun _ => rfl) (fun _ => rfl)
    (F.anchor_bound a) (F.anchor_bound r.anchor) (le_max_left _ _)
    (fun x => (r.prefix_eq x).symm) r.witness.mono r.witness.bot r.reaches r.boundary_fixed d

/-- Private repair constructs the member of the fixed catalogue and all physical
prefix receipts. Only the lawful original prescription and its scalar cap
compatibility are inputs; the future vector is retained by the fibre. -/
theorem private_ladder_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.lowerC j d) (grid j B)) :
    ∃ S' : State P C, F.Admissible j S' ∧ S'.lowerC j = v ∧ S.FutureEq j S' ∧
      ∃ r : F.ProtectedRepair S.profile S' j B,
        ∀ d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j)),
          min (r.decoder (selected D hA field (F.fields j) r.anchor
            (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
          min (selected D hA field (F.fields j) ⟨S.profile, hc, S, hS, rfl⟩
            (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  obtain ⟨S', hS', hv', _, hf, ⟨r⟩⟩ := F.private_protected_repair hj hS hc hv hag
  exact ⟨S', hS', hv', hf, r, ProtectedRepair.ladder_caps D hA field
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r⟩

/-- The other direction consumes donor release, with identical physical receipts. -/
theorem donor_ladder_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.lowerP j d) (grid j B)) :
    ∃ S' : State P C, F.Admissible j S' ∧ S'.lowerP j = u ∧ S.FutureEq j S' ∧
      ∃ r : F.ProtectedRepair S.profile S' j B,
        ∀ d : Cell (carrier D hA (X := Field P C) (Q := F.Anchor j)),
          min (r.decoder (selected D hA field (F.fields j) r.anchor
            (ladderCeiling (P := P) (C := C) j B) d)) (grid j B) =
          min (selected D hA field (F.fields j) ⟨S.profile, hc, S, hS, rfl⟩
            (ladderCeiling (P := P) (C := C) j B) d) (grid j B) := by
  obtain ⟨S', hS', hu', _, hf, ⟨r⟩⟩ := F.donor_protected_repair hj hS hc hu hag
  exact ⟨S', hS', hu', hf, r, ProtectedRepair.ladder_caps D hA field
    (a := ⟨S.profile, hc, S, hS, rfl⟩) r⟩

end Physical
end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RungMasterLocality
section _Consolidated_005

/-! # Long-rung charts including every original field

The fixed master row includes the complete field vector as well as every base
rung. Its locality is constructed from the rank table, without shortness of
the long diagonal or a catalogue anchor for the rendered profile. Actual field
grades and scope restrictions can subsequently restrict these exact readings.
This does not install a cell scheme or prove original-owner lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RungMasterLocality
open Transform Value ExtOrd LadderScalarRendering
open RecursiveRungRendering
noncomputable section
variable {X B : Type*} [Fintype X]

abbrev Master (X B : Type*) [Fintype X] := X ⊕ Base X B

def index (ranks : B → X → ℕ) (r : X → ℕ) : Master X B → ℕ
  | .inl d => r d
  | .inr v => min (FiniteProfileControllers.cut (height X) r (ranks v.1)) (v.2.val + 1)

def row (ranks : B → X → ℕ) (c : Base X B) (d : Master X B) : ExtOrd :=
  SupportLadderRows.source (c.2.val + 1) (index ranks (ranks c.1) d)

def table (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) : Master X B → ExtOrd :=
  Sum.elim p (RungTableRendering.render ranks p C)

theorem index_agreement (ranks : B → X → ℕ) (r s : X → ℕ) (d : Master X B) :
    min (index ranks r d) (FiniteProfileControllers.cut (height X) r s) =
      min (index ranks s d) (FiniteProfileControllers.cut (height X) r s) := by
  cases d with
  | inl d => exact FiniteProfileControllers.agree_cut _ _ _ d
  | inr v =>
    have h := FiniteProfileControllers.cross_agreement (height X) r s (ranks v.1)
    dsimp only [index]
    omega

theorem table_eq_level (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (d : Master X B) :
    table ranks p C d = LadderScalarRendering.level (values p) C (index ranks (fieldRank p) d) := by
  cases d with
  | inl d => exact (field_readback p C d).symm
  | inr v => rfl

/-- The interpolation includes the old field columns, not just rung columns. -/
theorem locality [Finite B] (ranks : B → X → ℕ) (c : Base X B)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    TransformsTo (fun _ : Master X B => 1) (row ranks c)
      (fun d => min (table ranks p C d) (table ranks p C (.inr c))) := by
  let f := LadderScalarRendering.level (values p) C
  have hf : Monotone f := level_mono (values_bound hb)
  let e := index ranks (fieldRank p) (.inr c)
  have he : e ≤ c.2.val + 1 := min_le_right _ _
  have ht (d : Master X B) :
      min (table ranks p C d) (table ranks p C (.inr c)) =
        f (min (index ranks (ranks c.1) d) e) := by
    rw [table_eq_level, table_eq_level, ← hf.map_min]
    apply congrArg f
    have ha := index_agreement ranks (fieldRank p) (ranks c.1) d
    change min (index ranks (fieldRank p) d)
      (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
        (c.2.val + 1)) = _
    change min (index ranks (fieldRank p) d)
      (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
        (c.2.val + 1)) =
      min (index ranks (ranks c.1) d)
        (min (FiniteProfileControllers.cut (height X) (fieldRank p) (ranks c.1))
          (c.2.val + 1))
    omega
  rw [funext ht]
  by_cases hzero : C = ⊥
  · have hz : ∀ i, f i = ⊥ := fun i => le_bot_iff.mp ((level_le (values_bound hb) i).trans_eq hzero)
    simp only [hz]
    exact TransformsTo.to_bot _
  by_cases hezero : e = 0
  · simp only [hezero, Nat.min_zero, show f 0 = ⊥ from level_zero _ _]
    exact TransformsTo.to_bot _
  have hlocal := SupportLadderRows.transforms_positive
    (index ranks (ranks c.1)) (c.2.val + 1) (fun i => f (min i e))
    (fun _ _ h => hf (min_le_min_right _ h))
    (by simpa only [Nat.zero_min] using level_zero (values p) C)
    (fun i => level_visible hp hC _)
    (fun i hi _ => level_pos (bot_not_values p) (values_bound hb) hzero (by omega))
  unfold row
  convert hlocal using 1
  funext d
  rw [min_assoc, min_eq_right he]

/-- A faithful normalized chart is available at the actual capped rung value. -/
theorem exists_chart [Finite B] (ranks : B → X → ℕ) (c : Base X B)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    ∃ σ : ExtOrd → ExtOrd, Witness (gTop 1) σ ∧
      (∀ x, σ x ≤ table ranks p C (.inr c)) ∧
      ∀ d, σ (row ranks c d) = min (table ranks p C d) (table ranks p C (.inr c)) := by
  apply exists_bounded_exact_capped_witness (grade := fun _ : Master X B => 1)
    (c := .inr c) (fun _ => le_rfl) _ (locality ranks c hp hC hb)
  rw [table_eq_level]
  exact level_visible hp hC _

end
end VaughtConjecture.Knight.RungMasterLocality

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.RecursiveRungLocality
section _Consolidated_006

/-! # Charts at every inherited auxiliary owner of the recursive renderer

Higher leaf charts propagate through each later outer decoder by repaired
composition on that leaf's native short row. Long base-rung charts are instead
read directly from the exact whole-base formula. Every chart includes complete
original fields and all auxiliaries at or below the owner's birth grade.

This proves the auxiliary-owner locality incidences on the tagged master
inventory. Geometric installation, original-owner lawfulness, catalogue
admission and the availability ledger remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveRungLocality
open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison RecursiveRungRendering
noncomputable section
universe u v
variable {X : Type u} {B : Type v} [Fintype X] {Q : ℕ → Type v}

/-- Literal inclusion: each later grade retains every earlier coordinate. -/
def raiseAux {n : ℕ} : (t : ℕ) → Aux X B Q n → Aux X B Q (n + t)
  | 0, d => d
  | t + 1, d => .inl (raiseAux t d)

def raise {n : ℕ} (t : ℕ) : Point X B Q n → Point X B Q (n + t) :=
  Sum.map id (raiseAux t)

theorem raise_zero {n : ℕ} (d : Point X B Q n) : raise 0 d = d := by
  cases d <;> rfl

theorem raise_injective {n : ℕ} (t : ℕ) :
    Function.Injective (raise (X := X) (B := B) (Q := Q) (n := n) t) := by
  have hi : Function.Injective (raiseAux (X := X) (B := B) (Q := Q) (n := n) t) := by
    induction t with
    | zero => exact Function.injective_id
    | succ t ih => exact Sum.inl_injective.comp ih
  exact Sum.map_injective.mpr ⟨Function.injective_id, hi⟩

variable (ranks : B → X → ℕ) (fields : (j : ℕ) → Q j → X → ExtOrd)

/-- Restriction of a later rendering is an outer image of a new lower call,
not an equality with the earlier rendering at the old parameters. -/
theorem render_raise_succ {n : ℕ} (t : ℕ) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (hp : ∀ d, p d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + t + 2) z) (hC : SelfVis (n + t + 2) C)
    (d : Point X B Q n) :
    render ranks fields (n + (t + 1)) p G C (raise (t + 1) d) =
      PairedSlotDecoder.decode (n + t + 2) (values p) G C
        (render ranks fields (n + t) (normalize (n + t + 2) p)
          (grid X (n + t + 2)) (ceiling X (n + t + 2)) (raise t d)) := by
  cases d with
  | inl d => exact (PairedSlotDecoder.decode_normalize hG hC hp d).symm
  | inr d => rfl

private theorem normalized_bound (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) (d : X) :
    normalize j p d ≤ ceiling X j := by
  apply (PairedSlotProfiles.normalize_le_ceiling hp d).trans
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

private theorem normalized_proper (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) :
    ∀ d, normalize j p d ≠ ⊤ :=
  (CanonicalPairedProfiles.normalize_mem_inventory X j hp).2

private theorem cap_bounded {j : ℕ} {h : ExtOrd} (hh : SelfVis j h) :
    BoundedMap j (fun x : ExtOrd => min x h) where
  bot := min_eq_left bot_le
  mono := fun _ _ hxy => min_le_min_right _ hxy
  comm x k i hk hi := by
    rw [(extVisibilityReplace_mono k i hi).map_min,
      evr_eq_self_of_selfVis (selfVis_mono hh hk) i]

/-- At its birth grade, every catalogue leaf has a constructed faithful chart.
The rendered input need not itself have a catalogue entry. -/
theorem leaf_chart (n : ℕ) (a : Q (n + 2))
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (haS : ∀ d, Short (n + 2) (fields (n + 2) a d))
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 2) z) (hC : SelfVis (n + 2) C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d, τ (raw ranks fields n (fields (n + 2) a) d) =
        min (render ranks fields (n + 1) p G C d)
          (render ranks fields (n + 1) p G C (.inr (.inr a))) := by
  let q := normalize (n + 2) p
  let h := cut (grid X (n + 2)) q (fields (n + 2) a)
  have hh : h ∈ grid X (n + 2) := cut_mem (sourceGrid_bot _ _) _ _
  have hag := raw_agreement ranks fields n (normalized_proper _ hp) ha
    (normalized_bound _ hp) haC hh (agree_cut (sourceGrid_bot _ _) _ _)
  let σ := (fun x : ExtOrd => min x h) ∘ trim (n + 2)
  have hσ : Witness (gTop (n + 2)) σ := (cap_bounded (sourceGrid_visible hh)).witness
  have hshort (d : Point X B Q (n + 1)) :
      Short (n + 2) (raw ranks fields n (fields (n + 2) a) d) :=
    raw_short ranks fields n haS d
  obtain ⟨τ, hτ, hread⟩ := comp_read hσ (PairedSlotDecoder.decode_witness hG hC) le_rfl
  refine ⟨τ, hτ, fun d => ?_⟩
  rw [hread _ (hshort d)]
  change PairedSlotDecoder.decode (n + 2) (values p) G C
    (min (trim (n + 2) (raw ranks fields n (fields (n + 2) a) d)) h) = _
  rw [trim_of_short (hshort d), ← hag d,
    (PairedSlotDecoder.decode_witness hG hC).mono.map_min,
    ← render_eq_decode ranks fields n hp hG hC d]
  rfl

/-- A leaf's native row stays literal through arbitrarily many later grades.
Only its source row is short; the inherited long rung rows are not flattened. -/
theorem inherited_leaf_chart (n t : ℕ) (a : Q (n + 2))
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (haS : ∀ d, Short (n + 2) (fields (n + 2) a d))
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + t + 2) z)
    (hC : SelfVis (n + t + 2) C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d : Point X B Q (n + 1), τ (raw ranks fields n (fields (n + 2) a) d) =
        min (render ranks fields (n + 1 + t) p G C (raise t d))
          (render ranks fields (n + 1 + t) p G C (raise t (.inr (.inr a)))) := by
  induction t generalizing p G C with
  | zero =>
    simpa only [Nat.add_zero, raise_zero] using leaf_chart ranks fields n a ha haC haS hp hG hC
  | succ t ih =>
    have hj : n + (t + 1) + 2 = n + 1 + t + 2 := by omega
    have hG' : ∀ z ∈ G, SelfVis (n + 1 + t + 2) z := hj ▸ hG
    have hC' : SelfVis (n + 1 + t + 2) C := hj ▸ hC
    obtain ⟨σ, hσ, hs⟩ := ih (p := normalize (n + 1 + t + 2) p)
      (G := grid X (n + 1 + t + 2)) (C := ceiling X (n + 1 + t + 2))
      (normalized_proper (n + 1 + t + 2) hp)
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
    have hν := PairedSlotDecoder.decode_witness (S := values p) hG' hC'
    obtain ⟨τ, hτ, ht⟩ := comp_read hσ hν (by omega : n + 2 ≤ n + 1 + t + 2)
    refine ⟨τ, hτ, fun d => ?_⟩
    rw [ht _ (raw_short ranks fields n haS d), hs,
      hν.mono.map_min,
      render_raise_succ ranks fields (n := n + 1) t hp hG' hC' d,
      render_raise_succ ranks fields (n := n + 1) t hp hG' hC' (.inr (.inr a))]

def basePoint (n : ℕ) : RungMasterLocality.Master X B → Point X B Q n :=
  Sum.map id (baseAt n)

/-- The exact base formula includes original field columns as well as rungs. -/
theorem render_base_master (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hb : ∀ d, p d ≤ C) (d : RungMasterLocality.Master X B) :
    render ranks fields n p G C (basePoint n d) = RungMasterLocality.table ranks p C d := by
  cases d with
  | inl d => rfl
  | inr v =>
    exact render_base ranks fields n hp hG hC hb v

/-- Long inherited rung charts use the direct table interpolation, not composition. -/
theorem inherited_rung_chart [Finite B] (n : ℕ) (c : Base X B)
    {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hv : ∀ d, SelfVis 1 (p d))
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hb : ∀ d, p d ≤ C) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      ∀ d : RungMasterLocality.Master X B, τ (RungMasterLocality.row ranks c d) =
        min (render ranks fields n p G C (basePoint n d))
          (render ranks fields n p G C (basePoint n (.inr c))) := by
  obtain ⟨τ, hτ, _, hr⟩ := RungMasterLocality.exists_chart ranks c hv
    (selfVis_mono hC (by omega)) hb
  refine ⟨τ, hτ, fun d => ?_⟩
  rw [render_base_master ranks fields n hp hG hC hb,
    render_base_master ranks fields n hp hG hC hb]
  exact hr d

end
end VaughtConjecture.Knight.RecursiveRungLocality

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyRecursiveCharts
section _Consolidated_007

/-! # Recursive auxiliary charts for the actual LOW catalogues

Every source grade uses its own finite admitted catalogue. Canonical membership
supplies properness, bounds and native shortness; present-cell lawfulness and
future visibility supply grade-one visibility on the complete field vector.
Thus the recursive charts specialize without an abstract source-row contract.

This is numerical auxiliary locality, not original-owner lawfulness or an
installed scope geometry. It neither promotes admission to a higher cutoff nor
asserts equality of renderings made at different construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyRecursiveCharts
open Transform Value ExtOrd CappedDonor LowOnly
open PairedSlotEncoding RecursiveRungRendering RecursiveRungLocality
open SharpWitnessComposition
noncomputable section
variable {m K : ℕ} {P C : SemScheme m} (F : LowOnly.Family P C K)

private theorem lower_visible_one {D : SemScheme m} {j : ℕ}
    {v : Cell D.scheme → ExtOrd}
    (hv : RespectsSemanticsBelow D.rows (effC m j) (fun d => v d.1))
    (hf : ∀ d, j < D.scheme.grade d → SelfVis 1 (v d)) (d : Cell D.scheme) :
    SelfVis 1 (v d) := by
  by_cases hd : D.scheme.grade d ≤ j
  · let d' : D.scheme.below (effC m j) :=
      ⟨d, Finset.subset_univ _, le_min hd (gradeC_le d)⟩
    exact selfVis_mono (hv.orderly d').symm (D.scheme.grade_pos d)
  · exact hf d (Nat.lt_of_not_ge hd)

/-- Future fields and the free cutoff are covered too. -/
theorem profile_visible_one {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (d : Field P C) : SelfVis 1 (S.profile d) := by
  rcases d with d | d | d
  · exact lower_visible_one hS.lawfulP hS.futureP d
  · exact lower_visible_one hS.lawfulC hS.futureC d
  · exact selfVis_mono hS.cutoff (le_min hj F.gap.K_pos)

def ranks (a : F.Anchor 1) : Field P C → ℕ :=
  LadderScalarRendering.fieldRank (F.fields 1 a)

theorem anchor_proper {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≠ ⊤ := a.property.1.2 d

theorem anchor_bound {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    F.fields j a d ≤ ceiling (Field P C) j := by
  apply (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 d).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem anchor_short {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    Short j (F.fields j a d) :=
  CanonicalPairedProfiles.inventory_short _ _ a.property.1 d

theorem anchor_visible_one {j : ℕ} (hj : 1 ≤ j) (a : F.Anchor j) (d : Field P C) :
    SelfVis 1 (F.fields j a d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  change SelfVis 1 (a.val d)
  rw [← he]
  exact profile_visible_one F hj hS d

/-- All higher catalogue leaves, at every later rendering stage. The source
assumptions in the generic chart theorem are discharged by actual membership. -/
theorem leaf_chart (n t : ℕ) (a : F.Anchor (n + 2))
    (p : F.Anchor (n + t + 2)) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (n + 2)) τ ∧
      ∀ d : Point (Field P C) (F.Anchor 1) F.Anchor (n + 1),
        τ (raw (ranks F) F.fields n (F.fields (n + 2) a) d) =
          min (render (ranks F) F.fields (n + 1 + t) (F.fields (n + t + 2) p)
            (grid (Field P C) (n + t + 2)) (ceiling (Field P C) (n + t + 2)) (raise t d))
            (render (ranks F) F.fields (n + 1 + t) (F.fields (n + t + 2) p)
              (grid (Field P C) (n + t + 2)) (ceiling (Field P C) (n + t + 2))
                (raise t (.inr (.inr a)))) :=
  inherited_leaf_chart (ranks F) F.fields n t a
    (anchor_proper F a) (anchor_bound F a) (anchor_short F a)
    (anchor_proper F p) (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible (PairedSlotComparison.sourceGrid_endpoint le_rfl))

/-- Native long-rung rows read every admitted source at every later grade. -/
theorem rung_chart (n : ℕ) (c : Base (Field P C) (F.Anchor 1)) (p : F.Anchor (n + 1)) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      ∀ d : RungMasterLocality.Master (Field P C) (F.Anchor 1),
        τ (RungMasterLocality.row (ranks F) c d) =
          min (render (ranks F) F.fields n (F.fields (n + 1) p)
            (grid (Field P C) (n + 1)) (ceiling (Field P C) (n + 1)) (basePoint n d))
            (render (ranks F) F.fields n (F.fields (n + 1) p)
              (grid (Field P C) (n + 1)) (ceiling (Field P C) (n + 1))
                (basePoint n (.inr c))) :=
  inherited_rung_chart (ranks F) F.fields n c
    (anchor_proper F p) (anchor_visible_one F (by omega) p)
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible (PairedSlotComparison.sourceGrid_endpoint le_rfl))
    (anchor_bound F p)

end
end VaughtConjecture.Knight.LowOnlyRecursiveCharts

end

end _Consolidated_007
