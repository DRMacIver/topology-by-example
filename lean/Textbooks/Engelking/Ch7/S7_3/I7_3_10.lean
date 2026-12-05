import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_9
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
open Set Topology
namespace Engelking

universe u

/-- A value `Ind X = p` (in `WithTop ℤ`) never lies below `-1`: the levels start at `0`. -/
private theorem neg_one_le_of_Ind_eq {X : Type u} [TopologicalSpace X] {p : ℤ}
    (hp : Ind X = (p : WithTop ℤ)) : -1 ≤ p := by
  classical
  unfold Ind levelValue at hp
  split_ifs at hp with h
  · have h' : ((Nat.find h : ℕ) : ℤ) - 1 = p := by exact_mod_cast hp
    have : (0 : ℤ) ≤ ((Nat.find h : ℕ) : ℤ) := Int.natCast_nonneg _
    omega
  · exact absurd hp (by simp)

/-- A piece of `X` with `Ind ≤ 0` is also a piece of any `V ⊇ X` with `Ind ≤ 0`: the subspace
`A ⊆ X` has the same topology as its image inside `V`. -/
private theorem ind_piece_le_zero {Z : Type u} [TopologicalSpace Z] {X V : Set Z} (hXV : X ⊆ V)
    (A : Set ↥X) (hA : Ind ↥A ≤ ((0 : ℤ) : WithTop ℤ)) :
    Ind ↥{t : ↥V | (t : Z) ∈ Subtype.val '' A} ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hf : IsEmbedding (fun a : A => ((a.1 : ↥X) : Z)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hg : IsEmbedding (fun t : {t : ↥V | (t : Z) ∈ Subtype.val '' A} => ((t.1 : ↥V) : Z)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hrf : Set.range (fun a : A => ((a.1 : ↥X) : Z)) = Subtype.val '' A := by
    ext z
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨a.1, a.2, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  have hrg : Set.range (fun t : {t : ↥V | (t : Z) ∈ Subtype.val '' A} => ((t.1 : ↥V) : Z)) =
      Subtype.val '' A := by
    ext z
    constructor
    · rintro ⟨t, rfl⟩
      exact t.2
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨⟨(x : Z), hXV x.2⟩, ⟨x, hx, rfl⟩⟩, rfl⟩
  have hE : Homeomorphic ↥A ↥{t : ↥V | (t : Z) ∈ Subtype.val '' A} :=
    homeomorphic_iff_nonempty.mpr ⟨hf.toHomeomorph.trans
      ((Homeomorph.setCongr (hrf.trans hrg.symm)).trans hg.toHomeomorph.symm)⟩
  rw [← Ind_eq_of_homeomorphic hE]
  exact hA

/-- The pieces of the cover of `X ∪ Y`, built from covers of `X` and `Y`, give the bound `n + m + 1`. -/
private theorem Ind_union_le_nat {Z : Type u} [TopologicalSpace Z] (hZ : IsMetrizable Z)
    (X Y : Set Z) (n m : ℕ) (hX : Ind ↥X ≤ ((n : ℤ) : WithTop ℤ))
    (hY : Ind ↥Y ≤ ((m : ℤ) : WithTop ℤ)) :
    Ind ↥(X ∪ Y) ≤ (((n + m + 1 : ℕ) : ℤ) : WithTop ℤ) := by
  obtain ⟨Zx, hZx, hZxI⟩ :=
    (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ X) n).1 hX
  obtain ⟨Zy, hZy, hZyI⟩ :=
    (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ Y) m).1 hY
  -- The pieces of `X ∪ Y`: first the `n + 1` pieces of `X`, then the `m + 1` pieces of `Y`.
  let S : Fin (n + m + 1 + 1) → Set Z := fun k =>
    if h : (k : ℕ) < n + 1 then Subtype.val '' Zx ⟨k, h⟩
    else Subtype.val '' Zy ⟨k - (n + 1), by have := k.isLt; omega⟩
  have hSX : ∀ i : Fin (n + 1), S ⟨i, by omega⟩ = Subtype.val '' Zx i := by
    intro i
    simp only [S, i.isLt, ↓reduceDIte]
  have hSY : ∀ j : Fin (m + 1), S ⟨n + 1 + j, by omega⟩ = Subtype.val '' Zy j := by
    intro j
    have hnot : ¬ (n + 1 + (j : ℕ)) < n + 1 := by omega
    simp only [S, hnot, ↓reduceDIte]
    congr 2
    exact Fin.ext (by simp)
  have hpiece : ∀ k : Fin (n + m + 1 + 1),
      Ind ↥{t : ↥(X ∪ Y) | (t : Z) ∈ S k} ≤ ((0 : ℤ) : WithTop ℤ) := by
    intro k
    by_cases h : (k : ℕ) < n + 1
    · have hS : S k = Subtype.val '' Zx ⟨k, h⟩ := by
        simp only [S, h, ↓reduceDIte]
      rw [hS]
      exact ind_piece_le_zero Set.subset_union_left _ (hZxI _)
    · have hS : S k = Subtype.val '' Zy ⟨k - (n + 1), by have := k.isLt; omega⟩ := by
        simp only [S, h, ↓reduceDIte]
      rw [hS]
      exact ind_piece_le_zero Set.subset_union_right _ (hZyI _)
  have hcover : (⋃ k : Fin (n + m + 1 + 1), {t : ↥(X ∪ Y) | (t : Z) ∈ S k}) = univ := by
    ext t
    simp only [mem_iUnion, Set.mem_ofPred_eq, mem_univ, iff_true]
    rcases t.2 with h | h
    · have hmem : (⟨(t : Z), h⟩ : ↥X) ∈ ⋃ i, Zx i := by
        rw [hZx]
        exact mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
      refine ⟨⟨i, by omega⟩, ?_⟩
      rw [hSX i]
      exact ⟨⟨(t : Z), h⟩, hi, rfl⟩
    · have hmem : (⟨(t : Z), h⟩ : ↥Y) ∈ ⋃ j, Zy j := by
        rw [hZy]
        exact mem_univ _
      obtain ⟨j, hj⟩ := mem_iUnion.1 hmem
      refine ⟨⟨n + 1 + j, by omega⟩, ?_⟩
      rw [hSY j]
      exact ⟨⟨(t : Z), h⟩, hj, rfl⟩
  exact (Ind_le_iff_exists_cover_Ind_subspace_le_zero (isMetrizable_subset hZ (X ∪ Y))
    (n + m + 1)).2 ⟨fun k => {t : ↥(X ∪ Y) | (t : Z) ∈ S k}, hcover, fun k => hpiece k⟩

