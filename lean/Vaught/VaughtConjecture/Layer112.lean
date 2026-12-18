/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer072
public import VaughtConjecture.Layer091
public import VaughtConjecture.Layer092
public import VaughtConjecture.Layer107

/-!
# `VaughtConjecture.Layer112`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.PairedGradeCutSections
section _Consolidated_001

/-! # Constructed sections retaining higher proper owners

Construct the paired grade-j layer on the actual grade cut, then splice back
the entire proper boundary. The boundary may have higher-grade active owners.
Their rows and labels remain literal. No overlap compatibility, future locality
or lower completion is supplied as an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedGradeCutSections

open Transform Value ExtOrd SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev boundary := GradeCutBoundary.scheme D j
abbrev boundaryRows := GradeCutBoundary.rows D j sem
abbrev Profiles := PairedBoundarySections.Profile (boundaryRows sem j) j
abbrev lower := PairedBoundarySections.scheme (boundaryRows sem j) j hj hA
abbrev lowerRows := PairedBoundarySections.rows (boundaryRows sem j) j hj hA
  (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
abbrev scheme := GradeCutLayerCarrier.enlarged D (Profiles sem j) j hj hA
abbrev rows := GradeCutLayerRows.rows D (Profiles sem j) j hj hA hproper sem
  (lowerRows sem j hj hA hproper)
abbrev old (c : Cell D) := SourceLayerCarrier.toCell D (Profiles sem j) j hj hA (.inl c)
abbrev lowerEmbed := GradeCutLayerCarrier.embed D (Profiles sem j) j hj hA

theorem overlap (c : Cell (boundary (D := D) j))
    (d : (boundary (D := D) j).below ((boundary (D := D) j).cell c)) :
    (lowerRows sem j hj hA hproper).E
      (SourceLayerCarrier.toCell (boundary (D := D) j) (Profiles sem j) j hj hA (.inl c))
      (GradeCutLayerCarrier.ownerEquiv (boundary (D := D) j) (Profiles sem j) j hj hA
        (GradeCutBoundary.proper D j hproper) c d) = (boundaryRows sem j).E c d :=
  PairedBoundarySections.inherited_row (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j hj hA hproper).IsConsistent :=
  GradeCutLayerRows.consistent D (Profiles sem j) j hj hA hproper sem
    (lowerRows sem j hj hA hproper) (overlap sem j hj hA hproper) hs
    (PairedBoundarySections.consistent (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.consistent D j sem hs))

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hA hproper).E (old sem j hj hA c)
      (GradeCutLayerCarrier.ownerEquiv D (Profiles sem j) j hj hA hproper c d) = sem.E c d :=
  GradeCutLayerRows.old_row D (Profiles sem j) j hj hA hproper sem _ c d

theorem lower_row (c : Cell (lower sem j hj hA))
    (d : (lower sem j hj hA).below ((lower sem j hj hA).cell c)) :
    (rows sem j hj hA hproper).E (lowerEmbed sem j hj hA c)
      ⟨lowerEmbed sem j hj hA d.1, by
        simpa only [GradeCutLayerCarrier.embed_cell] using d.2⟩ =
      (lowerRows sem j hj hA hproper).E c d :=
  GradeCutLayerRows.embedded_row D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) c d

variable {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
variable (ht : ∀ d : Cell (boundary (D := D) j), p (GradeCutBoundary.toCell D j d) ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j hj hA) → ExtOrd :=
  PairedBoundarySections.sectionOf (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) ht G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (scheme sem j hj hA) → ExtOrd :=
  GradeCutLayerRows.glue D (Profiles sem j) j hj hA p
    (lowerSection sem j hj hA hproper hp ht G C)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_old (d : Cell D) :
    sectionOf sem j hj hA hproper hp ht G C (old sem j hj hA d) = p d :=
  GradeCutLayerRows.glue_old D (Profiles sem j) j hj hA p _ d

theorem section_lower (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (d : Cell (lower sem j hj hA)) :
    sectionOf sem j hj hA hproper hp ht G C (lowerEmbed sem j hj hA d) =
      lowerSection sem j hj hA hproper hp ht G C d :=
  GradeCutLayerRows.glue_embed D (Profiles sem j) j hj hA p _
    (PairedBoundarySections.section_old (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper) (sectionOf sem j hj hA hproper hp ht G C) :=
  GradeCutLayerRows.glue_respects D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) hp
    (PairedBoundarySections.section_lawful (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)
    (PairedBoundarySections.section_old (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)

theorem section_bound (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) : sectionOf sem j hj hA hproper hp ht G C d ≤ C := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hb c
  | inr q =>
    exact PairedBoundarySections.section_bound (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hC
      (fun c => hb (GradeCutBoundary.toCell D j c)) _

private theorem boundary_supported {K : ℕ} {H : Set ExtOrd} (d : Cell D) :
    OrbitPrefixSupport.Supported K H p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hCG : C ∈ G)
    (d : Cell (scheme sem j hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hA hproper hp ht G C d) := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact boundary_supported c
  | inr q =>
    have hs := PairedBoundarySections.section_supported (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) hjK hCG
      (GradeCutBoundary.restrict_respects D j sem hp) ht
      (SourceLayerCarrier.toCell (boundary (D := D) j) (Profiles sem j) j hj hA (.inr q))
    rcases hs with hz | hg | ⟨c, i, hi, hc⟩
    · exact Or.inl hz
    · exact Or.inr (Or.inl hg)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D j c, i, hi, hc⟩)

theorem section_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d : Cell (boundary (D := D) j), q (GradeCutBoundary.toCell D j d) ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hh : h ∈ G) (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hp ht G C)
      (sectionOf sem j hj hA hproper hq htq G C') h := by
  have hl := PairedBoundarySections.section_agreement (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) (GradeCutBoundary.restrict_respects D j sem hq)
    ht htq hG hC hC' hh hhC hhC' (fun d => hag (GradeCutBoundary.toCell D j d))
  intro d
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hag c
  | inr q => exact hl _

include hp ht in
/-- The lower layer is constructed, not supplied. Higher proper owners may be
active above the agreement cap, and even top; only the decoded grade cut is
required to be bottom/proper-valued. -/
theorem exists_supported_section {K : ℕ} (hjK : j ≤ K)
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hCG : C ∈ G) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper) r ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) :=
  ⟨sectionOf sem j hj hA hproper hp ht G C,
    section_lawful sem j hj hA hproper hp ht hG hC,
    section_old sem j hj hA hproper hp ht,
    section_supported sem j hj hA hproper hp ht hjK hCG⟩

end
end VaughtConjecture.Knight.PairedGradeCutSections

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PairedMixedGradeLayers
section _Consolidated_002

/-! # Upper controller rows over the actual grade-cut splice

Retained proper owners may have the upper grade. Separation uses their scope,
not an artificial strict grade bound. The lower full-scope controllers and all
proper owners are retained literally; their source readings are constructed by
the grade-cut section operator on the entire enlarged lower carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedMixedGradeLayers

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev lowerScheme := PairedGradeCutSections.scheme sem j hj hjA
abbrev lowerSem := PairedGradeCutSections.rows sem j hj hjA hproper
abbrev lowerOld := PairedGradeCutSections.old sem j hj hjA

variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

include hg hjk in
theorem lower_grade (d : Cell (lowerScheme sem j hj hjA)) :
    (lowerScheme sem j hj hjA).grade d ≤ k := by
  rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c => exact hg c
  | inr q => exact hjk.le

include hproper hjk in
theorem lower_separated (d : Cell (lowerScheme sem j hj hjA)) :
    ¬ GradedLe (A, k) ((lowerScheme sem j hj hjA).cell d) := by
  rw [SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c =>
    intro hc
    exact hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc.1)
  | inr q => exact fun hc => (not_le_of_gt hjk) hc.2

abbrev upperGrid := sourceGrid k (Fintype.card (Cell D))
abbrev upperCeiling := PairedBoundarySections.ceiling (D := D) k

abbrev lowerSection (q : PairedBoundarySections.Profile sem k) :
    Cell (lowerScheme sem j hj hjA) → ExtOrd :=
  PairedGradeCutSections.sectionOf sem j hj hjA hproper q.property.1
    (fun d => PairedCoupledSections.profile_proper sem k q (GradeCutBoundary.toCell D j d))
    (upperGrid (D := D) k) (upperCeiling (D := D) k)

include hjk in
theorem grid_lower_visible {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) :
    SelfVis j h := selfVis_mono (sourceGrid_visible hh) hjk.le

include hjk in
theorem lowerSection_lawful (q : PairedBoundarySections.Profile sem k) :
    RespectsSemantics (lowerSem sem j hj hjA hproper)
      (lowerSection sem j hj hjA hproper k q) :=
  PairedGradeCutSections.section_lawful sem j hj hjA hproper q.property.1 _
    (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))

