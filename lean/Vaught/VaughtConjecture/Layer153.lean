/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer144

/-!
# `VaughtConjecture.Layer153`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.OrdinaryScopeOperator
section _Consolidated_001

/-! # A constructed ordinary scope operator at every positive height

The output record below is populated by `build`, from the actual two legal
input facets. It is not a new induction hypothesis asserting future completion.
The grade-one, grade-two and recursive cases use their checked, unchanged rows.
The mute completion is separate, so no active maximal apex is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeOperator
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
open WholeDonorOrdinarySections WholeDonorOrdinaryLift WholeDonorSmallScopes
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- Receipts for the actual rows and specified renderer returned by `build`. -/
structure Core (sem : Semantics D) (k : ℕ) where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = D.plan
  original : Cell D ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = D.cell d
  coverage : ∀ d, (∃ c, original c = d) ∨ carrier.scope d = A
  row : ∀ (c : Cell D) (d : D.below (D.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = sem.E c d
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  bountiful : rows.IsBountiful
  grade : ∀ d, carrier.grade d ≤ k
  complete : ∀ J ∈ Plan.gradedPlan carrier.plan, J.2 ≤ k → ∃ d, carrier.cell d = J
  short : ∀ c, carrier.scope c = A → ∀ d,
    SharpWitnessComposition.Short (carrier.grade c) (rows.E c d)
  render : ∀ {p : Cell D → ExtOrd}, RespectsSemantics sem p → (∀ d, p d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, (∀ z ∈ G, SelfVis k z) → SelfVis k θ → ∀ d, render hp ht G θ (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, (∀ z ∈ G, SelfVis k z) → SelfVis k θ → RespectsSemantics rows (render hp ht G θ)
  bound : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G θ}, SelfVis k θ → (∀ d, p d ≤ θ) → ∀ d, render hp ht G θ d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {G : Finset ExtOrd} {θ : ExtOrd} {K : ℕ}, k ≤ K → θ ∈ G → ∀ d,
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (render hp ht G θ d)
  agreement : ∀ {p q} (hp : RespectsSemantics sem p) (htp : ∀ d, p d ≠ ⊤)
    (hq : RespectsSemantics sem q) (htq : ∀ d, q d ≠ ⊤) {G θ γ},
    (∀ z ∈ G, SelfVis k z) → SelfVis k θ → γ ∈ G → γ ≤ θ → Agree p q γ →
    Agree (render hp htp G θ) (render hq htq G θ) γ

variable {B C : Finset ι} {R : Finset (Finset ι)} {m nL nR : ℕ}
variable (I : WholeDonorBoundary.Input A B C R m nL nR) (hBA : B ≠ A) (hCA : C ≠ A)
variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

def one (hA : 1 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 1)
    (hB : 1 ≤ B.card) (hC : 1 ≤ C.card) : Core I.rows 1 where
  carrier := oneCarrier I hA
  rows := oneRows I hBA hCA hA hg
  plan := rfl
  original := OrderEmbedding.ofStrictMono (oneOld I hA) (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  coverage d := by
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration I.boundary
      (CanonicalFieldLayer.Profile I.rows 1 (Cell I.boundary) id) 1 (by decide) hA).surjective d
    cases x with
    | inl c => exact Or.inl ⟨c, rfl⟩
    | inr q => exact Or.inr (congrArg Prod.fst (SourceLayerCarrier.cell_toCell _ _ _ _ _ _))
  row := one_row I hBA hCA hA hg
  consistent := one_consistent I hBA hCA hA hg
  coded := one_coded I hBA hCA hA hg
  bountiful := one_bountiful I hBA hCA hA hg hB hC hcover
  grade := one_grade I hBA hCA hA hg
  complete := one_complete_through I hA hcover
  short := one_short I hBA hCA hA hg
  render := oneSection I hBA hCA hA hg
  readback := one_readback I hBA hCA hA hg
  lawful := one_lawful I hBA hCA hA hg
  bound := one_bound I hBA hCA hA hg
  support := fun hp ht => CanonicalFieldLayer.section_supported I.rows 1 (Cell I.boundary) id
    (by decide) hA (proper_boundary I hBA hCA) hg hp ht
  agreement := fun hp ht hq htq => one_agreement I hBA hCA hA hg hp ht hq htq

def two (hA : 3 ≤ A.card) (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ 2)
    (hB : 2 ≤ B.card) (hC : 2 ≤ C.card) : Core I.rows 2 where
  carrier := twoCarrier I (by omega)
  rows := twoRows I hBA hCA (by omega)
  plan := rfl
  original := CanonicalRecursiveInventory.boundary I.rows 2 (by omega)
  index := CanonicalRecursiveInventory.boundary_cell I.rows 2 (by omega)
  coverage d := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      2 (by omega) d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := two_row I hBA hCA (by omega)
  consistent := two_consistent I hBA hCA (by omega)
  coded := two_coded I hBA hCA (by omega)
  bountiful := two_bountiful I hBA hCA (by omega) hg hB hC hcover
  grade := two_grade I (by omega) hg
  complete := two_complete_through I (by omega) hcover
  short := two_short I hBA hCA (by omega) hA
  render := twoSection I hBA hCA (by omega)
  readback := fun {p} hp ht {G θ} _ _ =>
    two_readback I hBA hCA (by omega) (p := p) hp ht (G := G) (θ := θ)
  lawful := two_lawful I hBA hCA (by omega)
  bound := two_bound I hBA hCA (by omega)
  support := fun hp ht => CanonicalPairLocalSections.section_supported I.rows (by omega)
    (proper_boundary I hBA hCA) (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => two_agreement I hBA hCA (by omega) hp ht hq htq

def higher (n : ℕ) (hA : n + 3 ≤ A.card)
    (hg : ∀ d : Cell I.boundary, I.boundary.grade d ≤ n + 3)
    (hB : n + 3 ≤ B.card) (hC : n + 3 ≤ C.card) : Core I.rows (n + 3) where
  carrier := WholeDonorOrdinarySections.carrier I n hA
  rows := WholeDonorOrdinarySections.rows I hBA hCA n hA
  plan := CanonicalRecursiveBoundaryTransport.plan_eq I.rows (n + 3) hA
  original := WholeDonorOrdinarySections.original I n hA
  index := CanonicalRecursiveInventory.boundary_cell I.rows (n + 3) hA
  coverage d := by
    rcases RecursiveSourceCarrier.classify I.boundary (CanonicalRecursiveInventory.Profile I.rows)
      (n + 3) hA d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := original_row I hBA hCA n hA
  consistent := WholeDonorOrdinarySections.consistent I hBA hCA n hA
  coded := WholeDonorOrdinaryLift.coded I hBA hCA n hA
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg) (by omega : 0 < n + 3)
    intro S T j hS hT hj hST
    rw [CanonicalRecursiveBoundaryTransport.plan_eq] at hS hT
    exact WholeDonorOrdinaryLift.lift I hBA hCA n hA hcover hB hC
      (CI := (S, j)) (BJ := (T, j)) hS hT ⟨hST, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg
  complete := complete_through I n hA hcover
  short := new_short I hBA hCA n hA
  render := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).sectionOf hA (hp.toBelow (A, A.card)) ht
  readback := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_boundary hA (hp.toBelow (A, A.card)) ht
  lawful := by
    intro p hp ht G θ hG hθ
    have hs := (CanonicalRecursiveSemantics.state I.rows
      (proper_boundary I hBA hCA) n hA).section_lawful
        hA (hp.toBelow (A, A.card)) ht hG hθ
    apply hs.toRespects
    intro d
    exact ⟨(WholeDonorOrdinarySections.carrier I n hA).isPlan.subset_of_mem
      ((WholeDonorOrdinarySections.carrier I n hA).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound I.rows (n + 3) hA hg d).trans hA⟩
  bound := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_bound hA (hp.toBelow (A, A.card)) ht
  support := fun hp ht => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_supported hA (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => (CanonicalRecursiveSemantics.state I.rows
    (proper_boundary I hBA hCA) n hA).section_agreement hA (hp.toBelow (A, A.card)) ht
      (hq.toBelow (A, A.card)) htq

/-- One local operation through the penultimate grade, including heights one
and two. All semantic and selected-section fields above are constructed. -/
def build (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) : Core I.rows k := by
  have hg := boundary_grade I hBA hCA hcard.le
  rcases k with _ | _ | _ | n
  · omega
  · exact one I (hBA := hBA) (hCA := hCA) (hcover := hcover) (by omega) hg hB hC
  · exact two I (hBA := hBA) (hCA := hCA) (hcover := hcover) (by omega) hg hB hC
  · exact higher I (hBA := hBA) (hCA := hCA) (hcover := hcover) n (by omega) hg hB hC

namespace Core
variable {sem : Semantics D} {k : ℕ} (S : Core sem k)
variable (hk : 0 < k) (hcard : A.card = k + 1)

/-- Close this scope with its actual zero highest row. The selected renderer
is extended by bottom; no original or earlier auxiliary value is recoded. -/
def finish (S : Core sem k) (hk : 0 < k) (hcard : A.card = k + 1) : Core sem (k + 1) where
  carrier := OrdinaryScopeMute.carrier S.carrier k (k + 1) (by omega) hcard.ge
  rows := OrdinaryScopeMute.rows S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge
  plan := S.plan
  original := S.original.trans (OrderEmbedding.ofStrictMono
    (OrdinaryScopeMute.old S.carrier k (k + 1) (by omega) hcard.ge)
    (SourceLayerCarrier.old_order _ _ _ _ _))
  index d := (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge
    (S.original d)).trans (S.index d)
  coverage d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge d with
      ⟨c, rfl⟩ | rfl
    · rcases S.coverage c with ⟨a, rfl⟩ | ha
      · exact Or.inl ⟨a, rfl⟩
      · exact Or.inr ((congrArg Prod.fst
          (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).trans ha)
    · exact Or.inr (congrArg Prod.fst
        (MaximalFullLayer.apex_index S.carrier k (k + 1) (by omega) hcard.ge))
  row c d := (OrdinaryScopeMute.inherited_row S.carrier S.rows k (k + 1) S.grade
    (by omega) hcard.ge (S.original c)
      ⟨S.original d.1, by rw [S.index, S.index]; exact d.2⟩).trans (S.row c d)
  consistent := OrdinaryScopeMute.consistent _ _ _ _ _ _ _ S.consistent
  coded := OrdinaryScopeMute.coded _ _ _ _ _ _ _ S.coded
  bountiful := OrdinaryScopeMute.bountiful _ _ _ _ _ _ _ hk S.bountiful
  grade d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge d with
      ⟨c, rfl⟩ | rfl
    · exact (congrArg Prod.snd
        (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).le.trans
          ((S.grade c).trans (Nat.le_succ k))
    · exact (congrArg Prod.snd
        (MaximalFullLayer.apex_index S.carrier k (k + 1) (by omega) hcard.ge)).le
  complete J hJ _ := OrdinaryScopeMute.complete_last S.carrier k (k + 1) (by omega)
    hcard.ge hcard rfl S.complete J hJ
  short c hc d := by
    rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (by omega) hcard.ge c with
      ⟨c, rfl⟩ | rfl
    · apply OrdinaryScopeMute.inherited_short S.carrier S.rows k (k + 1) S.grade
        (by omega) hcard.ge c
      apply S.short c
      exact (congrArg Prod.fst
        (MaximalFullLayer.old_index S.carrier k (k + 1) (by omega) hcard.ge c)).symm.trans hc
    · have h := OrdinaryScopeMute.apex_short S.carrier S.rows k (k + 1) S.grade
        (by omega) hcard.ge d
      exact (congrArg (fun j => SharpWitnessComposition.Short j _)
        (congrArg Prod.snd (MaximalFullLayer.apex_index S.carrier k (k + 1)
          (by omega) hcard.ge))).mpr h
  render := fun hp ht G θ => OrdinaryScopeMute.render S.carrier k (k + 1)
    (by omega) hcard.ge (S.render hp ht G θ)
  readback := by
    intro p hp ht G θ hG hθ d
    exact (OrdinaryScopeMute.render_old S.carrier k (k + 1) (by omega) hcard.ge _ _).trans
      (S.readback hp ht (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)) d)
  lawful := by
    intro p hp ht G θ hG hθ
    exact OrdinaryScopeMute.render_lawful S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge
      (S.lawful hp ht (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)))
  bound := by
    intro p hp ht G θ hθ hb
    exact OrdinaryScopeMute.render_bound S.carrier k (k + 1)
      (by omega) hcard.ge (S.bound hp ht (selfVis_mono hθ (Nat.le_succ k)) hb)
  support := by
    intro p hp ht G θ K hK hθ
    exact OrdinaryScopeMute.render_supported S.carrier k (k + 1)
      (by omega) hcard.ge (S.support hp ht ((Nat.le_succ k).trans hK) hθ)
  agreement := by
    intro p q hp ht hq htq G θ γ hG hθ hγ hγθ hag
    exact OrdinaryScopeMute.render_agreement S.carrier k (k + 1) (by omega) hcard.ge
      (S.agreement hp ht hq htq (fun z hz => selfVis_mono (hG z hz) (Nat.le_succ k))
        (selfVis_mono hθ (Nat.le_succ k)) hγ hγθ hag)

theorem finish_complete : (S.finish hk hcard).carrier.IsComplete :=
  OrdinaryScopeMute.complete_last S.carrier k (k + 1) (by omega) hcard.ge hcard rfl S.complete

theorem finish_apex_inactive {p : Cell (S.finish hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (S.finish hk hcard).rows p) :
    p (OrdinaryScopeMute.apex S.carrier k (k + 1) (by omega) hcard.ge) = ⊥ :=
  OrdinaryScopeMute.apex_inactive S.carrier S.rows k (k + 1) S.grade (by omega) hcard.ge hp

/-- The only newly possible highest-grade occurrence is the mute apex.
This is the local inactivity receipt for completed proper scopes. -/
theorem finish_highest_inactive {p : Cell (S.finish hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (S.finish hk hcard).rows p)
    (d : Cell (S.finish hk hcard).carrier) (hd : (S.finish hk hcard).carrier.grade d = k + 1) :
    p d = ⊥ := by
  rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge d with
    ⟨c, rfl⟩ | rfl
  · have he := congrArg Prod.snd
      (MaximalFullLayer.old_index S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c)
    have hg : S.carrier.grade c = k + 1 := he.symm.trans hd
    have hc := S.grade c
    omega
  · exact S.finish_apex_inactive hk hcard hp

/-- Every literal proper face keeps its entire actual lower domains and rows,
not only the labels selected by the renderer. -/
def face {E : CellScheme B} {old : Semantics E} (F : ExactSemanticFace old sem)
    (hB : ¬ A ⊆ B) : ExactSemanticFace old S.rows where
  map := F.map.trans S.original.toEmbedding
  index c := (S.index (F.map c)).trans (F.index c)
  exhaustive z hz := by
    rcases S.coverage z with ⟨d, rfl⟩ | he
    · have hd : D.scope d ⊆ B := by
        change (D.cell d).1 ⊆ B
        change (S.carrier.cell (S.original d)).1 ⊆ B at hz
        simpa only [S.index] using hz
      obtain ⟨c, rfl⟩ := F.exhaustive d hd
      exact ⟨c, rfl⟩
    · exact (hB (he ▸ hz)).elim
  row c d := (S.row (F.map c) (F.belowMap c d)).trans (F.row c d)

theorem face_order {E : CellScheme B} {old : Semantics E} (F : ExactSemanticFace old sem)
    (hB : ¬ A ⊆ B) (hF : StrictMono F.map) : StrictMono (S.face F hB).map :=
  S.original.strictMono.comp hF

/-- Flatten support to the fields before either of this scope's facets was
constructed. Earlier controllers never become new original fields. -/
theorem supported_original {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd} {K : ℕ} {X : Type*}
    {v : X → ExtOrd} (hK : k ≤ K) (hG : ∀ z ∈ G, SelfVis K z) (hθ : θ ∈ G)
    (hsp : ∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) v (p d))
    (d : Cell S.carrier) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) v (S.render hp ht G θ d) :=
  (S.support hp ht hK hθ d).substitute hG hsp

theorem render_proper {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hθ : SelfVis k θ) (hb : ∀ d, p d ≤ θ) (htop : θ ≠ ⊤) (d : Cell S.carrier) :
    S.render hp ht G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top htop (S.bound hp ht hθ hb d)

end Core

/-- A complete local scope with literal old rows, full bountifulness and a
fixed-grid selected operator. This does not relocate it into a larger scheme. -/
def completed (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) : Core I.rows (k + 1) :=
  (build I (hBA := hBA) (hCA := hCA) (hcover := hcover) k hk hcard hB hC).finish hk hcard

theorem completed_complete (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)
    (hB : k ≤ B.card) (hC : k ≤ C.card) :
    (completed I (hBA := hBA) (hCA := hCA) (hcover := hcover)
      k hk hcard hB hC).carrier.IsComplete :=
  (build I (hBA := hBA) (hCA := hCA) (hcover := hcover)
    k hk hcard hB hC).finish_complete hk hcard

end
end VaughtConjecture.Knight.OrdinaryScopeOperator

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OrderedScopeRelocation
section _Consolidated_002

/-! # Ordered relocation of a completed scope into its ambient inventory

The overlap is the actual restriction of the ambient inventory. The ordered
union identifies precisely those occurrences, not cells with equal indices.
Scope separation proves that no new cell enters any earlier owner's lower
domain. This operation does not impose a grade bound on the ambient scheme.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)

abbrev shared := ScopeBoundary.scheme D B hB
abbrev leftMap := (ScopeBoundary.toCell D B hB).toEmbedding
abbrev rightMap := S.original.toEmbedding
abbrev Occ := ProfileFaceUnion.Carrier (X := Cell D) (rightMap sem hB S)

def enumeration : Occ sem hB S ≃ Fin (Fintype.card (Occ sem hB S)) :=
  ProfileBoundaryOrder.enumeration (leftMap hB) (rightMap sem hB S)
    (ScopeBoundary.toCell D B hB).strictMono S.original.strictMono

def index : Occ sem hB S → Finset ι × ℕ :=
  ProfileFaceUnion.paste (rightMap sem hB S) D.cell S.carrier.cell

theorem index_left (d : Cell D) :
    index sem hB S (ProfileFaceUnion.left (rightMap sem hB S) d) = D.cell d := rfl

theorem index_right (d : Cell S.carrier) :
    index sem hB S (ProfileFaceUnion.right (leftMap hB) (rightMap sem hB S) d) =
      S.carrier.cell d :=
  ProfileFaceUnion.paste_right _ _ (fun c => (S.index c).symm) d

theorem index_mem (z : Occ sem hB S) : index sem hB S z ∈ Plan.gradedPlan D.plan := by
  rcases ProfileFaceUnion.covered (leftMap hB) (rightMap sem hB S) z with
    ⟨d, rfl⟩ | ⟨d, rfl⟩
  · exact D.cell_mem d
  · rw [index_right]
    obtain ⟨hp, hg, hc⟩ := Plan.mem_gradedPlan.mp (S.carrier.cell_mem d)
    rw [S.plan] at hp
    exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hp).1, hg, hc⟩

def carrier : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := Fintype.card (Occ sem hB S)
  cell c := index sem hB S ((enumeration sem hB S).symm c)
  cell_mem _ := index_mem sem hB S _

def old (d : Cell D) : Cell (carrier sem hB S) :=
  enumeration sem hB S (ProfileFaceUnion.left (rightMap sem hB S) d)

def localCell (d : Cell S.carrier) : Cell (carrier sem hB S) :=
  enumeration sem hB S (ProfileFaceUnion.right (leftMap hB) (rightMap sem hB S) d)

theorem old_index (d : Cell D) : (carrier sem hB S).cell (old sem hB S d) = D.cell d := by
  change index sem hB S ((enumeration sem hB S).symm (enumeration sem hB S _)) = _
  rw [Equiv.symm_apply_apply]
  rfl

theorem local_index (d : Cell S.carrier) :
    (carrier sem hB S).cell (localCell sem hB S d) = S.carrier.cell d := by
  change index sem hB S ((enumeration sem hB S).symm (enumeration sem hB S _)) = _
  rw [Equiv.symm_apply_apply, index_right]

theorem old_order : StrictMono (old sem hB S) :=
  ProfileBoundaryOrder.enumeration_left _ _ _ _

theorem local_order : StrictMono (localCell sem hB S) :=
  ProfileBoundaryOrder.enumeration_right _ _ _ _

theorem shared_cell (c : Cell (shared hB)) :
    localCell sem hB S (S.original c) = old sem hB S (ScopeBoundary.toCell D B hB c) :=
  congrArg (enumeration sem hB S) (ProfileFaceUnion.right_shared _ _ c)

theorem covered (z : Cell (carrier sem hB S)) :
    (∃ d, old sem hB S d = z) ∨ ∃ e, localCell sem hB S e = z := by
  rcases ProfileFaceUnion.covered (leftMap hB) (rightMap sem hB S)
    ((enumeration sem hB S).symm z) with ⟨d, hd⟩ | ⟨e, he⟩
  · exact Or.inl ⟨d, (congrArg (enumeration sem hB S) hd).trans
      ((enumeration sem hB S).apply_symm_apply z)⟩
  · exact Or.inr ⟨e, (congrArg (enumeration sem hB S) he).trans
      ((enumeration sem hB S).apply_symm_apply z)⟩

theorem classify (z : Cell (carrier sem hB S)) :
    (∃ d, old sem hB S d = z) ∨ (carrier sem hB S).scope z = B := by
  rcases covered sem hB S z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · exact Or.inl ⟨d, rfl⟩
  · rcases S.coverage e with ⟨c, rfl⟩ | hc
    · exact Or.inl ⟨ScopeBoundary.toCell D B hB c, (shared_cell sem hB S c).symm⟩
    · exact Or.inr ((congrArg Prod.fst (local_index sem hB S e)).trans hc)

theorem local_exhaustive (z : Cell (carrier sem hB S))
    (hz : (carrier sem hB S).scope z ⊆ B) : ∃ e, localCell sem hB S e = z := by
  rcases covered sem hB S z with ⟨d, rfl⟩ | ⟨e, rfl⟩
  · change ((carrier sem hB S).cell (old sem hB S d)).1 ⊆ B at hz
    rw [old_index] at hz
    obtain ⟨c, rfl⟩ := ScopeBoundary.exhaustive D B hB hz
    exact ⟨S.original c, shared_cell sem hB S c⟩
  · exact ⟨e, rfl⟩

/-- Separation concerns scope containment, not a global bound on old grades. -/
def Separated : Prop := ∀ d : Cell D, ¬ B ⊆ D.scope d

variable (hsep : Separated (D := D) (B := B))

include hsep in
theorem old_exhaustive (c : Cell D) (z : Cell (carrier sem hB S))
    (hz : (carrier sem hB S).scope z ⊆ D.scope c) : ∃ d, old sem hB S d = z := by
  rcases classify sem hB S z with h | h
  · exact h
  · exact False.elim (hsep c (h ▸ hz))

def oldBelow (c : Cell D) :
    D.below (D.cell c) ≃ (carrier sem hB S).below ((carrier sem hB S).cell (old sem hB S c)) :=
  Equiv.ofBijective (fun d => ⟨old sem hB S d.1, by
    rw [old_index, old_index]; exact d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order sem hB S).injective (congrArg Subtype.val h)), by
      intro z
      have hz := z.2.1
      simp only [old_index] at hz
      obtain ⟨d, hd⟩ := old_exhaustive sem hB S hsep c z.1 hz
      refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      have h := z.2
      simpa only [← hd, old_index] using h⟩

