import Engelking.Glossary.Ch7
import Engelking.Ch5.S5_1.I5_1_19
import Engelking.Ch7.S7_2.I7_2_4
open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A paracompact space is normal (the Hausdorff property is part of the glossary's `IsParacompact`). -/
private theorem isNormalSpace_7_2_D {X : Type u} [TopologicalSpace X] (hX : IsParacompact X) :
    IsNormalSpace X := by
  have hp := isParacompact_iff.1 hX
  have := hp.1
  have := hp.2
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Order is monotone under pointwise inclusion of families. -/
private theorem orderLE_of_subset_7_2_D {X S : Type u} [TopologicalSpace X] {A B : S → Set X} {n : ℤ}
    (hsub : ∀ s, B s ⊆ A s) (hA : OrderLE A n) : OrderLE B n := by
  intro F hF
  exact Set.subset_empty_iff.1 ((Set.iInter₂_mono fun s _ => hsub s).trans (hA F hF).subset)

/-- For a paracompact space of dimension at most `n`, every open cover `U` has an open shrinking
which is also locally finite and of order at most `n`. This is the Dowker argument applied to a
locally finite open refinement, followed by fibrewise union over the refinement map. -/
private theorem exists_locallyFinite_open_shrinking_7_2_D {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    {S : Type u} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) ∧ LocallyFiniteFamily V := by
  have hN : IsNormalSpace X := isNormalSpace_7_2_D hX
  obtain ⟨T, B, hBc, hR, hlf⟩ := hX.2 S U hU
  have hii : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := (dowker_tfae hN n).out 1 2 |>.1 hdim
  obtain ⟨W, hW, hWord⟩ := hii T B hlf hBc
  choose φ hφ using hR
  refine ⟨fun s => ⋃ (t : T) (_ : φ t = s), W t, ?_, ?_, ?_⟩
  · -- open cover and open sets
    rw [isOpenShrinking_iff]
    refine ⟨⟨?_, fun s => isOpen_iUnion fun t => isOpen_iUnion fun _ => hW.2 t⟩, ?_⟩
    · have hcov : ⋃ t, W t = univ := hW.1.1
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ t, W t := by rw [hcov]; exact Set.mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨φ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
    · intro s
      refine Set.iUnion_subset fun t => Set.iUnion_subset fun h => ?_
      subst h
      exact (hW.1.2 t).trans (hφ t)
  · -- order
    classical
    intro F hF
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hg : ∀ s ∈ F, ∃ t : T, φ t = s ∧ x ∈ W t := by
      intro s hs
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx s hs)
      obtain ⟨h1, h2⟩ := Set.mem_iUnion.1 ht
      exact ⟨t, h1, h2⟩
    obtain ⟨s0, hs0⟩ := Finset.card_pos.1 (show 0 < F.card by omega)
    obtain ⟨t0, -, -⟩ := hg s0 hs0
    have : Nonempty T := ⟨t0⟩
    choose! g hg1 hg2 using hg
    have hinj : Set.InjOn g F := fun a ha b hb hab =>
      (hg1 a ha).symm.trans ((congrArg φ hab).trans (hg1 b hb))
    have hcard : (F.image g).card = F.card := Finset.card_image_of_injOn hinj
    have hmem : x ∈ ⋂ t ∈ F.image g, W t := Set.mem_iInter₂.2 fun t ht => by
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.1 ht
      exact hg2 s hs
    have hle : (n : ℤ) + 2 ≤ ((F.image g).card : ℤ) := by
      rw [hcard]; exact hF
    exact (Set.eq_empty_iff_forall_notMem.1 (hWord (F.image g) hle)) x hmem
  · -- locally finite
    intro x
    obtain ⟨N, hNx, hfin⟩ := hlf x
    refine ⟨N, hNx, ?_⟩
    refine (hfin.image φ).subset ?_
    rintro s ⟨y, hyN, hy⟩
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hy
    obtain ⟨h1, hyW⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, ⟨y, hyN, (hW.1.2 t) hyW⟩, h1⟩

