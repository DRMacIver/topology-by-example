import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_18
open Set Topology
namespace Engelking

universe u v

/-- The set `Z_ρ` of the book: the threads of the system restricted to the part of the index set
below `ρ`, i.e. the points `x` with `x τ = π^ρ_τ (x ρ)` for all `τ ≤ ρ`. -/
private def zSet {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) : Set (∀ σ, X σ) :=
  {x | ∀ τ, τ ≤ ρ → S.bond ρ τ (x ρ) = x τ}

open Classical in
/-- The parametrisation of `Z_ρ` by the whole product: coordinates below `ρ` are read off from the
`ρ`-th coordinate, the others are taken as they are. -/
private noncomputable def zParam {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) (y : ∀ σ, X σ) : ∀ σ, X σ :=
  fun σ => if σ ≤ ρ then S.bond ρ σ (y ρ) else y σ

private lemma iInter_zSet_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    (⋂ ρ, zSet S ρ) = {x | S.IsThread x} := by
  ext x
  simp only [Set.mem_iInter, Set.mem_ofPred_eq, zSet, InverseSystem.IsThread]

private lemma zSet_anti {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) {ρ τ : Idx} (h : ρ ≤ τ) :
    zSet S τ ⊆ zSet S ρ := by
  intro x hx
  have hx' : ∀ σ, σ ≤ τ → S.bond τ σ (x τ) = x σ := hx
  show ∀ σ, σ ≤ ρ → S.bond ρ σ (x ρ) = x σ
  intro σ hσ
  have hρ : S.bond τ ρ (x τ) = x ρ := hx' ρ h
  have hσ' : S.bond τ σ (x τ) = x σ := hx' σ (hσ.trans h)
  rw [← hρ, ← hσ']
  exact congrFun (S.bond_comp τ ρ σ hσ h) (x τ)

private lemma range_zParam_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (ρ : Idx) :
    Set.range (zParam S ρ) = zSet S ρ := by
  ext x
  simp only [Set.mem_range, zSet, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, rfl⟩ σ hσ
    simp [zParam, hσ, S.bond_self]
  · intro hx
    refine ⟨x, ?_⟩
    funext σ
    by_cases h : σ ≤ ρ
    · simp [zParam, h, hx σ h]
    · simp [zParam, h]

private lemma continuous_zParam {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (ρ : Idx) :
    Continuous (zParam S ρ) := by
  apply continuous_pi
  intro σ
  by_cases h : σ ≤ ρ
  · simp only [zParam, h, ite_true]
    exact (S.continuous_bond ρ σ h).comp (continuous_apply ρ)
  · simp only [zParam, h, ite_false]
    exact continuous_apply σ

private lemma isContinuum_zSet {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hX : ∀ σ, IsContinuum (X σ))
    (ρ : Idx) : IsContinuum ↥(zSet S ρ) := by
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).1
  have hCpt : ∀ σ, CompactSpace (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).2.1
  have hPre : ∀ σ, PreconnectedSpace (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).2.2
  have : ∀ σ, T2Space (X σ) := hT2
  have : ∀ σ, CompactSpace (X σ) := hCpt
  have : ∀ σ, PreconnectedSpace (X σ) := hPre
  have hcpt : IsCompact (zSet S ρ) := by
    rw [← range_zParam_eq S ρ]
    exact isCompact_range (continuous_zParam S ρ)
  have hconn : IsPreconnected (zSet S ρ) := by
    rw [← range_zParam_eq S ρ]
    exact isPreconnected_range (continuous_zParam S ρ)
  exact isContinuum_iff.mpr
    ⟨inferInstance, isCompact_iff_compactSpace.mp hcpt, isPreconnected_iff_preconnectedSpace.mp hconn⟩

/-- Engelking 6.1.20. The limit of an inverse system of continua is a continuum: if every `X σ`
of an inverse system `S` over a preorder is a continuum, then so is `S.Limit`. -/
theorem isContinuum_limit_of_isContinuum {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hX : ∀ σ, IsContinuum (X σ)) :
    IsContinuum S.Limit := by
  rcases isEmpty_or_nonempty Idx with hI | hI
  · -- With no indices the limit is a single point (the empty thread).
    have : Subsingleton S.Limit :=
      ⟨fun x y => Subtype.ext (funext fun σ => isEmptyElim σ)⟩
    exact isContinuum_iff.mpr ⟨inferInstance, inferInstance, inferInstance⟩
  · have hdir : ∀ ρ₁ ρ₂ : Idx, ∃ ρ₃ : Idx, zSet S ρ₃ ⊆ zSet S ρ₁ ∩ zSet S ρ₂ := by
      intro ρ₁ ρ₂
      obtain ⟨τ, h1, h2⟩ := S.directed ρ₁ ρ₂
      exact ⟨τ, Set.subset_inter (zSet_anti S h1) (zSet_anti S h2)⟩
    have hcont := isContinuum_iInter_of_directed_superset (zSet S)
      (fun ρ => isContinuum_zSet S hX ρ) hdir
    rw [iInter_zSet_eq S] at hcont
    exact hcont

end Engelking