def localBelow (c : Cell S.carrier) :
    S.carrier.below (S.carrier.cell c) ≃
      (carrier sem hB S).below ((carrier sem hB S).cell (localCell sem hB S c)) :=
  Equiv.ofBijective (fun d => ⟨localCell sem hB S d.1, by
    rw [local_index, local_index]; exact d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((local_order sem hB S).injective (congrArg Subtype.val h)), by
      intro z
      have hz := z.2.1
      simp only [local_index] at hz
      obtain ⟨d, hd⟩ := local_exhaustive sem hB S z.1
        (hz.trans (S.carrier.isPlan.subset_of_mem (S.carrier.scope_mem_plan c)))
      refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      have h := z.2
      simpa only [← hd, local_index] using h⟩

open AmalgamatedBoundaryRows (total total_below pushRow pushRow_at pushRow_outside)

local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

theorem total_shared (c d : Cell (shared hB)) :
    total sem (ScopeBoundary.toCell D B hB c) (ScopeBoundary.toCell D B hB d) =
      total S.rows (S.original c) (S.original d) := by
  classical
  by_cases hd : GradedLe ((shared hB).cell d) ((shared hB).cell c)
  · exact (total_below sem (ScopeBoundary.toCell D B hB c)
      ⟨ScopeBoundary.toCell D B hB d, hd⟩).trans
      ((S.row c ⟨d, hd⟩).symm.trans (total_below S.rows (S.original c)
        ⟨S.original d, by rw [S.index, S.index]; exact hd⟩).symm)
  · exact (AmalgamatedBoundaryRows.total_outside sem
      (ScopeBoundary.toCell D B hB c) (ScopeBoundary.toCell D B hB d) hd).trans
      (AmalgamatedBoundaryRows.total_outside S.rows (S.original c) (S.original d)
        (by simpa only [S.index] using hd)).symm

include hsep in
theorem pushRow_shared (c : Cell (shared hB)) :
    pushRow l sem (ScopeBoundary.toCell D B hB c) = pushRow r S.rows (S.original c) := by
  funext z
  by_cases hz : GradedLe ((K).cell z) (D.cell (ScopeBoundary.toCell D B hB c))
  · have hzl : GradedLe ((K).cell z) ((K).cell (l (ScopeBoundary.toCell D B hB c))) := by
      rw [old_index]; exact hz
    obtain ⟨d, hd⟩ := (oldBelow sem hB S hsep (ScopeBoundary.toCell D B hB c)).surjective
      ⟨z, hzl⟩
    have he : l d.1 = z := congrArg Subtype.val hd
    obtain ⟨e, he'⟩ := ScopeBoundary.exhaustive D B hB
      (d.2.1.trans (ScopeBoundary.scope_bound D B hB c))
    rw [← he, ← he', pushRow_at l (old_order sem hB S).injective,
      ← shared_cell, pushRow_at r (local_order sem hB S).injective]
    exact total_shared sem hB S c e
  · rw [pushRow_outside l (old_order sem hB S).injective (old_index sem hB S) sem _ _ hz,
      pushRow_outside r (local_order sem hB S).injective (local_index sem hB S) S.rows]
    simpa only [S.index, ScopeBoundary.cell_eq] using hz

def table (c : Cell K) : Cell K → ExtOrd :=
  ProfileFaceUnion.paste (rightMap sem hB S) (pushRow l sem) (pushRow r S.rows)
    ((enumeration sem hB S).symm c)

theorem table_old (c d : Cell D) : table sem hB S (l c) (l d) = total sem c d := by
  change ProfileFaceUnion.paste _ (pushRow l sem) (pushRow r S.rows) ((enumeration sem hB S).symm
    (enumeration sem hB S (ProfileFaceUnion.left _ c))) (l d) = _
  rw [Equiv.symm_apply_apply]
  exact pushRow_at l (old_order sem hB S).injective sem c d

include hsep in
theorem table_local (c d : Cell S.carrier) :
    table sem hB S (r c) (r d) = total S.rows c d := by
  change ProfileFaceUnion.paste _ (pushRow l sem) (pushRow r S.rows) ((enumeration sem hB S).symm
    (enumeration sem hB S (ProfileFaceUnion.right (leftMap hB) _ c))) (r d) = _
  rw [Equiv.symm_apply_apply, ProfileFaceUnion.paste_right _ _
    (pushRow_shared sem hB S hsep)]
  exact pushRow_at r (local_order sem hB S).injective S.rows c d

include hsep in
theorem table_orderly (c : Cell K) (d : (K).below ((K).cell c)) :
    table sem hB S c d.1 = extVisibilityReplace (table sem hB S c d.1)
      ((K).grade d.1) ((K).grade d.1) := by
  rcases covered sem hB S c with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
    change table sem hB S (l c) (l e.1) =
      extVisibilityReplace (table sem hB S (l c) (l e.1)) ((K).cell (l e.1)).2 ((K).cell (l e.1)).2
    rw [table_old, total_below, old_index]
    exact sem.orderly c e
  · obtain ⟨e, rfl⟩ := (localBelow sem hB S c).surjective d
    change table sem hB S (r c) (r e.1) =
      extVisibilityReplace (table sem hB S (r c) (r e.1)) ((K).cell (r e.1)).2 ((K).cell (r e.1)).2
    rw [table_local sem hB S hsep, total_below, local_index]
    exact S.rows.orderly c e

def rows : Semantics K where
  E c d := table sem hB S c d.1
  orderly := table_orderly sem hB S hsep

theorem row_old (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem hB S hsep).E (l c) (oldBelow sem hB S hsep c d) = sem.E c d :=
  (table_old sem hB S c d.1).trans (total_below sem c d)

theorem row_local (c : Cell S.carrier) (d : S.carrier.below (S.carrier.cell c)) :
    (rows sem hB S hsep).E (r c) (localBelow sem hB S c d) = S.rows.E c d :=
  (table_local sem hB S hsep c d.1).trans (total_below S.rows c d)

/-- The completed scope is an exact semantic face of the installed carrier. -/
def localFace : ExactSemanticFace S.rows (rows sem hB S hsep) where
  map := ⟨r, (local_order sem hB S).injective⟩
  index := local_index sem hB S
  exhaustive := local_exhaustive sem hB S
  row := row_local sem hB S hsep

theorem consistent (hc : sem.IsConsistent) : (rows sem hB S hsep).IsConsistent := by
  intro z
  rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · have h := respects_iff_of_equiv (sem' := sem) (sem := rows sem hB S hsep)
      (oldBelow sem hB S hsep c) (fun d => (congrArg Prod.snd (old_index sem hB S d.1)).symm)
      (fun d e => ?_) (fun c d hd => ?_) (sem.E c)
    · have he : sem.E c ∘ (oldBelow sem hB S hsep c).symm =
          (rows sem hB S hsep).E (l c) := by
        funext d
        obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
        simp only [Function.comp_apply, Equiv.symm_apply_apply]
        exact (row_old sem hB S hsep c e).symm
      rw [he] at h
      exact h.mp (hc c)
    · change D.scope d.1 ⊆ D.scope e.1 ↔ ((K).cell (l d.1)).1 ⊆ ((K).cell (l e.1)).1
      rw [old_index, old_index]; rfl
    · exact (row_old sem hB S hsep c.1 d).symm
  · exact (localFace sem hB S hsep).consistent_at S.consistent c

theorem coded (hc : sem.IsCoded) : (rows sem hB S hsep).IsCoded := by
  intro z d
  rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
    change IsCodedLabel ((K).cell (l c)).2 ((rows sem hB S hsep).E (l c) _)
    rw [row_old, old_index]
    exact hc c e
  · exact (localFace sem hB S hsep).coded_at S.coded c d

end
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OrderedScopeSections
section _Consolidated_003

/-! # Selected sections through ordered ambient relocation

The local renderer is applied to the actual restriction of the preceding
section. The grid and ceiling are unchanged. Support is flattened to the
original field vector rather than treating earlier auxiliaries as new fields.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)
variable (hsep : Separated (D := D) (B := B))

local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

def boundaryFace : ExactSemanticFace (ScopeBoundary.rows D B hB sem) sem where
  map := (ScopeBoundary.toCell D B hB).toEmbedding
  index _ := rfl
  exhaustive _ := ScopeBoundary.exhaustive D B hB
  row _ _ := rfl

/-- Compatible whole sections glue on the actual occurrences. -/
theorem lawful_of_restrictions {v : Cell K → ExtOrd}
    (hp : RespectsSemantics sem (v ∘ l))
    (hq : RespectsSemantics S.rows (v ∘ r)) :
    RespectsSemantics (rows sem hB S hsep) v where
  orderly z := by
    rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · simpa only [Function.comp_apply, CellScheme.grade, old_index] using hp.orderly c
    · simpa only [Function.comp_apply, CellScheme.grade, local_index] using hq.orderly c
  locality z := by
    rcases covered sem hB S z with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · exact TransformsTo.of_equiv (oldBelow sem hB S hsep c)
        (fun d => congrArg Prod.snd (old_index sem hB S d.1))
        (row_old sem hB S hsep c) (fun _ => rfl) (hp.locality c)
    · exact (localFace sem hB S hsep).locality_of_restrict hq c
  availability z c hs hg := by
    rcases covered sem hB S c with ⟨c, rfl⟩ | ⟨c, rfl⟩
    · have hz : (K).scope z ⊆ D.scope c := by
        simpa only [CellScheme.scope, old_index] using hs
      obtain ⟨d, rfl⟩ := old_exhaustive sem hB S hsep c z hz
      have hdc : D.scope d ⊆ D.scope c := by
        simpa only [CellScheme.scope, old_index] using hs
      have hdg : D.grade d = D.grade c := by
        simpa only [CellScheme.grade, old_index] using hg
      obtain ⟨e, he, hv⟩ := hp.availability d c hdc hdg
      exact ⟨l e, (old_index sem hB S e).trans
        (he.trans (old_index sem hB S c).symm), hv⟩
    · exact (localFace sem hB S hsep).availability_at hq z c hs hg

def paste (p : Cell D → ExtOrd) (q : Cell S.carrier → ExtOrd) : Cell K → ExtOrd :=
  fun z => ProfileFaceUnion.paste (rightMap sem hB S) p q ((enumeration sem hB S).symm z)

theorem paste_old (p : Cell D → ExtOrd) (q : Cell S.carrier → ExtOrd) (d : Cell D) :
    paste sem hB S p q (l d) = p d := by
  unfold paste old
  rw [Equiv.symm_apply_apply]
  rfl

theorem paste_local {p : Cell D → ExtOrd} {q : Cell S.carrier → ExtOrd}
    (he : ∀ c, p (ScopeBoundary.toCell D B hB c) = q (S.original c)) (d : Cell S.carrier) :
    paste sem hB S p q (r d) = q d := by
  unfold paste localCell
  rw [Equiv.symm_apply_apply]
  exact ProfileFaceUnion.paste_right _ _ he d

theorem paste_lawful {p : Cell D → ExtOrd} {q : Cell S.carrier → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics S.rows q)
    (he : ∀ c, p (ScopeBoundary.toCell D B hB c) = q (S.original c)) :
    RespectsSemantics (rows sem hB S hsep) (paste sem hB S p q) := by
  apply lawful_of_restrictions sem hB S hsep
  · simpa only [Function.comp_def, paste_old] using hp
  · simpa only [Function.comp_def, paste_local sem hB S he] using hq

def render {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (G : Finset ExtOrd) (θ : ExtOrd) : Cell K → ExtOrd :=
  paste sem hB S p (S.render ((boundaryFace sem hB).restrict hp)
    (fun c => ht (ScopeBoundary.toCell D B hB c)) G θ)

variable {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
variable {G : Finset ExtOrd} {θ : ExtOrd}

theorem render_old (d : Cell D) : render sem hB S hp ht G θ (l d) = p d :=
  paste_old sem hB S _ _ d

theorem render_local (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ) (d : Cell S.carrier) :
    render sem hB S hp ht G θ (r d) =
      S.render ((boundaryFace sem hB).restrict hp)
        (fun c => ht (ScopeBoundary.toCell D B hB c)) G θ d :=
  paste_local sem hB S (fun c => (S.readback ((boundaryFace sem hB).restrict hp)
    (fun c => ht (ScopeBoundary.toCell D B hB c)) hG hθ c).symm) d

theorem render_lawful (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ) :
    RespectsSemantics (rows sem hB S hsep) (render sem hB S hp ht G θ) :=
  paste_lawful sem hB S hsep hp (S.lawful _ _ hG hθ)
    (fun c => (S.readback ((boundaryFace sem hB).restrict hp)
      (fun c => ht (ScopeBoundary.toCell D B hB c)) hG hθ c).symm)

theorem render_bound (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    (hb : ∀ d, p d ≤ θ) (d : Cell K) : render sem hB S hp ht G θ d ≤ θ := by
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old]; exact hb c
  · rw [render_local sem hB S hp ht hG hθ]
    exact S.bound _ _ hθ (fun c => hb _) c

theorem render_proper (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    (hb : ∀ d, p d ≤ θ) (htθ : θ ≠ ⊤) (d : Cell K) :
    render sem hB S hp ht G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top htθ (render_bound sem hB S hp ht hG hθ hb d)

theorem render_supported {X : Type*} {v : X → ExtOrd} {L : ℕ} (hk : k ≤ L)
    (hG : ∀ z ∈ G, SelfVis L z) (hθ : SelfVis k θ) (hθG : θ ∈ G)
    (hv : ∀ d, Supported L (G : Set ExtOrd) v (p d)) (d : Cell K) :
    Supported L (G : Set ExtOrd) v (render sem hB S hp ht G θ d) := by
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old]; exact hv c
  · rw [render_local sem hB S hp ht (fun z hz => selfVis_mono (hG z hz) hk) hθ]
    exact (S.support _ _ hk hθG c).substitute hG (fun c => hv _)

theorem render_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d, q d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hθ : SelfVis k θ)
    {γ : ExtOrd} (hγ : γ ∈ G) (hγθ : γ ≤ θ) (he : Agree p q γ) :
    Agree (render sem hB S hp ht G θ) (render sem hB S hq htq G θ) γ := by
  intro d
  rcases covered sem hB S d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · rw [render_old, render_old]; exact he c
  · rw [render_local sem hB S hp ht hG hθ, render_local sem hB S hq htq hG hθ]
    exact S.agreement _ _ _ _ hG hθ hγ hγθ (fun c => he _) c

end
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrderedScopeObligations
section _Consolidated_004

/-! # Lifting and owner classification after scope installation

Previously completed targets keep their complete lower domains. The new scope
uses the local operator's proved bountifulness. No bountifulness of the ambient
partial carrier is assumed. These are the per-step receipts for scope iteration,
not a claim that every scope has already been completed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrderedScopeRelocation
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} (sem : Semantics D) (hB : B ∈ D.plan) {k : ℕ}
variable (S : OrdinaryScopeOperator.Core (ScopeBoundary.rows D B hB sem) k)
variable (hsep : Separated (D := D) (B := B))
local notation "K" => carrier sem hB S
local notation "l" => old sem hB S
local notation "r" => localCell sem hB S

def retainedFace {C : Finset ι} {E : CellScheme C} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hC : ¬ B ⊆ C) :
    ExactSemanticFace semE (rows sem hB S hsep) where
  map := F.map.trans ⟨l, (old_order sem hB S).injective⟩
  index d := (old_index sem hB S _).trans (F.index d)
  exhaustive z hz := by
    rcases classify sem hB S z with ⟨d, rfl⟩ | he
    · have hd : D.scope d ⊆ C := by
        simpa only [CellScheme.scope, old_index] using hz
      obtain ⟨e, rfl⟩ := F.exhaustive d hd
      exact ⟨e, rfl⟩
    · exact False.elim (hC (he ▸ hz))
  row c d := (row_old sem hB S hsep (F.map c) (F.belowMap c d)).trans (F.row c d)

