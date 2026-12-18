/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer122
public import VaughtConjecture.Layer126

/-!
# `VaughtConjecture.Layer136`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerSections
section _Consolidated_001

/-! # Independent section supply through the three canonical layers

Full-controller rows are short at their own grades; proper long rows are
retained literally. Decoding can therefore reconstruct an arbitrary lawful
old boundary, including top, without any positive-cap lifting assumption.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerSections
open Transform Value ExtOrd CanonicalProperOwnerLayer CanonicalProperOwnerLift
open SharpWitnessComposition CoatomBoundaryExtension PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

theorem lower_full_short (c : Cell (lowerScheme sem k h2k hkA))
    (hc : (lowerScheme sem k h2k hkA).scope c = A)
    (d : (lowerScheme sem k h2k hkA).below ((lowerScheme sem k h2k hkA).cell c)) :
    Short ((lowerScheme sem k h2k hkA).grade c) ((lowerSem sem k h2k hkA hp).E c d) := by
  have hc2 : (lowerScheme sem k h2k hkA).grade c ≤ 2 := by
    obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
      (one_le k h2k hkA) (by decide) (two_le k h2k hkA)).surjective c
    change (lowerScheme sem k h2k hkA).grade (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x) ≤ 2
    change ((lowerScheme sem k h2k hkA).cell
      (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x)).1 = A at hc
    rw [GradeCutPairCarrier.cell_idx] at hc
    rw [CellScheme.grade, GradeCutPairCarrier.cell_idx]
    rcases x with (c | q) | q
    · exact (hp c hc).elim
    · exact (by decide : 1 ≤ 2)
    · exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutPairCarrier.exhaustive D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA) c hc2
  obtain ⟨e, rfl⟩ := (GradeCutPairCarrier.belowEquiv D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA) _ hc2).surjective d
  have he := CanonicalPairBoundary.lower_row sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) a
    ⟨e.1, by simpa only [GradeCutPairCarrier.embed_index] using e.2⟩
  have hv := CanonicalMixedGradeLayers.full_source_short
    (CanonicalPairBoundary.boundaryRows sem 2) 1 (by decide) (one_le k h2k hkA)
    (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) (two_le k h2k hkA) (by decide) a
    (by simpa only [CellScheme.scope, GradeCutPairCarrier.embed_index] using hc)
    ⟨e.1, by simpa only [GradeCutPairCarrier.embed_index] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutPairCarrier.embed_index D _ _ 1 2 (by decide) (one_le k h2k hkA)
      (by decide) (two_le k h2k hkA) a))).mpr hv