theorem lowerSection_old (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    lowerSection sem j hj hjA hproper k q (lowerOld sem j hj hjA d) = q.val d :=
  PairedGradeCutSections.section_old sem j hj hjA hproper q.property.1 _ d

include hjk in
theorem lowerSection_bound (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lowerSection sem j hj hjA hproper k q d ≤ upperCeiling (D := D) k :=
  PairedGradeCutSections.section_bound sem j hj hjA hproper q.property.1 _
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (PairedBoundarySections.profile_bound sem k q) d

include hjk in
theorem lowerSection_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem j hj hjA hproper k q d) :=
  PairedGradeCutSections.section_supported sem j hj hjA hproper q.property.1 _ hjk.le
    (sourceGrid_endpoint le_rfl) d

include hjk in
theorem lowerSection_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    Short k (lowerSection sem j hj hjA hproper k q d) :=
  PairedCoupledSections.supported_short (fun _ hh => PairedBoundarySections.grid_short k hh)
    q.property.2.2 (lowerSection_supported sem j hj hjA hproper k hjk q d)

include hjk in
theorem lowerSection_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem j hj hjA hproper k p)
      (lowerSection sem j hj hjA hproper k q) h :=
  PairedGradeCutSections.section_agreement sem j hj hjA hproper p.property.1 _ q.property.1 _
    (fun _ hz => grid_lower_visible j k hjk hz)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl)) hh
    (PairedBoundarySections.grid_bound k hh) (PairedBoundarySections.grid_bound k hh) hag

abbrev scheme := SourceLayerCarrier.scheme (lowerScheme sem j hj hjA)
  (PairedBoundarySections.Profile sem k) k hk hkA

abbrev oldCell (d : Cell (lowerScheme sem j hj hjA)) : Cell (scheme sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.toCell (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA (.inl d)

abbrev controller (q : PairedBoundarySections.Profile sem k) :=
  SourceLayerCarrier.controller (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA q

def member (c : SourcePrefixLayer.Controller (scheme sem j hj hjA k hk hkA) k) :
    PairedBoundarySections.Profile sem k :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm c

theorem member_controller (q : PairedBoundarySections.Profile sem k) :
    member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm_apply_apply q

abbrev ownerEquiv (c : Cell (lowerScheme sem j hj hjA)) :=
  SeparatedSourceLayerCarrier.ownerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c

def lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d with
  | .inl x => lowerSection sem j hj hjA hproper k q x
  | .inr _ => ⊥

theorem lower_old (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lower sem j hj hjA hproper k hk hkA q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  simp only [lower, oldCell, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem j hj hjA k hk hkA) k (Cell D) where
  base := SeparatedSourceLayerCarrier.base (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
        (PairedBoundarySections.Profile sem k) k hk hkA d with
    | inl x => exact lower_grade sem j hj hjA k hg hjk x
    | inr q => exact le_rfl
  grid := upperGrid (D := D) k
  bot_mem := sourceGrid_bot _ _
  ceiling := upperCeiling (D := D) k
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := PairedBoundarySections.grid_bound k hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem j hj hjA hproper k hk hkA hjk c).val
  lower c := lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [lower_old]
    exact lowerSection_bound sem j hj hjA hproper k hjk _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
      lower sem j hj hjA hproper k hk hkA _ (oldCell sem j hj hjA k hk hkA d.1))
    simpa only [lower_old] using
      (lowerSection_lawful sem j hj hjA hproper k hjk _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    simpa only [lower_old] using
      lowerSection_agreement sem j hj hjA hproper k hjk _ _ hh hag x

abbrev rows := (data sem j hj hjA hproper k hg hk hkA hjk).rows
abbrev source (q : PairedBoundarySections.Profile sem k) :=
  (data sem j hj hjA hproper k hg hk hkA hjk).profile (controller sem j hj hjA k hk hkA q)

theorem source_lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    source sem j hj hjA hproper k hg hk hkA hjk q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) d)]
  change lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    source sem j hj hjA hproper k hg hk hkA hjk q
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q.val d := by
  rw [source_lower, lowerSection_old sem j hj hjA hproper k]

theorem inherited_row (c : Cell (lowerScheme sem j hj hjA))
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E (oldCell sem j hj hjA k hk hkA c)
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk c d) =
      (lowerSem sem j hj hjA hproper).E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem inherited_order : StrictMono (oldCell sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.old_order _ _ _ _ _

theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA c))
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk (lowerOld sem j hj hjA c)
        (GradeCutLayerCarrier.ownerEquiv D (PairedGradeCutSections.Profiles sem j)
          j hj hjA hproper c d)) = sem.E c d := by
  rw [inherited_row]
  exact PairedGradeCutSections.old_row sem j hj hjA hproper c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  have he : (data sem j hj hjA hproper k hg hk hkA hjk).base.E
      (oldCell sem j hj hjA k hk hkA x) ∘ ownerEquiv sem j hj hjA hproper k hk hkA hjk x =
      (lowerSem sem j hj hjA hproper).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact PairedGradeCutSections.consistent sem j hj hjA hproper hs x

theorem source_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem j hj hjA hproper k hg hk hkA hjk p)
      (source sem j hj hjA hproper k hg hk hkA hjk q) h := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).profile_prefix hh
  simpa only [data, member_controller] using hag

theorem source_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (source sem j hj hjA hproper k hg hk hkA hjk q d) := by
  by_cases hd : (scheme sem j hj hjA k hk hkA).cell d = (A, k)
  · have he := (data sem j hj hjA hproper k hg hk hkA hjk).profile_new
      (controller sem j hj hjA k hk hkA q) ⟨d, hd⟩
    apply Or.inr
    apply Or.inl
    change (data sem j hj hjA hproper k hg hk hkA hjk).profile
      (controller sem j hj hjA k hk hkA q) d ∈ upperGrid (D := D) k
    rw [he]
    exact cut_mem (sourceGrid_bot _ _) _ _
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [source_lower]
    exact lowerSection_supported sem j hj hjA hproper k hjk q x

theorem source_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    Short k (source sem j hj hjA hproper k hg hk hkA hjk q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) q.property.2.2
    (source_supported sem j hj hjA hproper k hg hk hkA hjk q d)

