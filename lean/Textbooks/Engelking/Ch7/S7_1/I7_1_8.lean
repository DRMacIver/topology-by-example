import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_14
import Engelking.Ch7.S7_1.I7_1_5
open Set Topology
namespace Engelking

universe u

/-! Helpers. The dimension `dim` is the least level `k - 1` whose predicate holds; monotonicity of the
level predicates therefore gives an inequality of values. The rest of the argument follows the
book: shrink, separate by functions, extend, cover `X` by functionally open sets, refine, restrict. -/

/-- If every level that holds for `Q` also holds for `P`, then the value of `P` is at most that of `Q`. -/
private theorem levelValue_le_of_imp (P Q : ℕ → Prop) (h : ∀ k, Q k → P k) :
    levelValue P ≤ levelValue Q := by
  classical
  by_cases hQ : ∃ k, Q k
  · have hP : ∃ k, P k := by
      obtain ⟨k, hk⟩ := hQ
      exact ⟨k, h k hk⟩
    unfold levelValue
    rw [dite_eq_left hP, dite_eq_left hQ]
    apply WithTop.coe_le_coe.2
    have := Nat.find_min' hP (h _ (Nat.find_spec hQ))
    omega
  · unfold levelValue
    rw [dite_eq_right hQ]
    exact le_top

/-- For a real number `a`, `max a 0` is nonzero exactly when `a` is positive. -/
private theorem max_zero_ne_zero_iff' (a : ℝ) : ¬ (max a 0 = 0) ↔ 0 < a := by
  constructor
  · intro h
    by_contra hc
    rw [not_lt] at hc
    exact h (max_eq_right hc)
  · intro ha h0
    have := le_max_left a 0
    rw [h0] at this
    linarith

