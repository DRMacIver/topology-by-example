/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedContractionLaws
public import TopologyByExample.Theorems.Door
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Theorems.TriageBatch4Theorems
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions from chains and greatest common specialisations

A covering chain of principal open sets in an Alexandrov space lets us
send each point to the centre of the first member containing it. Such
chains exist in Lindelöf ultraconnected Alexandrov spaces. In completely
normal ultraconnected Artinian spaces we can instead take a greatest
common specialisation with the basepoint. A pointed contraction of one
clopen subspace suffices for a homotopy unit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousMap
open scoped unitInterval

namespace TopologyByExample.PointedContractions

variable {X : Type*} [TopologicalSpace X]

/-- Extend a pointed contraction of a clopen subspace by the identity
outside it to obtain the right unit homotopy. -/
theorem admitsHSpace_of_clopen {S : Set X} (hs : IsClopen S) (e : S)
    (h : HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S e) {e}) :
    AdmitsHSpaceStructure X := by
  classical
  obtain ⟨H⟩ := h.symm
  let m : X × X → X := (Prod.fst ⁻¹' S).piecewise Prod.snd Prod.fst
  have hm : Continuous m := continuous_snd.piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (hs.preimage continuous_fst)]) continuous_fst
  have hl (x : X) : m (e, x) = x := by simp [m, e.property]
  let r : X → X := S.piecewise id (fun _ ↦ e.val)
  have hr : Continuous r := continuous_id.piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp hs]) continuous_const
  have hmem (x : X) : r x ∈ S := by
    by_cases hx : x ∈ S <;> simp [r, hx, e.property]
  let q : X → S := fun x ↦ ⟨r x, hmem x⟩
  have hq : Continuous q := hr.subtype_mk _
  have he : q e = e := Subtype.ext (by simp [q, r, e.property])
  let F (z : I × X) := (H (z.1, q z.2)).val
  have hF : Continuous F := continuous_subtypeVal.comp
    (H.continuous.comp (continuous_fst.prodMk (hq.comp continuous_snd)))
  refine ⟨⟨⟨m, hm⟩, e, hl e, ?_, ?_⟩⟩
  · convert HomotopyRel.refl (ContinuousMap.id X) {e.val} using 1
    exact ContinuousMap.ext hl
  · exact {
      toFun := (Prod.snd ⁻¹' S).piecewise F Prod.snd
      continuous_toFun := hF.piecewise
        (by simp [isClopen_iff_frontier_eq_empty.mp (hs.preimage continuous_snd)]) continuous_snd
      map_zero_left := fun x ↦ by by_cases hx : x ∈ S <;> simp [m, F, hx]
      map_one_left := fun x ↦ by by_cases hx : x ∈ S <;> simp [F, hx, q, r]
      prop' := by
        rintro t _ rfl
        simp [F, m, e.property, he, H.eq_fst t (mem_singleton e)] }

section Alexandrov

variable [AlexandrovDiscrete X]

/-- A well-ordered covering chain of principal open sets contracts the
space relative to the centre of its first member. -/
theorem of_specialization_chain {ι : Type*} [LinearOrder ι] [OrderBot ι] [WellFoundedLT ι]
    (c : ι → X) (hm : ∀ i j, i ≤ j → c i ⤳ c j) (hc : ∀ x : X, ∃ i, x ⤳ c i) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (c ⊥)) {c ⊥} := by
  classical
  choose i hi hmin using fun x ↦ wellFounded_lt.has_min {j | x ⤳ c j} (hc x)
  have ho : Continuous (fun x ↦ c (i x)) := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_forall_specializes.mpr ?_
    intro x y hxy hy
    exact (hm (i x) (i y) (le_of_not_gt (hmin x (i y) (hxy.trans (hi y))))).mem_open hv hy
  have he : i (c ⊥) = ⊥ :=
    le_antisymm (le_of_not_gt (hmin _ ⊥ specializes_rfl)) bot_le
  let f : C(X, X) := ⟨fun x ↦ c (i x), ho⟩
  have hf : c ⊥ = f (c ⊥) := (congrArg c he).symm
  exact (relative_of_specializes (g := f) _ hi hf).trans
    (relative_of_specializes (g := f) _ (fun x ↦ hm ⊥ (i x) bot_le) hf).symm