theorem lower_full_short (c : Cell (lowerScheme sem j hj hjA))
    (hc : (lowerScheme sem j hj hjA).scope c = A)
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    Short ((lowerScheme sem j hj hjA).grade c)
      ((lowerSem sem j hj hjA hproper).E c d) := by
  have hjc : (lowerScheme sem j hj hjA).grade c ≤ j := by
    have hs := hc
    rw [CellScheme.scope, SourceLayerCarrier.cell_eq] at hs
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases he : SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA c with
    | inl a =>
      rw [he] at hs
      exact (hproper a hs).elim
    | inr q => exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutLayerCarrier.exhaustive D
    (PairedGradeCutSections.Profiles sem j) j hj hjA c hjc
  obtain ⟨e, rfl⟩ := (GradeCutLayerCarrier.belowEquiv D
    (PairedGradeCutSections.Profiles sem j) j hj hjA _ hjc).surjective d
  have he := PairedGradeCutSections.lower_row sem j hj hjA hproper a
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  have hv := PairedBoundarySections.full_source_short
    (PairedGradeCutSections.boundaryRows sem j) j hj hjA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) a
    (by simpa only [CellScheme.scope, GradeCutLayerCarrier.embed_cell] using hc)
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutLayerCarrier.embed_cell D (PairedGradeCutSections.Profiles sem j) j hj hjA a))).mpr hv

theorem lower_proper_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    {r : Cell (lowerScheme sem j hj hjA) → ExtOrd}
    (hread : ∀ d, r (lowerOld sem j hj hjA d) = p d)
    (c : Cell (lowerScheme sem j hj hjA)) (hc : (lowerScheme sem j hj hjA).scope c ≠ A) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper)
      ((lowerScheme sem j hj hjA).cell c) (fun d => r d.1) := by
  have hc' : (lowerScheme sem j hj hjA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D
    (PairedGradeCutSections.Profiles sem j) j hj hjA c hc'
  apply (GradeCutLayerRows.old_respects_iff D (PairedGradeCutSections.Profiles sem j) j hj hjA
    hproper sem (PairedGradeCutSections.lowerRows sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d => r (lowerOld sem j hj hjA d.1))
  simpa only [hread] using hp.toBelow (D.cell x)

theorem full_source_short (c : Cell (scheme sem j hj hjA k hk hkA))
    (hc : (scheme sem j hj hjA k hk hkA).scope c = A)
    (d : (scheme sem j hj hjA k hk hkA).below ((scheme sem j hj hjA k hk hkA).cell c)) :
    Short ((scheme sem j hj hjA k hk hkA).grade c)
      ((rows sem j hj hjA hproper k hg hk hkA hjk).E c d) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    change Short k (lower sem j hj hjA hproper k hk hkA _
      (oldCell sem j hj hjA k hk hkA y))
    rw [lower_old]
    exact lowerSection_short sem j hj hjA hproper k hjk _ y
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem j hj hjA hproper k hk hkA hjk y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) y z
    change (data sem j hj hjA hproper k hg hk hkA hjk).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA (.inl y)
    change Short ((scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y)) _
    rw [show (scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y) =
      (lowerScheme sem j hj hjA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem j hj hjA hproper y
      ((congrArg Prod.fst hi).symm.trans hs) z

abbrev normalized {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) : PairedBoundarySections.Profile sem k :=
  PairedBoundarySections.encode sem k hg hp ht

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- The new selected section decodes the complete coupled source, including
all retained lower controllers. Lower sections are not supplied as parameters. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (G : Finset ExtOrd) (C : ExtOrd)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  PairedSlotDecoder.decode k (values p) G C
    (source sem j hj hjA hproper k hg hk hkA hjk (normalized sem k hg hp ht) d)

theorem section_boundary {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) (d : Cell D) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).decoded_respects
    (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _
    (full_source_short sem j hj hjA hproper k hg hk hkA hjk)
  intro c hc
  have hc' : (scheme sem j hj hjA k hk hkA).cell c ≠ (A, k) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
    PairedSlotDecoder.decode k (values p) G C
      (lower sem j hj hjA hproper k hk hkA
        (member sem j hj hjA hproper k hk hkA hjk
          (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)))
        (oldCell sem j hj hjA k hk hkA d.1)))
  simp only [member_controller, lower_old]
  apply lower_proper_respects sem j hj hjA hproper hp
    (r := fun y => PairedSlotDecoder.decode k (values p) G C
      (lowerSection sem j hj hjA hproper k (normalized sem k hg hp ht) y)) _ x
    (by simpa only [CellScheme.scope, oldCell, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hc)
  intro d
  rw [lowerSection_old sem j hj hjA hproper k]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

theorem section_supported {K : ℕ} (hkK : k ≤ K) (hCG : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d) :=
  PairedSlotDecoder.decode_supported hkK hCG _

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C') h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC' hh hhC hhC' htp htq hag
  have hs := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    (normalized sem k hg hp htp) (normalized sem k hg hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC').mono hpReach hqReach (fun d _ => hcompare _)

/-- The constructed two-layer operator with independent owner grade k and
support grade K. The selected whole section is a conclusion, not an input. -/
theorem exists_supported_section {K : ℕ} (hkK : k ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis k z := fun z hz => selfVis_mono (hG z hz) hkK
  exact ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_bound sem j hj hjA hproper k hg hk hkA hjk hp ht (hv C hCG) hb,
    section_supported sem j hj hjA hproper k hg hk hkA hjk hkK hCG hp ht⟩

/-- Both coupled sections are constructed. All auxiliary capped values agree,
but no arbitrary lawful ambient on the coupled carrier is quantified here. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, s (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q d) ∧
      Agree r s h :=
  ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C,
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C',
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC',
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC',
    section_agreement sem j hj hjA hproper k hg hk hkA hjk hp hq htp htq
      hG hC hC' hh hhC hhC' hag⟩

end
end VaughtConjecture.Knight.PairedMixedGradeLayers

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.PairedMixedAmbient
section _Consolidated_003

/-! # Arbitrary ambients on the constructed two-grade carrier

Availability chooses an actual upper source profile. Its clipped locality
witness reads the complete ambient cap vector, including both controller
layers. No hypothesis identifies the ambient with a constructed section.
The first reaching grid cut is produced, but prescribed-owner retuning at
that cut is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedMixedAmbient

open Transform Value ExtOrd SourcePrefixRows PairedMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

private def seed : PairedBoundarySections.Profile sem k :=
  PairedBoundarySections.encode sem k hg (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

abbrev target := (scheme sem j hj hjA k hk hkA).below (A, k)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    (d : target sem j hj hjA k hk hkA)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : PairedBoundarySections.Profile sem k) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (upperCeiling (D := D) k) = γ ∧
      h ∈ upperGrid (D := D) k ∧ SelfVis k h ∧ ⊥ < h ∧
      h ≤ upperCeiling (D := D) k ∧ τ h = γ ∧
      (∀ z ∈ upperGrid (D := D) k, z < h → τ z < γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  let F := data sem j hj hjA hproper k hg hk hkA hjk
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem j hj hjA k hk hkA (seed sem k hg)) hq d hd hγ hactive
  let a := member sem j hj hjA hproper k hk hkA hjk c
  have ha : controller sem j hj hjA k hk hkA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk)).apply_symm_apply c
  have hr (x : target sem j hj hjA k hk hkA) :
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem j hj hjA k hk hkA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hp, hc, he, hm⟩ :=
    SourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hp, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem j hj hjA k hk hkA =>
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI) (hp : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hp.le

/-- The active prescribed-high branch of Plan 29 supplies its capped ambient
normal form without a chosen controller, chosen witness, or ambient completion.
Only the CAPPED prescription is recovered; literal restoration above the cap
is the separate alignment problem. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k) (hp : γ < p d) :
    ∃ (a : PairedBoundarySections.Profile sem k) (τ : ExtOrd → ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      (∀ x : (scheme sem j hj hjA k hk hkA).below CI,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  have hactive := prescribed_owner_active sem j hj hjA k hk hkA hCI hag d hp
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem j hj hjA hproper k hg hk hkA hjk hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.PairedMixedAmbient

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OwnerStripRetuning
section _Consolidated_004

/-! # Retuning a saturated strip from its owner's actual witness

An invisible image determines the source offset and the entire affine source
strip by clause 5. The prescribed witness on that strip produces a retuned
witness, rather than an assumed alignment map. Repaired composition is used
only on grade-short constructed sources; no composition principle for arbitrary
faithful transformations is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OwnerStripRetuning

open Transform Value ExtOrd SharpWitnessComposition

theorem invisible_preimage {K i : ℕ} {α : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) {x : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i)) :
    ∃ v : Ordinal.{0}, x = ofOrd (limitPart v + i) ∧
      ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
  have hinvis : ¬ SelfVis K (α x) := by
    rw [hx, selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    exact not_le_of_gt hi
  have hxinvis : ¬ SelfVis K x := by
    intro hv
    have he := hα.clause5 x K (by rw [gTop_of_le le_rfl]; exact le_top) K le_rfl
    rw [hv] at he
    exact hinvis he.symm
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (hxinvis (selfVis_bot K)).elim
  · exact (hxinvis (extVisibilityReplace_top K K)).elim
  have hv : finitePart v < K := by
    exact not_le.mp (fun h => hxinvis (selfVis_ofOrd_iff.mpr h))
  have orbit (n : ℕ) (hn : n ≤ K) :
      α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
    have he := hα.clause5 (ofOrd v) K
      (by rw [gTop_of_le le_rfl]; exact le_top) n hn
    rw [hx, extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_left hv,
      ordinalReplace, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact hi),
      ordinalReplace, limitPart_limitPart_add_nat] at he
    exact he
  have hoff : finitePart v = i := by
    have he := orbit (finitePart v) hv.le
    rw [decomposition, hx, ofOrd_inj] at he
    exact (Nat.cast_inj.mp ((add_right_inj (limitPart u)).mp he)).symm
  exact ⟨v, by rw [← hoff, decomposition], orbit⟩

/-- A visible lower bound at an invisible source already holds at its floor.
This includes a plateau whose interior output equals the agreement cap. -/
theorem floor_bound {K i : ℕ} {β : ExtOrd → ExtOrd}
    (hβ : Witness (gTop K) β) {v : Ordinal.{0}} (hi : i < K)
    {γ : ExtOrd} (hγ : SelfVis K γ)
    (hb : γ ≤ β (ofOrd (limitPart v + i))) : γ ≤ β (ofOrd (limitPart v)) := by
  have he := hβ.clause5 (ofOrd (limitPart v + i)) K
    (by rw [gTop_of_le le_rfl]; exact le_top) 0 (Nat.zero_le _)
  rw [extVisibilityReplace_ofOrd, visibilityReplace,
    ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact hi),
    ordinalReplace, limitPart_limitPart_add_nat, Nat.cast_zero, add_zero] at he
  rw [he, ← evr_eq_self_of_selfVis hγ 0]
  exact evr_mono hb (Nat.zero_le _)

