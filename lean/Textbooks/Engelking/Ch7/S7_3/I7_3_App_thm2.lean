import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

-- LOCAL DEF: `R` is an `m`-dimensional simplex, i.e. `R = a₀…a_m` for linearly independent points `a₀, …, a_m`
-- (the dimension-indexed form of `IsSimplex`, which is not in the glossary).
def IsSimplexOfDim {n : ℕ} (m : ℕ) (R : Set (Fin n → ℝ)) : Prop :=
  ∃ a : Fin (m + 1) → (Fin n → ℝ), IsLinIndepPoints a ∧ R = simplexSpan a

/-- Coefficients of an affinely independent family are determined by the point they combine to. -/
private lemma coeff_eq_of_lin {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {c d : Fin (m + 1) → ℝ} (hcd : ∑ j, c j • a j = ∑ j, d j • a j) (hs : ∑ j, c j = ∑ j, d j) :
    c = d := by
  funext j
  have h1 : ∑ i, (c i - d i) • a i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib, hcd, sub_self]
  have h2 : ∑ i, (c i - d i) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have h3 : c j - d j = 0 := ha (fun i => c i - d i) h1 h2 j
  linarith

/-- A vertex of a simplex is a point of it. -/
private lemma simplex_vertex_mem {n k : ℕ} (a : Fin (k + 1) → (Fin n → ℝ)) (i : Fin (k + 1)) :
    a i ∈ simplexSpan a :=
  ⟨fun j => if j = i then 1 else 0, by simp, fun j => by dsimp only; split_ifs <;> norm_num, by simp⟩

/-- Two presentations of the same simplex have the same vertices. -/
private lemma vertex_mem {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {a' : Fin (m' + 1) → (Fin n → ℝ)}
    (ha' : IsLinIndepPoints a') (hS : simplexSpan a = simplexSpan a') (i : Fin (m' + 1)) :
    ∃ j, a' i = a j := by
  obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (m + 1) → ℝ, (∑ j, t j = 1) ∧ (∀ j, 0 ≤ t j) ∧
      a' i = ∑ j, t j • a j := by
    have : a' i ∈ simplexSpan a := by rw [hS]; exact simplex_vertex_mem a' i
    exact this
  have hj : ∀ j, ∃ s : Fin (m' + 1) → ℝ, (∑ l, s l = 1) ∧ (∀ l, 0 ≤ s l) ∧
      a j = ∑ l, s l • a' l := by
    intro j
    have : a j ∈ simplexSpan a' := by rw [← hS]; exact simplex_vertex_mem a j
    exact this
  choose s hs1 hs0 hs using hj
  have h1 : ∑ l, (∑ j, t j * s j l) • a' l = ∑ j, t j • a j := by
    calc ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, ∑ j, t j • (s j l • a' l) := by
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [Finset.sum_smul]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [mul_smul]
      _ = ∑ j, ∑ l, t j • (s j l • a' l) := Finset.sum_comm
      _ = ∑ j, t j • a j := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [hs j, Finset.smul_sum]
  have key : ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, (if l = i then (1 : ℝ) else 0) • a' l := by
    rw [h1, ← ht]
    simp
  have hsumc : ∑ l, ∑ j, t j * s j l = 1 := by
    rw [Finset.sum_comm]
    have : ∀ j, ∑ l, t j * s j l = t j := fun j => by rw [← Finset.mul_sum, hs1 j, mul_one]
    simp only [this]
    exact ht1
  have hc := coeff_eq_of_lin ha' key (by rw [hsumc]; simp)
  have hci : ∑ j, t j * s j i = 1 := by
    have := congrFun hc i
    simpa using this
  have hsle : ∀ j, s j i ≤ 1 := fun j => by
    have : s j i ≤ ∑ l, s j l := Finset.single_le_sum (f := fun l => s j l) (fun l _ => hs0 j l) (Finset.mem_univ i)
    linarith [hs1 j]
  have hzero : ∑ j, t j * (1 - s j i) = 0 := by
    have : ∑ j, t j * (1 - s j i) = ∑ j, t j - ∑ j, t j * s j i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [this, ht1, hci, sub_self]
  have hnonneg : ∀ j ∈ Finset.univ, 0 ≤ t j * (1 - s j i) := fun j _ =>
    mul_nonneg (ht0 j) (by linarith [hsle j])
  have hterm := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).1 hzero
  obtain ⟨j0, _, hj0⟩ := Finset.exists_ne_zero_of_sum_ne_zero (show ∑ j, t j ≠ 0 by rw [ht1]; norm_num)
  have hsi : s j0 i = 1 := by
    have := hterm j0 (Finset.mem_univ j0)
    have h2 : 1 - s j0 i = 0 := (mul_eq_zero.1 this).resolve_left hj0
    linarith
  have hrest : ∑ l ∈ Finset.univ.erase i, s j0 l = 0 := by
    have := Finset.add_sum_erase Finset.univ (s j0) (Finset.mem_univ i)
    linarith [hs1 j0]
  have hz : ∀ l ∈ Finset.univ.erase i, s j0 l = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun l _ => hs0 j0 l)).1 hrest
  have hfin : ∑ l, s j0 l • a' l = a' i := by
    rw [Finset.sum_eq_single i]
    · rw [hsi, one_smul]
    · intro l _ hl
      rw [hz l (Finset.mem_erase.2 ⟨hl, Finset.mem_univ l⟩), zero_smul]
    · intro h; exact absurd (Finset.mem_univ i) h
  exact ⟨j0, hfin.symm.trans (hs j0).symm⟩

/-- A face of a simplex is convex. -/
private lemma face_convex {n : ℕ} {S F : Set (Fin n → ℝ)} (hF : IsFaceOf F S) : Convex ℝ F := by
  obtain ⟨_, _, _, _, _, _, _, hT⟩ := hF
  rw [hT, simplexSpan_eq_convexHull]
  exact convex_convexHull ℝ _

