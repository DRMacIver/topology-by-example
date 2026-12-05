import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_14
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.17. Let `S` be an inverse system of compact spaces over a nonempty index set, and let
`f σ` map each space of `S` onto a `T₁`-space `Z`, compatibly with the bonding mappings. Then the limit
mapping `lim f_σ` induced by the family is a mapping onto `Z`, that is, it is continuous and surjective. -/
theorem limitMapInto_isMappingOnto
    {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ : Idx, IsCompactSpace (X σ))
    {Z : Type u} [TopologicalSpace Z] [T1Space Z]
    (f : ∀ σ : Idx, X σ → Z)
    (hcont : ∀ σ : Idx, Continuous (f σ))
    (honto : ∀ σ : Idx, Function.Surjective (f σ))
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → f ρ ∘ S.bond σ ρ = f σ) :
    Continuous (S.limitMapInto f hf) ∧ Function.Surjective (S.limitMapInto f hf) := by
  refine ⟨S.continuous_limitMapInto f hf hcont, ?_⟩
  -- Idea: the family `f σ` is a mapping of `S` onto the constant system on `Z`. By 3.2.14 its limit
  -- map is onto, and `limitMapInto` is that map followed by the homeomorphism `lim S(Z, Idx) ≃ Z`.
  have hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ := S.directed
  have hlim : Function.Surjective
      (InverseSystem.constMappingInto S hdir f hf hcont).limitMap :=
    surjective_limitMap_of_surjective_components S (InverseSystem.constSystem Z Idx hdir)
      (InverseSystem.constMappingInto S hdir f hf hcont)
      hcompact (fun _ => ‹T1Space Z›) honto
  rw [InverseSystem.limitMapInto_eq_comp S hdir f hf hcont]
  exact (Homeomorph.surjective _).comp hlim

end Engelking
