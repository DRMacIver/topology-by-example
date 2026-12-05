import Engelking.Glossary.Ch8
import Engelking.Ch2.S2_3.I2_3_6
open Set Topology
namespace Engelking

universe u v w

/-- Auxiliary: uniform continuity in Engelking's sense agrees with Mathlib's `UniformContinuous`, for
arbitrary universes (the bridge in the glossary is stated only for a common universe). -/
private theorem isUC_iff_uniformContinuous_aux {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Engelking 8.2.1. A map from a uniform space into a Cartesian product of uniform spaces is uniformly
continuous for the product uniformity if and only if each of its coordinate maps is uniformly continuous. -/
theorem isUniformlyContinuous_pi_iff_forall_coordinates {X : Type u} {S : Type v} {Y : S → Type w}
    (U : Set (Set (X × X))) (hU : IsUniformity U)
    (V : ∀ s, Set (Set (Y s × Y s))) (hV : ∀ s, IsUniformity (V s))
    (f : X → ∀ s, Y s) :
    IsUniformlyContinuous U (productUniformity V) f ↔
      ∀ s, IsUniformlyContinuous U (V s) (fun x => f x s) := by
  -- The product uniformity has the same uniformity filter as Mathlib's `Pi` uniform structure,
  -- so the two uniform structures coincide and Mathlib's `uniformContinuous_pi` applies.
  have hP := isUniformity_productUniformity hV
  have hPU : @uniformity (∀ s, Y s) hP.uniformSpace =
      @uniformity (∀ s, Y s) (@Pi.uniformSpace S Y (fun s => (hV s).uniformSpace)) := by
    rw [hP.uniformity_eq]
    exact (uniformity_productUniformity_eq hV).symm
  have hEq : hP.uniformSpace = @Pi.uniformSpace S Y (fun s => (hV s).uniformSpace) :=
    UniformSpace.ext hPU
  rw [isUC_iff_uniformContinuous_aux hU hP, hEq]
  let _ : UniformSpace X := hU.uniformSpace
  let _ : ∀ s, UniformSpace (Y s) := fun s => (hV s).uniformSpace
  exact uniformContinuous_pi.trans
    (forall_congr' fun s => (isUC_iff_uniformContinuous_aux hU (hV s)).symm)

end Engelking