theorem full_source_short (c : Cell (scheme sem k h2k hkA))
    (hc : (scheme sem k h2k hkA).scope c = A)
    (d : (scheme sem k h2k hkA).below ((scheme sem k h2k hkA).cell c)) :
    Short ((scheme sem k h2k hkA).grade c) ((rows sem k h2k hkA hp hg).E c d) := by
  apply (data sem k h2k hkA hp hg).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA x hx
    change Short k (lower sem k h2k hkA hp _ (old sem k h2k hkA y))
    rw [lower_old]
    exact PairedCoupledSections.supported_short
      (fun _ hh => PairedBoundarySections.grid_short k hh)
      (CanonicalFieldLayer.profile_short sem k (Cell D) id _)
      (lower_supported sem k h2k hkA hp _ y)
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem k h2k hkA hp y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
      (lowerSem sem k h2k hkA hp) y z
    change (data sem k h2k hkA hp hg).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA (.inl y)
    change Short ((scheme sem k h2k hkA).grade (old sem k h2k hkA y)) _
    rw [show (scheme sem k h2k hkA).grade (old sem k h2k hkA y) =
      (lowerScheme sem k h2k hkA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem k h2k hkA hp y ((congrArg Prod.fst hi).symm.trans hs) z

theorem proper_lawful {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p)
    {r : Cell (scheme sem k h2k hkA) → ExtOrd}
    (hread : ∀ d, r (boundary sem k h2k hkA d) = p d)
    (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    RespectsSemanticsBelow (rows sem k h2k hkA hp hg) J (fun d => r d.1) := by
  let e := CanonicalProperOwnerLower.properEquiv sem k h2k hkA J hJ
  have he : (fun d : (scheme sem k h2k hkA).below J => r d.1) =
      (fun d : D.below J => p d.1) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact hread a.1
  rw [he]
  exact (CanonicalProperOwnerLower.proper_respects_iff sem k h2k hkA hp hg J hJ _).mp
    (hpr.toBelow J)

theorem exists_proper_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d, r (oldTarget sem k h2k hkA hp hg d) = p d := by
  let F := data sem k h2k hkA hp hg
  let a := CanonicalFieldLayer.encode sem k (Cell D) id hg hpr ht
  let ν := PairedSlotDecoder.decode k (values p) ∅ ⊤
  have hν : Witness (gTop k) ν :=
    PairedSlotDecoder.decode_witness (by simp) (extVisibilityReplace_top k k)
  have hread (d : Cell D) : ν (F.profile (controller sem k h2k hkA a)
      (boundary sem k h2k hkA d)) = p d := by
    rw [show F.profile (controller sem k h2k hkA a) _ = a.val d from
      source_boundary sem k h2k hkA hp hg a d]
    exact PairedSlotDecoder.decode_normalize (by simp) (extVisibilityReplace_top k k) ht d
  have hr := F.decoded_respects (controller sem k h2k hkA a) le_rfl hν
    (fun c hc => ?_) (full_source_short sem k h2k hkA hp hg)
  · exact ⟨_, hr.toBelow _, hread⟩
  have hc' : (scheme sem k h2k hkA).cell c ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
  have hnot : ¬ A ⊆ (scheme sem k h2k hkA).scope c := fun ha => hc (Finset.Subset.antisymm
    ((scheme sem k h2k hkA).isPlan.subset_of_mem ((scheme sem k h2k hkA).scope_mem_plan c)) ha)
  have hv := (F.old_respects_iff hc').mp
    (proper_lawful sem k h2k hkA hp hg hpr
      (r := fun d => ν (F.profile (controller sem k h2k hkA a) d)) hread _ hnot)
  simpa only [F.profile_old _ (SourcePrefixLayer.below_old F.max_grade hc' _)] using hv

/-- Finite outer coding handles top independently of positive-cap transport. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d, r (oldTarget sem k h2k hkA hp hg d) = p d := by
  classical
  let all (d : Cell D) : D.below (A, k) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hpr.toBelow (A, k)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, k))))
  have ht (d : Cell D) : u (all d) ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  obtain ⟨r, hr, hread⟩ := exists_proper_whole sem k h2k hkA hp hg
    (hu.toRespects (fun d => (all d).2)) ht
  exact ⟨fun d => canonicalDecoder S k (r d), hr.decoded S (fun d => d.2.2),
    fun d => (congrArg (canonicalDecoder S k) (hread d)).trans (hdecode (all d))⟩

theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hpr : RespectsSemanticsBelow sem I p) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d : D.below I, r (oldTarget sem k h2k hkA hp hg d.1) = p d := by
  obtain ⟨b, hread⟩ := section_left hIU hOU hOV hinter hleft hright p hpr
  obtain ⟨r, hr, hold⟩ := exists_whole sem k h2k hkA hp hg (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalProperOwnerSections

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSeedSections
section _Consolidated_002

/-! # Decoded selected sections on the actual recursive seed

Retained proper owners may exceed grade three. Input lawfulness is required
only through the current outer grade; all original fields remain literal.
The decoded operator includes every seed controller at fixed outer parameters.
This is selected-section supply, not arbitrary-ambient lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSeedSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalRecursiveSeedRows SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, 3) J) :=
  HighLayerBountiful.equiv (predecessor sem hA) (Profile sem) 3 (by decide) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, 3) J)
    (p : (predecessor sem hA).below J → ExtOrd) :
    RespectsSemanticsBelow (predecessorRows sem hA hp) J p ↔
      RespectsSemanticsBelow (rows sem hA hp) J (p ∘ (equiv sem hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell
      (predecessor sem hA) (Profile sem) 3 (by decide) hA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => (inherited_row sem hA hp b.1 d).symm) p
  simp only [CellScheme.scope, equiv, HighLayerBountiful.equiv_cell]

def properEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    D.below J ≃ (carrier sem hA).below J :=
  (GradeCutPairCarrier.properEquiv D
    (CanonicalPairBoundary.firstProfiles sem 1 2) (CanonicalPairBoundary.secondProfiles sem 2)
    1 2 (by decide) (CanonicalPairLocalSections.one_le (two_le hA)) (by decide)
    (two_le hA) J hJ).trans (equiv sem hA J (fun h => hJ h.1))

theorem proper_respects_iff (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔ RespectsSemanticsBelow (rows sem hA hp) J
      (p ∘ (properEquiv sem hA J hJ).symm) :=
  (GradeCutPairRows.proper_respects_iff D _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (two_le hA)) (by decide) (two_le hA) hp (by decide)
    sem (CanonicalPairLocalSections.smallRows sem (two_le hA) hp) J hJ p).trans
    (respects_iff sem hA hp J (fun h => hJ h.1) _)

theorem proper_lawful {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem J (fun d => p d.1))
    {r : Cell (carrier sem hA) → ExtOrd} (hread : ∀ d, r (boundary sem hA d) = p d) :
    RespectsSemanticsBelow (rows sem hA hp) J (fun d => r d.1) := by
  let e := properEquiv sem hA J hJ
  have he : (fun d : (carrier sem hA).below J => r d.1) =
      (fun d : D.below J => p d.1) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact hread a.1
  rw [he]
  exact (proper_respects_iff sem hA hp J hJ _).mp hpr

theorem full_source_short (c : Cell (carrier sem hA)) (hc : (carrier sem hA).scope c = A)
    (d : (carrier sem hA).below ((carrier sem hA).cell c)) :
    Short ((carrier sem hA).grade c) ((rows sem hA hp).E c d) := by
  by_cases he : (carrier sem hA).cell c = (A, 3)
  · have q := (controllerEquiv sem hA hp).surjective ⟨c, he⟩
    obtain ⟨q, hq⟩ := q
    have hv : (controller sem hA q).1 = c := congrArg Subtype.val hq
    have hr := (data sem hA hp).row_new (controller sem hA q)
    subst c
    rw [hr]
    rw [show (carrier sem hA).grade (controller sem hA q).1 = 3 from
      congrArg Prod.snd (controller sem hA q).2]
    change Short 3 (source sem hA hp q d.1)
    exact source_short sem hA hp q d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem hA)
      (Profile sem) 3 (by decide) hA c he
    obtain ⟨e, rfl⟩ := (ownerEquiv sem hA hp x).surjective d
    rw [inherited_row]
    have hi := SourceLayerCarrier.cell_toCell (predecessor sem hA) (Profile sem)
      3 (by decide) hA (.inl x)
    change Short ((carrier sem hA).grade (old sem hA x)) _
    rw [show (carrier sem hA).grade (old sem hA x) = (predecessor sem hA).grade x
      from congrArg Prod.snd hi]
    exact CanonicalProperOwnerSections.lower_full_short sem 3 (by decide) hA hp x
      ((congrArg Prod.fst hi).symm.trans hc) e

