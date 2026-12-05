import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_6
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_2.I7_2_13
open Set Topology
namespace Engelking

universe u

/-- An order bound `≤ n` on a family of `n + 2` sets makes their total intersection empty. -/
private theorem iInter_eq_empty_of_orderLE {X : Type u} {n : ℕ} {V : Fin (n + 2) → Set X}
    (h : OrderLE V (n : ℤ)) : ⋂ i, V i = ∅ := by
  have := h Finset.univ (by simp)
  simpa using this

/-- Complementation exchanges the two conditions: a `P`-shrinking of a `P`-cover with empty total
intersection is the same as a `Q`-cover of complements with empty total intersection, and conversely. -/
private theorem compl_equiv {X : Type u} [TopologicalSpace X] (P Q : Set X → Prop)
    (hPQ : ∀ A, P A → Q Aᶜ) (hQP : ∀ A, Q A → P Aᶜ) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, (IsCover U ∧ ∀ i, P (U i)) →
        ∃ W : Fin (n + 2) → Set X, (IsCover W ∧ ∀ i, P (W i)) ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, Q (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, (IsCover F ∧ ∀ i, Q (F i)) ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  constructor
  · intro h B hB hBe
    obtain ⟨W, ⟨hWc, hWP⟩, hWs, hWe⟩ := h (fun i => (B i)ᶜ)
      ⟨by show ⋃ i, (B i)ᶜ = univ; rw [← compl_iInter, hBe, compl_empty], fun i => hQP (B i) (hB i)⟩
    have hWc' : ⋃ i, W i = univ := hWc
    refine ⟨fun i => (W i)ᶜ, ⟨?_, fun i => hPQ (W i) (hWP i)⟩, ?_, fun i => ?_⟩
    · show ⋃ i, (W i)ᶜ = univ
      rw [← compl_iInter, hWe, compl_empty]
    · show ⋂ i, (W i)ᶜ = ∅
      rw [← compl_iUnion, hWc', compl_univ]
    · intro x hx hxW
      exact (hWs.2 i hxW) hx
  · intro h U hU
    obtain ⟨hUc, hUP⟩ := hU
    have hUc' : ⋃ i, U i = univ := hUc
    obtain ⟨F, ⟨hFc, hFQ⟩, hFe, hBF⟩ := h (fun i => (U i)ᶜ) (fun i => hPQ (U i) (hUP i))
      (by show ⋂ i, (U i)ᶜ = ∅; rw [← compl_iUnion, hUc', compl_univ])
    have hFc' : ⋃ i, F i = univ := hFc
    have hWcov : IsCover (fun i => (F i)ᶜ) := by
      show ⋃ i, (F i)ᶜ = univ
      rw [← compl_iInter, hFe, compl_empty]
    have hWe : ⋂ i, (fun i => (F i)ᶜ) i = ∅ := by
      show ⋂ i, (F i)ᶜ = ∅
      rw [← compl_iUnion, hFc', compl_univ]
    refine ⟨fun i => (F i)ᶜ, ⟨hWcov, fun i => hQP (F i) (hFQ i)⟩, ⟨hWcov, ?_⟩, hWe⟩
    intro i x hxW
    by_contra hxU
    exact hxW (hBF i hxU)

/-- The normal-case complementation: open shrinkings of open covers correspond to closed covers of closed
families. -/
private theorem normal_compl {X : Type u} [TopologicalSpace X] (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have key := compl_equiv (X := X) IsOpen IsClosed (fun _ h => h.isClosed_compl) (fun _ h => h.isOpen_compl) n
  constructor
  · intro h
    exact key.1 (fun U hU => by
      obtain ⟨W, hWs, hWc, he⟩ := h U hU
      exact ⟨W, hWc, hWs, he⟩)
  · intro h U hU
    obtain ⟨W, hWc, hWs, he⟩ := key.2 h U hU
    exact ⟨W, hWs, hWc, he⟩

/-- Engelking 7.2.14 (Tychonoff case, functionally open covers and shrinkings). For a Tychonoff space `X` and a
natural number `n`, `dim X ≤ n` holds iff every functionally open cover indexed by `n + 2` elements has a functionally
open shrinking whose members have empty common intersection. -/
theorem dim_le_iff_forall_functionallyOpen_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅ := by
  constructor
  · intro hdim U hU
    have key := (dim_le_tfae_of_isTychonoff hX n).out 1 2
    obtain ⟨V, hVs, hVo, hVord⟩ := key.1 hdim (n + 2) U hU
    exact ⟨V, ⟨hVs.1, hVo⟩, hVs, iInter_eq_empty_of_orderLE hVord⟩
  · exact dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty hX n

/-- Engelking 7.2.14 (Tychonoff case, functionally closed form). For a Tychonoff space `X` and a natural number `n`,
`dim X ≤ n` holds iff for every family of `n + 2` functionally closed sets with empty common intersection there is a
functionally closed cover with empty common intersection whose members contain the given sets respectively. -/
theorem dim_le_iff_forall_functionallyClosed_cover_of_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsFunctionallyClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsFunctionallyClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i :=
  (dim_le_iff_forall_functionallyOpen_shrinking_iInter_eq_empty hX n).trans
    (compl_equiv (X := X) IsFunctionallyOpen IsFunctionallyClosed (fun _ h => h)
      (fun A h => by show IsFunctionallyClosed Aᶜᶜ; rwa [compl_compl]) n)

/-- Engelking 7.2.14 (Tychonoff case, the two conditions are equivalent). For a Tychonoff space `X` and a natural
number `n`, the functionally open shrinking condition with `n + 2` members is equivalent to the functionally closed
cover condition with `n + 2` members. -/
theorem forall_functionallyOpen_shrinking_iff_forall_functionallyClosed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsFunctionallyClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsFunctionallyClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have _unused := hX
  exact compl_equiv (X := X) IsFunctionallyOpen IsFunctionallyClosed (fun _ h => h)
    (fun A h => by show IsFunctionallyClosed Aᶜᶜ; rwa [compl_compl]) n

/-- Engelking 7.2.14 (normal case, open covers and shrinkings). For a normal space `X` and a natural number `n`,
`dim X ≤ n` holds iff every open cover indexed by `n + 2` elements has an open shrinking whose members have empty
common intersection. -/
theorem dim_le_iff_forall_open_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅ := by
  constructor
  · intro hdim U hU
    have key := (tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)).out 1 3
    obtain ⟨V, hVs, hVo, hVord⟩ := key.1 hdim (n + 2) U hU
    exact ⟨V, hVs, ⟨hVs.1, hVo⟩, iInter_eq_empty_of_orderLE hVord⟩
  · intro h
    exact dim_le_of_forall_open_shrinking_iInter_eq_empty hX n
      (fun U hU => by
        obtain ⟨W, hWs, hWc, he⟩ := h U hU
        exact ⟨W, hWc, hWs, he⟩)

/-- Engelking 7.2.14 (normal case, closed form). For a normal space `X` and a natural number `n`, `dim X ≤ n` holds
iff for every family of `n + 2` closed sets with empty common intersection there is a closed cover with empty common
intersection whose members contain the given sets respectively. -/
theorem dim_le_iff_forall_closed_cover_of_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i :=
  (dim_le_iff_forall_open_shrinking_iInter_eq_empty hX n).trans (normal_compl n)

/-- Engelking 7.2.14 (normal case, the two conditions are equivalent). For a normal space `X` and a natural number
`n`, the open shrinking condition with `n + 2` members is equivalent to the closed cover condition with `n + 2`
members. -/
theorem forall_open_shrinking_iff_forall_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have _unused := hX
  exact normal_compl n

end Engelking
