/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer092
public import VaughtConjecture.Layer103
public import VaughtConjecture.Layer107

/-!
# `VaughtConjecture.Layer114`

DAG-level consolidated bundle of 12 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalGradeCutSections
section _Consolidated_001

/-! # Constructed sections retaining higher proper owners

Normalize the complete old field inventory while constructing its grade-j layer, then splice back
the entire proper boundary. The boundary may have higher-grade active owners.
Their rows and labels remain literal. No overlap compatibility, future locality
or lower completion is supplied as an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalGradeCutSections

open Transform Value ExtOrd SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev boundary := GradeCutBoundary.scheme D j
abbrev boundaryRows := GradeCutBoundary.rows D j sem
abbrev Profiles := CanonicalFieldLayer.Profile (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j)
abbrev lower := CanonicalFieldLayer.scheme (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
abbrev lowerRows := CanonicalFieldLayer.rows (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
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
  CanonicalFieldLayer.inherited_row (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j hj hA hproper).IsConsistent :=
  GradeCutLayerRows.consistent D (Profiles sem j) j hj hA hproper sem
    (lowerRows sem j hj hA hproper) (overlap sem j hj hA hproper) hs
    (CanonicalFieldLayer.consistent (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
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
variable (ht : ∀ d : Cell D, p d ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j hj hA) → ExtOrd :=
  CanonicalFieldLayer.sectionOf (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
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
    (CanonicalFieldLayer.section_old (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper) (sectionOf sem j hj hA hproper hp ht G C) :=
  GradeCutLayerRows.glue_respects D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) hp
    (CanonicalFieldLayer.section_lawful (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)
    (CanonicalFieldLayer.section_old (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)

theorem section_bound (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) : sectionOf sem j hj hA hproper hp ht G C d ≤ C := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hb c
  | inr q =>
    exact CanonicalFieldLayer.section_bound (boundaryRows sem j) j
      (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hC
      hb _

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
    exact CanonicalFieldLayer.section_supported (boundaryRows sem j) j
      (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hjK hCG _

theorem section_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d : Cell D, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hp ht G C)
      (sectionOf sem j hj hA hproper hq htq G C) h := by
  have hl := CanonicalFieldLayer.section_agreement (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) ht
    (GradeCutBoundary.restrict_respects D j sem hq) htq hG hC hh hhC hag
  intro d
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hag c
  | inr q => exact hl _

include hp ht in
/-- The lower layer is constructed, not supplied. Higher proper owners may be
active above the agreement cap. The entire canonical inventory is proper-valued;
literal-top extension is a separate obligation. -/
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
end VaughtConjecture.Knight.CanonicalGradeCutSections

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalMixedGradeLayers
section _Consolidated_002

/-! # Canonical coupled controller rows over the full field inventory

Retained proper owners may have the upper grade. Separation uses their scope,
not an artificial strict grade bound. The lower full-scope controllers and all
proper owners are retained literally; their source readings are constructed by
the grade-cut section operator on the entire enlarged lower carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalMixedGradeLayers

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev lowerScheme := CanonicalGradeCutSections.scheme sem j hj hjA
abbrev lowerSem := CanonicalGradeCutSections.rows sem j hj hjA hproper
abbrev lowerOld := CanonicalGradeCutSections.old sem j hj hjA

variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

include hg hjk in
theorem lower_grade (d : Cell (lowerScheme sem j hj hjA)) :
    (lowerScheme sem j hj hjA).grade d ≤ k := by
  rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c => exact hg c
  | inr q => exact hjk.le

include hproper hjk in
theorem lower_separated (d : Cell (lowerScheme sem j hj hjA)) :
    ¬ GradedLe (A, k) ((lowerScheme sem j hj hjA).cell d) := by
  rw [SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c =>
    intro hc
    exact hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc.1)
  | inr q => exact fun hc => (not_le_of_gt hjk) hc.2

abbrev upperGrid := sourceGrid k (Fintype.card (Cell D))
abbrev upperCeiling := PairedBoundarySections.ceiling (D := D) k

abbrev lowerSection (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    Cell (lowerScheme sem j hj hjA) → ExtOrd :=
  CanonicalGradeCutSections.sectionOf sem j hj hjA hproper q.property.1
    q.property.2.2
    (upperGrid (D := D) k) (upperCeiling (D := D) k)

include hjk in
theorem grid_lower_visible {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) :
    SelfVis j h := selfVis_mono (sourceGrid_visible hh) hjk.le

include hjk in
theorem lowerSection_lawful (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    RespectsSemantics (lowerSem sem j hj hjA hproper)
      (lowerSection sem j hj hjA hproper k q) :=
  CanonicalGradeCutSections.section_lawful sem j hj hjA hproper q.property.1 _
    (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))

theorem lowerSection_old (q : CanonicalFieldLayer.Profile sem k (Cell D) id) (d : Cell D) :
    lowerSection sem j hj hjA hproper k q (lowerOld sem j hj hjA d) = q.val d :=
  CanonicalGradeCutSections.section_old sem j hj hjA hproper q.property.1 _ d

include hjk in
theorem lowerSection_bound (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lowerSection sem j hj hjA hproper k q d ≤ upperCeiling (D := D) k :=
  CanonicalGradeCutSections.section_bound sem j hj hjA hproper q.property.1 _
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (CanonicalFieldLayer.profile_bound sem k (Cell D) id q) d

include hjk in
theorem lowerSection_supported (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem j hj hjA hproper k q d) :=
  CanonicalGradeCutSections.section_supported sem j hj hjA hproper q.property.1 _ hjk.le
    (sourceGrid_endpoint le_rfl) d

include hjk in
theorem lowerSection_short (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    Short k (lowerSection sem j hj hjA hproper k q d) :=
  PairedCoupledSections.supported_short (fun _ hh => PairedBoundarySections.grid_short k hh)
    (CanonicalFieldLayer.profile_short sem k (Cell D) id q)
    (lowerSection_supported sem j hj hjA hproper k hjk q d)

include hjk in
theorem lowerSection_agreement (p q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem j hj hjA hproper k p)
      (lowerSection sem j hj hjA hproper k q) h :=
  CanonicalGradeCutSections.section_agreement sem j hj hjA hproper p.property.1 _ q.property.1 _
    (fun _ hz => grid_lower_visible j k hjk hz)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl)) hh
    (PairedBoundarySections.grid_bound k hh) hag

abbrev scheme := SourceLayerCarrier.scheme (lowerScheme sem j hj hjA)
  (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA

abbrev oldCell (d : Cell (lowerScheme sem j hj hjA)) : Cell (scheme sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.toCell (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA (.inl d)

abbrev controller (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :=
  SourceLayerCarrier.controller (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA q

def member (c : SourcePrefixLayer.Controller (scheme sem j hj hjA k hk hkA) k) :
    CanonicalFieldLayer.Profile sem k (Cell D) id :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm c

theorem member_controller (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm_apply_apply q

abbrev ownerEquiv (c : Cell (lowerScheme sem j hj hjA)) :=
  SeparatedSourceLayerCarrier.ownerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c

def lower (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d with
  | .inl x => lowerSection sem j hj hjA hproper k q x
  | .inr _ => ⊥

theorem lower_old (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lower sem j hj hjA hproper k hk hkA q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  simp only [lower, oldCell, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem j hj hjA k hk hkA) k (Cell D) where
  base := SeparatedSourceLayerCarrier.base (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
        (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d with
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
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    rw [lower_old]
    exact lowerSection_bound sem j hj hjA hproper k hjk _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
      lower sem j hj hjA hproper k hk hkA _ (oldCell sem j hj hjA k hk hkA d.1))
    simpa only [lower_old] using
      (lowerSection_lawful sem j hj hjA hproper k hjk _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    simpa only [lower_old] using
      lowerSection_agreement sem j hj hjA hproper k hjk _ _ hh hag x

abbrev rows := (data sem j hj hjA hproper k hg hk hkA hjk).rows
abbrev source (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :=
  (data sem j hj hjA hproper k hg hk hkA hjk).profile (controller sem j hj hjA k hk hkA q)

theorem source_lower (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    source sem j hj hjA hproper k hg hk hkA hjk q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) d)]
  change lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : CanonicalFieldLayer.Profile sem k (Cell D) id) (d : Cell D) :
    source sem j hj hjA hproper k hg hk hkA hjk q
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q.val d := by
  rw [source_lower, lowerSection_old sem j hj hjA hproper k]

theorem inherited_row (c : Cell (lowerScheme sem j hj hjA))
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E (oldCell sem j hj hjA k hk hkA c)
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk c d) =
      (lowerSem sem j hj hjA hproper).E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem inherited_order : StrictMono (oldCell sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.old_order _ _ _ _ _

theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA c))
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk (lowerOld sem j hj hjA c)
        (GradeCutLayerCarrier.ownerEquiv D (CanonicalGradeCutSections.Profiles sem j)
          j hj hjA hproper c d)) = sem.E c d := by
  rw [inherited_row]
  exact CanonicalGradeCutSections.old_row sem j hj hjA hproper c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  have he : (data sem j hj hjA hproper k hg hk hkA hjk).base.E
      (oldCell sem j hj hjA k hk hkA x) ∘ ownerEquiv sem j hj hjA hproper k hk hkA hjk x =
      (lowerSem sem j hj hjA hproper).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact CanonicalGradeCutSections.consistent sem j hj hjA hproper hs x

theorem source_agreement (p q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem j hj hjA hproper k hg hk hkA hjk p)
      (source sem j hj hjA hproper k hg hk hkA hjk q) h := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).profile_prefix hh
  change Agree (member sem j hj hjA hproper k hk hkA hjk
      (controller sem j hj hjA k hk hkA p)).val
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)).val h
  simpa only [member_controller] using hag

theorem source_supported (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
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
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    rw [source_lower]
    exact lowerSection_supported sem j hj hjA hproper k hjk q x

theorem source_short (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    Short k (source sem j hj hjA hproper k hg hk hkA hjk q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => PairedBoundarySections.grid_short k hh)
    (CanonicalFieldLayer.profile_short sem k (Cell D) id q)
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
    cases he : SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA c with
    | inl a =>
      rw [he] at hs
      exact (hproper a hs).elim
    | inr q => exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutLayerCarrier.exhaustive D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA c hjc
  obtain ⟨e, rfl⟩ := (GradeCutLayerCarrier.belowEquiv D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA _ hjc).surjective d
  have he := CanonicalGradeCutSections.lower_row sem j hj hjA hproper a
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  have hv := CanonicalFieldLayer.full_source_short
    (CanonicalGradeCutSections.boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hjA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) a
    (by simpa only [CellScheme.scope, GradeCutLayerCarrier.embed_cell] using hc)
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutLayerCarrier.embed_cell D (CanonicalGradeCutSections.Profiles sem j)
      j hj hjA a))).mpr hv

theorem lower_proper_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    {r : Cell (lowerScheme sem j hj hjA) → ExtOrd}
    (hread : ∀ d, r (lowerOld sem j hj hjA d) = p d)
    (c : Cell (lowerScheme sem j hj hjA)) (hc : (lowerScheme sem j hj hjA).scope c ≠ A) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper)
      ((lowerScheme sem j hj hjA).cell c) (fun d => r d.1) := by
  have hc' : (lowerScheme sem j hj hjA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA c hc'
  apply (GradeCutLayerRows.old_respects_iff D (CanonicalGradeCutSections.Profiles sem j) j hj hjA
    hproper sem (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) x _).mpr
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
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA x hx
    change Short k (lower sem j hj hjA hproper k hk hkA _
      (oldCell sem j hj hjA k hk hkA y))
    rw [lower_old]
    exact lowerSection_short sem j hj hjA hproper k hjk _ y
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem j hj hjA hproper k hk hkA hjk y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) y z
    change (data sem j hj hjA hproper k hg hk hkA hjk).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA (.inl y)
    change Short ((scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y)) _
    rw [show (scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y) =
      (lowerScheme sem j hj hjA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem j hj hjA hproper y
      ((congrArg Prod.fst hi).symm.trans hs) z

abbrev normalized {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) : CanonicalFieldLayer.Profile sem k (Cell D) id :=
  CanonicalFieldLayer.encode sem k (Cell D) id hg hp ht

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
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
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
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hh : h ∈ G)
    (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC htp htq hag
  have hs := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    (normalized sem k hg hp htp) (normalized sem k hg hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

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
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hh : h ∈ G)
    (hhC : h ≤ C) (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, s (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q d) ∧
      Agree r s h :=
  ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C,
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC,
    section_agreement sem j hj hjA hproper k hg hk hkA hjk hp hq htp htq
      hG hC hh hhC hag⟩

end
end VaughtConjecture.Knight.CanonicalMixedGradeLayers

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalLowerDomain
section _Consolidated_003

/-! # The actual lower domain of the canonical two-layer output

Adding the upper layer does not alter the lower-grade domain, its rows, or
availability. These are literal occurrence equivalences, not an assumption
that an arbitrary lower ambient extends to the whole output.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerDomain
open Transform Value ExtOrd CanonicalMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

def upperEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (lowerScheme sem j hj hjA).below BJ ≃ (scheme sem j hj hjA k hk hkA).below BJ :=
  Equiv.ofBijective (fun d => ⟨oldCell sem j hj hjA k hk hkA d.1, by
    simpa only [oldCell, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using d.2⟩)
    ⟨by
      intro d e he
      exact Subtype.ext ((inherited_order sem j hj hjA k hk hkA).injective
        (congrArg Subtype.val he)), by
      intro d
      have hd : (scheme sem j hj hjA k hk hkA).cell d.1 ≠ (A, k) := by
        intro he
        have hg := d.2.2
        rw [he] at hg
        exact (not_le_of_gt hjk) (hg.trans hBJ)
      obtain ⟨e, he⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
        (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d.1 hd
      have hem : GradedLe ((lowerScheme sem j hj hjA).cell e) BJ := by
        have hm := d.2
        rw [he, SourceLayerCarrier.cell_toCell] at hm
        exact hm
      exact ⟨⟨e, hem⟩, Subtype.ext he.symm⟩⟩

theorem upperEquiv_cell (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (lowerScheme sem j hj hjA).below BJ) :
    (scheme sem j hj hjA k hk hkA).cell
      (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ d).1 =
      (lowerScheme sem j hj hjA).cell d.1 :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d.1)

theorem upper_respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (lowerScheme sem j hj hjA).below BJ → ExtOrd) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ).symm) := by
  apply respects_iff_of_equiv (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ)
    (fun d => ?_) (fun d e => ?_) (fun b d _ => ?_) p
  · exact (congrArg Prod.snd (upperEquiv_cell sem j hj hjA k hk hkA hjk BJ hBJ d)).symm
  · change ((lowerScheme sem j hj hjA).cell d.1).1 ⊆
        ((lowerScheme sem j hj hjA).cell e.1).1 ↔ _
    simp only [CellScheme.scope, upperEquiv_cell]
  · exact (inherited_row sem j hj hjA hproper k hg hk hkA hjk b.1 d).symm

def equiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (CanonicalGradeCutSections.lower sem j hj hjA).below BJ ≃
      (scheme sem j hj hjA k hk hkA).below BJ :=
  (GradeCutLayerCarrier.belowEquiv D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA BJ hBJ).trans (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ)

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (CanonicalGradeCutSections.lower sem j hj hjA).below BJ → ExtOrd) :
    RespectsSemanticsBelow (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (equiv sem j hj hjA k hk hkA hjk BJ hBJ).symm) := by
  exact (GradeCutLayerRows.lower_respects_iff D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA hproper sem (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper)
    (CanonicalGradeCutSections.overlap sem j hj hjA hproper) BJ hBJ p).trans
    (upper_respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hBJ _)

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.2 ≤ j)
    {q : (scheme sem j hj hjA k hk hkA).below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ q) :
    RespectsSemanticsBelow (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) BJ
      (q ∘ equiv sem j hj hjA k hk hkA hjk BJ hBJ) := by
  apply (respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

end
end VaughtConjecture.Knight.CanonicalLowerDomain

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalMixedAmbient
section _Consolidated_004

/-! # Arbitrary ambients on the constructed two-grade carrier

Availability on the new canonical rows chooses an actual canonical upper source
profile. Its clipped locality
witness reads the complete ambient cap vector, including both controller
layers. No hypothesis identifies the ambient with a constructed section.
The first reaching grid cut is produced, but prescribed-owner retuning at
that cut is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalMixedAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

private def seed : CanonicalFieldLayer.Profile sem k (Cell D) id :=
  CanonicalFieldLayer.encode sem k (Cell D) id hg (p := fun _ => ⊥)
    (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

abbrev target := (scheme sem j hj hjA k hk hkA).below (A, k)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    (d : target sem j hj hjA k hk hkA)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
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
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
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
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd),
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
end VaughtConjecture.Knight.CanonicalMixedAmbient

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalMixedPrefix
section _Consolidated_005

/-! # Constructed source-prefix sections on the canonical two-grade carrier

A lawful proper old-boundary repair agreeing with a canonical source at a
positive source-grid cut extends over both controller layers. Normalization,
the supported inverse, output lawfulness and every auxiliary source cap are
constructed here. This is source-prefix completion, not yet decoding against
an arbitrary ambient at an unrelated external cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalMixedPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalMixedGradeLayers
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

/-- No supported inverse, coded completion, or output lawfulness is assumed.
The proper repaired old boundary is the input produced by ordinary old-face
amalgamation. Every actual controller coordinate retains its source cap. -/
theorem exists_section
    (a : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (grid k B) = min (p d) (grid k B)) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, min (r d) (grid k B) =
        min (source sem j hj hjA hproper k hg hk hkA hjk a d) (grid k B)) := by
  let F := data sem j hj hjA hproper k hg hk hkA hjk
  let b := normalized sem k hg hp ht
  have hb : ∀ d, min (b.val d) (grid k B) = min (a.val d) (grid k B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) k a.property.2 hag
  have hgrid : grid k B ∈ upperGrid (D := D) k :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ upperGrid (D := D) k, z < grid k B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix n
      by_contra hn
      have hBn : B ≤ n := Nat.le_of_not_gt hn
      have he : grid k B ≤ grid k n := ofOrd_le_ofOrd.mpr
        (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < grid k B → κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : grid k B ≤ gTop k k := by rw [gTop_of_le le_rfl]; exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible k B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem j hj hjA hproper k hg hk hkA hjk a)
    hsource
  have hpos : grid k B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    ((F.profile_respects (controller sem j hj hjA k hk hkA b)).toBelow (A, k))
    ((F.profile_respects (controller sem j hj hjA k hk hkA a)).toBelow (A, k))
    (fun d => F.max_grade d.1) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem j hj hjA hproper k hg hk hkA hjk b d),
    hwhole.toRespects (fun d => ⟨(scheme sem j hj hjA k hk hkA).isPlan.subset_of_mem
      ((scheme sem j hj hjA k hk hkA).scope_mem_plan d), F.max_grade d⟩), ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalMixedPrefix

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyFaceRestoration
section _Consolidated_006

/-! # Whole-root restoration after LOW-only donor retargeting

The face is an actual face of the original donor, not a reference-context surrogate.
Only its grade-at-most-`K` portion is restored at the retargeting cap; higher original
rows are retained using their unchanged capped targets. Empty faces need no lift.
The proof factors `CappedDonor.Ref.exists_retarget_restore` without its `Ref` geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

variable {n : ℕ} {P : SemScheme n}

/-- The present part of an actual root scope. -/
def faceIndex (A : Finset (Fin n)) (j : ℕ) : Finset (Fin n) × ℕ :=
  (A, min A.card j)

theorem faceIndex_le (A : Finset (Fin n)) (j : ℕ) :
    GradedLe (faceIndex A j) (effC n j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _)
    ((min_le_left _ _).trans (by simpa using Finset.card_le_univ A))⟩

theorem faceIndex_mono (A : Finset (Fin n)) {i j : ℕ} (h : i ≤ j) :
    GradedLe (faceIndex A i) (faceIndex A j) := ⟨le_rfl, min_le_min_left _ h⟩

theorem faceIndex_mem {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan) {j : ℕ}
    (hj : 0 < min A.card j) : faceIndex A j ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨hA, hj, min_le_left _ _⟩

theorem faceIndex_absent {A : Finset (Fin n)} {j : ℕ} (h : ¬ 0 < min A.card j)
    (d : P.scheme.below (faceIndex A j)) : False :=
  h ((P.scheme.grade_pos d.1).trans_le d.2.2)

/-- Restore an arbitrary lawful whole-root prescription after retargeting designated tops.
No second scheme, receiving reference, or output bountifulness is an input. -/
theorem RetargetData.exists_retarget_restore
    {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)
    {K j : ℕ} (hK : 0 < K) (hn : 0 < n) (hj : K ≤ j)
    (ht : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K)
    {u : P.scheme.below (effC n j) → ExtOrd} {b η : ExtOrd}
    (hu : RetargetData (p := p) (K := K) u b η)
    {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan)
    {v : P.scheme.below (faceIndex A j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (faceIndex A j) v)
    (hnon : ∀ a, p a.1 ≠ ⊤ → v a = u (CellScheme.below.mono (faceIndex_le A j) a))
    (htop : ∀ a, p a.1 = ⊤ → η ≤ v a) :
    ∃ u' : P.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ a, u' (CellScheme.below.mono (faceIndex_le A j) a) = v a := by
  have hw := hu.retargetTops_respects hp ht
  have hKj : GradedLe (effC n K) (effC n j) := ⟨le_rfl, min_le_min_right _ hj⟩
  have hwK := hw.mono hKj
  have hηK : SelfVis (effC n K).2 η := hu.η_vis.mono (min_le_left _ _)
  have hrest : ∃ w : P.scheme.below (effC n K) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n K) w ∧
      (∀ d, min (w d) η = min (retargetTops (p := p) η u
        (CellScheme.below.mono hKj d)) η) ∧
      ∀ a : P.scheme.below (faceIndex A K),
        w (CellScheme.below.mono (faceIndex_le A K) a) =
          v (CellScheme.below.mono (faceIndex_mono A hj) a) := by
    by_cases hk : 0 < min A.card K
    · apply P.bountiful.extend (faceIndex_mem hA hk) (effC_mem hK hn) (faceIndex_le A K)
        (hv.mono (faceIndex_mono A hj)) hwK hηK
      intro a
      by_cases hat : p a.1 = ⊤
      · rw [retargetTops_of_top η u hat, min_self]
        exact (min_eq_right (htop _ hat)).symm
      · rw [retargetTops_of_nonTop η u hat]
        exact congrArg (fun x => min x η)
          (hnon (CellScheme.below.mono (faceIndex_mono A hj) a) hat).symm
    · exact ⟨_, hwK, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩
  obtain ⟨w, hw, hcap, hface⟩ := hrest
  have hlowNon : ∀ d : P.scheme.below (effC n K), p d.1 ≠ ⊤ →
      w d = u (CellScheme.below.mono hKj d) := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_nonTop η u hd] at h
    exact eq_of_capAgree_of_lt h.symm ((hu.nonTop_lt _ hd).trans_le hu.b_le_η)
  have hlowTop : ∀ d : P.scheme.below (effC n K), p d.1 = ⊤ → η ≤ w d := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_top η u hd, min_self] at h
    exact h.symm ▸ min_le_left _ _
  have hhighNon : ∀ d : P.scheme.below (effC n j),
      ¬ GradedLe (P.scheme.cell d.1) (effC n K) → p d.1 ≠ ⊤ := by
    intro d hd htop
    exact hd ⟨Finset.subset_univ _, le_min (ht d.1 htop) (gradeC_le d.1)⟩
  refine ⟨glueSection w u, hu.respects.glue hKj rfl hw ?_, ?_, ?_, ?_⟩
  · intro Sig hS d hd
    have hSn := hhighNon Sig hS
    by_cases hdt : p d.1 = ⊤
    · rw [min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.b_le_η.trans
        (hlowTop ⟨d.1, hd⟩ hdt))),
        min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.top_ge _ hdt))]
    · rw [hlowNon ⟨d.1, hd⟩ hdt]; rfl
  · intro d hd
    by_cases h : GradedLe (P.scheme.cell d.1) (effC n K)
    · rw [glueSection_of_le w u h, hlowNon ⟨d.1, h⟩ hd]; rfl
    · rw [glueSection_of_not_le w u h]
  · intro d hd
    have h : GradedLe (P.scheme.cell d.1) (effC n K) :=
      ⟨Finset.subset_univ _, le_min (ht d.1 hd) (gradeC_le d.1)⟩
    rw [glueSection_of_le w u h]
    exact hlowTop ⟨d.1, h⟩ hd
  · intro a
    by_cases hK : P.scheme.grade a.1 ≤ K
    · have hg : GradedLe (P.scheme.cell a.1) (effC n K) :=
        ⟨Finset.subset_univ _, le_min hK (gradeC_le a.1)⟩
      rw [glueSection_of_le w u hg]
      exact hface ⟨a.1, a.2.1, le_min (a.2.2.trans (min_le_left _ _)) hK⟩
    · have hg : ¬ GradedLe (P.scheme.cell a.1) (effC n K) := fun hg =>
        hK (hg.2.trans (min_le_left _ _))
      rw [glueSection_of_not_le w u hg]
      exact (hnon a fun ht' => hK (ht a.1 ht')).symm

