/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer006
public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer028
public import VaughtConjecture.Layer097
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer111
public import VaughtConjecture.Layer127
public import VaughtConjecture.Layer138
public import VaughtConjecture.Layer153
public import VaughtConjecture.Layer155

/-!
# `VaughtConjecture.Layer156`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.OrdinaryGlobalPredecessor
section _Consolidated_001

/-! # The ordinary global predecessor, stopping below the final gate

Complete every proper scope first, then add full-scope grades through N-1.
Retained private grade-N owners are never subjected to a grade-(N-1) bound.
This module treats N = n+4, using the initialized recursive seed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryGlobalPredecessor
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport OrdinaryProperPredecessor
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (n : ℕ) {G : Finset ExtOrd} {θ : ExtOrd}
variable (X : Completed I (n + 4) G θ) (hcard : A.card = n + 5)

include hcard in
omit [DecidableEq ι] in
theorem height : n + 3 ≤ A.card := by omega
abbrev carrier := CanonicalRecursiveContract.carrier X.state.rows n (height n hcard)
abbrev rows := CanonicalRecursiveSemantics.rows X.state.rows (proper I X) n (height n hcard)
abbrev old := CanonicalRecursiveInventory.boundary X.state.rows (n + 3) (height n hcard)
def original : Cell I.boundary ↪o Cell (carrier I n X hcard) :=
  X.state.original.trans (old I n X hcard)

theorem original_index (d : Cell I.boundary) :
    (carrier I n X hcard).cell (original I n X hcard d) = I.boundary.cell d :=
  (CanonicalRecursiveInventory.boundary_cell _ _ _ _).trans (X.state.index d)

theorem original_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (rows I n X hcard).E (original I n X hcard c) ⟨original I n X hcard d.1, by
      rw [original_index, original_index]; exact d.2⟩ = I.rows.E c d :=
  (CanonicalRecursiveLiteralRows.row X.state.rows (proper I X) n (height n hcard)
    (X.state.original c)
      ⟨X.state.original d.1, by rw [X.state.index, X.state.index]; exact d.2⟩).trans
    (X.state.row c d)

theorem plan : (carrier I n X hcard).plan = R :=
  (CanonicalRecursiveBoundaryTransport.plan_eq _ _ _).trans X.state.plan

theorem consistent : (rows I n X hcard).IsConsistent :=
  CanonicalRecursiveSemantics.consistent _ (proper I X) X.state.consistent n (height n hcard)

theorem coded : (rows I n X hcard).IsCoded :=
  CanonicalRecursiveCoding.coded _ (proper I X) X.state.coded n (height n hcard)

/-- The full scope is stopped below N. Proper grade-N cells are retained. -/
theorem coverage (d : Cell (carrier I n X hcard)) :
    (∃ c, old I n X hcard c = d) ∨
      (carrier I n X hcard).scope d = A ∧ (carrier I n X hcard).grade d ≤ n + 3 := by
  rcases RecursiveSourceCarrier.classify X.state.carrier
    (CanonicalRecursiveInventory.Profile X.state.rows) (n + 3) (height n hcard) d with
    ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact Or.inl ⟨c, rfl⟩
  · refine Or.inr ⟨congrArg Prod.fst he, ?_⟩
    change ((carrier I n X hcard).cell d).2 ≤ _
    rw [he]
    exact hj

theorem grade_bound (d : Cell (carrier I n X hcard)) : (carrier I n X hcard).grade d ≤ n + 4 := by
  rcases coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hg⟩
  · change ((carrier I n X hcard).cell (old I n X hcard c)).2 ≤ _
    rw [CanonicalRecursiveInventory.boundary_cell]
    have hs := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
      ⟨X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan c), proper I X c⟩)
    have hg := X.state.carrier.grade_le_card_scope c
    change X.state.carrier.grade c ≤ _
    omega
  · omega

theorem complete {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan R)
    (hscope : J.1 ≠ A ∨ J.2 ≤ n + 3) : ∃ d, (carrier I n X hcard).cell d = J := by
  rcases hscope with hJA | hj
  · obtain ⟨d, hd⟩ := OrdinaryProperPredecessor.complete I X hJ hJA
    exact ⟨old I n X hcard d, (CanonicalRecursiveInventory.boundary_cell _ _ _ _).trans hd⟩
  · exact CanonicalRecursiveCoverage.complete_through X.state.rows (n + 3)
      (height n hcard) (ready I X).complete J
      (by rwa [CanonicalRecursiveBoundaryTransport.plan_eq, X.state.plan]) hj

theorem proper_lift {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan R)
    (hBJ : BJ ∈ Plan.gradedPlan R) (hJA : BJ.1 ≠ A) (h : GradedLe CI BJ) :
    CappedLift (rows I n X hcard) h := by
  apply CanonicalRecursiveBoundaryTransport.proper_lift _ (proper I X) n (height n hcard) h
    (fun hs => hJA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hBJ).1) hs))
  exact lifts I X CI BJ (by rwa [X.state.plan]) (by rwa [X.state.plan]) hJA h

/-- The binary facets are derived from this completed raw plan. The small
donor is not incorrectly used as the second tall facet. -/
theorem lower_lift {CI BJ : Finset ι × ℕ} (hCI : CI ∈ Plan.gradedPlan R)
    (hBJ : BJ ∈ Plan.gradedPlan R) (h : GradedLe CI BJ) (hj : BJ.2 ≤ n + 3) :
    CappedLift (rows I n X hcard) h := by
  obtain ⟨s, hs⟩ := AmalgamatedBoundaryPlan.exists_step X.state.carrier.isPlan
    (by omega : 2 ≤ A.card)
  have hL := OrdinaryPlanScopeStep.left_height s (k := n + 4) hcard
  have hR := OrdinaryPlanScopeStep.right_height s (k := n + 4) hcard
  exact CanonicalRecursiveInitialized.lift X.state.rows (proper I X) X.state.consistent
    (lifts I X) (OrdinaryRawScope.left_mem s hs.symm) (OrdinaryRawScope.right_mem s hs.symm)
    (OrdinaryPlanScopeStep.left_proper s) (OrdinaryPlanScopeStep.right_proper s)
    (OrdinaryRawScope.overlap_mem s hs.symm) (OrdinaryRawScope.coverage s hs.symm)
    n (height n hcard) (by omega) (by omega)
    (fun S hS hSA j hj hjS _ => (ready I X).complete (S, j)
      (Plan.mem_gradedPlan.mpr ⟨hS, hj, hjS⟩) hSA)
    (by rwa [X.state.plan]) (by rwa [X.state.plan]) h hj

def leftFace (hBA : B ≠ A) : ExactSemanticFace I.leftRows (rows I n X hcard) :=
  CanonicalRecursiveFace.face (OrdinaryProperPredecessor.leftFace I X)
    (fun h => hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.left_mem I)) h))
    (proper I X) n (height n hcard)

def rightFace (hCA : C ≠ A) : ExactSemanticFace I.rightRows (rows I n X hcard) :=
  CanonicalRecursiveFace.face (OrdinaryProperPredecessor.rightFace I X)
    (fun h => hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (WholeDonorOrdinaryLift.right_mem I)) h))
    (proper I X) n (height n hcard)

theorem left_order (hBA : B ≠ A) : StrictMono (leftFace I n X hcard hBA).map :=
  (old I n X hcard).strictMono.comp (OrdinaryProperPredecessor.left_order I X)

theorem right_order (hCA : C ≠ A) : StrictMono (rightFace I n X hcard hCA).map :=
  (old I n X hcard).strictMono.comp (OrdinaryProperPredecessor.right_order I X)

theorem below_old (c : Cell X.state.carrier)
    (d : (carrier I n X hcard).below ((carrier I n X hcard).cell (old I n X hcard c))) :
    ∃ e : X.state.carrier.below (X.state.carrier.cell c), old I n X hcard e.1 = d.1 := by
  rcases coverage I n X hcard d.1 with ⟨e, he⟩ | ⟨hs, _⟩
  · refine ⟨⟨e, ?_⟩, he⟩
    have hd := d.2
    rw [← he, CanonicalRecursiveInventory.boundary_cell,
      CanonicalRecursiveInventory.boundary_cell] at hd
    exact hd
  · have hd := d.2.1
    change (carrier I n X hcard).scope d.1 ⊆
      ((carrier I n X hcard).cell (old I n X hcard c)).1 at hd
    rw [hs, CanonicalRecursiveInventory.boundary_cell] at hd
    exact (proper I X c (Finset.Subset.antisymm
      (X.state.carrier.isPlan.subset_of_mem (X.state.carrier.scope_mem_plan c)) hd)).elim

