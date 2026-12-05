import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.composition-uc. If `f : (X,𝒰) → (Y,𝒱)` and `g : (Y,𝒱) → (Z,𝒲)` are uniformly
continuous maps between uniform spaces, then the composition `g ∘ f` is uniformly continuous from
`(X,𝒰)` to `(Z,𝒲)`. -/
theorem isUniformlyContinuous_comp_of_isUniformlyContinuous {X Y Z : Type u}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} {W : Set (Set (Z × Z))}
    (hU : IsUniformity U) (hV : IsUniformity V) (hW : IsUniformity W)
    {f : X → Y} {g : Y → Z}
    (hf : IsUniformlyContinuous U V f) (hg : IsUniformlyContinuous V W g) :
    IsUniformlyContinuous U W (g ∘ f) := by
  -- The uniformities are not needed for the argument; these bindings mark them as used.
  have _hU := hU
  have _hV := hV
  have _hW := hW
  -- Given `W ∈ 𝒲`, pull it back through `g` to `𝒱`, then through `f` to `𝒰`.
  exact IsUniformlyContinuous.comp hf hg

end Engelking
