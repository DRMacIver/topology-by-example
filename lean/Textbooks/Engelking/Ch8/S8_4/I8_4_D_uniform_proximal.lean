import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.uniform-proximal. A map that is uniformly continuous with respect to two uniformities is
proximally continuous with respect to the proximities induced by those uniformities. -/
theorem isProximallyContinuous_proxOfUniformity_of_isUniformlyContinuous
    {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y}
    (hf : IsUniformlyContinuous U V f) :
    IsProximallyContinuous (proxOfUniformity U) (proxOfUniformity V) f := by
  -- Take `A δ_U B` and an entourage `W ∈ 𝒱`. Uniform continuity gives `W' ∈ 𝒰` pulled back to `W`;
  -- closeness of `A` and `B` witnesses a pair in `W'` with one point in `A` and one in `B`, and its image
  -- is a pair in `W` with one point in `f '' A` and one in `f '' B`.
  -- The uniformity axioms are not needed for this argument; touch them so the linter is satisfied.
  have _ := hU
  have _ := hV
  intro A B hAB W hW
  obtain ⟨W', hW', hWW'⟩ := hf W hW
  obtain ⟨⟨a, b⟩, hp⟩ := hAB W' hW'
  have hab : (a, b) ∈ W' := hp.1
  have hmem : (a, b) ∈ A ×ˢ B := hp.2
  exact ⟨(f a, f b), hWW' a b hab, Set.mk_mem_prod ⟨a, hmem.1, rfl⟩ ⟨b, hmem.2, rfl⟩⟩

end Engelking