/-- The decoder classification survives the final recursion as well as every
proper-scope installation. No shortness is imposed on inherited original rows. -/
theorem classification : OrderedScopeRelocation.OwnerClassification
    (rows I n X hcard) (original I n X hcard) := by
  intro z
  rcases coverage I n X hcard z with ⟨c, rfl⟩ | ⟨hs, _⟩
  · rcases X.state.classification c with hshort | horig
    · left
      intro d
      obtain ⟨e, he⟩ := below_old I n X hcard c d
      have hd : d = ⟨old I n X hcard e.1, by
          rw [CanonicalRecursiveInventory.boundary_cell,
            CanonicalRecursiveInventory.boundary_cell]; exact e.2⟩ := Subtype.ext he.symm
      rw [hd, CanonicalRecursiveLiteralRows.row]
      change SharpWitnessComposition.Short
        ((carrier I n X hcard).cell (old I n X hcard c)).2 _
      rw [CanonicalRecursiveInventory.boundary_cell]
      exact hshort e
    · right
      intro d
      obtain ⟨e, he⟩ := below_old I n X hcard c d
      obtain ⟨x, hx⟩ := horig e
      exact ⟨x, (congrArg (old I n X hcard) hx).trans he⟩
  · exact Or.inl ((CanonicalRecursiveSemantics.state X.state.rows
      (proper I X) n (height n hcard)).full_short z hs)

theorem nonprivate_mute (hB : B.card = n + 4) (hC : C.card < n + 4)
    (d : Cell (carrier I n X hcard)) (hg : (carrier I n X hcard).grade d = n + 4)
    (hd : (carrier I n X hcard).scope d ≠ B) :
    (rows I n X hcard).E d ⟨d, GradedLe.refl _⟩ = ⊥ := by
  rcases coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hb⟩
  · have hc : X.state.carrier.grade c = n + 4 := by
      simpa only [CellScheme.grade, CanonicalRecursiveInventory.boundary_cell] using hg
    have hscope : X.state.carrier.scope c ≠ B := by
      simpa only [CellScheme.scope, CanonicalRecursiveInventory.boundary_cell] using hd
    exact (CanonicalRecursiveLiteralRows.row X.state.rows (proper I X) n (height n hcard)
      c ⟨c, GradedLe.refl _⟩).trans
      (OrdinaryProperPredecessor.nonprivate_mute I X hcard hB hC c hc hscope)
  · omega

variable (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hθ : SelfVis (n + 4) θ)
variable (htθ : θ ≠ ⊤) (hθG : θ ∈ G)
variable {p : Cell I.boundary → ExtOrd} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ)

def render : Cell (carrier I n X hcard) → ExtOrd :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).sectionOf
    (height n hcard) ((X.state.lawful hp hb).toBelow (A, A.card))
    (fun d => ne_top_of_le_ne_top htθ (X.state.bound hp hb d)) G θ

include hG hθ in
theorem readback (d : Cell I.boundary) :
    render I n X hcard htθ hp hb (original I n X hcard d) = p d :=
  ((CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_boundary
    (height n hcard) _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega)) (X.state.original d)).trans (X.state.readback hp hb d)

include hG hθ in
theorem lawful : RespectsSemantics (rows I n X hcard) (render I n X hcard htθ hp hb) := by
  apply ((CanonicalRecursiveSemantics.state X.state.rows
    (proper I X) n (height n hcard)).section_lawful
    (height n hcard) _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega))).toRespects
  intro d
  exact ⟨(carrier I n X hcard).isPlan.subset_of_mem ((carrier I n X hcard).scope_mem_plan d),
    (grade_bound I n X hcard d).trans (by omega)⟩

include hθ in
theorem bound (d : Cell (carrier I n X hcard)) : render I n X hcard htθ hp hb d ≤ θ :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_bound
    (height n hcard) _ _ (selfVis_mono hθ (by omega)) (X.state.bound hp hb) d

include hG hθG in
theorem supported (d : Cell (carrier I n X hcard)) :
    Supported (n + 4) (G : Set ExtOrd) p (render I n X hcard htθ hp hb d) :=
  ((CanonicalRecursiveSemantics.state X.state.rows
    (proper I X) n (height n hcard)).section_supported
    (height n hcard) _ _ (by omega) hθG d).substitute hG (X.state.support hp hb)

include hG hθ in
theorem agreement {q : Cell I.boundary → ExtOrd} (hq : RespectsSemantics I.rows q)
    (hqb : ∀ d, q d ≤ θ) {γ : ExtOrd} (hγ : γ ∈ G) (hγθ : γ ≤ θ) (he : Agree p q γ) :
    Agree (render I n X hcard htθ hp hb) (render I n X hcard htθ hq hqb) γ :=
  (CanonicalRecursiveSemantics.state X.state.rows (proper I X) n (height n hcard)).section_agreement
    (height n hcard) _ _ _ _ (fun z hz => selfVis_mono (hG z hz) (by omega))
    (selfVis_mono hθ (by omega)) hγ hγθ (X.state.agreement hp hb hq hqb hγ hγθ he)

end
end VaughtConjecture.Knight.OrdinaryGlobalPredecessor

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.OrdinaryPredecessorSupply
section _Consolidated_002

/-! # Constructed ordinary predecessor for the final receiving installer

`build` starts with compatible legal input schemes and executes the finite
scope construction. No local operator, predecessor lifting, or selected-section
receipt is an input. N is at least four in this initialized-recursion endpoint.
The missing full grade N and apex belong to the final installer, not this output.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryPredecessorSupply
open AmalgamationPlan Transform Value ExtOrd CoatomBoundaryExtension
open SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)
variable (N : ℕ) (G : Finset ExtOrd) (θ : ExtOrd)

/-- Acceptance receipts of the constructed, deliberately incomplete full scope. -/
structure Output where
  carrier : CellScheme A
  rows : Semantics carrier
  plan : carrier.plan = R
  consistent : rows.IsConsistent
  coded : rows.IsCoded
  original : Cell I.boundary ↪o Cell carrier
  index : ∀ d, carrier.cell (original d) = I.boundary.cell d
  row : ∀ (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)),
    rows.E (original c) ⟨original d.1, by rw [index, index]; exact d.2⟩ = I.rows.E c d
  leftFace : ExactSemanticFace I.leftRows rows
  rightFace : ExactSemanticFace I.rightRows rows
  left_map : ∀ d, leftFace.map d = original (I.leftFace.map d)
  right_map : ∀ d, rightFace.map d = original (I.rightFace.map d)
  left_order : StrictMono leftFace.map
  right_order : StrictMono rightFace.map
  grade_bound : ∀ d, carrier.grade d ≤ N
  full_below : ∀ d, carrier.scope d = A → carrier.grade d < N
  complete : ∀ J ∈ Plan.gradedPlan R, J.1 ≠ A ∨ J.2 < N → ∃ d, carrier.cell d = J
  proper_lift : ∀ CI BJ, CI ∈ Plan.gradedPlan R → BJ ∈ Plan.gradedPlan R →
    BJ.1 ≠ A → (h : GradedLe CI BJ) → CappedLift rows h
  lower_lift : ∀ CI BJ, CI ∈ Plan.gradedPlan R → BJ ∈ Plan.gradedPlan R →
    (h : GradedLe CI BJ) → BJ.2 < N → CappedLift rows h
  mute : ∀ d, carrier.grade d = N → carrier.scope d ≠ B →
    rows.E d ⟨d, GradedLe.refl _⟩ = ⊥
  classification : OrderedScopeRelocation.OwnerClassification rows original
  render : ∀ {p : Cell I.boundary → ExtOrd}, RespectsSemantics I.rows p → (∀ d, p d ≤ θ) →
    Cell carrier → ExtOrd
  readback : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d,
    render hp hb (original d) = p d
  lawful : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ),
    RespectsSemantics rows (render hp hb)
  bound : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d, render hp hb d ≤ θ
  support : ∀ {p} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) d,
    Supported N (G : Set ExtOrd) p (render hp hb d)
  agreement : ∀ {p q} (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ)
    (hq : RespectsSemantics I.rows q) (hqb : ∀ d, q d ≤ θ) {γ}, γ ∈ G → γ ≤ θ →
    Agree p q γ → Agree (render hp hb) (render hq hqb) γ

