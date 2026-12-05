import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_11
open Set Topology
namespace Engelking

universe u v w t

/-- Auxiliary (not a book item). The threads of `S` are determined by their values on the cofinal set
`φ(Idx')`, so `x ↦ (x_{φ σ'})_{σ'}` is an embedding of `lim S` into `∏_{σ'} X_{φ σ'}`. Its image is the
set of families that are threads of `S` along `φ`; this set is closed when the spaces are Hausdorff. -/
private theorem phi_embedding_aux
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    IsEmbedding (fun x : S.Limit => fun σ' : Idx' => x.1 (F.phi σ')) ∧
      ((∀ σ' : Idx', T2Space (X (F.phi σ'))) →
        IsClosed (Set.range (fun x : S.Limit => fun σ' : Idx' => x.1 (F.phi σ')))) := by
  -- a cofinal witness `c σ` with `σ ≤ φ (c σ)`
  choose c hc using F.phi_cofinal
  let h : S.Limit → (∀ σ' : Idx', X (F.phi σ')) := fun x σ' => x.1 (F.phi σ')
  -- a continuous retraction on the whole product, which recovers every thread
  let r : (∀ σ' : Idx', X (F.phi σ')) → (∀ σ : Idx, X σ) :=
    fun z σ => S.bond (F.phi (c σ)) σ (z (c σ))
  have hh : Continuous h :=
    continuous_pi fun σ' => (continuous_apply (F.phi σ')).comp continuous_subtype_val
  have hr : Continuous r :=
    continuous_pi fun σ => (S.continuous_bond _ _ (hc σ)).comp (continuous_apply (c σ))
  have hrh : ∀ x : S.Limit, r (h x) = x.1 := fun x =>
    funext fun σ => x.2 (F.phi (c σ)) σ (hc σ)
  have hinj : Function.Injective h := fun x y hxy => Subtype.ext <| by
    calc x.1 = r (h x) := (hrh x).symm
      _ = r (h y) := by rw [hxy]
      _ = y.1 := hrh y
  have hind : IsInducing h := by
    refine IsInducing.of_comp hh hr ?_
    rw [show r ∘ h = Subtype.val from funext hrh]
    exact ⟨rfl⟩
  refine ⟨⟨hind, hinj⟩, fun hT2 => ?_⟩
  -- the image is the set of families that are threads along `φ`
  have hrange : Set.range h =
      ⋂ σ' : Idx', ⋂ ρ' : Idx', ⋂ (_ : ρ' ≤ σ'),
        {z : ∀ σ' : Idx', X (F.phi σ') | S.bond (F.phi σ') (F.phi ρ') (z σ') = z ρ'} := by
    ext z
    simp only [Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ σ' ρ' hle
      exact x.2 (F.phi σ') (F.phi ρ') (F.phi_mono hle)
    · intro hz
      -- the value `z d` is determined by the value at `c σ` for any `σ ≤ φ d`
      have claim : ∀ (σ : Idx) (d : Idx'), σ ≤ F.phi d →
          S.bond (F.phi d) σ (z d) = S.bond (F.phi (c σ)) σ (z (c σ)) := by
        intro σ d hd
        obtain ⟨e, hde, hce⟩ := T.directed d (c σ)
        have hd' : S.bond (F.phi e) (F.phi d) (z e) = z d := hz e d hde
        have hc' : S.bond (F.phi e) (F.phi (c σ)) (z e) = z (c σ) := hz e (c σ) hce
        have e1 : S.bond (F.phi e) σ (z e) = S.bond (F.phi d) σ (z d) := by
          rw [← hd']
          exact (congrFun (S.bond_comp (F.phi e) (F.phi d) σ hd (F.phi_mono hde)) (z e)).symm
        have e2 : S.bond (F.phi e) σ (z e) = S.bond (F.phi (c σ)) σ (z (c σ)) := by
          rw [← hc']
          exact (congrFun (S.bond_comp (F.phi e) (F.phi (c σ)) σ (hc σ) (F.phi_mono hce)) (z e)).symm
        exact e1.symm.trans e2
      -- the thread `x` with `x_σ = π^{φ(c σ)}_σ (z_{c σ})`
      let xf : ∀ σ : Idx, X σ := fun σ => S.bond (F.phi (c σ)) σ (z (c σ))
      have hthr : S.IsThread xf := by
        intro σ ρ hρσ
        show S.bond σ ρ (S.bond (F.phi (c σ)) σ (z (c σ))) = S.bond (F.phi (c ρ)) ρ (z (c ρ))
        exact (congrFun (S.bond_comp (F.phi (c σ)) σ ρ hρσ (hc σ)) _).trans
          (claim ρ (c σ) (hρσ.trans (hc σ)))
      refine ⟨⟨xf, hthr⟩, ?_⟩
      funext σ'
      have hself := claim (F.phi σ') σ' le_rfl
      rw [S.bond_self] at hself
      exact hself.symm
  rw [hrange]
  refine isClosed_iInter fun σ' => isClosed_iInter fun ρ' => isClosed_iInter fun hle => ?_
  have := hT2 ρ'
  exact isClosed_eq
    ((S.continuous_bond _ _ (F.phi_mono hle)).comp (continuous_apply σ'))
    (continuous_apply ρ')

/-- Engelking 2.5.13. For a mapping `{φ, f_σ'}` of an inverse system `S` to an inverse system `T`, there is
a topological embedding `h` of `lim S` into the product `∏_σ' X_{φ σ'}` such that the limit mapping
`lim{φ, f_σ'}` equals the product `∏_σ' f_σ'` composed with `h`. -/
theorem exists_isEmbedding_limitMap_eq_prod
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    ∃ h : S.Limit → (∀ σ' : Idx', X (F.phi σ')),
      IsEmbedding h ∧
        ∀ x : S.Limit, (F.limitMap x).1 = (fun z σ' => F.f σ' (z σ')) (h x) :=
  ⟨fun x σ' => x.1 (F.phi σ'), (phi_embedding_aux S T F).1, fun _ => rfl⟩

/-- Engelking 2.5.13 (closedness). In the situation of the previous statement, if every space `X_{φ σ'}`
is Hausdorff, then the embedding `h` can be chosen with closed range in the product `∏_σ' X_{φ σ'}`. -/
theorem exists_isEmbedding_limitMap_eq_prod_isClosed_range
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    ∃ h : S.Limit → (∀ σ' : Idx', X (F.phi σ')),
      IsEmbedding h ∧
        (∀ x : S.Limit, (F.limitMap x).1 = (fun z σ' => F.f σ' (z σ')) (h x)) ∧
        ((∀ σ' : Idx', T2Space (X (F.phi σ'))) → IsClosed (Set.range h)) :=
  ⟨fun x σ' => x.1 (F.phi σ'), (phi_embedding_aux S T F).1, fun _ => rfl,
    (phi_embedding_aux S T F).2⟩

end Engelking
