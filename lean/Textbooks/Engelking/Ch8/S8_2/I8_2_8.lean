import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_2.I8_2_D_evenly_continuous_recalled
open Set Topology
namespace Engelking

universe u v

/-- Engelking 8.2.8. Let `X` be a topological space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`
(inducing the topology of `Y`). Every family `F` of continuous maps `X → Y` that is equicontinuous with
respect to `𝒰` is evenly continuous. -/
theorem isEvenlyContinuousFamily_of_isEquicontinuousWrt {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : IsEquicontinuousWrt U ((fun f : C(X, Y) => (f : X → Y)) '' F)) :
    IsEvenlyContinuousFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) := by
  -- the Tychonoff hypothesis is not needed for this argument
  have _hTych : IsTychonoff Y := hY
  obtain ⟨hUn, hind⟩ := hU
  intro x y H hH
  -- an entourage `V₀` with `B(y, V₀) ⊆ H`, then `W` with `W + W ⊆ V₀`
  obtain ⟨V₀, hV₀, hball⟩ := (hind H).1 hH.1 y hH.2
  obtain ⟨W, hW, hWW⟩ := hUn.comp V₀ hV₀
  obtain ⟨G, hG, hGW⟩ := hF x W hW
  -- the neighbourhood `H'` of `y`: points `z` whose ball for some entourage lies in `B(y, W)`
  let H' : Set Y := {z | ∃ W' ∈ U, ballOf z W' ⊆ ballOf y W}
  have hH'open : IsOpen H' := by
    refine (hind H').2 ?_
    rintro z ⟨W', hW', hsub⟩
    obtain ⟨W'', hW'', hWW''⟩ := hUn.comp W' hW'
    refine ⟨W'', hW'', fun z' hz' => ⟨W'', hW'', fun t ht => ?_⟩⟩
    apply hsub
    exact hWW'' ⟨z', hz', ht⟩
  refine ⟨G, H', hG, ⟨hH'open, ⟨W, hW, subset_rfl⟩⟩, ?_⟩
  intro f hf hfH x' hx'
  obtain ⟨W', hW', hsub⟩ := hfH
  -- `f x` lies in `B(y, W)`, and `f x'` is within `W` of `f x`
  have h1 : (y, f x) ∈ W := by
    have hdiag : (f x, f x) ∈ W' :=
      (hUn.diag W' hW').1 (show (f x, f x) ∈ (SetRel.id : Set (Y × Y)) from rfl)
    exact hsub hdiag
  have h2 : (f x, f x') ∈ W := hGW f hf x' hx'
  exact hball (hWW ⟨f x, h1, h2⟩)

end Engelking