/-- Distinct original strips cannot both map affinely onto the same strip.
This is proved from the actual monotone witness, not a source-order record. -/
theorem strip_unique {K : ℕ} {α : ExtOrd → ExtOrd} (hα : Witness (gTop K) α)
    (hK : 0 < K) {u v w : Ordinal.{0}}
    (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
    (hw : ∀ n ≤ K, α (ofOrd (limitPart w + n)) = ofOrd (limitPart u + n)) :
    limitPart v = limitPart w := by
  have no_lt (v w : Ordinal.{0})
      (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
      (hw : ∀ n ≤ K, α (ofOrd (limitPart w + n)) = ofOrd (limitPart u + n)) :
      ¬ limitPart v < limitPart w := by
    intro hlt
    have he := hα.mono (ofOrd_le_ofOrd.mpr (limitPart_add_nat_le_of_lt hlt K))
    have hz := hw 0 (Nat.zero_le K)
    simp only [Nat.cast_zero, add_zero] at hz
    rw [hv K le_rfl, hz, ofOrd_le_ofOrd] at he
    have hh : limitPart u < limitPart u + K := by
      have hk : (0 : Ordinal.{0}) < (K : Ordinal.{0}) := Nat.cast_lt.mpr hK
      simpa only [add_zero] using add_lt_add_right hk (limitPart u)
    exact not_lt_of_ge he hh
  exact le_antisymm (not_lt.mp (no_lt w v hw hv)) (not_lt.mp (no_lt v w hv hw))

/-- The affine endpoint reflects order even though the witness need not be
injective elsewhere. -/
theorem endpoint_reflects {K : ℕ} {α : ExtOrd → ExtOrd} (hα : Witness (gTop K) α)
    (hK : 0 < K) {u v : Ordinal.{0}}
    (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
    {z : ExtOrd} (hz : ofOrd (limitPart u + K) ≤ α z) :
    ofOrd (limitPart v + K) ≤ z := by
  by_contra hn
  have hlt := not_le.mp hn
  rcases ExtOrd.cases z with rfl | rfl | ⟨w, rfl⟩
  · exact not_ofOrd_le_bot _ (hα.bot ▸ hz)
  · exact (not_lt_of_ge le_top hlt).elim
  · have hKn : (K : Ordinal.{0}) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hK)
    obtain ⟨t, ht, hwt⟩ := Ordinal.lt_add_iff hKn |>.mp (ofOrd_lt_ofOrd.mp hlt)
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp (ht.trans (Ordinal.natCast_lt_omega0 K))
    have hnK : n < K := Nat.cast_lt.mp ht
    have he := hz.trans (hα.mono (ofOrd_le_ofOrd.mpr hwt))
    rw [hv n hnK.le, ofOrd_le_ofOrd] at he
    exact not_lt_of_ge he (add_lt_add_right ht (limitPart u))

theorem invisible_readback {K n : ℕ} {α : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) {u v : Ordinal.{0}}
    (hv : ∀ m ≤ K, α (ofOrd (limitPart v + m)) = ofOrd (limitPart u + m))
    {z : ExtOrd} (hn : n < K) (hz : α z = ofOrd (limitPart u + n)) :
    z = ofOrd (limitPart v + n) := by
  obtain ⟨w, hw, hwo⟩ := invisible_preimage hα hn hz
  have he := strip_unique hα (Nat.zero_le n |>.trans_lt hn) hv hwo
  simpa only [he] using hw

private theorem ray_cases (K : ℕ) (u v : Ordinal.{0}) (x : ExtOrd) :
    FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v) x = ⊥ ∨
      ofOrd (limitPart u) ≤ x ∧ ofOrd (limitPart v) ≤
        FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v) x := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨w, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨le_top, ofOrd_le_ofOrd.mpr le_self_add⟩
  · rw [FiniteOrbitEmbedding.ray_ofOrd]
    by_cases hw : limitPart w < limitPart u
    · exact Or.inl (ite_eq_left hw)
    · rw [ite_eq_right hw]
      refine Or.inr ⟨ofOrd_le_ofOrd.mpr ((not_lt.mp hw).trans (limitPart_le w)), ?_⟩
      split_ifs <;> exact ofOrd_le_ofOrd.mpr le_self_add