variable {K : ℕ} (hK : 3 ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

abbrev normalized : Profile sem := CanonicalRecursiveInventory.encode sem 0
  (hpr.mono (show GradedLe (A, 3) (A, K) from ⟨Finset.Subset.refl _, hK⟩)) ht

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (carrier sem hA)) : ExtOrd :=
  PairedSlotDecoder.decode 3 (values p) G C (source sem hA hp (normalized sem hK hpr ht) d)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_boundary (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C) (d : Cell D) :
    sectionOf sem hA hp hK hpr ht G C (boundary sem hA d) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C) :
    RespectsSemanticsBelow (rows sem hA hp) (A, K)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
  have hproper (c : Cell (carrier sem hA)) (hc : (carrier sem hA).scope c ≠ A)
      (hg : (carrier sem hA).grade c ≤ K) :
      RespectsSemanticsBelow (rows sem hA hp) ((carrier sem hA).cell c)
        (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    exact proper_lawful sem hA hp
      (fun ha => hc (Finset.Subset.antisymm
        ((carrier sem hA).isPlan.subset_of_mem ((carrier sem hA).scope_mem_plan c)) ha))
      (hpr.mono ⟨(carrier sem hA).isPlan.subset_of_mem ((carrier sem hA).scope_mem_plan c), hg⟩)
      (section_boundary sem hA hp hK hpr ht hG hC)
  have hl : RespectsSemanticsBelow (rows sem hA hp) (A, 3)
      (fun d => sectionOf sem hA hp hK hpr ht G C d.1) := by
    apply (data sem hA hp).decoded_respects (controller sem hA (normalized sem hK hpr ht))
      le_rfl (PairedSlotDecoder.decode_witness hG hC) _
      (fun c hc => full_source_short sem hA hp c.1 hc)
    intro c hc
    have he : (carrier sem hA).cell c.1 ≠ (A, 3) := fun he => hc (congrArg Prod.fst he)
    have hr := ((data sem hA hp).old_respects_iff he).mp (hproper c.1 hc (c.2.2.trans hK))
    change RespectsSemanticsBelow (data sem hA hp).base _
      (fun d => PairedSlotDecoder.decode 3 (values p) G C
        ((data sem hA hp).profile _ d.1)) at hr
    simpa only [ScopedSourcePrefixLayer.Data.profile_old _ _
      ((data sem hA hp).below_old he _)] using hr
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : (carrier sem hA).scope c.1 = A
  · have hg := RecursiveSourceCarrier.full_grade D (CanonicalRecursiveInventory.Profile sem)
      hp 3 hA c.1 hc
    exact hl.mono ⟨(carrier sem hA).isPlan.subset_of_mem
      ((carrier sem hA).scope_mem_plan c.1), hg⟩
  · exact hproper c.1 hc c.2.2

theorem section_bound (hC : SelfVis 3 C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem hA)) : sectionOf sem hA hp hK hpr ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨d, hd⟩ := mem_values.mp ha
  simpa only [hd] using hb d

theorem section_supported {L : ℕ} (hL : 3 ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem hA hp hK hpr ht G C d) := PairedSlotDecoder.decode_supported hL hCG _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis 3 z) (hC : SelfVis 3 C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem hA hp hK hpr ht G C) (sectionOf sem hA hp hK hqr htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC ht htq hag
  have hs := source_agreement_all sem hA hp
    (normalized sem hK hpr ht) (normalized sem hK hqr htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

theorem upper_profile_lawful (j : ℕ) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    RespectsSemanticsBelow sem (A, j) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D j sem (A, j) le_rfl _).mp
    (q.property.1.toBelow (A, j))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D j (A, j) le_rfl).apply_symm_apply d))).symm

/-- Catalogue identification where the older whole-boundary interface applies.
It preserves the complete vector, not just its current visible readings.
This is not an identification of independently ordered controller carriers. -/
def upperProfileEquiv (j : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ j) :
    CanonicalRecursiveInventory.UpperProfile sem j ≃
      CanonicalFieldLayer.Profile sem j (Cell D) id where
  toFun q := ⟨q.val, (upper_profile_lawful sem j q).toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩), q.property.2⟩
  invFun q := ⟨q.val, GradeCutBoundary.restrict_respects D j sem q.property.1, q.property.2⟩
  left_inv _ := Subtype.ext rfl
  right_inv _ := Subtype.ext rfl

theorem upperProfileEquiv_val (j : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ j)
    (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    (upperProfileEquiv sem j hg q).val = q.val := rfl

/-- Construct the successor's selected lower section on the actual recursive
seed. Properness comes from the catalogue, not an extra request hypothesis. -/
def nextSection (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    Cell (carrier sem hA) → ExtOrd :=
  sectionOf sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (sourceGrid j (Fintype.card (Cell D))) (CanonicalFieldLayer.ceiling j (Cell D))

theorem next_lawful (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j) :
    RespectsSemanticsBelow (rows sem hA hp) (A, j) (fun d => nextSection sem hA hp j hj q d.1) :=
  section_lawful sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)

theorem next_boundary (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell D) : nextSection sem hA hp j hj q (boundary sem hA d) = q.val d :=
  section_boundary sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj) d