theorem retainedFace_order {C : Finset ι} {E : CellScheme C} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hC : ¬ B ⊆ C) (hF : StrictMono F.map) :
    StrictMono (retainedFace sem hB S hsep F hC).map := (old_order sem hB S).comp hF

/-- All earlier targets not containing this new scope are literally unchanged. -/
def oldLower (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1) : D.below J ≃ (K).below J :=
  Equiv.ofBijective (fun d => ⟨l d.1, by rw [old_index]; exact d.2⟩) ⟨by
    intro d e h
    exact Subtype.ext ((old_order sem hB S).injective (congrArg Subtype.val h)), by
    intro z
    rcases classify sem hB S z.1 with ⟨d, hd⟩ | hd
    · refine ⟨⟨d, ?_⟩, Subtype.ext hd⟩
      simpa only [← hd, old_index] using z.2
    · exact False.elim (hJ (hd ▸ z.2.1))⟩

theorem oldLower_respects (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (rows sem hB S hsep) J (p ∘ (oldLower sem hB S J hJ).symm) :=
  respects_iff_of_equiv (oldLower sem hB S J hJ)
    (fun d => (congrArg Prod.snd (old_index sem hB S d.1)).symm)
    (fun d e => by
      change D.scope d.1 ⊆ D.scope e.1 ↔ ((K).cell (l d.1)).1 ⊆ ((K).cell (l e.1)).1
      rw [old_index, old_index]; rfl)
    (fun c d _ => (row_old sem hB S hsep c.1 d).symm) p

theorem oldLower_pullback (J : Finset ι × ℕ) (hJ : ¬ B ⊆ J.1)
    (q : (K).below J → ExtOrd) :
    RespectsSemanticsBelow (rows sem hB S hsep) J q ↔
      RespectsSemanticsBelow sem J (q ∘ oldLower sem hB S J hJ) := by
  have h := oldLower_respects sem hB S hsep J hJ (q ∘ oldLower sem hB S J hJ)
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm

theorem old_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : ¬ B ⊆ J.1)
    (hb : CappedLift sem h) : CappedLift (rows sem hB S hsep) h := by
  have hI : ¬ B ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eJ := oldLower sem hB S J hJ
  let eI := oldLower sem hB S I hI
  intro p q γ hp hq hγ hc
  apply bountiful_of_equiv (sem' := rows sem hB S hsep) (sem := sem)
    h h eJ.symm eI.symm ?_ ?_ ?_ hb rfl p q γ hp hq hγ hc
  · intro d
    apply eJ.injective
    rw [Equiv.apply_symm_apply]
    apply Subtype.ext
    exact (congrArg Subtype.val (eI.apply_symm_apply d)).symm
  · exact oldLower_pullback sem hB S hsep J hJ
  · exact oldLower_pullback sem hB S hsep I hI

theorem local_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hI : I ∈ Plan.gradedPlan D.plan) (hJ : J ∈ Plan.gradedPlan D.plan) (hJB : J.1 ⊆ B) :
    CappedLift (rows sem hB S hsep) h := by
  by_cases he : I = J
  · subst J; exact lift_refl
  · have memLocal : ∀ T ∈ Plan.gradedPlan D.plan, T.1 ⊆ B →
        T ∈ Plan.gradedPlan S.carrier.plan := by
      intro T hT hTB
      obtain ⟨hp, hg, hc⟩ := Plan.mem_gradedPlan.mp hT
      rw [S.plan]
      exact Plan.mem_gradedPlan.mpr
        ⟨Finset.mem_inter.mpr ⟨hp, Finset.mem_powerset.mpr hTB⟩, hg, hc⟩
    exact (localFace sem hB S hsep).lift hJB (memLocal I hI (h.1.trans hJB))
      (memLocal J hJ hJB) h he S.bountiful

