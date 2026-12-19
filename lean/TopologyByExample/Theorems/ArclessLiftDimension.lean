/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArclessLift
public import TopologyByExample.Theorems.ExtendLayers
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Dimension of a simultaneous resolution

Group points of each layer according to the finite set of cuts through
their projections. Each group embeds in the product of the layer and a
finite power of the sine construction. This gives a countable-dimensional
complement to a totally disconnected subspace of a compact metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessPol.Cuts

open PolishSpaces

private theorem powers (ι : Type) [Finite ι] : CountableDimensionalSpace (ι → SineGate.Space) := by
  let := Fintype.ofFinite ι
  have : CountableDimensionalSpace SineGate.Space := SineGate.countableDimensional
  have aux (n : ℕ) : CountableDimensionalSpace (Fin n → SineGate.Space) := by
    induction n with
    | zero => exact countableDimensional_of_subsingleton
    | succ n ih =>
      have : CountableDimensionalSpace (Fin 1 → SineGate.Space) :=
        countableDimensionalSpace_of_isEmbedding (Homeomorph.funUnique _ _).isEmbedding
      have : CountableDimensionalSpace ((Fin n → SineGate.Space) × (Fin 1 → SineGate.Space)) :=
        prod_countableDimensional
      exact countableDimensionalSpace_of_isEmbedding (Fin.appendHomeomorph n 1).symm.isEmbedding
  have := aux (Fintype.card ι)
  exact countableDimensionalSpace_of_isEmbedding
    (Homeomorph.piCongrLeft (Y := fun _ ↦ SineGate.Space) (Fintype.equivFin ι)).isEmbedding

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  {M : Set X} (s : Cuts M)

/-- Point-finiteness keeps the inverse image of the layers countable-dimensional. -/
theorem countable_compl (hM : Layered M) :
    CountableDimensionalSpace ((s.proj ⁻¹' M)ᶜ : Set s.Lift) := by
  classical
  obtain ⟨F, -, he, -, hcd, -⟩ := hM
  let B (n : ℕ) (J : Finset s.Index) : Set s.Lift :=
    {z | s.proj z ∈ F n ∧ ∀ i, s.d i (s.proj z) = 0 → i ∈ J}
  have hb (n : ℕ) (J : Finset s.Index) : CountableDimensionalSpace (B n J) := by
    let f : B n J → F n × (J → SineGate.Space) :=
      fun z ↦ (⟨s.proj z.val, z.property.1⟩, fun i ↦ s.coord i.val z.val)
    have hf : IsEmbedding f := by
      refine (IsEmbedding.of_comp_iff (IsEmbedding.subtypeVal.prodMap IsEmbedding.id)).mp ?_
      exact s.keep (S := B n J) J fun _ hz ↦ hz.2
    have := hcd n
    have := powers J
    have : CountableDimensionalSpace (F n × (J → SineGate.Space)) := prod_countableDimensional
    exact countableDimensionalSpace_of_isEmbedding hf
  let D : Set s.Lift := (s.proj ⁻¹' M)ᶜ
  let V (i : ℕ × Finset s.Index) : Set D := Subtype.val ⁻¹' B i.1 i.2
  refine countableDimensional_of_countable_cover V (eq_univ_of_forall fun x ↦ ?_) ?_
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (show s.proj x.val ∈ Mᶜ from x.property))
    let t := s.finite (s.proj x.val)
    exact mem_iUnion.mpr ⟨(n, t.toFinset), hn, fun _ hi ↦ t.mem_toFinset.mpr hi⟩
  · intro i
    have := hb i.1 i.2
    let f : V i → B i.1 i.2 := fun z ↦ ⟨z.val.val, z.property⟩
    have hf : IsEmbedding f :=
      (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
        (show IsEmbedding (fun z : V i ↦ z.val.val) from
          IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
    exact countableDimensionalSpace_of_isEmbedding hf

/-- The lift of a layered space with a totally disconnected core is weakly
infinite-dimensional. -/
theorem weak (hm : IsTotallyDisconnected M) (hM : Layered M) :
    WeaklyInfiniteDimensionalSpace s.Lift := by
  have := s.compact
  refine weaklyInfiniteDimensional_of_td_remainder ?_ (s.countable_compl hM)
  have : TotallyDisconnectedSpace M := totallyDisconnectedSpace_subtype_iff.mpr hm
  apply totallyDisconnectedSpace_subtype_iff.mp
  rw [totallyDisconnectedSpace_iff]
  exact s.over.isEmbedding.isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)

end TopologyByExample.ArclessPol.Cuts
