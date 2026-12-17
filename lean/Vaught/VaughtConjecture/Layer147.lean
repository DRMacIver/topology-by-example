/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer140
public import VaughtConjecture.Layer144

/-!
# `VaughtConjecture.Layer147`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CoatomSeedInstallation
section _Consolidated_001

/-! # Installing a constructed small coatom seed

Internal receipts for the existing one- and two-grade seeds. These are proved
on each seed, not assumptions of the final all-arity supplier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CoatomSeedInstallation
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
noncomputable section
variable {n m : ℕ} {s : Step (Finset.univ : Finset (Fin (n + 2)))}
  (I : Input s m (n + 1) (n + 1))

structure Seed where
  scheme : CellScheme (ι := Fin (n + 2)) Finset.univ
  rows : Semantics scheme
  plan : scheme.plan = I.boundary.plan
  boundary : Cell I.boundary ↪o Cell scheme
  index : ∀ d, scheme.cell (boundary d) = I.boundary.cell d
  exhaustive : ∀ (B : Finset (Fin (n + 2))), ¬ Finset.univ ⊆ B →
    ∀ z, scheme.scope z ⊆ B → ∃ d, boundary d = z
  row : ∀ c (d : I.boundary.below (I.boundary.cell c)),
    rows.E (boundary c) ⟨boundary d.1, by rw [index, index]; exact d.2⟩ = I.rows.E c d
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  bountiful : rows.IsBountiful
  grade : ∀ d, scheme.grade d ≤ n + 1
  complete : ∀ J ∈ Plan.gradedPlan scheme.plan, J.2 ≤ n + 1 → ∃ d, scheme.cell d = J
  extend_whole : ∀ p, RespectsSemantics I.rows p →
    ∃ q, RespectsSemantics rows q ∧ ∀ d, q (boundary d) = p d

variable (F : Seed I)
abbrev height : n + 2 ≤ (Finset.univ : Finset (Fin (n + 2))).card := by simp
abbrev scheme := MaximalFullLayer.scheme F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev old := MaximalFullLayer.old F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev apex := MaximalFullLayer.apex F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv F.scheme (n + 1) (n + 2) F.grade
  (by omega) (height (n := n))
abbrev boundary (d : Cell I.boundary) := old I F (F.boundary d)

theorem boundary_index (d : Cell I.boundary) : (scheme I F).cell (boundary I F d) =
    I.boundary.cell d := (MaximalFullLayer.old_index _ _ _ _ _ _).trans (F.index d)
theorem boundary_order : StrictMono (boundary I F) :=
  (SourceLayerCarrier.old_order _ _ _ _ _).comp F.boundary.strictMono

theorem complete : (scheme I F).IsComplete := by
  apply MaximalFullLayer.complete F.scheme (n + 1) (n + 2) (by omega) (height (n := n))
  intro J hJ hne
  apply F.complete J hJ
  have hg := (Plan.mem_gradedPlan.mp hJ).2.2
  have hs := F.scheme.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ).1
  have hc := Finset.card_le_card hs
  have ha : (Finset.univ : Finset (Fin (n + 2))).card = n + 2 := by simp
  by_contra hh
  have he : J.1 = Finset.univ := Finset.eq_of_subset_of_card_le hs (by omega)
  exact hne (Prod.ext he (by dsimp only; omega))

theorem boundary_exhaustive (B : Finset (Fin (n + 2))) (hB : ¬ Finset.univ ⊆ B)
    (z : Cell (scheme I F)) (hz : (scheme I F).scope z ⊆ B) :
    ∃ d, boundary I F d = z := by
  have hn : (scheme I F).cell z ≠ (Finset.univ, n + 2) := fun hh => hB (by
    change ((scheme I F).cell z).1 ⊆ B at hz
    simpa only [hh] using hz)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence F.scheme Unit (n + 2)
    (by omega) (height (n := n)) z hn
  have hx : F.scheme.scope x ⊆ B := by
    change ((scheme I F).cell (old I F x)).1 ⊆ B at hz
    rwa [MaximalFullLayer.old_index] at hz
  obtain ⟨d, hd⟩ := F.exhaustive B hB x hx
  exact ⟨d, congrArg (old I F) hd⟩