/-- Installation preserves old completeness and adds the newly completed indices. -/
theorem complete_at (J : Finset ι × ℕ)
    (h : (∃ d : Cell D, D.cell d = J) ∨ ∃ d : Cell S.carrier, S.carrier.cell d = J) :
    ∃ d : Cell K, (K).cell d = J := by
  rcases h with ⟨d, hd⟩ | ⟨d, hd⟩
  · exact ⟨l d, (old_index sem hB S d).trans hd⟩
  · exact ⟨r d, (local_index sem hB S d).trans hd⟩

/-- The selected-display decoder needs this alternative, not global shortness. -/
def OwnerClassification {X : Type*} (original : X → Cell D) : Prop :=
  ∀ c : Cell D, (∀ d, SharpWitnessComposition.Short (D.grade c) (sem.E c d)) ∨
    ∀ d : D.below (D.cell c), ∃ x, original x = d.1

theorem ownerClassification {X : Type*} (original : X → Cell D)
    (hc : OwnerClassification sem original) :
    OwnerClassification (rows sem hB S hsep) (l ∘ original) := by
  intro z
  rcases classify sem hB S z with ⟨c, rfl⟩ | hz
  · rcases hc c with hshort | horiginal
    · left
      intro d
      obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
      change SharpWitnessComposition.Short ((K).cell (l c)).2
        ((rows sem hB S hsep).E (l c) _)
      rw [row_old, old_index]
      exact hshort e
    · right
      intro d
      obtain ⟨e, rfl⟩ := (oldBelow sem hB S hsep c).surjective d
      obtain ⟨x, hx⟩ := horiginal e
      exact ⟨x, congrArg l hx⟩
  · obtain ⟨c, rfl⟩ := local_exhaustive sem hB S z (subset_of_eq hz)
    have hc : S.carrier.scope c = B := by
      simpa only [CellScheme.scope, local_index] using hz
    left
    intro d
    obtain ⟨e, rfl⟩ := (localBelow sem hB S c).surjective d
    change SharpWitnessComposition.Short ((K).cell (r c)).2
      ((rows sem hB S hsep).E (r c) _)
    rw [row_local, local_index]
    exact S.short c hc e

/-- The initial inventory is itself the original-field inventory, regardless
of the lengths of any of its rows. -/
theorem ownerClassification_initial : OwnerClassification sem (id : Cell D → Cell D) :=
  fun _ => Or.inr (fun d => ⟨d.1, rfl⟩)

/-- A later incomparable or larger scope remains separated from all installed
owners. This is the separation invariant used by increasing-scope iteration. -/
theorem separated_next {C : Finset ι} (hc : Separated (D := D) (B := C))
    (hCB : ¬ C ⊆ B) : Separated (D := K) (B := C) := by
  intro z hz
  rcases classify sem hB S z with ⟨d, rfl⟩ | hd
  · apply hc d
    simpa only [CellScheme.scope, old_index] using hz
  · exact hCB (hd ▸ hz)

