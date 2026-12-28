/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountableSheets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.OmegaResolvable
import TopologyByExample.Theorems.ClosurePointBounds
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.QuasiHClosedProducts

/-!
# Closure selections and discrete layers on sheets

For a refinement by a codense ideal, each open set lies in an
original open set with the same closure. This transfers selections
of closures in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace IdealRefinement

variable {X : Type*} [TopologicalSpace X] {J : Order.Ideal (Set X)}

/-- Each member of the ideal becomes a discrete subspace. -/
theorem discrete_of_mem {D : Set X} (hD : D ∈ J) :
    IsDiscrete (toBase (J := J) ⁻¹' D) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  have hc := isClosed_of_mem (mem_mono hD (sdiff_subset (t := {toBase x})))
  refine ⟨_, hc.isOpen_compl, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_compl_iff, mem_preimage, mem_sdiff, mem_singleton_iff,
    not_and, not_not]
  exact ⟨fun h ↦ toBase.injective (h.1 h.2), fun h ↦ by subst h; exact ⟨fun _ ↦ rfl, hx⟩⟩

/-- Refinement by an ideal with a countable cover gives a closed discrete cover. -/
theorem sigmaClosedDiscrete_of_cover {D : ℕ → Set X} (hD : ∀ n, D n ∈ J)
    (hc : ⋃ n, D n = univ) : SigmaClosedDiscreteSpace (IdealRefinement J) :=
  ⟨fun n ↦ toBase ⁻¹' D n, by rw [← preimage_iUnion, hc, preimage_univ],
    fun n ↦ ⟨isClosed_of_mem (hD n), discrete_of_mem (hD n)⟩⟩

namespace Codense

/-- Enlarge each refined open set to an original open set with no increase in closure. -/
theorem envelope (hJ : Codense J) {W : Set (IdealRefinement J)} (hw : IsOpen W) :
    ∃ V : Set X, IsOpen V ∧ W ⊆ toBase ⁻¹' V ∧ toBase ⁻¹' closure V ⊆ closure W := by
  let V := interior (closure (toBase.symm ⁻¹' W))
  refine ⟨V, isOpen_interior, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨U, hu, hxU, E, he, hs⟩ := isOpen_iff.mp hw x hx
    have hm : toBase (J := J) ⁻¹' (U \ E) ⊆ W := fun y hy ↦ hs (a := toBase y) hy
    have hc := closure_mono hm
    rw [hJ.closure_diff hu he, hJ.closure_eq hw] at hc
    refine interior_maximal ?_ hu hxU
    exact fun y hy ↦ hc (a := toBase.symm y) (subset_closure hy)
  rw [hJ.closure_eq hw]
  exact preimage_mono (closure_minimal interior_subset isClosed_closure)

/-- Almost hereditary Lindelöfness passes to the refinement. -/
theorem almostHereditarilyLindelof (hJ : Codense J) (h : AlmostHereditarilyLindelof X) :
    AlmostHereditarilyLindelof (IdealRefinement J) := by
  intro W hw
  choose V ho hs hc using fun w : W ↦ hJ.envelope (hw _ w.property)
  obtain ⟨S, hS, hv⟩ := h.elim V ho
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun w _ ↦ w.property),
    hS.image _, fun x hx ↦ ?_⟩
  obtain ⟨w, hw, hxw⟩ := mem_sUnion.mp hx
  have hm : toBase x ∈ ⋃ i, V i := mem_iUnion.mpr ⟨⟨w, hw⟩, hs _ hxw⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hv hm)
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, hc i hxi⟩

/-- A selection of closures covering the whole space transfers with its size bound. -/
theorem closureCover (hJ : Codense J) {b : ClosureCoverSize} (h : ClosureCover b X) :
    ClosureCover b (IdealRefinement J) := by
  intro W hw he
  choose V ho hs hc using fun w : W ↦ hJ.envelope (hw _ w.property)
  have hv (x : X) : ∃ i, x ∈ V i := by
    obtain ⟨w, hw, hxw⟩ := mem_sUnion.mp (he.symm.subset (mem_univ (toBase.symm x)))
    exact ⟨⟨w, hw⟩, hs _ hxw⟩
  obtain ⟨S, hS, hcov⟩ := h.elim V ho hv
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun w _ ↦ w.property),
    hS.image _, fun x ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := hcov (toBase x)
  exact ⟨_, mem_image_of_mem _ hi, hc i hxi⟩

