import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_3
import Engelking.Ch3.S3_1.I3_1_4

open Set Topology

namespace Engelking

universe u

/-- A locally compact space in Engelking's sense is Hausdorff: if two distinct points could not be
separated, then, taking a neighbourhood `U` of one of them with compact Hausdorff closure, the other
point lies in that closure, and separating it from the first point inside the closure yields a
separation in the whole space. -/
private theorem t2Space_of_isLocallyCompactSpace_aux {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine (t2Space_iff X).2 fun p q hpq => ?_
  obtain ⟨U, ⟨hUo, hpU⟩, hK⟩ := hX p
  have hK' := (Engelking.isCompactSpace_iff).1 hK
  have : T2Space ↥(closure U) := hK'.1
  by_cases hqK : q ∈ closure U
  · have hpK : p ∈ closure U := subset_closure hpU
    have hne : (⟨p, hpK⟩ : ↥(closure U)) ≠ ⟨q, hqK⟩ := fun h => hpq (congrArg Subtype.val h)
    obtain ⟨G, H, hG, hH, hpG, hqH, hGH⟩ := t2_separation hne
    obtain ⟨O, hO, hOG⟩ := isOpen_induced_iff.mp hG
    obtain ⟨O', hO', hOG'⟩ := isOpen_induced_iff.mp hH
    refine ⟨O ∩ U, O', hO.inter hUo, hO', ⟨?_, hpU⟩, ?_, ?_⟩
    · have : (⟨p, hpK⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' O := by rw [hOG]; exact hpG
      exact this
    · have : (⟨q, hqK⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' O' := by rw [hOG']; exact hqH
      exact this
    · refine Set.disjoint_left.2 fun z hz1 hz2 => ?_
      have hzK : z ∈ closure U := subset_closure hz1.2
      have hzG : (⟨z, hzK⟩ : ↥(closure U)) ∈ G := by rw [← hOG]; exact hz1.1
      have hzH : (⟨z, hzK⟩ : ↥(closure U)) ∈ H := by rw [← hOG']; exact hz2
      exact Set.disjoint_left.1 hGH hzG hzH
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hpU, hqK, ?_⟩
    exact Set.disjoint_left.2 fun z hz1 hz2 => hz2 (subset_closure hz1)

/-- Engelking 3.3.2. Given a locally compact space `X`, a compact subspace `A` of `X`, and an open
set `V ⊇ A`, there is an open set `U` with `A ⊆ U`, whose closure lies in `V` and is compact. -/
theorem exists_isOpen_subset_closure_subset_of_isLocallyCompactSpace_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X)
    {A V : Set X} (hA : IsCompactSpace ↥A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ IsCompactSpace ↥(closure U) := by
  have : T2Space X := t2Space_of_isLocallyCompactSpace_aux hX
  have hLC : LocallyCompactSpace X := (Engelking.isLocallyCompactSpace_iff_locallyCompactSpace).1 hX
  have hAc : IsCompact A := isCompact_iff_compactSpace.2 ((Engelking.isCompactSpace_iff).1 hA).2
  obtain ⟨L, hL, hAL, hLV⟩ := exists_compact_between hAc hV hAV
  have hclU : closure (interior L) ⊆ L := closure_minimal interior_subset hL.isClosed
  have hcl : IsCompact (closure (interior L)) :=
    hL.of_isClosed_subset isClosed_closure hclU
  refine ⟨interior L, isOpen_interior, hAL, hclU.trans hLV, ?_⟩
  exact (Engelking.isCompactSpace_iff).2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

end Engelking
