/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Extension
public import TopologyByExample.Spaces.ScottSplitChains
import all TopologyByExample.Spaces.ScottSplitChains

/-!
# Two opposite copies of the double arrow

Use the pair from TopologyByExample.Spaces.ScottSplitChains, before taking
its countable power. Jumps give a basis of compact opens in each factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence.Split

open ScottSequences.Split Topology.WithUpper

/-- Carry the complete chain operations across the change of topology. -/
local instance complete {D : Type} [CompleteLinearOrder D] :
    CompleteLinearOrder (WithUpper D) := ‹CompleteLinearOrder D›

theorem first : FirstCountableTopology Pair := by
  have : FirstCountableTopology (WithUpper DoubleArrow) := upper_first
  have : FirstCountableTopology (WithUpper DoubleArrowᵒᵈ) := upper_first
  infer_instance

theorem dcpo : DSpace Pair := dSpace_prod_iff.mpr ⟨upper_d, upper_d⟩

theorem cSpace : CSpace Pair :=
  cSpace_prod_iff.mpr ⟨upper_c, upper_c⟩

theorem scott : ScottTopologySpace Pair := by
  have := dcpo
  have := cSpace
  exact scottTopologySpace_of_cSpace_of_dSpace

theorem compact : CompactSpace Pair := pair_compact

section Order

variable {D : Type} [CompleteLinearOrder D] [TopologicalSpace D] [IsUpper D]

theorem prespectral_of_jumps
    (h : ∀ {p q : D}, p < q → ∃ c d, p ≤ c ∧ c ⋖ d ∧ d ≤ q) : PrespectralSpace D := by
  have compact_ray (p : D) : IsCompact (Ici p) := by
    have he : Ici p = saturation {p} := by
      ext x
      rw [saturation_singleton_eq]
      exact spec.symm
    rw [he]
    exact isCompact_saturation_singleton _
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.1) ?_
  intro x U hx ho
  rcases (IsUpper.isTopologicalSpace_basis U).mp ho with rfl | ⟨a, rfl⟩
  · exact ⟨_, ⟨isOpen_univ, by simpa using compact_ray ⊥⟩, mem_univ _, Subset.rfl⟩
  obtain ⟨c, d, hac, hcd, hdx⟩ := h (lt_of_not_ge (show ¬x ≤ a from hx))
  have he : Ici d = Ioi c := Set.ext fun _ ↦
    ⟨fun h ↦ hcd.lt.trans_le h, hcd.ge_of_gt⟩
  refine ⟨Ici d, ⟨he.symm ▸ isOpen_Ioi, compact_ray _⟩, hdx, ?_⟩
  exact fun _ hy ↦ (hac.trans_lt (hcd.lt.trans_le hy)).not_ge

theorem sup_continuous : Continuous fun p : D × D ↦ p.1 ⊔ p.2 := by
  refine continuous_def.mpr fun U ho ↦ ?_
  have he : (fun p : D × D ↦ p.1 ⊔ p.2) ⁻¹' U = Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' U := by
    ext ⟨x,y⟩
    change x ⊔ y ∈ U ↔ x ∈ U ∨ y ∈ U
    constructor
    · rcases le_total x y with h | h
      · rw [sup_eq_right.mpr h]
        exact .inr
      rw [sup_eq_left.mpr h]
      exact .inl
    rintro (he | he)
    · exact IsUpper.isUpperSet_of_isOpen ho le_sup_left he
    exact IsUpper.isUpperSet_of_isOpen ho le_sup_right he
  rw [he]
  exact (ho.preimage continuous_fst).union (ho.preimage continuous_snd)

end Order

theorem prespectral : PrespectralSpace Pair := by
  have hp : PrespectralSpace (WithUpper DoubleArrow) :=
    prespectral_of_jumps DoubleArrow.exists_covBy_between
  have hq : PrespectralSpace (WithUpper DoubleArrowᵒᵈ) := by
    apply prespectral_of_jumps
    intro p q h
    obtain ⟨a, b, ha, hab, hb⟩ := DoubleArrow.exists_covBy_between (p := q) (q := p) h
    exact ⟨b, a, hb, hab.toDual, ha⟩
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro ⟨x,y⟩ U he ho
  obtain ⟨V, W, hv, hw, hx, hy, h⟩ := isOpen_prod_iff.mp ho _ _ he
  obtain ⟨F, ⟨hf, hc⟩, hfx, hfv⟩ := hp.isTopologicalBasis.exists_subset_of_mem_open hx hv
  obtain ⟨G, ⟨hg, hd⟩, hgy, hgw⟩ := hq.isTopologicalBasis.exists_subset_of_mem_open hy hw
  exact ⟨F ×ˢ G, ⟨hf.prod hg, hc.prod hd⟩, ⟨hfx, hgy⟩, (prod_mono hfv hgw).trans h⟩

theorem coherent : CoherentSpace Pair where
  isCompact_inter S T hs hs' ht ht' := by
    have he : S ∩ T = (fun p : Pair × Pair ↦ p.1 ⊔ p.2) '' (S ×ˢ T) := by
      refine Subset.antisymm (fun x hx ↦ ⟨(x,x), hx, sup_idem x⟩) ?_
      rintro _ ⟨⟨x,y⟩, ⟨hx, hy⟩, rfl⟩
      exact ⟨isSaturated_iff_forall_specLE.mp hs' x hx _ (pair_spec.mpr le_sup_left),
        isSaturated_iff_forall_specLE.mp ht' y hy _ (pair_spec.mpr le_sup_right)⟩
    rw [he]
    have hf : Continuous fun p : Pair × Pair ↦ p.1 ⊔ p.2 :=
      (sup_continuous.comp (continuous_fst.fst.prodMk continuous_snd.fst)).prodMk
        (sup_continuous.comp (continuous_fst.snd.prodMk continuous_snd.snd))
    exact (hs.prod ht).image hf

/-- Coordinates in the same underlying chain but with opposite topologies. -/
def pt (x y : DoubleArrow) : Pair := (toUpper x, toUpper (OrderDual.toDual y))

/-- The diagonal is a compact antichain. -/
def K : Set Pair := range fun x ↦ pt x x

theorem compact_K : IsCompact K :=
  isCompact_range (continuous_toUpper.prodMk (continuous_toUpper.comp continuous_toDual))

/-- Extend the pair by one point below the diagonal. -/
abbrev Space := Cone K

/-- The new point. -/
abbrev root : Space := apex K

end TopologyByExample.ScottGame.Convergence.Split
