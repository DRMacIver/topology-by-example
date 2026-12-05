import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u v

/-- Helper: in a compact space whose quasi-components are singletons, the points are closed and every open set is
a union of clopen sets (the space is zero-dimensional). -/
private theorem t1_zeroDimensional_of_compact_qc {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (h : ∀ x : X, quasiComponent x = {x}) : T1Space X ∧ ZeroDimensionalSpace X := by
  have key : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
    intro x U hU hxU
    have hF' : ∀ y : X, ∃ F : Set X, IsClopen F ∧ x ∈ F ∧ (y ≠ x → y ∉ F) := by
      intro y
      by_cases hyx : y = x
      · exact ⟨univ, isClopen_univ, mem_univ x, fun h' => (h' hyx).elim⟩
      · have hy : y ∉ quasiComponent x := by
          rw [h x]
          exact fun hm => hyx (Set.mem_singleton_iff.1 hm)
        rw [mem_quasiComponent] at hy
        simp only [not_forall] at hy
        obtain ⟨F, hFc, hxF, hyF⟩ := hy
        exact ⟨F, hFc, hxF, fun _ => hyF⟩
    choose F hFc hFx hFy using hF'
    have hcov : Uᶜ ⊆ ⋃ y, (F y)ᶜ := by
      intro z hz
      have hne : z ≠ x := fun hzx => hz (by rw [hzx]; exact hxU)
      exact mem_iUnion.2 ⟨z, fun hzF => hFy z hne hzF⟩
    obtain ⟨t, ht⟩ := (hU.isClosed_compl.isCompact).elim_finite_subcover (fun y => (F y)ᶜ)
      (fun y => isOpen_compl_iff.2 (hFc y).isClosed) hcov
    refine ⟨⋂ y ∈ t, F y, isClopen_biInter_finset (fun y _ => hFc y), mem_iInter₂.2 fun y _ => hFx y, ?_⟩
    intro z hz
    by_contra hzU
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
    exact hzy (mem_iInter₂.1 hz y hyt)
  have hbasis : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs => hs.isOpen) fun a U haU hU => by
      obtain ⟨V, hV, haV, hVU⟩ := key a U hU haU
      exact ⟨V, hV, haV, hVU⟩
  exact ⟨⟨fun x => by rw [← h x]; exact isClosed_quasiComponent x⟩,
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 hbasis⟩

/-- Engelking 6.2.D.zd-mapping-light. Every zero-dimensional mapping is light. -/
theorem isLightMapping_of_isZeroDimensionalMapping {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsZeroDimensionalMapping f) :
    IsLightMapping f := by
  refine ⟨hf.1, fun y => ?_⟩
  rcases hf.2 y with h | h
  · rw [h]
    infer_instance
  · obtain ⟨_, _, _⟩ := isZeroDimensional_iff.1 h
    infer_instance

/-- Engelking 6.2.D.zd-mapping-light. For a mapping all of whose fibres are compact spaces, being light
is equivalent to being zero-dimensional. -/
theorem isLightMapping_iff_isZeroDimensionalMapping_of_compactFibres {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hcompact : ∀ y : Y, IsCompactSpace ↥(f ⁻¹' {y})) :
    IsLightMapping f ↔ IsZeroDimensionalMapping f := by
  constructor
  · intro hl
    refine ⟨hl.1, fun y => ?_⟩
    by_cases hne : (f ⁻¹' {y}).Nonempty
    · right
      have htd : TotallyDisconnectedSpace ↥(f ⁻¹' {y}) := hl.2 y
      have : CompactSpace ↥(f ⁻¹' {y}) := (hcompact y).2
      have hqc : ∀ x : ↥(f ⁻¹' {y}), quasiComponent x = {x} := by
        intro x
        rw [quasiComponent_eq_connectedComponent (hcompact y) x]
        exact connectedComponent_eq_singleton x
      obtain ⟨hT1, hZ⟩ := t1_zeroDimensional_of_compact_qc hqc
      exact isZeroDimensional_iff.2 ⟨hne.to_subtype, hT1, hZ⟩
    · left
      exact not_nonempty_iff_eq_empty.1 hne
  · intro hz
    exact isLightMapping_of_isZeroDimensionalMapping f hz

end Engelking
