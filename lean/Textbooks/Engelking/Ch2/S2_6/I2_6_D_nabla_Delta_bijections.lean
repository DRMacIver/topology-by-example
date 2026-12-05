import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_11
import Engelking.Ch2.S2_2.I2_2_6
import Engelking.Ch2.S2_3.I2_3_6

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.nabla-Delta-bijections. Local construction, not in the glossary: the diagonal
`Δ` of a family `f_s : X → Y_s` of continuous maps, packaged as a continuous map `X → ∏_s Y_s`.
The underlying function is the glossary's `diagonalMap`; this adds the continuity proof, so that
the diagonal is a map between the function spaces `∏_s Y_s^X` and `(∏_s Y_s)^X` of the book. -/
-- LOCAL DEF
def diagonalContMap {S : Type u} {X : Type u} [TopologicalSpace X] {Y : S → Type u}
    [∀ s, TopologicalSpace (Y s)] (f : ∀ s, C(X, Y s)) : C(X, ∀ s, Y s) :=
  ⟨diagonalMap fun s => (f s : X → Y s), continuous_diagonalMap fun s => (f s).continuous⟩

/-- Engelking 2.6.D.nabla-Delta-bijections. The combination `∇` maps the product `∏_s Y^{X_s}` one-to-one
onto `Y^{⊕_s X_s}`, provided every `X_s` is nonempty (the book's hypothesis `X_s ≠ ∅`). -/
theorem nablaMap_bijective {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (hX : ∀ s, Nonempty (X s)) :
    Function.Bijective (fun f : ∀ s, C(X s, Y) => nablaMap f) := by
  -- The argument does not need the nonemptiness hypothesis: a map on a sum is determined by its
  -- restrictions to the summands, and every family of restrictions is realised.
  have _ := hX
  constructor
  · intro f g hfg
    funext s
    ext x
    have h := congrArg (fun k : C(Σ s, X s, Y) => k ⟨s, x⟩) hfg
    simpa [nablaMap] using h
  · intro g
    refine ⟨fun s => ⟨fun x => g ⟨s, x⟩, g.continuous.comp continuous_sigmaMk⟩, ?_⟩
    ext ⟨s, x⟩
    rfl

/-- Engelking 2.6.D.nabla-Delta-bijections. The diagonal `Δ` maps the product `∏_s Y_s^X` one-to-one
onto `(∏_s Y_s)^X`. -/
theorem diagonalContMap_bijective {S : Type u} {X : Type u} [TopologicalSpace X]
    {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] :
    Function.Bijective (fun f : ∀ s, C(X, Y s) => diagonalContMap f) := by
  -- A map into a product is determined by its coordinates, and each coordinate of a map into a
  -- product is again continuous.
  constructor
  · intro f g hfg
    funext s
    ext x
    have h := congrArg (fun k : C(X, ∀ s, Y s) => k x s) hfg
    simpa [diagonalContMap, diagonalMap] using h
  · intro h
    refine ⟨fun s => ⟨fun x => h x s, (continuous_apply s).comp h.continuous⟩, ?_⟩
    ext x s
    rfl

end Engelking