/-- Engelking 7.3.10. In a metrizable space `Z`, for any two subspaces `X` and `Y`, the Brouwer-Čech dimension
of the union `X ∪ Y` (as a subspace) is at most the sum of the Brouwer-Čech dimensions of `X` and `Y`, plus one. -/
theorem Ind_union_le_Ind_add_Ind_add_one_of_isMetrizable {Z : Type u} [TopologicalSpace Z]
    (hZ : IsMetrizable Z) (X Y : Set Z) :
    Ind ↥(X ∪ Y) ≤ Ind ↥X + Ind ↥Y + 1 := by
  by_cases ha : Ind ↥X = ⊤
  · simp [ha]
  by_cases hb : Ind ↥Y = ⊤
  · simp [hb]
  obtain ⟨p, hp⟩ := WithTop.ne_top_iff_exists.1 ha
  obtain ⟨q, hq⟩ := WithTop.ne_top_iff_exists.1 hb
  rw [← hp, ← hq]
  have hp1 := neg_one_le_of_Ind_eq hp.symm
  have hq1 := neg_one_le_of_Ind_eq hq.symm
  by_cases hpe : p = -1
  · -- `X` is empty, so `X ∪ Y = Y`.
    have hXe : IsEmpty ↥X := (Ind_eq_neg_one_iff X).1 (by rw [← hp, hpe])
    have hXe' : X = ∅ := Set.isEmpty_coe_sort.1 hXe
    subst hXe'
    rw [Set.empty_union]
    have e : ((-1 : ℤ) : WithTop ℤ) + (q : WithTop ℤ) + 1 = (q : WithTop ℤ) := by
      norm_cast
      omega
    rw [hpe, e, ← hq]
  by_cases hqe : q = -1
  · have hYe : IsEmpty ↥Y := (Ind_eq_neg_one_iff Y).1 (by rw [← hq, hqe])
    have hYe' : Y = ∅ := Set.isEmpty_coe_sort.1 hYe
    subst hYe'
    rw [Set.union_empty]
    have e : (p : WithTop ℤ) + ((-1 : ℤ) : WithTop ℤ) + 1 = (p : WithTop ℤ) := by
      norm_cast
      omega
    rw [hqe, e, ← hp]
  have hp0 : 0 ≤ p := by omega
  have hq0 : 0 ≤ q := by omega
  have hX : Ind ↥X ≤ ((p.toNat : ℤ) : WithTop ℤ) := by
    rw [Int.toNat_of_nonneg hp0, ← hp]
  have hY : Ind ↥Y ≤ ((q.toNat : ℤ) : WithTop ℤ) := by
    rw [Int.toNat_of_nonneg hq0, ← hq]
  have key := Ind_union_le_nat hZ X Y p.toNat q.toNat hX hY
  have e : (((p.toNat + q.toNat + 1 : ℕ) : ℤ) : WithTop ℤ) = (p : WithTop ℤ) + (q : WithTop ℤ) + 1 := by
    have : ((p.toNat + q.toNat + 1 : ℕ) : ℤ) = p + q + 1 := by omega
    rw [this]
    norm_cast
  rw [← e]
  exact key

end Engelking