theorem next_bound (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell (carrier sem hA)) :
    nextSection sem hA hp j hj q d ≤ CanonicalFieldLayer.ceiling j (Cell D) :=
  section_bound sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D j sem) j
      (Cell D) (GradeCutBoundary.toCell D j) q) d

theorem next_supported (j : ℕ) (hj : 3 ≤ j) (q : CanonicalRecursiveInventory.UpperProfile sem j)
    (d : Cell (carrier sem hA)) :
    OrbitPrefixSupport.Supported j (sourceGrid j (Fintype.card (Cell D)) : Set ExtOrd) q.val
      (nextSection sem hA hp j hj q d) :=
  section_supported sem hA hp hj (upper_profile_lawful sem j q) q.property.2.2 hj
    (sourceGrid_endpoint le_rfl) d

theorem next_agreement (j : ℕ) (hj : 3 ≤ j)
    (p q : CanonicalRecursiveInventory.UpperProfile sem j) {h : ExtOrd}
    (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) (hag : Agree p.val q.val h) :
    Agree (nextSection sem hA hp j hj p) (nextSection sem hA hp j hj q) h :=
  section_agreement sem hA hp hj (upper_profile_lawful sem j p) p.property.2.2
    (upper_profile_lawful sem j q) q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) hj)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) hj)
    hh (CanonicalFieldLayer.grid_bound j (Cell D) hh) hag

end
end VaughtConjecture.Knight.CanonicalRecursiveSeedSections

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalRecursiveContract
section _Consolidated_003

/-! # The recursive selected-section contract

The original proper boundary is fixed. Stage `n` here means the actual
recursive carrier through grade `n + 3`. The contract is a semantic induction
invariant, not a hypothesis of future completion or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveContract
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

abbrev carrier (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) :=
  CanonicalRecursiveInventory.scheme sem (n + 3) hA
abbrev boundary (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) :=
  CanonicalRecursiveInventory.boundary sem (n + 3) hA

structure State (sem : Semantics D) (n : ℕ) (hA : n + 3 ≤ A.card) where
  rows : Semantics (carrier sem n hA)
  consistent : sem.IsConsistent → rows.IsConsistent
  proper_lawful : ∀ {J : Finset ι × ℕ}, ¬ A ⊆ J.1 →
    ∀ {p : Cell D → ExtOrd}, RespectsSemanticsBelow sem J (fun d => p d.1) →
    ∀ {r : Cell (carrier sem n hA) → ExtOrd},
      (∀ d, r (boundary sem n hA d) = p d) →
      RespectsSemanticsBelow rows J (fun d => r d.1)
  full_short : ∀ c : Cell (carrier sem n hA), (carrier sem n hA).scope c = A →
    ∀ d : (carrier sem n hA).below ((carrier sem n hA).cell c),
      Short ((carrier sem n hA).grade c) (rows.E c d)
  sectionOf : ∀ {K : ℕ}, n + 3 ≤ K → ∀ {p : Cell D → ExtOrd},
    RespectsSemanticsBelow sem (A, K) (fun d => p d.1) → (∀ d, p d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell (carrier sem n hA) → ExtOrd
  section_boundary : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C → ∀ d,
      sectionOf hK (p := p) hpr ht G C (boundary sem n hA d) = p d
  section_lawful : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C →
      RespectsSemanticsBelow rows (A, K) (fun d => sectionOf hK (p := p) hpr ht G C d.1)
  section_bound : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd},
    SelfVis (n + 3) C → (∀ d, p d ≤ C) → ∀ d, sectionOf hK (p := p) hpr ht G C d ≤ C
  section_supported : ∀ {K} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd} (hpr) (ht)
    {G : Finset ExtOrd} {C : ExtOrd} {L : ℕ},
    n + 3 ≤ L → C ∈ G → ∀ d,
      OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (sectionOf hK (p := p) hpr ht G C d)
  section_agreement : ∀ {K} (hK : n + 3 ≤ K) {p q : Cell D → ExtOrd}
    (hpr) (htp) (hqr) (htq) {G : Finset ExtOrd} {C h : ExtOrd},
    (∀ z ∈ G, SelfVis (n + 3) z) → SelfVis (n + 3) C → h ∈ G → h ≤ C →
    Agree p q h → Agree (sectionOf hK (p := p) hpr htp G C)
      (sectionOf hK (p := q) hqr htq G C) h

/-- The initial state is the already constructed recursive third layer. -/
def seed (sem : Semantics D) (hA : 3 ≤ A.card) (hp : ∀ d : Cell D, D.scope d ≠ A) :
    State sem 0 hA where
  rows := CanonicalRecursiveSeedRows.rows sem hA hp
  consistent := CanonicalRecursiveSeedRows.consistent sem hA hp
  proper_lawful := CanonicalRecursiveSeedSections.proper_lawful sem hA hp
  full_short := CanonicalRecursiveSeedSections.full_source_short sem hA hp
  sectionOf := CanonicalRecursiveSeedSections.sectionOf sem hA hp
  section_boundary := CanonicalRecursiveSeedSections.section_boundary sem hA hp
  section_lawful := CanonicalRecursiveSeedSections.section_lawful sem hA hp
  section_bound := CanonicalRecursiveSeedSections.section_bound sem hA hp
  section_supported := CanonicalRecursiveSeedSections.section_supported sem hA hp
  section_agreement := fun {_} hK {_ _} hpr htp hqr htq =>
    CanonicalRecursiveSeedSections.section_agreement sem hA hp hK hpr htp hqr htq

end
end VaughtConjecture.Knight.CanonicalRecursiveContract

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows
section _Consolidated_004

