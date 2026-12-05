import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_1
import Engelking.Ch3.S3_11.I3_11_4
import Engelking.Ch3.S3_11.I3_11_5
open Set Topology
namespace Engelking

universe u

/-- Private helper: a realcompact space is Hausdorff, since it is Tychonoff (so `T₁` and completely
regular, hence `T₃`). -/
private theorem i3116_t2_of_realcompact {Y : Type u} [TopologicalSpace Y]
    (h : IsRealcompactSpace Y) : T2Space Y := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.mp h.isTychonoff
  have : T1Space Y := h1
  have : CompletelyRegularSpace Y := h2
  infer_instance

/-- Private helper: the empty space is realcompact. Any embedding of it has empty range, which is
closed, so condition (RC1) (which demands the range be non-closed) can never hold. -/
private theorem i3116_realcompact_of_isEmpty {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] :
    IsRealcompactSpace Y := by
  refine ⟨?_, ?_⟩
  · rw [isTychonoff_iff]
    exact ⟨inferInstance, inferInstance⟩
  · rintro ⟨Z, τ, r, _, hRC1, _⟩
    apply hRC1.2.1
    rw [Set.range_eq_empty, closure_empty]

/-- Engelking 3.11.6. The limit of an inverse system whose spaces are all realcompact is realcompact.
The index set and the spaces `X σ` live in the same universe `Type u`, so that the limit (a subspace of
a product of such spaces) lies in `Type u` as well, which is the universe `IsRealcompactSpace` expects. -/
theorem isRealcompactSpace_limit_of_inverseSystem
    {Idx : Type u} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hreal : ∀ σ, IsRealcompactSpace (X σ)) :
    IsRealcompactSpace S.Limit := by
  by_cases hne : ∀ σ, Nonempty (X σ)
  · -- The limit is the set of threads, a closed subset of the product (the spaces are Hausdorff),
    -- and the product of realcompact spaces is realcompact (3.11.5). Closed subspaces of
    -- realcompact spaces are realcompact (3.11.4).
    have : ∀ σ, T2Space (X σ) := fun σ => i3116_t2_of_realcompact (hreal σ)
    have hP : IsRealcompactSpace (∀ σ, X σ) := (isRealcompactSpace_pi_iff hne).mpr hreal
    have hcl : IsClosed {x : ∀ σ, X σ | S.IsThread x} := isClosed_threads_of_t2 S
    exact isRealcompactSpace_of_isClosed hP hcl
  · -- Some factor is empty, so there are no threads and the limit is empty, hence realcompact.
    obtain ⟨σ, hσ⟩ := not_forall.mp hne
    rw [not_nonempty_iff] at hσ
    have : IsEmpty S.Limit :=
      ⟨fun x => IsEmpty.false (x.1 σ)⟩
    exact i3116_realcompact_of_isEmpty

end Engelking
