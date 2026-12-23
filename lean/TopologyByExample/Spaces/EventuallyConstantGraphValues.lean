/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.EventuallyConstantGraph
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.TinyBundle001

/-!
# Cardinality, cellularity and tightness of spaces of eventually constant sequences

The spaces of eventually constant sequences in the Cantor set, with the image of the limit as second
coordinate and finitely many extra points, are dense in a product of separable spaces. They have
continuum many points. Their tightness is uncountable, because the surjection from the Cantor set to
the interval is not injective.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.EventuallyConstantGraph

variable {E : Set Ambient}

/-- The space is dense in the product. -/
theorem denseRange_val : DenseRange (Subtype.val : Extended E → Ambient) := by
  rintro ⟨x, t⟩
  refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 hW
  rw [nhds_pi, Filter.mem_pi'] at hA
  obtain ⟨F, s, hs, hF⟩ := hA
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable F.countable_toSet
  obtain ⟨u, rfl⟩ := surjective_f t
  refine ⟨_, hAB ⟨hF fun ξ hξ ↦ ?_, mem_of_mem_nhds hB⟩, pt x β u, rfl⟩
  change step x β u ξ ∈ s ξ
  rw [step, ite_eq_left (hβ hξ)]
  exact mem_of_mem_nhds (hs ξ)

/-- The countable chain condition. -/
theorem ccc_extended : ∀ S : Set (Set (Extended E)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  refine ccc_of_isDenseInducing ⟨IsInducing.subtypeVal, denseRange_val⟩ ?_
  let g (y : Option OmegaOne → Cantor) : Ambient := (fun ξ ↦ y (some ξ), f (y none))
  have hg : Continuous g := (continuous_pi fun ξ ↦ continuous_apply (some ξ)).prodMk
    (continuous_f.comp (continuous_apply none))
  refine ccc_of_continuous_denseRange hg (Function.Surjective.denseRange ?_)
    (ccc_pi_of_separable (Y := fun _ : Option OmegaOne ↦ Cantor))
  rintro ⟨x, t⟩
  obtain ⟨u, rfl⟩ := surjective_f t
  exact ⟨fun o ↦ o.elim u x, rfl⟩

/-- With finitely many extra points the space has continuum many points. -/
theorem mk_extended (hE : E.Finite) : #(Extended E) = 𝔠 := by
  have hC : #Cantor = 𝔠 := by simp
  refine le_antisymm ?_ ?_
  · have hs (α : OmegaOne) : #(stage α) ≤ 𝔠 := by
      have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
      rw [← range_param]
      refine mk_range_le.trans ?_
      rw [mk_prod, lift_id, lift_id, hC, ← power_def, hC]
      refine (mul_le_mul' (power_le_power_left continuum_ne_zero mk_le_aleph0) le_rfl).trans ?_
      rw [continuum_power_aleph0, continuum_mul_self]
    have hc : carrier = ⋃ α, stage α := by
      ext
      simp [carrier]
    refine (mk_union_le _ _).trans ((add_le_add ?_
      (hE.countable.le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self)
    rw [hc]
    refine (mk_iUnion_le _).trans ((mul_le_mul' ?_ (ciSup_le' hs)).trans_eq continuum_mul_self)
    rw [Cardinals.Standard.mk_omegaOne]
    exact aleph_one_le_continuum
  · rw [← hC]
    let v₀ : Cantor := fun _ ↦ false
    refine mk_le_of_injective (f := fun u ↦ (pt (fun _ ↦ v₀) ⊥ u : Extended E)) fun u v h ↦ ?_
    have h' : step (fun _ ↦ v₀) ⊥ u (Order.succ ⊥) = step (fun _ ↦ v₀) ⊥ v (Order.succ ⊥) :=
      congrFun (congrArg (fun p : Extended E ↦ p.val.1) h) _
    have hb : ¬Order.succ (⊥ : OmegaOne) ≤ ⊥ := (Order.lt_succ _).not_ge
    simpa [step, hb] using h'

/-- The space does not have countable tightness. -/
theorem not_countablyTight_extended : ¬CountablyTightSpace (Extended E) := by
  intro ht
  obtain ⟨u, v, huv, hf⟩ := exists_ne
  let p (α : OmegaOne) : Extended E := pt (fun _ ↦ u) α v
  let q : Extended E := pt (fun _ ↦ u) ⊥ u
  have hqu (ξ) : q.val.1 ξ = u := ite_id _
  have hq : q ∈ closure (range p) := by
    refine mem_closure_iff.2 fun P hP hqP ↦ ?_
    obtain ⟨β, hβ⟩ := exists_forall_mem hP hqP
    exact ⟨p β, hβ _ hf.symm fun ξ hξ ↦ (ite_eq_left hξ).trans (hqu ξ).symm, mem_range_self β⟩
  obtain ⟨C, hCp, hC, hqC⟩ := ht.out _ q hq
  choose a ha using fun r : C ↦ hCp r.property
  have := hC.to_subtype
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  have hcl : IsClosed {r : Extended E | r.val.1 (Order.succ β) = v} :=
    isClosed_singleton.preimage ((continuous_apply _).comp
      (continuous_fst.comp continuous_subtypeVal))
  have hsub : C ⊆ {r : Extended E | r.val.1 (Order.succ β) = v} := fun r hr ↦ by
    have h : ¬Order.succ β ≤ a ⟨r, hr⟩ :=
      ((hβ (mem_range_self _)).trans_lt (Order.lt_succ β)).not_ge
    rw [mem_ofPred_eq, show r = p (a ⟨r, hr⟩) from (ha ⟨r, hr⟩).symm]
    exact ite_eq_right h
  exact huv ((hqu _).symm.trans (closure_minimal hsub hcl hqC))

/-- The space has continuum many points. -/
theorem mk_eq_continuum : #EventuallyConstantGraph = 𝔠 := mk_extended finite_empty

/-- The space satisfies the countable chain condition. -/
theorem ccc : ∀ S : Set (Set EventuallyConstantGraph), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := ccc_extended

/-- The space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace EventuallyConstantGraph :=
  not_countablyTight_extended

end TopologyByExample.EventuallyConstantGraph

namespace TopologyByExample.DoubledEventuallyConstantGraph

open EventuallyConstantGraph

/-- The space has continuum many points. -/
theorem mk_eq_continuum : #DoubledEventuallyConstantGraph = 𝔠 := mk_extended (finite_singleton _)

/-- The space satisfies the countable chain condition. -/
theorem ccc : ∀ S : Set (Set DoubledEventuallyConstantGraph),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := ccc_extended

/-- The space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DoubledEventuallyConstantGraph :=
  not_countablyTight_extended

end TopologyByExample.DoubledEventuallyConstantGraph
