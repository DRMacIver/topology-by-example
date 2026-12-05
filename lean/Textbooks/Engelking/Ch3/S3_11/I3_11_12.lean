import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_11

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.12. Every Lindelöf space is realcompact. -/
theorem isRealcompactSpace_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (h : IsLindelofSpace X) :
    IsRealcompactSpace X := by
  -- a Lindelöf space is regular, hence (Mathlib) normal, and T1
  obtain ⟨hT3, hL⟩ := (isLindelofSpace_iff_mathlib (X := X)).1 h
  have : NormalSpace X := NormalSpace.of_regularSpace_lindelofSpace
  have : T1Space X := inferInstance
  -- Tychonoff: Urysohn's lemma for disjoint closed sets, a point and a closed set
  have hTych : IsTychonoff X := by
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    obtain ⟨φ, hφ0, hφ1, hφI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
    refine ⟨fun y => ⟨φ y, hφI y⟩, Continuous.subtype_mk φ.continuous _,
      Subtype.ext (hφ0 (mem_singleton x)), fun y hy => Subtype.ext (hφ1 hy)⟩
  -- the characterisation 3.11.11 of realcompactness via ultrafilters in `𝒟₀(X)`
  refine (isRealcompactSpace_iff_forall_ultrafilter_functionallyClosed_countableInter_nonempty
    X hTych).2 ?_
  intro 𝓕 hU hCIP
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  -- members of `𝓕` are closed
  have hcl : ∀ Z : 𝓕, IsClosed (Z : Set X) := by
    intro Z
    obtain ⟨f, hf, hZe⟩ : IsFunctionallyClosed (Z : Set X) := hU.1.subset Z.2
    rw [hZe]
    exact isClosed_singleton.preimage hf
  -- the complements of the members of `𝓕` cover `X`, since their intersection is empty
  have hcov : (univ : Set X) ⊆ ⋃ Z : 𝓕, (Z : Set X)ᶜ := by
    intro x _
    simp only [mem_iUnion, mem_compl_iff]
    by_contra hx
    push Not at hx
    have hmem : x ∈ ⋂₀ 𝓕 := Set.mem_sInter.2 fun Z hZ => hx ⟨Z, hZ⟩
    rw [hne] at hmem
    simp at hmem
  -- Lindelöf gives a countable subcover, i.e. a countable subfamily with empty intersection
  obtain ⟨r, hrc, hrcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun Z : 𝓕 => (Z : Set X)ᶜ) (fun Z => (hcl Z).isOpen_compl) hcov
  -- the countable intersection property gives a point in the intersection, a contradiction
  obtain ⟨x, hx⟩ := hCIP.2 r hrc
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hrcov (mem_univ x))
  exact hxi (mem_iInter₂.1 hx i hi)

end Engelking
