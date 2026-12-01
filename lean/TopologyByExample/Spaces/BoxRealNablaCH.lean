/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealEventualBoxes
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Clopen refinements of the nabla quotient under CH

A clopen cover indexed by omega one becomes a disjoint clopen cover by
subtracting all earlier members. Each initial segment is countable, so its
union is clopen in the nabla quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.BoxRealPower

/-- Under CH the nabla quotient can be enumerated by omega one. -/
theorem nabla_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ e : OmegaOne → Nabla, Function.Surjective e := by
  have : Nonempty Nabla := ⟨toNabla default⟩
  have hc : #Nabla ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact (Cardinal.mk_le_of_surjective isQuotientMap_toNabla.surjective).trans_eq cardinality
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Under CH every open cover of the nabla quotient has a disjoint clopen refinement. -/
theorem nabla_disjoint_clopen_refinement (hCH : continuum.{0} = aleph 1)
    {ι : Type*} (U : ι → Set Nabla) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = Set.univ) :
    ∃ V : OmegaOne → Set Nabla, (∀ a, IsClopen (V a)) ∧
      (⋃ a, V a = Set.univ) ∧ Pairwise (fun a b ↦ Disjoint (V a) (V b)) ∧ ∀ a, ∃ i, V a ⊆ U i := by
  obtain ⟨e, he⟩ := nabla_enumeration hCH
  have hchoose : ∀ a, ∃ C : Set Nabla, IsClopen C ∧ e a ∈ C ∧ ∃ i, C ⊆ U i := by
    intro a
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ (e a))
    obtain ⟨C, hC, ha, hsub⟩ := nabla_exists_isClopen_mem (hU i) hi
    exact ⟨C, hC, ha, i, hsub⟩
  choose C hC heC hiC using hchoose
  let V : OmegaOne → Set Nabla := fun a ↦ C a \ ⋃ b : Iio a, C b
  have hV : ∀ a, IsClopen (V a) := by
    intro a
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (hC a).diff (nabla_isClopen_iUnion _ fun b : Iio a ↦ hC b)
  have hd : Pairwise (fun a b ↦ Disjoint (V a) (V b)) := by
    intro a b hab
    apply disjoint_left.mpr
    intro x hxa hxb
    rcases lt_or_gt_of_ne hab with hab | hba
    · exact hxb.2 (mem_iUnion.mpr ⟨⟨a, hab⟩, hxa.1⟩)
    · exact hxa.2 (mem_iUnion.mpr ⟨⟨b, hba⟩, hxb.1⟩)
  refine ⟨V, hV, eq_univ_iff_forall.mpr ?_, hd, fun a ↦ ?_⟩
  · intro x
    obtain ⟨a, ha⟩ := he x
    have hne : {b | x ∈ C b}.Nonempty := ⟨a, ha ▸ heC a⟩
    obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min {b | x ∈ C b} hne
    refine mem_iUnion.mpr ⟨b, hb, ?_⟩
    rintro hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hx
    exact hmin c hc c.property
  · obtain ⟨i, hi⟩ := hiC a
    exact ⟨i, fun _ hx ↦ hi hx.1⟩

/-- Under CH the nabla quotient is paracompact. -/
theorem nabla_paracompact (hCH : continuum.{0} = aleph 1) : ParacompactSpace Nabla := by
  constructor
  intro ι U hU hcover
  obtain ⟨V, hV, hcoverV, hd, href⟩ := nabla_disjoint_clopen_refinement hCH U hU hcover
  refine ⟨OmegaOne, V, fun a ↦ (hV a).isOpen, hcoverV, ?_, href⟩
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcoverV.symm ▸ mem_univ x)
  refine ⟨V a, (hV a).isOpen.mem_nhds ha, (finite_singleton a).subset ?_⟩
  intro b hb
  change b = a
  by_contra hne
  obtain ⟨y, hyb, hya⟩ := hb
  exact disjoint_left.mp (hd hne) hyb hya

end TopologyByExample.BoxRealPower