theorem separated_next_of_card {C : Finset ι} (hc : Separated (D := D) (B := C))
    (hcard : B.card ≤ C.card) (hne : C ≠ B) : Separated (D := K) (B := C) :=
  separated_next sem hB S hc (fun h => hne (Finset.eq_of_subset_of_card_le h hcard))

/-- Relocation transports the *universal* mute receipt, not merely the bottom
label of the selected display. Higher ambient owners are not bounded here. -/
theorem completed_highest_inactive (hk : 0 < k) (hcard : B.card = k + 1)
    {p : Cell (carrier sem hB (S.finish hk hcard)) → ExtOrd}
    (hp : RespectsSemantics (rows sem hB (S.finish hk hcard) hsep) p)
    (d : Cell (carrier sem hB (S.finish hk hcard)))
    (hdB : (carrier sem hB (S.finish hk hcard)).scope d ⊆ B)
    (hd : (carrier sem hB (S.finish hk hcard)).grade d = k + 1) : p d = ⊥ := by
  obtain ⟨c, rfl⟩ := local_exhaustive sem hB (S.finish hk hcard) d hdB
  have hg : (S.finish hk hcard).carrier.grade c = k + 1 := by
    simpa only [CellScheme.grade, local_index] using hd
  exact S.finish_highest_inactive hk hcard
    ((localFace sem hB (S.finish hk hcard) hsep).restrict hp) c hg

end

section InitialBoundary
variable {ι : Type*} [DecidableEq ι] {A L R B : Finset ι}
variable {P : Finset (Finset ι)} {m nL nR : ℕ}

/-- On the actual ordered input boundary, being mixed supplies precisely the
separation used by relocation, even when a private owner has a higher grade. -/
theorem boundary_separated (I : WholeDonorBoundary.Input A L R P m nL nR)
    (hL : ¬ B ⊆ L) (hR : ¬ B ⊆ R) : Separated (D := I.boundary) (B := B) := by
  intro d hd
  rcases (I.occupied_iff (I.boundary.cell_mem d)).mp ⟨d, rfl⟩ with hl | hr
  · exact hL (hd.trans hl)
  · exact hR (hd.trans hr)

end InitialBoundary
end VaughtConjecture.Knight.OrderedScopeRelocation

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.OrdinaryPlanScopeStep
section _Consolidated_005

/-! # The ordinary operation on an actual binary plan step

The two facets are the plan's actual erased facets, not the original small donor
substituted for an as-yet-unconstructed facet. Coverage and both height bounds
are derived here. The two legal facet schemes and their literal common face
are inputs to this local operation; global scope relocation and iteration still
have to construct those inputs coherently.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryPlanScopeStep
open AmalgamationPlan Transform Value ExtOrd AmalgamatedBoundaryPlan OrdinaryScopeOperator
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (s : Step A)

theorem left_proper : A.erase s.a ≠ A :=
  fun he => Finset.notMem_erase s.a A (he.symm ▸ s.ha)

theorem right_proper : A.erase s.b ≠ A :=
  fun he => Finset.notMem_erase s.b A (he.symm ▸ s.hb)

/-- Includes the empty scope; no positive-grade witness is needed for coverage. -/
theorem coverage (T : Finset ι) (hT : T ∈ s.plan) (hTA : T ≠ A) :
    T ⊆ A.erase s.a ∨ T ⊆ A.erase s.b := by
  rcases Finset.mem_union.mp hT with hT | hT
  · rcases Finset.mem_union.mp hT with hT | hT
    · exact Or.inl (s.left_plan.subset_of_mem hT)
    · exact Or.inr (s.right_plan.subset_of_mem hT)
  · exact (hTA (Finset.mem_singleton.mp hT)).elim

theorem left_height {k : ℕ} (hcard : A.card = k + 1) : (A.erase s.a).card = k := by
  rw [Finset.card_erase_of_mem s.ha, hcard]
  omega

theorem right_height {k : ℕ} (hcard : A.card = k + 1) : (A.erase s.b).card = k := by
  rw [Finset.card_erase_of_mem s.hb, hcard]
  omega

variable {m nL nR : ℕ}
variable (I : WholeDonorBoundary.Input A (A.erase s.a) (A.erase s.b) s.plan m nL nR)
variable (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1)

/-- The constructed lower operation on this precise plan step. -/
def lower : OrdinaryScopeOperator.Core I.rows k :=
  OrdinaryScopeOperator.build I (hBA := left_proper s) (hCA := right_proper s)
    (hcover := coverage s) k hk hcard (left_height s hcard).ge (right_height s hcard).ge

/-- The same operation, closed with a zero highest row. -/
def completed : OrdinaryScopeOperator.Core I.rows (k + 1) := (lower s I k hk hcard).finish hk hcard

theorem complete : (completed s I k hk hcard).carrier.IsComplete :=
  (lower s I k hk hcard).finish_complete hk hcard

def leftFace : ExactSemanticFace I.leftRows (completed s I k hk hcard).rows :=
  (completed s I k hk hcard).face I.leftFace
    (fun h => Finset.notMem_erase s.a A (h s.ha))

def rightFace : ExactSemanticFace I.rightRows (completed s I k hk hcard).rows :=
  (completed s I k hk hcard).face I.rightFace
    (fun h => Finset.notMem_erase s.b A (h s.hb))

theorem left_order : StrictMono (leftFace s I k hk hcard).map :=
  (completed s I k hk hcard).face_order I.leftFace _ I.left_order

theorem right_order : StrictMono (rightFace s I k hk hcard).map :=
  (completed s I k hk hcard).face_order I.rightFace _ I.right_order

/-- Every highest-grade label is forced bottom, including in arbitrary lawful
sections used by a later scope's lifting request. -/
theorem highest_inactive {p : Cell (completed s I k hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (completed s I k hk hcard).rows p)
    (d : Cell (completed s I k hk hcard).carrier)
    (hd : (completed s I k hk hcard).carrier.grade d = k + 1) : p d = ⊥ :=
  (lower s I k hk hcard).finish_highest_inactive hk hcard hp d hd

/-- A literal ordered input face also retains its selected values. -/
theorem render_left {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hθ : SelfVis (k + 1) θ)
    (d : Cell I.leftScheme) :
    (completed s I k hk hcard).render hp ht G θ ((leftFace s I k hk hcard).map d) =
      p (I.leftFace.map d) :=
  (completed s I k hk hcard).readback hp ht hG hθ (I.leftFace.map d)

theorem render_right {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p)
    (ht : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {θ : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis (k + 1) z) (hθ : SelfVis (k + 1) θ)
    (d : Cell I.rightScheme) :
    (completed s I k hk hcard).render hp ht G θ ((rightFace s I k hk hcard).map d) =
      p (I.rightFace.map d) :=
  (completed s I k hk hcard).readback hp ht hG hθ (I.rightFace.map d)

end
end VaughtConjecture.Knight.OrdinaryPlanScopeStep

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OrdinaryRawScope
section _Consolidated_006

/-! # The ordinary producer on its actual raw boundary

Factor the existing canonical constructors over their old-boundary premises.
No second enumeration, independently chosen facet, or output lifting theorem
is supplied. The binary facets and their common plan come from this plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryRawScope
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open OrdinaryScopeOperator AmalgamatedBoundaryPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

/-- Properties of the existing proper boundary, not of a prospective output. -/
structure Ready : Prop where
  proper : ∀ d : Cell D, D.scope d ≠ A
  consistent : sem.IsConsistent
  coded : sem.IsCoded
  lifts : CanonicalCoatomBountiful.OldLifts sem
  complete : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ≠ A → ∃ d, D.cell d = J

variable (H : Ready sem) (s : Step A) (hplan : D.plan = s.plan)

include hplan in
theorem left_mem : A.erase s.a ∈ D.plan := by
  rw [hplan]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.left_plan.domain_mem)

include hplan in
theorem right_mem : A.erase s.b ∈ D.plan := by
  rw [hplan]
  exact Finset.mem_union_left _ (Finset.mem_union_right _ s.right_plan.domain_mem)

include hplan in
theorem overlap_mem : A.erase s.a ∩ A.erase s.b ∈ D.plan := by
  rw [hplan, erased_inter]
  exact Finset.mem_union_left _ (Finset.mem_union_left _ s.common_left)

include hplan in
theorem coverage (C : Finset ι) (hC : C ∈ D.plan) (hCA : C ≠ A) :
    C ⊆ A.erase s.a ∨ C ⊆ A.erase s.b :=
  OrdinaryPlanScopeStep.coverage s C (hplan ▸ hC) hCA

include H in
theorem boundary_grade {k : ℕ} (hA : A.card ≤ k + 1) (d : Cell D) : D.grade d ≤ k := by
  have hc := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), H.proper d⟩)
  have hg := D.grade_le_card_scope d
  omega

private def bottomProfile (j : ℕ) : CanonicalFieldLayer.Profile sem j (Cell D) id := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d; exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _; exact ⟨b, rfl, le_rfl⟩

def one (hA : 1 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ 1)
    (hL : 1 ≤ (A.erase s.a).card) (hR : 1 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem 1 where
  carrier := CanonicalOneCoatom.scheme sem hA
  rows := CanonicalOneCoatom.rows sem hA H.proper hg
  plan := rfl
  original := OrderEmbedding.ofStrictMono (CanonicalOneCoatom.old sem hA)
    (SourceLayerCarrier.old_order _ _ _ _ _)
  index d := SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)
  coverage d := by
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D
      (CanonicalFieldLayer.Profile sem 1 (Cell D) id) 1 (by decide) hA).surjective d
    cases x with
    | inl c => exact Or.inl ⟨c, rfl⟩
    | inr q => exact Or.inr (congrArg Prod.fst (SourceLayerCarrier.cell_toCell _ _ _ _ _ _))
  row := CanonicalFieldLayer.inherited_row sem 1 (Cell D) id (by decide) hA H.proper hg
  consistent := CanonicalFieldLayer.consistent sem 1 (Cell D) id (by decide) hA
    H.proper hg H.consistent
  coded := CanonicalSeedCoding.fieldLayer sem 1 (Cell D) id (by decide) hA H.proper hg H.coded
  bountiful := CanonicalOneCoatom.bountiful sem hA H.proper hg H.lifts
    (left_mem s hplan) (right_mem s hplan)
    (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
    hL hR (overlap_mem s hplan) (coverage s hplan)
    (fun C hC hCA hc => H.complete (C, 1) (Plan.mem_gradedPlan.mpr ⟨hC, Nat.zero_lt_one, hc⟩) hCA)
  grade := (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA H.proper hg).max_grade
  complete J hJ hj := by
    have hj1 : J.2 = 1 := by have := (Plan.mem_gradedPlan.mp hJ).2.1; omega
    by_cases hJA : J.1 = A
    · exact ⟨(CanonicalFieldLayer.controller sem 1 (Cell D) id (by decide) hA
        (bottomProfile sem 1)).1,
        (CanonicalFieldLayer.controller sem 1 (Cell D) id (by decide) hA
          (bottomProfile sem 1)).2.trans (Prod.ext hJA.symm hj1.symm)⟩
    · obtain ⟨d, hd⟩ := H.complete J hJ hJA
      exact ⟨CanonicalOneCoatom.old sem hA d,
        (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)).trans hd⟩
  short := CanonicalFieldLayer.full_source_short sem 1 (Cell D) id (by decide) hA H.proper hg
  render := CanonicalFieldLayer.sectionOf sem 1 (Cell D) id (by decide) hA H.proper hg
  readback := CanonicalFieldLayer.section_old sem 1 (Cell D) id (by decide) hA H.proper hg
  lawful := CanonicalFieldLayer.section_lawful sem 1 (Cell D) id (by decide) hA H.proper hg
  bound := CanonicalFieldLayer.section_bound sem 1 (Cell D) id (by decide) hA H.proper hg
  support := CanonicalFieldLayer.section_supported sem 1 (Cell D) id (by decide) hA H.proper hg
  agreement := fun hp ht hq htq => CanonicalFieldLayer.section_agreement sem 1 (Cell D) id
    (by decide) hA H.proper hg hp ht hq htq

