/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentDimension
public import TopologyByExample.Operators.ArclessAttachmentTopology
public import TopologyByExample.Operators.AttachmentContraction
public import TopologyByExample.Operators.AttachmentCut
public import TopologyByExample.Operators.AttachmentDenseTree
public import TopologyByExample.Operators.AttachmentLocal
public import TopologyByExample.Operators.AttachmentPunctiform
public import TopologyByExample.Operators.AttachmentSwap

/-!
# Repeated attachment of identical rooted spaces

At every term of a dense sequence attach two copies of a space with the same
root. The copies are closed retracts and they meet every nonempty open set.
Two copies over the same term can be exchanged. This construction preserves
the fixed-point property when the attached space has it, even when that
space is nowhere locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

universe u v

namespace DenseAttachment

open ArclessAttachment

/-- Give each term of a sequence two indices. -/
def twice {X : Type*} (d : ℕ → X) (n : ℕ) : X := d (n / 2)

open Classical in
/-- Attach two copies at each term, or take the product in the absence of a
dense sequence or a root. -/
def bundle (X : Type u) (T : Type v) [TopologicalSpace X] [TopologicalSpace T] :
    Σ Y : Type (max u v), TopologicalSpace Y :=
  if h : (∃ d : ℕ → X, DenseRange d) ∧ Nonempty T then
    ⟨Space (twice h.1.choose) (fun _ ↦ h.2.some), inferInstance⟩
  else ⟨X × T, inferInstance⟩

end DenseAttachment

/-- The space obtained by repeated dense attachment. -/
def DenseAttachment (X : Type u) (T : Type v) [TopologicalSpace X] [TopologicalSpace T] :
    Type (max u v) := (DenseAttachment.bundle X T).1

instance (X : Type*) (T : Type*) [TopologicalSpace X] [TopologicalSpace T] :
    TopologicalSpace (DenseAttachment X T) := (DenseAttachment.bundle X T).2

namespace DenseAttachment

open ArclessAttachment

/-- Reduce a disjunction of two degenerate cases and a conclusion to the
case where both spaces have at least two points. -/
theorem of_nontrivial {X T : Type*} {P : Prop} (h : [Nontrivial X] → [Nontrivial T] → P) :
    Subsingleton X ∨ Subsingleton T ∨ P :=
  or_iff_not_imp_left.mpr fun hx ↦ or_iff_not_imp_left.mpr fun ht ↦
    @h (not_subsingleton_iff_nontrivial.mp hx) (not_subsingleton_iff_nontrivial.mp ht)

/-- Contrapositive form of the reduction to nontrivial spaces. -/
theorem small_of {X T : Type*} {P : Prop} (h : [Nontrivial X] → [Nontrivial T] → ¬P) (hp : P) :
    Subsingleton X ∨ Subsingleton T :=
  (of_nontrivial h).imp_right fun h' ↦ h'.resolve_right fun hn ↦ hn hp

variable {X : Type u} {T : Type v} [TopologicalSpace X] [TopologicalSpace T]
  [PolishSpace X] [Nontrivial X] [Nontrivial T]

/-- Work with an arbitrary dense sequence and an arbitrary common root. -/
theorem transfer (P : ∀ Y : Type (max u v), [TopologicalSpace Y] → Prop)
    (h : ∀ (d : ℕ → X) (t : T), DenseRange d → d 0 = d 1 → P (Space d (fun _ ↦ t))) :
    P (DenseAttachment X T) := by
  have he : (∃ d : ℕ → X, DenseRange d) ∧ Nonempty T := ⟨exists_dense_seq X, inferInstance⟩
  change @P (bundle X T).1 (bundle X T).2
  rw [bundle, dite_eq_left he]
  refine h _ _ (he.1.choose_spec.mono ?_) rfl
  rintro _ ⟨n, rfl⟩
  exact ⟨n * 2, by simp [twice]⟩

theorem polish [PolishSpace T] : PolishSpace (DenseAttachment X T) :=
  transfer PolishSpace fun _ _ _ _ ↦ polishSpace _ _

theorem not_rigid : ¬RigidSpace (DenseAttachment X T) :=
  transfer (fun Y ↦ ¬RigidSpace Y) fun d t _ hd ↦
    not_rigid_of_repeat d (fun _ ↦ t) (by decide : 0 ≠ (1 : ℕ)) hd rfl

theorem nowhere [NowhereLocallyCompactSpace T] :
    NowhereLocallyCompactSpace (DenseAttachment X T) :=
  transfer NowhereLocallyCompactSpace fun _ _ hd _ ↦ nowhere_of_dense _ _ hd

theorem connected_iff [PreconnectedSpace T] :
    PreconnectedSpace (DenseAttachment X T) ↔ PreconnectedSpace X :=
  transfer (fun Y ↦ PreconnectedSpace Y ↔ PreconnectedSpace X) fun _ _ _ _ ↦
    preconnectedSpace_iff _ _

