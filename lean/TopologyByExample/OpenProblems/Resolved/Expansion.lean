/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CompactTestTightness
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.MartinsAxiomSpread
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# Disjoint open expansions of discrete subspaces

If every subspace of a `T₁` space is collectionwise Hausdorff, then the points of every discrete
subspace have pairwise disjoint open neighbourhoods in the whole space. This property passes to
subspaces, and in a separable space it makes all discrete subspaces countable.

Under Martin's axiom for `ℵ₁` dense sets, a separable compact Hausdorff space whose square has the
property is second countable. The finite powers of a countably tight compact Hausdorff space are
countably tight, by a theorem of V. I. Malyhin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.Expansion

open SetTheory CompactHausdorff

/-- The points of every discrete subspace have pairwise disjoint open neighbourhoods. -/
def Expands (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ E : Set Z, IsDiscrete E → ∃ G : Z → Set Z, (∀ e ∈ E, IsOpen (G e) ∧ e ∈ G e) ∧
    ∀ e ∈ E, ∀ f ∈ E, e ≠ f → Disjoint (G e) (G f)

/-- Hereditarily collectionwise Hausdorff spaces have disjoint expansions. -/
theorem expands_of_forall {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    (h : ∀ S : Set Z, IsCollectionwiseHausdorff S) : Expands Z := by
  classical
  intro E hE
  have hE' := isDiscrete_iff_forall_mem_exists_isOpen.1 hE
  choose! O hO hOE using hE'
  let S : Set Z := ⋃ e ∈ E, O e
  have hS : IsOpen S := isOpen_biUnion fun e he ↦ hO e he
  have hmem (e) (he : e ∈ E) : e ∈ O e := by
    have : e ∈ O e ∩ E := hOE e he ▸ mem_singleton e
    exact this.1
  have hES : E ⊆ S := fun e he ↦ mem_iUnion₂.2 ⟨e, he, hmem e he⟩
  have hc : IsClosed (Subtype.val ⁻¹' E : Set S) := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨x, hx⟩ hxE
    obtain ⟨e, he, hxe⟩ := mem_iUnion₂.1 hx
    refine Filter.mem_of_superset (((hO e he).sdiff (isClosed_singleton (x := e))).preimage
      continuous_subtypeVal |>.mem_nhds ⟨hxe, fun h ↦ hxE ((show x = e from h) ▸ he)⟩) ?_
    rintro ⟨z, hz⟩ ⟨hzO, hze⟩ hzE
    have : z ∈ O e ∩ E := ⟨hzO, hzE⟩
    rw [hOE e he] at this
    exact hze this
  have hd : IsDiscrete (Subtype.val ⁻¹' E : Set S) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun e he ↦
      ⟨Subtype.val ⁻¹' O e, (hO e he).preimage continuous_subtypeVal, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, hzE⟩
      have : (z : Z) ∈ O e ∩ E := ⟨hz, hzE⟩
      rw [hOE e he] at this
      exact Subtype.ext this
    · rintro rfl
      exact ⟨hmem _ he, he⟩
  obtain ⟨U, hU, hdis⟩ := h S _ hc hd
  let G (e : Z) : Set Z := if he : e ∈ E then Subtype.val '' U ⟨⟨e, hES he⟩, he⟩ else ∅
  have hG (e) (he : e ∈ E) : G e = Subtype.val '' U ⟨⟨e, hES he⟩, he⟩ := dite_eq_left he
  refine ⟨G, fun e he ↦ ?_, fun e he f hf hne ↦ ?_⟩
  · rw [hG e he]
    exact ⟨hS.isOpenMap_subtypeVal _ (hU _).1, _, (hU _).2, rfl⟩
  · rw [hG e he, hG f hf]
    exact disjoint_image_of_injective Subtype.val_injective
      (hdis fun h ↦ hne (congrArg (fun x ↦ (x.val : Z)) h))

/-- The expansion property passes to subspaces. -/
theorem Expands.of_isEmbedding {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hZ : Expands Z) {f : Y → Z} (hf : IsEmbedding f) : Expands Y := by
  intro E hE
  obtain ⟨G, hG, hd⟩ := hZ (f '' E) (hE.image hf.isInducing)
  refine ⟨fun e ↦ f ⁻¹' G (f e), fun e he ↦ ?_, fun e he e' he' hne ↦ ?_⟩
  · exact ⟨(hG _ ⟨e, he, rfl⟩).1.preimage hf.continuous, (hG _ ⟨e, he, rfl⟩).2⟩
  · exact (hd _ ⟨e, he, rfl⟩ _ ⟨e', he', rfl⟩ (hf.injective.ne hne)).preimage f

/-- A separable space with disjoint expansions has countable spread. -/
theorem Expands.countableSpread {Z : Type*} [TopologicalSpace Z] [SeparableSpace Z]
    (hZ : Expands Z) : CountableSpread Z := by
  refine ⟨fun E hE ↦ ?_⟩
  obtain ⟨G, hG, hd⟩ := hZ E hE
  exact PairwiseDisjoint.countable_of_isOpen (s := G) (fun e he f hf hne ↦ hd e he f hf hne)
    (fun e he ↦ (hG e he).1) fun e he ↦ ⟨e, (hG e he).2⟩

/-- Under Martin's axiom, a separable compact Hausdorff space whose square has disjoint expansions
is second countable. -/
theorem secondCountable_of_expands (hMA : MartinsAxiomKappa ℵ₁) {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] [SeparableSpace Y] (hY : Expands (Y × Y)) :
    SecondCountableTopology Y := by
  have : CountableSpread (Y × Y) := hY.countableSpread
  have : CountablyTightSpace (Y × Y) := CountableSpread.tight
  have : HereditarilySeparableSpace (Y × Y) :=
    maAlephOne_compact_t2_countableSpread_hereditarilySeparable hMA
  have : PerfectlyNormalSpace (Y × Y) := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal
    hMA
  have := compact_t2_gDelta_diagonal_metrizable
    (PerfectlyNormalSpace.closed_gdelta (isClosed_diagonal (X := Y)))
  let := metrizableSpaceMetric Y
  infer_instance

/-! ### Tightness of products -/

/-- In a countably tight space a set containing the closures of its countable subsets is closed. -/
theorem isClosed_of_countable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X] {A : Set X}
    (hA : ∀ B ⊆ A, B.Countable → closure B ⊆ A) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨C, hC, hCc, hxC⟩ := CountablyTightSpace.out A x hx
  exact hA C hC hCc hxC

/-- The product of two countably tight compact Hausdorff spaces is countably tight. -/
theorem countablyTightSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y] [CountablyTightSpace X]
    [CountablyTightSpace Y] : CountablyTightSpace (X × Y) := by
  refine CompactRadialLayers.tight_of_closed fun T hT ↦ isClosed_of_closure_subset ?_
  rintro ⟨x, y⟩ hxy
  by_contra hn
  have hF : IsClosed {x' | (x', y) ∈ T} := by
    refine isClosed_of_countable fun B hB hBc z hz ↦ ?_
    refine hT ((fun x' ↦ (x', y)) '' B) (image_subset_iff.2 hB) (hBc.image _) ?_
    exact image_closure_subset_closure_image (by fun_prop) ⟨z, hz, rfl⟩
  obtain ⟨N, ⟨hN, hNc⟩, hNF⟩ := (closed_nhds_basis x).mem_iff.1 (hF.isOpen_compl.mem_nhds hn)
  have hP : IsClosed (Prod.snd '' (T ∩ N ×ˢ Set.univ)) := by
    refine isClosed_of_countable fun B hB hBc ↦ ?_
    have hex (b : Y) : ∃ p : X × Y, b ∈ B → p ∈ T ∩ N ×ˢ Set.univ ∧ p.2 = b := by
      by_cases hb : b ∈ B
      · obtain ⟨p, hp, h⟩ := hB hb
        exact ⟨p, fun _ ↦ ⟨hp, h⟩⟩
      · exact ⟨(x, y), fun h ↦ (hb h).elim⟩
    choose p hp using hex
    have hsub : p '' B ⊆ T ∩ N ×ˢ Set.univ := image_subset_iff.2 fun b hb ↦ (hp b hb).1
    have hcl' : closure (p '' B) ⊆ T ∩ N ×ˢ Set.univ :=
      subset_inter (hT _ (hsub.trans inter_subset_left) (hBc.image p))
        (closure_minimal (hsub.trans inter_subset_right) (hNc.prod isClosed_univ))
    have himg : IsClosed (Prod.snd '' closure (p '' B)) :=
      (isClosed_closure.isCompact.image continuous_snd).isClosed
    refine (closure_minimal (fun b hb ↦ ?_) himg).trans (image_mono hcl')
    exact ⟨p b, subset_closure ⟨b, hb, rfl⟩, (hp b hb).2⟩
  have hmem : y ∈ closure (Prod.snd '' (T ∩ N ×ˢ Set.univ)) := by
    have h : (x, y) ∈ closure (T ∩ N ×ˢ Set.univ) := by
      refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
      have hNU : N ×ˢ Set.univ ∈ 𝓝 (x, y) := prod_mem_nhds hN Filter.univ_mem
      obtain ⟨p, hpU, hpT⟩ := mem_closure_iff_nhds.1 hxy _ (Filter.inter_mem hU hNU)
      exact ⟨p, hpU.1, hpT, hpU.2⟩
    exact image_closure_subset_closure_image continuous_snd ⟨_, h, rfl⟩
  rw [hP.closure_eq] at hmem
  obtain ⟨⟨x', _⟩, ⟨hT', hN', -⟩, rfl⟩ := hmem
  exact hNF hN' hT'

/-- Countable tightness is invariant under homeomorphisms. -/
theorem countablyTightSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace X] (e : X ≃ₜ Y) : CountablyTightSpace Y := by
  refine ⟨fun A y hy ↦ ?_⟩
  have h : e.symm y ∈ closure (e.symm '' A) :=
    image_closure_subset_closure_image e.symm.continuous ⟨y, hy, rfl⟩
  obtain ⟨C, hC, hCc, hyC⟩ := CountablyTightSpace.out _ _ h
  refine ⟨e '' C, image_subset_iff.2 fun c hc ↦ ?_, hCc.image e, ?_⟩
  · obtain ⟨a, ha, rfl⟩ := hC hc
    simpa using ha
  · have := image_closure_subset_closure_image e.continuous ⟨_, hyC, rfl⟩
    simpa using this