/-- The retarget-and-restore operation preserves every external cap once both the
old and repaired top values lie above it. In particular the retargeting floor may
be strictly above this external cap. -/
theorem RetargetData.exists_retarget_restore_caps
    {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)
    {K j : ℕ} (hK : 0 < K) (hn : 0 < n) (hj : K ≤ j)
    (ht : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K)
    {u : P.scheme.below (effC n j) → ExtOrd} {b η γ : ExtOrd}
    (hu : RetargetData (p := p) (K := K) u b η) (hγη : γ ≤ η)
    (hold : ∀ d, p d.1 = ⊤ → γ ≤ u d)
    {A : Finset (Fin n)} (hA : A ∈ P.scheme.plan)
    {v : P.scheme.below (faceIndex A j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (faceIndex A j) v)
    (hnon : ∀ a, p a.1 ≠ ⊤ → v a = u (CellScheme.below.mono (faceIndex_le A j) a))
    (htop : ∀ a, p a.1 = ⊤ → η ≤ v a) :
    ∃ u' : P.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, min (u' d) γ = min (u d) γ) ∧
      (∀ d, p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ a, u' (CellScheme.below.mono (faceIndex_le A j) a) = v a := by
  obtain ⟨u', hu', hnon', htop', hface⟩ :=
    hu.exists_retarget_restore hp hK hn hj ht hA hv hnon htop
  refine ⟨u', hu', ?_, hnon', htop', hface⟩
  intro d
  by_cases hd : p d.1 = ⊤
  · rw [min_eq_right (hγη.trans (htop' d hd)), min_eq_right (hold d hd)]
  · rw [hnon' d hd]

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyFrontier
section _Consolidated_007

/-! # Private source gaps independently of receiving reference records

This is precisely the original-row data needed for LOW-only frontier release. There is
no upper threshold, reference-block inventory, or inequality between the two facet arities.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan CappedDonor

/-- A private owner and a strictly lower rounded source on its actual row. -/
structure SourceGap {n : ℕ} (C : SemScheme n) (K : ℕ) where
  c : Cell C.scheme
  c_grade : C.scheme.grade c = K
  r : C.scheme.below (C.scheme.cell c)
  gap_c : extVisibilityReplace (C.rows.E c r) K K <
    C.rows.E c ⟨c, GradedLe.refl _⟩

namespace SourceGap

variable {n K : ℕ} {C : SemScheme n} (L : SourceGap C K)

abbrev Dom := C.scheme.below (C.scheme.cell L.c)

def cL : L.Dom := ⟨L.c, GradedLe.refl _⟩

include L in
theorem K_pos : 0 < K := (C.scheme.grade_pos L.c).trans_eq L.c_grade

include L in
theorem K_le : K ≤ n := L.c_grade.symm.trans_le (gradeC_le L.c)

theorem grade_dom (d : L.Dom) : C.scheme.grade d.1 ≤ K := d.2.2.trans_eq L.c_grade

noncomputable def h : ExtOrd := extVisibilityReplace (C.rows.E L.c L.r) K K

theorem h_selfVis : SelfVis K L.h := TopSupport.selfVis_evr_self K _

theorem h_lt_c : L.h < C.rows.E L.c L.cL := L.gap_c

theorem srcE_r_le_h : C.rows.E L.c L.r ≤ L.h := TopSupport.le_evr_self _ K

noncomputable def e (v : L.Dom → ExtOrd) : ExtOrd :=
  min (v L.cL) (extVisibilityReplace (v L.r) K K)

theorem e_le_c (v : L.Dom → ExtOrd) : L.e v ≤ v L.cL := min_le_left _ _

theorem e_min {γ : ExtOrd} (hγ : SelfVis K γ) (v : L.Dom → ExtOrd) :
    L.e (fun d => min (v d) γ) = min (L.e v) γ := by
  unfold e
  rw [evr_min_of_selfVis hγ le_rfl le_rfl, min_min_min_comm, min_self]

theorem c_selfVis {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) :
    SelfVis K (v L.cL) := by
  have h := (hv.orderly L.cL).symm
  change SelfVis (C.scheme.grade L.c) (v L.cL) at h
  rwa [L.c_grade] at h

theorem e_selfVis {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) : SelfVis K (L.e v) :=
  selfVis_min (L.c_selfVis hv) (TopSupport.selfVis_evr_self K _)

theorem exists_witness {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ (∀ x, τ x ≤ v L.cL) ∧
      ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : L.Dom => C.scheme.grade d.1)
    (c := L.cL) (p := v) (fun d => d.2.2) (hv.orderly L.cL).symm (hv.locality L.cL)
  have hg : C.scheme.grade L.cL.1 = K := L.c_grade
  rwa [hg] at h

theorem e_eq_read {v : L.Dom → ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ)
    (hread : ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL))
    (hvis : SelfVis K (v L.cL)) : L.e v = τ L.h := by
  unfold e h
  rw [hτ.comm_gTop _ le_rfl, hread, evr_min_of_selfVis hvis le_rfl le_rfl, min_comm]

/-- The original strict gap, not the numerical top flag, supplies this bound. -/
theorem e_le_of_gap {v : L.Dom → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v)
    (d : L.Dom) (hd : L.h < C.rows.E L.c d) : L.e v ≤ v d := by
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hv
  rw [L.e_eq_read hτ hread (L.c_selfVis hv)]
  exact (hτ.mono hd.le).trans ((hread d).le.trans (min_le_left _ _))

theorem domLe {j : ℕ} (hj : K ≤ j) : GradedLe (C.scheme.cell L.c) (effC n j) :=
  ⟨Finset.subset_univ _, L.c_grade.trans_le (le_min hj L.K_le)⟩

def lowD {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC n j) → ExtOrd)
    (d : L.Dom) : ExtOrd := v (CellScheme.below.mono (L.domLe hj) d)

theorem lowD_respects {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (L.lowD hj v) := hv.mono (L.domLe hj)

def cC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC n j) :=
  CellScheme.below.mono (L.domLe hj) L.cL

def rC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC n j) :=
  CellScheme.below.mono (L.domLe hj) L.r

noncomputable def eC {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC n j) → ExtOrd) : ExtOrd :=
  L.e (L.lowD hj v)

theorem le_r_of_lt_e {v : L.Dom → ExtOrd} {γ : ExtOrd} (hγ : SelfVis K γ)
    (he : γ < L.e v) : γ ≤ v L.r := by
  by_contra hlt
  have h1 : extVisibilityReplace (v L.r) K K ≤ γ :=
    evr_le_of_le_selfVis hγ le_rfl le_rfl (not_le.mp hlt).le
  exact absurd ((he.trans_le (min_le_right _ _)).trans_le h1) (lt_irrefl _)

end SourceGap

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.LowOnlyRelease
section _Consolidated_008

/-! # Exact LOW-only frontier release with literal whole-root retention

The actual private source gap and the designated root-top predicate suffice. The proof
reuses the scalar release witness from `CappedDonorRelease`, but constructs the section
and both original-scheme bountifulness calls without a `Ref` or `LowRef`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.SourceGap

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan CappedDonor
open CappedDonor.Ref.LowRef

variable {n K : ℕ} {C : SemScheme n} (L : SourceGap C K)

/-- A positive-cap frontier release on the unchanged private scheme. The root may have
arbitrarily high grades; only its low part passes through the owner's cap. -/
theorem exists_release {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) (hγpos : γ ≠ ⊥) (he : γ < L.eC hj v)
    {A : Finset (Fin n)} (hA : A ∈ C.scheme.plan) (hAc : A ⊆ C.scheme.scope L.c)
    (T : Cell C.scheme → Prop)
    (htop : ∀ a : C.scheme.below (faceIndex A j), T a.1 → C.scheme.grade a.1 ≤ K)
    (hgap : ∀ (a : C.scheme.below (faceIndex A K))
      (ha : GradedLe (C.scheme.cell a.1) (C.scheme.cell L.c)),
      T a.1 → L.h < C.rows.E L.c ⟨a.1, ha⟩)
    (hshield : ∀ a : C.scheme.below (faceIndex A j), ¬ T a.1 →
      v (CellScheme.below.mono (faceIndex_le A j) a) < γ) :
    ∃ v' : C.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ a : C.scheme.below (faceIndex A j),
        v' (CellScheme.below.mono (faceIndex_le A j) a) =
          v (CellScheme.below.mono (faceIndex_le A j) a)) ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      v' (L.rC hj) = γ ∧ v (L.cC hj) ≤ v' (L.cC hj) ∧ L.eC hj v' = γ := by
  have hγK : SelfVis K γ := hγ.mono (le_min hj L.K_le)
  set w₀ := L.lowD hj v
  have hw₀ := L.lowD_respects hj hv
  have hLvis := L.c_selfVis hw₀
  have hγL : γ < w₀ L.cL := he.trans_le (L.e_le_c _)
  have hγr : γ ≤ w₀ L.r := L.le_r_of_lt_e hγK he
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hw₀
  have hν : Witness (gTop K) (releaseShifter τ L.h γ) :=
    releaseShifter_witness hτ L.h_selfVis hγK hγpos
  set w : L.Dom → ExtOrd := fun d => releaseShifter τ L.h γ (C.rows.E L.c d)
  have hE := C.consistent L.c
  have hcapL : SelfVis (C.scheme.cell L.c).2 (w₀ L.cL) := by
    change SelfVis (C.scheme.grade L.c) (w₀ L.cL)
    rw [L.c_grade]; exact hLvis
  have ht : RespectsSemanticsBelow C.rows (C.scheme.cell L.c)
      (fun d => τ (C.rows.E L.c d)) := by
    have heq : (fun d : L.Dom => τ (C.rows.E L.c d)) =
        fun d => min (w₀ d) (w₀ L.cL) := funext hread
    rw [heq]; exact hw₀.cap hcapL
  have hw : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w := by
    refine (map_respects_iff_rowBlockBottom hE L.grade_dom (boundedMap_of_witness hν)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects ht) fun d => ?_
    exact releaseShifter_eq_bot_iff hγpos _
  have hwc : w L.cL = w₀ L.cL := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.cL) = _
    rw [releaseShifter_of_lt L.h_lt_c, hread, min_self]
  have hwr : w L.r = γ := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.r) = _
    rw [releaseShifter_of_le L.srcE_r_le_h, hread]
    exact min_eq_right (le_min hγr hγL.le)
  have hwcap : ∀ d, min (w d) γ = min (w₀ d) γ := by
    intro d
    change min (releaseShifter τ L.h γ (C.rows.E L.c d)) γ = _
    unfold releaseShifter
    split_ifs
    · rw [hread, min_assoc, min_self, min_assoc, min_eq_right hγL.le]
    · rw [hread, min_assoc, min_eq_right hγL.le]
  have hfaceLe : GradedLe (faceIndex A K) (C.scheme.cell L.c) :=
    ⟨hAc, (min_le_right _ _).trans_eq L.c_grade.symm⟩
  have hwface : ∀ a : C.scheme.below (faceIndex A K),
      w (CellScheme.below.mono hfaceLe a) =
        min (w₀ (CellScheme.below.mono hfaceLe a)) (w₀ L.cL) := by
    intro a
    change releaseShifter τ L.h γ (C.rows.E L.c (CellScheme.below.mono hfaceLe a)) = _
    by_cases hat : T a.1
    · have hlt : L.h < C.rows.E L.c (CellScheme.below.mono hfaceLe a) :=
        hgap a (a.2.trans hfaceLe) hat
      rw [releaseShifter_of_lt hlt, hread]
    · have hlt : w₀ (CellScheme.below.mono hfaceLe a) < γ :=
        hshield (CellScheme.below.mono (faceIndex_mono A hj) a) hat
      unfold releaseShifter
      split_ifs
      · rw [hread, min_eq_left ((min_le_left _ _).trans hlt.le)]
      · rw [hread]
  have hrest : ∃ w' : L.Dom → ExtOrd,
      RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w' ∧
      (∀ d, min (w' d) (w₀ L.cL) = min (w d) (w₀ L.cL)) ∧
      ∀ a : C.scheme.below (faceIndex A K),
        w' (CellScheme.below.mono hfaceLe a) = w₀ (CellScheme.below.mono hfaceLe a) := by
    by_cases hk : 0 < min A.card K
    · apply C.bountiful.extend (faceIndex_mem hA hk) (C.scheme.cell_mem L.c)
        hfaceLe (hw₀.mono hfaceLe) hw hcapL
      intro a
      rw [hwface, min_assoc, min_self]
    · exact ⟨w, hw, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩
  obtain ⟨w', hw', hcap', hface'⟩ := hrest
  have hw'r : w' L.r = γ := by
    have h := hcap' L.r
    rw [hwr, min_eq_left hγL.le] at h
    exact eq_of_capAgree_of_lt (x := γ) (by rw [min_eq_left hγL.le]; exact h.symm) hγL
  have hw'c : w₀ L.cL ≤ w' L.cL := by
    have h := hcap' L.cL
    rw [hwc, min_self] at h
    exact h.symm ▸ min_le_left _ _
  have hw'cap : ∀ d, min (w' d) γ = min (w₀ d) γ := by
    intro d
    calc min (w' d) γ = min (min (w' d) (w₀ L.cL)) γ := by
            rw [min_assoc, min_eq_right hγL.le]
      _ = min (min (w d) (w₀ L.cL)) γ := by rw [hcap' d]
      _ = min (w d) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (w₀ d) γ := hwcap d
  obtain ⟨v', hv', hcap, hlow⟩ := C.bountiful.extend (C.scheme.cell_mem L.c)
    (effC_mem (L.K_pos.trans_le hj) (L.K_pos.trans_le L.K_le))
    (L.domLe hj) hw' hv hγ (fun d => (hw'cap d).symm)
  have hlowD : L.lowD hj v' = w' := funext hlow
  refine ⟨v', hv', ?_, hcap, ?_, ?_, ?_⟩
  · intro a
    by_cases hK : C.scheme.grade a.1 ≤ K
    · let aK : C.scheme.below (faceIndex A K) :=
        ⟨a.1, a.2.1, le_min (a.2.2.trans (min_le_left _ _)) hK⟩
      change L.lowD hj v' (CellScheme.below.mono hfaceLe aK) =
        L.lowD hj v (CellScheme.below.mono hfaceLe aK)
      rw [hlowD]
      exact hface' aK
    · exact eq_of_capAgree_of_lt (hcap _).symm (hshield a fun ht => hK (htop a ht))
  · change L.lowD hj v' L.r = γ
    rw [hlowD, hw'r]
  · change L.lowD hj v L.cL ≤ L.lowD hj v' L.cL
    rw [hlowD]; exact hw'c
  · unfold eC
    rw [hlowD]
    unfold e
    rw [hw'r, evr_eq_self_of_selfVis hγK, min_eq_right (hγL.le.trans hw'c)]