end Codense

end IdealRefinement

namespace Sheet

open IdealRefinement LayeredFactor

universe u

variable {X : Type u} {P : Type*} [TopologicalSpace X] [TopologicalSpace P] [LayeredFactor P]
  {b : Bool}

/-- The levels below each natural number form a closed discrete set. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace (Sheet X P true) :=
  sigmaClosedDiscrete_of_cover (fun n ↦ lt_mem_traceIdeal n)
    (eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨level z.2 + 1, Nat.lt_succ_self _⟩)

/-- Group the levels into pairwise disjoint unbounded sets of levels. -/
theorem omegaResolvable : OmegaResolvableSpace (Sheet X P b) := by
  let c (z : Sheet X P b) := (Nat.unpair (level (toBase z).2)).1
  refine ⟨fun i ↦ c ⁻¹' {i}, fun i ↦ dense_iff_inter_open.mpr ?_, ?_⟩
  · intro W hw hn
    obtain ⟨z, hz⟩ := hn
    obtain ⟨U, hu, hx, E, ⟨n, -, he⟩, hs⟩ := IdealRefinement.isOpen_iff.mp hw z hz
    let x := (toBase z).1
    let V := Prod.mk x ⁻¹' U
    have hv : IsOpen V := hu.preimage (.prodMk_right x)
    have hn : V.Nonempty := ⟨(toBase z).2, hx⟩
    by_contra h
    refine uncountable_level V hv hn (Nat.pair i n) ((he.image Prod.snd).mono ?_)
    intro p hp
    have hl : level p = Nat.pair i n := hp.2
    have hm : (x, p) ∈ E := by
      by_contra hm
      exact h ⟨toBase.symm (x, p), hs ⟨hp.1, hm⟩, by simp [c, hl]⟩
    exact ⟨(x, p), ⟨(x, p), ⟨hm, (Nat.right_le_pair i n).trans_eq hl.symm⟩, rfl⟩, rfl⟩
  exact fun i j hij ↦ (disjoint_singleton.mpr hij).preimage c

/-- Quasi-H-closedness is unchanged over a nonempty compact factor. -/
theorem quasiHClosed_iff [Nonempty P] [CompactSpace P] :
    QuasiHClosedSpace (Sheet X P b) ↔ QuasiHClosedSpace X :=
  ⟨fun h ↦ h.image continuous_fst surjective_fst,
    fun h ↦ codense.closureCover (b := .finite) (h.prod QuasiHClosedSpace.of_compact)⟩

/-- Almost Lindelöfness is unchanged over a nonempty compact factor. -/
theorem almostLindelof_iff [Nonempty P] [CompactSpace P] :
    AlmostLindelofSpace (Sheet X P b) ↔ AlmostLindelofSpace X :=
  ⟨fun h ↦ h.image continuous_fst surjective_fst,
    fun h ↦ codense.closureCover (b := .countable)
      (h.prod_quasiHClosed QuasiHClosedSpace.of_compact)⟩

/-- Almost hereditary Lindelöfness is unchanged over a nonempty second countable factor. -/
theorem almostHereditarilyLindelof_iff {Q : Type} [TopologicalSpace Q] [LayeredFactor Q]
    [Nonempty Q] [SecondCountableTopology Q] :
    AlmostHereditarilyLindelof (Sheet X Q b) ↔ AlmostHereditarilyLindelof X := by
  refine ⟨fun h ↦ h.image continuous_fst surjective_fst, fun h ↦ ?_⟩
  let e : ULift.{u} Q ≃ₜ Q := Homeomorph.ulift
  have : SecondCountableTopology (ULift.{u} Q) := e.isEmbedding.secondCountableTopology
  have : CountableKNetwork (ULift.{u} Q) := CountableKNetwork.of_secondCountable
  have : CountableNetwork (ULift.{u} Q) := CountableKNetwork.network
  apply codense.almostHereditarilyLindelof
  let f := (Homeomorph.refl X).prodCongr e
  exact (h.prod (Y := ULift.{u} Q)).image f.continuous f.surjective

end Sheet

end TopologyByExample