/-! # Rows of the recursive semantic successor

The predecessor is the actual recursively enlarged lower carrier. Its proved
selected-section operator constructs all new source rows. No future locality
or serving-controller hypothesis is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev predecessor := CanonicalRecursiveContract.carrier sem n (Nat.le_of_succ_le hA)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
abbrev Profile := CanonicalRecursiveInventory.Profile sem (n + 4)
abbrev carrier := SourceLayerCarrier.scheme (predecessor sem n hA) (Profile sem n)
  (n + 4) (Nat.succ_pos (n + 3)) hA
abbrev old (d : Cell (predecessor sem n hA)) :=
  SourceLayerCarrier.toCell (predecessor sem n hA) (Profile sem n)
    (n + 4) (Nat.succ_pos (n + 3)) hA (.inl d)
abbrev controller := SourceLayerCarrier.controller (predecessor sem n hA) (Profile sem n)
  (n + 4) (Nat.succ_pos (n + 3)) hA
include hp in
theorem separation (d : Cell (predecessor sem n hA)) :
    ¬ GradedLe (A, (n + 4)) ((predecessor sem n hA).cell d) :=
  CanonicalRecursiveInventory.separated sem hp (n + 3) (Nat.le_of_succ_le hA) d
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv (predecessor sem n hA)
  (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp)
abbrev controllerEquiv := SeparatedSourceLayerCarrier.controllerEquiv (predecessor sem n hA)
  (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp)
abbrev member := (controllerEquiv sem n hA hp).symm
theorem member_controller (q : Profile sem n) :
    member sem n hA hp (controller sem n hA q) = q :=
  (controllerEquiv sem n hA hp).symm_apply_apply q
abbrev grid := sourceGrid (n + 4) (Fintype.card (Cell D))
abbrev ceiling := CanonicalFieldLayer.ceiling (n + 4) (Cell D)

theorem carrier_eq_recursive :
    carrier sem n hA = CanonicalRecursiveInventory.scheme sem (n + 4) hA := rfl

theorem old_eq_recursive (d : Cell (predecessor sem n hA)) :
    old sem n hA d = CanonicalRecursiveInventory.step sem (n + 3) hA d := rfl

theorem profile_lawful (q : Profile sem n) :
    RespectsSemanticsBelow sem (A, (n + 4)) (fun d => q.val d.1) := by
  have hr := (GradeCutBoundary.respects_iff D (n + 4) sem (A, (n + 4)) le_rfl _).mp
    (q.property.1.toBelow (A, (n + 4)))
  convert hr using 1
  funext d
  exact (congrArg q.val (congrArg Subtype.val
    ((GradeCutBoundary.belowEquiv D (n + 4) (A, (n + 4)) le_rfl).apply_symm_apply d))).symm

theorem profile_proper (q : Profile sem n) (d : Cell D) : q.val d ≠ ⊤ := q.property.2.2 d

abbrev selected (q : Profile sem n) := P.sectionOf (by omega : n + 3 ≤ n + 4)
  (profile_lawful sem n q) (profile_proper sem n q)
  (grid (D := D) n) (ceiling (D := D) n)

theorem selected_lawful (q : Profile sem n) :
    RespectsSemanticsBelow P.rows (A, n + 4)
      (fun d => selected sem n hA P q d.1) :=
  P.section_lawful (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))