end VaughtConjecture.Knight.LowOnly.SourceGap

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.LowOnlyCompleteFields
section _Consolidated_009

/-! # Complete-field receipts for LOW-only repairs

Local repair changes present coordinates only. Future coordinates are retained literally,
and must still participate in LOW's non-top maximum. The activation barrier below quantifies
over the complete finite field vector, with no grade restriction on its non-top set.
These are receipt lemmas, not the two coface repair fibres themselves.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n : ℕ} {P : SemScheme n} {j : ℕ}

open Classical in
/-- Install the constructed present section, preserving all still-future fields. -/
def completeAt (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : Cell P.scheme) : ExtOrd :=
  if hd : GradedLe (P.scheme.cell d) (effC n j) then u ⟨d, hd⟩ else a d

theorem completeAt_present (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : P.scheme.below (effC n j)) :
    completeAt a u d.1 = u d := by
  unfold completeAt
  rw [dite_eq_left d.2]
  rfl

theorem completeAt_future (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : Cell P.scheme)
    (hd : j < P.scheme.grade d) : completeAt a u d = a d := by
  unfold completeAt
  rw [dite_eq_right (fun h => (not_le.mpr hd) (h.2.trans (min_le_left _ _)))]

theorem completeAt_respects (a : Cell P.scheme → ExtOrd)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) :
    RespectsSemanticsBelow P.rows (effC n j) (fun d => completeAt a u d.1) := by
  have h : (fun d : P.scheme.below (effC n j) => completeAt a u d.1) = u :=
    funext (completeAt_present a u)
  rw [h]; exact hu

