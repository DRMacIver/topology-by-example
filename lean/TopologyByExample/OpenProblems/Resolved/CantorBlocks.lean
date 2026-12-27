/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.CantorSetPerfect
import TopologyByExample.Spaces.SparseTwin051
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.ExistingCharacterisations

/-!
# A homogeneous locally compact space which is not countably paracompact

Let `S` be the rational sequence topology on the line. It is Hausdorff and locally compact, each
point has a countable compact open neighbourhood, and it is not countably paracompact, being
separable with a closed discrete set of the size of the continuum. Its product with the Cantor set
`C` has the same covering property, since `S` is a retract of the product. The product is
homogeneous: two given points lie in `K × C` for some countable compact open set `K` in `S`, this
product is homeomorphic to `C` by Brouwer's characterization, and a homeomorphism of the clopen set
`K × C` extends by the identity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CantorBlocks

variable {S : Type} [TopologicalSpace S]

/-- The product of a countable compact first countable Hausdorff space with the Cantor set is
homogeneous. -/
theorem homogeneous_block [CompactSpace S] [T2Space S] [Countable S]
    [FirstCountableTopology S] (p q : S × (ℕ → Bool)) :
    ∃ h : S × (ℕ → Bool) ≃ₜ S × (ℕ → Bool), h p = q := by
  have hi : ¬ HasIsolatedPoint (S × (ℕ → Bool)) := by
    rintro ⟨x, hx⟩
    have h : IsOpen ({x.2} : Set (ℕ → Bool)) := by
      have := isOpenMap_snd _ hx
      rwa [image_singleton] at this
    exact not_isOpen_singleton x.2 h
  obtain ⟨e⟩ := Characterisations.brouwer_cantorSet hi (not_isEmpty_iff.mpr ⟨p⟩)
  let t : (ℕ → Bool) ≃ₜ (ℕ → Bool) :=
    Homeomorph.piCongrRight fun n ↦ (Equiv.swap (e p n) (e q n)).toHomeomorphOfDiscrete
  refine ⟨(e.trans t).trans e.symm, ?_⟩
  have ht : t (e p) = e q := funext fun n ↦ Equiv.swap_apply_left _ _
  change e.symm (t (e p)) = q
  rw [ht, e.symm_apply_apply]

/-- The product with the Cantor set is homogeneous when any two points of `S` have a common
countable compact open neighbourhood. -/
theorem homogeneous_prod [T2Space S] [FirstCountableTopology S]
    (hK : ∀ x : S, ∃ K : Set S, IsClopen K ∧ IsCompact K ∧ K.Countable ∧ x ∈ K) :
    HomogeneousSpace (S × (ℕ → Bool)) := by
  classical
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨K, h1, h2, h3, h4⟩ := hK p.1
  obtain ⟨L, k1, k2, k3, k4⟩ := hK q.1
  have hc : IsClopen (K ∪ L) := h1.union k1
  have : CompactSpace ↥(K ∪ L) := isCompact_iff_compactSpace.mp (h2.union k2)
  have : Countable ↥(K ∪ L) := (h3.union k3).to_subtype
  let e : ↥(K ∪ L) ⊕ ↥(K ∪ L)ᶜ ≃ₜ S := by
    refine (Equiv.Set.sumCompl (K ∪ L)).toHomeomorphOfContinuousOpen ?_ ?_
    · have h : ⇑(Equiv.Set.sumCompl (K ∪ L)) = Sum.elim Subtype.val Subtype.val := by
        ext x
        cases x <;> simp
      rw [h]
      exact continuous_subtypeVal.sumElim continuous_subtypeVal
    · have h : ⇑(Equiv.Set.sumCompl (K ∪ L)) = Sum.elim Subtype.val Subtype.val := by
        ext x
        cases x <;> simp
      rw [h]
      exact hc.isOpen.isOpenMap_subtypeVal.sumElim hc.compl.isOpen.isOpenMap_subtypeVal
  have he (a : ↥(K ∪ L)) : e (Sum.inl a) = a := Equiv.Set.sumCompl_apply_inl _ a
  let E := Homeomorph.sumProdDistrib.symm.trans (e.prodCongr (Homeomorph.refl (ℕ → Bool)))
  have hE (a : ↥(K ∪ L)) (c : ℕ → Bool) : E (Sum.inl (a, c)) = (a.val, c) := Prod.ext (he a) rfl
  obtain ⟨g, hg⟩ := homogeneous_block (S := ↥(K ∪ L)) (⟨p.1, Or.inl h4⟩, p.2)
    (⟨q.1, Or.inr k4⟩, q.2)
  refine ⟨(E.symm.trans (g.sumCongr (Homeomorph.refl _))).trans E, ?_⟩
  have hp : E.symm p = Sum.inl (⟨p.1, Or.inl h4⟩, p.2) := by
    rw [E.symm_apply_eq, hE]
  change E (Sum.map g id (E.symm p)) = q
  rw [hp, Sum.map_inl, hg, hE]

/-- There is a homogeneous locally compact Hausdorff space which is not countably paracompact. -/
theorem op9816 : FrontierMined.Curated100Frontier9816 := by
  refine ⟨RationalSequence × (ℕ → Bool), inferInstance, homogeneous_prod fun x ↦ ?_, ?_,
    fun h ↦ RationalSequence.not_countablyParacompactSpace
      (countablyParacompactSpace_of_countablyParacompactSpace_prod_left h)⟩
  · exact ⟨RationalSequence.basicNhd x 0, RationalSequence.isClopen_basicNhd x 0,
      RationalSequence.isCompact_basicNhd x 0, ((to_countable (Ici 0)).image _).insert x,
      RationalSequence.mem_basicNhd_self x 0⟩
  · refine ⟨fun p ↦ ?_⟩
    obtain ⟨K, hK, hp⟩ := exists_compact_mem_nhds p
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hp,
      hK.of_isClosed_subset isClosed_closure
        (closure_minimal interior_subset hK.isClosed)⟩

end TopologyByExample.OpenProblems.Resolved.CantorBlocks
