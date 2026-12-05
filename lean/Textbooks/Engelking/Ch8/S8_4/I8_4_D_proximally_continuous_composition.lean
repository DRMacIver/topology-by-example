import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

-- The proof only pushes images through `f` and `g`, so the proximity axioms are not used.
set_option linter.unusedVariables false in
/-- Engelking 8.4.D.proximally-continuous-composition. Let `δ`, `δ'`, `δ''` be proximities on `X`, `Y`, `Z`.
If `f : X → Y` is proximally continuous from `δ` to `δ'` and `g : Y → Z` is proximally continuous from `δ'`
to `δ''`, then the composite `g ∘ f` is proximally continuous from `δ` to `δ''`. -/
theorem isProximallyContinuous_comp_of_isProximallyContinuous {X Y Z : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {δ'' : Set Z → Set Z → Prop}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hδ'' : IsProximity δ'')
    {f : X → Y} {g : Y → Z}
    (hf : IsProximallyContinuous δ δ' f) (hg : IsProximallyContinuous δ' δ'' g) :
    IsProximallyContinuous δ δ'' (g ∘ f) := by
  -- Push `A δ B` forward through `f`, then through `g`; the images of `A` and `B` under `g ∘ f`
  -- are the images under `g` of the images under `f`.
  intro A B h
  have h' := hg _ _ (hf A B h)
  rwa [Set.image_comp, Set.image_comp]

end Engelking