/-- Every field, not just present fields, retains its original comparison-cap reading. -/
theorem completeAt_cap (a : Cell P.scheme → ExtOrd)
    {u : P.scheme.below (effC n j) → ExtOrd} {γ : ExtOrd}
    (hcap : ∀ d, min (u d) γ = min (a d.1) γ) (d : Cell P.scheme) :
    min (completeAt a u d) γ = min (a d) γ := by
  unfold completeAt
  split_ifs with hd
  · exact hcap ⟨d, hd⟩
  · rfl

section Barrier

variable {F : Type*} [Fintype F]

open Classical in
/-- The maximum includes every designated non-top field, irrespective of birth grade. -/
def nonTopMax (T : F → Prop) (a : F → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun d => ¬ T d).sup a

theorem le_nonTopMax {T : F → Prop} (a : F → ExtOrd) {d : F} (hd : ¬ T d) :
    a d ≤ nonTopMax T a := by
  classical
  exact Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

/-- Activation after clipping the cutoff pins all old non-top fields literally.
There is no exception for future fields or fields above the LOW threshold. -/
theorem clipped_activation {T : F → Prop} {a a' : F → ExtOrd} {b γ : ExtOrd}
    (hcap : ∀ d, min (a' d) γ = min (a d) γ)
    (hactive : nonTopMax T a' < min b γ) :
    (∀ d, ¬ T d → a' d = a d) ∧ nonTopMax T a' = nonTopMax T a ∧
      nonTopMax T a < b := by
  classical
  have hfix : ∀ d, ¬ T d → a' d = a d := by
    intro d hd
    exact (eq_of_capAgree_of_lt (hcap d)
      (((le_nonTopMax a' hd).trans_lt hactive).trans_le (min_le_right _ _))).symm
  have hM : nonTopMax T a' = nonTopMax T a := by
    apply Finset.sup_congr rfl
    intro d hd
    exact hfix d (Finset.mem_filter.mp hd).2
  exact ⟨hfix, hM, hM ▸ hactive.trans_le (min_le_left _ _)⟩

theorem clipped_cutoff_cap (b γ : ExtOrd) : min (min b γ) γ = min b γ := by
  rw [min_assoc, min_self]

/-- Turning gate and cutoff off is always compatible with the bottom cap. It does
not assert section supply, which still requires the original scheme's extension. -/
theorem off_bottom_cap (g b : ExtOrd) :
    min (⊥ : ExtOrd) ⊥ = min g ⊥ ∧ min (⊥ : ExtOrd) ⊥ = min b ⊥ := by
  simp

omit [Fintype F] in
/-- At top comparison cap, cap agreement is already literal agreement. -/
theorem top_cap_literal {a a' : F → ExtOrd}
    (hcap : ∀ d, min (a' d) ⊤ = min (a d) ⊤) : a' = a := by
  funext d
  simpa only [min_top_right] using hcap d

end Barrier
end

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.LowOnlyCommonRoot
section _Consolidated_010

/-! # Literal common-root transport for the gate-free LOW family

The input records occurrence and row identities, not a supplied repair or a
lawfulness-transport conclusion. The latter and opposite-face installation are
derived from those identities and the two original schemes' bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

variable {n : ℕ} {P C : SemScheme n}

/-- The complete common root, with exact original source rows. -/
structure CommonRoot (P C : SemScheme n) where
  A : Finset (Fin n)
  B : Finset (Fin n)
  A_mem : A ∈ P.scheme.plan
  B_mem : B ∈ C.scheme.plan
  card : A.card = B.card
  face : P.scheme.below (A, A.card) ≃ C.scheme.below (B, B.card)
  grade : ∀ a, P.scheme.grade a.1 = C.scheme.grade (face a).1
  scope : ∀ a b, P.scheme.scope a.1 ⊆ P.scheme.scope b.1 ↔
    C.scheme.scope (face a).1 ⊆ C.scheme.scope (face b).1
  row : ∀ (a : P.scheme.below (A, A.card))
    (d : P.scheme.below (P.scheme.cell a.1))
    (hd : GradedLe (C.scheme.cell (face ⟨d.1, d.2.trans a.2⟩).1)
      (C.scheme.cell (face a).1)),
    P.rows.E a.1 d = C.rows.E (face a).1 ⟨(face ⟨d.1, d.2.trans a.2⟩).1, hd⟩

namespace CommonRoot

variable (R : CommonRoot P C)

def fullP {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    P.scheme.below (R.A, R.A.card) :=
  ⟨a.1, a.2.1, a.2.2.trans (min_le_left _ _)⟩

def fullC {j : ℕ} (a : C.scheme.below (faceIndex R.B j)) :
    C.scheme.below (R.B, R.B.card) :=
  ⟨a.1, a.2.1, a.2.2.trans (min_le_left _ _)⟩

def faceAt (j : ℕ) : P.scheme.below (faceIndex R.A j) ≃
    C.scheme.below (faceIndex R.B j) where
  toFun a := ⟨(R.face (R.fullP a)).1, (R.face (R.fullP a)).2.1,
    le_min (R.face (R.fullP a)).2.2
      ((R.grade (R.fullP a)).symm.trans_le (a.2.2.trans (min_le_right _ _)))⟩
  invFun a := ⟨(R.face.symm (R.fullC a)).1, (R.face.symm (R.fullC a)).2.1,
    le_min (R.face.symm (R.fullC a)).2.2 (by
      have hg := R.grade (R.face.symm (R.fullC a))
      rw [Equiv.apply_symm_apply] at hg
      exact hg.trans_le (a.2.2.trans (min_le_right _ _)))⟩
  left_inv a := by
    apply Subtype.ext
    change (R.face.symm (R.face (R.fullP a))).1 = a.1
    exact congrArg Subtype.val (R.face.symm_apply_apply (R.fullP a))
  right_inv a := by
    apply Subtype.ext
    change (R.face (R.face.symm (R.fullC a))).1 = a.1
    exact congrArg Subtype.val (R.face.apply_symm_apply (R.fullC a))

theorem at_grade {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    P.scheme.grade a.1 = C.scheme.grade (R.faceAt j a).1 := R.grade (R.fullP a)

/-- Lawfulness transport is proved from every actual row identity. -/
theorem respects_iff {j : ℕ} (v : C.scheme.below (faceIndex R.B j) → ExtOrd) :
    RespectsSemanticsBelow C.rows (faceIndex R.B j) v ↔
      RespectsSemanticsBelow P.rows (faceIndex R.A j) (fun a => v (R.faceAt j a)) := by
  have h := respects_iff_of_equiv (sem' := P.rows) (sem := C.rows) (R.faceAt j)
    R.at_grade (fun a b => R.scope (R.fullP a) (R.fullP b))
    (fun a d hd => R.row (R.fullP a) d hd) (fun a => v (R.faceAt j a))
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm

def Shared (u : Cell P.scheme → ExtOrd) (v : Cell C.scheme → ExtOrd) : Prop :=
  ∀ a, u a.1 = v (R.face a).1

theorem shared_at {u : Cell P.scheme → ExtOrd} {v : Cell C.scheme → ExtOrd}
    (h : R.Shared u v) {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    u a.1 = v (R.faceAt j a).1 := h (R.fullP a)

/-- Installing the present vector keeps the entire common root, including its future part. -/
theorem shared_complete {j : ℕ} {u : Cell P.scheme → ExtOrd} {v : Cell C.scheme → ExtOrd}
    (h : R.Shared u v) (u' : P.scheme.below (effC n j) → ExtOrd)
    (v' : C.scheme.below (effC n j) → ExtOrd)
    (hface : ∀ a : P.scheme.below (faceIndex R.A j),
      u' (CellScheme.below.mono (faceIndex_le R.A j) a) =
        v' (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) :
    R.Shared (completeAt u u') (completeAt v v') := by
  intro a
  by_cases hj : P.scheme.grade a.1 ≤ j
  · let a' : P.scheme.below (faceIndex R.A j) := ⟨a.1, a.2.1, le_min a.2.2 hj⟩
    exact (completeAt_present u u' (CellScheme.below.mono (faceIndex_le R.A j) a')).trans
      ((hface a').trans
        (completeAt_present v v' (CellScheme.below.mono (faceIndex_le R.B j)
          (R.faceAt j a'))).symm)
  · rw [completeAt_future u u' a.1 (not_le.mp hj),
      completeAt_future v v' (R.face a).1 (by rw [← R.grade]; exact not_le.mp hj)]
    exact h a

/-- Prescribe the private root in the original donor, preserving all donor caps.
Empty roots and nominal grade zero need no bountifulness call. -/
theorem installP {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    {γ : ExtOrd} (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ a : P.scheme.below (faceIndex R.A j),
      min (u (CellScheme.below.mono (faceIndex_le R.A j) a)) γ =
        min (v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) γ) :
    ∃ u', RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, min (u' d) γ = min (u d) γ) ∧
      ∀ a : P.scheme.below (faceIndex R.A j),
        u' (CellScheme.below.mono (faceIndex_le R.A j) a) =
          v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a)) := by
  by_cases hk : 0 < min R.A.card j
  · exact P.bountiful.extend (faceIndex_mem R.A_mem hk)
      (effC_mem (hk.trans_le (min_le_right _ _))
        ((hk.trans_le (min_le_left _ _)).trans_le (by simpa using Finset.card_le_univ R.A)))
      (faceIndex_le R.A j) ((R.respects_iff _).mp (hv.mono (faceIndex_le R.B j)))
      hu hγ hag
  · exact ⟨u, hu, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩

/-- The reverse original-face installation uses the inverse actual root map. -/
theorem installC {j : ℕ} {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    {γ : ExtOrd} (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ a : P.scheme.below (faceIndex R.A j),
      min (v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) γ =
        min (u (CellScheme.below.mono (faceIndex_le R.A j) a)) γ) :
    ∃ v', RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      ∀ a : P.scheme.below (faceIndex R.A j),
        v' (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a)) =
          u (CellScheme.below.mono (faceIndex_le R.A j) a) := by
  by_cases hk : 0 < min R.B.card j
  · have hlaw : RespectsSemanticsBelow C.rows (faceIndex R.B j)
        (fun a => u (CellScheme.below.mono (faceIndex_le R.A j) ((R.faceAt j).symm a))) := by
      apply (R.respects_iff _).mpr
      simpa only [Equiv.symm_apply_apply] using hu.mono (faceIndex_le R.A j)
    obtain ⟨v', hv', hcap, hface⟩ := C.bountiful.extend (faceIndex_mem R.B_mem hk)
      (effC_mem (hk.trans_le (min_le_right _ _))
        ((hk.trans_le (min_le_left _ _)).trans_le (by simpa using Finset.card_le_univ R.B)))
      (faceIndex_le R.B j) hlaw hv hγ (fun a => by
        simpa only [Equiv.apply_symm_apply] using hag ((R.faceAt j).symm a))
    exact ⟨v', hv', hcap, fun a => by simpa using hface (R.faceAt j a)⟩
  · exact ⟨v, hv, fun _ => rfl, fun a => (faceIndex_absent hk (R.faceAt j a)).elim⟩

end CommonRoot
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.LowOnlyFamily
section _Consolidated_011

/-! # The gate-free LOW family on two original legal cofaces

Complete vectors retain all future occurrences. The only extra scalar field is
the cutoff. No receiving `Ref`, gate, shadow synchronization, or output scheme is
used. The common root is transported by its literal occurrence and row identities.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

/-- The actual original-row and donor-display data of the LOW-only family. -/
structure Family (P C : SemScheme n) (K : ℕ) where
  root : CommonRoot P C
  gap : SourceGap C K
  p : Cell P.scheme → ExtOrd
  p_lawful : RespectsSemantics P.rows p
  top_grade : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K
  root_sub : root.B ⊆ C.scheme.scope gap.c
  root_gap : ∀ (a : P.scheme.below (root.A, root.A.card)) (ht : p a.1 = ⊤),
    gap.h < C.rows.E gap.c ⟨(root.face a).1,
      ⟨(root.face a).2.1.trans root_sub,
        (root.grade a).symm.trans_le ((top_grade a.1 ht).trans_eq gap.c_grade.symm)⟩⟩

/-- Complete original vectors and the free cutoff; there is no gate field. -/
structure State (P C : SemScheme n) where
  u : Cell P.scheme → ExtOrd
  v : Cell C.scheme → ExtOrd
  b : ExtOrd

namespace State

def lowerP (S : State P C) (j : ℕ) (d : P.scheme.below (effC n j)) : ExtOrd := S.u d.1
def lowerC (S : State P C) (j : ℕ) (d : C.scheme.below (effC n j)) : ExtOrd := S.v d.1

def replace (S : State P C) {j : ℕ} (u : P.scheme.below (effC n j) → ExtOrd)
    (v : C.scheme.below (effC n j) → ExtOrd) (b : ExtOrd) : State P C :=
  ⟨completeAt S.u u, completeAt S.v v, b⟩

theorem replace_lowerP (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : (S.replace u v b).lowerP j = u := funext (completeAt_present S.u u)

theorem replace_lowerC (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : (S.replace u v b).lowerC j = v := funext (completeAt_present S.v v)

def CapEq (γ : ExtOrd) (S S' : State P C) : Prop :=
  (∀ d, min (S'.u d) γ = min (S.u d) γ) ∧
  (∀ d, min (S'.v d) γ = min (S.v d) γ) ∧ min S'.b γ = min S.b γ

def FutureEq (j : ℕ) (S S' : State P C) : Prop :=
  (∀ d, j < P.scheme.grade d → S'.u d = S.u d) ∧
  (∀ d, j < C.scheme.grade d → S'.v d = S.v d)

theorem replace_future (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : S.FutureEq j (S.replace u v b) :=
  ⟨completeAt_future S.u u, completeAt_future S.v v⟩

theorem replace_caps (S : State P C) {j : ℕ}
    {u : P.scheme.below (effC n j) → ExtOrd} {v : C.scheme.below (effC n j) → ExtOrd}
    {b γ : ExtOrd} (hu : ∀ d, min (u d) γ = min (S.lowerP j d) γ)
    (hv : ∀ d, min (v d) γ = min (S.lowerC j d) γ) (hb : min b γ = min S.b γ) :
    S.CapEq γ (S.replace u v b) :=
  ⟨completeAt_cap S.u hu, completeAt_cap S.v hv, hb⟩

end State

namespace Family

variable (F : Family P C K)

def maximum (S : State P C) : ExtOrd := nonTopMax (fun d => F.p d = ⊤) S.u

/-- Lawfulness through the current grade, with future fields retained at grade one. -/
structure Source (j : ℕ) (S : State P C) : Prop where
  lawfulP : RespectsSemanticsBelow P.rows (effC n j) (S.lowerP j)
  lawfulC : RespectsSemanticsBelow C.rows (effC n j) (S.lowerC j)
  shared : F.root.Shared S.u S.v
  futureP : ∀ d, j < P.scheme.grade d → SelfVis 1 (S.u d)
  futureC : ∀ d, j < C.scheme.grade d → SelfVis 1 (S.v d)

structure Admissible (j : ℕ) (S : State P C) : Prop extends F.Source j S where
  cutoff : SelfVis (min j K) S.b
  low : ∀ hj : K ≤ j, F.maximum S < S.b → ∀ d, F.p d = ⊤ →
    max S.b (F.gap.eC hj (S.lowerC j)) ≤ S.u d

theorem Source.replace {j : ℕ} {S : State P C} (hS : F.Source j S)
    {u : P.scheme.below (effC n j) → ExtOrd} {v : C.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) (b : ExtOrd)
    (hface : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) :
    F.Source j (S.replace u v b) where
  lawfulP := completeAt_respects S.u hu
  lawfulC := completeAt_respects S.v hv
  shared := F.root.shared_complete hS.shared u v hface
  futureP d hd := by
    rw [show (S.replace u v b).u d = S.u d from completeAt_future _ _ _ hd]
    exact hS.futureP d hd
  futureC d hd := by
    rw [show (S.replace u v b).v d = S.v d from completeAt_future _ _ _ hd]
    exact hS.futureC d hd

/-- First install only the prescribed root in the opposite original scheme. -/
theorem Source.install_private {j : ℕ} {S : State P C} (hS : F.Source j S)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ u, F.Source j (S.replace u v (min S.b γ)) ∧
      (∀ d, min (u d) γ = min (S.lowerP j d) γ) := by
  obtain ⟨u, hu, hcap, hface⟩ := F.root.installP hS.lawfulP hv hγ (fun a => by
    rw [hag]
    exact congrArg (fun x => min x γ) (F.root.shared_at hS.shared a))
  exact ⟨u, hS.replace F hu hv _ hface, hcap⟩

theorem Source.install_donor {j : ℕ} {S : State P C} (hS : F.Source j S)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ v, F.Source j (S.replace u v (min S.b γ)) ∧
      (∀ d, min (v d) γ = min (S.lowerC j d) γ) := by
  obtain ⟨v, hv, hcap, hface⟩ := F.root.installC hS.lawfulC hu hγ (fun a => by
    rw [hag]
    exact congrArg (fun x => min x γ) (F.root.shared_at hS.shared a).symm)
  exact ⟨v, hS.replace F hu hv _ (fun a => (hface a).symm), hcap⟩

theorem frontier_cap {j : ℕ} (hj : K ≤ j) {v v' : C.scheme.below (effC n j) → ExtOrd}
    {γ : ExtOrd} (hγ : SelfVis K γ) (hag : ∀ d, min (v' d) γ = min (v d) γ) :
    min (F.gap.eC hj v') γ = min (F.gap.eC hj v) γ := by
  unfold SourceGap.eC
  rw [← F.gap.e_min hγ, ← F.gap.e_min hγ]
  congr 1
  exact funext (fun d => hag (CellScheme.below.mono (F.gap.domLe hj) d))

theorem frontier_le_root {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (a : P.scheme.below (faceIndex F.root.A j)) (ht : F.p a.1 = ⊤) :
    F.gap.eC hj v ≤ v (CellScheme.below.mono (faceIndex_le F.root.B j)
      (F.root.faceAt j a)) :=
  F.gap.e_le_of_gap (F.gap.lowD_respects hj hv) _ (F.root_gap (F.root.fullP a) ht)

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.RecursiveSourceCarrier
section _Consolidated_012

/-! # A recursive full-layer inventory over one unchanged proper boundary

Stage n contains the complete old boundary and every controller inventory
at grades 1 through n. Old higher-grade proper owners are never discarded.
This module constructs geometry, not consistent source rows or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveSourceCarrier
open Transform Value ExtOrd
open scoped BigOperators
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : ℕ → Type*) [∀ j, Fintype (Q j)]

def scheme : (n : ℕ) → n ≤ A.card → CellScheme A
  | 0, _ => D
  | n + 1, hn => SourceLayerCarrier.scheme (scheme n (Nat.le_of_succ_le hn))
      (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn

def step (n : ℕ) (hn : n + 1 ≤ A.card) :
    Cell (scheme D Q n (Nat.le_of_succ_le hn)) ↪o Cell (scheme D Q (n + 1) hn) :=
  OrderEmbedding.ofStrictMono
    (fun d => SourceLayerCarrier.toCell (scheme D Q n (Nat.le_of_succ_le hn))
      (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn (.inl d))
    (SourceLayerCarrier.old_order _ _ _ _ _)

theorem step_cell (n : ℕ) (hn : n + 1 ≤ A.card)
    (d : Cell (scheme D Q n (Nat.le_of_succ_le hn))) :
    (scheme D Q (n + 1) hn).cell (step D Q n hn d) =
      (scheme D Q n (Nat.le_of_succ_le hn)).cell d :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)

def embed (m : ℕ) (hm : m ≤ A.card) : (t : ℕ) → (h : m + t ≤ A.card) →
    Cell (scheme D Q m hm) ↪o Cell (scheme D Q (m + t) h)
  | 0, _ => OrderEmbedding.ofStrictMono id strictMono_id
  | t + 1, h => (embed m hm t (by omega)).trans (step D Q (m + t) h)

theorem embed_cell (m : ℕ) (hm : m ≤ A.card) (t : ℕ) (h : m + t ≤ A.card)
    (d : Cell (scheme D Q m hm)) :
    (scheme D Q (m + t) h).cell (embed D Q m hm t h d) = (scheme D Q m hm).cell d := by
  induction t with
  | zero => rfl
  | succ t ih => exact (step_cell D Q (m + t) h _).trans (ih (by omega))

def boundary : (n : ℕ) → (hn : n ≤ A.card) → Cell D ↪o Cell (scheme D Q n hn)
  | 0, _ => OrderEmbedding.ofStrictMono id strictMono_id
  | n + 1, hn => (boundary n (Nat.le_of_succ_le hn)).trans (step D Q n hn)

theorem boundary_cell (n : ℕ) (hn : n ≤ A.card) (d : Cell D) :
    (scheme D Q n hn).cell (boundary D Q n hn d) = D.cell d := by
  induction n with
  | zero => rfl
  | succ n ih => exact (step_cell D Q n hn _).trans (ih (Nat.le_of_succ_le hn))

abbrev controller (n : ℕ) (hn : n + 1 ≤ A.card) (q : Q (n + 1)) :=
  SourceLayerCarrier.controller (scheme D Q n (Nat.le_of_succ_le hn))
    (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn q

theorem controller_cell (n : ℕ) (hn : n + 1 ≤ A.card) (q : Q (n + 1)) :
    (scheme D Q (n + 1) hn).cell (controller D Q n hn q).1 = (A, n + 1) :=
  (controller D Q n hn q).2

/-- A controller remains a distinct actual occurrence at every later stage. -/
def retained (n t : ℕ) (h : n + 1 + t ≤ A.card) (q : Q (n + 1)) :
    Cell (scheme D Q (n + 1 + t) h) :=
  embed D Q (n + 1) (by omega) t h (controller D Q n (by omega) q).1

theorem retained_cell (n t : ℕ) (h : n + 1 + t ≤ A.card) (q : Q (n + 1)) :
    (scheme D Q (n + 1 + t) h).cell (retained D Q n t h q) = (A, n + 1) :=
  (embed_cell D Q (n + 1) (by omega) t h _).trans (controller_cell D Q n (by omega) q)

theorem classify (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn)) :
    (∃ c : Cell D, boundary D Q n hn c = d) ∨
      ∃ j, 0 < j ∧ j ≤ n ∧ (scheme D Q n hn).cell d = (A, j) := by
  induction n with
  | zero => exact Or.inl ⟨d, rfl⟩
  | succ n ih =>
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration
      (scheme D Q n (Nat.le_of_succ_le hn)) (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn).surjective d
    cases x with
    | inl d =>
      rcases ih (Nat.le_of_succ_le hn) d with ⟨c, hc⟩ | ⟨j, hj, hjn, hd⟩
      · exact Or.inl ⟨c, congrArg (step D Q n hn) hc⟩
      · exact Or.inr ⟨j, hj, hjn.trans (Nat.le_succ n), (step_cell D Q n hn d).trans hd⟩
    | inr q => exact Or.inr ⟨n + 1, Nat.succ_pos n, le_rfl, controller_cell D Q n hn q⟩

theorem full_grade (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn))
    (hd : (scheme D Q n hn).scope d = A) : (scheme D Q n hn).grade d ≤ n := by
  rcases classify D Q n hn d with ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact (hp c ((congrArg Prod.fst (boundary_cell D Q n hn c)).symm.trans hd)).elim
  · change ((scheme D Q n hn).cell d).2 ≤ n
    rw [he]
    exact hj

/-- Proper old owners may be higher than the next layer. Separation comes
from their scope, not an incorrect whole-predecessor grade bound. -/
theorem separated (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn)) :
    ¬ GradedLe (A, n + 1) ((scheme D Q n hn).cell d) := by
  intro h
  have hs : (scheme D Q n hn).scope d = A := Finset.Subset.antisymm
    ((scheme D Q n hn).isPlan.subset_of_mem ((scheme D Q n hn).scope_mem_plan d)) h.1
  exact (Nat.not_succ_le_self n) (h.2.trans (full_grade D Q hp n hn d hs))

def properEquiv (n : ℕ) (hn : n ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    D.below J ≃ (scheme D Q n hn).below J :=
  Equiv.ofBijective (fun d => ⟨boundary D Q n hn d.1, by
    rw [boundary_cell]; exact d.2⟩) ⟨by
      intro a b he
      exact Subtype.ext ((boundary D Q n hn).injective (congrArg Subtype.val he)), by
      intro d
      rcases classify D Q n hn d.1 with ⟨c, hc⟩ | ⟨j, _, _, hj⟩
      · refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
        simpa only [← hc, boundary_cell] using d.2
      · exact (hJ (by simpa only [hj] using d.2.1)).elim⟩

def belowEquiv (m : ℕ) (hm : m ≤ A.card) : (t : ℕ) → (h : m + t ≤ A.card) →
    (J : Finset ι × ℕ) → J.2 ≤ m →
    (scheme D Q m hm).below J ≃ (scheme D Q (m + t) h).below J
  | 0, _, _, _ => Equiv.refl _
  | t + 1, h, J, hJ => (belowEquiv m hm t (by omega) J hJ).trans
      (HighLayerBountiful.equiv (scheme D Q (m + t) (by omega))
        (Q (m + t + 1)) (m + t + 1) (Nat.succ_pos _) h J (fun he => by
          have := he.2
          omega))

theorem belowEquiv_val (m : ℕ) (hm : m ≤ A.card) (t : ℕ) (h : m + t ≤ A.card)
    (J : Finset ι × ℕ) (hJ : J.2 ≤ m) (d : (scheme D Q m hm).below J) :
    (belowEquiv D Q m hm t h J hJ d).1 = embed D Q m hm t h d.1 := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg (step D Q (m + t) h) (ih (by omega))

theorem card_eq (n : ℕ) (hn : n ≤ A.card) :
    (scheme D Q n hn).card = D.card + ∑ i ∈ Finset.range n, Fintype.card (Q (i + 1)) := by
  induction n with
  | zero => simp [scheme]
  | succ n ih =>
    change (scheme D Q n _).card + Fintype.card (Q (n + 1)) = _
    rw [ih, Finset.sum_range_succ, Nat.add_assoc]

end
end VaughtConjecture.Knight.RecursiveSourceCarrier

end

end _Consolidated_012
