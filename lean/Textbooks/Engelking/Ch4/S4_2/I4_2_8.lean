import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch4.S4_1.I4_1_16
import Engelking.Ch4.S4_1.I4_1_18
import Engelking.Ch4.S4_2.I4_2_3
open Set Topology
namespace Engelking

universe u

/-- A continuous embedding cannot increase the weight: pulling back a base of the target along
the embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- The Tychonoff cube `I^{ℵ₀}` (in the universe `u` of the space under study) is metrizable.
It is a countable product of metrizable spaces; this is the content of 4.2.3 in this universe. -/
private theorem isMetrizable_tychonoffCube_aleph0 :
    IsMetrizable (TychonoffCube.{u} Cardinal.aleph0) := by
  rw [isMetrizable_iff_metrizableSpace]
  have : Countable (Cardinal.aleph0.{u}).out :=
    Cardinal.mk_le_aleph0_iff.1 (Cardinal.mk_out _).le
  infer_instance

/-- Engelking 4.2.8. A compact space (Engelking's sense, which includes the Hausdorff axiom) is
metrizable if and only if it is second-countable. -/
theorem isMetrizable_iff_secondCountable_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsMetrizable X ↔ SecondCountable X := by
  obtain ⟨hT2, hCpt⟩ := hX
  have := hT2
  have := hCpt
  constructor
  · intro hM
    -- Compact metrizable spaces are Lindelöf, hence second-countable by 4.1.16.
    exact (secondCountable_iff_isLindelofSpace_of_isMetrizable hM).2
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  · intro hS
    -- A compact Hausdorff space is Tychonoff.
    have hTX : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    set C : Type u := TychonoffCube.{u} Cardinal.aleph0 with hCdef
    have hC : IsTychonoffOfWeight Cardinal.aleph0 C :=
      ⟨isTychonoff_tychonoffCube Cardinal.aleph0 le_rfl, weight_tychonoffCube Cardinal.aleph0 le_rfl⟩
    have hCw : weight C = Cardinal.aleph0 := weight_tychonoffCube Cardinal.aleph0 le_rfl
    have hCsec : SecondCountableTopology C := secondCountable_iff.1 (le_of_eq hCw)
    have hCmetr : TopologicalSpace.MetrizableSpace C := isMetrizable_iff_metrizableSpace.1 isMetrizable_tychonoffCube_aleph0
    have hSX : SecondCountableTopology X := secondCountable_iff.1 hS
    -- The product `X × I^{ℵ₀}` is Tychonoff and second-countable of weight exactly `ℵ₀`.
    have hYT : IsTychonoff (X × C) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
    have hYsec : SecondCountable (X × C) := secondCountable_iff.2 inferInstance
    rcases isEmpty_or_nonempty X with hE | hne
    · have := hE
      exact isMetrizable_iff_metrizableSpace.2 inferInstance
    · obtain ⟨x0⟩ := hne
      have hle : weight C ≤ weight (X × C) :=
        weight_le_of_isEmbedding' (Function.LeftInverse.isEmbedding (f := Prod.snd)
          (g := fun y : C => (x0, y)) (fun _ => rfl) continuous_snd (by fun_prop))
      have hYw : weight (X × C) = Cardinal.aleph0 := by
        rw [hCw] at hle
        exact le_antisymm hYsec hle
      -- By 2.3.23, `X × I^{ℵ₀}` embeds in `I^{ℵ₀}`.
      obtain ⟨e, he⟩ := isEmbeddableIn_tychonoffCube Cardinal.aleph0 le_rfl (X × C) ⟨hYT, hYw⟩
      -- Restricting to the slice `X × {c₀}` embeds `X` in `I^{ℵ₀}`.
      let c0 : C := fun _ => 0
      have hslice : Topology.IsEmbedding (fun x : X => (x, c0)) :=
        Function.LeftInverse.isEmbedding (f := Prod.fst) (g := fun x : X => (x, c0))
          (fun _ => rfl) continuous_fst (by fun_prop)
      have hemb : Topology.IsEmbedding (fun x : X => e (x, c0)) := he.comp hslice
      -- A subspace of a metrizable space is metrizable.
      exact isMetrizable_iff_metrizableSpace.2 hemb.metrizableSpace

end Engelking
