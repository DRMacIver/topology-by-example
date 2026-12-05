import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.6. Every strongly zero-dimensional space is zero-dimensional. -/
theorem isZeroDimensional_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) : IsZeroDimensional X := by
  have hX0 := hX
  obtain ⟨hne, htych, -⟩ := hX0
  refine ⟨hne, htych.1, {U | IsClopen U}, ?_, fun U hU => hU⟩
  refine isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU => hU.isOpen) ?_)
  intro a u ha hu
  -- Tychonoff: the point `a` and the closed set `uᶜ` are completely separated.
  obtain ⟨f, hfc, hf0, hf1⟩ := htych.2 a uᶜ hu.isClosed_compl (by simpa using ha)
  have hcs : CompletelySeparated ({a} : Set X) uᶜ :=
    ⟨f, hfc, fun x hx => by rw [mem_singleton_iff.1 hx]; exact hf0, hf1⟩
  -- Lemma 6.2.2 gives a clopen set between `{a}` and `u`.
  obtain ⟨U, hUc, haU, hUu⟩ := exists_isClopen_between_of_completelySeparated hX hcs
  exact ⟨U, hUc, haU (mem_singleton a), fun x hx => by simpa using hUu hx⟩

end Engelking