/-- A continuous preimage of a functionally open set is functionally open. -/
private theorem isFunctionallyOpen_preimage_of_continuous {Y Z : Type u} [TopologicalSpace Y]
    [TopologicalSpace Z] {f : Y → Z} (hf : Continuous f) {B : Set Z} (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (f ⁻¹' B) := by
  rw [isFunctionallyOpen_iff_exists_real] at hB ⊢
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨g ∘ f, hg.comp hf, by ext; simp⟩

/-- Engelking 7.1.8. Let `M` be a subspace of a Tychonoff space `X` such that every continuous map
from `M` to the unit interval extends to a continuous map on `X`. Then `dim M ≤ dim X`. -/
theorem dim_subspace_le_dim_of_forall_exists_extension {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : C(↥M, unitInterval), ∃ g : C(X, unitInterval), ∀ x : ↥M, g x.1 = f x) :
    dim ↥M ≤ dim X := by
  -- The argument below does not use the Tychonoff property of `X`.
  have _hTychonoff := hX
  -- Main claim: a bound `dim X ≤ n` (for any integer `n`) gives `dim M ≤ n`.
  have key : ∀ n : ℤ, DimLE n X → DimLE n ↥M := by
    intro n hn k U hU
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · -- An empty cover forces `M` to be empty, and then the empty refinement works.
      have hU1 : ⋃ i, U i = univ := hU.1
      have hempty : IsEmpty ↥M := ⟨fun x => by
        have hx : x ∈ ⋃ i, U i := by rw [hU1]; exact mem_univ x
        obtain ⟨i, _⟩ := mem_iUnion.1 hx
        exact i.elim0⟩
      exact ⟨0, fun t => t.elim0, ⟨Set.eq_univ_of_forall fun x => isEmptyElim x, fun t => t.elim0⟩,
        fun t => t.elim0, fun _ _ => Set.eq_empty_of_subset_empty (fun x _ => isEmptyElim x)⟩
    · have hU1 : ⋃ i, U i = univ := hU.1
      -- Step 1: a functionally closed shrinking `F` of `U` (Theorem 7.1.5).
      obtain ⟨F, -, hFU, hFc, -⟩ := exists_shrinkings_of_isFunctionallyOpenCover k U hU
      have hF1 : ⋃ i, F i = univ := hFU.1
      -- Step 2: functions `f i : M → I` with `f i = 0` on `M \ U i` and `f i = 1` on `F i` (1.5.14).
      have hf : ∀ i : Fin k, ∃ f : ↥M → unitInterval, Continuous f ∧
          (U i)ᶜ = f ⁻¹' {0} ∧ F i = f ⁻¹' {1} := by
        intro i
        have hdisj : (U i)ᶜ ∩ F i = ∅ :=
          Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.1 (hFU.2 i hx.2)
        obtain ⟨f, hfc, h0, h1⟩ :=
          exists_continuous_zero_set_eq_A_one_set_eq_B (hU.2 i) (hFc i) hdisj
        exact ⟨f, hfc, h0, h1⟩
      choose f hfc hf0 hf1 using hf
      -- Step 3: extend each `f i` over `X`.
      have hext : ∀ i : Fin k, ∃ g : C(X, unitInterval), ∀ x : ↥M, g x.1 = f i x := fun i =>
        hM ⟨f i, hfc i⟩
      choose g hg using hext
      -- Step 4: the functionally open cover `A` of `X`: the sets `g i⁻¹((1/2, 1])` and
      -- the intersection of the sets `g i⁻¹([0, 1))`, as the last member.
      obtain ⟨A, hAcast, hAlast⟩ : ∃ A : Fin (k + 1) → Set X,
          (∀ i : Fin k, A i.castSucc = {x : X | (1 / 2 : ℝ) < (g i x : ℝ)}) ∧
          A (Fin.last k) = {x : X | ∀ i, (g i x : ℝ) < 1} :=
        ⟨Fin.snoc (α := fun _ => Set X) (fun i => {x : X | (1 / 2 : ℝ) < (g i x : ℝ)})
          {x : X | ∀ i, (g i x : ℝ) < 1}, fun i => by simp, by simp⟩
      have hPopen : ∀ i : Fin k, IsFunctionallyOpen {x : X | (1 / 2 : ℝ) < (g i x : ℝ)} := by
        intro i
        rw [isFunctionallyOpen_iff_exists_real]
        refine ⟨fun x => max ((g i x : ℝ) - 1 / 2) 0, ?_, ?_⟩
        · exact ((continuous_subtype_val.comp (g i).continuous).sub continuous_const).max
            continuous_const
        · ext x
          simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_singleton_iff]
          rw [max_zero_ne_zero_iff']
          exact ⟨fun h => by linarith, fun h => by linarith⟩
      have hQopen : IsFunctionallyOpen {x : X | ∀ i, (g i x : ℝ) < 1} := by
        rw [isFunctionallyOpen_iff_exists_real]
        refine ⟨fun x => ∏ i, max (1 - (g i x : ℝ)) 0, ?_, ?_⟩
        · exact continuous_finsetProd _ fun i _ =>
            (continuous_const.sub (continuous_subtype_val.comp (g i).continuous)).max continuous_const
        · ext x
          simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_singleton_iff]
          rw [← ne_eq, Finset.prod_ne_zero_iff]
          simp only [Finset.mem_univ, true_implies, ne_eq, max_zero_ne_zero_iff', sub_pos]
      have hAopen : ∀ j, IsFunctionallyOpen (A j) := by
        intro j
        rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
        · rw [hAcast i]
          exact hPopen i
        · rw [hAlast]
          exact hQopen
      have hAcov : IsCover A := by
        unfold IsCover
        refine Set.eq_univ_of_forall fun x => ?_
        by_cases hx : ∃ i : Fin k, (1 / 2 : ℝ) < (g i x : ℝ)
        · obtain ⟨i, hi⟩ := hx
          exact mem_iUnion.2 ⟨i.castSucc, by rw [hAcast i]; exact hi⟩
        · simp only [not_exists, not_lt] at hx
          exact mem_iUnion.2 ⟨Fin.last k, by
            rw [hAlast]
            exact fun i => lt_of_le_of_lt (hx i) (by norm_num)⟩
      have hAfo : IsFunctionallyOpenCover A := ⟨hAcov, hAopen⟩
      -- Step 5: refine `A` in `X` with order at most `n`, then restrict to `M`.
      obtain ⟨m, V, hV, href, hord⟩ := hn (k + 1) A hAfo
      have hV1 : ⋃ t, V t = univ := hV.1
      refine ⟨m, fun t => Subtype.val ⁻¹' V t,
        ⟨?_, fun t => isFunctionallyOpen_preimage_of_continuous continuous_subtype_val (hV.2 t)⟩,
        ?_, ?_⟩
      · show ⋃ t, Subtype.val ⁻¹' V t = univ
        rw [← Set.preimage_iUnion, hV1, Set.preimage_univ]
      · intro t
        obtain ⟨j, hj⟩ := href t
        rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
        · refine ⟨i, fun x hx => ?_⟩
          by_contra hxU
          have h0 : f i x = 0 := by
            have hc : x ∈ (U i)ᶜ := hxU
            rw [hf0 i] at hc
            exact hc
          have hA' := hj (show x.1 ∈ V t from hx)
          rw [hAcast i] at hA'
          have hgx : g i x.1 = 0 := (hg i x).trans h0
          rw [Set.mem_ofPred_eq, hgx] at hA'
          norm_num at hA'
        · refine ⟨⟨0, hk⟩, fun x hx => ?_⟩
          exfalso
          have hQx := hj (show x.1 ∈ V t from hx)
          rw [hAlast, Set.mem_ofPred_eq] at hQx
          have hxF : x ∈ ⋃ i, F i := by rw [hF1]; exact mem_univ x
          obtain ⟨i, hi⟩ := mem_iUnion.1 hxF
          rw [hf1 i] at hi
          have h1 : f i x = 1 := hi
          have h2 : g i x.1 = 1 := (hg i x).trans h1
          have h3 := hQx i
          rw [h2] at h3
          norm_num at h3
      · intro S hS
        show ⋂ t ∈ S, (Subtype.val : ↥M → X) ⁻¹' V t = ∅
        have hI : ⋂ t ∈ S, (Subtype.val : ↥M → X) ⁻¹' V t = (Subtype.val : ↥M → X) ⁻¹' (⋂ t ∈ S, V t) := by
          ext x
          simp
        rw [hI, hord S hS, Set.preimage_empty]
  -- Conclusion, by comparing the level predicates of `dim M` and `dim X`.
  unfold dim
  exact levelValue_le_of_imp _ _ fun k hk => key _ hk

/-- Engelking 7.1.8 (the particular case). For a closed subspace `M` of a normal space `X`,
`dim M ≤ dim X`. This is the main statement applied to closed subspaces, whose extension property
comes from the Tietze extension theorem. -/
theorem dim_closedSubspace_le_dim_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hM : IsClosed M) :
    dim ↥M ≤ dim X := by
  obtain ⟨hT1, hN⟩ := (isNormalSpace_iff (X := X)).1 hX
  have hT35 : T35Space X := by
    have : T1Space X := hT1
    have : NormalSpace X := hN
    infer_instance
  have hTych : IsTychonoff X := (isTychonoff_iff_t35Space (X := X)).2 hT35
  refine dim_subspace_le_dim_of_forall_exists_extension hTych M ?_
  intro f
  -- Tietze: extend the real-valued map `f` on `M`, then keep its values in `[0, 1]`.
  obtain ⟨g, hg, hgf⟩ := ContinuousMap.exists_restrict_eq_forall_mem_of_closed
    (⟨fun x => (f x : ℝ), continuous_subtype_val.comp f.continuous⟩ : C(↥M, ℝ))
    (t := Set.Icc (0 : ℝ) 1)
    (fun x => Set.mem_Icc.2 ⟨unitInterval.nonneg (f x), unitInterval.le_one (f x)⟩)
    (Set.nonempty_Icc.2 zero_le_one) hM
  have hgx : ∀ x : ↥M, g x.1 = (f x : ℝ) := fun x => by
    have := congrArg (fun φ : C(↥M, ℝ) => φ x) hgf
    exact this
  refine ⟨⟨fun y => ⟨g y, Set.mem_Icc.1 (hg y)⟩, Continuous.subtype_mk g.continuous _⟩, fun x => ?_⟩
  exact Subtype.ext (hgx x)

end Engelking
