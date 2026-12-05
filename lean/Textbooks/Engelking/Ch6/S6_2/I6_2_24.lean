import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_29
import Engelking.Ch6.S6_2.I6_2_9
import Engelking.Ch6.S6_2.I6_2_21
open Set Topology
namespace Engelking

universe u

/-- A point `a` lies in the quasi-component of `x` exactly when `a` and `x` are related by
the component decomposition. -/
private lemma connectedComponentSetoid_rel_iff_mem_quasiComponent {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (a x : X) :
    connectedComponentSetoid X a x ↔ a ∈ quasiComponent x := by
  change connectedComponent a = connectedComponent x ↔ a ∈ quasiComponent x
  rw [quasiComponent_eq_connectedComponent hX x, connectedComponent_eq_iff_mem]

/-- Compactness step: if the quasi-component of `x` misses a closed set `A`, some clopen set
containing `x` misses `A`. The quasi-component is the intersection of the clopen sets containing
`x`, and the finite-intersection property of a compact set gives a finite sub-intersection. -/
private lemma exists_clopen_avoiding {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (x : X) (A : Set X) (hA : IsClosed A) (hxA : quasiComponent x ∩ A = ∅) :
    ∃ F : Set X, IsClopen F ∧ x ∈ F ∧ F ∩ A = ∅ := by
  have hI : (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) = quasiComponent x := by
    ext y
    constructor
    · intro hy
      rw [mem_quasiComponent]
      intro F hF hxF
      exact mem_iInter.1 hy ⟨F, hF, hxF⟩
    · intro hy
      rw [mem_quasiComponent] at hy
      refine mem_iInter.2 fun s => hy s.1 s.2.1 s.2.2
  have hdisj : Disjoint A (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) := by
    rw [hI, Set.disjoint_left]
    intro a ha haq
    exact (Set.eq_empty_iff_forall_notMem.1 hxA) a ⟨haq, ha⟩
  have hAc : IsCompact A := hA.isCompact
  obtain ⟨T, hT⟩ := hAc.elim_finite_subfamily_closed
    (fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hdisj
  refine ⟨⋂ s ∈ T, s.1, isClopen_biInter_finset (fun s _ => s.2.1), mem_iInter₂.2 fun s _ => s.2.2, ?_⟩
  exact Set.disjoint_iff_inter_eq_empty.1 hT.symm

/-- Engelking 6.2.24. For a compact space `X`, the decomposition of `X` into quasi-components gives the
same partition as the decomposition into components: two points lie in the same component exactly when
they lie in the same quasi-component. -/
theorem mem_connectedComponent_iff_mem_quasiComponent_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x y : X) :
    y ∈ connectedComponent x ↔ y ∈ quasiComponent x := by
  rw [quasiComponent_eq_connectedComponent hX x]

/-- Engelking 6.2.24. For a compact space `X`, the relation of lying in the same component is a closed
equivalence relation on `X`: the natural quotient mapping `X → X/E` is a closed mapping. -/
theorem isClosedEquivalence_connectedComponentSetoid_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsClosedEquivalence (connectedComponentSetoid X) := by
  have : CompactSpace X := hX.2
  rw [isClosedEquivalence_iff_union]
  intro A hA
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hxA : quasiComponent x ∩ A = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro a ⟨haq, ha⟩
    exact hx ⟨a, ha, (connectedComponentSetoid_rel_iff_mem_quasiComponent hX a x).2 haq⟩
  obtain ⟨F, hF, hxF, hFA⟩ := exists_clopen_avoiding (X := X) x A hA hxA
  refine ⟨F, ?_, hF.isOpen, hxF⟩
  rintro z hz ⟨a, ha, hza⟩
  have hq := (connectedComponentSetoid_rel_iff_mem_quasiComponent hX a z).1 hza
  have haF : a ∈ F := mem_quasiComponent.1 hq F hF hz
  exact Set.eq_empty_iff_forall_notMem.1 hFA a ⟨haF, ha⟩

/-- Engelking 6.2.24. For a compact space `X`, the quotient space `X/E` of the component decomposition
is compact (in Engelking's sense, so Hausdorff as well). -/
theorem isCompactSpace_connectedComponents_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsCompactSpace (ConnectedComponents X) := by
  have : CompactSpace X := hX.2
  have : T2Space X := hX.1
  exact ⟨inferInstance, inferInstanceAs (CompactSpace (Quotient (connectedComponentSetoid X)))⟩

/-- Engelking 6.2.24. For a compact, non-empty space `X`, the quotient space `X/E` of the component
decomposition is zero-dimensional. The hypothesis `Nonempty X` is needed because the book's
zero-dimensional spaces are non-empty, and the quotient of the empty space is empty. -/
theorem isZeroDimensional_connectedComponents_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (hne : Nonempty X) :
    IsZeroDimensional (ConnectedComponents X) := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have : Nonempty (ConnectedComponents X) := by
    have := hne
    infer_instance
  
  have : CompactSpace (ConnectedComponents X) := (isCompactSpace_connectedComponents_of_isCompactSpace hX).2
  have : LocallyCompactSpace (ConnectedComponents X) := inferInstance
  exact isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact inferInstance inferInstance
    (isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance)

end Engelking