def two (hA : 3 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ 2)
    (hL : 2 ≤ (A.erase s.a).card) (hR : 2 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem 2 where
  carrier := CanonicalPairLocalSections.carrier sem (by omega)
  rows := CanonicalPairLocalSections.semantics sem (by omega) H.proper
  plan := rfl
  original := CanonicalRecursiveInventory.boundary sem 2 (by omega)
  index := CanonicalRecursiveInventory.boundary_cell sem 2 (by omega)
  coverage d := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      2 (by omega) d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := GradeCutPairRows.old_row D _ _ 1 2 (by decide)
    (CanonicalPairLocalSections.one_le (by omega)) (by decide) (by omega) H.proper
    (by decide) sem (CanonicalPairLocalSections.smallRows sem (by omega) H.proper)
  consistent := CanonicalPairBoundary.consistent sem 1 2 (by decide) (by omega) (by decide)
    (by omega) H.proper (by decide) H.consistent
  coded := CanonicalSeedCoding.pair sem (by omega) H.proper H.coded
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg) (by decide : 0 < 2)
    intro C T j hC hT hj hCT
    exact CanonicalPairLowerLifting.lower_lift sem H.proper (by omega) H.lifts
      (left_mem s hplan) (right_mem s hplan)
      (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
      hL hR (overlap_mem s hplan) (coverage s hplan)
      (fun C hC hCA j hj hjC _ => H.complete (C, j) (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA)
      hC hT ⟨hCT, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg
  complete := CanonicalRecursiveCoverage.complete_through sem 2 (by omega) H.complete
  short := CanonicalProperOwnerSections.lower_full_short sem 3 (by decide) hA H.proper
  render := fun hp ht => CanonicalPairLocalSections.sectionOf sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  readback := by
    intro p hp ht G θ _ _ d
    exact CanonicalPairLocalSections.section_old sem (by omega) H.proper
      (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht d
  lawful := by
    intro p hp ht G θ hG hθ
    apply (CanonicalPairLocalSections.section_lawful sem (by omega) H.proper
      (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht hG hθ).toRespects
    intro d
    exact ⟨(CanonicalPairLocalSections.carrier sem (by omega)).isPlan.subset_of_mem
      ((CanonicalPairLocalSections.carrier sem (by omega)).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound sem 2 (by omega) hg d).trans (by omega)⟩
  bound := fun hp ht => CanonicalPairLocalSections.section_bound sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  support := fun hp ht => CanonicalPairLocalSections.section_supported sem (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq => CanonicalPairLocalSections.section_agreement sem
    (by omega) H.proper
    (by omega : 2 ≤ A.card) (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq

def higher (n : ℕ) (hA : n + 3 ≤ A.card) (hg : ∀ d : Cell D, D.grade d ≤ n + 3)
    (hL : n + 3 ≤ (A.erase s.a).card) (hR : n + 3 ≤ (A.erase s.b).card) :
    OrdinaryScopeOperator.Core sem (n + 3) where
  carrier := CanonicalRecursiveContract.carrier sem n hA
  rows := CanonicalRecursiveSemantics.rows sem H.proper n hA
  plan := CanonicalRecursiveBoundaryTransport.plan_eq sem (n + 3) hA
  original := CanonicalRecursiveInventory.boundary sem (n + 3) hA
  index := CanonicalRecursiveInventory.boundary_cell sem (n + 3) hA
  coverage d := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      (n + 3) hA d with ⟨c, rfl⟩ | ⟨j, _, _, he⟩
    · exact Or.inl ⟨c, rfl⟩
    · exact Or.inr (congrArg Prod.fst he)
  row := CanonicalRecursiveLiteralRows.row sem H.proper n hA
  consistent := CanonicalRecursiveSemantics.consistent sem H.proper H.consistent n hA
  coded := CanonicalRecursiveCoding.coded sem H.proper H.coded n hA
  bountiful := by
    apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
      (CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg) (by omega : 0 < n + 3)
    intro C T j hC hT hj hCT
    rw [CanonicalRecursiveBoundaryTransport.plan_eq] at hC hT
    exact CanonicalRecursiveInitialized.lift sem H.proper H.consistent H.lifts
      (left_mem s hplan) (right_mem s hplan)
      (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
      (overlap_mem s hplan) (coverage s hplan) n hA hL hR
      (fun C hC hCA j hj hjC _ => H.complete (C, j) (Plan.mem_gradedPlan.mpr ⟨hC, hj, hjC⟩) hCA)
      hC hT ⟨hCT, le_rfl⟩ hj
  grade := CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg
  complete := CanonicalRecursiveCoverage.complete_through sem (n + 3) hA H.complete
  short := (CanonicalRecursiveSemantics.state sem H.proper n hA).full_short
  render := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).sectionOf
    hA (hp.toBelow (A, A.card)) ht
  readback := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_boundary
    hA (hp.toBelow (A, A.card)) ht
  lawful := by
    intro p hp ht G θ hG hθ
    apply ((CanonicalRecursiveSemantics.state sem H.proper n hA).section_lawful
      hA (hp.toBelow (A, A.card)) ht hG hθ).toRespects
    intro d
    exact ⟨(CanonicalRecursiveContract.carrier sem n hA).isPlan.subset_of_mem
      ((CanonicalRecursiveContract.carrier sem n hA).scope_mem_plan d),
      (CanonicalRecursiveCoverage.grade_bound sem (n + 3) hA hg d).trans hA⟩
  bound := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_bound
    hA (hp.toBelow (A, A.card)) ht
  support := fun hp ht => (CanonicalRecursiveSemantics.state sem H.proper n hA).section_supported
    hA (hp.toBelow (A, A.card)) ht
  agreement := fun hp ht hq htq =>
    (CanonicalRecursiveSemantics.state sem H.proper n hA).section_agreement
    hA (hp.toBelow (A, A.card)) ht (hq.toBelow (A, A.card)) htq

/-- Construct the operation on this raw boundary; derive the binary facets
from its actual plan, rather than requesting legal copies of those facets. -/
def build (k : ℕ) (hk : 0 < k) (hcard : A.card = k + 1) :
    OrdinaryScopeOperator.Core sem k := by
  let s := Classical.choose (exists_step D.isPlan (by omega : 2 ≤ A.card))
  have hplan := Classical.choose_spec (exists_step D.isPlan (by omega : 2 ≤ A.card))
  have hL := (OrdinaryPlanScopeStep.left_height s hcard).ge
  have hR := (OrdinaryPlanScopeStep.right_height s hcard).ge
  have hg := boundary_grade sem H hcard.le
  rcases k with _ | _ | _ | n
  · omega
  · exact one sem H s hplan.symm (by omega) hg hL hR
  · exact two sem H s hplan.symm (by omega) hg hL hR
  · exact higher sem H s hplan.symm n (by omega) hg hL hR

end

section Mute
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {k : ℕ} (S : OrdinaryScopeOperator.Core sem k)

theorem completed_highest_row (hk : 0 < k) (hcard : A.card = k + 1)
    (c : Cell (S.finish hk hcard).carrier)
    (hc : (S.finish hk hcard).carrier.grade c = k + 1)
    (d : (S.finish hk hcard).carrier.below ((S.finish hk hcard).carrier.cell c)) :
    (S.finish hk hcard).rows.E c d = ⊥ := by
  rcases OrdinaryScopeMute.covered S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c with
    ⟨c, rfl⟩ | rfl
  · have he := congrArg Prod.snd
      (MaximalFullLayer.old_index S.carrier k (k + 1) (Nat.lt_succ_self k) hcard.ge c)
    have hg : S.carrier.grade c = k + 1 := he.symm.trans hc
    have := S.grade c
    omega
  · exact OrdinaryScopeMute.apex_row S.carrier S.rows k (k + 1) S.grade
      (Nat.lt_succ_self k) hcard.ge d

end Mute
end VaughtConjecture.Knight.OrdinaryRawScope

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.OrdinaryScopeIteration
section _Consolidated_007

/-! # Coherent iteration of ordinary proper scopes

The state records already completed targets. The successor derives the raw
local producer's premises from those targets, constructs its rows, and installs
them in the same ambient inventory. No local operator is an input to the step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeIteration
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
variable (sem₀ : Semantics D₀) (F₀ : Finset (Finset ι)) (N : ℕ)
variable (G : Finset ExtOrd) (θ : ExtOrd)

/-- An actual partial carrier, its completed-target ledger, and its renderer.
`initial`, `step`, and finite iteration below construct these records. -/
structure State (F : Finset (Finset ι)) where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = D₀.plan
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  original : Cell D₀ ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = D₀.cell d
  row : ∀ (c : Cell D₀) (d : D₀.below (D₀.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = sem₀.E c d
  exhaustive : ∀ d, carrier.scope d ∈ F₀ → ∃ c, original c = d
  occupied : ∀ d, carrier.scope d ∈ F
  initial_le : F₀ ⊆ F
  scopes : F ⊆ D₀.plan
  proper : A ∉ F
  closed : ∀ B ∈ F, ∀ C ∈ D₀.plan, C ⊆ B → C ∈ F
  complete : ∀ J ∈ Plan.gradedPlan D₀.plan, J.1 ∈ F → ∃ d, carrier.cell d = J
  lifts : ∀ I J, I ∈ Plan.gradedPlan D₀.plan → J ∈ Plan.gradedPlan D₀.plan → J.1 ∈ F →
    (h : GradedLe I J) → CappedLift rows h
  classification : OrderedScopeRelocation.OwnerClassification rows original
  mute : ∀ c, carrier.grade c = (carrier.scope c).card → carrier.scope c ∉ F₀ →
    rows.E c ⟨c, GradedLe.refl _⟩ = ⊥
  render : ∀ {p : Cell D₀ → ExtOrd}, RespectsSemantics sem₀ p → (∀ d, p d ≤ θ) →
    Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d,
    render hp hb (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ),
    RespectsSemantics rows (render hp hb)
  bound : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d, render hp hb d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) d,
    Supported N (G : Set ExtOrd) p (render hp hb d)
  agreement : ∀ {p q} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ)
    (hq : RespectsSemantics sem₀ q) (hqb : ∀ d, q d ≤ θ) {γ}, γ ∈ G → γ ≤ θ →
    Agree p q γ → Agree (render hp hb) (render hq hqb) γ

variable {sem₀ F₀ N G θ} {F : Finset (Finset ι)}
variable (X : State sem₀ F₀ N G θ F) {B : Finset ι}
variable (hB : B ∈ D₀.plan) (hnew : B ∉ F)
variable (hready : ∀ C ∈ D₀.plan, C ⊂ B → C ∈ F)

include hB hnew in
theorem separated : OrderedScopeRelocation.Separated (D := X.carrier) (B := B) := by
  intro d hd
  exact hnew (X.closed _ (X.occupied d) B hB hd)

def restricted := ScopeBoundary.scheme X.carrier B (X.plan.symm ▸ hB)
def restrictedRows := ScopeBoundary.rows X.carrier B (X.plan.symm ▸ hB) X.rows

include hnew hready in
theorem ready : OrdinaryRawScope.Ready (restrictedRows X hB) where
  proper d := by
    intro he
    exact separated X hB hnew (ScopeBoundary.toCell X.carrier B (X.plan.symm ▸ hB) d)
      (subset_of_eq he.symm)
  consistent := ScopeBoundary.consistent _ _ _ _ X.consistent
  coded := ScopeBoundary.coded _ _ _ _ X.coded
  complete J hJ hJB := by
    have hm := Plan.mem_gradedPlan.mp hJ
    have hmem : J.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hm.1).1
    have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
    have hd := hready J.1 hmem (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hJB⟩)
    obtain ⟨d, hd⟩ := X.complete J (Plan.mem_gradedPlan.mpr ⟨hmem, hm.2⟩) hd
    have hs : X.carrier.scope d ⊆ B := by change (X.carrier.cell d).1 ⊆ B; rwa [hd]
    obtain ⟨e, he⟩ := ScopeBoundary.exhaustive X.carrier B (X.plan.symm ▸ hB) hs
    exact ⟨e, (congrArg X.carrier.cell he).trans hd⟩
  lifts I J hI hJ hJB h := by
    have hm := Plan.mem_gradedPlan.mp hJ
    have hmem : J.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hm.1).1
    have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
    have hdone := hready J.1 hmem (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hJB⟩)
    have hi := Plan.mem_gradedPlan.mp hI
    have himem : I.1 ∈ D₀.plan := X.plan ▸ (Finset.mem_inter.mp hi.1).1
    have hb := X.lifts I J (Plan.mem_gradedPlan.mpr ⟨himem, hi.2⟩)
      (Plan.mem_gradedPlan.mpr ⟨hmem, hm.2⟩) hdone h
    let eJ := ScopeBoundary.belowEquiv X.carrier B (X.plan.symm ▸ hB) J hsub
    let eI := ScopeBoundary.belowEquiv X.carrier B (X.plan.symm ▸ hB) I (h.1.trans hsub)
    intro p q γ hp hq hγ hc
    exact bountiful_of_equiv h h eJ eI (fun _ => rfl)
      (ScopeBoundary.respects_iff _ _ _ _ _ _) (ScopeBoundary.respects_iff _ _ _ _ _ _)
      hb rfl p q γ hp hq hγ hc

variable (k : ℕ) (hk : 0 < k) (hcard : B.card = k + 1)

/-- The next operator is produced on the current carrier's literal restriction. -/
def localOperator : OrdinaryScopeOperator.Core (restrictedRows X hB) (k + 1) :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish hk hcard

theorem local_complete : (localOperator X hB hnew hready k hk hcard).carrier.IsComplete :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish_complete hk hcard

theorem local_highest_inactive
    {p : Cell (localOperator X hB hnew hready k hk hcard).carrier → ExtOrd}
    (hp : RespectsSemantics (localOperator X hB hnew hready k hk hcard).rows p)
    (d : Cell (localOperator X hB hnew hready k hk hcard).carrier)
    (hd : (localOperator X hB hnew hready k hk hcard).carrier.grade d = k + 1) : p d = ⊥ :=
  (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard).finish_highest_inactive
    hk hcard hp d hd

/-- Execute one new scope on the actual ambient carrier. All local lifting and
selected-section premises are derived above from the completed-target ledger. -/
def step (hBA : B ≠ A) (hN : k + 1 ≤ N)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G) :
    State sem₀ F₀ N G θ (insert B F) := by
  classical
  let hBX : B ∈ X.carrier.plan := X.plan.symm ▸ hB
  let L := localOperator X hB hnew hready k hk hcard
  let sep := separated X hB hnew
  let K := OrderedScopeRelocation.carrier X.rows hBX L
  let ss := OrderedScopeRelocation.rows X.rows hBX L sep
  let l := OrderedScopeRelocation.old X.rows hBX L
  let r := OrderedScopeRelocation.localCell X.rows hBX L
  have hg : ∀ z ∈ G, SelfVis (k + 1) z := fun z hz => selfVis_mono (hG z hz) hN
  have hθ' : SelfVis (k + 1) θ := selfVis_mono hθ hN
  let render' {p : Cell D₀ → ExtOrd} (hp : RespectsSemantics sem₀ p) (hb : ∀ d, p d ≤ θ) :=
    OrderedScopeRelocation.render X.rows hBX L (X.lawful hp hb)
      (fun d => ne_top_of_le_ne_top htθ (X.bound hp hb d)) G θ
  refine {
    carrier := K
    rows := ss
    plan := X.plan
    consistent := OrderedScopeRelocation.consistent X.rows hBX L sep X.consistent
    coded := OrderedScopeRelocation.coded X.rows hBX L sep X.coded
    original := X.original.trans (OrderEmbedding.ofStrictMono l
      (OrderedScopeRelocation.old_order X.rows hBX L))
    index := fun d => (OrderedScopeRelocation.old_index X.rows hBX L _).trans (X.index d)
    row := fun c d => (OrderedScopeRelocation.row_old X.rows hBX L sep (X.original c)
      ⟨X.original d.1, by rw [X.index, X.index]; exact d.2⟩).trans (X.row c d)
    exhaustive := ?_
    occupied := ?_
    initial_le := fun _ h => Finset.mem_insert_of_mem (X.initial_le h)
    scopes := by
      intro C hC
      rcases Finset.mem_insert.mp hC with rfl | hC
      · exact hB
      · exact X.scopes hC
    proper := by simpa only [Finset.mem_insert, not_or] using And.intro hBA.symm X.proper
    closed := ?_
    complete := ?_
    lifts := ?_
    classification := OrderedScopeRelocation.ownerClassification X.rows hBX L sep
      X.original X.classification
    mute := ?_
    render := render'
    readback := ?_
    lawful := fun hp hb => OrderedScopeRelocation.render_lawful X.rows hBX L sep
      (X.lawful hp hb) _ hg hθ'
    bound := fun hp hb => OrderedScopeRelocation.render_bound X.rows hBX L
      (X.lawful hp hb) _ hg hθ' (X.bound hp hb)
    support := fun hp hb => OrderedScopeRelocation.render_supported X.rows hBX L
      (X.lawful hp hb) _ hN hG hθ' hθG (X.support hp hb)
    agreement := by
      intro p q hp hb hq hqb γ hγ hγθ he
      exact OrderedScopeRelocation.render_agreement X.rows hBX L
        (X.lawful hp hb) _ (X.lawful hq hqb) _ hg hθ' hγ hγθ
        (X.agreement hp hb hq hqb hγ hγθ he)
  }
  · intro z hz
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨d, rfl⟩ | hd
    · have hd : X.carrier.scope d ∈ F₀ := by
        simpa only [K, CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using hz
      obtain ⟨e, rfl⟩ := X.exhaustive d hd
      exact ⟨e, rfl⟩
    · exact False.elim (hnew (X.initial_le (hd ▸ hz)))
  · intro z
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨d, rfl⟩ | hd
    · change (OrderedScopeRelocation.carrier X.rows hBX L).scope _ ∈ insert B F
      simpa only [CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using
        (Finset.mem_insert_of_mem (X.occupied d) : X.carrier.scope d ∈ insert B F)
    · exact hd ▸ Finset.mem_insert_self B F
  · intro C hC T hT hTC
    rcases Finset.mem_insert.mp hC with hCB | hC
    · rw [hCB] at hTC
      by_cases he : T = B
      · exact he ▸ Finset.mem_insert_self B F
      · exact Finset.mem_insert_of_mem (hready T hT (Finset.ssubset_iff_subset_ne.mpr ⟨hTC, he⟩))
    · exact Finset.mem_insert_of_mem (X.closed C hC T hT hTC)
  · intro J hJ hJF
    rcases Finset.mem_insert.mp hJF with hJB | hJF
    · have hm := Plan.mem_gradedPlan.mp hJ
      have hJL : J ∈ Plan.gradedPlan L.carrier.plan := by
        rw [L.plan]
        exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_inter.mpr
          ⟨X.plan.symm ▸ hm.1, Finset.mem_powerset.mpr (subset_of_eq hJB)⟩, hm.2⟩
      obtain ⟨d, hd⟩ := local_complete X hB hnew hready k hk hcard J hJL
      exact ⟨r d, (OrderedScopeRelocation.local_index X.rows hBX L d).trans hd⟩
    · obtain ⟨d, hd⟩ := X.complete J hJ hJF
      exact ⟨l d, (OrderedScopeRelocation.old_index X.rows hBX L d).trans hd⟩
  · intro I J hI hJ hJF h
    rcases Finset.mem_insert.mp hJF with hJB | hJF
    · exact OrderedScopeRelocation.local_lift X.rows hBX L sep h
        (X.plan.symm ▸ hI) (X.plan.symm ▸ hJ) (subset_of_eq hJB)
    · exact OrderedScopeRelocation.old_lift X.rows hBX L sep h
        (fun hBJ => hnew (X.closed _ hJF B hB hBJ)) (X.lifts I J hI hJ hJF h)
  · intro z hz hn
    rcases OrderedScopeRelocation.classify X.rows hBX L z with ⟨c, rfl⟩ | hc
    · have hg : X.carrier.grade c = (X.carrier.scope c).card := by
        simpa only [K, CellScheme.scope, CellScheme.grade,
          OrderedScopeRelocation.old_index X.rows hBX L] using hz
      have hn' : X.carrier.scope c ∉ F₀ := by
        simpa only [K, CellScheme.scope, OrderedScopeRelocation.old_index X.rows hBX L] using hn
      exact (OrderedScopeRelocation.row_old X.rows hBX L sep c ⟨c, GradedLe.refl _⟩).trans
        (X.mute c hg hn')
    · obtain ⟨c, rfl⟩ := OrderedScopeRelocation.local_exhaustive X.rows hBX L z (subset_of_eq hc)
      have hg : L.carrier.grade c = k + 1 := by
        have hh := hz.trans (congrArg Finset.card hc)
        simpa only [K, CellScheme.grade, OrderedScopeRelocation.local_index X.rows hBX L,
          hcard] using hh
      exact (OrderedScopeRelocation.row_local X.rows hBX L sep c ⟨c, GradedLe.refl _⟩).trans
        (OrdinaryRawScope.completed_highest_row
          (OrdinaryRawScope.build _ (ready X hB hnew hready) k hk hcard) hk hcard c hg _)
  · intro p hp hb d
    exact (OrderedScopeRelocation.render_old X.rows hBX L (X.lawful hp hb) _ _).trans
      (X.readback hp hb d)

end

noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (F₀ : Finset (Finset ι)) (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

def initial (hs : sem.IsConsistent) (hc : sem.IsCoded)
    (hocc : ∀ d, D.scope d ∈ F₀) (hscopes : F₀ ⊆ D.plan) (hproper : A ∉ F₀)
    (hclosed : ∀ B ∈ F₀, ∀ C ∈ D.plan, C ⊆ B → C ∈ F₀)
    (hcomplete : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ∈ F₀ → ∃ d, D.cell d = J)
    (hlift : ∀ I J, I ∈ Plan.gradedPlan D.plan → J ∈ Plan.gradedPlan D.plan → J.1 ∈ F₀ →
      (h : GradedLe I J) → CappedLift sem h) : State sem F₀ N G θ F₀ where
  carrier := D
  rows := sem
  plan := rfl
  consistent := hs
  coded := hc
  original := (OrderIso.refl (Cell D)).toOrderEmbedding
  index _ := rfl
  row _ _ := rfl
  exhaustive d _ := ⟨d, rfl⟩
  occupied := hocc
  initial_le := Finset.Subset.refl _
  scopes := hscopes
  proper := hproper
  closed := hclosed
  complete := hcomplete
  lifts := hlift
  classification := OrderedScopeRelocation.ownerClassification_initial sem
  mute c _ hn := (hn (hocc c)).elim
  render {p} _ _ := p
  readback _ _ _ := rfl
  lawful hp _ := hp
  bound _ hb := hb
  support _ _ := supported_field N (G : Set ExtOrd) _
  agreement := by
    intro p q hp hb hq hqb γ hγ hγθ he
    exact he

variable {sem F₀ N G θ}

/-- Execute the finite iteration. A least-cardinality missing scope has all
proper lower scopes completed, so the successor above supplies its own input.
No list of local operators or separately chosen legal facets is assumed. -/
theorem exists_completed
    (hN : ∀ B ∈ D.plan, B ≠ A → B.card ≤ N)
    (hsmall : ∀ B ∈ D.plan, B.card ≤ 1 → B ∈ F₀)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G)
    {F : Finset (Finset ι)} (X : State sem F₀ N G θ F) :
    ∃ F', Nonempty (State sem F₀ N G θ F') ∧ ∀ B ∈ D.plan, B ≠ A → B ∈ F' := by
  classical
  suffices ∀ n, ∀ (F : Finset (Finset ι)), (D.plan \ insert A F).card = n →
      State sem F₀ N G θ F →
      ∃ F', Nonempty (State sem F₀ N G θ F') ∧ ∀ B ∈ D.plan, B ≠ A → B ∈ F' by
    exact this _ F rfl X
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro F hn X
    by_cases hempty : (D.plan \ insert A F).Nonempty
    · obtain ⟨B, hB, hmin⟩ := Finset.exists_min_image (D.plan \ insert A F) Finset.card hempty
      have hBp := (Finset.mem_sdiff.mp hB).1
      have hBA : B ≠ A := fun he => (Finset.mem_sdiff.mp hB).2 (he ▸ Finset.mem_insert_self A F)
      have hnew : B ∉ F := fun hf => (Finset.mem_sdiff.mp hB).2 (Finset.mem_insert_of_mem hf)
      have hready : ∀ C ∈ D.plan, C ⊂ B → C ∈ F := by
        intro C hC hCB
        by_contra hc
        have hCA : C ≠ A := by
          intro he
          have hsub := D.isPlan.subset_of_mem hBp
          have hlt := Finset.card_lt_card hCB
          have hle := Finset.card_le_card hsub
          subst C
          omega
        have hcm : C ∈ D.plan \ insert A F :=
          Finset.mem_sdiff.mpr ⟨hC, by simp only [Finset.mem_insert, not_or]; exact ⟨hCA, hc⟩⟩
        exact (not_le_of_gt (Finset.card_lt_card hCB)) (hmin C hcm)
      have htwo : 2 ≤ B.card := by
        by_contra hh
        exact hnew (X.initial_le (hsmall B hBp (by omega)))
      let k := B.card - 1
      have hk : 0 < k := by dsimp [k]; omega
      have hcard : B.card = k + 1 := by dsimp [k]; omega
      let Y := step X hBp hnew hready k hk hcard hBA (hcard ▸ hN B hBp hBA)
        hG hθ htθ hθG
      have hlt : (D.plan \ insert A (insert B F)).card < n := by
        rw [← hn]
        apply Finset.card_lt_card
        apply Finset.ssubset_iff_subset_ne.mpr
        refine ⟨?_, ?_⟩
        · intro C hC
          simp only [Finset.mem_sdiff, Finset.mem_insert, not_or] at hC ⊢
          exact ⟨hC.1, hC.2.1, hC.2.2.2⟩
        · intro he
          have hm := he.symm ▸ hB
          simp only [Finset.mem_sdiff, Finset.mem_insert, true_or, or_true, not_true_eq_false,
            and_false] at hm
      exact ih _ hlt _ rfl Y
    · refine ⟨F, ⟨X⟩, ?_⟩
      intro B hB hBA
      by_contra hf
      exact hempty ⟨B, Finset.mem_sdiff.mpr
        ⟨hB, by simp only [Finset.mem_insert, not_or]; exact ⟨hBA, hf⟩⟩⟩

end
end VaughtConjecture.Knight.OrdinaryScopeIteration

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.OrdinaryProperPredecessor
section _Consolidated_008

/-! # Constructing all proper scopes from the actual legal inputs

The initial ledger is the union of the two literal input faces. The finite
iteration constructs every other proper scope on that same ordered inventory.
The full ambient scope is deliberately not completed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryProperPredecessor
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open OrdinaryScopeIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)

def initialScopes : Finset (Finset ι) := I.boundary.plan.filter (fun S => S ⊆ B ∨ S ⊆ C)

theorem mem_initial {S : Finset ι} : S ∈ initialScopes I ↔ S ∈ R ∧ (S ⊆ B ∨ S ⊆ C) :=
  Finset.mem_filter

theorem initial_occupied (d : Cell I.boundary) : I.boundary.scope d ∈ initialScopes I :=
  mem_initial I |>.mpr ⟨I.boundary.scope_mem_plan d,
    (I.occupied_iff (I.boundary.cell_mem d)).mp ⟨d, rfl⟩⟩

variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
theorem initial_proper : A ∉ initialScopes I := by
  intro h
  rcases (mem_initial I |>.mp h).2 with hb | hc
  · exact hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.left_mem I)) hb)
  · exact hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.right_mem I)) hc)

