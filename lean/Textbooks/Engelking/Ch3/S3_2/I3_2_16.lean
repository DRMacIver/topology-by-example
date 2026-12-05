import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.16. Let `S` be an inverse system of `T₁`-spaces over a nonempty directed index set,
let `X` be a compact space, and let `f_σ : X → X_σ` be a family of mappings onto that is compatible
with the bonding maps (`π^σ_ρ ∘ f_σ = f_ρ` for `ρ ≤ σ`). Then the induced limit mapping
`lim f_σ : X → lim S` is a mapping onto: it is continuous and surjective. -/
theorem limitMapFrom_continuous_and_surjective
    {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {Y : Idx → Type u} [∀ σ, TopologicalSpace (Y σ)]
    (S : InverseSystem Idx Y) (hT1 : ∀ σ, T1Space (Y σ))
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsCompactSpace X)
    (f : ∀ σ, X → Y σ) (hc : ∀ σ, Continuous (f σ)) (hs : ∀ σ, Function.Surjective (f σ))
    (hf : ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ f σ = f ρ) :
    Continuous (S.limitMapFrom f hf) ∧ Function.Surjective (S.limitMapFrom f hf) := by
  refine ⟨InverseSystem.continuous_limitMapFrom S f hf hc, ?_⟩
  -- Surjectivity: for a thread `y`, the fibres `f_σ⁻¹ {y_σ}` form a directed family of
  -- non-empty compact closed sets, so by Cantor's intersection theorem their intersection
  -- contains a point `x`, which is mapped to `y`.
  obtain ⟨_, hXc⟩ := isCompactSpace_iff.1 hX
  intro y
  -- If `x` lies in the fibre over `τ` and `σ ≤ τ`, then it lies in the fibre over `σ`.
  have key : ∀ σ τ : Idx, σ ≤ τ → ∀ x : X, f τ x = y.1 τ → f σ x = y.1 σ := by
    intro σ τ h x hx
    calc f σ x = S.bond τ σ (f τ x) := (congrFun (hf τ σ h) x).symm
      _ = S.bond τ σ (y.1 τ) := by rw [hx]
      _ = y.1 σ := y.2 τ σ h
  have hcl : ∀ σ, IsClosed (f σ ⁻¹' {y.1 σ}) := fun σ => by
    have := hT1 σ
    exact isClosed_singleton.preimage (hc σ)
  have hne : ∀ σ, (f σ ⁻¹' {y.1 σ}).Nonempty := fun σ => by
    obtain ⟨x, hx⟩ := hs σ (y.1 σ)
    exact ⟨x, hx⟩
  have hdir : Directed (· ⊇ ·) (fun σ => f σ ⁻¹' {y.1 σ}) := by
    intro σ ρ
    obtain ⟨τ, hστ, hρτ⟩ := S.directed σ ρ
    refine ⟨τ, ?_, ?_⟩
    · intro x hx
      exact key σ τ hστ x hx
    · intro x hx
      exact key ρ τ hρτ x hx
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun σ => f σ ⁻¹' {y.1 σ}) hdir hne (fun σ => (hcl σ).isCompact) hcl
  refine ⟨x, Subtype.ext (funext fun σ => ?_)⟩
  have h1 : f σ x ∈ ({y.1 σ} : Set (Y σ)) := Set.mem_iInter.1 hx σ
  exact Set.mem_singleton_iff.1 h1

end Engelking
