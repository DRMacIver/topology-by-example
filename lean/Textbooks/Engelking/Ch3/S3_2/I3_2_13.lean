import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch3.S3_2.I3_2_4
open Set Topology
namespace Engelking

universe u v

/-- A coordinate-wise closedness fact: for `ρ ≤ σ` the set of points `x` of the product with
`π^σ_ρ(x_σ) = x_ρ` is closed (Engelking 1.5.4 applied to two continuous maps into a Hausdorff
space). -/
private theorem isClosed_pieceCond {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] [∀ σ, T2Space (X σ)] (S : InverseSystem Idx X) (σ ρ : Idx) :
    IsClosed {x : ∀ s, X s | ρ ≤ σ → S.bond σ ρ (x σ) = x ρ} := by
  by_cases h : ρ ≤ σ
  · have hc := isClosed_eq (X := X ρ) (f := fun x : ∀ s, X s => S.bond σ ρ (x σ))
      (g := fun x : ∀ s, X s => x ρ) ((S.continuous_bond σ ρ h).comp (continuous_apply σ))
      (continuous_apply ρ)
    simp only [h, true_implies]
    exact hc
  · simp [h]

/-- The set `Z_ρ` of points of the product whose coordinates are compatible with the coordinate
`ρ`: `π^ρ_τ(x_ρ) = x_τ` for all `τ ≤ ρ`. -/
private def zSet {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) : Set (∀ s, X s) :=
  ⋂ τ, {x : ∀ s, X s | τ ≤ ρ → S.bond ρ τ (x ρ) = x τ}

/-- Engelking 3.2.13. The limit of an inverse system whose spaces are all compact is a compact
space. -/
theorem isCompactSpace_limit_of_inverseSystem
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ, Engelking.IsCompactSpace (X σ))
    (hnonempty : ∀ σ, Nonempty (X σ)) :
    Engelking.IsCompactSpace S.Limit := by
  classical
  -- Non-emptiness of the factors is not needed for compactness of the limit.
  have _unusedNonempty := hnonempty
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).1
  have hcpt : ∀ σ, CompactSpace (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).2
  -- The set of threads is an intersection of closed sets, hence closed in the product.
  have hclosed : IsClosed {x : ∀ σ, X σ | S.IsThread x} := by
    have hEq : {x : ∀ σ, X σ | S.IsThread x} =
        ⋂ σ, ⋂ ρ, {x : ∀ s, X s | ρ ≤ σ → S.bond σ ρ (x σ) = x ρ} := by
      ext x
      simp [InverseSystem.IsThread]
    rw [hEq]
    exact isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_pieceCond S σ ρ
  refine Engelking.isCompactSpace_iff.mpr ⟨inferInstance, ?_⟩
  exact isCompact_iff_compactSpace.mp hclosed.isCompact

/-- Engelking 3.2.13. The limit of an inverse system whose spaces are all non-empty is non-empty. -/
theorem nonempty_limit_of_inverseSystem
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X)
    (hcompact : ∀ σ, Engelking.IsCompactSpace (X σ))
    (hnonempty : ∀ σ, Nonempty (X σ)) :
    Nonempty S.Limit := by
  classical
  rcases isEmpty_or_nonempty Idx with hI | hI
  · -- With no indices every family is a thread.
    exact ⟨⟨fun σ => isEmptyElim σ, fun σ => isEmptyElim σ⟩⟩
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).1
  have hcpt : ∀ σ, CompactSpace (X σ) := fun σ => (Engelking.isCompactSpace_iff.mp (hcompact σ)).2
  -- The sets `Z_ρ` are closed (hence compact) and non-empty.
  have hZc : ∀ ρ, IsClosed (zSet S ρ) := fun ρ => isClosed_iInter fun τ => isClosed_pieceCond S ρ τ
  have hZk : ∀ ρ, IsCompact (zSet S ρ) := fun ρ => (hZc ρ).isCompact
  have hne : ∀ ρ, (zSet S ρ).Nonempty := by
    intro ρ
    obtain ⟨z⟩ := hnonempty ρ
    -- Extend `z` downwards along the bonding maps and choose arbitrary values elsewhere.
    refine ⟨fun σ => if h : σ ≤ ρ then S.bond ρ σ z else (hnonempty σ).some, ?_⟩
    simp only [zSet, Set.mem_iInter, Set.mem_ofPred_eq]
    intro τ hτ
    simp [hτ, S.bond_self]
  -- Monotonicity: `Z_σ ⊆ Z_ρ` whenever `ρ ≤ σ`.
  have hmono : ∀ {ρ σ : Idx}, ρ ≤ σ → zSet S σ ⊆ zSet S ρ := by
    intro ρ σ hρσ x hx
    simp only [zSet, Set.mem_iInter, Set.mem_ofPred_eq] at hx ⊢
    intro τ hτ
    have hxρ : S.bond σ ρ (x σ) = x ρ := hx ρ hρσ
    rw [← hxρ]
    have hcomp := S.bond_comp σ ρ τ hτ hρσ
    have : (S.bond ρ τ ∘ S.bond σ ρ) (x σ) = x τ := by
      rw [hcomp]
      exact hx τ (hτ.trans hρσ)
    exact this
  have hdir : Directed (· ⊇ ·) (zSet S) := by
    intro ρ1 ρ2
    obtain ⟨σ, h1, h2⟩ := S.directed ρ1 ρ2
    exact ⟨σ, hmono h1, hmono h2⟩
  have : Nonempty Idx := hI
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (zSet S) hdir hne hZk hZc
  refine ⟨⟨x, fun σ ρ hρσ => ?_⟩⟩
  have hxσ : x ∈ zSet S σ := Set.mem_iInter.mp hx σ
  simp only [zSet, Set.mem_iInter, Set.mem_ofPred_eq] at hxσ
  exact hxσ ρ hρσ

end Engelking
