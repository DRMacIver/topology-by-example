import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v w t

/-- Engelking 2.5.9. If every map `f σ'` of a mapping of inverse systems is one-to-one, then the limit
mapping it induces is one-to-one. -/
theorem injective_limitMap_of_forall_injective_f
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : InverseSystem.Mapping S T)
    (hinj : ∀ σ' : Idx', Function.Injective (F.f σ')) :
    Function.Injective F.limitMap := by
  intro x z hxz
  -- Equal limit points have equal images in every `T`-coordinate, so by injectivity of `f σ'`
  -- they agree on every `φ σ'`.
  have hcoord : ∀ σ' : Idx', F.f σ' (x.1 (F.phi σ')) = F.f σ' (z.1 (F.phi σ')) :=
    fun σ' => congrArg (fun w : T.Limit => w.1 σ') hxz
  have hφ : ∀ σ' : Idx', x.1 (F.phi σ') = z.1 (F.phi σ') := fun σ' => hinj σ' (hcoord σ')
  -- Cofinality of `φ` then pushes the agreement down to every coordinate.
  apply Subtype.ext
  funext σ
  obtain ⟨σ', hσ⟩ := F.phi_cofinal σ
  calc x.1 σ = S.bond (F.phi σ') σ (x.1 (F.phi σ')) := (x.2 (F.phi σ') σ hσ).symm
    _ = S.bond (F.phi σ') σ (z.1 (F.phi σ')) := by rw [hφ σ']
    _ = z.1 σ := z.2 (F.phi σ') σ hσ

/-- Engelking 2.5.9. If every map `f σ'` of a mapping of inverse systems is one-to-one and onto, then the
limit mapping it induces is onto.

Reading note: the surjectivity clause is cumulative. It assumes injectivity as well, as the book's proof
does. The book's wording "moreover, all mappings are onto" is taken as a further hypothesis on top of
"one-to-one". Surjectivity alone is not enough: the maps `ℕ → {*}` with the shift system `X_n = ℕ`,
`π^{n+1}_n(k) = k + 1`, have empty limit. -/
theorem surjective_limitMap_of_forall_bijective_f
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : InverseSystem.Mapping S T)
    (hinj : ∀ σ' : Idx', Function.Injective (F.f σ'))
    (hsurj : ∀ σ' : Idx', Function.Surjective (F.f σ')) :
    Function.Surjective F.limitMap := by
  intro y
  -- Since `f σ'` is a bijection, each coordinate `y σ'` has a unique preimage `g σ'`.
  choose g hg using fun σ' => hsurj σ' (y.1 σ')
  -- Choose for each `σ` an index `c σ` with `σ ≤ φ (c σ)`.
  choose c hc using F.phi_cofinal
  -- Key claim: for `a ≤ w` with `σ ≤ φ a`, the transported point `bond (φ a) σ (g a)` is
  -- independent of the choice of index. It is the same as `bond (φ w) σ (g w)`.
  have aux : ∀ (σ : Idx) (w a : Idx'), a ≤ w → σ ≤ F.phi a →
      S.bond (F.phi a) σ (g a) = S.bond (F.phi w) σ (g w) := by
    intro σ w a haw ha
    -- `g a` is the transport of `g w`, by injectivity of `f a`.
    have hga : S.bond (F.phi w) (F.phi a) (g w) = g a := by
      apply hinj a
      calc F.f a (S.bond (F.phi w) (F.phi a) (g w))
          = T.bond w a (F.f w (g w)) := (congrFun (F.comm w a haw) (g w)).symm
        _ = T.bond w a (y.1 w) := by rw [hg w]
        _ = y.1 a := y.2 w a haw
        _ = F.f a (g a) := (hg a).symm
    rw [← hga]
    exact congrFun (S.bond_comp (F.phi w) (F.phi a) σ ha (F.phi_mono haw)) (g w)
  have key : ∀ (σ : Idx) (a b : Idx'), σ ≤ F.phi a → σ ≤ F.phi b →
      S.bond (F.phi a) σ (g a) = S.bond (F.phi b) σ (g b) := by
    intro σ a b ha hb
    obtain ⟨w, haw, hbw⟩ := T.directed a b
    exact (aux σ w a haw ha).trans (aux σ w b hbw hb).symm
  have hx : ∀ (σ : Idx) (σ' : Idx'), σ ≤ F.phi σ' →
      S.bond (F.phi (c σ)) σ (g (c σ)) = S.bond (F.phi σ') σ (g σ') :=
    fun σ σ' h => key σ (c σ) σ' (hc σ) h
  -- The candidate preimage thread, and the check that it maps to `y`.
  refine ⟨⟨fun σ => S.bond (F.phi (c σ)) σ (g (c σ)), ?_⟩, ?_⟩
  · intro σ ρ hρσ
    dsimp only
    rw [hx ρ (c σ) (le_trans hρσ (hc σ))]
    exact congrFun (S.bond_comp (F.phi (c σ)) σ ρ hρσ (hc σ)) (g (c σ))
  · apply Subtype.ext
    funext σ'
    show F.f σ' (S.bond (F.phi (c (F.phi σ'))) (F.phi σ') (g (c (F.phi σ')))) = y.1 σ'
    rw [hx (F.phi σ') σ' le_rfl, S.bond_self]
    exact hg σ'

end Engelking
