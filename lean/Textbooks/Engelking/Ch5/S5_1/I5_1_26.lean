import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_25
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.26. A separable paracompact space is a Lindelöf space. -/
theorem isLindelofSpace_of_separable_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hS : Separable X) (hP : IsParacompact X) :
    IsLindelofSpace X := by
  -- A separable space has a countable dense set `A`.
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hS
  obtain ⟨A, hAc, hAd⟩ := TopologicalSpace.exists_countable_dense X
  -- A paracompact space is T2 and paracompact, hence normal and regular.
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hP
  have : T2Space X := hT2
  have : ParacompactSpace X := hPC
  have : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
  have : T3Space X := inferInstance
  -- The countable dense set `A` is Lindelöf as a subspace (countable spaces are Lindelöf).
  have : Countable A := hAc.to_subtype
  have hAL : IsLindelofSpace A := isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  -- Engelking 5.1.25 applies to the dense Lindelöf subspace `A`.
  exact isLindelofSpace_of_isParacompact_dense_lindelof_subspace hP A hAd hAL

end Engelking