/-- Construct the replacement strip directly from two owner witnesses and a
saturated invisible incidence. Every short source retains its ORIGINAL cap,
including unused strip points and all supported controller coordinates. -/
theorem exists_retuning {K i : ℕ} {α β τ : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) (hβ : Witness (gTop K) β) (hτ : Witness (gTop K) τ)
    {x γ M : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i))
    (hγ : SelfVis K γ) (hτbound : ∀ z, τ z ≤ γ) (hsat : τ (α x) = γ)
    (hp : γ ≤ β x) (hβbound : ∀ z, β z ≤ M) :
    ∃ (v : Ordinal.{0}) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      x = ofOrd (limitPart v + i) ∧ Witness (gTop K) ρ ∧
      γ ≤ δ ∧ δ ≤ M ∧ SelfVis K δ ∧
      ρ (ofOrd (limitPart u + K)) = δ ∧
      ρ (α x) = β x ∧
      (∀ n ≤ K, ρ (ofOrd (limitPart u + n)) = β (ofOrd (limitPart v + n))) ∧
      (∀ z, Short K z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ M := by
  obtain ⟨v, hv, _⟩ := invisible_preimage hα hi hx
  have hbf : γ ≤ β (ofOrd (limitPart v)) := floor_bound hβ hi hγ (hv ▸ hp)
  have htf : τ (ofOrd (limitPart u)) = γ := le_antisymm (hτbound _)
    (floor_bound hτ hi hγ (by rw [← hx, hsat]))
  let η := FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v)
  have hη : Witness (gTop K) η :=
    (FiniteOrbitEmbedding.ray_step K (limitPart_idem v)).normalizedWitness
  let κ := (β ∘ η) ∘ trim K
  have hκ : Witness (gTop K) κ := (bounded_comp hη hβ le_rfl).witness
  have hκread (z : ExtOrd) (hz : Short K z) : κ z = β (η z) := by
    simp only [κ, Function.comp_apply, trim_of_short hz]
  let ρ := fun z => max (τ z) (κ z)
  let δ := β (ofOrd (limitPart v + K))
  have hδ : γ ≤ δ := hbf.trans (hβ.mono (ofOrd_le_ofOrd.mpr le_self_add))
  have hδvis : SelfVis K δ := by
    have he := hβ.clause5 (ofOrd (limitPart v + K)) K
      (by rw [gTop_of_le le_rfl]; exact le_top) K le_rfl
    have hvv : SelfVis K (ofOrd (limitPart v + K)) := by
      rw [selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    rw [hvv] at he
    exact he.symm
  have hstrip (n : ℕ) (hn : n ≤ K) :
      ρ (ofOrd (limitPart u + n)) = β (ofOrd (limitPart v + n)) := by
    have hshort : Short K (ofOrd (limitPart u + n)) :=
      Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_limitPart_add_nat]; exact hn⟩)
    have he : η (ofOrd (limitPart u + n)) = ofOrd (limitPart v + n) := by
      simp only [η, FiniteOrbitEmbedding.ray_ofOrd, limitPart_limitPart_add_nat,
        lt_self_iff_false, ite_false, ite_true, finitePart_limitPart_add_nat, min_eq_left hn]
    change max _ _ = _
    rw [hκread _ hshort, he, max_eq_right]
    exact (hτbound _).trans (hbf.trans (hβ.mono (ofOrd_le_ofOrd.mpr le_self_add)))
  have hcap (z : ExtOrd) (hz : Short K z) : min (ρ z) γ = min (τ z) γ := by
    change min (max _ _) γ = _
    rw [hκread _ hz]
    rcases ray_cases K u v z with he | ⟨hzu, hzv⟩
    · change η z = ⊥ at he
      rw [he, hβ.bot, max_bot_right]
    · have htz : τ z = γ := le_antisymm (hτbound _) (htf ▸ hτ.mono hzu)
      have hbz : γ ≤ β (η z) := hbf.trans (hβ.mono hzv)
      rw [htz, max_eq_right hbz, min_eq_right hbz, min_self]
  refine ⟨v, ρ, δ, hv, hτ.max hκ, hδ, hβbound _, hδvis, hstrip K le_rfl,
    ?_, hstrip, hcap, ?_⟩
  · rw [hx, hstrip i hi.le, ← hv]
  · intro z
    apply max_le ((hτbound z).trans (hδ.trans (hβbound _)))
    -- The repaired composite has its bounded range even off the short grid.
    exact hβbound _

/-- The same constructed retuning reads EVERY occurrence from the saturated
strip, not just the occurrence used to choose it. Values beyond the endpoint
have the required prescribed-witness lower bound, derived from source order. -/
theorem exists_retuning_with_transfer {K i : ℕ} {α β τ : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) (hβ : Witness (gTop K) β) (hτ : Witness (gTop K) τ)
    {x γ M : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i))
    (hγ : SelfVis K γ) (hτbound : ∀ z, τ z ≤ γ) (hsat : τ (α x) = γ)
    (hp : γ ≤ β x) (hβbound : ∀ z, β z ≤ M) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd), Witness (gTop K) ρ ∧
      γ ≤ δ ∧ δ ≤ M ∧ SelfVis K δ ∧ ρ (ofOrd (limitPart u + K)) = δ ∧
      (∀ z n, n < K → α z = ofOrd (limitPart u + n) → ρ (α z) = β z) ∧
      (∀ z, ofOrd (limitPart u + K) ≤ α z → δ ≤ β z) ∧
      (∀ z, Short K z → min (ρ z) γ = min (τ z) γ) ∧ ∀ z, ρ z ≤ M := by
  obtain ⟨v, ρ, δ, hv, hρ, hγδ, hδM, hδvis, hend, _, hstrip, hcap, hbound⟩ :=
    exists_retuning hα hβ hτ hi hx hγ hτbound hsat hp hβbound
  obtain ⟨w, hw, hwo⟩ := invisible_preimage hα hi hx
  have he : limitPart w = limitPart v := by
    have heq := congrArg limitPart (ofOrd_inj.mp (hw.symm.trans hv))
    simpa only [limitPart_limitPart_add_nat] using heq
  have horbit (n : ℕ) (hn : n ≤ K) :
      α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
    simpa only [he] using hwo n hn
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, ?_, ?_, hcap, hbound⟩
  · intro z n hn hz
    have hread := invisible_readback hα horbit hn hz
    exact (congrArg ρ hz).trans ((hstrip n hn.le).trans (congrArg β hread).symm)
  · intro z hz
    have hlow := endpoint_reflects hα (Nat.zero_le i |>.trans_lt hi) horbit hz
    exact (hend.symm.trans (hstrip K le_rfl)).le.trans (hβ.mono hlow)

/-- The two witnesses consumed above are obtained from the actual locality
clauses at the prescribed owner. The source subcut bound is stated explicitly;
the arbitrary-face theorem must derive it from the grid geometry. -/
theorem exists_retuning_of_locality
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (d : D.below (D.cell c)) {i : ℕ} {u : Ordinal.{0}}
    (hi : i < D.grade c) (hsd : s d = ofOrd (limitPart u + i))
    (hunder : s d ≤ s ⟨c, GradedLe.refl _⟩)
    {γ : ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hsat : τ (s d) = γ) (hpd : γ ≤ p d) (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ (ofOrd (limitPart u + D.grade c)) = δ ∧
      ρ (s d) = min (p d) (p ⟨c, GradedLe.refl _⟩) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha : α (sem.E c d) = s d := (hαread d).trans (min_eq_left hunder)
  have hb : β (sem.E c d) = min (p d) (p self) := hβread d
  obtain ⟨_, ρ, δ, _, hρ, hγδ, hδM, hδvis, hend, hread, _, hcap, _⟩ :=
    exists_retuning hα hβ hτ hi (ha.trans hsd) hγ hτbound (ha ▸ hsat)
      (hb ▸ le_min hpd hpc.le) hβbound
  exact ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, by rwa [ha, hb] at hread, hcap⟩

/-- A proper owner at the upper grade has a source in the actual paired grid.
Coding alone would not suffice; its lawful grade and shortness fix the offset. -/
theorem profile_owner_grid {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} {K : ℕ}
    (a : PairedBoundarySections.Profile sem K) (c : Cell D) (hc : D.grade c = K) :
    a.val c ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)) := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp (a.property.2.1 c) with hb | ⟨b, n, hb, _, he⟩
  · rw [hb]
    exact PairedSlotComparison.sourceGrid_bot _ _
  · have hv : SelfVis K (a.val c) := hc ▸ (a.property.1.orderly c).symm
    have hlo : K ≤ n := by
      rwa [he, selfVis_ofOrd_iff, finitePart_mul_add] at hv
    have hhi : n ≤ K := by
      rcases a.property.2.2 c with hz | hz | ⟨w, hw, hshort⟩
      · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
      · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
      · have heq := ofOrd_inj.mp (he.symm.trans hw)
        simpa only [← heq, finitePart_mul_add] using hshort
    have hn : n = K := Nat.le_antisymm hhi hlo
    rw [he, hn]
    exact PairedSlotComparison.sourceGrid_endpoint (hb.trans (Nat.le_succ _))

