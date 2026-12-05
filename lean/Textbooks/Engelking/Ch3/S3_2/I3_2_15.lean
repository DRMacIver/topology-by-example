import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_14
import Engelking.Ch3.S3_2.I3_2_14
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.15. For an inverse system of compact spaces whose bonding mappings are all onto, every
limit projection `lim S → X_σ` is a continuous mapping onto `X_σ`. -/
theorem limProj_isMappingOnto_of_bond_surjective
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ : Idx, IsCompactSpace (X σ))
    (hbond : ∀ σ ρ : Idx, ρ ≤ σ → Function.Surjective (S.bond σ ρ)) :
    ∀ σ : Idx, Continuous (S.limProj σ) ∧ Function.Surjective (S.limProj σ) := by
  intro σ
  -- The indices lying above `σ`, which are directed as well (any two have a common bound above `σ`).
  have hdir : ∀ a b : {τ : Idx // σ ≤ τ}, ∃ c : {τ : Idx // σ ≤ τ}, a ≤ c ∧ b ≤ c := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩
    obtain ⟨c, h1, h2⟩ := S.directed a b
    exact ⟨⟨c, ha.trans h1⟩, h1, h2⟩
  -- The constant target system over these indices, with values `X σ`.
  let T : InverseSystem {τ : Idx // σ ≤ τ} (fun _ => X σ) :=
    InverseSystem.constSystem (X σ) {τ : Idx // σ ≤ τ} hdir
  -- The mapping of systems: `φ` is the inclusion, and `f τ = π^τ_σ`.
  let F : InverseSystem.Mapping S T :=
    { phi := fun τ => τ.1
      phi_mono := fun _ _ h => h
      phi_cofinal := fun τ => by
        obtain ⟨ν, h1, h2⟩ := S.directed σ τ
        exact ⟨⟨ν, h1⟩, h2⟩
      f := fun τ x => S.bond τ.1 σ x
      f_cont := fun τ => S.continuous_bond τ.1 σ τ.2
      comm := fun a b h => funext fun x => (congrFun (S.bond_comp a.1 b.1 σ b.2 h) x).symm }
  have hF : ∀ τ : {τ : Idx // σ ≤ τ}, Function.Surjective (F.f τ) := fun τ => hbond τ.1 σ τ.2
  have hsurj := surjective_limitMap_of_surjective_components S T F hcompact
    (fun τ => haveI := (hcompact σ).1; inferInstance) hF
  refine ⟨S.continuous_limProj σ, fun y => ?_⟩
  -- The constant thread at `y` in the target system.
  let z : T.Limit := ⟨fun _ => y, fun _ _ _ => rfl⟩
  obtain ⟨w, hw⟩ := hsurj z
  have h2 : (F.limitMap w).1 ⟨σ, le_rfl⟩ = w.1 σ := congrFun (S.bond_self σ) (w.1 σ)
  have h3 : (F.limitMap w).1 ⟨σ, le_rfl⟩ = y := congrArg (fun p => p.1 ⟨σ, le_rfl⟩) hw
  exact ⟨w, h2.symm.trans h3⟩

end Engelking