def face {B : Finset (Fin (n + 2))} {D : CellScheme B} {sem : Semantics D}
    (G : ExactSemanticFace sem I.rows) (hB : ¬ Finset.univ ⊆ B)
    (out : Semantics (scheme I F))
    (hrow : ∀ c d, out.E (old I F c) (ownerEquiv I F c d) = F.rows.E c d) :
    ExactSemanticFace sem out where
  map := ⟨fun d => boundary I F (G.map d), (boundary_order I F).injective.comp G.map.injective⟩
  index d := (boundary_index I F _).trans (G.index d)
  exhaustive z hz := by
    obtain ⟨d, rfl⟩ := boundary_exhaustive I F B hB z hz
    have hd : I.boundary.scope d ⊆ B := by
      change ((scheme I F).cell (boundary I F d)).1 ⊆ B at hz
      rwa [boundary_index] at hz
    obtain ⟨x, rfl⟩ := G.exhaustive d hd
    exact ⟨x, rfl⟩
  row c d := by
    let e := G.belowMap c d
    let e' : F.scheme.below (F.scheme.cell (F.boundary (G.map c))) :=
      ⟨F.boundary e.1, by rw [F.index, F.index]; exact e.2⟩
    exact (hrow (F.boundary (G.map c)) e').trans ((F.row (G.map c) e).trans (G.row c d))

/-- The already-lawful compatible old displays are glued without cap histories. -/
theorem joint_section {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ r : Cell F.scheme → ExtOrd, RespectsSemantics F.rows r ∧
      (∀ d, r (F.boundary (I.leftFace.map d)) = p d) ∧
      ∀ d, r (F.boundary (I.rightFace.map d)) = q d := by
  have hl := (PointImageSemantics.respects_iff I.left.scheme I.placeLeft I.imageLeft
    I.left.rows p).mpr hp
  have hr := (PointImageSemantics.respects_iff I.right.scheme I.placeRight I.imageRight
    I.right.rows q).mpr hq
  obtain ⟨u, hu, hul, hur⟩ :=
    (AmalgamatedBoundarySemantics.section_iff s I.leftScheme I.rightScheme I.shared
      I.planLeft I.planRight I.leftRows I.rightRows I.compatible hl hr).mpr ha
  obtain ⟨r, hrr, he⟩ := F.extend_whole u hu
  exact ⟨r, hrr, fun d => (he _).trans (hul d), fun d => (he _).trans (hur d)⟩

include F in
theorem install {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
    (hpb : ∀ d, p d < ofOrd α ∨ p d = ⊤) (hqb : ∀ d, q d < ofOrd α ∨ q d = ⊤)
    (ha : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∃ t : S α (n + 2),
      typeMap I.placeLeft t = some (⟨I.left, p, hpb, hp⟩ : S α (n + 1)) ∧
      typeMap I.placeRight t = some (⟨I.right, q, hqb, hq⟩ : S α (n + 1)) ∧
      t.HasMaximalFullCell := by
  obtain ⟨r, hr, hl, hright⟩ := joint_section I F hp hq ha
  obtain ⟨out, u, hc, hb, hcode, hu, he, hread, htop⟩ :=
    MaximalFullLayer.exists_active F.scheme F.rows (n + 1) (n + 2) F.grade
      (by omega) (height (n := n)) (by omega) F.consistent F.bountiful F.coded hr
  let t : S α (n + 2) :=
    ⟨⟨scheme I F, out, hcode, hc, hb, complete I F⟩,
      fun d => truncExt α (u d), fun _ => truncExt_bound _ _, hu.truncate hα⟩
  have hpL : ¬ (Finset.univ : Finset (Fin (n + 2))) ⊆ Finset.univ.erase s.a :=
    fun h => Finset.notMem_erase s.a Finset.univ (h s.ha)
  have hpR : ¬ (Finset.univ : Finset (Fin (n + 2))) ⊆ Finset.univ.erase s.b :=
    fun h => Finset.notMem_erase s.b Finset.univ (h s.hb)
  refine ⟨t, ?_, ?_, ?_⟩
  · apply typeMap_of_pointImage_face t ⟨I.left, p, hpb, hp⟩ I.placeLeft I.imageLeft
      (face I F I.leftFace hpL out he)
    · exact (boundary_order I F).comp
        (AmalgamatedBoundary.left_order s I.leftScheme I.rightScheme I.shared
          I.planLeft I.planRight)
    · change Plan.restrictPlan F.scheme.plan (Finset.univ.erase s.a) = _
      rw [F.plan, show I.boundary.plan = s.plan from rfl, restrict_left, ← I.planLeft]
    · intro d
      change truncExt α (u (old I F (F.boundary (I.leftFace.map d)))) = p d
      rw [hread, hl]
      exact truncExt_id_of_bound (hpb d)
  · apply typeMap_of_pointImage_face t ⟨I.right, q, hqb, hq⟩ I.placeRight I.imageRight
      (face I F I.rightFace hpR out he)
    · exact (boundary_order I F).comp
        (AmalgamatedBoundary.right_order s I.leftScheme I.rightScheme I.shared
          I.planLeft I.planRight)
    · change Plan.restrictPlan F.scheme.plan (Finset.univ.erase s.b) = _
      rw [F.plan, show I.boundary.plan = s.plan from rfl, restrict_right, ← I.planRight]
    · intro d
      change truncExt α (u (old I F (F.boundary (I.rightFace.map d)))) = q d
      rw [hread, hright]
      exact truncExt_id_of_bound (hqb d)
  · refine ⟨apex I F, ?_, ?_⟩
    · exact congrArg Prod.snd (MaximalFullLayer.apex_index _ _ _ _ _)
    · intro d
      change truncExt α (u d) ≤ truncExt α (u (apex I F))
      rw [htop, truncExt_id_of_bound (Or.inr rfl)]
      exact le_top

end
end VaughtConjecture.Knight.CoatomSeedInstallation

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.SmallCoatomSeeds
section _Consolidated_002

/-! # Constructed seeds for the two small coatom arities

All receipts are derived from the actual compatible legal inputs. No new
catalogue is designed and no output lawfulness or lifting premise is supplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SmallCoatomSeeds
open Transform Value ExtOrd AmalgamationPlan AmalgamatedBoundaryPlan SemSchemeBoundaryInput
open CoatomBoundaryExtension CoatomSeedInstallation
noncomputable section

private def bottomProfile {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (j : ℕ) (occ : Cell D → X) :
    CanonicalFieldLayer.Profile sem j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

section One
variable {s : Step (Finset.univ : Finset (Fin 2))} {m : ℕ} (I : Input s m 1 1)
abbrev oneHeight : 1 ≤ (Finset.univ : Finset (Fin 2)).card := by simp
theorem oneGrade (d : Cell I.boundary) : I.boundary.grade d ≤ 1 := by
  simpa only [max_self] using I.grade_le d

def one : Seed I where
  scheme := CanonicalOneCoatom.scheme I.rows oneHeight
  rows := CanonicalOneCoatom.rows I.rows oneHeight I.proper (oneGrade I)
  plan := rfl
  boundary := OrderEmbedding.ofStrictMono (CanonicalOneCoatom.old I.rows oneHeight)
    (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  exhaustive B hB z hz := by
    have hn : (CanonicalOneCoatom.scheme I.rows oneHeight).cell z ≠ (Finset.univ, 1) :=
      fun he => hB (by
        change ((CanonicalOneCoatom.scheme I.rows oneHeight).cell z).1 ⊆ B at hz
        simpa only [he] using hz)
    obtain ⟨d, hd⟩ := SourceLayerCarrier.old_occurrence I.boundary
      (CanonicalFieldLayer.Profile I.rows 1 (Cell I.boundary) id) 1 (by decide) oneHeight z hn
    exact ⟨d, hd.symm⟩
  row c d := CanonicalFieldLayer.inherited_row I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) c d
  consistent := CanonicalFieldLayer.consistent I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) I.consistent
  coded := CanonicalSeedCoding.fieldLayer I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I) I.coded
  bountiful := by
    apply CanonicalOneCoatom.bountiful I.rows oneHeight I.proper (oneGrade I)
      (CoatomRecursiveInput.oldLifts I) I.left_visible I.right_visible
      (fun h => Finset.notMem_erase s.a Finset.univ (h.symm ▸ s.ha))
      (fun h => Finset.notMem_erase s.b Finset.univ (h.symm ▸ s.hb))
      (by rw [I.card_left]) (by rw [I.card_right]) I.intersection_visible
      (fun _ hC hCA => I.proper_scope_cover hC hCA)
    intro C hC hCA hCc
    exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 1), hCc⟩) hCA
  grade := (CanonicalFieldLayer.data I.rows 1 (Cell I.boundary) id (by decide)
    oneHeight I.proper (oneGrade I)).max_grade
  complete J hJ hj := by
    have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
    by_cases hfull : J.1 = Finset.univ
    · let q := bottomProfile I.rows 1 id
      exact ⟨(CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
        (by decide) oneHeight q).1,
        (CanonicalFieldLayer.controller I.rows 1 (Cell I.boundary) id
          (by decide) oneHeight q).2.trans (Prod.ext hfull.symm hj1.symm)⟩
    · obtain ⟨d, hd⟩ := I.complete_proper hJ hfull
      exact ⟨CanonicalOneCoatom.old I.rows oneHeight d,
        (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩
  extend_whole _ hp := CanonicalOneCoatom.exists_whole I.rows oneHeight I.proper (oneGrade I) hp
end One

section Two
variable {s : Step (Finset.univ : Finset (Fin 3))} {m : ℕ} (I : Input s m 2 2)
abbrev twoHeight : 2 ≤ (Finset.univ : Finset (Fin 3)).card := by simp
theorem twoGrade (d : Cell I.boundary) : I.boundary.grade d ≤ 2 := by
  simpa only [max_self] using I.grade_le d

def two : Seed I where
  scheme := CanonicalPairLocalSections.carrier I.rows twoHeight
  rows := CanonicalPairLocalSections.semantics I.rows twoHeight I.proper
  plan := rfl
  boundary := CanonicalRecursiveInventory.boundary I.rows 2 twoHeight
  index := CanonicalRecursiveInventory.boundary_cell I.rows 2 twoHeight
  exhaustive B hB z hz := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      2 twoHeight z with ⟨d, hd⟩ | ⟨j, _, _, he⟩
    · exact ⟨d, hd⟩
    · exact False.elim (hB (by
        change ((CanonicalPairLocalSections.carrier I.rows twoHeight).cell z).1 ⊆ B at hz
        have he' : (CanonicalPairLocalSections.carrier I.rows twoHeight).cell z =
            (Finset.univ, j) := he
        simpa only [he'] using hz))
  row c d := GradeCutPairRows.old_row I.boundary _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide)
    I.rows (CanonicalPairLocalSections.smallRows I.rows twoHeight I.proper) c d
  consistent := CanonicalPairBoundary.consistent I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide)
    I.consistent
  coded := CanonicalSeedCoding.pair I.rows twoHeight I.proper I.coded
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound I.rows 2 twoHeight (twoGrade I)) (by decide : 0 < 2)
    intro C B j hC hB hj hCB
    apply CanonicalPairLowerLifting.lower_lift I.rows I.proper twoHeight
      (CoatomRecursiveInput.oldLifts I) I.left_visible I.right_visible
      (fun h => Finset.notMem_erase s.a Finset.univ (h.symm ▸ s.ha))
      (fun h => Finset.notMem_erase s.b Finset.univ (h.symm ▸ s.hb))
      (by rw [I.card_left]) (by rw [I.card_right]) I.intersection_visible
      (fun _ hC hCA => I.proper_scope_cover hC hCA) _ hC hB ⟨hCB, le_rfl⟩ hj
    intro C hC hCA i hi hiC _
    exact I.complete_proper (Plan.mem_gradedPlan.mpr ⟨hC, hi, hiC⟩) hCA
  grade := CanonicalRecursiveCoverage.grade_bound I.rows 2 twoHeight (twoGrade I)
  complete := CanonicalRecursiveCoverage.complete_through I.rows 2 twoHeight
    (fun _ hJ hproper => I.complete_proper hJ hproper)
  extend_whole _ hp := CanonicalPairBoundary.exists_whole I.rows 1 2 (by decide)
    (CanonicalPairLocalSections.one_le twoHeight) (by decide) twoHeight I.proper (by decide) hp
end Two

end
end VaughtConjecture.Knight.SmallCoatomSeeds

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalCoatomFiniteSupply
section _Consolidated_003

/-! # Constructed maximal coatom amalgamation at every arity

The two small seeds and initialized grade recursion give the actual finite
supplier. The Henkin and spectrum applications remain in `CanonicalCoatomSupply`,
which reexports this producer. No model-existence consumer is imported here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalCoatomSupply
open Transform Value ExtOrd AmalgamationPlan SemSchemeBoundaryInput
noncomputable section

private theorem faceMap_label {α : Ordinal.{0}} {a b : ℕ}
    (p : S α b) (r : S α a) (f : Fin a ↪ Fin b)
    (hv : Finset.univ.image f ∈ p.scheme.scheme.plan)
    (hs : p.scheme.restrictFace f hv = r.scheme) (h : typeMap f p = some r)
    (d : Cell r.scheme.scheme) :
    p.label (SemSchemeBoundaryInput.faceMap p.scheme r.scheme f hv hs d) = r.label d := by
  have he : p.restrictFace f hv = r :=
    Option.some.inj ((typeMap_eq_some f p hv).symm.trans h)
  subst r
  rfl

/-- Compatibility supplies label agreement even at empty common roots. -/
theorem compatible_labels {α : Ordinal.{0}} {n : ℕ} (C : CoatomPair n)
    {pa pb : S α (n + 1)} (h : C.Compatible pa pb) :
    let I := (CoatomBoundaryPresentation.of_compatible C h).input
    ∀ i, pa.label (I.shared.f i) = pb.label (I.shared.g i) := by
  dsimp only
  intro i
  let r := Classical.choose h
  have hl := (Classical.choose_spec h).1
  have hr := (Classical.choose_spec h).2
  exact (faceMap_label pa r C.g₁ _ _ hl i).trans (faceMap_label pb r C.g₂ _ _ hr i).symm

theorem arity_one {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (C : CoatomPair 0)
    {pa pb : S α 1} (h : C.Compatible pa pb) :
    ∃ t : S α 2, C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  obtain ⟨t, hl, hr, hm⟩ := CoatomSeedInstallation.install I (SmallCoatomSeeds.one I)
    hα pa.respects pb.respects pa.label_bound pb.label_bound (compatible_labels C h)
  exact ⟨t, ⟨hl, hr⟩, hm⟩

theorem arity_two {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (C : CoatomPair 1)
    {pa pb : S α 2} (h : C.Compatible pa pb) :
    ∃ t : S α 3, C.IsAmalgam pa pb t ∧ t.HasMaximalFullCell := by
  let I := (CoatomBoundaryPresentation.of_compatible C h).input
  obtain ⟨t, hl, hr, hm⟩ := CoatomSeedInstallation.install I (SmallCoatomSeeds.two I)
    hα pa.respects pb.respects pa.label_bound pb.label_bound (compatible_labels C h)
  exact ⟨t, ⟨hl, hr⟩, hm⟩

/-- The finite supplier, with no completion or lifting assumptions on an output. -/
theorem supply {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    MaximalCoatomAmalgamationSupply α := by
  intro n C pa pb h
  rcases n with _ | _ | n
  · exact arity_one hα C h
  · exact arity_two hα C h
  · exact CoatomRecursiveOrdered.exists_amalgam hα C h

end
end VaughtConjecture.Knight.CanonicalCoatomSupply

end

end _Consolidated_003