theorem cut [T1Space T] [PreconnectedSpace X] [PreconnectedSpace T] :
    HasCutPoint (DenseAttachment X T) :=
  transfer HasCutPoint fun _ _ _ _ ↦ ArclessAttachment.hasCutPoint _ _

theorem not_biconnected [PreconnectedSpace T] : ¬BiconnectedSpace (DenseAttachment X T) := by
  refine transfer (fun Y ↦ ¬BiconnectedSpace Y) fun d _ hd _ ↦
    ArclessAttachment.not_biconnected _ _ ?_
  obtain ⟨x, hx⟩ := exists_ne (d 0)
  obtain ⟨n, hn⟩ := hd.exists_mem_open (isClosed_singleton (x := d 0)).isOpen_compl ⟨x, hx⟩
  exact ⟨n, 0, hn⟩

theorem path_iff [PathPreconnectedSpace T] :
    PathPreconnectedSpace (DenseAttachment X T) ↔ PathPreconnectedSpace X := by
  have : PathConnectedSpace T := PathPreconnectedSpace.pathConnectedSpace
  exact transfer (fun Y ↦ PathPreconnectedSpace Y ↔ PathPreconnectedSpace X) fun _ _ _ _ ↦
    pathPreconnected_iff _ _

theorem local_iff [T1Space T] [PreconnectedSpace T] [LocallyConnectedSpace T] :
    LocallyConnectedSpace (DenseAttachment X T) ↔ LocallyConnectedSpace X := by
  have : ConnectedSpace T := ⟨inferInstance⟩
  exact transfer (fun Y ↦ LocallyConnectedSpace Y ↔ LocallyConnectedSpace X) fun _ _ _ _ ↦
    locallyConnected_iff _ _

theorem tpd_iff [TotallyPathDisconnectedSpace T] :
    TotallyPathDisconnectedSpace (DenseAttachment X T) ↔ TotallyPathDisconnectedSpace X :=
  transfer (fun Y ↦ TotallyPathDisconnectedSpace Y ↔ TotallyPathDisconnectedSpace X)
    fun _ _ _ _ ↦ ArclessAttachment.totallyPathDisconnectedSpace_iff _ _

theorem punctiform_iff : PunctiformSpace (DenseAttachment X T) ↔
    PunctiformSpace X ∧ PunctiformSpace T :=
  transfer (fun Y ↦ PunctiformSpace Y ↔ PunctiformSpace X ∧ PunctiformSpace T)
    fun _ _ _ _ ↦ ArclessAttachment.punctiform_iff _ _

theorem dispersion_iff [T1Space T] : HasCountableDispersionSet (DenseAttachment X T) ↔
    HasCountableDispersionSet X ∧ HasCountableDispersionSet T :=
  transfer (fun Y ↦ HasCountableDispersionSet Y ↔
    HasCountableDispersionSet X ∧ HasCountableDispersionSet T)
    fun _ _ _ _ ↦ ArclessAttachment.dispersion_iff _ _

theorem contraction_iff
    (h : ∀ t : T, (ContinuousMap.id T).HomotopicRel (ContinuousMap.const T t) {t}) :
    ContractibleSpace (DenseAttachment X T) ↔ ContractibleSpace X :=
  transfer (fun Y ↦ ContractibleSpace Y ↔ ContractibleSpace X)
    fun _ _ _ _ ↦ contractible_iff _ _ h

theorem fixed_iff [FixedPointProperty T] :
    FixedPointProperty (DenseAttachment X T) ↔ FixedPointProperty X :=
  transfer (fun Y ↦ FixedPointProperty Y ↔ FixedPointProperty X) fun _ _ _ _ ↦
    fixedPointProperty_iff _ _

variable [PolishSpace T] [DimAtMostOneSpace T]

theorem dimension_iff : DimAtMostOneSpace (DenseAttachment X T) ↔ DimAtMostOneSpace X :=
  transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) fun _ _ _ _ ↦
    dimAtMostOne_iff _ _

theorem finite_iff : FiniteDimensionalSpace (DenseAttachment X T) ↔ FiniteDimensionalSpace X :=
  transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) fun _ _ _ _ ↦
    finiteDimensional_iff _ _

theorem countable_iff : CountableDimensionalSpace (DenseAttachment X T) ↔
    CountableDimensionalSpace X :=
  transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) fun _ _ _ _ ↦
    countableDimensional_iff _ _

theorem weak_iff : WeaklyInfiniteDimensionalSpace (DenseAttachment X T) ↔
    WeaklyInfiniteDimensionalSpace X :=
  transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X)
    fun _ _ _ _ ↦ weaklyInfiniteDimensional_iff _ _

end DenseAttachment

end TopologyByExample