/-- A face of a simplex is the simplex spanned by some of its vertices. -/
private lemma face_form {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    ∃ (kk : ℕ) (h : Fin (kk + 1) → Fin (m + 1)), F = simplexSpan (a ∘ h) := by
  obtain ⟨m', a', ha', hS, kk, e, _, hT⟩ := hF
  choose g hg using vertex_mem ha' hS
  exact ⟨kk, g ∘ e, by rw [hT]; congr 1; funext k; exact hg (e k)⟩

/-- If a face is not contained in a convex set `G`, some vertex of the face lies outside `G`. -/
private lemma exists_vertex_outside {n m kk : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {h : Fin (kk + 1) → Fin (m + 1)} {F G : Set (Fin n → ℝ)} (hF : F = simplexSpan (a ∘ h))
    (hG : Convex ℝ G) (hnot : ¬ F ⊆ G) :
    ∃ j, a j ∈ F ∧ a j ∉ G := by
  by_contra hcon
  push Not at hcon
  apply hnot
  rw [hF, simplexSpan_eq_convexHull]
  refine convexHull_min ?_ hG
  rintro _ ⟨k, rfl⟩
  apply hcon (h k)
  rw [hF]
  exact simplex_vertex_mem (a ∘ h) k

/-- The barycentre of a face `F` (of the simplex with vertices `a`) has barycentric coordinates
`(k+1)⁻¹` at the vertices lying in `F`, and `0` at the others. -/
private lemma barycenter_coords {n m kk k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {h : Fin (kk + 1) → Fin (m + 1)} {F : Set (Fin n → ℝ)} (hF : F = simplexSpan (a ∘ h))
    {a'' : Fin (k + 1) → (Fin n → ℝ)} (ha'' : IsLinIndepPoints a'') (hFa : F = simplexSpan a'') :
    ∃ c : Fin (m + 1) → ℝ, barycenterOf a'' = ∑ j, c j • a j ∧ ∑ j, c j = 1 ∧
      ∀ j, (a j ∈ F → 0 < c j) ∧ (a j ∉ F → c j = 0) := by
  have hS : simplexSpan (a ∘ h) = simplexSpan a'' := hF.symm.trans hFa
  choose g hg using vertex_mem ha'' hS
  have hdir : ∀ j, a j ∈ F → ∃ i, h (g i) = j := by
    intro j hj
    rw [hFa] at hj
    obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (k + 1) → ℝ, (∑ i, t i = 1) ∧ (∀ i, 0 ≤ t i) ∧
        a j = ∑ i, t i • a'' i := hj
    by_contra hno
    push Not at hno
    have hrep : ∑ l, (∑ i, t i * (if h (g i) = l then (1 : ℝ) else 0)) • a l = a j := by
      rw [ht]
      simp only [Finset.sum_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [hg i]
      simp [mul_ite, ite_smul]
    have hd1 : ∑ l, ∑ i, t i * (if h (g i) = l then (1 : ℝ) else 0) = 1 := by
      rw [Finset.sum_comm]
      have : ∀ i, ∑ l, t i * (if h (g i) = l then (1 : ℝ) else 0) = t i := fun i => by
        rw [← Finset.mul_sum]; simp
      simp only [this]
      exact ht1
    have he1 : ∑ l, (if l = j then (1 : ℝ) else 0) = 1 := by simp
    have hEa : ∑ l, (if l = j then (1 : ℝ) else 0) • a l = a j := by simp
    have hde := coeff_eq_of_lin ha (hrep.trans hEa.symm) (hd1.trans he1.symm)
    have := congrFun hde j
    simp [hno] at this
  refine ⟨fun j => ∑ i, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0), ?_, ?_, ?_⟩
  · unfold barycenterOf
    simp only [hg, Function.comp_apply, Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [mul_ite, ite_smul]
  · have : ∀ i, ∑ j, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0) = ((k : ℝ) + 1)⁻¹ :=
      fun i => by rw [← Finset.mul_sum]; simp
    rw [Finset.sum_comm]
    simp only [this]
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    field_simp
  · intro j
    constructor
    · intro hj
      obtain ⟨i0, hi0⟩ := hdir j hj
      have hle : ((k : ℝ) + 1)⁻¹ * (if h (g i0) = j then (1 : ℝ) else 0) ≤
          ∑ i, ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0) :=
        Finset.single_le_sum (f := fun i => ((k : ℝ) + 1)⁻¹ * (if h (g i) = j then (1 : ℝ) else 0))
          (fun i _ => mul_nonneg (by positivity) (by split_ifs <;> norm_num)) (Finset.mem_univ i0)
      have hterm : ((k : ℝ) + 1)⁻¹ * (if h (g i0) = j then (1 : ℝ) else 0) = ((k : ℝ) + 1)⁻¹ := by
        simp [hi0]
      rw [hterm] at hle
      exact lt_of_lt_of_le (by positivity) hle
    · intro hjF
      apply Finset.sum_eq_zero
      intro i _
      by_cases hi : h (g i) = j
      · exfalso
        apply hjF
        rw [hFa, ← hi]
        have hv := simplex_vertex_mem a'' i
        rw [hg i] at hv
        exact hv
      · simp [hi]

/-- Engelking 7.3.App.thm2. The barycentres of the members of a strictly decreasing chain of faces of a simplex
are linearly independent. -/
theorem linIndep_barycenters_of_strictChain_faces {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (k : ℕ) (F : Fin (k + 1) → Set (Fin n → ℝ))
    (hF : ∀ i, IsFaceOf (F i) (simplexSpan a)) (hchain : ∀ i j, i < j → F j ⊂ F i)
    (b : Fin (k + 1) → (Fin n → ℝ)) (hb : ∀ i, IsBarycenterOfSimplex (F i) (b i)) :
    IsLinIndepPoints b := by
  have hcoord : ∀ i : Fin (k + 1), ∃ c : Fin (m + 1) → ℝ, b i = ∑ j, c j • a j ∧ ∑ j, c j = 1 ∧
      ∀ j, (a j ∈ F i → 0 < c j) ∧ (a j ∉ F i → c j = 0) := by
    intro i
    obtain ⟨kk, a'', ha'', hFa, hbi⟩ := hb i
    obtain ⟨kk', h, hFh⟩ := face_form (hF i)
    obtain ⟨c, hc1, hc2, hc3⟩ := barycenter_coords ha hFh ha'' hFa
    exact ⟨c, hbi.trans hc1, hc2, hc3⟩
  choose c hc_b hc_sum hc_pos using hcoord
  have hvert : ∀ i : Fin (k + 1), ∃ j, a j ∈ F i ∧ ∀ i', i < i' → a j ∉ F i' := by
    intro i
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    by_cases hlt : i.val < k
    · obtain ⟨i1, hi1⟩ : ∃ i1 : Fin (k + 1), i1.val = i.val + 1 := ⟨⟨i.val + 1, by omega⟩, rfl⟩
      have hlt1 : i < i1 := Fin.lt_def.2 (by omega)
      have hsub : ∀ i' : Fin (k + 1), i < i' → F i' ⊆ F i1 := by
        intro i' hi'
        rcases Nat.lt_or_ge i1.val i'.val with h2 | h2
        · exact (hchain i1 i' (Fin.lt_def.2 h2)).1
        · have heq : i' = i1 := Fin.ext (by have := Fin.lt_def.1 hi'; omega)
          subst heq
          exact subset_rfl
      obtain ⟨j, hj1, hj2⟩ := exists_vertex_outside hFh (face_convex (hF i1))
        (hchain i i1 hlt1).2
      exact ⟨j, hj1, fun i' hi' hmem => hj2 (hsub i' hi' hmem)⟩
    · refine ⟨h 0, ?_, fun i' hi' => ?_⟩
      · rw [hFh]
        exact simplex_vertex_mem (a ∘ h) 0
      · exfalso
        have h1 := Fin.lt_def.1 hi'
        have h2 := i'.isLt
        have h3 := i.isLt
        omega
  choose v hv1 hv2 using hvert
  intro μ hμ hμs
  have e : ∑ j, (∑ i, μ i * c i j) • a j = ∑ i, μ i • b i := by
    simp only [Finset.sum_smul, mul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hc_b i, Finset.smul_sum]
  have hs2 : ∑ j, ∑ i, μ i * c i j = 0 := by
    rw [Finset.sum_comm]
    have : ∀ i, ∑ j, μ i * c i j = μ i := fun i => by rw [← Finset.mul_sum, hc_sum i, mul_one]
    simp only [this]
    exact hμs
  have ht : ∀ j, ∑ i, μ i * c i j = 0 :=
    ha (fun j => ∑ i, μ i * c i j) (e.trans hμ) hs2
  have key : ∀ n : ℕ, ∀ i : Fin (k + 1), i.val = n → μ i = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro i hi
      have h1 := ht (v i)
      rw [Finset.sum_eq_single i] at h1
      · rcases mul_eq_zero.1 h1 with h2 | h2
        · exact h2
        · have := (hc_pos i (v i)).1 (hv1 i)
          linarith
      · intro l _ hl
        rcases lt_or_gt_of_ne hl with hlt | hgt
        · rw [ih l.val (by have := Fin.lt_def.1 hlt; omega) l rfl, zero_mul]
        · rw [(hc_pos l (v i)).2 (hv2 i l hgt), mul_zero]
      · intro h; exact absurd (Finset.mem_univ i) h
  intro i
  exact key _ i rfl

/-- A simplex spanned by points depends only on the set of those points. -/
private lemma simplexSpan_eq_of_range_eq {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (b : Fin (k + 1) → (Fin n → ℝ)) (h : Set.range a = Set.range b) : simplexSpan a = simplexSpan b := by
  rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull, h]

/-- The simplex spanned by a subfamily of the vertices lies in the simplex. -/
private lemma simplexSpan_comp_subset {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (h : Fin (k + 1) → Fin (m + 1)) : simplexSpan (a ∘ h) ⊆ simplexSpan a := by
  rw [simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨h i, rfl⟩

/-- A simplex has only finitely many faces. -/
private lemma faces_finite {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) :
    {F : Set (Fin n → ℝ) | IsFaceOf F (simplexSpan a)}.Finite := by
  refine Set.Finite.subset (Set.finite_range
    (fun V : Set (Fin (m + 1)) => convexHull ℝ (a '' V))) ?_
  rintro F hF
  obtain ⟨kk, h, hFh⟩ := face_form hF
  refine ⟨Set.range h, ?_⟩
  rw [hFh, simplexSpan_eq_convexHull, Set.range_comp]

/-- Linearly independent points are pairwise distinct. -/
private lemma inj_of_linIndep {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    Function.Injective a := by
  intro i j hij
  by_contra hne
  have h := ha (fun k => (if k = i then (1 : ℝ) else 0) - (if k = j then 1 else 0)) ?_ ?_ i
  · simp [hne] at h
  · simp [sub_smul, ite_smul, Finset.sum_sub_distrib, hij]
  · simp [Finset.sum_sub_distrib]

/-- Two presentations of one simplex have the same vertices. -/
private lemma range_eq_of_simplexSpan_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : Set.range a = Set.range a' := by
  apply Set.Subset.antisymm
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := vertex_mem ha hS.symm i
    exact ⟨j, hj.symm⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := vertex_mem ha' hS i
    exact ⟨j, hj.symm⟩

/-- The dimension of a simplex is determined by the simplex. -/
private lemma dim_eq_of_simplexSpan_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : m = m' := by
  have h := range_eq_of_simplexSpan_eq ha ha' hS
  have c1 := Nat.card_range_of_injective (inj_of_linIndep ha)
  have c2 := Nat.card_range_of_injective (inj_of_linIndep ha')
  rw [h] at c1
  rw [c1] at c2
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin] at c2
  omega

/-- A face of a simplex is contained in it. -/
private lemma isFaceOf_subset {n : ℕ} {T S : Set (Fin n → ℝ)} (h : IsFaceOf T S) : T ⊆ S := by
  obtain ⟨m3, a3, _, hS3, k3, e, _, hT3⟩ := h
  rw [hT3, hS3]
  exact simplexSpan_comp_subset a3 e

/-- A simplex is a face of itself. -/
private lemma isFaceOf_self {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    IsFaceOf (simplexSpan a) (simplexSpan a) :=
  ⟨m, a, ha, rfl, m, id, Function.injective_id, rfl⟩

/-- The vertices of a face `T` of `R` are vertices of `R`. -/
private lemma range_subset_of_isFaceOf {n k m : ℕ} {b : Fin (k + 1) → (Fin n → ℝ)}
    {b' : Fin (m + 1) → (Fin n → ℝ)} (hb : IsLinIndepPoints b) (_hb' : IsLinIndepPoints b')
    {T R : Set (Fin n → ℝ)} (hT : T = simplexSpan b) (hR : R = simplexSpan b')
    (hTR : IsFaceOf T R) : Set.range b ⊆ Set.range b' := by
  obtain ⟨m3, a3, ha3, hRa3, k3, e, _, hTe⟩ := hTR
  have hS1 : simplexSpan (a3 ∘ e) = simplexSpan b := hTe.symm.trans hT
  have hS2 : simplexSpan b' = simplexSpan a3 := hR.symm.trans hRa3
  rintro _ ⟨i, rfl⟩
  obtain ⟨j, hj⟩ := vertex_mem hb hS1 i
  obtain ⟨l, hl⟩ := vertex_mem ha3 hS2 (e j)
  exact ⟨l, by rw [hj]; exact hl.symm⟩

/-- A face is the convex hull of the vertices of the simplex lying in it. -/
private lemma face_eq_hull {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    F = convexHull ℝ (a '' {j | a j ∈ F}) := by
  obtain ⟨kk, h, hFh⟩ := face_form hF
  have hv : ∀ k, a (h k) ∈ F := fun k => by
    rw [hFh]; exact simplex_vertex_mem (a ∘ h) k
  have e1 : simplexSpan (a ∘ h) ⊆ convexHull ℝ (a '' {j | a j ∈ F}) := by
    rw [simplexSpan_eq_convexHull]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨k, rfl⟩
    exact subset_convexHull ℝ _ ⟨h k, hv k, rfl⟩
  refine Set.Subset.antisymm (hFh.subset.trans e1) (convexHull_min ?_ (face_convex hF))
  rintro _ ⟨j, hj, rfl⟩
  exact hj

/-- The barycentre of a face determines the face. -/
private lemma face_eq_of_barycenter_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {F G : Set (Fin n → ℝ)} (hF : IsFaceOf F (simplexSpan a)) (hG : IsFaceOf G (simplexSpan a))
    {p : Fin n → ℝ} (hpF : IsBarycenterOfSimplex F p) (hpG : IsBarycenterOfSimplex G p) : F = G := by
  obtain ⟨kF, aF, haF, hFa, hpF'⟩ := hpF
  obtain ⟨kG, aG, haG, hGa, hpG'⟩ := hpG
  obtain ⟨kk, h, hFh⟩ := face_form hF
  obtain ⟨kk', h', hGh⟩ := face_form hG
  obtain ⟨c, hc1, hc2, hc3⟩ := barycenter_coords ha hFh haF hFa
  obtain ⟨d, hd1, hd2, hd3⟩ := barycenter_coords ha hGh haG hGa
  have E2 : ∑ j, c j • a j = ∑ j, d j • a j :=
    hc1.symm.trans ((hpF'.symm.trans hpG').trans hd1)
  have hcd : c = d := coeff_eq_of_lin ha E2 (hc2.trans hd2.symm)
  have key : ∀ j, a j ∈ F ↔ a j ∈ G := by
    intro j
    have e1 : a j ∈ F ↔ 0 < c j := ⟨(hc3 j).1, fun hp => by
      by_contra hn; exact hp.ne' ((hc3 j).2 hn)⟩
    have e2 : a j ∈ G ↔ 0 < d j := ⟨(hd3 j).1, fun hp => by
      by_contra hn; exact hp.ne' ((hd3 j).2 hn)⟩
    rw [e1, e2, hcd]
  have hVeq : {j | a j ∈ F} = {j | a j ∈ G} := Set.ext key
  calc F = convexHull ℝ (a '' {j | a j ∈ F}) := face_eq_hull hF
    _ = convexHull ℝ (a '' {j | a j ∈ G}) := by rw [hVeq]
    _ = G := (face_eq_hull hG).symm

/-- A strictly decreasing chain of `k+1` faces of an `m`-simplex has `k ≤ m`, and if `k = m` its first
member is the whole simplex. -/
private lemma chain_length_top {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (_ha : IsLinIndepPoints a)
    (F : Fin (k + 1) → Set (Fin n → ℝ)) (hF : ∀ i, IsFaceOf (F i) (simplexSpan a))
    (hchain : ∀ i j, i < j → F j ⊂ F i) : k ≤ m ∧ (k = m → F 0 = simplexSpan a) := by
  classical
  let V : Fin (k + 1) → Finset (Fin (m + 1)) := fun i => Finset.univ.filter (fun j => a j ∈ F i)
  have hmemV : ∀ i j, j ∈ V i ↔ a j ∈ F i := fun i j => by simp [V]
  have hVlt : ∀ i j : Fin (k + 1), i < j → (V j).card < (V i).card := by
    intro i j hij
    apply Finset.card_lt_card
    rw [Finset.ssubset_iff_subset_ne]
    constructor
    · intro x hx
      exact (hmemV i x).2 ((hchain i j hij).1 ((hmemV j x).1 hx))
    · intro heq
      apply (hchain i j hij).ne
      have key : ∀ x, a x ∈ F j ↔ a x ∈ F i := fun x => by
        have h1 := hmemV j x
        have h2 := hmemV i x
        rw [heq] at h1
        exact h1.symm.trans h2
      have hset : {x | a x ∈ F i} = {x | a x ∈ F j} := Set.ext fun x => (key x).symm
      calc F j = convexHull ℝ (a '' {x | a x ∈ F j}) := face_eq_hull (hF j)
        _ = convexHull ℝ (a '' {x | a x ∈ F i}) := by rw [hset]
        _ = F i := (face_eq_hull (hF i)).symm
  have hpos : ∀ i, 0 < (V i).card := fun i => by
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    apply Finset.card_pos.2
    refine ⟨h 0, (hmemV i (h 0)).2 ?_⟩
    rw [hFh]
    exact simplex_vertex_mem (a ∘ h) 0
  have hdrop : ∀ d : ℕ, ∀ i : Fin (k + 1), i.val + d = k →
      d + (V (Fin.last k)).card ≤ (V i).card := by
    intro d
    induction d with
    | zero =>
      intro i hi
      have : i = Fin.last k := Fin.ext (by simp only [Fin.val_last]; omega)
      subst this
      simp
    | succ d ih =>
      intro i hi
      have hlt : i.val + 1 < k + 1 := by omega
      have h1 := ih ⟨i.val + 1, hlt⟩ (by show i.val + 1 + d = k; omega)
      have h2 := hVlt i ⟨i.val + 1, hlt⟩ (Fin.lt_def.2 (Nat.lt_succ_self _))
      omega
  have hlast := hpos (Fin.last k)
  have hV0 := hdrop k 0 (by simp)
  have hle : (V 0).card ≤ m + 1 := by
    have := Finset.card_le_univ (V 0)
    simpa using this
  refine ⟨by omega, fun hkm => ?_⟩
  have huniv : V 0 = Finset.univ := Finset.eq_univ_of_card _ (by simp; omega)
  have hall : ∀ j, a j ∈ F 0 := fun j => by
    have : j ∈ V 0 := by rw [huniv]; exact Finset.mem_univ j
    exact (hmemV 0 j).1 this
  rw [face_eq_hull (hF 0), simplexSpan_eq_convexHull]
  congr 1
  ext x
  constructor
  · rintro ⟨j, _, rfl⟩
    exact ⟨j, rfl⟩
  · rintro ⟨j, rfl⟩
    exact ⟨j, hall j, rfl⟩

/-- The barycentre of a simplex does not depend on the chosen vertices. -/
private lemma barycenterOf_eq_of_range_eq {n m : ℕ} {a a' : Fin (m + 1) → (Fin n → ℝ)}
    (_ha : Function.Injective a) (ha' : Function.Injective a') (hr : Set.range a = Set.range a') :
    barycenterOf a = barycenterOf a' := by
  have hmem : ∀ j, ∃ σ : Fin (m + 1), a σ = a' j := fun j => by
    have hj : a' j ∈ Set.range a := by rw [hr]; exact ⟨j, rfl⟩
    obtain ⟨σ, hσ⟩ := hj
    exact ⟨σ, hσ⟩
  choose σ hσ using hmem
  have hσinj : Function.Injective σ := fun i j hij => ha' (by rw [← hσ i, ← hσ j, hij])
  have hσbij : Function.Bijective σ := Finite.injective_iff_bijective.1 hσinj
  unfold barycenterOf
  simp only [← hσ]
  exact (Function.Bijective.sum_comp hσbij (fun j => ((m : ℝ) + 1)⁻¹ • a j)).symm

/-- The barycentre of a simplex `S = a₀…a_m` is `b(S)` computed from any presentation of `S`. -/
private lemma barycenter_of_simplex_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {p : Fin n → ℝ} (hp : IsBarycenterOfSimplex (simplexSpan a) p) : p = barycenterOf a := by
  obtain ⟨mm, a', ha', hS, hpa⟩ := hp
  obtain rfl := dim_eq_of_simplexSpan_eq ha ha' hS
  rw [hpa]
  exact barycenterOf_eq_of_range_eq (inj_of_linIndep ha') (inj_of_linIndep ha)
    (range_eq_of_simplexSpan_eq ha' ha hS.symm)

/-- A point of a face has barycentric coordinates vanishing at the vertices outside the face. -/
private lemma coeff_zero_of_mem_face {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {F : Set (Fin n → ℝ)} (hF : IsFaceOf F (simplexSpan a)) {p : Fin n → ℝ} (hp : p ∈ F)
    {c : Fin (m + 1) → ℝ} (hc : p = ∑ j, c j • a j) (hs : ∑ j, c j = 1) (j : Fin (m + 1))
    (hj : a j ∉ F) : c j = 0 := by
  obtain ⟨kk, h, hFh⟩ := face_form hF
  have hp' := hp
  rw [hFh] at hp'
  obtain ⟨t, ht1, ht0, ht⟩ := hp'
  let d : Fin (m + 1) → ℝ := fun l => ∑ k, if h k = l then t k else 0
  have hd : ∑ l, d l • a l = ∑ k, t k • a (h k) := by
    simp only [d, Finset.sum_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp [ite_smul]
  have hd1 : ∑ l, d l = 1 := by
    simp only [d]
    rw [Finset.sum_comm]
    simp [ht1]
  have hcd : c = d := coeff_eq_of_lin ha (hc.symm.trans (ht.trans hd.symm)) (hs.trans hd1.symm)
  have hd0 : d j = 0 := by
    simp only [d]
    refine Finset.sum_eq_zero fun k _ => ?_
    split_ifs with hkj
    · exfalso
      apply hj
      rw [← hkj, hFh]
      exact simplex_vertex_mem (a ∘ h) k
    · rfl
  exact (congrFun hcd j).trans hd0

/-- Engelking 7.3.App.thm2. Let `m ≥ 1`. In the barycentric subdivision of an `m`-simplex `S`, an `(m-1)`-simplex `T`
that lies in an `(m-1)`-dimensional face of `S` is a face of exactly one `m`-simplex of the subdivision. -/
theorem barycentricSubdivision_face_unique_of_subset_facet {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (hm : 1 ≤ m) (T : Set (Fin n → ℝ))
    (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) (hTdim : IsSimplexOfDim (m - 1) T)
    (hface : ∃ F : Set (Fin n → ℝ), IsFaceOf F (simplexSpan a) ∧ IsSimplexOfDim (m - 1) F ∧ T ⊆ F) :
    ∃! R : Set (Fin n → ℝ), IsBarycentricSubdivisionSimplex (simplexSpan a) R ∧
      IsSimplexOfDim m R ∧ IsFaceOf T R := by
  obtain ⟨m0, rfl⟩ : ∃ m0, m = m0 + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hTdim hface
  obtain ⟨kT, FT, bT, hFT, hchT, hbT, hTb⟩ := hT
  have hbl : IsLinIndepPoints bT :=
    linIndep_barycenters_of_strictChain_faces a ha kT FT hFT hchT bT hbT
  obtain ⟨aT, haT, hTaT⟩ := hTdim
  have hkT : kT = m0 := dim_eq_of_simplexSpan_eq hbl haT (hTb.symm.trans hTaT)
  subst kT
  obtain ⟨F0, hF0, hF0dim, hTF0⟩ := hface
  obtain ⟨aF, haF, hF0aF⟩ := hF0dim
  have hmemT : bT 0 ∈ T := by rw [hTb]; exact simplex_vertex_mem bT 0
  have hFT0ne : FT 0 ≠ simplexSpan a := by
    intro heq
    have hb0 : bT 0 = barycenterOf a :=
      barycenter_of_simplex_eq ha (by rw [← heq]; exact hbT 0)
    have hmemS : barycenterOf a ∈ F0 := by
      rw [← hb0]
      exact hTF0 hmemT
    have hex : ∃ j, a j ∉ F0 := by
      by_contra hcon
      push Not at hcon
      have hSF : simplexSpan a ⊆ F0 := by
        rw [simplexSpan_eq_convexHull]
        exact convexHull_min (by rintro _ ⟨j, rfl⟩; exact hcon j) (face_convex hF0)
      have heqF : F0 = simplexSpan a := Set.Subset.antisymm (isFaceOf_subset hF0) hSF
      have := dim_eq_of_simplexSpan_eq ha haF (heqF.symm.trans hF0aF)
      omega
    obtain ⟨j, hj⟩ := hex
    have hsum : ∑ _j : Fin (m0 + 1 + 1), (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹ = 1 := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      exact mul_inv_cancel₀ (by positivity)
    have hc := coeff_zero_of_mem_face (c := fun _ => (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹) ha hF0 hmemS rfl
      hsum j hj
    exact (by positivity : (((m0 + 1 : ℕ) : ℝ) + 1)⁻¹ ≠ 0) hc
  have hFT0sub : FT 0 ⊂ simplexSpan a :=
    ssubset_iff_subset_ne.2 ⟨isFaceOf_subset (hFT 0), hFT0ne⟩
  let FR : Fin (m0 + 1 + 1) → Set (Fin n → ℝ) := Fin.cons (simplexSpan a) FT
  let bR0 : Fin (m0 + 1 + 1) → (Fin n → ℝ) := Fin.cons (barycenterOf a) bT
  have hFRface : ∀ i, IsFaceOf (FR i) (simplexSpan a) := by
    intro i
    induction i using Fin.cases with
    | zero => exact isFaceOf_self ha
    | succ i' => exact hFT i'
  have hsub0 : ∀ j : Fin (m0 + 1), FT j ⊆ FT 0 := by
    intro j
    by_cases hj : j = 0
    · rw [hj]
    · exact (hchT 0 j (Fin.pos_iff_ne_zero.2 hj)).1
  have hFRch : ∀ i j : Fin (m0 + 1 + 1), i < j → FR j ⊂ FR i := by
    intro i j hij
    induction i using Fin.cases with
    | zero =>
      induction j using Fin.cases with
      | zero => exact absurd hij (lt_irrefl _)
      | succ j' =>
        show FT j' ⊂ simplexSpan a
        refine ssubset_iff_subset_ne.2 ⟨(hsub0 j').trans hFT0sub.subset, fun heq => ?_⟩
        exact hFT0ne (Set.Subset.antisymm (isFaceOf_subset (hFT 0))
          (by rw [← heq]; exact hsub0 j'))
    | succ i' =>
      induction j using Fin.cases with
      | zero => exact absurd hij (not_lt.2 (Fin.zero_le _))
      | succ j' => exact hchT i' j' (Fin.succ_lt_succ_iff.1 hij)
  have hbR0 : ∀ i, IsBarycenterOfSimplex (FR i) (bR0 i) := by
    intro i
    induction i using Fin.cases with
    | zero => exact ⟨m0 + 1, a, ha, rfl, rfl⟩
    | succ i' => exact hbT i'
  have hlinR0 : IsLinIndepPoints bR0 :=
    linIndep_barycenters_of_strictChain_faces a ha (m0 + 1) FR hFRface hFRch bR0 hbR0
  have hR0chain : IsBarycentricSubdivisionSimplex (simplexSpan a) (simplexSpan bR0) :=
    ⟨m0 + 1, FR, bR0, hFRface, hFRch, hbR0, rfl⟩
  have hTface : IsFaceOf T (simplexSpan bR0) :=
    ⟨m0 + 1, bR0, hlinR0, rfl, m0, Fin.succ, Fin.succ_injective _, by rw [hTb]; congr 1⟩
  refine ⟨simplexSpan bR0, ⟨hR0chain, ⟨bR0, hlinR0, rfl⟩, hTface⟩, ?_⟩
  rintro R' ⟨hR'ch, hR'dim, hR'face⟩
  obtain ⟨kR, GR, bR', hGR, hchR, hbR, hR'eq⟩ := hR'ch
  have hlinR' : IsLinIndepPoints bR' :=
    linIndep_barycenters_of_strictChain_faces a ha kR GR hGR hchR bR' hbR
  obtain ⟨aR, haR, hR'aR⟩ := hR'dim
  have hkR : kR = m0 + 1 := dim_eq_of_simplexSpan_eq hlinR' haR (hR'eq.symm.trans hR'aR)
  subst kR
  have hGR0 : GR 0 = simplexSpan a := (chain_length_top ha GR hGR hchR).2 rfl
  have hb0 : bR' 0 = barycenterOf a :=
    barycenter_of_simplex_eq ha (by rw [← hGR0]; exact hbR 0)
  have hTsub : Set.range bT ⊆ Set.range bR' :=
    range_subset_of_isFaceOf hbl hlinR' hTb hR'eq hR'face
  have hsub : Set.range bR0 ⊆ Set.range bR' := by
    rintro _ ⟨i, rfl⟩
    induction i using Fin.cases with
    | zero => exact ⟨0, hb0.trans rfl⟩
    | succ i' => exact hTsub ⟨i', rfl⟩
  have hcard : (Set.range bR').ncard ≤ (Set.range bR0).ncard := by
    rw [Set.ncard_range_of_injective (inj_of_linIndep hlinR'),
      Set.ncard_range_of_injective (inj_of_linIndep hlinR0)]
  have heq : Set.range bR0 = Set.range bR' := Set.eq_of_subset_of_ncard_le hsub hcard
  rw [hR'eq]
  exact simplexSpan_eq_of_range_eq bR' bR0 heq.symm


/-! ### Flags of vertex sets

A simplex of the barycentric subdivision is determined by the set of vertex sets (of `S = a₀…a_m`) of the faces
in its chain.  We call a nonempty family of nonempty vertex sets which is totally ordered by inclusion a *flag*. -/

/-- The barycentre of the face of `a₀…a_m` spanned by the vertices with indices in `V`. -/
private noncomputable def bc {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (V : Finset (Fin (m + 1))) :
    Fin n → ℝ :=
  ∑ j, (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) • a j

/-- The simplex spanned by the barycentres of the faces with vertex sets in `C`. -/
private noncomputable def hullOf {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (C : Finset (Finset (Fin (m + 1)))) : Set (Fin n → ℝ) :=
  convexHull ℝ (bc a '' ↑C)

/-- A nonempty family of nonempty vertex sets, totally ordered by inclusion. -/
private def IsFlag {m : ℕ} (C : Finset (Finset (Fin (m + 1)))) : Prop :=
  C.Nonempty ∧ (∀ V ∈ C, V.Nonempty) ∧ ∀ V ∈ C, ∀ W ∈ C, V ⊆ W ∨ W ⊆ V

private lemma cw_sum {m : ℕ} {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    ∑ j, (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) = 1 := by
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast hV.card_pos.ne')

private lemma bc_eq_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (V : Finset (Fin (m + 1))) :
    bc a V = ∑ j ∈ V, ((V.card : ℝ))⁻¹ • a j := by
  unfold bc
  simp only [ite_smul, zero_smul]
  rw [Finset.sum_ite_mem, Finset.univ_inter]

private lemma sum_bc {n m : ℕ} {ι : Type*} (s : Finset ι) (a : Fin (m + 1) → (Fin n → ℝ))
    (V : ι → Finset (Fin (m + 1))) (μ : ι → ℝ) :
    ∑ i ∈ s, μ i • bc a (V i) =
      ∑ j, (∑ i ∈ s, μ i * (if j ∈ V i then (((V i).card : ℝ))⁻¹ else 0)) • a j := by
  unfold bc
  simp only [Finset.smul_sum, Finset.sum_smul, smul_smul]
  exact Finset.sum_comm

private lemma linIndep_comp {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) : IsLinIndepPoints (a ∘ e) := by
  rw [isLinIndepPoints_iff_affineIndependent] at *
  exact ha.comp_embedding ⟨e, he⟩

private lemma vertex_mem_hull_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (V : Set (Fin (m + 1))) (j : Fin (m + 1)) : a j ∈ convexHull ℝ (a '' V) ↔ j ∈ V := by
  constructor
  · intro h
    rw [isLinIndepPoints_iff_affineIndependent] at ha
    exact (ha.mem_affineSpan_iff j V).1 (convexHull_subset_affineSpan _ h)
  · intro h
    exact subset_convexHull ℝ _ ⟨j, h, rfl⟩

private lemma bc_mem_hull {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {V : Finset (Fin (m + 1))}
    (hV : V.Nonempty) : bc a V ∈ convexHull ℝ (a '' ↑V) := by
  rw [bc_eq_sum]
  refine (convex_convexHull ℝ _).sum_mem (fun _ _ => by positivity) ?_
    (fun j hj => subset_convexHull ℝ _ ⟨j, hj, rfl⟩)
  rw [Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast hV.card_pos.ne')

private lemma bc_mem_simplex {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {V : Finset (Fin (m + 1))}
    (hV : V.Nonempty) : bc a V ∈ simplexSpan a := by
  rw [simplexSpan_eq_convexHull]
  exact convexHull_mono (by rintro _ ⟨j, _, rfl⟩; exact ⟨j, rfl⟩) (bc_mem_hull a hV)

private lemma hullOf_subset {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {C : Finset (Finset (Fin (m + 1)))}
    (hC : ∀ V ∈ C, V.Nonempty) : hullOf a C ⊆ simplexSpan a := by
  rw [simplexSpan_eq_convexHull]
  refine convexHull_min ?_ (convex_convexHull ℝ _)
  rintro _ ⟨V, hV, rfl⟩
  rw [← simplexSpan_eq_convexHull]
  exact bc_mem_simplex a (hC V hV)

/-- The face spanned by a nonempty set of vertices, and its barycentre. -/
private lemma face_of_finset {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    IsFaceOf (convexHull ℝ (a '' ↑V)) (simplexSpan a) ∧
      IsBarycenterOfSimplex (convexHull ℝ (a '' ↑V)) (bc a V) := by
  obtain ⟨k, hk⟩ : ∃ k, V.card = k + 1 := ⟨V.card - 1, by have := hV.card_pos; omega⟩
  have hlin : IsLinIndepPoints (a ∘ (V.orderEmbOfFin hk)) := linIndep_comp ha (V.orderEmbOfFin hk).injective
  have hS : convexHull ℝ (a '' ↑V) = simplexSpan (a ∘ (V.orderEmbOfFin hk)) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin]
  refine ⟨⟨m, a, ha, rfl, k, V.orderEmbOfFin hk, (V.orderEmbOfFin hk).injective, hS⟩, k, _, hlin, hS, ?_⟩
  have hsum := Finset.sum_map Finset.univ (V.orderEmbOfFin hk).toEmbedding
    (fun j => ((k : ℝ) + 1)⁻¹ • a j)
  rw [Finset.map_orderEmbOfFin_univ] at hsum
  rw [bc_eq_sum, barycenterOf, hk]
  push_cast
  rw [hsum]
  rfl

/-- In a flag, a set of smaller cardinality is contained in a set of larger cardinality. -/
private lemma flag_sub {m : ℕ} {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {V W : Finset (Fin (m + 1))}
    (hV : V ∈ C) (hW : W ∈ C) (hc : V.card ≤ W.card) : V ⊆ W := by
  rcases hC.2.2 V hV W hW with h | h
  · exact h
  · rw [Finset.eq_of_subset_of_card_le h hc]

private lemma flag_mono {m : ℕ} {C C' : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hsub : C' ⊆ C)
    (hne : C'.Nonempty) : IsFlag C' :=
  ⟨hne, fun V hV => hC.2.1 V (hsub hV), fun V hV W hW => hC.2.2 V (hsub hV) W (hsub hW)⟩

/-- A flag can be listed as a strictly decreasing chain. -/
private lemma chain_of_flag {m : ℕ} : ∀ (N : ℕ) (C : Finset (Finset (Fin (m + 1)))), C.card = N → IsFlag C →
    ∃ (k : ℕ) (W : Fin (k + 1) → Finset (Fin (m + 1))), (∀ i j, i < j → W j ⊂ W i) ∧
      Finset.univ.image W = C := by
  classical
  intro N
  induction N with
  | zero =>
    intro C hC hfl
    exact absurd (Finset.card_eq_zero.1 hC) hfl.1.ne_empty
  | succ N ih =>
    intro C hCc hfl
    obtain ⟨M, hM, hmax⟩ := C.exists_max_image Finset.card hfl.1
    have hlt : ∀ V ∈ C, V ≠ M → V ⊂ M := fun V hV hne =>
      Finset.ssubset_iff_subset_ne.2 ⟨flag_sub hfl hV hM (hmax V hV), hne⟩
    by_cases hE : C.erase M = ∅
    · refine ⟨0, fun _ => M, fun i j hij => absurd hij (by omega), ?_⟩
      have : C = {M} := by
        ext V
        constructor
        · intro hV
          by_contra hne
          have : V ∈ C.erase M := Finset.mem_erase.2 ⟨by simpa using hne, hV⟩
          rw [hE] at this
          simp at this
        · intro hV; rw [Finset.mem_singleton.1 hV]; exact hM
      rw [this]
      ext V; simp
    · have hne : (C.erase M).Nonempty := Finset.ne_empty_iff_nonempty.1 hE
      obtain ⟨k, W, hW, himg⟩ := ih (C.erase M) (by rw [Finset.card_erase_of_mem hM, hCc]; rfl)
        (flag_mono hfl (Finset.erase_subset _ _) hne)
      have hWC : ∀ i, W i ∈ C.erase M := fun i => by
        rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
      refine ⟨k + 1, Fin.cons M W, ?_, ?_⟩
      · intro i j hij
        induction i using Fin.cases with
        | zero =>
          induction j using Fin.cases with
          | zero => exact absurd hij (lt_irrefl _)
          | succ j' =>
            have h := Finset.mem_erase.1 (hWC j')
            exact hlt _ h.2 h.1
        | succ i' =>
          induction j using Fin.cases with
          | zero => exact absurd hij (not_lt.2 (Fin.zero_le _))
          | succ j' => exact hW i' j' (Fin.succ_lt_succ_iff.1 hij)
      · have : Finset.univ.image (Fin.cons M W : Fin (k + 1 + 1) → Finset (Fin (m + 1))) =
            insert M (Finset.univ.image W) := by
          ext V
          simp [Fin.exists_fin_succ, eq_comm]
        rw [this, himg, Finset.insert_erase hM]

/-- A flag yields a simplex of the barycentric subdivision. -/
private lemma flag_data {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) :
    ∃ (k : ℕ) (W : Fin (k + 1) → Finset (Fin (m + 1))), (∀ i j, i < j → W j ⊂ W i) ∧
      Finset.univ.image W = C ∧ IsLinIndepPoints (bc a ∘ W) ∧ hullOf a C = simplexSpan (bc a ∘ W) ∧
      IsBarycentricSubdivisionSimplex (simplexSpan a) (hullOf a C) ∧ C.card = k + 1 := by
  classical
  obtain ⟨k, W, hW, himg⟩ := chain_of_flag C.card C rfl hC
  have hWC : ∀ i, W i ∈ C := fun i => by
    rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hWne : ∀ i, (W i).Nonempty := fun i => hC.2.1 _ (hWC i)
  let F : Fin (k + 1) → Set (Fin n → ℝ) := fun i => convexHull ℝ (a '' ↑(W i))
  have hF : ∀ i, IsFaceOf (F i) (simplexSpan a) := fun i => (face_of_finset ha (hWne i)).1
  have hFb : ∀ i, IsBarycenterOfSimplex (F i) (bc a (W i)) := fun i => (face_of_finset ha (hWne i)).2
  have hFch : ∀ i j, i < j → F j ⊂ F i := by
    intro i j hij
    refine Set.ssubset_iff_subset_ne.2 ⟨convexHull_mono (Set.image_mono (by
      exact_mod_cast (hW i j hij).subset)), fun heq => ?_⟩
    obtain ⟨x, hxi, hxj⟩ := Finset.exists_of_ssubset (hW i j hij)
    have h1 : a x ∈ F i := (vertex_mem_hull_iff ha _ x).2 hxi
    rw [← heq] at h1
    exact hxj ((vertex_mem_hull_iff ha _ x).1 h1)
  have hlin : IsLinIndepPoints (bc a ∘ W) :=
    linIndep_barycenters_of_strictChain_faces a ha k F hF hFch (bc a ∘ W) hFb
  have hhull : hullOf a C = simplexSpan (bc a ∘ W) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, hullOf, ← himg, Finset.coe_image, Finset.coe_univ,
      Set.image_univ]
  have hinj : Function.Injective W := by
    intro i j hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact (hW i j h).ne hij.symm
    · exact (hW j i h).ne hij
  refine ⟨k, W, hW, himg, hlin, hhull, ⟨k, F, bc a ∘ W, hF, hFch, hFb, hhull⟩, ?_⟩
  rw [← himg, Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]

/-- Every simplex of the barycentric subdivision comes from a flag. -/
private lemma chain_data {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {T : Set (Fin n → ℝ)} (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) :
    ∃ C : Finset (Finset (Fin (m + 1))), IsFlag C ∧ T = hullOf a C := by
  classical
  obtain ⟨k, F, b, hF, hch, hb, rfl⟩ := hT
  let W : Fin (k + 1) → Finset (Fin (m + 1)) := fun i => Finset.univ.filter (fun j => a j ∈ F i)
  have hWF : ∀ i, F i = convexHull ℝ (a '' ↑(W i)) := fun i => by
    rw [face_eq_hull (hF i)]
    simp [W]
  have hWne : ∀ i, (W i).Nonempty := fun i => by
    obtain ⟨kk, h, hFh⟩ := face_form (hF i)
    refine ⟨h 0, ?_⟩
    simp only [W, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [hFh]
    exact simplex_vertex_mem (a ∘ h) 0
  have hbW : ∀ i, b i = bc a (W i) := fun i => by
    obtain ⟨kk, a1, ha1, hF1, hb1⟩ := hb i
    have h2 := (face_of_finset ha (hWne i)).2
    rw [← hWF i, hF1] at h2
    rw [hb1, barycenter_of_simplex_eq ha1 h2]
  have hsub : ∀ i j, i ≤ j → W j ⊆ W i := by
    intro i j hij x hx
    simp only [W, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rcases eq_or_lt_of_le hij with h | h
    · rw [h]; exact hx
    · exact (hch i j h).1 hx
  refine ⟨Finset.univ.image W, ⟨⟨W 0, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩, ?_, ?_⟩, ?_⟩
  · simp only [Finset.mem_image, Finset.mem_univ, true_and]
    rintro _ ⟨i, rfl⟩
    exact hWne i
  · simp only [Finset.mem_image, Finset.mem_univ, true_and]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    rcases le_total i j with h | h
    · exact Or.inr (hsub i j h)
    · exact Or.inl (hsub j i h)
  · have hb' : b = bc a ∘ W := funext hbW
    rw [simplexSpan_eq_convexHull, hb', Set.range_comp, hullOf, Finset.coe_image, Finset.coe_univ,
      Set.image_univ]

/-- A nonnegative combination of indicator functions of a family of nested sets has all its nonempty
upper level sets in the family. -/
private lemma level_of_comb {N : ℕ} {ι : Type*} [Fintype ι] (V : ι → Finset (Fin N))
    (hV : ∀ i i', V i ⊆ V i' ∨ V i' ⊆ V i) (w : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (lam : Fin N → ℝ) (hlam : ∀ j, lam j = ∑ i, if j ∈ V i then w i else 0)
    (t : ℝ) (ht : 0 < t) (hne : ∃ j, t ≤ lam j) :
    ∃ i, Finset.univ.filter (fun j => t ≤ lam j) = V i := by
  classical
  obtain ⟨j1, hj1⟩ := hne
  obtain ⟨j0, hj0U, hmin⟩ := (Finset.univ.filter (fun j => t ≤ lam j)).exists_min_image lam
    ⟨j1, by simpa using hj1⟩
  have hj0 : t ≤ lam j0 := by simpa using hj0U
  have hK : (Finset.univ.filter (fun i => j0 ∈ V i ∧ 0 < w i)).Nonempty := by
    by_contra hK
    rw [Finset.not_nonempty_iff_eq_empty, Finset.filter_eq_empty_iff] at hK
    have : lam j0 ≤ 0 := by
      rw [hlam j0]
      refine Finset.sum_nonpos fun i _ => ?_
      split_ifs with h
      · have := hK (Finset.mem_univ i)
        push Not at this
        exact this h
      · exact le_refl _
    linarith
  obtain ⟨i0, hi0K, hi0min⟩ := (Finset.univ.filter (fun i => j0 ∈ V i ∧ 0 < w i)).exists_min_image
    (fun i => (V i).card) hK
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi0K hi0min
  have hsub : ∀ i, j0 ∈ V i → 0 < w i → V i0 ⊆ V i := by
    intro i h1 h2
    rcases hV i0 i with h | h
    · exact h
    · rw [Finset.eq_of_subset_of_card_le h (hi0min i ⟨h1, h2⟩)]
  refine ⟨i0, ?_⟩
  ext l
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro hl
    by_contra hli0
    have hlt : lam l < lam j0 := by
      rw [hlam l, hlam j0]
      refine Finset.sum_lt_sum (fun i _ => ?_) ⟨i0, Finset.mem_univ _, ?_⟩
      · by_cases hli : l ∈ V i
        · rcases (hw i).lt_or_eq with hwi | hwi
          · have hj0i : j0 ∈ V i := by
              rcases hV i i0 with h | h
              · exact absurd (h hli) hli0
              · exact h hi0K.1
            simp [hli, hj0i]
          · rw [ite_eq_left hli, ← hwi]
            split_ifs <;> simp
        · rw [ite_eq_right hli]
          split_ifs
          · exact hw i
          · exact le_refl _
      · rw [ite_eq_right hli0, ite_eq_left hi0K.1]
        exact hi0K.2
    have := hmin l (by simpa using hl)
    linarith
  · intro hl
    refine le_trans hj0 ?_
    rw [hlam l, hlam j0]
    refine Finset.sum_le_sum fun i _ => ?_
    by_cases hj0i : j0 ∈ V i
    · rcases (hw i).lt_or_eq with hwi | hwi
      · have := hsub i hj0i hwi
        simp [hj0i, this hl]
      · rw [ite_eq_left hj0i, ← hwi]
        split_ifs <;> simp
    · rw [ite_eq_right hj0i]
      split_ifs
      · exact hw i
      · exact le_refl _

/-- Conversely, a nonnegative vector all of whose nonempty upper level sets lie in `C` is a nonnegative
combination of the barycentric coordinate vectors of members of `C`. -/
private lemma comb_of_level {N : ℕ} (C : Finset (Finset (Fin N))) :
    ∀ (s : ℕ) (lam : Fin N → ℝ), (Finset.univ.filter (fun j => 0 < lam j)).card = s →
    (∀ j, 0 ≤ lam j) →
    (∀ t : ℝ, 0 < t → (∃ j, t ≤ lam j) → Finset.univ.filter (fun j => t ≤ lam j) ∈ C) →
    ∃ ν : Finset (Fin N) → ℝ, (∀ V, 0 ≤ ν V) ∧
      ∀ j, lam j = ∑ V ∈ C, ν V * (if j ∈ V then ((V.card : ℝ))⁻¹ else 0) := by
  classical
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
  intro lam hs h0 hlev
  by_cases hpos : ∃ j, 0 < lam j
  · obtain ⟨j0, hj0W, hmin⟩ := (Finset.univ.filter (fun j => 0 < lam j)).exists_min_image lam
      (by obtain ⟨j, hj⟩ := hpos; exact ⟨j, by simpa using hj⟩)
    have hj0 : 0 < lam j0 := by simpa using hj0W
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hmin
    set t0 := lam j0 with ht0
    set W := Finset.univ.filter (fun j => t0 ≤ lam j) with hWdef
    have hWC : W ∈ C := hlev t0 hj0 ⟨j0, le_refl _⟩
    have hmemW : ∀ j, j ∈ W ↔ 0 < lam j := fun j => by
      simp only [hWdef, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun h => lt_of_lt_of_le hj0 h, fun h => hmin j h⟩
    have hWne : W.Nonempty := ⟨j0, (hmemW j0).2 hj0⟩
    let lam' : Fin N → ℝ := fun j => lam j - if j ∈ W then t0 else 0
    have h0' : ∀ j, 0 ≤ lam' j := fun j => by
      simp only [lam']
      split_ifs with h
      · have : t0 ≤ lam j := by simpa [hWdef] using h
        linarith
      · linarith [h0 j]
    have hzero : ∀ j, j ∉ W → lam j = 0 := fun j hj => by
      rw [hmemW] at hj
      linarith [h0 j]
    have hlt : (Finset.univ.filter (fun j => 0 < lam' j)).card < s := by
      rw [← hs]
      refine lt_of_le_of_lt (Finset.card_le_card (t := (Finset.univ.filter (fun j => 0 < lam j)).erase j0)
        ?_) ?_
      · intro j hj
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, lam'] at hj
        refine Finset.mem_erase.2 ⟨?_, ?_⟩
        · intro hjj
          rw [hjj, ite_eq_left ((hmemW j0).2 hj0)] at hj
          linarith
        · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
          split_ifs at hj with h
          · exact (hmemW j).1 h
          · linarith
      · exact Finset.card_erase_lt_of_mem hj0W
    have hlev' : ∀ t : ℝ, 0 < t → (∃ j, t ≤ lam' j) →
        Finset.univ.filter (fun j => t ≤ lam' j) ∈ C := by
      intro t ht hne
      have heq : ∀ j, t ≤ lam' j ↔ t + t0 ≤ lam j := fun j => by
        simp only [lam']
        split_ifs with h
        · constructor <;> intro <;> linarith
        · rw [hzero j h]
          constructor <;> intro <;> linarith
      have hf : Finset.univ.filter (fun j => t ≤ lam' j) = Finset.univ.filter (fun j => t + t0 ≤ lam j) := by
        ext j; simp [heq j]
      rw [hf]
      obtain ⟨j, hj⟩ := hne
      exact hlev (t + t0) (by linarith) ⟨j, (heq j).1 hj⟩
    obtain ⟨ν', hν'0, hν'⟩ := ih _ hlt lam' rfl h0' hlev'
    refine ⟨fun V => ν' V + if V = W then t0 * W.card else 0, fun V => ?_, fun j => ?_⟩
    · have := hν'0 V
      dsimp only
      split_ifs
      · positivity
      · linarith
    · have hWcard : (W.card : ℝ) ≠ 0 := by exact_mod_cast hWne.card_pos.ne'
      have e1 : lam j = lam' j + if j ∈ W then t0 else 0 := by simp only [lam']; ring
      rw [e1, hν' j]
      simp only [add_mul, Finset.sum_add_distrib, ite_mul, zero_mul]
      rw [Finset.sum_ite_eq' C W, ite_eq_left hWC]
      congr 1
      split_ifs
      · field_simp
      · simp
  · push Not at hpos
    refine ⟨fun _ => 0, fun _ => le_refl _, fun j => ?_⟩
    simp only [zero_mul, Finset.sum_const_zero]
    linarith [hpos j, h0 j]

/-- Coordinates of points of `hullOf a C`: every nonempty upper level set is in `C`. -/
private lemma level_of_mem {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {x : Fin n → ℝ} (hx : x ∈ hullOf a C)
    (lam : Fin (m + 1) → ℝ) (hl1 : ∑ j, lam j = 1) (hlx : x = ∑ j, lam j • a j)
    (t : ℝ) (ht : 0 < t) (hne : ∃ j, t ≤ lam j) :
    Finset.univ.filter (fun j => t ≤ lam j) ∈ C := by
  classical
  obtain ⟨k, W, hW, himg, -, hhull, -, -⟩ := flag_data ha hC
  rw [hhull] at hx
  obtain ⟨μ, hμ1, hμ0, hμx⟩ := hx
  have hWC : ∀ i, W i ∈ C := fun i => by
    rw [← himg]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have hx2 : x = ∑ j, (∑ i, μ i * (if j ∈ W i then (((W i).card : ℝ))⁻¹ else 0)) • a j := by
    rw [hμx, ← sum_bc]; rfl
  have hs2 : ∑ j, (∑ i, μ i * (if j ∈ W i then (((W i).card : ℝ))⁻¹ else 0)) = 1 := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, cw_sum (hC.2.1 _ (hWC _)), mul_one]
    exact hμ1
  have hcoef := coeff_eq_of_lin ha (hlx.symm.trans hx2) (hl1.trans hs2.symm)
  have hcomp : ∀ i i', W i ⊆ W i' ∨ W i' ⊆ W i := fun i i' => hC.2.2 _ (hWC i) _ (hWC i')
  obtain ⟨i, hi⟩ := level_of_comb W hcomp (fun i => μ i * (((W i).card : ℝ))⁻¹)
    (fun i => mul_nonneg (hμ0 i) (by positivity)) lam
    (fun j => by rw [congrFun hcoef j]; simp only [mul_ite, mul_zero]) t ht hne
  rw [hi]
  exact hWC i

/-- A point of the simplex all of whose nonempty upper level sets (of barycentric coordinates) lie in `C`
belongs to `hullOf a C`. -/
private lemma mem_of_level {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {C : Finset (Finset (Fin (m + 1)))}
    (hCne : ∀ V ∈ C, V.Nonempty) (lam : Fin (m + 1) → ℝ) (h0 : ∀ j, 0 ≤ lam j) (h1 : ∑ j, lam j = 1)
    (hlev : ∀ t : ℝ, 0 < t → (∃ j, t ≤ lam j) → Finset.univ.filter (fun j => t ≤ lam j) ∈ C) :
    ∑ j, lam j • a j ∈ hullOf a C := by
  classical
  obtain ⟨ν, hν0, hν⟩ := comb_of_level C _ lam rfl h0 hlev
  have hx : ∑ j, lam j • a j = ∑ V ∈ C, ν V • bc a (id V) := by
    rw [sum_bc]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hν j]
    rfl
  have hs : ∑ V ∈ C, ν V = 1 := by
    rw [← h1]
    simp only [hν]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun V hV => ?_
    rw [← Finset.mul_sum, cw_sum (hCne V hV), mul_one]
  rw [hx]
  exact (convex_convexHull ℝ _).sum_mem (fun V _ => hν0 V) hs
    (fun V hV => subset_convexHull ℝ _ ⟨V, hV, rfl⟩)

private lemma coords_of_mem {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {x : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) :
    ∃ lam : Fin (m + 1) → ℝ, (∀ j, 0 ≤ lam j) ∧ ∑ j, lam j = 1 ∧ x = ∑ j, lam j • a j := by
  obtain ⟨t, h1, h0, hx⟩ := hx
  exact ⟨t, h0, h1, hx⟩

private lemma hullOf_inter {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C D : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hD : IsFlag D) :
    hullOf a C ∩ hullOf a D = hullOf a (C ∩ D) := by
  classical
  apply Set.Subset.antisymm
  · rintro x ⟨hxC, hxD⟩
    obtain ⟨lam, h0, h1, hx⟩ := coords_of_mem (hullOf_subset a hC.2.1 hxC)
    rw [hx]
    refine mem_of_level a (fun V hV => hC.2.1 V (Finset.mem_inter.1 hV).1) lam h0 h1
      fun t ht hne => Finset.mem_inter.2 ⟨?_, ?_⟩
    · exact level_of_mem ha hC hxC lam h1 hx t ht hne
    · exact level_of_mem ha hD hxD lam h1 hx t ht hne
  · exact Set.subset_inter
      (convexHull_mono (Set.image_mono (by exact_mod_cast Finset.inter_subset_left)))
      (convexHull_mono (Set.image_mono (by exact_mod_cast Finset.inter_subset_right)))

/-- Every point of the simplex lies in some `hullOf a C`. -/
private lemma exists_flag_mem {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) {x : Fin n → ℝ}
    (hx : x ∈ simplexSpan a) : ∃ C : Finset (Finset (Fin (m + 1))), IsFlag C ∧ x ∈ hullOf a C := by
  classical
  obtain ⟨lam, h0, h1, rfl⟩ := coords_of_mem hx
  let C : Finset (Finset (Fin (m + 1))) := (Finset.univ.filter (fun j => 0 < lam j)).image
    (fun j => Finset.univ.filter (fun l => lam j ≤ lam l))
  have hpos : ∃ j, 0 < lam j := by
    by_contra h
    push Not at h
    have : ∑ j, lam j ≤ 0 := Finset.sum_nonpos fun j _ => h j
    linarith
  have hflag : IsFlag C := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨j, hj⟩ := hpos
      exact ⟨_, Finset.mem_image_of_mem _ (by simpa using hj)⟩
    · simp only [C, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
      rintro _ ⟨j, _, rfl⟩
      exact ⟨j, by simp⟩
    · simp only [C, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
      rintro _ ⟨j, _, rfl⟩ _ ⟨j', _, rfl⟩
      rcases le_total (lam j) (lam j') with h | h
      · right; intro l hl; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢; linarith
      · left; intro l hl; simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢; linarith
  refine ⟨C, hflag, mem_of_level a hflag.2.1 lam h0 h1 fun t ht hne => ?_⟩
  obtain ⟨j1, hj1⟩ := hne
  obtain ⟨j0, hj0U, hmin⟩ := (Finset.univ.filter (fun j => t ≤ lam j)).exists_min_image lam
    ⟨j1, by simpa using hj1⟩
  have hj0 : t ≤ lam j0 := by simpa using hj0U
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hmin
  have : Finset.univ.filter (fun j => t ≤ lam j) = Finset.univ.filter (fun l => lam j0 ≤ lam l) := by
    ext l
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => hmin l h, fun h => le_trans hj0 h⟩
  rw [this]
  exact Finset.mem_image_of_mem _ (by simp only [Finset.mem_filter, Finset.mem_univ, true_and]; linarith)

/-- `bc a` is injective on nonempty vertex sets. -/
private lemma bc_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V W : Finset (Fin (m + 1))} (hV : V.Nonempty) (hW : W.Nonempty) (h : bc a V = bc a W) : V = W := by
  have hc := coeff_eq_of_lin (c := fun j => if j ∈ V then ((V.card : ℝ))⁻¹ else 0)
    (d := fun j => if j ∈ W then ((W.card : ℝ))⁻¹ else 0) ha h ((cw_sum hV).trans (cw_sum hW).symm)
  ext j
  have hj := congrFun hc j
  have hVc : ((V.card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast hV.card_pos.ne')
  have hWc : ((W.card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast hW.card_pos.ne')
  by_cases h1 : j ∈ V <;> by_cases h2 : j ∈ W
  · simp [h1, h2]
  · rw [ite_eq_left h1, ite_eq_right h2] at hj; exact absurd hj hVc
  · rw [ite_eq_right h1, ite_eq_left h2] at hj; exact absurd hj.symm hWc
  · simp [h1, h2]

private lemma hullOf_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C D : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hD : IsFlag D) (h : hullOf a C = hullOf a D) :
    C = D := by
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  obtain ⟨k', W', -, himg', hlin', hhull', -, -⟩ := flag_data ha hD
  have hr := range_eq_of_simplexSpan_eq hlin hlin' (hhull.symm.trans (h.trans hhull'))
  have e1 : Set.range W = ↑C := by rw [← himg, Finset.coe_image, Finset.coe_univ, Set.image_univ]
  have e2 : Set.range W' = ↑D := by rw [← himg', Finset.coe_image, Finset.coe_univ, Set.image_univ]
  rw [Set.range_comp, Set.range_comp, e1, e2] at hr
  ext V
  constructor
  · intro hV
    obtain ⟨W0, hW0, he⟩ : bc a V ∈ bc a '' ↑D := by rw [← hr]; exact ⟨V, hV, rfl⟩
    rw [← bc_inj ha (hD.2.1 _ hW0) (hC.2.1 _ hV) he]
    exact hW0
  · intro hV
    obtain ⟨W0, hW0, he⟩ : bc a V ∈ bc a '' ↑C := by rw [hr]; exact ⟨V, hV, rfl⟩
    rw [← bc_inj ha (hC.2.1 _ hW0) (hD.2.1 _ hV) he]
    exact hW0

/-- The simplex of a nonempty subflag is a face. -/
private lemma sub_face {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C C' : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (hsub : C' ⊆ C) (hne : C'.Nonempty) :
    IsFaceOf (hullOf a C') (hullOf a C) := by
  classical
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  let E : Finset (Fin (k + 1)) := Finset.univ.filter (fun i => W i ∈ C')
  have hE : E.Nonempty := by
    obtain ⟨V, hV⟩ := hne
    have : V ∈ Finset.univ.image W := himg ▸ hsub hV
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 this
    exact ⟨i, by simpa [E] using hV⟩
  obtain ⟨k', hk'⟩ : ∃ k', E.card = k' + 1 := ⟨E.card - 1, by have := hE.card_pos; omega⟩
  refine ⟨k, bc a ∘ W, hlin, hhull, k', E.orderEmbOfFin hk', (E.orderEmbOfFin hk').injective, ?_⟩
  rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin, hullOf]
  congr 1
  ext p
  constructor
  · rintro ⟨V, hV, rfl⟩
    have : V ∈ Finset.univ.image W := himg ▸ hsub hV
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 this
    exact ⟨i, by simpa [E] using hV, rfl⟩
  · rintro ⟨i, hi, rfl⟩
    exact ⟨W i, by simpa [E] using hi, rfl⟩

/-- A face of the simplex of a flag is the simplex of a nonempty subflag. -/
private lemma face_sub {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (hullOf a C)) : ∃ C' ⊆ C, C'.Nonempty ∧ F = hullOf a C' := by
  classical
  obtain ⟨k, W, -, himg, hlin, hhull, -, -⟩ := flag_data ha hC
  obtain ⟨m3, a3, ha3, hS3, k3, e, -, hF3⟩ := hF
  have hr := range_eq_of_simplexSpan_eq ha3 hlin (hS3.symm.trans hhull)
  have e1 : Set.range W = ↑C := by rw [← himg, Finset.coe_image, Finset.coe_univ, Set.image_univ]
  rw [Set.range_comp, e1] at hr
  refine ⟨C.filter (fun V => bc a V ∈ Set.range (a3 ∘ e)), Finset.filter_subset _ _, ?_, ?_⟩
  · obtain ⟨V, hV, he⟩ : a3 (e 0) ∈ bc a '' ↑C := by rw [← hr]; exact ⟨e 0, rfl⟩
    exact ⟨V, Finset.mem_filter.2 ⟨hV, 0, he.symm⟩⟩
  · rw [hF3, simplexSpan_eq_convexHull, hullOf]
    congr 1
    ext p
    constructor
    · rintro ⟨l, rfl⟩
      obtain ⟨V, hV, he⟩ : a3 (e l) ∈ bc a '' ↑C := by rw [← hr]; exact ⟨e l, rfl⟩
      exact ⟨V, by simp only [Finset.coe_filter, Set.mem_ofPred_eq]; exact ⟨hV, l, he.symm⟩, he⟩
    · rintro ⟨V, hV, rfl⟩
      simp only [Finset.coe_filter, Set.mem_ofPred_eq] at hV
      exact hV.2

private lemma mem_P_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (T : Set (Fin n → ℝ)) :
    IsBarycentricSubdivisionSimplex (simplexSpan a) T ↔ ∃ C, IsFlag C ∧ T = hullOf a C := by
  constructor
  · exact chain_data ha
  · rintro ⟨C, hC, rfl⟩
    obtain ⟨-, -, -, -, -, -, h, -⟩ := flag_data ha hC
    exact h

private lemma dim_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C) (d : ℕ) :
    IsSimplexOfDim d (hullOf a C) ↔ C.card = d + 1 := by
  obtain ⟨k, W, -, -, hlin, hhull, -, hcard⟩ := flag_data ha hC
  constructor
  · rintro ⟨a', ha', h⟩
    rw [hcard, dim_eq_of_simplexSpan_eq hlin ha' (hhull.symm.trans h)]
  · intro h
    obtain rfl : k = d := by omega
    exact ⟨bc a ∘ W, hlin, hhull⟩

/-- Engelking 7.3.App.thm2. The family of all simplexes `b(S₀)b(S₁)…b(S_k)` built from chains of faces of a simplex
`S` is a simplicial subdivision of `S`. -/
theorem barycentricSubdivision_isSimplicialSubdivision {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) :
    IsSimplicialSubdivision (simplexSpan a)
      {T | IsBarycentricSubdivisionSimplex (simplexSpan a) T} := by
  classical
  refine ⟨⟨m, a, ha, rfl⟩, ?_, ?_, ?_, ?_, ?_⟩
  · -- finitely many flags
    refine (Set.finite_range (fun C : Finset (Finset (Fin (m + 1))) => hullOf a C)).subset ?_
    intro T hT
    obtain ⟨C, -, rfl⟩ := (mem_P_iff ha T).1 hT
    exact ⟨C, rfl⟩
  · intro T hT
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨k, W, -, -, hlin, hhull, -, -⟩ := flag_data ha hC
    exact ⟨k, bc a ∘ W, hlin, hhull⟩
  · -- the simplexes cover `S`
    apply Set.Subset.antisymm
    · rintro x ⟨T, hT, hxT⟩
      obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
      exact hullOf_subset a hC.2.1 hxT
    · intro x hx
      obtain ⟨C, hC, hxC⟩ := exists_flag_mem a hx
      exact ⟨hullOf a C, (mem_P_iff ha _).2 ⟨C, hC, rfl⟩, hxC⟩
  · -- two simplexes meet in a common face
    intro T hT T' hT'
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨D, hD, rfl⟩ := (mem_P_iff ha T').1 hT'
    rw [hullOf_inter ha hC hD]
    by_cases hCD : (C ∩ D).Nonempty
    · exact Or.inr ⟨sub_face ha hC Finset.inter_subset_left hCD,
        sub_face ha hD Finset.inter_subset_right hCD⟩
    · left
      rw [Finset.not_nonempty_iff_eq_empty] at hCD
      simp [hullOf, hCD]
  · -- faces of members are members
    intro T hT F hF
    obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
    obtain ⟨C', hsub, hne, rfl⟩ := face_sub ha hC hF
    exact (mem_P_iff ha _).2 ⟨C', flag_mono hC hsub hne, rfl⟩

/-- Adding a set to a flag. -/
private lemma flag_insert {m : ℕ} {C : Finset (Finset (Fin (m + 1)))} (hC : IsFlag C)
    {X : Finset (Fin (m + 1))} (hX : X.Nonempty) (hcomp : ∀ V ∈ C, V ⊆ X ∨ X ⊆ V) :
    IsFlag (insert X C) := by
  refine ⟨Finset.insert_nonempty _ _, ?_, ?_⟩
  · intro V hV
    rcases Finset.mem_insert.1 hV with rfl | hV
    · exact hX
    · exact hC.2.1 V hV
  · intro V hV W hW
    rcases Finset.mem_insert.1 hV with hVX | hV' <;> rcases Finset.mem_insert.1 hW with hWX | hW'
    · rw [hVX, hWX]; exact Or.inl subset_rfl
    · rw [hVX]; exact (hcomp W hW').symm
    · rw [hWX]; exact hcomp V hV'
    · exact hC.2.2 V hV' W hW'

/-- A flag of `m` sets in an `(m+1)`-element set containing the whole set extends to a flag of `m+1` sets in
exactly two ways. -/
private lemma two_extensions {m : ℕ} (C : Finset (Finset (Fin (m + 1)))) (hC : IsFlag C)
    (huniv : Finset.univ ∈ C) (hcard : C.card = m) :
    ∃ X₁ X₂ : Finset (Fin (m + 1)), X₁ ≠ X₂ ∧ X₁ ∉ C ∧ X₂ ∉ C ∧ IsFlag (insert X₁ C) ∧
      IsFlag (insert X₂ C) ∧ ∀ X, X ∉ C → IsFlag (insert X C) → X = X₁ ∨ X = X₂ := by
  classical
  have hcinj : ∀ V ∈ C, ∀ W ∈ C, V.card = W.card → V = W := fun V hV W hW h =>
    Finset.eq_of_subset_of_card_le (flag_sub hC hV hW h.le) h.ge
  set img := C.image Finset.card with himgdef
  have himg : img.card = m := by
    rw [Finset.card_image_of_injOn (fun V hV W hW h => hcinj V hV W hW h), hcard]
  have hrange : ∀ V ∈ C, 1 ≤ V.card ∧ V.card ≤ m + 1 := fun V hV =>
    ⟨(hC.2.1 V hV).card_pos, by simpa using Finset.card_le_univ V⟩
  have himgsub : img ⊆ Finset.Icc 1 (m + 1) := by
    intro c hc
    obtain ⟨V, hV, rfl⟩ := Finset.mem_image.1 hc
    exact Finset.mem_Icc.2 (hrange V hV)
  have htop : m + 1 ∈ img := Finset.mem_image.2 ⟨Finset.univ, huniv, by simp⟩
  -- the missing cardinality
  obtain ⟨s, hs1, hsm, hsimg⟩ : ∃ s, 1 ≤ s ∧ s ≤ m ∧ s ∉ img := by
    by_contra hcon
    push Not at hcon
    have : Finset.Icc 1 (m + 1) ⊆ img := by
      intro c hc
      rcases Finset.mem_Icc.1 hc with ⟨h1, h2⟩
      rcases Nat.lt_or_ge c (m + 1) with h | h
      · exact hcon c h1 (by omega)
      · rw [show c = m + 1 by omega]; exact htop
    have := Finset.card_le_card this
    rw [Nat.card_Icc, himg] at this
    omega
  have huniq : ∀ s', 1 ≤ s' → s' ≤ m + 1 → s' ∉ img → s' = s := by
    intro s' h1 h2 hs'
    by_contra hne
    have : img ⊆ ((Finset.Icc 1 (m + 1)).erase s).erase s' := by
      intro c hc
      refine Finset.mem_erase.2 ⟨fun h => hs' (h ▸ hc), Finset.mem_erase.2 ⟨fun h => hsimg (h ▸ hc),
        himgsub hc⟩⟩
    have := Finset.card_le_card this
    rw [Finset.card_erase_of_mem (Finset.mem_erase.2 ⟨hne, Finset.mem_Icc.2 ⟨h1, h2⟩⟩),
      Finset.card_erase_of_mem (Finset.mem_Icc.2 ⟨hs1, by omega⟩), Nat.card_Icc, himg] at this
    omega
  have hin : ∀ c, 1 ≤ c → c ≤ m + 1 → c ≠ s → ∃ V ∈ C, V.card = c := fun c h1 h2 hc => by
    by_contra hno
    exact hc (huniq c h1 h2 (fun h => hno (by simpa [himgdef] using h)))
  obtain ⟨A, hA, hAc⟩ := hin (s + 1) (by omega) (by omega) (by omega)
  have hAsup : ∀ V ∈ C, s < V.card → A ⊆ V := fun V hV h => flag_sub hC hA hV (by omega)
  obtain ⟨B, hBc, hBA, hBsub, hBX⟩ : ∃ B : Finset (Fin (m + 1)), B.card = s - 1 ∧ B ⊆ A ∧
      (∀ V ∈ C, V.card < s → V ⊆ B) ∧
      ∀ X : Finset (Fin (m + 1)), (∀ V ∈ C, V ⊆ X ∨ X ⊆ V) → X.card = s → B ⊆ X := by
    by_cases hs : s = 1
    · refine ⟨∅, by simp [hs], Finset.empty_subset _, fun V hV h => ?_, fun _ _ _ => Finset.empty_subset _⟩
      have := (hrange V hV).1
      omega
    · obtain ⟨B, hB, hBc⟩ := hin (s - 1) (by omega) (by omega) (by omega)
      refine ⟨B, hBc, flag_sub hC hB hA (by omega), fun V hV h => flag_sub hC hV hB (by omega),
        fun X hX hXc => ?_⟩
      rcases hX B hB with h | h
      · exact h
      · have := Finset.card_le_card h
        omega
  have hAB : (A \ B).card = 2 := by
    rw [Finset.card_sdiff_of_subset hBA, hAc, hBc]
    omega
  obtain ⟨u, v, huv, hABuv⟩ := Finset.card_eq_two.1 hAB
  have hu : u ∈ A ∧ u ∉ B := Finset.mem_sdiff.1 (by rw [hABuv]; simp)
  have hv : v ∈ A ∧ v ∉ B := Finset.mem_sdiff.1 (by rw [hABuv]; simp)
  -- a set of the missing cardinality between `B` and `A` extends the flag
  have hgood : ∀ X : Finset (Fin (m + 1)), B ⊆ X → X ⊆ A → X.card = s → X ∉ C ∧ IsFlag (insert X C) := by
    intro X hBX' hXA hXc
    refine ⟨fun hX => hsimg (Finset.mem_image.2 ⟨X, hX, hXc⟩), flag_insert hC
      (Finset.card_pos.1 (by omega)) fun V hV => ?_⟩
    have hVs : V.card ≠ s := fun h => hsimg (Finset.mem_image.2 ⟨V, hV, h⟩)
    rcases Nat.lt_or_gt_of_ne hVs with h | h
    · exact Or.inl ((hBsub V hV h).trans hBX')
    · exact Or.inr (hXA.trans (hAsup V hV h))
  have hcardins : ∀ w, w ∉ B → (insert w B).card = s := fun w hw => by
    rw [Finset.card_insert_of_notMem hw, hBc]
    omega
  obtain ⟨h1C, h1F⟩ := hgood (insert u B) (Finset.subset_insert _ _)
    (Finset.insert_subset hu.1 hBA) (hcardins u hu.2)
  obtain ⟨h2C, h2F⟩ := hgood (insert v B) (Finset.subset_insert _ _)
    (Finset.insert_subset hv.1 hBA) (hcardins v hv.2)
  refine ⟨insert u B, insert v B, ?_, h1C, h2C, h1F, h2F, ?_⟩
  · intro h
    have : u ∈ insert v B := h ▸ Finset.mem_insert_self u B
    rcases Finset.mem_insert.1 this with h' | h'
    · exact huv h'
    · exact hu.2 h'
  · intro X hXC hXF
    have hcomp : ∀ V ∈ C, V ⊆ X ∨ X ⊆ V := fun V hV =>
      hXF.2.2 V (Finset.mem_insert_of_mem hV) X (Finset.mem_insert_self _ _)
    have hXimg : X.card ∉ img := by
      intro h
      obtain ⟨V, hV, hVc⟩ := Finset.mem_image.1 h
      rcases hcomp V hV with h' | h'
      · exact hXC (Finset.eq_of_subset_of_card_le h' hVc.ge ▸ hV)
      · exact hXC ((Finset.eq_of_subset_of_card_le h' hVc.le).symm ▸ hV)
    have hXne : X.Nonempty := hXF.2.1 X (Finset.mem_insert_self _ _)
    have hXc : X.card = s := huniq _ hXne.card_pos (by simpa using Finset.card_le_univ X) hXimg
    have hBX' := hBX X hcomp hXc
    have hXA : X ⊆ A := by
      rcases hcomp A hA with h | h
      · have := Finset.card_le_card h
        omega
      · exact h
    have hXB : (X \ B).card = 1 := by
      rw [Finset.card_sdiff_of_subset hBX', hXc, hBc]
      omega
    obtain ⟨w, hw⟩ := Finset.card_eq_one.1 hXB
    have hwX : w ∈ X \ B := by rw [hw]; exact Finset.mem_singleton_self w
    have hXeq : X = insert w B := by
      ext y
      constructor
      · intro hy
        by_cases hyB : y ∈ B
        · exact Finset.mem_insert_of_mem hyB
        · have : y ∈ X \ B := Finset.mem_sdiff.2 ⟨hy, hyB⟩
          rw [hw] at this
          rw [Finset.mem_singleton.1 this]
          exact Finset.mem_insert_self _ _
      · intro hy
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact (Finset.mem_sdiff.1 hwX).1
        · exact hBX' hy
    have hwAB : w ∈ A \ B := Finset.mem_sdiff.2 ⟨hXA (Finset.mem_sdiff.1 hwX).1, (Finset.mem_sdiff.1 hwX).2⟩
    rw [hABuv] at hwAB
    rcases Finset.mem_insert.1 hwAB with rfl | hw'
    · exact Or.inl hXeq
    · rw [Finset.mem_singleton.1 hw'] at hXeq
      exact Or.inr hXeq

/-- Engelking 7.3.App.thm2. Let `m ≥ 1`. In the barycentric subdivision of an `m`-simplex `S`, an `(m-1)`-simplex `T`
that is not contained in any `(m-1)`-dimensional face of `S` is a face of exactly two `m`-simplexes of the subdivision. -/
theorem barycentricSubdivision_face_two_of_not_subset_facet {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (hm : 1 ≤ m) (T : Set (Fin n → ℝ))
    (hT : IsBarycentricSubdivisionSimplex (simplexSpan a) T) (hTdim : IsSimplexOfDim (m - 1) T)
    (hnot : ¬ ∃ F : Set (Fin n → ℝ), IsFaceOf F (simplexSpan a) ∧ IsSimplexOfDim (m - 1) F ∧ T ⊆ F) :
    ∃ R₁ R₂ : Set (Fin n → ℝ), R₁ ≠ R₂ ∧
      (IsBarycentricSubdivisionSimplex (simplexSpan a) R₁ ∧ IsSimplexOfDim m R₁ ∧ IsFaceOf T R₁) ∧
      (IsBarycentricSubdivisionSimplex (simplexSpan a) R₂ ∧ IsSimplexOfDim m R₂ ∧ IsFaceOf T R₂) ∧
      ∀ R : Set (Fin n → ℝ), IsBarycentricSubdivisionSimplex (simplexSpan a) R → IsSimplexOfDim m R →
        IsFaceOf T R → R = R₁ ∨ R = R₂ := by
  classical
  obtain ⟨m0, rfl⟩ : ∃ m0, m = m0 + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at hTdim hnot
  obtain ⟨C, hC, rfl⟩ := (mem_P_iff ha T).1 hT
  have hCcard : C.card = m0 + 1 := (dim_iff ha hC m0).1 hTdim
  -- the chain of `T` starts with `S` itself, since `T` lies in no facet
  have huniv : Finset.univ ∈ C := by
    by_contra hu
    obtain ⟨M, hM, hmax⟩ := C.exists_max_image Finset.card hC.1
    have hMne : M ≠ Finset.univ := fun h => hu (h ▸ hM)
    obtain ⟨j, hj⟩ : ∃ j, j ∉ M := by
      by_contra h
      push Not at h
      exact hMne (Finset.eq_univ_iff_forall.2 h)
    apply hnot
    refine ⟨simplexSpan (a ∘ j.succAbove),
      ⟨m0 + 1, a, ha, rfl, m0, j.succAbove, Fin.succAbove_right_injective, rfl⟩,
      ⟨a ∘ j.succAbove, linIndep_comp ha Fin.succAbove_right_injective, rfl⟩, ?_⟩
    rw [simplexSpan_eq_convexHull, Set.range_comp, Fin.range_succAbove]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨V, hV, rfl⟩
    refine convexHull_mono (Set.image_mono ?_) (bc_mem_hull a (hC.2.1 V hV))
    intro l hl hlj
    apply hj
    rw [← Set.mem_singleton_iff.1 hlj]
    exact flag_sub hC hV hM (hmax V hV) hl
  obtain ⟨X₁, X₂, h12, h1C, h2C, h1F, h2F, huniq⟩ := two_extensions C hC huniv hCcard
  have hR : ∀ X, X ∉ C → IsFlag (insert X C) →
      IsBarycentricSubdivisionSimplex (simplexSpan a) (hullOf a (insert X C)) ∧
      IsSimplexOfDim (m0 + 1) (hullOf a (insert X C)) ∧ IsFaceOf (hullOf a C) (hullOf a (insert X C)) :=
    fun X hX hF => ⟨(mem_P_iff ha _).2 ⟨_, hF, rfl⟩,
      (dim_iff ha hF _).2 (by rw [Finset.card_insert_of_notMem hX, hCcard]),
      sub_face ha hF (Finset.subset_insert _ _) hC.1⟩
  refine ⟨hullOf a (insert X₁ C), hullOf a (insert X₂ C), ?_, hR X₁ h1C h1F, hR X₂ h2C h2F, ?_⟩
  · intro h
    have h' := hullOf_inj ha h1F h2F h
    have hx : X₁ ∈ insert X₂ C := h' ▸ Finset.mem_insert_self X₁ C
    rcases Finset.mem_insert.1 hx with h'' | h''
    · exact h12 h''
    · exact h1C h''
  · intro R hRP hRdim hTR
    obtain ⟨D, hD, rfl⟩ := (mem_P_iff ha R).1 hRP
    have hDcard : D.card = m0 + 1 + 1 := (dim_iff ha hD _).1 hRdim
    obtain ⟨C', hC'sub, hC'ne, hCC'⟩ := face_sub ha hD hTR
    have hCeq : C = C' := hullOf_inj ha hC (flag_mono hD hC'sub hC'ne) hCC'
    rw [← hCeq] at hC'sub
    have hdiff : (D \ C).card = 1 := by
      rw [Finset.card_sdiff_of_subset hC'sub, hDcard, hCcard]
      omega
    obtain ⟨X, hX⟩ := Finset.card_eq_one.1 hdiff
    have hXD : X ∈ D \ C := hX ▸ Finset.mem_singleton_self X
    have hDeq : D = insert X C := by
      ext V
      constructor
      · intro hV
        by_cases hVC : V ∈ C
        · exact Finset.mem_insert_of_mem hVC
        · have : V ∈ D \ C := Finset.mem_sdiff.2 ⟨hV, hVC⟩
          rw [hX, Finset.mem_singleton] at this
          rw [this]
          exact Finset.mem_insert_self _ _
      · intro hV
        rcases Finset.mem_insert.1 hV with hVX | hV'
        · rw [hVX]; exact (Finset.mem_sdiff.1 hXD).1
        · exact hC'sub hV'
    rw [hDeq] at hD ⊢
    rcases huniq X (Finset.mem_sdiff.1 hXD).2 hD with h | h
    · rw [h]; exact Or.inl rfl
    · rw [h]; exact Or.inr rfl

end Engelking