/-- First-cut minimality gives the source-under-owner bound on every actual
subcut occurrence. It makes no assertion about unused off-grid decodings. -/
theorem source_under_owner {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} {K : ℕ}
    (a : PairedBoundarySections.Profile sem K) (c : Cell D) (hc : D.grade c = K)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)),
      z < h → τ z < γ) (hactive : γ ≤ τ (a.val c))
    (d : Cell D) (hd : a.val d < h) : a.val d ≤ a.val c := by
  have hh : h ≤ a.val c := by
    by_contra hn
    exact not_lt_of_ge hactive (hfirst _ (profile_owner_grid a c hc) (not_le.mp hn))
  exact hd.le.trans hh

/-- In the saturated-invisible branch, all retuning inputs come from the
lawful prescription, the actual source profile and its extracted cap receipt.
Neither a retuning map nor the source-under-owner bound is supplied. This
constructs the strip operator, not the subsequent coded whole completion. -/
theorem exists_retuning_from_prescription
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} (c : Cell D)
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ) (hγ : SelfVis (D.grade c) γ)
    (hτbound : ∀ z, τ z ≤ γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (d : D.below (D.cell c)) {i : ℕ} {u : Ordinal.{0}}
    (hi : i < D.grade c) (hsd : a.val d.1 = ofOrd (limitPart u + i))
    (hsub : a.val d.1 < h) (hpd : γ ≤ p d) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ (ofOrd (limitPart u + D.grade c)) = δ ∧
      ρ (a.val d.1) = min (p d) (p ⟨c, GradedLe.refl _⟩) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  have hactive : γ ≤ τ (a.val c) := by
    rw [hface ⟨c, GradedLe.refl _⟩, min_eq_right hpc.le]
  have hunder := source_under_owner a c rfl hfirst hactive d.1 hsub
  exact exists_retuning_of_locality c (a.property.1.toBelow (D.cell c)) hp d hi hsd
    hunder hτ hγ hτbound (by rw [hface d, min_eq_right hpd]) hpd hpc

end VaughtConjecture.Knight.OwnerStripRetuning

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OwnerFaceAlignment
section _Consolidated_005

/-! # Complete owner-face alignment at a constructed retuned cap

First-cut minimality is used only at actual grid endpoints. Saturated unused
offsets are handled by the owner's affine strip, not excluded. The result
aligns the prescription capped at its owner; restoring larger lower-grade
labels and constructing a whole coded extension remain separate operations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OwnerFaceAlignment

open Transform Value ExtOrd SharpWitnessComposition OwnerStripRetuning

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {K : ℕ}

theorem profile_code (a : PairedBoundarySections.Profile sem K) (d : Cell D) :
    a.val d = ⊥ ∨ ∃ b n : ℕ, b ≤ 2 * Fintype.card (Cell D) ∧ n ≤ K ∧
      a.val d = ofOrd (Ordinal.omega0 * b + n) := by
  rcases mem_codedAlphabet_iff.mp (a.property.2.1 d) with hb | ⟨b, n, hb, _, he⟩
  · exact Or.inl hb
  · refine Or.inr ⟨b, n, hb, ?_, he⟩
    rcases a.property.2.2 d with hz | hz | ⟨w, hw, hshort⟩
    · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
    · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
    · have heq := ofOrd_inj.mp (he.symm.trans hw)
      simpa only [← heq, finitePart_mul_add] using hshort

/-- Every saturated subcut occurrence lies in the strip ending at the first
reaching grid point. This includes sources at unused offsets of that strip. -/
theorem saturated_subcut (a : PairedBoundarySections.Profile sem K)
    {τ : ExtOrd → ExtOrd} (hτ : Monotone τ) {h γ : ExtOrd}
    (hvis : SelfVis K h)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (d : Cell D) (hd : a.val d < h) (hsat : γ ≤ τ (a.val d)) :
    ∃ (u : Ordinal.{0}) (n : ℕ), n < K ∧
      a.val d = ofOrd (limitPart u + n) ∧ h = ofOrd (limitPart u + K) := by
  rcases profile_code a d with hb | ⟨b, n, hb, hn, he⟩
  · rw [hb] at hd hsat
    exact (not_lt_of_ge hsat
      (hfirst ⊥ (PairedSlotComparison.sourceGrid_bot _ _) hd)).elim
  have hgrid := PairedSlotComparison.sourceGrid_endpoint (j := K)
    (hb.trans (Nat.le_succ _))
  have hnlt : n < K := by
    by_contra hnot
    have hnK : n = K := le_antisymm hn (not_lt.mp hnot)
    rw [he, hnK] at hd hsat
    exact not_lt_of_ge hsat (hfirst _ hgrid hd)
  have hround : extVisibilityReplace (a.val d) K K =
      ofOrd (Ordinal.omega0 * b + K) := by
    rw [he, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_mul_add]; exact hnlt), ordinalReplace,
      limitPart_mul_add]
  have hle : ofOrd (Ordinal.omega0 * b + K) ≤ h := by
    rw [← hround, ← hvis]
    exact evr_mono hd.le le_rfl
  have hge : h ≤ ofOrd (Ordinal.omega0 * b + K) := by
    by_contra hnot
    have hs : a.val d ≤ ofOrd (Ordinal.omega0 * b + K) := by
      rw [← hround]
      exact le_extVisibilityReplace_self _ _
    exact not_lt_of_ge (hsat.trans (hτ hs)) (hfirst _ hgrid (not_le.mp hnot))
  refine ⟨Ordinal.omega0 * b, n, hnlt, ?_, ?_⟩
  · simpa only [limitPart_mul] using he
  · simpa only [limitPart_mul] using le_antisymm hge hle