variable {N G θ}

/-- Construct every proper scope on the actual boundary, then the full scope
through N-1. The two tall facets used by lifting are obtained from the completed
plan; neither is assumed to be the smaller original donor. -/
def build (n : ℕ) (hBA : B ≠ A) (hCA : C ≠ A) (hunion : A = B ∪ C)
    (hcard : A.card = n + 5) (hB : B.card = n + 4) (hC : C.card < n + 4)
    (hG : ∀ z ∈ G, SelfVis (n + 4) z) (hθ : SelfVis (n + 4) θ)
    (htθ : θ ≠ ⊤) (hθG : θ ∈ G) : Output I (n + 4) G θ := by
  let X := OrdinaryProperPredecessor.construct I hBA hCA (n + 4) G θ
    hunion hcard hG hθ htθ hθG
  refine {
    carrier := OrdinaryGlobalPredecessor.carrier I n X hcard
    rows := OrdinaryGlobalPredecessor.rows I n X hcard
    plan := OrdinaryGlobalPredecessor.plan I n X hcard
    consistent := OrdinaryGlobalPredecessor.consistent I n X hcard
    coded := OrdinaryGlobalPredecessor.coded I n X hcard
    original := OrdinaryGlobalPredecessor.original I n X hcard
    index := OrdinaryGlobalPredecessor.original_index I n X hcard
    row := OrdinaryGlobalPredecessor.original_row I n X hcard
    leftFace := OrdinaryGlobalPredecessor.leftFace I n X hcard hBA
    rightFace := OrdinaryGlobalPredecessor.rightFace I n X hcard hCA
    left_map := fun _ => rfl
    right_map := fun _ => rfl
    left_order := OrdinaryGlobalPredecessor.left_order I n X hcard hBA
    right_order := OrdinaryGlobalPredecessor.right_order I n X hcard hCA
    grade_bound := OrdinaryGlobalPredecessor.grade_bound I n X hcard
    full_below := ?_
    complete := fun J hJ hs => OrdinaryGlobalPredecessor.complete I n X hcard hJ
      (hs.imp id (by omega))
    proper_lift := fun _ _ => OrdinaryGlobalPredecessor.proper_lift I n X hcard
    lower_lift := fun _ _ hi hj h hg => OrdinaryGlobalPredecessor.lower_lift I n X hcard
      hi hj h (by omega)
    mute := OrdinaryGlobalPredecessor.nonprivate_mute I n X hcard hB hC
    classification := OrdinaryGlobalPredecessor.classification I n X hcard
    render := OrdinaryGlobalPredecessor.render I n X hcard htθ
    readback := OrdinaryGlobalPredecessor.readback I n X hcard hG hθ htθ
    lawful := OrdinaryGlobalPredecessor.lawful I n X hcard hG hθ htθ
    bound := OrdinaryGlobalPredecessor.bound I n X hcard hθ htθ
    support := OrdinaryGlobalPredecessor.supported I n X hcard hG htθ hθG
    agreement := ?_ }
  · intro d hd
    rcases OrdinaryGlobalPredecessor.coverage I n X hcard d with ⟨c, rfl⟩ | ⟨_, hg⟩
    · have hs : X.state.carrier.scope c = A := by
        simpa only [CellScheme.scope, CanonicalRecursiveInventory.boundary_cell] using hd
      exact (OrdinaryProperPredecessor.proper I X c hs).elim
    · omega
  · intro p q hp hb hq hqb γ hγ hγθ he
    exact OrdinaryGlobalPredecessor.agreement I n X hcard hG hθ htθ hp hb hq hqb hγ hγθ he

namespace Output
variable (O : Output I N G θ)

theorem shared (d : Cell I.common.scheme) :
    O.leftFace.map (I.shared.f d) = O.rightFace.map (I.shared.g d) := by
  rw [O.left_map, O.right_map, I.shared_cell]

theorem render_proper (htθ : θ ≠ ⊤) {p : Cell I.boundary → ExtOrd}
    (hp : RespectsSemantics I.rows p) (hb : ∀ d, p d ≤ θ) (d : Cell O.carrier) :
    O.render hp hb d ≠ ⊤ := ne_top_of_le_ne_top htθ (O.bound hp hb d)

theorem proper_scope_complete (T : Finset ι) (hT : T ∈ O.carrier.plan) (hTA : T ≠ A) :
    (ScopeBoundary.scheme O.carrier T hT).IsComplete := by
  intro J hJ
  have hm := Plan.mem_gradedPlan.mp hJ
  have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hm.1).2
  have hmem : J ∈ Plan.gradedPlan R := by
    rw [← O.plan]
    exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hm.1).1, hm.2⟩
  have hJA : J.1 ≠ A := by
    intro he
    exact hTA (Finset.Subset.antisymm (O.carrier.isPlan.subset_of_mem hT) (he ▸ hsub))
  obtain ⟨d, hd⟩ := O.complete J hmem (Or.inl hJA)
  have hs : O.carrier.scope d ⊆ T := by change (O.carrier.cell d).1 ⊆ T; rwa [hd]
  obtain ⟨e, he⟩ := ScopeBoundary.exhaustive O.carrier T hT hs
  exact ⟨e, (congrArg O.carrier.cell he).trans hd⟩

/-- Proper restrictions are bountiful at every grade, not just below N. Their
consistency and coding are the direct `ScopeBoundary` transports of the output. -/
theorem proper_scope_bountiful (T : Finset ι) (hT : T ∈ O.carrier.plan) (hTA : T ≠ A) :
    (ScopeBoundary.rows O.carrier T hT O.rows).IsBountiful := by
  intro CI BJ hCI hBJ h _ p q γ hp hq hγ hc
  have hi := Plan.mem_gradedPlan.mp hCI
  have hj := Plan.mem_gradedPlan.mp hBJ
  have hsub := Finset.mem_powerset.mp (Finset.mem_inter.mp hj.1).2
  have hJA : BJ.1 ≠ A := by
    intro he
    exact hTA (Finset.Subset.antisymm (O.carrier.isPlan.subset_of_mem hT) (he ▸ hsub))
  have hl := O.proper_lift CI BJ
    (by rw [← O.plan]; exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hi.1).1, hi.2⟩)
    (by rw [← O.plan]; exact Plan.mem_gradedPlan.mpr ⟨(Finset.mem_inter.mp hj.1).1, hj.2⟩) hJA h
  exact bountiful_of_equiv h h
    (ScopeBoundary.belowEquiv O.carrier T hT BJ hsub)
    (ScopeBoundary.belowEquiv O.carrier T hT CI (h.1.trans hsub)) (fun _ => rfl)
    (ScopeBoundary.respects_iff _ _ _ _ _ _) (ScopeBoundary.respects_iff _ _ _ _ _ _)
    hl rfl p q γ hp hq hγ hc

end Output
end
end VaughtConjecture.Knight.OrdinaryPredecessorSupply

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.OrdinaryReceivingAssembly
section _Consolidated_003

/-! # Constructed legal ordinary receiving carrier

Compose KVC's actual scope predecessor (`8ab4f5e`) with V-C's final pair
theorem (`4eb4e3e`) and the stage-correct weighted/apex installer. Neither
predecessor existence nor output bountifulness is an input. The input consists
of the two literal legal schemes, their attached plan, and reference data
whose face is that same literal overlap. The final threshold is at least four.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingAssembly
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open SourcePrefixRows OrbitPrefixSupport SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable {B T : Finset (Fin (n + 5))} {plan : Finset (Finset (Fin (n + 5)))}
variable (W : WholeDonorBoundary.Input Finset.univ B T plan nP (n + 4) (nP + 1))
variable (R : Ref I nP (n + 4) (n + 4) W.right W.left)
variable (hunion : (Finset.univ : Finset (Fin (n + 5))) = B ∪ T)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

include W in
theorem private_card : B.card = n + 4 :=
  OrdinaryFinalBountiful.card_S W.placeLeft W.imageLeft