/-- Engelking Exercise 7.1.G(a) (Morita), cited and not proved here (D2). If a family `{F_s}` of closed subsets of
a normal space `X` admits a locally finite family `{V_s}` of open sets with `F_s ⊆ V_s`, then `{F_s}` has a swelling
`{U_s}` consisting of open sets with `closure U_s ⊆ V_s`. The book uses it for the closed variants below. -/
def Cited.morita_open_swelling : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → ∀ (S : Type u) (F V : S → Set X),
    (∀ s, IsClosed (F s)) → (∀ s, IsOpen (V s)) → LocallyFiniteFamily V → (∀ s, F s ⊆ V s) →
    ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ IsSwelling F U ∧ ∀ s, closure (U s) ⊆ V s

/-- Regrouping: if `σ` sends indices to `I`, the unions over fibres of `σ` have order at most that of the
original family. -/
private theorem orderLE_fiber_7_2_D {X : Type u} [TopologicalSpace X] {I T : Type u} (σ : T → I)
    (V : T → Set X) (n : ℤ) (hV : OrderLE V n) :
    OrderLE (fun i => ⋃ t, ⋃ (_ : σ t = i), V t) n := by
  classical
  intro J hJ
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  rcases J.eq_empty_or_nonempty with hJe | ⟨i0, hi0⟩
  · subst hJe
    have h0 := hV ∅ (by simpa using hJ)
    have hx' : x ∈ ⋂ s ∈ (∅ : Finset T), V s :=
      Set.mem_iInter₂.2 fun s hs => absurd hs (Finset.notMem_empty s)
    rw [h0] at hx'
    exact Set.notMem_empty x hx'
  have hex : ∀ i ∈ J, ∃ t, σ t = i ∧ x ∈ V t := by
    intro i hi
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx i hi)
    obtain ⟨hσ, hxt⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, hσ, hxt⟩
  obtain ⟨t0, -, -⟩ := hex i0 hi0
  have : Nonempty T := ⟨t0⟩
  choose! g hgσ hgV using hex
  have hinj : Set.InjOn g J := fun i hi j hj hij => by
    rw [← hgσ i hi, ← hgσ j hj, hij]
  have hcard : (J.image g).card = J.card := Finset.card_image_of_injOn hinj
  have hmem : x ∈ ⋂ t ∈ J.image g, V t := Set.mem_iInter₂.2 fun t ht => by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ht
    exact hgV i hi
  have hcard' : n + 2 ≤ ((J.image g).card : ℤ) := by rw [hcard]; exact hJ
  rw [hV (J.image g) hcard'] at hmem
  exact Set.notMem_empty x hmem

/-- A closed shrinking of order at most `n` of each locally finite open cover gives an open shrinking of order
at most `n`: the Morita swelling preserves which finite intersections are empty, so it preserves the order. -/
private theorem dim_le_of_closed_shrinking_7_2_D {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (n : ℕ) (hsw : Cited.morita_open_swelling.{u})
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsClosedShrinking U V ∧ OrderLE V (n : ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have key : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
    intro S U hlf hU
    obtain ⟨A, ⟨hAsh, hAcl⟩, hord⟩ := h S U hlf hU
    obtain ⟨W, hWo, hWsw, hWcl⟩ :=
      hsw X (isNormalSpace_7_2_D hX) S A U hAcl hU.2 hlf (fun s => hAsh.2 s)
    have hAcov : ⋃ s, A s = univ := hAsh.1
    refine ⟨W, ?_, ?_⟩
    · rw [isOpenShrinking_iff]
      refine ⟨⟨?_, hWo⟩, fun s => subset_closure.trans (hWcl s)⟩
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ s, A s := by rw [hAcov]; exact mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨s, hWsw.1 s hs⟩
    · intro F hF
      exact (hWsw.2 F).1 (hord F hF)
  exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 2 1).1 key

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has an open shrinking of order at most `n`
(the condition (ii) of Dowker's theorem with "locally finite" dropped). -/
theorem dim_le_iff_open_cover_has_open_shrinking_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, -⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    exact ⟨V, hV, hord⟩
  · intro H
    exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 2 1).1 fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has an open refinement of order at most `n`
(the condition (iii) of Dowker's theorem with "locally finite" dropped). -/
theorem dim_le_iff_open_cover_has_open_refinement_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, -⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    exact ⟨S, V, ⟨hV.1.1, hV.2⟩, fun t => ⟨t, hV.1.2 t⟩, hord⟩
  · intro H
    exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 3 1).1 fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has a closed shrinking of order at most `n`
(open shrinkings replaced by closed shrinkings). -/
theorem dim_le_iff_open_cover_has_closed_shrinking_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hsw : Cited.morita_open_swelling.{u}) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ V : S → Set X, IsClosedShrinking U V ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, hlf⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    have : NormalSpace X := (isNormalSpace_iff.1 (isNormalSpace_7_2_D hX)).2
    have hpf : ∀ x, {s | x ∈ V s}.Finite := (locallyFiniteFamily_iff.1 hlf).point_finite
    obtain ⟨v, hvcov, hvcl, hvV⟩ := exists_iUnion_eq_closed_subset hV.2 hpf hV.1.1
    refine ⟨v, ⟨⟨hvcov, fun s => (hvV s).trans (hV.1.2 s)⟩, hvcl⟩, ?_⟩
    exact orderLE_of_subset_7_2_D hvV hord
  · intro H
    exact dim_le_of_closed_shrinking_7_2_D hX n hsw fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has a locally finite closed refinement of order
at most `n` (open refinements replaced by locally finite closed refinements). -/
theorem dim_le_iff_open_cover_has_locallyFinite_closed_refinement_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hsw : Cited.morita_open_swelling.{u}) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsClosedCover V ∧ LocallyFiniteFamily V ∧
          IsRefinement V U ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, hlf⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    have : NormalSpace X := (isNormalSpace_iff.1 (isNormalSpace_7_2_D hX)).2
    have hpf : ∀ x, {s | x ∈ V s}.Finite := (locallyFiniteFamily_iff.1 hlf).point_finite
    obtain ⟨v, hvcov, hvcl, hvV⟩ := exists_iUnion_eq_closed_subset hV.2 hpf hV.1.1
    refine ⟨S, v, ⟨hvcov, hvcl⟩, locallyFiniteFamily_iff.2 ((locallyFiniteFamily_iff.1 hlf).subset hvV),
      fun t => ⟨t, (hvV t).trans (hV.1.2 t)⟩, orderLE_of_subset_7_2_D hvV hord⟩
  · intro H
    refine dim_le_of_closed_shrinking_7_2_D hX n hsw fun S U _ hU => ?_
    obtain ⟨T, V, hVcl, hVlf, hVref, hVord⟩ := H S U hU
    have hVc : ⋃ t, V t = univ := hVcl.1
    choose φ hφ using hVref
    refine ⟨fun s => ⋃ (t : T) (_ : φ t = s), V t, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
    · refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ t, V t := by rw [hVc]; exact mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨φ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
    · intro s
      refine Set.iUnion_subset fun t => Set.iUnion_subset fun h => ?_
      subst h
      exact hφ t
    · intro s
      have hc : ∀ t, IsClosed (⋃ (_ : φ t = s), V t) := fun t => by
        by_cases h : φ t = s <;> simp [h, hVcl.2 t]
      have hlfg : LocallyFinite (fun t => ⋃ (_ : φ t = s), V t) :=
        (locallyFiniteFamily_iff.1 hVlf).subset fun t => Set.iUnion_subset fun _ => subset_rfl
      exact hlfg.isClosed_iUnion hc
    · exact orderLE_fiber_7_2_D φ V (n : ℤ) hVord

end Engelking