/-- Construct both branches of complete face alignment from actual owner
localities. No alignment or retuning is an input. The raised-output alignment
is for the owner-capped prescription, not for arbitrary larger lower labels. -/
theorem exists_face_alignment (c : Cell D)
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hvis : SelfVis (D.grade c) h) (hreach : τ h = γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e : D.below (D.cell c), min (p e) δ = min (ρ (a.val e.1)) δ) ∧
      (∀ e : D.below (D.cell c),
        δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ a.val e.1) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let s : D.below (D.cell c) → ExtOrd := fun e => a.val e.1
  let M := p self
  by_cases halign : ∀ e : D.below (D.cell c), γ < min (p e) M → h ≤ s e
  · refine ⟨τ, γ, hτ, le_rfl, hpc.le, hγ, hreach, ?_, halign,
      fun _ _ => rfl, fun z => (hτbound z).trans hpc.le⟩
    intro e
    rw [min_eq_left (hτbound _), hface]
  push Not at halign
  obtain ⟨d, hpd, hsub⟩ := halign
  have hsd : s d < h := hsub
  have hsat : γ ≤ τ (a.val d.1) := by
    rw [hface d, min_eq_right (lt_of_lt_of_le hpd (min_le_left _ _)).le]
  obtain ⟨u, i, hi, hdi, hendpoint⟩ := saturated_subcut a hτ.mono hvis hfirst d.1 hsd hsat
  have howner : h ≤ a.val c := by
    by_contra hn
    have hb := hfirst _ (profile_owner_grid a c rfl) (not_le.mp hn)
    rw [hface self, min_eq_right hpc.le] at hb
    exact lt_irrefl _ hb
  have hs : RespectsSemanticsBelow sem (D.cell c) s := a.property.1.toBelow (D.cell c)
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha (e : D.below (D.cell c)) (he : s e < h) : α (sem.E c e) = s e :=
    (hαread e).trans (min_eq_left (he.le.trans howner))
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, hstrip, habove, hcap, hbound⟩ :=
    exists_retuning_with_transfer hα hβ hτ hi ((ha d hsd).trans hdi) hγ hτbound
      (by rw [ha d hsd]; exact le_antisymm (hτbound _) hsat)
      (by rw [hβread d]; exact hpd.le) hβbound
  have hρh : ρ h = δ := hendpoint ▸ hend
  have subread (e : D.below (D.cell c)) (he : s e < h) :
      min (p e) M = ρ (s e) := by
    by_cases hlo : τ (s e) < γ
    · have hpread : p e = τ (s e) := AmbientGradeCharts.eq_of_cap_below
        (by rw [min_eq_left (hτbound _)]; exact (hface e).symm) hlo
      have hρread : ρ (s e) = τ (s e) :=
        AmbientGradeCharts.eq_of_cap_below (hcap _ (a.property.2.2 e.1)) hlo
      rw [hpread, hρread, min_eq_left (hlo.le.trans hpc.le)]
    · obtain ⟨w, n, hn, heq, hwe⟩ :=
        saturated_subcut a hτ.mono hvis hfirst e.1 he (not_lt.mp hlo)
      have hfloor : limitPart w = limitPart u := by
        have heq := congrArg limitPart (ofOrd_inj.mp (hwe.symm.trans hendpoint))
        simpa only [limitPart_limitPart_add_nat] using heq
      rw [hfloor] at heq
      exact (hβread e).symm.trans
        ((hstrip (sem.E c e) n hn ((ha e he).trans heq)).symm.trans
          (congrArg ρ (ha e he)))
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, hcap, hbound⟩
  · intro e
    by_cases he : s e < h
    · have hc : min (min (p e) M) δ = min (p e) δ := by
        rw [min_assoc, min_eq_right hδM]
      rw [← hc, subread e he]
    · have has : ofOrd (limitPart u + D.grade c) ≤ α (sem.E c e) := by
        rw [hαread e, ← hendpoint]
        exact le_min (not_lt.mp he) howner
      have hpe : δ ≤ p e := (habove _ has).trans
        ((hβread e).le.trans (min_le_left _ _))
      rw [min_eq_right hpe, min_eq_right (hρh ▸ hρ.mono (not_lt.mp he))]
  · intro e hhigh
    by_contra hn
    have he := not_le.mp hn
    have hle : min (p e) M ≤ δ := by
      rw [subread e he, ← hρh]
      exact hρ.mono he.le
    exact not_lt_of_ge hle hhigh

/-- A finite tail strictly beyond the actual source grid is constructed;
this does not claim that appending that tail fits the frozen profile alphabet. -/
theorem grid_tail_room {h : ExtOrd}
    (hh : h ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D))) :
    h < ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 2 : ℕ)) := by
  apply (PairedBoundarySections.grid_bound K hh).trans_lt
  change ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 1 : ℕ) + K) < _
  apply ofOrd_lt_ofOrd.mpr
  have he : (2 * Fintype.card (Cell D) + 2 : ℕ) =
      (2 * Fintype.card (Cell D) + 1) + 1 := by omega
  conv_rhs => rw [he, Nat.cast_add, Nat.cast_one, mul_add, mul_one]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 K) _

/-- Construct a lawful aligned coded face and its literal owner-capped
readback. Its complete source prefix is preserved at the original grid cut.
Neither the retuning nor the aligned prescription is supplied. -/
theorem exists_coded_face (c : Cell D)
    [Fintype (D.below (D.cell c))]
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hh : h ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)))
    (hpos : h ≠ ⊥) (hreach : τ h = γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd) (f : D.below (D.cell c) → ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      RespectsSemanticsBelow sem (D.cell c) f ∧
      (∀ e, min (f e) h = min (a.val e.1) h) ∧
      f = AlignedCutEncoding.encode (fun e => a.val e.1)
        (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * Fintype.card (Cell D) + 2) h δ ∧
      (∀ e, PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * Fintype.card (Cell D) + 2) ρ δ (f e) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (a.val e.1)) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  have hvis := PairedSlotComparison.sourceGrid_visible hh
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, hread, halign, hcap, _⟩ :=
    exists_face_alignment c a hp hτ hγ hτbound hvis hreach hfirst hface hpc
  let p₀ := fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)
  let s := fun e : D.below (D.cell c) => a.val e.1
  let b := 2 * Fintype.card (Cell D) + 2
  let f := AlignedCutEncoding.encode s p₀ (D.grade c) b h δ
  have hroom := grid_tail_room hh
  have hp₀ : RespectsSemanticsBelow sem (D.cell c) p₀ :=
    hp.cap (hp.orderly ⟨c, GradedLe.refl _⟩).symm
  refine ⟨ρ, δ, f, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, rfl, ?_, hread, hcap⟩
  · exact AlignedCutEncoding.encode_respects (a.property.1.toBelow (D.cell c)) hp₀
      (fun e => e.2.2) hvis hpos hδvis hroom halign
  · exact AlignedCutEncoding.encode_cap s p₀ hroom halign
  · intro e
    apply AlignedCutEncoding.decode_encode s p₀ hρ.mono hroom hρh.ge
    intro d
    change min (ρ (a.val d.1)) δ = min (min (p d) (p ⟨c, GradedLe.refl _⟩)) δ
    rw [min_assoc, min_eq_right hδM]
    exact (hread d).symm

end VaughtConjecture.Knight.OwnerFaceAlignment

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OwnerLocalAlignment
section _Consolidated_006

/-! # Owner alignment without a fixed source grid

The source is an actual lawful section on the owner's lower domain. V-C's
owner-local endpoint collects precisely its saturated observations. The original
owner-locality retuning then applies without a profile-cardinality grid or an
assumed alignment conclusion. Long semantic source rows remain unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OwnerLocalAlignment
open Transform Value ExtOrd SharpWitnessComposition OwnerStripRetuning OwnerLocalEndpoint
noncomputable section

theorem saturated_subcut {X : Type*} {j : ℕ} {s p : X → ExtOrd} {c : X}
    {τ : ExtOrd → ExtOrd} {γ h : ExtOrd} (sat : Saturation j s p c τ γ)
    (H : IsEndpoint j s τ γ h) (d : X) (hd : s d < h) (hsat : τ (s d) = γ) :
    ∃ (u : Ordinal.{0}) (n : ℕ), n < j ∧
      s d = ofOrd (limitPart u + n) ∧ h = ofOrd (limitPart u + j) := by
  have hnv := H.not_selfVis_of_lt hd hsat
  rcases ExtOrd.cases (s d) with hb | ht | ⟨u, hu⟩
  · exact (hnv (hb ▸ selfVis_bot j)).elim
  · exact (sat.proper d ht).elim
  · have hn : finitePart u < j := by
      by_contra hn
      exact hnv (hu ▸ selfVis_ofOrd_iff.mpr (not_lt.mp hn))
    refine ⟨u, finitePart u, hn, ?_, ?_⟩
    · simpa only [limitPart_add_finitePart] using hu
    · have he := H.strip hd hsat
      rw [endpoint, hu, extVisibilityReplace_of_finitePart_lt hn] at he
      exact he.symm

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D}