variable (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

/-- Every premise of the initial iteration state follows from input legality. -/
def seed : State I.rows (initialScopes I) N G θ (initialScopes I) :=
  initial I.rows (initialScopes I) N G θ I.consistent I.coded (initial_occupied I)
    (fun _ h => (mem_initial I |>.mp h).1) (initial_proper I hBA hCA)
    (by
      intro S hS T hT ht
      refine (mem_initial I).mpr ⟨hT, ?_⟩
      exact (mem_initial I |>.mp hS).2.imp ht.trans ht.trans)
    (fun J hJ h => (I.occupied_iff hJ).mpr (mem_initial I |>.mp h).2)
    (by
      intro CI BJ hCI hBJ hscope h
      by_cases he : CI = BJ
      · subst BJ; exact lift_refl
      · exact I.inherited_lift hCI hBJ h he (mem_initial I |>.mp hscope).2)

theorem small_scopes (hunion : A = B ∪ C) {S : Finset ι}
    (hS : S ∈ R) (hcard : S.card ≤ 1) : S ∈ initialScopes I := by
  refine (mem_initial I).mpr ⟨hS, ?_⟩
  by_cases hs : S.Nonempty
  · obtain ⟨x, hx⟩ := hs
    have hxa := I.isPlan.subset_of_mem hS hx
    rw [hunion, Finset.mem_union] at hxa
    have he : ∀ y ∈ S, y = x := fun y hy => Finset.card_le_one.mp hcard y hy x hx
    exact hxa.imp (fun h y hy => he y hy ▸ h) (fun h y hy => he y hy ▸ h)
  · exact Or.inl (Finset.not_nonempty_iff_eq_empty.mp hs ▸ Finset.empty_subset B)

/-- This record is inhabited by `construct`, not an assumed local-operator
interface. All proper targets have been constructed and have unrestricted lifts. -/
structure Completed where
  scopes : Finset (Finset ι)
  state : State I.rows (initialScopes I) N G θ scopes
  done : ∀ S ∈ R, S ≠ A → S ∈ scopes

def construct (hunion : A = B ∪ C) (hcard : A.card = N + 1)
    (hG : ∀ z ∈ G, SelfVis N z) (hθ : SelfVis N θ) (htθ : θ ≠ ⊤) (hθG : θ ∈ G) :
    Completed I N G θ := by
  let hx := exists_completed
    (D := I.boundary) (sem := I.rows) (F₀ := initialScopes I) (N := N) (G := G) (θ := θ)
    (by
      intro S hS hSA
      have hs := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
        ⟨I.isPlan.subset_of_mem hS, hSA⟩)
      omega)
    (fun _ hS hc => small_scopes I hunion hS hc)
    hG hθ htθ hθG (seed I hBA hCA N G θ)
  exact ⟨Classical.choose hx, Classical.choice (Classical.choose_spec hx).1,
    (Classical.choose_spec hx).2⟩

