import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_5
import Engelking.Ch6.S6_2.I6_2_7
import Engelking.Ch6.S6_2.I6_2_10
open Set Topology
namespace Engelking

universe u

/-! Helper facts about the values of dimensions in `WithTop ℤ`. -/

/-- Helper: every level value is at least `-1`. -/
private lemma i7110_neg_one_le_levelValue (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  unfold levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a value `x ≥ -1` with `x ≠ -1` and `x ≤ 0` is `0`. -/
private lemma i7110_eq_zero_of_le {x : WithTop ℤ} (h1 : x ≤ ((0 : ℤ) : WithTop ℤ))
    (h2 : ((-1 : ℤ) : WithTop ℤ) ≤ x) (h3 : x ≠ ((-1 : ℤ) : WithTop ℤ)) :
    x = ((0 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h1 (by simp)
  | coe z =>
    have hz1 : z ≤ 0 := WithTop.coe_le_coe.1 h1
    have hz2 : -1 ≤ z := WithTop.coe_le_coe.1 h2
    have hz3 : z ≠ -1 := fun e => h3 (by rw [e])
    have hz : z = 0 := by omega
    rw [hz]

/-- Helper: for a value `x ≥ -1` different from `-1`, `x = 0` is equivalent to `x ≤ 0`. -/
private lemma i7110_eq_zero_iff {x : WithTop ℤ} {P : Prop}
    (hlow : ((-1 : ℤ) : WithTop ℤ) ≤ x) (hne : x ≠ ((-1 : ℤ) : WithTop ℤ))
    (hle : x ≤ ((0 : ℤ) : WithTop ℤ) ↔ P) : x = ((0 : ℤ) : WithTop ℤ) ↔ P := by
  constructor
  · intro e
    exact hle.1 e.le
  · intro hP
    exact i7110_eq_zero_of_le (hle.2 hP) hlow hne

/-! Helper facts about functionally open sets. -/

/-- Helper: a functionally open set is open. -/
private lemma i7110_isOpen_of_fo {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  have hA' : IsFunctionallyClosed Aᶜ := hA
  obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1 hA'
  have hcl : IsClosed Aᶜ := by
    rw [hAg]
    exact isClosed_singleton.preimage hg
  exact isClosed_compl_iff.1 hcl

/-- Helper: a clopen set is functionally open. -/
private lemma i7110_fo_of_clopen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyOpen A := by
  have hcont : Continuous (A.indicator fun _ : X => (1 : ℝ)) :=
    hA.continuous_indicator continuous_const
  have hA' : IsFunctionallyClosed Aᶜ :=
    isFunctionallyClosed_iff_exists_real.2 ⟨A.indicator fun _ => (1 : ℝ), hcont, by
      ext x
      by_cases hx : x ∈ A <;> simp [hx]⟩
  exact hA'

/-- Helper: a set whose complement is the zero set of a continuous real function is functionally open. -/
private lemma i7110_fo_of_real {X : Type u} [TopologicalSpace X] {A : Set X} (f : X → ℝ)
    (hf : Continuous f) (hA : Aᶜ = f ⁻¹' {0}) : IsFunctionallyOpen A :=
  isFunctionallyClosed_iff_exists_real.2 ⟨f, hf, hA⟩

/-- Direction `Ind`-level one implies `dim ≤ 0` in a normal space: a finite functionally open cover is
refined by finitely many pairwise disjoint clopen sets. The clopen shrinking comes from the level-one
separation property, and the disjointification is the usual one. -/
private lemma i7110_dimLE_zero_of_indLE_one {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (h : IndLargeLEShift 1 X) : DimLE 0 X := by
  classical
  have h' : ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set X, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U) := h
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hUo : ∀ i, IsOpen (U i) := fun i => i7110_isOpen_of_fo (hfo i)
  obtain ⟨v, hvcov, _hvo, hvcl⟩ :=
    exists_iUnion_eq_closure_subset hUo (fun _ => Set.toFinite _) hcov
  -- A clopen shrinking `C` of `U` that covers `X`.
  have hC : ∀ i : Fin k, ∃ C : Set X, IsClopen C ∧ closure (v i) ⊆ C ∧ C ⊆ U i := by
    intro i
    obtain ⟨W, _, hAW, hWU, hfr⟩ :=
      h' (closure (v i)) (U i) isClosed_closure (hUo i) (hvcl i)
    have hE : IsEmpty ↥(frontier W) := hfr
    exact ⟨W, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE), hAW, hWU⟩
  choose C hCc hCsub hCU using hC
  -- Disjointification: `D i` is `C i` minus the earlier clopen sets.
  obtain ⟨D, hD⟩ : ∃ D : Fin k → Set X, ∀ i, D i = C i ∩
      (⋃ j ∈ Finset.univ.filter (fun j : Fin k => j < i), C j)ᶜ := ⟨_, fun i => rfl⟩
  have hDc : ∀ i, IsClopen (D i) := fun i => by
    rw [hD i]
    exact (hCc i).inter (isClopen_biUnion_finset (fun j _ => hCc j)).compl
  have hDsub : ∀ i, D i ⊆ C i := fun i => by
    rw [hD i]
    exact inter_subset_left
  have hDlt : ∀ i j : Fin k, i < j → ∀ x, x ∈ D j → x ∉ C i := by
    intro i j hij x hx hxi
    rw [hD j] at hx
    exact hx.2 (mem_iUnion₂.2 ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ _, hij⟩, hxi⟩)
  have hDdisj : ∀ i j : Fin k, i ≠ j → ∀ x, x ∈ D i → x ∉ D j := by
    intro i j hij x hxi hxj
    rcases lt_or_gt_of_ne hij with h1 | h1
    · exact hDlt i j h1 x hxj (hDsub i hxi)
    · exact hDlt j i h1 x hxi (hDsub j hxj)
  have hDcov : ∀ x : X, ∃ i, x ∈ D i := by
    intro x
    have hxv : x ∈ ⋃ i, v i := by
      rw [hvcov]
      exact mem_univ x
    obtain ⟨i0, hi0⟩ := mem_iUnion.1 hxv
    have hSne : (Finset.univ.filter (fun i : Fin k => x ∈ C i)).Nonempty :=
      ⟨i0, Finset.mem_filter.2 ⟨Finset.mem_univ _, hCsub i0 (subset_closure hi0)⟩⟩
    refine ⟨(Finset.univ.filter (fun i : Fin k => x ∈ C i)).min' hSne, ?_⟩
    rw [hD]
    refine ⟨(Finset.mem_filter.1 (Finset.min'_mem _ hSne)).2, fun hx => ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    have hjS : j ∈ Finset.univ.filter (fun i : Fin k => x ∈ C i) :=
      Finset.mem_filter.2 ⟨Finset.mem_univ _, hxj⟩
    have h1 := Finset.min'_le _ j hjS
    have h2 := (Finset.mem_filter.1 hj).2
    exact absurd h2 (not_lt.2 h1)
  refine ⟨k, D, ?_, ?_, ?_⟩
  · unfold IsFunctionallyOpenCover IsCover
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 (hDcov x),
      fun i => i7110_fo_of_clopen (hDc i)⟩
  · unfold IsRefinement
    exact fun i => ⟨i, (hDsub i).trans (hCU i)⟩
  · intro F hF
    have h2 : 1 < F.card := by omega
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 h2
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    exact hDdisj a b hab x (mem_iInter₂.1 hx a ha) (mem_iInter₂.1 hx b hb)

/-- Direction `dim ≤ 0` implies `Ind`-level one in a normal space: apply `dim ≤ 0` to the
functionally open cover `{g ≠ 1}, {g ≠ 0}` given by Urysohn's function `g`. -/
private lemma i7110_indLE_one_of_dimLE_zero {X : Type u} [TopologicalSpace X] [NormalSpace X]
    (h : DimLE 0 X) : IndLargeLEShift 1 X := by
  show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set X, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U)
  intro A V hA hV hAV
  have hd : Disjoint A Vᶜ := Set.disjoint_left.2 fun x hxA hxV => hxV (hAV hxA)
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed hA (isClosed_compl_iff.2 hV) hd
  have hgc : Continuous g := g.continuous
  have hU1 : IsFunctionallyOpen {x | g x ≠ 1} :=
    i7110_fo_of_real (fun x => g x - 1) (hgc.sub continuous_const)
      (by ext x; simp [sub_eq_zero])
  have hU2 : IsFunctionallyOpen {x | g x ≠ 0} :=
    i7110_fo_of_real g hgc (by ext x; simp)
  set Wc : Fin 2 → Set X := ![{x | g x ≠ 1}, {x | g x ≠ 0}] with hWc
  have hWfo : ∀ i : Fin 2, IsFunctionallyOpen (Wc i) := by
    intro i
    fin_cases i
    · exact hU1
    · exact hU2
  have hWcov1 : (⋃ i, Wc i) = univ := by
    refine eq_univ_of_forall fun x => mem_iUnion.2 ?_
    by_cases hx : g x = 1
    · exact ⟨1, by simp [Wc, hx]⟩
    · exact ⟨0, by simp [Wc, hx]⟩
  have hWcov : IsFunctionallyOpenCover Wc := by
    unfold IsFunctionallyOpenCover IsCover
    exact ⟨hWcov1, hWfo⟩
  obtain ⟨m, Y, hYcov, hYref, hYord⟩ := h 2 Wc hWcov
  unfold IsFunctionallyOpenCover IsCover at hYcov
  unfold IsRefinement at hYref
  have hYo : ∀ j, IsOpen (Y j) := fun j => i7110_isOpen_of_fo (hYcov.2 j)
  choose σ hσ using hYref
  have hYdisj : ∀ i j : Fin m, i ≠ j → Y i ∩ Y j = ∅ := by
    intro i j hij
    have h2 := hYord {i, j} (by rw [Finset.card_pair hij]; norm_num)
    simpa [hij] using h2
  obtain ⟨W0, hW0⟩ : ∃ W0 : Set X, W0 = ⋃ j, ⋃ (_ : σ j = 0), Y j := ⟨_, rfl⟩
  obtain ⟨W1, hW1⟩ : ∃ W1 : Set X, W1 = ⋃ j, ⋃ (_ : σ j = 1), Y j := ⟨_, rfl⟩
  have hW0o : IsOpen W0 := by
    rw [hW0]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hYo j
  have hW1o : IsOpen W1 := by
    rw [hW1]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hYo j
  have hdisj01 : ∀ x, x ∈ W0 → x ∈ W1 → False := by
    intro x h0 h1
    rw [hW0] at h0
    rw [hW1] at h1
    simp only [mem_iUnion, exists_prop] at h0 h1
    obtain ⟨j, hj0, hxj⟩ := h0
    obtain ⟨j', hj1, hxj'⟩ := h1
    have hjj : j ≠ j' := by
      rintro rfl
      rw [hj0] at hj1
      exact absurd hj1 (by decide)
    exact (Set.eq_empty_iff_forall_notMem.1 (hYdisj j j' hjj)) x ⟨hxj, hxj'⟩
  have hcov01 : ∀ x, x ∈ W0 ∨ x ∈ W1 := by
    intro x
    have hx : x ∈ ⋃ j, Y j := by
      rw [hYcov.1]
      exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    have h01 : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
    rcases h01 (σ j) with e | e
    · left
      rw [hW0]
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨e, hj⟩⟩
    · right
      rw [hW1]
      exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨e, hj⟩⟩
  have hW0cl : IsClosed W0 := by
    rw [← isOpen_compl_iff]
    have hcompl : W0ᶜ = W1 := by
      ext x
      constructor
      · intro hx
        exact (hcov01 x).resolve_left hx
      · intro hx hx0
        exact hdisj01 x hx0 hx
    rw [hcompl]
    exact hW1o
  have hW0clopen : IsClopen W0 := ⟨hW0cl, hW0o⟩
  have hA0 : ∀ x ∈ A, x ∈ W0 := by
    intro x hxA
    rcases hcov01 x with h0 | h1
    · exact h0
    · exfalso
      rw [hW1] at h1
      simp only [mem_iUnion, exists_prop] at h1
      obtain ⟨j, hj, hxj⟩ := h1
      have hsub := hσ j hxj
      rw [hj] at hsub
      have hx1 : g x ≠ 0 := hsub
      have h0x : g x = 0 := hg0 hxA
      exact hx1 h0x
  have hW0V : W0 ⊆ V := by
    intro x hx
    by_contra hxV
    rw [hW0] at hx
    simp only [mem_iUnion, exists_prop] at hx
    obtain ⟨j, hj, hxj⟩ := hx
    have hsub := hσ j hxj
    rw [hj] at hsub
    have hx0 : g x ≠ 1 := hsub
    have h1x : g x = 1 := hg1 hxV
    exact hx0 h1x
  refine ⟨W0, hW0o, fun x hx => hA0 x hx, hW0V, ?_⟩
  show IsEmpty ↥(frontier W0)
  exact Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hW0clopen)

/-- Engelking 7.1.10. For a normal space `X`, the Brouwer-Čech dimension `Ind X` is `0` exactly
when the Čech-Lebesgue covering dimension `dim X` is `0`. -/
theorem Ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) := by
  by_cases hne : Nonempty X
  · have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    have hlowI : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := i7110_neg_one_le_levelValue _
    have hlowD : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := i7110_neg_one_le_levelValue _
    have hI : Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift 1 X := by
      have h := Ind_le_iff X 0
      rw [Nat.cast_zero] at h
      refine i7110_eq_zero_iff hlowI
        (fun e => not_isEmpty_iff.2 hne ((Ind_eq_neg_one_iff X).1 e)) ?_
      exact h
    have hD : dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X := by
      have h := dim_le_iff X 0
      rw [Nat.cast_zero] at h
      refine i7110_eq_zero_iff hlowD
        (fun e => not_isEmpty_iff.2 hne ((dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 e)))
        ?_
      exact h
    rw [hI, hD]
    exact ⟨i7110_dimLE_zero_of_indLE_one, i7110_indLE_one_of_dimLE_zero⟩
  · have hE : IsEmpty X := not_nonempty_iff.1 hne
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) := (Ind_eq_neg_one_iff X).2 hE
    have h2 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
      (dim_eq_neg_one_iff X).2 ((dimLE_neg_one_iff X).2 hE)
    simp [h1, h2]

end Engelking