include W in
theorem request_card : T.card = nP + 1 :=
  OrdinaryFinalBountiful.card_S W.placeRight W.imageRight

include W in
theorem private_ne : B ≠ Finset.univ := by
  intro he
  have h := private_card W
  rw [he, Finset.card_univ, Fintype.card_fin] at h
  omega

include R in
theorem request_ne : T ≠ Finset.univ := by
  intro he
  have h := request_card W
  rw [he, Finset.card_univ, Fintype.card_fin] at h
  have := R.arity_lt
  omega

abbrev grid : Finset ExtOrd :=
  PairedSlotComparison.sourceGrid (n + 4) (Fintype.card (Field W.right W.left))

abbrev ceiling : ExtOrd := CanonicalFieldLayer.ceiling (n + 4) (Field W.right W.left)

/-- The global predecessor is built on the given literal boundary. -/
def predecessor : OrdinaryPredecessorSupply.Output W (n + 4) (grid W) (ceiling W) :=
  OrdinaryPredecessorSupply.build W n (private_ne W) (request_ne W R) hunion
    (Finset.card_fin _) (private_card W) ((request_card W) ▸ R.arity_lt)
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl))
    (ofOrd_ne_top _) (PairedSlotComparison.sourceGrid_endpoint le_rfl)

abbrev lower (a : OrdinaryFinalCatalogue.Member R) : Cell (predecessor W R hunion).carrier →
    ExtOrd :=
  (predecessor W R hunion).render
    (OrdinaryReceivingSources.boundary_lawful W R hface a)
    (OrdinaryReceivingSources.boundary_bound W R hface a)

theorem lower_private (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.left.scheme) :
    lower W R hunion hface a ((predecessor W R hunion).leftFace.map d) = a.val (.priv d) := by
  exact (congrArg (lower W R hunion hface a)
    ((predecessor W R hunion).left_map d)).trans
      (((predecessor W R hunion).readback _ _ _).trans
        (OrdinaryReceivingSources.boundary_private W R a d))

theorem lower_request (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.right.scheme) :
    lower W R hunion hface a ((predecessor W R hunion).rightFace.map d) = a.val (.req d) := by
  exact (congrArg (lower W R hunion hface a)
    ((predecessor W R hunion).right_map d)).trans
      (((predecessor W R hunion).readback _ _ _).trans
        (OrdinaryReceivingSources.boundary_request W R hface a d))

/-- All final sources use the same fixed grid and ceiling on the same predecessor. -/
def input : FinalGateLayer.Input (predecessor W R hunion).carrier (n + 4)
    (Field W.right W.left) (OrdinaryFinalCatalogue.Member R) := by
  let O := predecessor W R hunion
  refine OrdinaryFinalCatalogue.install R O.rows (by simp) ?_
    (lower W R hunion hface) (fun a => (O.lawful _ _).toBelow _) (fun a d _ => O.bound _ _ d) ?_
  · intro d hd
    have hs : O.carrier.scope d = Finset.univ :=
      Finset.Subset.antisymm (Finset.subset_univ _) hd.1
    exact (not_le_of_gt (O.full_below d hs)) hd.2
  · intro a b h hh hab d _
    exact O.agreement _ _ _ _ hh (CanonicalFieldLayer.grid_bound _ _ hh)
      (OrdinaryReceivingSources.boundary_agreement W R hface hab) d