variable {N G θ} (X : Completed I N G θ)

theorem proper (d : Cell X.state.carrier) : X.state.carrier.scope d ≠ A := by
  intro he
  have hm := X.state.occupied d
  rw [he] at hm
  exact X.state.proper hm

theorem complete {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R) (hJA : J.1 ≠ A) :
    ∃ d, X.state.carrier.cell d = J :=
  X.state.complete J hJ (X.done J.1 (Plan.mem_gradedPlan.mp hJ).1 hJA)

theorem lifts : CanonicalCoatomBountiful.OldLifts X.state.rows := by
  intro CI BJ hCI hBJ hJA h
  rw [X.state.plan] at hCI hBJ
  exact X.state.lifts CI BJ hCI hBJ (X.done BJ.1 (Plan.mem_gradedPlan.mp hBJ).1 hJA) h

theorem ready : OrdinaryRawScope.Ready X.state.rows where
  proper := proper I X
  consistent := X.state.consistent
  coded := X.state.coded
  lifts := lifts I X
  complete _ hJ hJA := complete I X (by rwa [X.state.plan] at hJ) hJA

/-- Every literal initial face survives all later scope completions. -/
def face {T : Finset ι} {D : CellScheme T} {sem : Semantics D}
    (E : ExactSemanticFace sem I.rows) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace sem X.state.rows where
  map := E.map.trans X.state.original.toEmbedding
  index d := (X.state.index (E.map d)).trans (E.index d)
  exhaustive d hd := by
    have hm : X.state.carrier.scope d ∈ initialScopes I := by
      refine (mem_initial I).mpr ⟨?_, hT.imp hd.trans hd.trans⟩
      have hp := X.state.carrier.scope_mem_plan d
      rwa [X.state.plan] at hp
    obtain ⟨e, rfl⟩ := X.state.exhaustive d hm
    have hs : I.boundary.scope e ⊆ T := by
      simpa only [CellScheme.scope, X.state.index] using hd
    obtain ⟨c, rfl⟩ := E.exhaustive e hs
    exact ⟨c, rfl⟩
  row c d := (X.state.row (E.map c) (E.belowMap c d)).trans (E.row c d)

def leftFace : ExactSemanticFace I.leftRows X.state.rows :=
  face I X I.leftFace (Or.inl (Finset.Subset.refl B))

def rightFace : ExactSemanticFace I.rightRows X.state.rows :=
  face I X I.rightFace (Or.inr (Finset.Subset.refl C))

theorem left_order : StrictMono (leftFace I X).map :=
  X.state.original.strictMono.comp I.left_order

theorem right_order : StrictMono (rightFace I X).map :=
  X.state.original.strictMono.comp I.right_order

/-- Newly completed grade-N proper owners are mute; the private face is
excluded explicitly, while its actual grade-N owners remain in the inventory. -/
theorem nonprivate_mute (hcard : A.card = N + 1) (hB : B.card = N) (hC : C.card < N)
    (d : Cell X.state.carrier) (hg : X.state.carrier.grade d = N)
    (hd : X.state.carrier.scope d ≠ B) : X.state.rows.E d ⟨d, GradedLe.refl _⟩ = ⊥ := by
  have hs := X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan d)
  have hlt := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hs, proper I X d⟩)
  have hge := X.state.carrier.grade_le_card_scope d
  have hsize : (X.state.carrier.scope d).card = N := by omega
  apply X.state.mute d (hg.trans hsize.symm)
  intro hi
  rcases (mem_initial I |>.mp hi).2 with hl | hr
  · exact hd (Finset.eq_of_subset_of_card_le hl (hB.trans_le hsize.ge))
  · have := Finset.card_le_card hr
    omega

end
end VaughtConjecture.Knight.OrdinaryProperPredecessor

end

end _Consolidated_008
