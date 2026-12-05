import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.5. For a clopen subset `A` of a Tychonoff space `X`, its closure in the
Čech–Stone compactification `βX` (with `X` identified with its image there) is clopen in `βX`. -/
theorem isClopen_closure_image_betaCompactification_of_isClopen {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (A : Set X) (hA : IsClopen A) :
    IsClopen (closure ((betaCompactification X hX).c '' A)) := by
  classical
  show IsClopen (closure (stoneCechUnit '' A))
  -- The indicator of `A` is continuous on `X`, since `A` is clopen.
  have hg : Continuous (Set.piecewise A (fun _ : X => (1 : unitInterval)) (fun _ => 0)) := by
    refine Continuous.piecewise (fun a ha => ?_) continuous_const continuous_const
    rw [hA.frontier_eq] at ha
    exact absurd ha (Set.notMem_empty a)
  -- Its extension `F` to `βX` takes the value `1` on `cl A` and `0` on `cl Aᶜ`.
  have hF : Continuous (stoneCechExtend hg) := continuous_stoneCechExtend hg
  have hFc : ∀ x : X, stoneCechExtend hg (stoneCechUnit x) = Set.piecewise A (fun _ : X => (1 : unitInterval)) (fun _ => 0) x :=
    fun x => stoneCechExtend_stoneCechUnit hg x
  have hS1 : closure (stoneCechUnit '' A) ⊆ (stoneCechExtend hg) ⁻¹' {1} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hF)
    rintro _ ⟨x, hx, rfl⟩
    show stoneCechExtend hg (stoneCechUnit x) = 1
    rw [hFc, Set.piecewise_eq_of_mem _ _ _ hx]
  have hT1 : closure (stoneCechUnit '' Aᶜ) ⊆ (stoneCechExtend hg) ⁻¹' {0} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hF)
    rintro _ ⟨x, hx, rfl⟩
    show stoneCechExtend hg (stoneCechUnit x) = 0
    rw [hFc, Set.piecewise_eq_of_notMem _ _ _ hx]
  -- The two closures cover `βX`, since `X` is dense.
  have hcover : closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) = univ := by
    rw [← closure_union, ← image_union, union_compl_self, image_univ]
    exact denseRange_stoneCechUnit.closure_range
  have hdisj : ∀ y, y ∈ closure (stoneCechUnit '' A) → y ∉ closure (stoneCechUnit '' Aᶜ) := by
    intro y hy hy'
    have h1 : stoneCechExtend hg y = 1 := hS1 hy
    have h2 : stoneCechExtend hg y = 0 := hT1 hy'
    exact one_ne_zero (h1.symm.trans h2)
  have hcompl : closure (stoneCechUnit '' A) = (closure (stoneCechUnit '' Aᶜ))ᶜ := by
    ext y
    constructor
    · exact fun hy => hdisj y hy
    · intro hy
      have hyu : y ∈ closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) := by
        rw [hcover]; exact mem_univ y
      exact hyu.resolve_right hy
  refine ⟨isClosed_closure, ?_⟩
  rw [hcompl]
  exact isClosed_closure.isOpen_compl

end Engelking
