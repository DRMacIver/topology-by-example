import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Helper: if `T` is a subset of `βX` containing the image of `X`, then the Stone–Čech compactification
of `T` is homeomorphic to that of `X`, by a map fixing `T`. Both extension maps are obtained from the
universal property, and the identities are checked on the dense images of the units. -/
private theorem stoneCech_subspace_homeo {X : Type u} [TopologicalSpace X] (T : Set (StoneCech X))
    (hXT : Set.range (stoneCechUnit : X → StoneCech X) ⊆ T) :
    ∃ h : StoneCech T ≃ₜ StoneCech X, ∀ t : T, h (stoneCechUnit t) = t.1 := by
  -- the unit of `X`, viewed as a map into the subspace `T`
  let ι : X → T := fun x => ⟨stoneCechUnit x, hXT ⟨x, rfl⟩⟩
  have hιcont : Continuous ι := continuous_stoneCechUnit.subtype_mk _
  have hdense : DenseRange ι := by
    intro t
    have h1 : ((↑) : T → StoneCech X) ∘ ι = stoneCechUnit := rfl
    rw [closure_subtype, ← Set.range_comp, h1, denseRange_stoneCechUnit.closure_range]
    exact mem_univ _
  -- extension of the inclusion `T ⊆ βX` to `βT → βX`
  let φ : StoneCech T → StoneCech X := stoneCechExtend (continuous_subtype_val : Continuous (Subtype.val : T → StoneCech X))
  have hφ : ∀ t : T, φ (stoneCechUnit t) = t.1 := fun t => stoneCechExtend_stoneCechUnit _ t
  have hφc : Continuous φ := continuous_stoneCechExtend _
  -- extension of `x ↦ unit of ι x` to `βX → βT`
  have hgc : Continuous (fun x : X => stoneCechUnit (ι x)) := continuous_stoneCechUnit.comp hιcont
  let ψ : StoneCech X → StoneCech T := stoneCechExtend hgc
  have hψ : ∀ x : X, ψ (stoneCechUnit x) = stoneCechUnit (ι x) :=
    fun x => stoneCechExtend_stoneCechUnit hgc x
  have hψc : Continuous ψ := continuous_stoneCechExtend hgc
  -- `ψ` restricted to `T` is the unit of `T`
  have hkey : ψ ∘ (Subtype.val : T → StoneCech X) = stoneCechUnit := by
    apply DenseRange.equalizer hdense ((hψc.comp continuous_subtype_val)) continuous_stoneCechUnit
    funext x
    show ψ (stoneCechUnit x) = stoneCechUnit (ι x)
    exact hψ x
  have hψφ : ψ ∘ φ = id := by
    apply stoneCech_hom_ext (hψc.comp hφc) continuous_id
    funext t
    show ψ (φ (stoneCechUnit t)) = stoneCechUnit t
    rw [hφ t]
    exact congrFun hkey t
  have hφψ : φ ∘ ψ = id := by
    apply stoneCech_hom_ext (hφc.comp hψc) continuous_id
    funext x
    show φ (ψ (stoneCechUnit x)) = stoneCechUnit x
    rw [hψ x]
    exact hφ (ι x)
  have hl : Function.LeftInverse ψ φ := fun y => congrFun hψφ y
  have hr : Function.RightInverse ψ φ := fun y => congrFun hφψ y
  refine ⟨⟨⟨φ, ψ, hl, hr⟩, hφc, hψc⟩, ?_⟩
  intro t
  exact hφ t

/-- Engelking 3.6.9. Let `X` be a Tychonoff space and let `T` be a subspace of `βX = betaCompactification X hX`
with `c(X) ⊆ T`. Then `T` is a Tychonoff space (the book's `βT` presupposes this; it is taken as the hypothesis `hT`),
and the Čech–Stone compactification of `T` is `βX`: there is a homeomorphism `βT ≃ₜ βX` that restricts to the
identity on `T`. -/
theorem betaCompactification_subspace_eq {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (T : Set (betaCompactification X hX).Y)
    (hXT : Set.range (betaCompactification X hX).c ⊆ T)
    (hT : IsTychonoff ↥T) :
    ∃ h : (betaCompactification ↥T hT).Y ≃ₜ (betaCompactification X hX).Y,
      ∀ t : ↥T, h ((betaCompactification ↥T hT).c t) = t.1 := by
  obtain ⟨h, hh⟩ := stoneCech_subspace_homeo T hXT
  exact ⟨h, fun t => hh t⟩

end Engelking
