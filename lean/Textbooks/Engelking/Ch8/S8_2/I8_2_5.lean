import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_3
open Set Topology
namespace Engelking

universe u

/-- A finite intersection of members of a uniformity is a member of it. -/
private theorem biInter_finset_mem_uniformity {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) {ι : Type u} (f : ι → Set (X × X)) (t : Finset ι)
    (hf : ∀ i ∈ t, f i ∈ U) : ⋂ i ∈ t, f i ∈ U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    obtain ⟨V, hV⟩ := hU.nonempty
    have huniv : IsDiagEntourage (univ : Set (X × X)) :=
      ⟨subset_univ _, Set.ext fun p => by simp [SetRel.inv]⟩
    simpa using hU.up V hV univ huniv (subset_univ _)
  | insert a s ha ih =>
    rw [Finset.set_biInter_insert]
    exact hU.inter _ (hf a (Finset.mem_insert_self _ _)) _
      (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

/-- Engelking 8.2.5. For a uniformity `𝒰` on a space `X`, every compact set `Z` and every open set `G`
containing `Z` admit some `V ∈ 𝒰` such that the `V`-ball `B(Z, V)` about `Z` lies in `G`. -/
theorem exists_mem_uniformity_ballOfSet_subset_of_isCompact {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U)
    (Z : Set X) (hZ : IsCompact Z) (G : Set X) (hG : IsOpen G) (hZG : Z ⊆ G) :
    ∃ V ∈ U, ballOfSet Z V ⊆ G := by
  -- For each `x ∈ Z` pick `V x ∈ 𝒰` with `B(x, 2 V x) ⊆ G`.
  have hloc : ∀ x ∈ Z, ∃ V ∈ U, ballOf x (SetRel.comp V V) ⊆ G := by
    intro x hx
    obtain ⟨W, hW, hWG⟩ := (hU.2 G).1 hG x (hZG hx)
    obtain ⟨V, hV, hVW⟩ := hU.1.comp W hW
    exact ⟨V, hV, fun y hy => hWG (mem_ballOf.2 (hVW (mem_ballOf.1 hy)))⟩
  choose! V hVU hVG using hloc
  -- The interiors of the balls `B(x, V x)`, `x ∈ Z`, cover `Z`.
  have hcov : ∀ x ∈ Z, x ∈ interior (ballOf x (V x)) := fun x hx =>
    (isNbhd_interior_ballOf_of_isUniformityOnSpace U hU x (V x) (hVU x hx)).2
  obtain ⟨t, ht⟩ := hZ.elim_finite_subcover (fun z : Z => interior (ballOf (z : X) (V z)))
    (fun _ => isOpen_interior) (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hcov x hx⟩)
  refine ⟨⋂ i ∈ t, V (i : X), biInter_finset_mem_uniformity hU.1 (fun i : Z => V (i : X)) t
    (fun i _ => hVU (i : X) i.2), ?_⟩
  intro y hy
  simp only [ballOfSet, mem_iUnion₂] at hy
  obtain ⟨x, hxZ, hxy⟩ := hy
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hxZ)
  have hix : ((i : X), x) ∈ V (i : X) := mem_ballOf.1 (interior_subset hxi)
  have hxyi : (x, y) ∈ V (i : X) := mem_iInter₂.1 (mem_ballOf.1 hxy) i hi
  exact hVG (i : X) i.2 (mem_ballOf.2 ⟨x, hix, hxyi⟩)

end Engelking