/-- Internal alignment at the constructed owner-local endpoint. -/
theorem alignment_at_endpoint (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hshort : ∀ e, Short (D.grade c) (s e))
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ)
    (sat : Saturation (D.grade c) s p ⟨c, GradedLe.refl _⟩ τ γ)
    (H : IsEndpoint (D.grade c) s τ γ h) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      (∀ e, δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ s e) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  have hτbound := sat.bound
  have hpc := sat.cap
  have hface := sat.face
  have hreach := H.reach sat
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let M := p self
  by_cases halign : ∀ e : D.below (D.cell c), γ < min (p e) M → h ≤ s e
  · refine ⟨τ, γ, hτ, le_rfl, hpc.le, hγ, hreach, ?_, halign,
      fun _ _ => rfl, fun z => (hτbound z).trans hpc.le⟩
    intro e
    rw [min_eq_left (hτbound _), hface]
  push Not at halign
  obtain ⟨d, hpd, hsub⟩ := halign
  have hsd : s d < h := hsub
  have hsat : γ ≤ τ (s d) := by
    rw [hface d, min_eq_right (lt_of_lt_of_le hpd (min_le_left _ _)).le]
  obtain ⟨u, i, hi, hdi, hendpoint⟩ := saturated_subcut sat H d hsd (le_antisymm (hτbound _) hsat)
  have howner : h ≤ s self := H.le_owner sat
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha (e : D.below (D.cell c)) (he : s e < h) : α (sem.E c e) = s e :=
    (hαread e).trans (min_eq_left (he.le.trans howner))
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, hstrip, habove, hcap, hbound⟩ :=
    exists_retuning_with_transfer hα hβ hτ hi ((ha d hsd).trans hdi) hγ hτbound
      (by rw [ha d hsd]; exact le_antisymm (hτbound _) hsat)
      (by rw [hβread d]; exact hpd.le) hβbound
  have hρh : ρ h = δ := hendpoint ▸ hend
  have subread (e : D.below (D.cell c)) (he : s e < h) :
      min (p e) M = ρ (s e) := by
    by_cases hlo : τ (s e) < γ
    · have hpread : p e = τ (s e) := AmbientGradeCharts.eq_of_cap_below
        (by rw [min_eq_left (hτbound _)]; exact (hface e).symm) hlo
      have hρread : ρ (s e) = τ (s e) :=
        AmbientGradeCharts.eq_of_cap_below (hcap _ (hshort e)) hlo
      rw [hpread, hρread, min_eq_left (hlo.le.trans hpc.le)]
    · obtain ⟨w, n, hn, heq, hwe⟩ :=
        saturated_subcut sat H e he (le_antisymm (hτbound _) (not_lt.mp hlo))
      have hfloor : limitPart w = limitPart u := by
        have heq := congrArg limitPart (ofOrd_inj.mp (hwe.symm.trans hendpoint))
        simpa only [limitPart_limitPart_add_nat] using heq
      rw [hfloor] at heq
      exact (hβread e).symm.trans
        ((hstrip (sem.E c e) n hn ((ha e he).trans heq)).symm.trans
          (congrArg ρ (ha e he)))
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, hcap, hbound⟩
  · intro e
    by_cases he : s e < h
    · have hc : min (min (p e) M) δ = min (p e) δ := by
        rw [min_assoc, min_eq_right hδM]
      rw [← hc, subread e he]
    · have has : ofOrd (limitPart u + D.grade c) ≤ α (sem.E c e) := by
        rw [hαread e, ← hendpoint]
        exact le_min (not_lt.mp he) howner
      have hpe : δ ≤ p e := (habove _ has).trans
        ((hβread e).le.trans (min_le_left _ _))
      rw [min_eq_right hpe, min_eq_right (hρh ▸ hρ.mono (not_lt.mp he))]
  · intro e hhigh
    by_contra hn
    have he := not_le.mp hn
    have hle : min (p e) M ≤ δ := by
      rw [subread e he, ← hρh]
      exact hρ.mono he.le
    exact not_lt_of_ge hle hhigh

/-- The endpoint and retuning are constructed from lawful owner data. No source
grid, first-reaching-grid assertion, or alignment conclusion is an input. -/
theorem exists_alignment (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hproper : ∀ e, s e ≠ ⊤) (hshort : ∀ e, Short (D.grade c) (s e))
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e, τ (s e) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      IsEndpoint (D.grade c) s τ γ h ∧
      ⊥ < h ∧ h ≠ ⊤ ∧ SelfVis (D.grade c) h ∧ h ≤ s ⟨c, GradedLe.refl _⟩ ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      (∀ e, δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ s e) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  let sat : Saturation (D.grade c) s p ⟨c, GradedLe.refl _⟩ τ γ :=
    Saturation.of_witness hτ hτbound hpos hpc hface hproper
      (hs.orderly ⟨c, GradedLe.refl _⟩).symm
  obtain ⟨h, H, hhpos, hhtop, hvis, _, howner, _⟩ := exists_isEndpoint sat
  exact ⟨h, by
    obtain ⟨ρ, δ, hrest⟩ := alignment_at_endpoint c hs hp hshort hτ hγ sat H
    exact ⟨ρ, δ, H, hhpos, hhtop, hvis, howner, hrest⟩⟩

/-- A finite tail budget follows from an explicit complete-inventory bound.
The number `m` is not tied to the cardinality of the prescribed owner face. -/
theorem tail_room {j m : ℕ} {x : ExtOrd}
    (hx : x ≤ ofOrd (Ordinal.omega0 * (2 * m : ℕ) + j)) :
    x < ofOrd (Ordinal.omega0 * (2 * m + 1 : ℕ)) :=
  hx.trans_lt (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by omega)) j))

/-- Construct the lawful encoded owner face and exact owner-capped readback.
The complete source inventory controls the tail budget; the local endpoint is
produced from the actual owner observations, not a separately assumed grid. -/
theorem exists_coded_face (c : Cell D) [Fintype (D.below (D.cell c))]
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hproper : ∀ e, s e ≠ ⊤) (hshort : ∀ e, Short (D.grade c) (s e))
    (m : ℕ)
    (hbudget : s ⟨c, GradedLe.refl _⟩ ≤ ofOrd (Ordinal.omega0 * (2 * m : ℕ) + D.grade c))
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e, τ (s e) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd)
        (f : D.below (D.cell c) → ExtOrd),
      IsEndpoint (D.grade c) s τ γ h ∧
      ⊥ < h ∧ SelfVis (D.grade c) h ∧ h ≤ s ⟨c, GradedLe.refl _⟩ ∧
      h < ofOrd (Ordinal.omega0 * (2 * m + 1 : ℕ)) ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      RespectsSemanticsBelow sem (D.cell c) f ∧
      (∀ e, min (f e) h = min (s e) h) ∧
      f = AlignedCutEncoding.encode s (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * m + 1) h δ ∧
      (∀ e, PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * m + 1) ρ δ (f e) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  obtain ⟨h, ρ, δ, H, hhpos, _, hvis, howner, hρ, hγδ, hδM, hδvis, hρh,
      hread, halign, hcap, _⟩ :=
    exists_alignment c hs hp hproper hshort hτ hγ hpos hτbound hface hpc
  let p₀ := fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)
  let f := AlignedCutEncoding.encode s p₀ (D.grade c) (2 * m + 1) h δ
  have hroom := tail_room (howner.trans hbudget)
  have hp₀ : RespectsSemanticsBelow sem (D.cell c) p₀ :=
    hp.cap (hp.orderly ⟨c, GradedLe.refl _⟩).symm
  refine ⟨h, ρ, δ, f, H, hhpos, hvis, howner, hroom,
    hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, rfl, ?_, hread, hcap⟩
  · exact AlignedCutEncoding.encode_respects hs hp₀ (fun e => e.2.2)
      hvis hhpos.ne' hδvis hroom halign
  · exact AlignedCutEncoding.encode_cap s p₀ hroom halign
  · intro e
    apply AlignedCutEncoding.decode_encode s p₀ hρ.mono hroom hρh.ge
    intro d
    change min (ρ (s d)) δ = min (min (p d) (p ⟨c, GradedLe.refl _⟩)) δ
    rw [min_assoc, min_eq_right hδM]
    exact (hread d).symm

end
end VaughtConjecture.Knight.OwnerLocalAlignment

end

end _Consolidated_006
