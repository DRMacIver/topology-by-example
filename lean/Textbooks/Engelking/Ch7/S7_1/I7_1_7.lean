import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_4
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_6
open Set Topology
namespace Engelking

universe u

/-- Functionally closed sets are closed. -/
private theorem fc_isClosed_7_1_7 {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- Functionally open sets are open. -/
private theorem fo_isOpen_7_1_7 {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A :=
  by
    have h' := isOpen_compl_iff.2 (fc_isClosed_7_1_7 (A := Aᶜ) h)
    rwa [compl_compl] at h'

/-- `dim X` is always at least `-1`. -/
private theorem neg_one_le_dim_7_1_7 (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- `dim X ≤ -1` says `DimLE (-1) X`. -/
private theorem dim_le_neg_one_7_1_7 (X : Type u) [TopologicalSpace X] :
    dim X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ DimLE (-1) X :=
  ⟨fun h => (dim_eq_neg_one_iff X).1 (le_antisymm h (neg_one_le_dim_7_1_7 X)),
    fun h => ((dim_eq_neg_one_iff X).2 h).le⟩

/-- For `n ≥ -1`, `dim X ≤ n` says `DimLE n X`. -/
private theorem dim_le_iff_7_1_7 (X : Type u) [TopologicalSpace X] (n : ℤ) (hn : -1 ≤ n) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔ DimLE n X := by
  rcases (show n = -1 ∨ 0 ≤ n by omega) with rfl | h0
  · exact dim_le_neg_one_7_1_7 X
  · lift n to ℕ using h0
    exact dim_le_iff X n

/-- Engelking 7.1.7. For a normal space `X` and an integer `n ≥ -1`, the following are equivalent:
(i) `dim X ≤ n`; (ii) every finite open cover has a finite open refinement of order `≤ n`;
(iii) every finite open cover has an open shrinking of order `≤ n`; (iv) every finite open cover has a
closed shrinking of order `≤ n`; (v) every finite open cover has a finite closed refinement of order `≤ n`.
Finite covers are indexed by `Fin k`, and order is counted by index (decision D1). -/
theorem tfae_dim_le_of_isNormalSpace {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℤ) (hn : -1 ≤ n) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsOpen (V i)) ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsClosed (V i)) ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsClosedCover V ∧ IsRefinement V U ∧ OrderLE V n
    ].TFAE := by
  tfae_have 1 → 2 := by
    intro h k U hU
    have hD : DimLE n X := (dim_le_iff_7_1_7 X n hn).1 h
    obtain ⟨F, W, -, -, hWs, hWo, hWsub⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k U hU
    obtain ⟨m, V, hV, href, hord⟩ := hD k W ⟨hWs.1, hWo⟩
    refine ⟨m, V, ⟨hV.1, fun j => fo_isOpen_7_1_7 (hV.2 j)⟩, ?_, hord⟩
    intro t
    obtain ⟨s, hs⟩ := href t
    exact ⟨s, (hs.trans (hWsub s).2.1).trans (hWsub s).2.2⟩
  tfae_have 2 → 3 := by
    intro h k U hU
    obtain ⟨m, V, hV, href, hord⟩ := h k U hU
    choose φ hφ using href
    have hcov : ⋃ j, V j = univ := hV.1
    have hxV : ∀ x : X, x ∈ ⋃ j, V j := fun x => by
      rw [hcov]
      exact Set.mem_univ x
    refine ⟨fun i => ⋃ (j : Fin m) (_ : φ j = i), V j, ⟨?_, fun i => ?_⟩, fun i => ?_, ?_⟩
    · refine Set.eq_univ_of_forall fun x => ?_
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (hxV x)
      exact Set.mem_iUnion.2 ⟨φ j, Set.mem_iUnion₂.2 ⟨j, rfl, hj⟩⟩
    · intro x hx
      obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hx
      subst hj
      exact hφ j hxj
    · exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hV.2 j
    · intro G hG
      refine Set.eq_empty_of_forall_notMem fun x hx => ?_
      have : Nonempty (Fin m) := ⟨(Set.mem_iUnion.1 (hxV x)).choose⟩
      have hx' : ∀ i ∈ G, ∃ j, φ j = i ∧ x ∈ V j := fun i hi => by
        obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 (Set.mem_iInter₂.1 hx i hi)
        exact ⟨j, hj, hxj⟩
      choose! f hfφ hfV using hx'
      have hinj : Set.InjOn f G := fun i hi i' hi' h => by
        rw [← hfφ i hi, ← hfφ i' hi', h]
      have hcard : (G.image f).card = G.card := Finset.card_image_of_injOn hinj
      have hmem : x ∈ ⋂ j ∈ G.image f, V j := Set.mem_iInter₂.2 fun j hj => by
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
        exact hfV i hi
      have hG' : n + 2 ≤ ((G.image f).card : ℤ) := by
        rw [hcard]
        exact hG
      rw [hord _ hG'] at hmem
      exact Set.notMem_empty x hmem
  tfae_have 3 → 4 := by
    intro h k U hU
    obtain ⟨W, hWs, hWo, hWord⟩ := h k U hU
    obtain ⟨F, -, hFs, hFc, -, -, -⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k W ⟨hWs.1, hWo⟩
    refine ⟨F, ⟨hFs.1, fun i => (hFs.2 i).trans (hWs.2 i)⟩, fun i => fc_isClosed_7_1_7 (hFc i), ?_⟩
    intro G hG
    refine Set.eq_empty_of_subset_empty fun x hx => ?_
    have hxW : x ∈ ⋂ s ∈ G, W s :=
      Set.mem_iInter₂.2 fun s hs => hFs.2 s (Set.mem_iInter₂.1 hx s hs)
    rw [hWord G hG] at hxW
    exact hxW
  tfae_have 4 → 5 := by
    intro h k U hU
    obtain ⟨F, hFs, hFc, hord⟩ := h k U hU
    refine ⟨k, F, ⟨hFs.1, hFc⟩, ?_, hord⟩
    intro t
    exact ⟨t, hFs.2 t⟩
  tfae_have 5 → 1 := by
    intro h
    rw [dim_le_iff_7_1_7 X n hn]
    unfold DimLE
    intro k U hU
    have hUo : IsOpenCover U := ⟨hU.1, fun i => fo_isOpen_7_1_7 (hU.2 i)⟩
    obtain ⟨m, F, hFc, href, hord⟩ := h k U hUo
    choose φ hφ using href
    obtain ⟨W, hWsw, hWo, hWcl⟩ :=
      exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX F
        (fun j => U (φ j)) hFc.2 (fun j => fo_isOpen_7_1_7 (hU.2 (φ j))) hφ
    have hFcov : ⋃ j, F j = univ := hFc.1
    have hWcov : ⋃ j, W j = univ := by
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact Set.mem_univ x
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨j, hWsw.1 j hj⟩
    refine ⟨m, W, ⟨hWcov, hWo⟩, ?_, ?_⟩
    · intro t
      exact ⟨φ t, subset_closure.trans (hWcl t)⟩
    · intro G hG
      exact (hWsw.2 G).1 (hord G hG)
  tfae_finish

end Engelking
