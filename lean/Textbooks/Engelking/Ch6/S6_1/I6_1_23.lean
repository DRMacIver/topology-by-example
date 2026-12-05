import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch6.S6_1.I6_1_22
open Set Topology
namespace Engelking

universe u

/-- Key step of 6.1.23: if the quasi-component `Q` of `x` is covered by two open sets `u`, `v`
with `x ∈ u` and no point of `Q` lying in both, then `Q` misses `v`. This is the book's argument:
the two pieces of `Q` are closed and disjoint, so normality and the finite reduction (3.1.5)
give a clopen set `F ⊇ Q` inside `U ∪ V`, and `U ∩ F` is a clopen set containing `x`. -/
private theorem quasiComponent_disjoint_piece {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x : X) (u v : Set X) (hu : IsOpen u) (hv : IsOpen v)
    (hcov : quasiComponent x ⊆ u ∪ v) (hxu : x ∈ u)
    (hdisj : quasiComponent x ∩ (u ∩ v) = ∅) :
    ∀ y ∈ quasiComponent x, y ∉ v := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have hQc : IsClosed (quasiComponent x) := isClosed_quasiComponent x
  have hxQ : x ∈ quasiComponent x := mem_quasiComponent_self x
  have hxv : x ∉ v := fun hxv =>
    (Set.eq_empty_iff_forall_notMem.1 hdisj) x ⟨hxQ, hxu, hxv⟩
  -- The two pieces of the quasi-component: closed, disjoint, and covering it.
  have hX1 : IsClosed (quasiComponent x ∩ vᶜ) := hQc.inter hv.isClosed_compl
  have hX2 : IsClosed (quasiComponent x ∩ uᶜ) := hQc.inter hu.isClosed_compl
  have hdisj12 : Disjoint (quasiComponent x ∩ vᶜ) (quasiComponent x ∩ uᶜ) := by
    rw [Set.disjoint_left]
    rintro y ⟨_, hyv⟩ ⟨hyQ, hyu⟩
    rcases hcov hyQ with h | h
    · exact hyu h
    · exact hyv h
  -- Normality gives disjoint open sets `U ⊇ X₁` and `V ⊇ X₂`.
  obtain ⟨U, V, hUo, hVo, hX1U, hX2V, hUV⟩ := normal_separation hX1 hX2 hdisj12
  -- Hence `Q ⊆ U ∪ V`.
  have hQUV : quasiComponent x ⊆ U ∪ V := by
    intro y hy
    by_cases hyv : y ∈ v
    · by_cases hyu : y ∈ u
      · exact absurd ⟨hy, hyu, hyv⟩ (Set.eq_empty_iff_forall_notMem.1 hdisj y)
      · exact Or.inr (hX2V ⟨hy, hyu⟩)
    · exact Or.inl (hX1U ⟨hy, hyv⟩)
  -- Corollary 3.1.5: finitely many clopen sets containing `x` have intersection inside `U ∪ V`.
  have hinter : (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) ⊆ U ∪ V := by
    intro y hy
    apply hQUV
    rw [mem_quasiComponent]
    intro F hF hxF
    exact mem_iInter.1 hy ⟨F, hF, hxF⟩
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace (hUo.union hVo) hX
    (fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hinter
  have hFcl : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxF : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hFdef : (⋂ s ∈ T, s.1) = F at hFcl hxF hT
  -- `U ∩ F` is clopen: it equals `F ∩ V ᶜ` because `F ⊆ U ∪ V` and `U ∩ V = ∅`.
  have hWeq : U ∩ F = F ∩ Vᶜ := by
    ext y
    constructor
    · rintro ⟨hyU, hyF⟩
      exact ⟨hyF, fun hyV => Set.disjoint_left.1 hUV hyU hyV⟩
    · rintro ⟨hyF, hyV⟩
      rcases hT hyF with h | h
      · exact ⟨h, hyF⟩
      · exact absurd h hyV
  have hWclopen : IsClopen (U ∩ F) := by
    constructor
    · rw [hWeq]
      exact hFcl.isClosed.inter hVo.isClosed_compl
    · exact hUo.inter hFcl.isOpen
  have hxW : x ∈ U ∩ F := ⟨hX1U ⟨hxQ, hxv⟩, hxF⟩
  have hQW : quasiComponent x ⊆ U ∩ F := fun y hy =>
    (mem_quasiComponent.1 hy) (U ∩ F) hWclopen hxW
  -- Conclude: a point of `Q` in `V` would lie in `X₂ ⊆ U ∩ V = ∅`.
  intro y hy hyv
  by_cases hyu : y ∈ u
  · exact (Set.eq_empty_iff_forall_notMem.1 hdisj) y ⟨hy, hyu, hyv⟩
  · have hyV : y ∈ V := hX2V ⟨hy, hyu⟩
    have hyU : y ∈ U := (hQW hy).1
    exact Set.disjoint_left.1 hUV hyU hyV

/-- Engelking 6.1.23. In a compact space, the component of a point coincides with its
quasi-component. Compactness is Engelking's `IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem connectedComponent_eq_quasiComponent_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x : X) :
    connectedComponent x = quasiComponent x := by
  refine Subset.antisymm (connectedComponent_subset_quasiComponent_of_point x) ?_
  -- By 6.1.22 it suffices that the quasi-component is preconnected: then it lies in the component.
  have hpre : IsPreconnected (quasiComponent x) := by
    rw [isPreconnected_iff_subset_of_disjoint]
    intro u v hu hv hcov hdisj
    by_cases hxu : x ∈ u
    · left
      intro y hy
      rcases hcov hy with h | h
      · exact h
      · exact absurd h (quasiComponent_disjoint_piece hX x u v hu hv hcov hxu hdisj y hy)
    · have hxv : x ∈ v := (hcov (mem_quasiComponent_self x)).resolve_left hxu
      have hcov' : quasiComponent x ⊆ v ∪ u := fun y hy => by
        rcases hcov hy with h | h
        · exact Or.inr h
        · exact Or.inl h
      have hdisj' : quasiComponent x ∩ (v ∩ u) = ∅ := by
        rw [Set.inter_comm v u]
        exact hdisj
      right
      intro y hy
      rcases hcov hy with h | h
      · exact absurd h (quasiComponent_disjoint_piece hX x v u hv hu hcov' hxv hdisj' y hy)
      · exact h
  exact hpre.subset_connectedComponent (mem_quasiComponent_self x)

end Engelking
