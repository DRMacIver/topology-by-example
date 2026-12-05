import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_2
import Engelking.Ch7.S7_1.I7_1_8
import Engelking.Ch7.S7_1.I7_1_11
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
import Engelking.Ch7.S7_2.I7_2_1
import Engelking.Ch7.S7_2.I7_2_5
open Set Topology
namespace Engelking

universe u

/-- A level value is at least `-1`. -/
private lemma i729_levelValue_ge (P : ℕ → Prop) : ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

private lemma i729_ind_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y :=
  i729_levelValue_ge _

private lemma i729_Ind_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y :=
  i729_levelValue_ge _

private lemma i729_dim_ge (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ dim Y :=
  i729_levelValue_ge _

/-- Comparison of two values in `WithTop ℤ`, both at least `-1`, at the levels `-1` and `0`. -/
private lemma i729_le_zero_iff_aux {a b : WithTop ℤ} (ha : ((-1 : ℤ) : WithTop ℤ) ≤ a)
    (hb : ((-1 : ℤ) : WithTop ℤ) ≤ b)
    (h0 : a = ((0 : ℤ) : WithTop ℤ) ↔ b = ((0 : ℤ) : WithTop ℤ))
    (hm : a = ((-1 : ℤ) : WithTop ℤ) ↔ b = ((-1 : ℤ) : WithTop ℤ)) :
    a ≤ ((0 : ℤ) : WithTop ℤ) ↔ b ≤ ((0 : ℤ) : WithTop ℤ) := by
  have key : ∀ c : WithTop ℤ, ((-1 : ℤ) : WithTop ℤ) ≤ c → c ≤ ((0 : ℤ) : WithTop ℤ) →
      c = ((-1 : ℤ) : WithTop ℤ) ∨ c = ((0 : ℤ) : WithTop ℤ) := by
    intro c hc1 hc2
    induction c using WithTop.recTopCoe with
    | top => exact absurd hc2 (by simp)
    | coe m =>
      have h1 : -1 ≤ m := by exact_mod_cast hc1
      have h2 : m ≤ 0 := by exact_mod_cast hc2
      rcases (show m = -1 ∨ m = 0 by omega) with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
  constructor
  · intro h
    rcases key a ha h with h1 | h1
    · rw [hm.1 h1]; exact WithTop.coe_le_coe.2 (by norm_num)
    · rw [h0.1 h1]
  · intro h
    rcases key b hb h with h1 | h1
    · rw [hm.2 h1]; exact WithTop.coe_le_coe.2 (by norm_num)
    · rw [h0.2 h1]

/-- A value in `WithTop ℤ` that is at least `-1`, at most `1`, and differs from `0` and `-1` equals `1`. -/
private lemma i729_eq_one (a : WithTop ℤ) (hlow : ((-1 : ℤ) : WithTop ℤ) ≤ a)
    (hle : a ≤ ((1 : ℤ) : WithTop ℤ)) (h0 : a ≠ ((0 : ℤ) : WithTop ℤ))
    (hm : a ≠ ((-1 : ℤ) : WithTop ℤ)) : a = ((1 : ℤ) : WithTop ℤ) := by
  induction a using WithTop.recTopCoe with
  | top => exact absurd hle (by simp)
  | coe m =>
    have h1 : -1 ≤ m := by exact_mod_cast hlow
    have h2 : m ≤ 1 := by exact_mod_cast hle
    have h3 : m ≠ 0 := fun e => h0 (by rw [e])
    have h4 : m ≠ -1 := fun e => hm (by rw [e])
    have h5 : m = 1 := by omega
    rw [h5]

/-- For a Lindelöf space the conditions `ind Y ≤ 0` and `Ind Y ≤ 0` are equivalent. -/
private lemma i729_ind_le_zero_iff {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    ind Y ≤ ((0 : ℤ) : WithTop ℤ) ↔ Ind Y ≤ ((0 : ℤ) : WithTop ℤ) :=
  i729_le_zero_iff_aux (i729_ind_ge Y) (i729_Ind_ge Y)
    (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hY)
    ((ind_eq_neg_one_iff Y).trans (Ind_eq_neg_one_iff Y).symm)

/-- For a Lindelöf space the conditions `Ind Y ≤ 0` and `dim Y ≤ 0` are equivalent. -/
private lemma i729_Ind_le_zero_iff_dim {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    Ind Y ≤ ((0 : ℤ) : WithTop ℤ) ↔ dim Y ≤ ((0 : ℤ) : WithTop ℤ) :=
  i729_le_zero_iff_aux (i729_Ind_ge Y) (i729_dim_ge Y)
    (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hY)
    ((Ind_eq_neg_one_iff Y).trans ((dimLE_neg_one_iff Y).symm.trans (dim_eq_neg_one_iff Y).symm))

/-- A closed subspace of a normal space is normal. -/
private lemma i729_isNormalSpace_of_isClosed {X : Type u} [TopologicalSpace X] [T1Space X]
    [NormalSpace X] {F : Set X} (hF : IsClosed F) : IsNormalSpace ↥F :=
  isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- A closed subspace of a Lindelöf space is Lindelöf. -/
private lemma i729_isLindelofSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) {F : Set X} (hF : IsClosed F) : IsLindelofSpace ↥F := by
  rw [isLindelofSpace_iff_mathlib] at hX ⊢
  obtain ⟨h3, hL⟩ := hX
  have := h3
  have := hL
  exact ⟨inferInstance, isLindelof_iff_lindelofSpace.1 hF.isLindelof⟩

/-- The nested subspace `(A ∩ B)` taken as a subspace of `A` or of `B` is the same space. -/
private noncomputable def i729_nested {X : Type u} [TopologicalSpace X] (A B : Set X) :
    ↥((Subtype.val : ↥A → X) ⁻¹' B) ≃ₜ ↥((Subtype.val : ↥B → X) ⁻¹' A) where
  toFun y := ⟨⟨y.1.1, y.2⟩, y.1.2⟩
  invFun z := ⟨⟨z.1.1, z.2⟩, z.1.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The frontier of a set `W` whose frontier is covered by frontiers of sets with `ind ≤ 0` has `dim ≤ 0`. -/
private lemma i729_dim_frontier_le {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    (W : Set X) (Wi : ℕ → Set X) (hWi : ∀ i, IndLEShift 1 ↥(frontier (Wi i)))
    (hfr : frontier W ⊆ ⋃ i, frontier (Wi i)) : dim ↥(frontier W) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have := ht1
  have := hN
  have hNY : IsNormalSpace ↥(frontier W) := i729_isNormalSpace_of_isClosed isClosed_frontier
  have hcovF : IsClosedCover (fun j : ℕ => (Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))) := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, fun j => isClosed_frontier.preimage continuous_subtype_val⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr y.2)
    exact mem_iUnion.2 ⟨i, hi⟩
  have hdimF : ∀ j : ℕ, dim ↥(Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W)) ≤
      ((((0 : ℕ) : ℤ)) : WithTop ℤ) := by
    intro j
    have hZN : IsNormalSpace ↥(frontier (Wi j)) := i729_isNormalSpace_of_isClosed isClosed_frontier
    have hdZ : dim ↥(frontier (Wi j)) ≤ ((0 : ℤ) : WithTop ℤ) := by
      have hZL : IsLindelofSpace ↥(frontier (Wi j)) :=
        i729_isLindelofSpace_of_isClosed hX isClosed_frontier
      exact (i729_Ind_le_zero_iff_dim hZL).1 ((i729_ind_le_zero_iff hZL).1 ((ind_le_iff _ 0).2 (hWi j)))
    have hM : IsClosed ((Subtype.val : ↥(frontier (Wi j)) → X) ⁻¹' frontier W) :=
      isClosed_frontier.preimage continuous_subtype_val
    have hsub := dim_closedSubspace_le_dim_of_isNormalSpace hZN _ hM
    have he : Homeomorphic ↥(Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))
        ↥((Subtype.val : ↥(frontier (Wi j)) → X) ⁻¹' frontier W) :=
      homeomorphic_iff_nonempty.2 ⟨i729_nested (frontier W) (frontier (Wi j))⟩
    have heq := dim_eq_of_homeomorphic
      (isTychonoff_iff_t35Space.2 inferInstance) (isTychonoff_iff_t35Space.2 inferInstance) he
    rw [heq]
    exact hsub.trans (by simpa using hdZ)
  have hmain := dim_le_of_countable_closed_cover_of_normal hNY 0
    (fun j : ℕ => (Subtype.val ⁻¹' frontier (Wi j) : Set ↥(frontier W))) hcovF hdimF
  simpa using hmain

/-- Forward half: `ind X ≤ 1` gives `Ind X ≤ 1` for a Lindelöf space. -/
private lemma i729_Ind_le_one {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    (h : ind X ≤ ((1 : ℤ) : WithTop ℤ)) : Ind X ≤ ((1 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have := ht1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have := hN
  have h1 : ind X ≤ ((1 : ℕ) : ℤ) := by rw [Nat.cast_one]; exact h
  have h2 : IndLEShift (1 + 1) X := (ind_le_iff X 1).1 h1
  have h2' : ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧
      IndLEShift 1 ↥(frontier U) := h2
  have hB : IsBase {U : Set X | IsOpen U ∧ IndLEShift 1 ↥(frontier U)} := by
    refine isBase_iff_forall_isNbhd.2 ⟨fun U hU => hU.1, fun x V hV => ?_⟩
    obtain ⟨U, hUn, hUV, hU1⟩ := h2' x V hV
    exact ⟨U, ⟨hUn.1, hU1⟩, hUn.2, hUV⟩
  have hLI : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 1 ↥(frontier U) := by
    intro A V hA hV hAV
    rcases isEmpty_or_nonempty X with hE | hN
    · refine ⟨∅, isOpen_empty, fun x _ => (hE.false x).elim, empty_subset _, ?_⟩
      intro A' V' _ _ _
      exact ⟨∅, isOpen_empty, fun y _ => (hE.false y.1).elim, empty_subset _, ⟨fun z => hE.false z.1.1⟩⟩
    obtain ⟨W, hW, Wi, hWi, hAW, -, hcl, hfr⟩ :=
      exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base hX hB hA hV.isClosed_compl
        (disjoint_compl_right_iff_subset.2 hAV)
    have hWV : W ⊆ V := fun x hx => by
      have := hcl (subset_closure hx)
      simpa using this
    refine ⟨W, hW, hAW, hWV, ?_⟩
    have hdim := i729_dim_frontier_le hX W Wi (fun i => (hWi i).2) hfr
    have hYL : IsLindelofSpace ↥(frontier W) := i729_isLindelofSpace_of_isClosed hX isClosed_frontier
    exact (Ind_le_iff _ 0).1 ((i729_Ind_le_zero_iff_dim hYL).2 hdim)
  have hIndLE : IndLargeLEShift (1 + 1) X := fun A V hA hV hAV => hLI A V hA hV hAV
  have := (Ind_le_iff X 1).2 hIndLE
  rwa [Nat.cast_one] at this

/-- Engelking 7.2.9. For a Lindelöf space `X`, the Menger-Urysohn dimension `ind X` equals `1`
exactly when the Brouwer-Čech dimension `Ind X` equals `1`. -/
theorem ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((1 : ℤ) : WithTop ℤ) ↔ Ind X = ((1 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hRS : RegularSpace X := (isRegularSpace_iff.1 hreg).2
  have hN : NormalSpace X := inferInstance
  have hIN : IsNormalSpace X := isNormalSpace_iff.2 ⟨ht1, hN⟩
  constructor
  · intro h
    have hle : Ind X ≤ ((1 : ℤ) : WithTop ℤ) := i729_Ind_le_one hX h.le
    have hne0 : Ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).2 e
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    have hneM1 : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (ind_eq_neg_one_iff X).2 ((Ind_eq_neg_one_iff X).1 e)
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    exact i729_eq_one _ (i729_Ind_ge X) hle hne0 hneM1
  · intro h
    have hle : ind X ≤ ((1 : ℤ) : WithTop ℤ) := (ind_le_Ind_of_isNormalSpace hIN).trans h.le
    have hne0 : ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).1 e
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    have hneM1 : ind X ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => by
      have h0 := (Ind_eq_neg_one_iff X).2 ((ind_eq_neg_one_iff X).1 e)
      rw [h] at h0
      have h0' := WithTop.coe_eq_coe.1 h0
      omega
    exact i729_eq_one _ (i729_ind_ge X) hle hne0 hneM1

end Engelking