/-- Finite powers of a countably tight compact Hausdorff space are countably tight. -/
theorem countablyTightSpace_pow {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] (n : ℕ) : CountablyTightSpace (Fin n → X) := by
  induction n with
  | zero => exact ⟨fun A x hx ↦ ⟨A, Subset.rfl, to_countable A, hx⟩⟩
  | succ n ih =>
    have : CountablyTightSpace (X × (Fin n → X)) := countablyTightSpace_prod
    let e : X × (Fin n → X) ≃ₜ (Fin (n + 1) → X) :=
      { toFun := fun p ↦ Fin.cons p.1 p.2
        invFun := fun f ↦ (f 0, Fin.tail f)
        left_inv := fun p ↦ by simp
        right_inv := fun f ↦ Fin.cons_self_tail f
        continuous_toFun := by
          refine continuous_pi fun i ↦ ?_
          refine Fin.cases ?_ (fun j ↦ ?_) i
          · simpa using continuous_fst
          · have h : Continuous fun a : X × (Fin n → X) ↦ a.2 j := by fun_prop
            simpa using h
        continuous_invFun := by
          refine (continuous_apply 0).prodMk (continuous_pi fun i ↦ ?_)
          exact continuous_apply i.succ }
    exact countablyTightSpace_of_homeomorph e

end TopologyByExample.OpenProblems.Resolved.Expansion
