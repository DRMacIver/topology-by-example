import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_3.I1_3_6
import Engelking.Ch3.S3_6.I3_6_5
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.27. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is
extremally disconnected if and only if `X` is extremally disconnected. -/
theorem isExtremallyDisconnected_stoneCech_iff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsExtremallyDisconnected (StoneCech X) ↔ IsExtremallyDisconnected X := by
  classical
  have : T35Space X := isTychonoff_iff_t35Space.1 hX
  have hT2 : T2Space X := inferInstance
  have hd : Dense (Set.range (stoneCechUnit : X → StoneCech X)) := denseRange_stoneCechUnit
  constructor
  · -- `βX` extremally disconnected implies `X` extremally disconnected.
    intro hβ
    have hβ' := (isExtremallyDisconnected_iff.1 hβ).2
    refine isExtremallyDisconnected_iff.2 ⟨hT2, fun V hV => ?_⟩
    -- Write `V` as the trace of an open set `W` of `βX`.
    obtain ⟨W, hW, hWV⟩ := isInducing_stoneCechUnit.isOpen_iff.1 hV
    -- The closure of `V` in `X` is the preimage of the closure of `W` (by 1.3.6 for `W` and `X`).
    have hcl : closure V = stoneCechUnit ⁻¹' closure W := by
      rw [isInducing_stoneCechUnit.closure_eq_preimage_closure_image, ← hWV,
        Set.image_preimage_eq_inter_range, ← closure_eq_closure_inter_of_dense hd hW]
    rw [hcl]
    exact (hβ' W hW).preimage continuous_stoneCechUnit
  · -- `X` extremally disconnected implies `βX` extremally disconnected.
    rintro ⟨-, hXe⟩
    refine isExtremallyDisconnected_iff.2 ⟨inferInstance, fun U hU => ?_⟩
    have hVo : IsOpen (stoneCechUnit ⁻¹' U : Set X) := hU.preimage continuous_stoneCechUnit
    -- The closure of `U ∩ X` in `X` is clopen in `X`.
    have hA : IsClopen (closure (stoneCechUnit ⁻¹' U : Set X)) :=
      ⟨isClosed_closure, hXe.open_closure _ hVo⟩
    have hcl := isClopen_closure_image_betaCompactification_of_isClopen hX _ hA
    rw [betaCompactification_c] at hcl
    -- `closure U` agrees with the closure of the image of that clopen set.
    have h1 : U ⊆ closure (stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X)) := by
      have h := Dense.open_subset_closure_inter hd hU
      refine h.trans (closure_mono ?_)
      rintro _ ⟨hyU, x, rfl⟩
      exact ⟨x, subset_closure hyU, rfl⟩
    have h2 : stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X) ⊆ closure U := by
      refine (image_closure_subset_closure_image continuous_stoneCechUnit).trans ?_
      exact closure_mono (image_preimage_subset _ _)
    have heq : closure U = closure (stoneCechUnit '' closure (stoneCechUnit ⁻¹' U : Set X)) :=
      subset_antisymm (closure_minimal h1 isClosed_closure)
        (closure_minimal h2 isClosed_closure)
    rw [heq]
    exact hcl.isOpen

end Engelking
