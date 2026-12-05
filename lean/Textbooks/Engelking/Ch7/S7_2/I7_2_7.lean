import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_D_ind_base
import Engelking.Ch7.S7_1.I7_1_D_ind_homeo
import Engelking.Ch7.S7_2.I7_2_1
import Engelking.Ch7.S7_2.I7_2_5
import Engelking.Ch7.S7_2.I7_2_6
open Set Topology
namespace Engelking

universe u

/-- A closed subspace of a Lindelöf space is Lindelöf. -/
private lemma c727_lind_closed {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y)
    {F : Set Y} (hF : IsClosed F) : IsLindelofSpace ↥F := by
  obtain ⟨_, _⟩ := isLindelofSpace_iff_mathlib.1 hY
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, isLindelof_iff_lindelofSpace.1 hF.isLindelof⟩

/-- A Lindelöf space is normal. -/
private lemma c727_normal {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    IsNormalSpace Y := by
  obtain ⟨_, _⟩ := isLindelofSpace_iff_mathlib.1 hY
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- A Lindelöf space is regular. -/
private lemma c727_regular {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    IsRegularSpace Y :=
  isRegularSpace_iff_t3Space.2 (isLindelofSpace_iff_mathlib.1 hY).1

/-- `ind ≤ -1` forces the space to be empty. -/
private lemma c727_empty_of_ind_le {Y : Type u} [TopologicalSpace Y]
    (h : ind Y ≤ ((-1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  classical
  unfold ind levelValue at h
  split_ifs at h with hk
  · rw [WithTop.coe_le_coe] at h
    have h0 : Nat.find hk = 0 := by omega
    have := Nat.find_spec hk
    rw [h0] at this
    exact this
  · exact absurd h (by simp)

/-- An empty space has `dim ≤ m` for every `m ≥ -1`. -/
private lemma c727_dim_empty {Y : Type u} [TopologicalSpace Y] (hE : IsEmpty Y) (m : ℤ)
    (hm : -1 ≤ m) : dim Y ≤ (m : WithTop ℤ) :=
  ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hE)).le.trans (WithTop.coe_le_coe.2 hm)

/-- Nested subspaces `F ∩ G` viewed in either order are homeomorphic. -/
private def c727_homeo {Y : Type u} [TopologicalSpace Y] (S T : Set Y) :
    ↥{y : ↥S | y.1 ∈ T} ≃ₜ ↥{z : ↥T | z.1 ∈ S} where
  toFun x := ⟨⟨x.1.1, x.2⟩, x.1.2⟩
  invFun z := ⟨⟨z.1.1, z.2⟩, z.1.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_subtype_val.comp continuous_subtype_val
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_subtype_val.comp continuous_subtype_val

/-- The induction behind 7.2.7: on the level `n` of `ind`. -/
private lemma c727_main : ∀ n : ℕ, ∀ (Y : Type u) [TopologicalSpace Y], IsLindelofSpace Y →
    IndLEShift n Y → dim Y ≤ ((((n : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  intro n
  induction n with
  | zero =>
    intro Y _ _ hE
    exact c727_dim_empty hE _ (by omega)
  | succ n ih =>
    intro Y _ hY hInd
    by_cases hne : Nonempty Y
    swap
    · exact c727_dim_empty (not_nonempty_iff.1 hne) _ (by omega)
    have hreg := c727_regular hY
    have hind : ind Y ≤ ((n : ℤ) : WithTop ℤ) := (ind_le_iff Y n).2 hInd
    obtain ⟨B, hB, hBfr⟩ := (ind_le_iff_exists_base_frontier hreg n).1 hind
    have hcast : (((n + 1 : ℕ) : ℤ) - 1 : ℤ) = (n : ℤ) := by push_cast; ring
    rw [hcast]
    refine dim_le_of_separating_open_with_small_frontier (c727_normal hY) n ?_
    intro A C hA hC hAC
    obtain ⟨W, hWo, U, hUB, hAW, -, hWC, hfr⟩ :=
      exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base hY hB hA hC
        (Set.disjoint_iff_inter_eq_empty.2 hAC)
    refine ⟨W, hWo, hAW, hWC, ?_⟩
    have hFrW : IsLindelofSpace ↥(frontier W) := c727_lind_closed hY isClosed_frontier
    cases n with
    | zero =>
      -- every `Fr U_i` is empty, hence so is `Fr W`
      have hE : IsEmpty ↥(frontier W) := by
        refine ⟨fun x => ?_⟩
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr x.2)
        have h1 := hBfr (U i) (hUB i)
        have : IsEmpty ↥(frontier (U i)) := c727_empty_of_ind_le (by simpa using h1)
        exact this.elim ⟨x.1, hi⟩
      exact c727_dim_empty hE _ (by omega)
    | succ m =>
      have hcast2 : (((m + 1 : ℕ) : ℤ) - 1 : ℤ) = (m : ℤ) := by push_cast; ring
      rw [hcast2]
      let F : ℕ → Set ↥(frontier W) := fun j => {y | y.1 ∈ frontier (U j)}
      have hFc : ∀ j, IsClosed (F j) := fun j =>
        isClosed_frontier.preimage continuous_subtype_val
      refine dim_le_of_countable_closed_cover_of_normal (c727_normal hFrW) m F
        ⟨?_, hFc⟩ ?_
      · refine eq_univ_of_forall fun x => ?_
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr x.2)
        exact mem_iUnion.2 ⟨i, hi⟩
      · intro j
        have hLj : IsLindelofSpace ↥(F j) := c727_lind_closed hFrW (hFc j)
        have hregU : IsRegularSpace ↥(frontier (U j)) :=
          c727_regular (c727_lind_closed hY isClosed_frontier)
        have hindF : ind ↥(F j) ≤ ((m : ℤ) : WithTop ℤ) := by
          rw [ind_eq_of_homeomorphic (c727_regular hLj)
            (homeomorphic_iff_nonempty.2 ⟨c727_homeo (frontier W) (frontier (U j))⟩)]
          refine (ind_subspace_le_ind hregU _).trans ?_
          have h1 := hBfr (U j) (hUB j)
          rwa [hcast2] at h1
        have := ih ↥(F j) hLj ((ind_le_iff _ m).1 hindF)
        rwa [hcast2] at this

/-- Engelking 7.2.7. For every Lindelöf space `X`, the covering dimension `dim X` is at most the
Menger-Urysohn dimension `ind X`. -/
theorem dim_le_ind_of_isLindelofSpace {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) :
    dim X ≤ ind X := by
  classical
  by_cases hk : ∃ k : ℕ, IndLEShift k X
  · have hval : ind X = ((((Nat.find hk : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
      unfold ind levelValue
      split_ifs with h
      · rfl
      · exact absurd hk h
    rw [hval]
    exact c727_main _ X hX (Nat.find_spec hk)
  · have hval : ind X = ⊤ := by
      unfold ind levelValue
      split_ifs with h
      · exact absurd h hk
      · rfl
    rw [hval]
    exact le_top

end Engelking