theorem selected_bound (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    selected sem n hA P q d ≤ ceiling (D := D) n :=
  P.section_bound (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))
    (CanonicalFieldLayer.profile_bound (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (Cell D) (GradeCutBoundary.toCell D (n + 4)) q) d

theorem selected_agreement (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (selected sem n hA P p) (selected sem n hA P q) h :=
  P.section_agreement (by omega) (profile_lawful sem n p) (profile_proper sem n p)
    (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega : n + 3 ≤ n + 4))
    hh (CanonicalFieldLayer.grid_bound (n + 4) (Cell D) hh) hag

theorem selected_supported (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    OrbitPrefixSupport.Supported (n + 4) (grid (D := D) n : Set ExtOrd) q.val
      (selected sem n hA P q d) :=
  P.section_supported (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (by omega) (sourceGrid_endpoint le_rfl) d

def lower (q : Profile sem n) (d : Cell (carrier sem n hA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA d with
  | .inl x => selected sem n hA P q x
  | .inr _ => ⊥

theorem lower_old (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    lower sem n hA P q (old sem n hA d) = selected sem n hA P q d := by
  change lower sem n hA P q
    (SourceLayerCarrier.toCell (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA (.inl d)) = _
  simp only [lower, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data (carrier sem n hA) (n + 4) (Cell D) where
  base := SeparatedSourceLayerCarrier.base (predecessor sem n hA) (Profile sem n) (n + 4)
    (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact separation sem n hA hp x
  grid := grid (D := D) n
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling (D := D) n
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound (n + 4) (Cell D) hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem n hA hp c).val
  lower c := lower sem n hA P (member sem n hA hp c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    rw [lower_old]
    exact selected_bound sem n hA P _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows x _).mpr
    change RespectsSemanticsBelow P.rows _
      (fun d => lower sem n hA P _ (old sem n hA d.1))
    have hx : GradedLe ((predecessor sem n hA).cell x) (A, (n + 4)) :=
      ⟨(predecessor sem n hA).isPlan.subset_of_mem ((predecessor sem n hA).scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]
          using hg⟩
    simpa only [lower_old, CellScheme.below.mono] using
      (selected_lawful sem n hA P _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    simpa only [lower_old] using selected_agreement sem n hA P _ _ hh hag x

abbrev rows := (data sem n hA hp P).rows
abbrev source (q : Profile sem n) := (data sem n hA hp P).profile (controller sem n hA q)
abbrev boundary (d : Cell D) :=
  old sem n hA (CanonicalRecursiveContract.boundary sem n (Nat.le_of_succ_le hA) d)

theorem source_old (q : Profile sem n) (d : Cell (predecessor sem n hA)) :
    source sem n hA hp P q (old sem n hA d) = selected sem n hA P q d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem n hA hp) d)]
  change lower sem n hA P (member sem n hA hp (controller sem n hA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : Profile sem n) (d : Cell D) :
    source sem n hA hp P q (boundary sem n hA d) = q.val d := by
  rw [source_old]
  exact P.section_boundary (by omega) (profile_lawful sem n q) (profile_proper sem n q)
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega : n + 3 ≤ n + 4))
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl))
      (by omega : n + 3 ≤ n + 4)) d

theorem source_supported (q : Profile sem n) (d : Cell (carrier sem n hA)) :
    OrbitPrefixSupport.Supported (n + 4) (grid (D := D) n : Set ExtOrd) q.val
      (source sem n hA hp P q d) := by
  by_cases hd : (carrier sem n hA).cell d = (A, (n + 4))
  · exact Or.inr (Or.inl (by
      change (data sem n hA hp P).profile _ d ∈ _
      rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ (n + 4)).1 from rfl,
        ScopedSourcePrefixLayer.Data.profile_new]
      exact cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    rw [source_old]
    exact selected_supported sem n hA P q x

theorem source_short (q : Profile sem n) (d : Cell (carrier sem n hA)) :
    SharpWitnessComposition.Short (n + 4) (source sem n hA hp P q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short (n + 4) (Cell D) hh)
    (CanonicalFieldLayer.profile_short (GradeCutBoundary.rows D (n + 4) sem) (n + 4)
      (Cell D) (GradeCutBoundary.toCell D (n + 4)) q) (source_supported sem n hA hp P q d)

theorem source_agreement_all (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (source sem n hA hp P p) (source sem n hA hp P q) h := by
  intro d
  by_cases hd : (carrier sem n hA).cell d = (A, (n + 4))
  · have hb : GradedLe ((carrier sem n hA).cell d) (A, (n + 4)) := by
      rw [hd]; exact GradedLe.refl _
    exact (data sem n hA hp P).profile_prefix hh
      (by simpa only [data, member_controller] using hag) ⟨d, hb⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA d hd
    simpa only [source_old] using selected_agreement sem n hA P p q hh hag x

theorem inherited_row (c : Cell (predecessor sem n hA))
    (d : (predecessor sem n hA).below ((predecessor sem n hA).cell c)) :
    (rows sem n hA hp P).E (old sem n hA c) (ownerEquiv sem n hA hp c d) =
      P.rows.E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separation sem n hA hp) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem source_lawful (q : Profile sem n) :
    RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
      (fun d => source sem n hA hp P q d.1) :=
  (data sem n hA hp P).profile_respects _

theorem source_agreement (p q : Profile sem n) {h : ExtOrd}
    (hh : h ∈ grid (D := D) n) (hag : Agree p.val q.val h) :
    Agree (fun d : (carrier sem n hA).below (A, (n + 4)) => source sem n hA hp P p d.1)
      (fun d : (carrier sem n hA).below (A, (n + 4)) => source sem n hA hp P q d.1) h := by
  apply (data sem n hA hp P).profile_prefix hh
  change Agree (member sem n hA hp (controller sem n hA p)).val
    (member sem n hA hp (controller sem n hA q)).val h
  simpa only [member_controller] using hag

theorem consistent (hs : sem.IsConsistent) : (rows sem n hA hp P).IsConsistent := by
  apply ScopedSourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
    (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (predecessor sem n hA)
    (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA (separation sem n hA hp) P.rows x _).mpr
  have he : (data sem n hA hp P).base.E (old sem n hA x) ∘ ownerEquiv sem n hA hp x =
      P.rows.E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact P.consistent hs x

end
end VaughtConjecture.Knight.CanonicalRecursiveSuccessorRows

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections
section _Consolidated_005

/-! # Preservation of the recursive selected-section contract

Construct the next decoder on the actual successor, and recover the same
lawfulness, literal readback, boundedness, support and whole-coordinate
agreement properties. This does not assert arbitrary-ambient lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open CanonicalRecursiveSuccessorRows SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, (n + 4)) J) :=
  HighLayerBountiful.equiv (predecessor sem n hA) (Profile sem n)
    (n + 4) (Nat.succ_pos (n + 3)) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, (n + 4)) J)
    (p : (predecessor sem n hA).below J → ExtOrd) :
    RespectsSemanticsBelow P.rows J p ↔
      RespectsSemanticsBelow (rows sem n hA hp P) J (p ∘ (equiv sem n hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem n hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell
      (predecessor sem n hA) (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => (inherited_row sem n hA hp P b.1 d).symm) p
  simp only [CellScheme.scope, equiv, HighLayerBountiful.equiv_cell]

theorem proper_lawful {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem J (fun d => p d.1))
    {r : Cell (carrier sem n hA) → ExtOrd}
    (hread : ∀ d, r (boundary sem n hA d) = p d) :
    RespectsSemanticsBelow (rows sem n hA hp P) J (fun d => r d.1) := by
  have hl := P.proper_lawful hJ hpr (r := fun d => r (old sem n hA d)) hread
  let e := equiv sem n hA J (fun h => hJ h.1)
  have he : (fun d : (carrier sem n hA).below J => r d.1) =
      (fun d : (predecessor sem n hA).below J => r (old sem n hA d.1)) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    rfl
  rw [he]
  exact (respects_iff sem n hA hp P J (fun h => hJ h.1) _).mp hl

theorem full_source_short (c : Cell (carrier sem n hA)) (hc : (carrier sem n hA).scope c = A)
    (d : (carrier sem n hA).below ((carrier sem n hA).cell c)) :
    Short ((carrier sem n hA).grade c) ((rows sem n hA hp P).E c d) := by
  by_cases he : (carrier sem n hA).cell c = (A, (n + 4))
  · have q := (controllerEquiv sem n hA hp).surjective ⟨c, he⟩
    obtain ⟨q, hq⟩ := q
    have hv : (controller sem n hA q).1 = c := congrArg Subtype.val hq
    have hr := (data sem n hA hp P).row_new (controller sem n hA q)
    subst c
    rw [hr]
    rw [show (carrier sem n hA).grade (controller sem n hA q).1 = (n + 4) from
      congrArg Prod.snd (controller sem n hA q).2]
    change Short (n + 4) (source sem n hA hp P q d.1)
    exact source_short sem n hA hp P q d.1
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (predecessor sem n hA)
      (Profile sem n) (n + 4) (Nat.succ_pos (n + 3)) hA c he
    obtain ⟨e, rfl⟩ := (ownerEquiv sem n hA hp x).surjective d
    rw [inherited_row]
    have hi := SourceLayerCarrier.cell_toCell (predecessor sem n hA) (Profile sem n)
      (n + 4) (Nat.succ_pos (n + 3)) hA (.inl x)
    change Short ((carrier sem n hA).grade (old sem n hA x)) _
    rw [show (carrier sem n hA).grade (old sem n hA x) = (predecessor sem n hA).grade x
      from congrArg Prod.snd hi]
    exact P.full_short x ((congrArg Prod.fst hi).symm.trans hc) e

variable {K : ℕ} (hK : (n + 4) ≤ K) {p : Cell D → ExtOrd}
variable (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)

abbrev normalized : Profile sem n := CanonicalRecursiveInventory.encode sem (n + 1)
  (hpr.mono (show GradedLe (A, (n + 4)) (A, K) from ⟨Finset.Subset.refl _, hK⟩)) ht

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (carrier sem n hA)) : ExtOrd :=
  PairedSlotDecoder.decode (n + 4) (values p) G C
    (source sem n hA hp P (normalized sem n hK hpr ht) d)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_boundary (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C) (d : Cell D) :
    sectionOf sem n hA hp P hK hpr ht G C (boundary sem n hA d) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C) :
    RespectsSemanticsBelow (rows sem n hA hp P) (A, K)
      (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
  have hproper (c : Cell (carrier sem n hA)) (hc : (carrier sem n hA).scope c ≠ A)
      (hg : (carrier sem n hA).grade c ≤ K) :
      RespectsSemanticsBelow (rows sem n hA hp P) ((carrier sem n hA).cell c)
        (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
    exact proper_lawful sem n hA hp P
      (fun ha => hc (Finset.Subset.antisymm
        ((carrier sem n hA).isPlan.subset_of_mem ((carrier sem n hA).scope_mem_plan c)) ha))
      (hpr.mono ⟨(carrier sem n hA).isPlan.subset_of_mem ((carrier sem n hA).scope_mem_plan c), hg⟩)
      (section_boundary sem n hA hp P hK hpr ht hG hC)
  have hl : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
      (fun d => sectionOf sem n hA hp P hK hpr ht G C d.1) := by
    apply (data sem n hA hp P).decoded_respects (controller sem n hA (normalized sem n hK hpr ht))
      le_rfl (PairedSlotDecoder.decode_witness hG hC) _
      (fun c hc => full_source_short sem n hA hp P c.1 hc)
    intro c hc
    have he : (carrier sem n hA).cell c.1 ≠ (A, (n + 4)) := fun he => hc (congrArg Prod.fst he)
    have hr := ((data sem n hA hp P).old_respects_iff he).mp (hproper c.1 hc (c.2.2.trans hK))
    change RespectsSemanticsBelow (data sem n hA hp P).base _
      (fun d => PairedSlotDecoder.decode (n + 4) (values p) G C
        ((data sem n hA hp P).profile _ d.1)) at hr
    simpa only [ScopedSourcePrefixLayer.Data.profile_old _ _
      ((data sem n hA hp P).below_old he _)] using hr
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : (carrier sem n hA).scope c.1 = A
  · have hg := RecursiveSourceCarrier.full_grade D (CanonicalRecursiveInventory.Profile sem)
      hp (n + 4) hA c.1 hc
    exact hl.mono ⟨(carrier sem n hA).isPlan.subset_of_mem
      ((carrier sem n hA).scope_mem_plan c.1), hg⟩
  · exact hproper c.1 hc c.2.2

theorem section_bound (hC : SelfVis (n + 4) C) (hb : ∀ d, p d ≤ C)
    (d : Cell (carrier sem n hA)) : sectionOf sem n hA hp P hK hpr ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨d, hd⟩ := mem_values.mp ha
  simpa only [hd] using hb d

theorem section_supported {L : ℕ} (hL : (n + 4) ≤ L) (hCG : C ∈ G)
    (d : Cell (carrier sem n hA)) :
    OrbitPrefixSupport.Supported L (G : Set ExtOrd) p
      (sectionOf sem n hA hp P hK hpr ht G C d) := PairedSlotDecoder.decode_supported hL hCG _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hC : SelfVis (n + 4) C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem n hA hp P hK hpr ht G C) (sectionOf sem n hA hp P hK hqr htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC ht htq hag
  have hs := source_agreement_all sem n hA hp P
    (normalized sem n hK hpr ht) (normalized sem n hK hqr htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

/-- The semantic successor returns precisely the selected-section contract it
consumes. In particular no future selected section is a residual assumption. -/
def successor : CanonicalRecursiveContract.State sem (n + 1) hA where
  rows := rows sem n hA hp P
  consistent := consistent sem n hA hp P
  proper_lawful := proper_lawful sem n hA hp P
  full_short := full_source_short sem n hA hp P
  sectionOf := sectionOf sem n hA hp P
  section_boundary := section_boundary sem n hA hp P
  section_lawful := section_lawful sem n hA hp P
  section_bound := section_bound sem n hA hp P
  section_supported := section_supported sem n hA hp P
  section_agreement := fun {_} hK {_ _} hpr htp hqr htq =>
    section_agreement sem n hA hp P hK hpr htp hqr htq

end
end VaughtConjecture.Knight.CanonicalRecursiveSuccessorSections

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalRecursiveSemantics
section _Consolidated_006

/-! # Constructed recursive semantics and selected sections

Iteration is over grades on a fixed original proper boundary. All semantic
contract fields are constructed by induction. This is not iteration of legal
attachments: unrestricted recursive bountifulness remains a separate theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveSemantics
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding
open CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

/-- Construct every contract field, starting at the actual recursive seed. -/
def state : (n : ℕ) → (hA : n + 3 ≤ A.card) → State sem n hA
  | 0, hA => seed sem hA hp
  | n + 1, hA => CanonicalRecursiveSuccessorSections.successor sem n hA hp
      (state n (Nat.le_of_succ_le hA))

abbrev rows (n : ℕ) (hA : n + 3 ≤ A.card) := (state sem hp n hA).rows

theorem consistent (hs : sem.IsConsistent) (n : ℕ) (hA : n + 3 ≤ A.card) :
    (rows sem hp n hA).IsConsistent := (state sem hp n hA).consistent hs

theorem seed_rows (hA : 3 ≤ A.card) :
    rows sem hp 0 hA = CanonicalRecursiveSeedRows.rows sem hA hp := rfl

/-- Literal row preservation on each actual inherited lower domain. -/
theorem inherited_row (n : ℕ) (hA : n + 4 ≤ A.card)
    (c : Cell (carrier sem n (Nat.le_of_succ_le hA)))
    (d : (carrier sem n (Nat.le_of_succ_le hA)).below
      ((carrier sem n (Nat.le_of_succ_le hA)).cell c)) :
    (rows sem hp (n + 1) hA).E (CanonicalRecursiveSuccessorRows.old sem n hA c)
      (CanonicalRecursiveSuccessorRows.ownerEquiv sem n hA hp c d) =
      (rows sem hp n (Nat.le_of_succ_le hA)).E c d :=
  CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp
    (state sem hp n (Nat.le_of_succ_le hA)) c d

/-- No future rows, sections, lawfulness or completion are inputs. Proper
profiles are the selected source-construction class, not all lift inputs. -/
theorem exists_selected (n : ℕ) (hA : n + 3 ≤ A.card)
    {K : ℕ} (hK : n + 3 ≤ K) {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1))
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {C : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hC : SelfVis (n + 3) C)
    (hb : ∀ d, p d ≤ C) (hCG : C ∈ G) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hp n hA) (A, K) (fun d => r d.1) ∧
      (∀ d, r (boundary sem n hA d) = p d) ∧
      (∀ d, r d ≤ C) ∧
      ∀ L, n + 3 ≤ L → ∀ d, OrbitPrefixSupport.Supported L (G : Set ExtOrd) p (r d) := by
  let S := state sem hp n hA
  exact ⟨S.sectionOf hK hpr ht G C, S.section_lawful hK hpr ht hG hC,
    S.section_boundary hK hpr ht hG hC, S.section_bound hK hpr ht hC hb,
    fun _ hL => S.section_supported hK hpr ht hL hCG⟩

/-- Fixed outer parameters give agreement on the whole enlarged carrier,
including every earlier controller and every retained higher proper cell. -/
theorem selected_agreement (n : ℕ) (hA : n + 3 ≤ A.card)
    {K : ℕ} (hK : n + 3 ≤ K) {p q : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, K) (fun d => p d.1)) (htp : ∀ d, p d ≠ ⊤)
    (hqr : RespectsSemanticsBelow sem (A, K) (fun d => q d.1)) (htq : ∀ d, q d ≠ ⊤)
    {G : Finset ExtOrd} {C h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hC : SelfVis (n + 3) C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree ((state sem hp n hA).sectionOf hK hpr htp G C)
      ((state sem hp n hA).sectionOf hK hqr htq G C) h :=
  (state sem hp n hA).section_agreement hK hpr htp hqr htq hG hC hh hhC hag

/-- Grade four is an application of the same successor, not a separately
assembled table. This statement does not assert its unrestricted lifting. -/
theorem grade_four (hA : 4 ≤ A.card) :
    state sem hp 1 hA = CanonicalRecursiveSuccessorSections.successor sem 0 hA hp
      (seed sem (Nat.le_of_succ_le hA) hp) := rfl

end
end VaughtConjecture.Knight.CanonicalRecursiveSemantics

end

end _Consolidated_006
