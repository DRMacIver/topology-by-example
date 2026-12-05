import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- A closed subspace of a normal space is normal (a closed embedding preserves normality). -/
private theorem isNormalSpace_closed_subtype_aux {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (F : Set X) (hF : IsClosed F) : IsNormalSpace ↥F := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  have := hT1
  have := hN
  exact isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Induction step: the Brouwer-Čech level `k` gives the Menger-Urysohn level `k` on normal spaces. -/
private theorem indLEShift_of_indLargeLEShift (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → IndLargeLEShift k X → IndLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ h
    exact h
  | succ k ih =>
    intro X _ hX h x V hV
    have hT1 : T1Space X := (isNormalSpace_iff.1 hX).1
    have hVo : IsOpen V := hV.1
    have hxV : x ∈ V := hV.2
    obtain ⟨U, hUo, hxU, hUV, hk⟩ :=
      h {x} V (isClosed_singleton) hVo (singleton_subset_iff.2 hxV)
    exact ⟨U, ⟨hUo, hxU (mem_singleton x)⟩, hUV, ih _ (isNormalSpace_closed_subtype_aux hX _ isClosed_frontier) hk⟩

/-- A level of `levelValue` is never below `-1`. -/
private theorem neg_one_le_levelValue_aux (P : ℕ → Prop) : ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Int.natCast_nonneg (Nat.find h)
    omega
  · exact le_top

/-- Engelking 7.1.2. On a normal space, the small inductive dimension `ind` is at most the
large inductive dimension `Ind`. -/
theorem ind_le_Ind_of_isNormalSpace {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    ind X ≤ Ind X := by
  by_cases htop : Ind X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  have hm1 : -1 ≤ m := by
    have h := neg_one_le_levelValue_aux (fun k => IndLargeLEShift k X)
    have h' : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := h
    rw [← hm] at h'
    exact WithTop.coe_le_coe.1 h'
  by_cases hneg : m = -1
  · have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 (by rw [← hm, hneg])
    have h1 : ind X = ((-1 : ℤ) : WithTop ℤ) := (ind_eq_neg_one_iff X).2 hE
    exact le_of_eq (h1.trans (by rw [← hm, hneg]))
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ m by omega)
    have hle : Ind X ≤ ((n : ℤ) : WithTop ℤ) := le_of_eq hm.symm
    exact le_trans ((ind_le_iff X n).2 (indLEShift_of_indLargeLEShift (n + 1) X hX
      ((Ind_le_iff X n).1 hle))) (le_of_eq hm)

end Engelking