/-- A countable cover by principal open sets gives a covering chain by
choosing common specialisations successively. -/
theorem of_lindelof_ultraconnected [LindelofSpace X] [UltraconnectedSpace X] (e : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  classical
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x : X ↦ nhdsKer {x}) (fun _ ↦ isOpen_nhdsKer)
    fun x _ ↦ mem_iUnion.mpr ⟨x, subset_nhdsKer rfl⟩
  obtain ⟨p, hp, -⟩ := mem_iUnion₂.mp (hcov (mem_univ e))
  obtain ⟨g, rfl⟩ := hs.exists_eq_range ⟨p, hp⟩
  choose b hb hb' using fun x y : X ↦ UltraconnectedSpace.exists_specializes x y
  let c : ℕ → X := Nat.rec e (fun n x ↦ b x (g n))
  refine of_specialization_chain c ?_ ?_
  · intro i j hij
    induction hij with
    | refl => exact specializes_rfl
    | @step n _ ih => exact ih.trans (hb (c n) (g n))
  · intro x
    obtain ⟨_, ⟨n, rfl⟩, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨n + 1, (mem_nhdsKer_singleton.mp hx).trans (hb' (c n) (g n))⟩

/-- A greatest common specialisation with the basepoint gives a pointed contraction. -/
theorem of_common_specialization (e : X)
    (h : ∀ x : X, ∃ z : X, x ⤳ z ∧ e ⤳ z ∧ ∀ t : X, x ⤳ t → e ⤳ t → z ⤳ t) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  have point (x : X) : ∃ z : X, x ⤳ z ∧ e ⤳ z ∧
      (∀ t : X, x ⤳ t → e ⤳ t → z ⤳ t) ∧ (x = e → z = e) := by
    by_cases he : x = e
    · subst x
      exact ⟨e, specializes_rfl, specializes_rfl, fun _ _ ht ↦ ht, fun _ ↦ rfl⟩
    obtain ⟨z, hx, hz, hm⟩ := h x
    exact ⟨z, hx, hz, hm, fun he' ↦ (he he').elim⟩
  choose f hx he hm hf using point
  have hc : Continuous f := by
    exact continuous_def.mpr fun _ ho ↦ isOpen_iff_forall_specializes.mpr
      fun x y hxy hy ↦ (hm x _ (hxy.trans (hx y)) (he y)).mem_open ho hy
  exact (relative_of_specializes (g := ⟨f, hc⟩) e hx (hf e rfl).symm).trans
    (relative_of_specializes e he (hf e rfl).symm).symm

end Alexandrov

/-- Two points in a completely normal ultraconnected Artinian space have
a greatest lower bound in the specialisation preorder. -/
theorem exists_common_specialization [h : ArtinianSpace X] [CompletelyNormalSpace X]
    [UltraconnectedSpace X] (e x : X) :
    ∃ z : X, x ⤳ z ∧ e ⤳ z ∧ ∀ t : X, x ⤳ t → e ⤳ t → z ⤳ t := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  let U (x : X) : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  obtain ⟨a, ha, he⟩ := UltraconnectedSpace.exists_specializes x e
  obtain ⟨_, ⟨z, ⟨hxz, hez⟩, rfl⟩, hmin⟩ :=
    h.exists_minimal (U '' {z | x ⤳ z ∧ e ⤳ z}) ⟨_, a, ⟨ha, he⟩, rfl⟩
  refine ⟨z, hxz, hez, fun t hxt het ↦ ?_⟩
  rcases SatQ.specializes_total hxz hxt with hs | hs
  · exact hs
  have hle : U t ≤ U z := fun _ hw ↦
    mem_nhdsKer_singleton.mpr ((mem_nhdsKer_singleton.mp hw).trans hs)
  have hrev : U z ≤ U t := hmin ⟨t, ⟨hxt, het⟩, rfl⟩ hle
  exact mem_nhdsKer_singleton.mp (hrev (mem_nhdsKer_singleton.mpr specializes_rfl))

/-- Completely normal ultraconnected Artinian spaces admit pointed contractions
at every point. -/
theorem of_artinian_completely_normal [ArtinianSpace X] [CompletelyNormalSpace X]
    [UltraconnectedSpace X] (e : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X e) {e} := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  exact of_common_specialization e (exists_common_specialization e)

/-- A component of a normal Lindelöf Alexandrov space furnishes a homotopy unit. -/
theorem admitsHSpace_of_lindelof [AlexandrovDiscrete X] [NormalSpace X] [LindelofSpace X]
    (hne : ¬ IsEmpty X) : AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  have : PSpace X := alexandrov_pSpace
  have := PSpace.ultraconnected_connectedComponent x
  have : LindelofSpace (connectedComponent x) :=
    isLindelof_iff_lindelofSpace.mp isClosed_connectedComponent.isLindelof
  have hc : IsClopen (connectedComponent x) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  exact admitsHSpace_of_clopen hc ⟨x, mem_connectedComponent⟩ (of_lindelof_ultraconnected _)

/-- A component of a completely normal Artinian space furnishes a homotopy unit. -/
theorem admitsHSpace_of_artinian [ArtinianSpace X] [CompletelyNormalSpace X] (hne : ¬ IsEmpty X) :
    AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : PSpace X := alexandrov_pSpace
  have := PSpace.ultraconnected_connectedComponent x
  have : ArtinianSpace (connectedComponent x) :=
    ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have hc : IsClopen (connectedComponent x) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent⟩
  exact admitsHSpace_of_clopen hc ⟨x, mem_connectedComponent⟩ (of_artinian_completely_normal _)

end TopologyByExample.PointedContractions