theorem lower_support (a : OrdinaryFinalCatalogue.Member R)
    (d : Cell (predecessor W R hunion).carrier) :
    Supported (n + 4) ((grid W) : Set ExtOrd) a.val (lower W R hunion hface a d) :=
  ((predecessor W R hunion).support _ _ d).substitute
    (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
    (OrdinaryReceivingSources.boundary_support W R hface a _)

/-- New owners have own-grade short rows; every argument of any other owner
is an original field. This derives the decoder's long-row alternative. -/
theorem owners (a : OrdinaryFinalCatalogue.Member R)
    (c : (predecessor W R hunion).carrier.below (Finset.univ, n + 4)) :
    (∀ d, Short ((predecessor W R hunion).carrier.grade c.1)
      ((predecessor W R hunion).rows.E c.1 d)) ∨
    (∀ d : (predecessor W R hunion).carrier.below
        ((predecessor W R hunion).carrier.cell c.1),
      ∃ f : Field W.right W.left, lower W R hunion hface a d.1 = a.val f) := by
  rcases (predecessor W R hunion).classification c.1 with hs | ho
  · exact Or.inl hs
  · right
    intro d
    obtain ⟨x, hx⟩ := ho d
    obtain ⟨f, hf⟩ := OrdinaryReceivingSources.boundary_field W R hface a x
    refine ⟨f, ?_⟩
    rw [← hx]
    exact ((predecessor W R hunion).readback _ _ x).trans hf

theorem predecessor_lift (CI BJ : Finset (Fin (n + 5)) × ℕ)
    (hi : CI ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (hj : BJ ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (h : GradedLe CI BJ) (hne : ¬ GradedLe (Finset.univ, n + 4) BJ) :
    CoatomBoundaryExtension.CappedLift (predecessor W R hunion).rows h := by
  rw [(predecessor W R hunion).plan] at hi hj
  by_cases hs : BJ.1 = Finset.univ
  · exact (predecessor W R hunion).lower_lift CI BJ hi hj h (by
      by_contra hn
      exact hne ⟨hs ▸ Finset.Subset.refl _, by omega⟩)
  · exact (predecessor W R hunion).proper_lift CI BJ hi hj hs h

/-- Exhaustive final-layer lifting, with the predecessor clauses discharged. -/
theorem bountiful : (input W R hunion hface).rows.IsBountiful :=
  OrdinaryFinalBountiful.bountiful R (input W R hunion hface) W.placeLeft W.imageLeft
    (predecessor W R hunion).leftFace (fun _ _ => rfl) rfl rfl
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (lower_private W R hunion hface) (Finset.card_fin _)
    (predecessor W R hunion).mute (predecessor_lift W R hunion)

theorem complete_before_final (J : Finset (Fin (n + 5)) × ℕ)
    (hJ : J ∈ Plan.gradedPlan (predecessor W R hunion).carrier.plan)
    (hg : J.2 ≤ n + 4) (hne : J ≠ (Finset.univ, n + 4)) :
    ∃ d, (predecessor W R hunion).carrier.cell d = J := by
  apply (predecessor W R hunion).complete J
  · rwa [(predecessor W R hunion).plan] at hJ
  · by_cases hs : J.1 = Finset.univ
    · right
      by_contra hn
      exact hne (Prod.ext hs (by omega))
    · exact Or.inl hs

/-- The complete coded legal scheme, including its mute full-grade apex. -/
def semScheme : SemScheme (n + 5) :=
  OrdinaryFinalInstallation.semScheme R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (predecessor W R hunion).consistent
    (predecessor W R hunion).coded (bountiful W R hunion hface)
    (complete_before_final W R hunion) (fun _ _ => rfl) rfl
    (fun a d _ => lower_support W R hunion hface a d)

end
end VaughtConjecture.Knight.OrdinaryReceivingAssembly

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OrdinaryReceivingProbe
section _Consolidated_004

/-! # The installed ordinary receiving probe and its selected display

Both input semantic schemes are literal ordered restrictions of the constructed
legal carrier. Its selected display retains both inputs, keeps a named grade-N
gate top, and satisfies the stage bound at every auxiliary. Every lawful whole
section retaining the private labels and that gate's positivity reads the
donor back below the actual cut. Model realization is deliberately separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingProbe
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open OrdinaryReceivingAssembly
noncomputable section

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable {B T : Finset (Fin (n + 5))} {plan : Finset (Finset (Fin (n + 5)))}
variable (W : WholeDonorBoundary.Input Finset.univ B T plan nP (n + 4) (nP + 1))
variable (R : Ref I nP (n + 4) (n + 4) W.right W.left)
variable (hunion : (Finset.univ : Finset (Fin (n + 5))) = B ∪ T)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

abbrev privateFace : ExactSemanticFace W.leftRows (semScheme W R hunion hface).rows :=
  OrdinaryFinalInstallation.originalFace R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.left W.placeLeft W.imageLeft (private_ne W)
    (predecessor W R hunion).leftFace

abbrev requestFace : ExactSemanticFace W.rightRows (semScheme W R hunion hface).rows :=
  OrdinaryFinalInstallation.originalFace R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.right W.placeRight W.imageRight (request_ne W R)
    (predecessor W R hunion).rightFace

theorem private_order : StrictMono (privateFace W R hunion hface).map :=
  OrdinaryFinalInstallation.originalFace_order R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.left W.placeLeft W.imageLeft (private_ne W)
    (predecessor W R hunion).leftFace (predecessor W R hunion).left_order

theorem request_order : StrictMono (requestFace W R hunion hface).map :=
  OrdinaryFinalInstallation.originalFace_order R (input W R hunion hface)
    (predecessor W R hunion).grade_bound W.right W.placeRight W.imageRight (request_ne W R)
    (predecessor W R hunion).rightFace (predecessor W R hunion).right_order

theorem private_plan : Plan.restrictPlan (semScheme W R hunion hface).scheme.plan B =
    W.left.scheme.plan.image (Finset.image W.placeLeft) := by
  change Plan.restrictPlan (predecessor W R hunion).carrier.plan B = _
  rw [(predecessor W R hunion).plan]
  exact W.planLeft

theorem request_plan : Plan.restrictPlan (semScheme W R hunion hface).scheme.plan T =
    W.right.scheme.plan.image (Finset.image W.placeRight) := by
  change Plan.restrictPlan (predecessor W R hunion).carrier.plan T = _
  rw [(predecessor W R hunion).plan]
  exact W.planRight

theorem private_visible : Finset.univ.image W.placeLeft ∈
    (semScheme W R hunion hface).scheme.plan :=
  OrderedFaceRestriction.visible W.left _ W.placeLeft W.imageLeft
    (private_plan W R hunion hface)

theorem request_visible : Finset.univ.image W.placeRight ∈
    (semScheme W R hunion hface).scheme.plan :=
  OrderedFaceRestriction.visible W.right _ W.placeRight W.imageRight
    (request_plan W R hunion hface)

/-- Ordered exact semantic faces identify the restriction as a semantic scheme,
including every row, not just its cell inventory. -/
theorem restrict_of_ordered_face {m k : ℕ} (P : SemScheme m) (S : SemScheme k)
    (f : Fin m ↪ Fin k) {U : Finset (Fin k)} (hf : Finset.univ.image f = U)
    (E : ExactSemanticFace (PointImageSemantics.rows P.scheme f hf P.rows) S.rows)
    (ho : StrictMono E.map)
    (hp : Plan.restrictPlan S.scheme.plan U = P.scheme.plan.image (Finset.image f)) :
    S.restrictFace f (OrderedFaceRestriction.visible P S.scheme f hf hp) = P := by
  have he := OrderedFaceRestriction.scheme_eq P S.scheme S.rows f hf E ho hp
  refine SemScheme.ext_of_components (congrArg CellScheme.plan he)
    (OrderedFaceRestriction.card_face P S.scheme S.rows f hf E ho hp)
    (fun c => CellScheme.cell_cast_of_eq he c) (fun c d => ?_)
  exact OrderedFaceRestriction.row_eq P S.scheme S.rows f hf E ho hp c d

theorem private_restrict : (semScheme W R hunion hface).restrictFace W.placeLeft
    (private_visible W R hunion hface) = W.left :=
  restrict_of_ordered_face W.left _ W.placeLeft W.imageLeft (privateFace W R hunion hface)
    (private_order W R hunion hface) (private_plan W R hunion hface)

theorem request_restrict : (semScheme W R hunion hface).restrictFace W.placeRight
    (request_visible W R hunion hface) = W.right :=
  restrict_of_ordered_face W.right _ W.placeRight W.imageRight (requestFace W R hunion hface)
    (request_order W R hunion hface) (request_plan W R hunion hface)

/-- The cell map of the literal private restriction is the installed private map. -/
theorem private_toCell (d : Cell W.left.scheme) :
    CellScheme.restrictFace.toCell (semScheme W R hunion hface).scheme W.placeLeft
      (private_visible W R hunion hface)
      (SemScheme.castCell (private_restrict W R hunion hface).symm d) =
        (privateFace W R hunion hface).map d :=
  OrderedFaceRestriction.toCell_eq W.left _ _ W.placeLeft W.imageLeft
    (privateFace W R hunion hface) (private_order W R hunion hface)
    (private_plan W R hunion hface) d

/-- The donor restriction uses the actual installed map, also for noninitial faces. -/
theorem request_toCell (d : Cell W.right.scheme) :
    CellScheme.restrictFace.toCell (semScheme W R hunion hface).scheme W.placeRight
      (request_visible W R hunion hface)
      (SemScheme.castCell (request_restrict W R hunion hface).symm d) =
        (requestFace W R hunion hface).map d :=
  OrderedFaceRestriction.toCell_eq W.right _ _ W.placeRight W.imageRight
    (requestFace W R hunion hface) (request_order W R hunion hface)
    (request_plan W R hunion hface) d

abbrev gate (a : OrdinaryFinalCatalogue.Member R) :
    Cell (semScheme W R hunion hface).scheme :=
  OrdinaryFinalInstallation.marked R (input W R hunion hface) a

abbrev apex : Cell (semScheme W R hunion hface).scheme :=
  FinalGateApex.apex (input W R hunion hface) (Finset.card_fin _)

theorem gate_grade (a : OrdinaryFinalCatalogue.Member R) :
    (semScheme W R hunion hface).scheme.grade (gate W R hunion hface a) = n + 4 := by
  exact congrArg Prod.snd
    ((FinalGateApex.old_index (input W R hunion hface) (Finset.card_fin _)
      ((input W R hunion hface).added a true)).trans
        ((input W R hunion hface).added_index a true))

/-- The model's bottom-pattern test needs a lawful raw display, not a stage type. -/
theorem exists_raw_display :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (semScheme W R hunion hface).scheme → ExtOrd),
      RespectsSemantics (semScheme W R hunion hface).rows r ∧
      (∀ d, r ((requestFace W R hunion hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace W R hunion hface).map d) = R.vact d) ∧
      r (gate W R hunion hface a) = ⊤ ∧ r (apex W R hunion hface) = ⊥ :=
  OrdinaryFinalInstallation.exists_installed_raw_display R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (fun _ _ => rfl) rfl
    (fun _ hz => CanonicalFieldLayer.grid_short _ _ hz)
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (lower_request W R hunion hface) (lower_private W R hunion hface)

/-- A lawful selected display with literal original labels, a top marked gate,
a bottom apex and stage bounds at every physical auxiliary. -/
theorem exists_display (α : LimitStage)
    (hP : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hC : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (semScheme W R hunion hface).scheme → ExtOrd),
      RespectsSemantics (semScheme W R hunion hface).rows r ∧
      (∀ d, r d < ofOrd α.1 ∨ r d = ⊤) ∧
      (∀ d, r ((requestFace W R hunion hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace W R hunion hface).map d) = R.vact d) ∧
      r (gate W R hunion hface a) = ⊤ ∧ r (apex W R hunion hface) = ⊥ :=
  OrdinaryFinalInstallation.exists_installed_display R (input W R hunion hface)
    (predecessor W R hunion).grade_bound α hP hC (fun _ _ => rfl) rfl
    (fun _ hz => CanonicalFieldLayer.grid_short _ _ hz)
    (fun a d _ => lower_support W R hunion hface a d) (owners W R hunion hface)
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (lower_request W R hunion hface) (lower_private W R hunion hface)

/-- Arbitrary lawful physical sections: no chart, admission, synchronization
or selected-family coverage is supplied by the caller. -/
theorem capped_readback {q : Cell (semScheme W R hunion hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme W R hunion hface).rows q)
    (hretain : ∀ d, q ((privateFace W R hunion hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R) (hgate : q (gate W R hunion hface a) ≠ ⊥)
    (d : Cell W.right.scheme) :
    min (q ((requestFace W R hunion hface).map d)) (R.cut R.vactL) =
      min (R.p d) (R.cut R.vactL) :=
  OrdinaryFinalInstallation.capped_readback R (input W R hunion hface)
    (predecessor W R hunion).grade_bound (fun _ _ => rfl) rfl
    (predecessor W R hunion).rightFace.map (predecessor W R hunion).leftFace.map
    (fun d => congrArg Prod.snd ((predecessor W R hunion).rightFace.index d))
    (fun d => congrArg Prod.snd ((predecessor W R hunion).leftFace.index d))
    (lower_request W R hunion hface) (lower_private W R hunion hface) hq hretain a hgate d

theorem readback_below {q : Cell (semScheme W R hunion hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme W R hunion hface).rows q)
    (hretain : ∀ d, q ((privateFace W R hunion hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R) (hgate : q (gate W R hunion hface a) ≠ ⊥)
    {δ : ExtOrd} (hδ : δ ≤ R.cut R.vactL) (d : Cell W.right.scheme) :
    min (q ((requestFace W R hunion hface).map d)) δ = min (R.p d) δ :=
  GradeTailRestoration.cap_below (capped_readback W R hunion hface hq hretain a hgate d) hδ

/-- The selected type has both literal ordered input types as restrictions.
The preceding display theorem also records the named gate and mute apex. -/
theorem exists_selected_type (α : LimitStage)
    (hP : ∀ d, R.p d < ofOrd α.1 ∨ R.p d = ⊤)
    (hC : ∀ d, R.vact d < ofOrd α.1 ∨ R.vact d = ⊤) :
    ∃ t : S α.1 (n + 5), t.scheme = semScheme W R hunion hface ∧
      typeMap W.placeRight t = some (⟨W.right, R.p, hP, R.p_respects⟩ : S α.1 (nP + 1)) ∧
      typeMap W.placeLeft t = some (⟨W.left, R.vact, hC, R.vact_respects⟩ : S α.1 (n + 4)) ∧
      ∃ g : Cell t.scheme.scheme, t.scheme.scheme.grade g = n + 4 ∧ t.label g = ⊤ := by
  obtain ⟨a, r, hr, hb, hp, hc, hg, -⟩ := exists_display W R hunion hface α
    (fun d hd => (hP d).resolve_right hd) (fun d hd => (hC d).resolve_right hd)
  let t : S α.1 (n + 5) := ⟨semScheme W R hunion hface, r, hb, hr⟩
  refine ⟨t, rfl, ?_, ?_, gate W R hunion hface a, gate_grade W R hunion hface a, hg⟩
  · exact typeMap_of_pointImage_face t ⟨W.right, R.p, hP, R.p_respects⟩
      W.placeRight W.imageRight (requestFace W R hunion hface)
      (request_order W R hunion hface) (request_plan W R hunion hface) hp
  · exact typeMap_of_pointImage_face t ⟨W.left, R.vact, hC, R.vact_respects⟩
      W.placeLeft W.imageLeft (privateFace W R hunion hface)
      (private_order W R hunion hface) (private_plan W R hunion hface) hc

end
end VaughtConjecture.Knight.OrdinaryReceivingProbe

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.WholeDonorAttachedPredecessor
section _Consolidated_005

/-! # Feeding literal input attachment into the checked predecessor

This is only the input adapter. It leaves the predecessor constructor and
the final receiving catalogue/installation unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorAttachment
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {n k : ℕ} (e : Fin n ↪ Fin (k + 4))
variable (P : SemScheme (k + 4)) (D : SemScheme (n + 1)) (Q : SemScheme n)
variable (hp : Finset.univ.image e ∈ P.scheme.plan)
variable (hd : Finset.univ.image Fin.castSuccEmb ∈ D.scheme.plan)
variable (hpr : P.restrictFace e hp = Q) (hdr : D.restrictFace Fin.castSuccEmb hd = Q)
variable (hsmall : n + 1 < k + 4)
variable {G : Finset ExtOrd} {θ : ExtOrd}
variable (hG : ∀ z ∈ G, SelfVis (k + 4) z) (hθ : SelfVis (k + 4) θ)
variable (htθ : θ ≠ ⊤) (hθG : θ ∈ G)

/-- No attached plan, geometry, occurrence inventory, or local lifting is
supplied: the literal schemes and common root construct all of those inputs. -/
def predecessor : OrdinaryPredecessorSupply.Output (input e P D Q hp hd hpr hdr) (k + 4) G θ :=
  OrdinaryPredecessorSupply.build (input e P D Q hp hd hpr hdr) k private_proper
    (donor_proper e hsmall) (union e) (Finset.card_fin _) private_card
    ((donor_card e).trans_lt hsmall) hG hθ htθ hθG

end
end VaughtConjecture.Knight.WholeDonorAttachment

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.OrdinaryAttachedReceiving
section _Consolidated_006

/-! # The legal ordinary receiver from literal common-face reference data

KVC's attachment (`daefcbe`) supplies the input plan, occurrences and union.
V-C's literal `commonFace` receipt supplies the catalogue face identification.
Thus the probe requires no attached-plan or shared-source premise from the
model consumer. Its remaining inputs are the actual two schemes, their literal
root restrictions and the acquired reference data. Model realization is separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryAttachedReceiving
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CellScheme.restrictFace SemSchemeBoundaryInput
noncomputable section

private theorem faceMap_cast {m k : ℕ} (D : SemScheme k) (Q : SemScheme m)
    (f : Fin m ↪ Fin k) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (he : D.restrictFace f hv = Q) (d : Cell Q.scheme) :
    faceMap D Q f hv he d = toCell D.scheme f hv (SemScheme.castCell he.symm d) := by
  subst Q
  rfl

private theorem common_alignment {m N : ℕ} (C : SemScheme N) (P : SemScheme (m + 1))
    (Q : SemScheme m) (e : Fin m ↪ Fin N)
    (hvC : Finset.univ.image e ∈ C.scheme.plan)
    (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
    (hC : C.restrictFace e hvC = Q) (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
    {AP : Finset (Fin (m + 1))} {AC : Finset (Fin N)} {k : ℕ}
    (φ : P.scheme.below (AP, k) ≃ C.scheme.below (AC, k))
    (hAP : AP = Finset.univ.image Fin.castSuccEmb) (hAC : AC = Finset.univ.image e)
    (hk : k = m) (hφ : HEq φ (commonFace Fin.castSuccEmb hvP hP e hvC hC m))
    (i : Cell Q.scheme) :
    ∃ d : P.scheme.below (AP, k),
      d.1 = faceMap P Q Fin.castSuccEmb hvP hP i ∧
      (φ d).1 = faceMap C Q e hvC hC i := by
  subst AP AC k
  have he : φ = commonFace Fin.castSuccEmb hvP hP e hvC hC m := eq_of_heq hφ
  subst φ
  let q : Q.scheme.below (Finset.univ, m) := ⟨i, Finset.subset_univ _, gradeC_le i⟩
  let d := bP Fin.castSuccEmb hvP m (castBelow hP.symm (Finset.univ, m) q)
  refine ⟨d, ?_, ?_⟩
  · change toCell P.scheme Fin.castSuccEmb hvP
      (castBelow hP.symm (Finset.univ, m) q).1 = _
    rw [castBelow_val]
    exact (faceMap_cast P Q Fin.castSuccEmb hvP hP i).symm
  · rw [commonFace_apply, Equiv.symm_apply_apply, castBelow_castBelow_symm]
    change toCell C.scheme e hvC (castBelow hC.symm (Finset.univ, m) q).1 = _
    rw [castBelow_val]
    exact (faceMap_cast C Q e hvC hC i).symm

variable {I : Type*} [Fintype I] {nP n : ℕ}
variable (C : SemScheme (n + 4)) (P : SemScheme (nP + 1)) (Q : SemScheme nP)
variable (e : Fin nP ↪ Fin (n + 4))
variable (hvC : Finset.univ.image e ∈ C.scheme.plan)
variable (hvP : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.plan)
variable (hC : C.restrictFace e hvC = Q) (hP : P.restrictFace Fin.castSuccEmb hvP = Q)
variable (R : Ref I nP (n + 4) (n + 4) P C)
variable (hA : R.A = Finset.univ.image Fin.castSuccEmb) (hA' : R.A' = Finset.univ.image e)
variable (hK : R.KA = nP)
variable (hface : HEq R.face (commonFace Fin.castSuccEmb hvP hP e hvC hC nP))

abbrev boundary := WholeDonorAttachment.input e C P Q hvC hvP hC hP

include hA hA' hK hface in
/-- The source-face equation is derived from the literal reference identification. -/
theorem alignment (i : Cell Q.scheme) :
    ∃ d : P.scheme.below (R.A, R.KA),
      d.1 = (boundary C P Q e hvC hvP hC hP).shared.g i ∧
      (R.face d).1 = (boundary C P Q e hvC hvP hC hP).shared.f i :=
  common_alignment C P Q e hvC hvP hC hP R.face hA hA' hK hface i

local notation "W" => boundary C P Q e hvC hvP hC hP
local notation "hf" => alignment C P Q e hvC hvP hC hP R hA hA' hK hface

/-- The complete legal scheme is constructed from the literal reference context. -/
abbrev semScheme : SemScheme (n + 5) :=
  OrdinaryReceivingAssembly.semScheme W R (WholeDonorAttachment.union e) hf

abbrev privateFace := OrdinaryReceivingProbe.privateFace W R (WholeDonorAttachment.union e) hf
abbrev requestFace := OrdinaryReceivingProbe.requestFace W R (WholeDonorAttachment.union e) hf
abbrev gate := OrdinaryReceivingProbe.gate W R (WholeDonorAttachment.union e) hf

theorem private_visible : Finset.univ.image Fin.castSuccEmb ∈
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.plan :=
  OrdinaryReceivingProbe.private_visible W R (WholeDonorAttachment.union e) hf

theorem request_visible : Finset.univ.image (onePointProj e) ∈
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.plan :=
  OrdinaryReceivingProbe.request_visible W R (WholeDonorAttachment.union e) hf

theorem private_restrict :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).restrictFace Fin.castSuccEmb
      (private_visible C P Q e hvC hvP hC hP R hA hA' hK hface) = C :=
  OrdinaryReceivingProbe.private_restrict W R (WholeDonorAttachment.union e) hf

theorem request_restrict :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).restrictFace (onePointProj e)
      (request_visible C P Q e hvC hvP hC hP R hA hA' hK hface) = P :=
  OrdinaryReceivingProbe.request_restrict W R (WholeDonorAttachment.union e) hf

/-- Literal restriction transports use exactly the installed private occurrences. -/
theorem private_toCell (d : Cell C.scheme) :
    toCell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme Fin.castSuccEmb
      (private_visible C P Q e hvC hvP hC hP R hA hA' hK hface)
      (SemScheme.castCell (private_restrict C P Q e hvC hvP hC hP R hA hA' hK hface).symm d) =
        (privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d :=
  OrdinaryReceivingProbe.private_toCell W R (WholeDonorAttachment.union e) hf d

/-- The donor map also agrees literally, without an initial-segment assumption. -/
theorem request_toCell (d : Cell P.scheme) :
    toCell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme (onePointProj e)
      (request_visible C P Q e hvC hvP hC hP R hA hA' hK hface)
      (SemScheme.castCell (request_restrict C P Q e hvC hvP hC hP R hA hA' hK hface).symm d) =
        (requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d :=
  OrdinaryReceivingProbe.request_toCell W R (WholeDonorAttachment.union e) hf d

theorem gate_grade (a : OrdinaryFinalCatalogue.Member R) :
    (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme.grade
      (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = n + 4 :=
  OrdinaryReceivingProbe.gate_grade W R (WholeDonorAttachment.union e) hf a

/-- A raw lawful bottom-pattern witness with literal inputs and a named top gate. -/
theorem exists_raw_display :
    ∃ (a : OrdinaryFinalCatalogue.Member R)
      (r : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd),
      RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows r ∧
      (∀ d, r ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d) ∧
      r (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = ⊤ := by
  obtain ⟨a, r, hr, hp, hc, hg, -⟩ := OrdinaryReceivingProbe.exists_raw_display W R
    (WholeDonorAttachment.union e) hf
  exact ⟨a, r, hr, hp, hc, hg⟩

/-- Selected labels remain literal, and the positive pattern has a named grade-N gate. -/
theorem exists_display (α : LimitStage)
    (hpb : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hcb : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1) :
    ∃ (a : OrdinaryFinalCatalogue.Member R)
      (r : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd),
      RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows r ∧
      (∀ d, r d < ofOrd α.1 ∨ r d = ⊤) ∧
      (∀ d, r ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.p d) ∧
      (∀ d, r ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d) ∧
      r (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) = ⊤ := by
  obtain ⟨a, r, hr, hb, hp, hc, hg, -⟩ := OrdinaryReceivingProbe.exists_display W R
    (WholeDonorAttachment.union e) hf α hpb hcb
  exact ⟨a, r, hr, hb, hp, hc, hg⟩

/-- The model consumer only needs actual private retention and one positive gate. -/
theorem readback_below
    {q : Cell (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).scheme → ExtOrd}
    (hq : RespectsSemantics (semScheme C P Q e hvC hvP hC hP R hA hA' hK hface).rows q)
    (hretain : ∀ d,
      q ((privateFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d) = R.vact d)
    (a : OrdinaryFinalCatalogue.Member R)
    (hg : q (gate C P Q e hvC hvP hC hP R hA hA' hK hface a) ≠ ⊥)
    {δ : ExtOrd} (hδ : δ ≤ R.cut R.vactL) (d : Cell P.scheme) :
    min (q ((requestFace C P Q e hvC hvP hC hP R hA hA' hK hface).map d)) δ =
      min (R.p d) δ :=
  OrdinaryReceivingProbe.readback_below W R (WholeDonorAttachment.union e) hf
    hq hretain a hg hδ d

end
end VaughtConjecture.Knight.OrdinaryAttachedReceiving

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.OrdinaryFiniteCutReceiving
section _Consolidated_007

/-! # Finite-cut receiving in a model

The model application of the constructed ordinary receiving probe (the reviewer's integration
checkpoint `6c9493d`, `OrdinaryAttachedReceiving`): **every model satisfies finite-cut receiving**
(`finiteCutReceiving`). One-block readback and the descriptive-set-theoretic consequences remain
in the compatibility/application module `OrdinaryModelReceiving`.

The namespace is unchanged so existing receiving clients retain their theorem names.

The steps, over a realized root `t ↦ p`, a legal one-point candidate `q` over `p` and a requested
proper cutoff `δ = ofOrd ν`:

1. **Reference acquisition above the cutoff and above the threshold floor `3`**
   (`exists_ref_above_cut_min`): an actual private context `u ↦ p₀` of arity `N ≥ 4` containing
   the root literally (`C.proj_ctx`), with the ordinary reference data `Rf`, its literal receipts
   (`J = N`, the block map, the faces, `KA = n`, the literal common face) and `δ < β`, `β` the
   actual cut.
2. **The legal probe** `D := OrdinaryAttachedReceiving.semScheme …`, whose private restriction
   along `Fin.castSuccEmb` is literally `p₀`'s scheme (`private_restrict`), so `D` extends the
   domain of `p₀`; its selected display `r` retains both input labellings and has a named
   grade-`N` gate at `⊤` (`exists_raw_display`); no auxiliary stage bound is needed.
3. **The model's prescribed-bottom-pattern clause** over the private tuple `u` realizes an actual
   coface `q₁` of `p₀` on the scheme `D` with the bottom pattern of `r` on the cells of grade
   `≤ N`.  The gate has grade `N`, so it lies inside the clause's test, and its value in `q₁` is
   nonbottom; `q₁` retains the private labels literally (it is a coface of `p₀`).
4. **Arbitrary-section capped readback** (`readback_below`): `q₁` agrees with the candidate on
   every donor cell below the actual cut, hence below `δ`.
5. **Restriction to the donor face** along `onePointProj e`: the donor tuple of `u ⌢ y` is the
   root tuple with the fresh point (`onePointProj_trans_snoc`), the model's exact parent
   consistency labels it with the restricted type, whose scheme is literally the candidate's
   (`request_restrict`) and whose labels are the installed donor occurrences (`request_toCell`).

No probe-existence interface is introduced: the probe is the constructed scheme, and the model
supplies the coface.  The conclusion is capped agreement, not literal donor tops.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.OrdinaryModelReceiving

open TypeTower StageType KnightRealization Value ExtOrd CappedDonor AmalgamationPlan

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- Two stage types with equal domains and labels agreeing through `castCell` are equal
(the statement of `ReadbackReceiver`'s `StageType.ext_of_label`, restated here to keep that
module's imports out of this one). -/
theorem ext_of_label {n : ℕ} {t₁ t₂ : S α.1 n} (hs : t₁.scheme = t₂.scheme)
    (hl : ∀ i, t₁.label i = t₂.label (SemScheme.castCell hs i)) : t₁ = t₂ := by
  obtain ⟨s₂, l₂, hb₂, hr₂⟩ := t₂
  dsimp only at hs
  subst hs
  exact StageType.ext rfl (heq_of_eq (funext fun i => hl i))

/-- Lawfulness transports along an equality of schemes. -/
theorem respects_of_scheme_eq {n : ℕ} {X : SemScheme n} (t : S α.1 n) (h : t.scheme = X) :
    RespectsSemantics X.rows (fun c => t.label (SemScheme.castCell h.symm c)) := by
  obtain ⟨s, l, hb, hr⟩ := t
  dsimp only at h
  subst h
  exact hr

/-- Equal caps at a proper cutoff give equal strict truncations at that cutoff. -/
theorem truncExt_eq_of_min_eq {β : Ordinal.{0}} {x y : ExtOrd}
    (h : min x (ofOrd β) = min y (ofOrd β)) : truncExt β x = truncExt β y :=
  min_eq_min_iff_truncExt_eq.mp h

/-- **Finite-cut receiving from acquired reference data.**  Over a realized root `t ↦ p`, a
candidate `q` on `n + 1` points (its coface relation to `p` is carried by the face receipts and
is not assumed separately), and an actual private context `u ↦ p₀` of arity `J = N ≥ 4` containing
the root along `e`, with ordinary reference data `Rf` for `q`'s scheme over `p₀`'s scheme and
its literal receipts, every cutoff `δ` at most the actual cut is received: some actual coface of
`p` on `q`'s scheme agrees with `q` below `δ`. -/
theorem fc_of_reference (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hp : R.eval t = some p) (q : S α.1 (n + 1))
    {I : Type*} [Fintype I] {N J : ℕ} (hJ : J = N) (hN : 4 ≤ N)
    {u : Fin J ↪ M} {p₀ : S α.1 J} (hu : R.eval u = some p₀)
    (e : Fin n ↪ Fin J) (hut : e.trans u = t)
    (Rf : Ref I n N J q.scheme p₀.scheme) (hRp : Rf.p = q.label) (hRv : Rf.vact = p₀.label)
    (hK : Rf.KA = n) (hA' : Rf.A' = Finset.univ.image e)
    (hA : Rf.A = Finset.univ.image Fin.castSuccEmb)
    (hface : ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image e ∈ p₀.scheme.scheme.plan)
      (hC : p₀.scheme.restrictFace e hvC = p.scheme),
      HEq Rf.face (commonFace Fin.castSuccEmb hvP hP e hvC hC n))
    {δ : ExtOrd} (hδ : δ ≤ Rf.cut Rf.vactL) :
    ∃ (y : M) (hy : y ∉ Set.range t) (q' : S α.1 (n + 1)), R.eval (snoc t y hy) = some q' ∧
      ∃ h : q'.scheme = q.scheme,
        ∀ d, min (q'.label d) δ = min (q.label (SemScheme.castCell h d)) δ := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 4 := ⟨N - 4, by omega⟩
  subst hJ
  subst hut
  obtain ⟨hvP, hP, hvC, hC, hface⟩ := hface
  -- the legal probe and its exact faces
  let D : SemScheme (k + 5) :=
    OrdinaryAttachedReceiving.semScheme p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf hA hA' hK
      hface
  have hvis := OrdinaryAttachedReceiving.private_visible p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hres := OrdinaryAttachedReceiving.private_restrict p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hD : ExtendsDomain p₀ D := ⟨hvis, hres⟩
  -- A raw lawful display suffices for the prescribed-bottom-pattern clause.
  obtain ⟨a, r, hr, -, hrv, hg⟩ := OrdinaryAttachedReceiving.exists_raw_display p₀.scheme q.scheme
    p.scheme e hvC hvP hC hP Rf hA hA' hK hface
  -- the model's prescribed-bottom-pattern clause over the private tuple
  obtain ⟨y, hy, q₁, ⟨h₁, hpat⟩, hcof, hev⟩ := hM.bottomPattern u p₀ hu D hD r hr (fun d => by
    rw [ExtendsDomain.cellOf]
    rw [OrdinaryAttachedReceiving.private_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface d, hrv d, hRv])
  -- the realized section on the probe
  let qq : Cell D.scheme → ExtOrd := fun c => q₁.label (SemScheme.castCell h₁.symm c)
  have hqq : RespectsSemantics D.rows qq := respects_of_scheme_eq q₁ h₁
  let t' : S α.1 (k + 5) := ⟨D, qq, fun c => q₁.label_bound _, hqq⟩
  have ht' : q₁ = t' := ext_of_label h₁ (fun i => rfl)
  rw [ht'] at hcof hev
  -- literal private retention
  have hretain : ∀ d, qq ((OrdinaryAttachedReceiving.privateFace p₀.scheme q.scheme p.scheme e
      hvC hvP hC hP Rf hA hA' hK hface).map d) = Rf.vact d := by
    intro d
    have key := (typeMap_eq_some_iff_labels Fin.castSuccEmb t' p₀ hvis hres).mp hcof
      (SemScheme.castCell hres.symm d)
    rw [OrdinaryAttachedReceiving.private_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface d] at key
    rw [hRv]
    exact key
  -- the gate is inside the bottom-pattern test and stays positive
  have hgate : qq (OrdinaryAttachedReceiving.gate p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface a) ≠ ⊥ := by
    intro hb
    have := (hpat ⟨_, Finset.subset_univ _, (OrdinaryAttachedReceiving.gate_grade p₀.scheme
      q.scheme p.scheme e hvC hvP hC hP Rf hA hA' hK hface a).le⟩).mp hb
    rw [hg] at this
    exact top_ne_bot this
  -- capped readback on the donor occurrences
  have hread := fun d => OrdinaryAttachedReceiving.readback_below p₀.scheme q.scheme p.scheme e
    hvC hvP hC hP Rf hA hA' hK hface hqq hretain a hgate hδ d
  -- restriction to the donor face over the root tuple
  have hvreq := OrdinaryAttachedReceiving.request_visible p₀.scheme q.scheme p.scheme e hvC hvP hC
    hP Rf hA hA' hK hface
  have hrreq := OrdinaryAttachedReceiving.request_restrict p₀.scheme q.scheme p.scheme e hvC hvP
    hC hP Rf hA hA' hK hface
  have hy' : y ∉ Set.range (e.trans u) := fun ⟨j, hj⟩ => hy ⟨e j, hj⟩
  refine ⟨y, hy', t'.restrictFace (onePointProj e) hvreq, ?_, hrreq, ?_⟩
  · have h := hM.consistent (snoc u y hy) t' (onePointProj e) hev
    rw [onePointProj_trans_snoc e u y hy hy'] at h
    rw [h]
    exact typeMap_eq_some (onePointProj e) t' hvreq
  · intro d
    have key := hread (SemScheme.castCell hrreq d)
    rw [← OrdinaryAttachedReceiving.request_toCell p₀.scheme q.scheme p.scheme e hvC hvP hC hP Rf
      hA hA' hK hface (SemScheme.castCell hrreq d), hRp] at key
    exact key

/-- **Every model satisfies finite-cut receiving**: reference acquisition above the requested
cutoff and above the threshold floor `3`, then `fc_of_reference`. -/
theorem finiteCutReceiving (hM : R.IsModel) : FiniteCutReceiving R := by
  intro n t p hp P hP δ hδbot hδα
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact absurd hδbot (lt_irrefl _)
    · exact absurd hδα (not_lt.mpr le_top)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  obtain ⟨C, -, Rf, hRp, hRv, -, hK, hA', hA, -, -, -, -, hface, hm, hNmin, -, hlt, -⟩ :=
    exists_ref_above_cut_min hM p hp P hP ν hν 3
  exact fc_of_reference hM hp P hm (by omega) C.eval_ctx C.proj C.proj_ctx Rf hRp hRv hK hA' hA
    hface hlt.le

end VaughtConjecture.Knight.OrdinaryModelReceiving

end

end _Consolidated_007
