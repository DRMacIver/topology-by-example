import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_App_thm2
open Set Topology
namespace Engelking

universe u

/-! ### Combinatorial model of the iterated barycentric subdivision

A top-dimensional simplex of the barycentric subdivision of the simplex with vertices `a 0, …, a (k-1)` is
described by a full chain `T 0 ⊋ T 1 ⊋ … ⊋ T (k-1)` of index sets (`T i` has `k - i` elements); its vertices
are the barycentres `cen a (T i)`. Iterating gives `TopL l a`, the vertex sets of the top-dimensional simplexes
of the `l`-th subdivision. -/

/-- Barycentre of the vertices `a u`, `u ∈ t`. -/
private noncomputable def cen {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (t : Finset (Fin k)) : Fin n → ℝ :=
  ((t.card : ℝ)⁻¹) • ∑ u ∈ t, a u

/-- Full decreasing chains of subsets of `Fin k`. -/
private def FC (k : ℕ) : Finset (Fin k → Finset (Fin k)) :=
  Finset.univ.filter (fun T => (∀ i, (T i).card = k - i) ∧ ∀ i j, i ≤ j → T j ⊆ T i)

/-- Vertex sets of the top-dimensional simplexes of the `l`-th barycentric subdivision. -/
private noncomputable def TopL {n : ℕ} : ℕ → {k : ℕ} → (Fin k → (Fin n → ℝ)) → Finset (Finset (Fin n → ℝ))
  | 0, _, a => {Finset.univ.image a}
  | l + 1, k, a => (FC k).biUnion (fun T => TopL l (fun i => cen a (T i)))

private lemma mem_FC {k : ℕ} {T : Fin k → Finset (Fin k)} :
    T ∈ FC k ↔ (∀ i, (T i).card = k - i) ∧ ∀ i j, i ≤ j → T j ⊆ T i := by
  simp [FC]

/-! ### Affine independence in coefficient form -/

private lemma lin_of_aff {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    (t : Fin k → ℝ) (h1 : ∑ i, t i • a i = 0) (h2 : ∑ i, t i = 0) : ∀ i, t i = 0 := by
  rw [affineIndependent_iff_of_fintype] at ha
  intro i
  refine ha t h2 ?_ i
  rw [Finset.weightedVSub_eq_linear_combination _ h2]
  exact h1

private lemma aff_of_lin {n k : ℕ} {a : Fin k → (Fin n → ℝ)}
    (h : ∀ t : Fin k → ℝ, ∑ i, t i • a i = 0 → ∑ i, t i = 0 → ∀ i, t i = 0) : AffineIndependent ℝ a := by
  rw [affineIndependent_iff_of_fintype]
  intro w hw1 hw2 i
  have hw2' := hw2
  rw [Finset.weightedVSub_eq_linear_combination _ hw1] at hw2'
  exact h w hw2' hw1 i

private lemma coeff_unique {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {c d : Fin k → ℝ} (hcd : ∑ j, c j • a j = ∑ j, d j • a j) (hs : ∑ j, c j = ∑ j, d j) : c = d := by
  funext j
  have h1 : ∑ i, (c i - d i) • a i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib, hcd, sub_self]
  have h2 : ∑ i, (c i - d i) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have h3 : c j - d j = 0 := lin_of_aff ha (fun i => c i - d i) h1 h2 j
  linarith

/-! ### Convex combinations -/

/-- `x` is a convex combination of the points `a u`. -/
private def InH {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (x : Fin n → ℝ) : Prop :=
  ∃ t : Fin k → ℝ, (∀ u, 0 ≤ t u) ∧ ∑ u, t u = 1 ∧ x = ∑ u, t u • a u

private lemma InH_trans {n k k' : ℕ} {a : Fin k → (Fin n → ℝ)} {b : Fin k' → (Fin n → ℝ)}
    (hb : ∀ j, InH a (b j)) {x : Fin n → ℝ} (hx : InH b x) : InH a x := by
  choose s hs0 hs1 hs using hb
  obtain ⟨t, ht0, ht1, rfl⟩ := hx
  refine ⟨fun u => ∑ j, t j * s j u, fun u => Finset.sum_nonneg fun j _ => mul_nonneg (ht0 j) (hs0 j u),
    ?_, ?_⟩
  · rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hs1, mul_one, ht1]
  · simp only [hs, Finset.smul_sum, Finset.sum_smul, smul_smul]
    exact Finset.sum_comm

private lemma InH_vertex {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (u : Fin k) : InH a (a u) :=
  ⟨fun j => if j = u then 1 else 0, fun j => by by_cases h : j = u <;> simp [h], by simp, by simp⟩

private lemma InH_iff_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (x : Fin n → ℝ) :
    InH a x ↔ x ∈ simplexSpan a := by
  constructor
  · rintro ⟨t, h0, h1, h⟩; exact ⟨t, h1, h0, h⟩
  · rintro ⟨t, h1, h0, h⟩; exact ⟨t, h0, h1, h⟩

private lemma cen_eq {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (t : Finset (Fin k)) :
    cen a t = ∑ u, (if u ∈ t then ((t.card : ℝ))⁻¹ else 0) • a u := by
  unfold cen
  simp only [ite_smul, zero_smul]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.smul_sum]

private lemma cw_sum {k : ℕ} {t : Finset (Fin k)} (ht : t.Nonempty) :
    ∑ u, (if u ∈ t then ((t.card : ℝ))⁻¹ else 0) = 1 := by
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast ht.card_pos.ne')

private lemma sum_cen {n k : ℕ} {ι : Type*} (s : Finset ι) (a : Fin k → (Fin n → ℝ))
    (T : ι → Finset (Fin k)) (w : ι → ℝ) :
    ∑ i ∈ s, w i • cen a (T i) =
      ∑ u, (∑ i ∈ s, w i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0)) • a u := by
  simp only [cen_eq, Finset.smul_sum, Finset.sum_smul, smul_smul]
  exact Finset.sum_comm

private lemma cen_InH {n k : ℕ} (a : Fin k → (Fin n → ℝ)) {t : Finset (Fin k)} (ht : t.Nonempty) :
    InH a (cen a t) :=
  ⟨_, fun u => by split_ifs <;> positivity, cw_sum ht, cen_eq a t⟩

/-! ### Basic facts about full chains -/

private lemma FC_nonempty {k : ℕ} {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (i : Fin k) :
    (T i).Nonempty := by
  rw [mem_FC] at hT
  apply Finset.card_pos.1
  rw [hT.1 i]
  omega

/-- Each `T i` has an element lying in no later `T j`. -/
private lemma FC_exists_last {k : ℕ} {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (i : Fin k) :
    ∃ x ∈ T i, ∀ j, i < j → x ∉ T j := by
  have hT' := hT
  rw [mem_FC] at hT'
  by_cases hi : i.val + 1 < k
  · let i' : Fin k := ⟨i.val + 1, hi⟩
    have hc : (T i').card < (T i).card := by rw [hT'.1, hT'.1]; simp only [i']; omega
    obtain ⟨x, hx, hx'⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
    refine ⟨x, hx, fun j hj hxj => hx' (hT'.2 i' j ?_ hxj)⟩
    rw [Fin.le_def]; simp only [i']; rw [Fin.lt_def] at hj; omega
  · obtain ⟨x, hx⟩ := FC_nonempty hT i
    refine ⟨x, hx, fun j hj => ?_⟩
    rw [Fin.lt_def] at hj; omega

/-- The barycentres of a full chain are affinely independent. -/
private lemma aff_fq {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) : AffineIndependent ℝ (fun i => cen a (T i)) := by
  apply aff_of_lin
  intro w h1 h2
  rw [sum_cen Finset.univ a T w] at h1
  have hsum : ∑ u, ∑ i, w i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0) = 0 := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, cw_sum (FC_nonempty hT _), mul_one, h2]
  have hc := lin_of_aff ha _ h1 hsum
  suffices H : ∀ N : ℕ, ∀ i : Fin k, i.val < N → w i = 0 from fun i => H (i.val + 1) i (by omega)
  intro N
  induction N with
  | zero => intro i hi; omega
  | succ N ih =>
    intro i hi
    obtain ⟨x, hx, hxj⟩ := FC_exists_last hT i
    have hcx := hc x
    rw [Finset.sum_eq_single i] at hcx
    · rw [ite_eq_left hx] at hcx
      have hne : (((T i).card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast (FC_nonempty hT i).card_pos.ne')
      exact (mul_eq_zero.1 hcx).resolve_right hne
    · intro j _ hji
      rcases lt_or_gt_of_ne hji with h | h
      · rw [ih j (by rw [Fin.lt_def] at h; omega), zero_mul]
      · rw [ite_eq_right (hxj j h), mul_zero]
    · intro h; exact absurd (Finset.mem_univ i) h

/-! ### Cells lie in the simplex; disjointness of the pieces -/

private lemma TopL_cells {n : ℕ} : ∀ (l : ℕ) {k : ℕ} (a : Fin k → (Fin n → ℝ)), AffineIndependent ℝ a →
    ∀ c ∈ TopL l a, ∃ b : Fin k → (Fin n → ℝ), AffineIndependent ℝ b ∧ c = Finset.univ.image b ∧
      ∀ j, InH a (b j)
  | 0, k, a, ha, c, hc => by
    simp only [TopL, Finset.mem_singleton] at hc
    exact ⟨a, ha, hc, InH_vertex a⟩
  | l + 1, k, a, ha, c, hc => by
    simp only [TopL, Finset.mem_biUnion] at hc
    obtain ⟨T, hT, hcT⟩ := hc
    obtain ⟨b, hb, rfl, hbin⟩ := TopL_cells l _ (aff_fq ha hT) c hcT
    exact ⟨b, hb, rfl, fun j => InH_trans (fun i => cen_InH a (FC_nonempty hT i)) (hbin j)⟩

/-- Barycentric coordinates of a point of the simplex spanned by the barycentres of a chain: a vertex that
belongs to more members of the chain gets a larger coordinate. -/
private lemma coords_fq {n k : ℕ} (a : Fin k → (Fin n → ℝ)) {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k)
    {p : Fin n → ℝ} (hp : InH (fun i => cen a (T i)) p) :
    ∃ μ : Fin k → ℝ, ∑ u, μ u = 1 ∧ p = ∑ u, μ u • a u ∧
      ∀ x y, (∀ j, y ∈ T j → x ∈ T j) → μ y ≤ μ x := by
  obtain ⟨ν, hν0, hν1, rfl⟩ := hp
  refine ⟨fun u => ∑ i, ν i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0), ?_,
    sum_cen Finset.univ a T ν, ?_⟩
  · rw [Finset.sum_comm]; simp only [← Finset.mul_sum, cw_sum (FC_nonempty hT _), mul_one, hν1]
  · intro x y hxy
    apply Finset.sum_le_sum
    intro i _
    apply mul_le_mul_of_nonneg_left _ (hν0 i)
    by_cases hy : y ∈ T i
    · rw [ite_eq_left hy, ite_eq_left (hxy i hy)]
    · rw [ite_eq_right hy]; split_ifs <;> positivity

private lemma FC_sep {k : ℕ} {T T' : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (hT' : T' ∈ FC k)
    (hne : T ≠ T') :
    ∃ x y, x ≠ y ∧ (∀ j, y ∈ T j → x ∈ T j) ∧ (∀ j, x ∈ T' j → y ∈ T' j) := by
  rw [mem_FC] at hT hT'
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
  have hc : (T i).card = (T' i).card := by rw [hT.1, hT'.1]
  obtain ⟨x, hx, hx'⟩ := Finset.not_subset.1 (fun h => hi (Finset.eq_of_subset_of_card_le h hc.ge))
  obtain ⟨y, hy, hy'⟩ := Finset.not_subset.1 (fun h => hi (Finset.eq_of_subset_of_card_le h hc.le).symm)
  refine ⟨x, y, fun h => hy' (h ▸ hx), fun j hyj => ?_, fun j hxj => ?_⟩
  · rcases le_or_gt j i with h | h
    · exact hT.2 j i h hx
    · exact absurd (hT.2 i j h.le hyj) hy'
  · rcases le_or_gt j i with h | h
    · exact hT'.2 j i h hy
    · exact absurd (hT'.2 i j h.le hxj) hx'

/-- Affinely independent points cannot all have two equal barycentric coordinates. -/
private lemma no_flat {n k : ℕ} {a b : Fin k → (Fin n → ℝ)} (hb : AffineIndependent ℝ b)
    (Λ : Fin k → Fin k → ℝ) (h1 : ∀ j, ∑ u, Λ j u = 1) (h2 : ∀ j, b j = ∑ u, Λ j u • a u)
    {x y : Fin k} (hxy : x ≠ y) (h3 : ∀ j, Λ j x = Λ j y) : False := by
  have hdet : (Matrix.of Λ).det = 0 := Matrix.det_zero_of_column_eq hxy (fun j => h3 j)
  obtain ⟨w, hw0, hw⟩ := (Matrix.exists_vecMul_eq_zero_iff).2 hdet
  have hw' : ∀ u, ∑ j, w j * Λ j u = 0 := fun u => by
    have := congrFun hw u
    simpa [Matrix.vecMul, dotProduct] using this
  apply hw0
  funext j
  refine lin_of_aff hb w ?_ ?_ j
  · simp only [h2, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_smul, hw', zero_smul, Finset.sum_const_zero]
  · calc ∑ j, w j = ∑ j, w j * ∑ u, Λ j u := by simp [h1]
      _ = ∑ u, ∑ j, w j * Λ j u := by simp only [Finset.mul_sum]; exact Finset.sum_comm
      _ = 0 := by simp [hw']

private lemma TopL_disj {n k : ℕ} (l : ℕ) {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {T T' : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (hT' : T' ∈ FC k) (hne : T ≠ T') :
    Disjoint (TopL l (fun i => cen a (T i))) (TopL l (fun i => cen a (T' i))) := by
  rw [Finset.disjoint_left]
  intro c hc hc'
  obtain ⟨b, hb, rfl, hbin⟩ := TopL_cells l _ (aff_fq ha hT) c hc
  obtain ⟨b', _, hbb, hbin'⟩ := TopL_cells l _ (aff_fq ha hT') _ hc'
  have hin' : ∀ j, InH (fun i => cen a (T' i)) (b j) := by
    intro j
    have : b j ∈ Finset.univ.image b' := hbb ▸ Finset.mem_image_of_mem b (Finset.mem_univ j)
    obtain ⟨j', _, hj'⟩ := Finset.mem_image.1 this
    rw [← hj']; exact hbin' j'
  obtain ⟨x, y, hxy, h1, h2⟩ := FC_sep hT hT' hne
  choose μ hμ1 hμ hμle using fun j => coords_fq a hT (hbin j)
  choose μ' hμ1' hμ' hμle' using fun j => coords_fq a hT' (hin' j)
  have heq : ∀ j, μ j = μ' j := fun j =>
    coeff_unique ha ((hμ j).symm.trans (hμ' j)) ((hμ1 j).trans (hμ1' j).symm)
  refine no_flat hb μ hμ1 hμ hxy (fun j => le_antisymm ?_ (hμle j x y h1))
  rw [heq j]; exact hμle' j y x h2

private lemma card_TopL_succ {n k : ℕ} (l : ℕ) {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    (P : Finset (Fin n → ℝ) → Prop) [DecidablePred P] :
    ((TopL (l + 1) a).filter P).card = ∑ T ∈ FC k, ((TopL l (fun i => cen a (T i))).filter P).card := by
  simp only [TopL]
  rw [Finset.filter_biUnion, Finset.card_biUnion]
  intro T hT T' hT' hne
  exact Finset.disjoint_filter_filter (TopL_disj l ha hT hT' hne)

/-! ### Interior facets come in pairs -/

private def nxtT {m : ℕ} (T : Fin (m + 1) → Finset (Fin (m + 1))) (j : Fin m) : Finset (Fin (m + 1)) :=
  if h : j.val + 2 < m + 1 then T ⟨j.val + 2, h⟩ else ∅

/-- The other full chain sharing all members but the `(j+1)`-st one with `T`. -/
private def swapT {m : ℕ} (j : Fin m) (T : Fin (m + 1) → Finset (Fin (m + 1))) :
    Fin (m + 1) → Finset (Fin (m + 1)) :=
  Function.update T j.succ (nxtT T j ∪ (T j.castSucc \ T j.succ))

private lemma nxtT_sub {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    nxtT T j ⊆ T j.succ := by
  rw [mem_FC] at hT
  unfold nxtT
  split_ifs with h
  · exact hT.2 _ _ (by rw [Fin.le_def]; simp)
  · exact Finset.empty_subset _

private lemma sub_nxtT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m)
    (q : Fin (m + 1)) (hq : j.succ < q) : T q ⊆ nxtT T j := by
  rw [mem_FC] at hT
  rw [Fin.lt_def, Fin.val_succ] at hq
  unfold nxtT
  split_ifs with h
  · exact hT.2 _ _ (by rw [Fin.le_def]; simp only; omega)
  · omega

private lemma card_nxtT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    (nxtT T j).card = m + 1 - (j.val + 2) := by
  rw [mem_FC] at hT
  unfold nxtT
  split_ifs with h
  · rw [hT.1]
  · simp only [Finset.card_empty]; omega

private lemma swapT_mem {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j T ∈ FC (m + 1) := by
  have hN := nxtT_sub hT j
  have hN2 := sub_nxtT hT j
  have hcN := card_nxtT hT j
  rw [mem_FC] at hT ⊢
  have hSC : T j.succ ⊆ T j.castSucc := hT.2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have hcD : (T j.castSucc \ T j.succ).card = 1 := by
    rw [Finset.card_sdiff_of_subset hSC, hT.1, hT.1]
    simp only [Fin.val_castSucc, Fin.val_succ]
    omega
  have hdisj : Disjoint (nxtT T j) (T j.castSucc \ T j.succ) :=
    Finset.disjoint_left.2 fun x hx hx' => (Finset.mem_sdiff.1 hx').2 (hN hx)
  refine ⟨fun i => ?_, fun p q hpq => ?_⟩
  · by_cases hi : i = j.succ
    · subst hi
      rw [swapT, Function.update_self, Finset.card_union_of_disjoint hdisj, hcN, hcD]
      simp only [Fin.val_succ]
      have := j.isLt
      omega
    · rw [swapT, Function.update_of_ne hi]; exact hT.1 i
  · unfold swapT
    by_cases hp : p = j.succ
    · by_cases hq : q = j.succ
      · subst hp; subst hq; exact le_rfl
      · subst hp
        rw [Function.update_of_ne hq, Function.update_self]
        exact (hN2 q (lt_of_le_of_ne hpq (Ne.symm hq))).trans Finset.subset_union_left
    · by_cases hq : q = j.succ
      · subst hq
        rw [Function.update_self, Function.update_of_ne hp]
        have hpc : p ≤ j.castSucc := by
          have h1 := lt_of_le_of_ne hpq hp
          rw [Fin.lt_def, Fin.val_succ] at h1
          rw [Fin.le_def, Fin.val_castSucc]; omega
        refine Finset.union_subset (hN.trans ?_) (Finset.sdiff_subset.trans (hT.2 _ _ hpc))
        exact hT.2 _ _ (hpc.trans (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le)
      · rw [Function.update_of_ne hp, Function.update_of_ne hq]
        exact hT.2 p q hpq

private lemma swapT_swapT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j (swapT j T) = T := by
  have hN := nxtT_sub hT j
  have hSC : T j.succ ⊆ T j.castSucc := (mem_FC.1 hT).2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have h1 : nxtT (swapT j T) j = nxtT T j := by
    unfold nxtT
    split_ifs with h
    · rw [swapT, Function.update_of_ne]
      intro he
      have := congrArg Fin.val he
      simp at this
    · rfl
  have h2 : swapT j T j.castSucc = T j.castSucc := by
    rw [swapT, Function.update_of_ne (show j.castSucc < j.succ from Fin.castSucc_lt_succ).ne]
  funext i
  by_cases hi : i = j.succ
  · subst hi
    conv_lhs => rw [swapT, Function.update_self, h1, h2]
    rw [swapT, Function.update_self]
    ext x
    have a1 := @hN x
    have a2 := @hSC x
    simp only [Finset.mem_union, Finset.mem_sdiff]
    constructor
    · rintro (h | ⟨_, hn⟩)
      · exact a1 h
      · by_contra hS
        exact hn (Or.inr ⟨a2 (by_contra fun h => hS (absurd h (by simp_all))), hS⟩)
    · intro hS
      by_cases hN : x ∈ nxtT T j
      · exact Or.inl hN
      · exact Or.inr ⟨a2 hS, fun h => h.elim hN (fun h' => h'.2 hS)⟩
  · rw [swapT, Function.update_of_ne hi, swapT, Function.update_of_ne hi]

private lemma swapT_ne {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j T ≠ T := by
  have hT' := mem_FC.1 hT
  have hSC : T j.succ ⊆ T j.castSucc := hT'.2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have hcD : (T j.castSucc \ T j.succ).card = 1 := by
    rw [Finset.card_sdiff_of_subset hSC, hT'.1, hT'.1]
    simp only [Fin.val_castSucc, Fin.val_succ]
    omega
  obtain ⟨x, hx⟩ := Finset.card_pos.1 (by rw [hcD]; norm_num : 0 < (T j.castSucc \ T j.succ).card)
  intro h
  have h3 := congrFun h j.succ
  rw [swapT, Function.update_self] at h3
  have : x ∈ T j.succ := h3 ▸ Finset.mem_union_right _ hx
  exact (Finset.mem_sdiff.1 hx).2 this

private lemma interior_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (φ : (Fin m → (Fin n → ℝ)) → ZMod 2)
    (j : Fin m) : ∑ T ∈ FC (m + 1), φ ((fun i => cen a (T i)) ∘ j.succ.succAbove) = 0 := by
  refine Finset.sum_involution (fun T _ => swapT j T) (fun T hT => ?_) (fun T hT _ => swapT_ne hT j)
    (fun T hT => swapT_mem hT j) (fun T hT => swapT_swapT hT j)
  have : ((fun i => cen a (swapT j T i)) ∘ j.succ.succAbove) = ((fun i => cen a (T i)) ∘ j.succ.succAbove) := by
    funext t
    simp only [Function.comp, swapT, Function.update_of_ne (Fin.succAbove_ne j.succ t)]
  rw [this]
  exact CharTwo.add_self_eq_zero _

/-! ### Boundary facets: the chains of the facets of the simplex -/

/-- The full chain of `Fin (m+1)` starting with `univ` and continuing with the chain `T'` of the facet
opposite to `x`. -/
private def extT {m : ℕ} (x : Fin (m + 1)) (T' : Fin m → Finset (Fin m)) : Fin (m + 1) → Finset (Fin (m + 1)) :=
  Fin.cons Finset.univ (fun t => (T' t).map x.succAboveEmb)

private lemma extT_mem {m : ℕ} (x : Fin (m + 1)) {T' : Fin m → Finset (Fin m)} (hT' : T' ∈ FC m) :
    extT x T' ∈ FC (m + 1) := by
  rw [mem_FC] at hT' ⊢
  refine ⟨fun i => ?_, fun p q hpq => ?_⟩
  · induction i using Fin.cases with
    | zero => simp [extT]
    | succ t => simp only [extT, Fin.cons_succ, Finset.card_map, hT'.1, Fin.val_succ]; omega
  · induction p using Fin.cases with
    | zero => simp [extT]
    | succ t =>
      induction q using Fin.cases with
      | zero => exact absurd hpq (by simp)
      | succ s =>
        simp only [extT, Fin.cons_succ]
        exact Finset.map_subset_map.2 (hT'.2 t s (Fin.succ_le_succ_iff.1 hpq))

private lemma cen_extT {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (x : Fin (m + 1))
    (T' : Fin m → Finset (Fin m)) (t : Fin m) :
    cen a (extT x T' t.succ) = cen (a ∘ x.succAbove) (T' t) := by
  simp only [extT, Fin.cons_succ, cen, Finset.card_map, Finset.sum_map, Fin.succAboveEmb_apply,
    Function.comp]

private lemma extT_inj {m : ℕ} {x y : Fin (m + 1)} {T' S' : Fin m → Finset (Fin m)} (hT' : T' ∈ FC m)
    (hS' : S' ∈ FC m) (h : extT x T' = extT y S') : x = y ∧ T' = S' := by
  have hxy : x = y := by
    rcases Nat.eq_zero_or_pos m with hm | hm
    · subst hm; exact Fin.ext (by have := x.isLt; have := y.isLt; omega)
    · obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
      have h0 := congrFun h (0 : Fin (m' + 1)).succ
      simp only [extT, Fin.cons_succ] at h0
      have e1 : T' 0 = Finset.univ := Finset.eq_univ_of_card _ (by rw [(mem_FC.1 hT').1]; simp)
      have e2 : S' 0 = Finset.univ := Finset.eq_univ_of_card _ (by rw [(mem_FC.1 hS').1]; simp)
      rw [e1, e2] at h0
      by_contra hne
      obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq (Ne.symm hne)
      have hy : y ∈ (Finset.univ : Finset (Fin (m' + 1))).map x.succAboveEmb :=
        Finset.mem_map.2 ⟨z, Finset.mem_univ _, hz⟩
      rw [h0] at hy
      obtain ⟨z', _, hz'⟩ := Finset.mem_map.1 hy
      exact Fin.succAbove_ne y z' hz'
  subst hxy
  refine ⟨rfl, funext fun t => ?_⟩
  have := congrFun h t.succ
  simp only [extT, Fin.cons_succ] at this
  exact Finset.map_inj.1 this

private lemma extT_surj {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) :
    ∃ x T', T' ∈ FC m ∧ extT x T' = T := by
  have hT1 := mem_FC.1 hT
  obtain ⟨x, hx⟩ : ∃ x : Fin (m + 1), ∀ t : Fin m, x ∉ T t.succ := by
    rcases Nat.eq_zero_or_pos m with hm | hm
    · subst hm; exact ⟨0, fun t => t.elim0⟩
    · have hc : (T ⟨1, by omega⟩).card < (Finset.univ : Finset (Fin (m + 1))).card := by
        rw [hT1.1, Finset.card_univ, Fintype.card_fin]; simp only; omega
      obtain ⟨x, -, hx⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
      refine ⟨x, fun t ht => hx (hT1.2 _ _ ?_ ht)⟩
      rw [Fin.le_def, Fin.val_succ]; simp only; omega
  let T' : Fin m → Finset (Fin m) := fun t => Finset.univ.filter (fun z => x.succAbove z ∈ T t.succ)
  have hmap : ∀ t, (T' t).map x.succAboveEmb = T t.succ := by
    intro t; ext w
    simp only [T', Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and, Fin.succAboveEmb_apply]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hw
      have hne : w ≠ x := fun he => hx t (he ▸ hw)
      obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hne
      exact ⟨z, hz ▸ hw, hz⟩
  refine ⟨x, T', ?_, ?_⟩
  · rw [mem_FC]
    refine ⟨fun t => ?_, fun p q hpq => ?_⟩
    · rw [← Finset.card_map x.succAboveEmb, hmap, hT1.1, Fin.val_succ]; omega
    · intro z hz
      simp only [T', Finset.mem_filter, Finset.mem_univ, true_and] at hz ⊢
      exact hT1.2 _ _ (Fin.succ_le_succ_iff.2 hpq) hz
  · funext i
    induction i using Fin.cases with
    | zero =>
      simp only [extT, Fin.cons_zero]
      exact (Finset.eq_univ_of_card _ (by rw [hT1.1]; simp)).symm
    | succ t => simp only [extT, Fin.cons_succ]; exact hmap t

private lemma boundary_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (φ : (Fin m → (Fin n → ℝ)) → ZMod 2) :
    ∑ T ∈ FC (m + 1), φ (fun t => cen a (T t.succ)) =
      ∑ x : Fin (m + 1), ∑ T' ∈ FC m, φ (fun t => cen (a ∘ x.succAbove) (T' t)) := by
  rw [← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun p _ => extT p.1 p.2) (fun p hp => extT_mem p.1 (Finset.mem_product.1 hp).2)
    (fun p hp q hq h => ?_) (fun T hT => ?_) (fun p hp => ?_)
  · obtain ⟨h1, h2⟩ := extT_inj (Finset.mem_product.1 hp).2 (Finset.mem_product.1 hq).2 h
    exact Prod.ext h1 h2
  · obtain ⟨x, T', hT', rfl⟩ := extT_surj hT
    exact ⟨(x, T'), Finset.mem_product.2 ⟨Finset.mem_univ _, hT'⟩, rfl⟩
  · congr 1; funext t; exact (cen_extT a p.1 p.2 t).symm

/-! ### The door lemma for a single simplex -/

private lemma door_of_pair {m : ℕ} (φ : Fin (m + 1) → Fin (m + 1)) (hA : ∀ j : Fin m, ∃ i, φ i = j.castSucc)
    {x y : Fin (m + 1)} (hne : x ≠ y) (heq : φ x = φ y) : ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc := by
  intro j
  obtain ⟨i, hi⟩ := hA j
  by_cases hix : i = x
  · subst hix
    obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq (Ne.symm hne)
    exact ⟨z, by rw [hz, ← heq, hi]⟩
  · obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hix
    exact ⟨z, by rw [hz, hi]⟩

private lemma base_comb {m : ℕ} (φ : Fin (m + 1) → Fin (m + 1)) :
    (if ∀ j, ∃ i, φ i = j then (1 : ZMod 2) else 0) =
      ∑ x : Fin (m + 1), if ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc then (1 : ZMod 2) else 0 := by
  classical
  rw [Finset.sum_boole]
  by_cases hA : ∀ j : Fin m, ∃ i, φ i = j.castSucc
  · by_cases hB : ∃ i0, φ i0 = Fin.last m
    · obtain ⟨i0, hi0⟩ := hB
      have hsurj : ∀ j, ∃ i, φ i = j := fun j => by
        induction j using Fin.lastCases with
        | last => exact ⟨i0, hi0⟩
        | cast j => exact hA j
      have hinj : Function.Injective φ := Finite.injective_iff_surjective.2 hsurj
      have hfil : Finset.univ.filter
          (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = {i0} := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
        constructor
        · intro hx
          by_contra hne
          have hlast : φ x ≠ Fin.last m := fun h => hne (hinj (h.trans hi0.symm))
          obtain ⟨z, hz⟩ := hx ((φ x).castPred hlast)
          rw [Fin.castSucc_castPred] at hz
          exact Fin.succAbove_ne x z (hinj hz)
        · rintro rfl j
          obtain ⟨i, hi⟩ := hA j
          have hne : i ≠ x := fun h => by
            rw [h, hi0] at hi; exact (Fin.castSucc_lt_last j).ne hi.symm
          obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hne
          exact ⟨z, by rw [hz]; exact hi⟩
      rw [ite_eq_left hsurj, hfil, Finset.card_singleton, Nat.cast_one]
    · have hB' : ∀ i, φ i ≠ Fin.last m := fun i h => hB ⟨i, h⟩
      have hnsurj : ¬ ∀ j, ∃ i, φ i = j := fun h => by
        obtain ⟨i, hi⟩ := h (Fin.last m); exact hB' i hi
      obtain ⟨x1, x2, hne, heq⟩ : ∃ x1 x2, x1 ≠ x2 ∧ φ x1 = φ x2 := by
        obtain ⟨x1, x2, hne, h⟩ :=
          Fintype.exists_ne_map_eq_of_card_lt (fun i => (φ i).castPred (hB' i)) (by simp)
        exact ⟨x1, x2, hne, by simpa using congrArg Fin.castSucc h⟩
      have hfil : Finset.univ.filter
          (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = {x1, x2} := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · intro hx
          by_contra hcon
          simp only [not_or] at hcon
          let ψ : Fin m → Fin (m + 1) := fun z => φ (x.succAbove z)
          have hsub : Finset.univ.image Fin.castSucc ⊆ Finset.univ.image ψ := by
            intro w hw
            obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hw
            obtain ⟨z, hz⟩ := hx j
            exact Finset.mem_image.2 ⟨z, Finset.mem_univ _, hz⟩
          have hc1 : (Finset.univ.image (Fin.castSucc : Fin m → Fin (m + 1))).card = m := by
            rw [Finset.card_image_of_injective _ (Fin.castSucc_injective m)]; simp
          have hc2 : (Finset.univ.image ψ).card = (Finset.univ : Finset (Fin m)).card := by
            apply le_antisymm Finset.card_image_le
            have := Finset.card_le_card hsub
            rw [hc1] at this
            simpa using this
          have hinj := Finset.card_image_iff.1 hc2
          obtain ⟨z1, hz1⟩ := Fin.exists_succAbove_eq (Ne.symm hcon.1)
          obtain ⟨z2, hz2⟩ := Fin.exists_succAbove_eq (Ne.symm hcon.2)
          have hz : z1 = z2 := hinj (Finset.mem_coe.2 (Finset.mem_univ _))
            (Finset.mem_coe.2 (Finset.mem_univ _)) (by simp only [ψ]; rw [hz1, hz2, heq])
          exact hne (by rw [← hz1, ← hz2, hz])
        · rintro (rfl | rfl)
          · exact door_of_pair φ hA hne heq
          · exact door_of_pair φ hA (Ne.symm hne) heq.symm
      rw [ite_eq_right hnsurj, hfil, Finset.card_pair hne]
      rfl
  · have hnsurj : ¬ ∀ j, ∃ i, φ i = j := fun h => hA fun j => h j.castSucc
    have hfil : Finset.univ.filter
        (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = ∅ := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty, iff_false]
      intro hx
      exact hA fun j => by obtain ⟨z, hz⟩ := hx j; exact ⟨_, hz⟩
    rw [ite_eq_right hnsurj, hfil, Finset.card_empty, Nat.cast_zero]

/-- The door lemma: modulo `2`, the number of fully labelled top simplexes of the `l`-th subdivision equals
the number of simplexes on the boundary facets carrying exactly the labels `0, …, m-1`. -/
private lemma door_lemma {n m : ℕ} (g : (Fin n → ℝ) → Fin (m + 1)) : ∀ (l : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)),
    AffineIndependent ℝ a →
    ((((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, g v = j)).card : ℕ) : ZMod 2) =
      ∑ x : Fin (m + 1), ((((TopL l (a ∘ x.succAbove)).filter
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2)
  | 0, a, _ => by
    have e1 : ∀ (c : Finset (Fin n → ℝ)) (P : Finset (Fin n → ℝ) → Prop) [DecidablePred P],
        (((({c} : Finset _).filter P).card : ℕ) : ZMod 2) = if P c then 1 else 0 := by
      intro c P _; rw [Finset.filter_singleton]; split_ifs <;> simp
    simp only [TopL, e1]
    convert base_comb (g ∘ a) using 1
    · simp [Finset.mem_image]
    · refine Finset.sum_congr rfl fun x _ => ?_
      simp [Finset.mem_image]
  | l + 1, a, ha => by
    set D : (Fin m → (Fin n → ℝ)) → ZMod 2 := fun b =>
      ((((TopL l b).filter (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2) with hD
    rw [card_TopL_succ l ha, Nat.cast_sum,
      Finset.sum_congr rfl (fun T hT => door_lemma g l _ (aff_fq ha hT))]
    have hR : ∀ x : Fin (m + 1), ((((TopL (l + 1) (a ∘ x.succAbove)).filter
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2) =
          ∑ T' ∈ FC m, D (fun t => cen (a ∘ x.succAbove) (T' t)) := by
      intro x
      have := card_TopL_succ l (ha.comp_embedding x.succAboveEmb)
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)
      exact (congrArg (fun N : ℕ => (N : ZMod 2)) this).trans (Nat.cast_sum _ _)
    rw [Finset.sum_congr rfl (fun x _ => hR x), ← boundary_sum a D]
    show ∑ T ∈ FC (m + 1), ∑ x : Fin (m + 1), D ((fun i => cen a (T i)) ∘ x.succAbove) = _
    calc ∑ T ∈ FC (m + 1), ∑ x : Fin (m + 1), D ((fun i => cen a (T i)) ∘ x.succAbove)
        = ∑ T ∈ FC (m + 1), (D ((fun i => cen a (T i)) ∘ Fin.succ) +
            ∑ j : Fin m, D ((fun i => cen a (T i)) ∘ j.succ.succAbove)) := by
          simp only [Fin.sum_univ_succ, Fin.succAbove_zero]
      _ = ∑ T ∈ FC (m + 1), D ((fun i => cen a (T i)) ∘ Fin.succ) +
            ∑ j : Fin m, ∑ T ∈ FC (m + 1), D ((fun i => cen a (T i)) ∘ j.succ.succAbove) := by
          rw [Finset.sum_add_distrib, Finset.sum_comm]
      _ = ∑ T ∈ FC (m + 1), D (fun t => cen a (T t.succ)) := by
          rw [Finset.sum_eq_zero (fun j _ => interior_sum a D j), add_zero]
          rfl

private lemma TopL_fin0 {n : ℕ} : ∀ (l : ℕ) (b : Fin 0 → (Fin n → ℝ)), TopL l b = {∅}
  | 0, b => by simp [TopL]
  | l + 1, b => by
    have hT : (fun i => i.elim0 : Fin 0 → Finset (Fin 0)) ∈ FC 0 := mem_FC.2 ⟨fun i => i.elim0, fun i => i.elim0⟩
    ext c
    simp only [TopL, Finset.mem_biUnion, TopL_fin0 l, Finset.mem_singleton]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨_, hT, h⟩⟩

/-- Sperner's lemma for the combinatorial model. -/
private lemma sperner_comb {n : ℕ} : ∀ (m l : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)) (h : (Fin n → ℝ) → Fin (m + 1)),
    AffineIndependent ℝ a →
    (∀ (k : ℕ) (e : Fin k → Fin (m + 1)), Function.Injective e →
      ∀ c ∈ TopL l (a ∘ e), ∀ v ∈ c, h v ∈ Set.range e) →
    Odd ((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)).card
  | 0, l, a, h, ha, _ => by
    rw [← ZMod.natCast_eq_one_iff_odd, door_lemma h l a ha]
    simp [TopL_fin0]
  | m + 1, l, a, h, ha, hS => by
    rw [← ZMod.natCast_eq_one_iff_odd, door_lemma h l a ha, Fin.sum_univ_castSucc]
    have h0 : ∀ i : Fin (m + 1), ((TopL l (a ∘ i.castSucc.succAbove)).filter
        (fun c => ∀ j : Fin (m + 1), ∃ v ∈ c, h v = j.castSucc)) = ∅ := by
      intro i
      refine Finset.filter_false_of_mem fun c hc hdoor => ?_
      obtain ⟨v, hv, hvi⟩ := hdoor i
      obtain ⟨z, hz⟩ := hS _ _ Fin.succAbove_right_injective c hc v hv
      exact Fin.succAbove_ne i.castSucc z (hz.trans hvi)
    simp only [h0, Finset.card_empty, Nat.cast_zero, Finset.sum_const_zero, zero_add]
    have hnl : ∀ c ∈ TopL l (a ∘ Fin.castSucc), ∀ v ∈ c, h v ≠ Fin.last (m + 1) := by
      intro c hc v hv hl
      obtain ⟨z, hz⟩ := hS _ _ (Fin.castSucc_injective _) c hc v hv
      exact (Fin.castSucc_lt_last z).ne (hz.trans hl)
    let h' : (Fin n → ℝ) → Fin (m + 1) := fun v =>
      if hv : h v = Fin.last (m + 1) then 0 else (h v).castPred hv
    have hh' : ∀ v, h v ≠ Fin.last (m + 1) → h v = (h' v).castSucc := by
      intro v hv
      simp [h', hv]
    have hfil : (TopL l (a ∘ (Fin.last (m + 1)).succAbove)).filter
        (fun c => ∀ j : Fin (m + 1), ∃ v ∈ c, h v = j.castSucc) =
        (TopL l (a ∘ Fin.castSucc)).filter (fun c => ∀ j, ∃ v ∈ c, h' v = j) := by
      rw [Fin.succAbove_last]
      refine Finset.filter_congr fun c hc => forall_congr' fun j => exists_congr fun v => ?_
      constructor
      · rintro ⟨hv, hvj⟩
        refine ⟨hv, Fin.castSucc_injective _ ?_⟩
        rw [← hh' v (hnl c hc v hv), hvj]
      · rintro ⟨hv, hvj⟩
        exact ⟨hv, by rw [hh' v (hnl c hc v hv), hvj]⟩
    rw [hfil, ZMod.natCast_eq_one_iff_odd]
    refine sperner_comb m l (a ∘ Fin.castSucc) h' (ha.comp_embedding (Fin.castSuccEmb)) ?_
    intro k e he c hc v hv
    obtain ⟨z, hz⟩ := hS k (Fin.castSucc ∘ e) ((Fin.castSucc_injective _).comp he) c hc v hv
    have hvl : h v ≠ Fin.last (m + 1) := by rw [← hz]; exact (Fin.castSucc_lt_last _).ne
    refine ⟨z, Fin.castSucc_injective _ ?_⟩
    rw [← hh' v hvl]; exact hz

/-! ### Simplexes, faces, vertices and barycentres (as in the book's definitions) -/

private lemma sp_mem_span_vertex {n k : ℕ} (a : Fin (k + 1) → (Fin n → ℝ)) (i : Fin (k + 1)) :
    a i ∈ simplexSpan a :=
  (InH_iff_simplexSpan a _).1 (InH_vertex a i)

private lemma sp_vertex_mem {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {a' : Fin (m' + 1) → (Fin n → ℝ)}
    (ha' : IsLinIndepPoints a') (hS : simplexSpan a = simplexSpan a') (i : Fin (m' + 1)) :
    ∃ j, a' i = a j := by
  obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (m + 1) → ℝ, (∑ j, t j = 1) ∧ (∀ j, 0 ≤ t j) ∧
      a' i = ∑ j, t j • a j := by
    have : a' i ∈ simplexSpan a := by rw [hS]; exact sp_mem_span_vertex a' i
    exact this
  have hj : ∀ j, ∃ s : Fin (m' + 1) → ℝ, (∑ l, s l = 1) ∧ (∀ l, 0 ≤ s l) ∧
      a j = ∑ l, s l • a' l := by
    intro j
    have : a j ∈ simplexSpan a' := by rw [← hS]; exact sp_mem_span_vertex a j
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
  have hc := coeff_unique ((isLinIndepPoints_iff_affineIndependent a').1 ha') key (by rw [hsumc]; simp)
  have hci : ∑ j, t j * s j i = 1 := by
    have := congrFun hc i
    simpa using this
  have hsle : ∀ j, s j i ≤ 1 := fun j => by
    have : s j i ≤ ∑ l, s j l :=
      Finset.single_le_sum (f := fun l => s j l) (fun l _ => hs0 j l) (Finset.mem_univ i)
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

private lemma sp_range_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : Set.range a = Set.range a' := by
  apply Set.Subset.antisymm
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := sp_vertex_mem ha hS.symm i
    exact ⟨j, hj.symm⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := sp_vertex_mem ha' hS i
    exact ⟨j, hj.symm⟩

private lemma sp_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    Function.Injective a :=
  ((isLinIndepPoints_iff_affineIndependent a).1 ha).injective

private lemma sp_dim_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : m = m' := by
  have h := sp_range_eq ha ha' hS
  have c1 := Nat.card_range_of_injective (sp_inj ha)
  have c2 := Nat.card_range_of_injective (sp_inj ha')
  rw [h] at c1
  rw [c1] at c2
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin] at c2
  omega

private lemma sp_bary_range {n m : ℕ} {a a' : Fin (m + 1) → (Fin n → ℝ)}
    (ha' : Function.Injective a') (hr : Set.range a = Set.range a') :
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

private lemma sp_bary_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {p : Fin n → ℝ} (hp : IsBarycenterOfSimplex (simplexSpan a) p) : p = barycenterOf a := by
  obtain ⟨mm, a', ha', hS, hpa⟩ := hp
  obtain rfl := sp_dim_eq ha ha' hS
  rw [hpa]
  exact sp_bary_range (sp_inj ha) (sp_range_eq ha' ha hS.symm)

private lemma sp_bary_unique {n : ℕ} {S : Set (Fin n → ℝ)} {p q : Fin n → ℝ}
    (hp : IsBarycenterOfSimplex S p) (hq : IsBarycenterOfSimplex S q) : p = q := by
  obtain ⟨m1, a1, ha1, rfl, rfl⟩ := hp
  exact (sp_bary_eq ha1 hq).symm

private lemma sp_isVertexOf_iff {n k : ℕ} {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r)
    (v : Fin n → ℝ) : IsVertexOf v (simplexSpan r) ↔ v ∈ Set.range r := by
  constructor
  · rintro ⟨m', a', ha', hS, k', e, _, hv⟩
    have h0 : a' (e 0) ∈ ({v} : Set (Fin n → ℝ)) := by rw [hv]; exact sp_mem_span_vertex (a' ∘ e) 0
    rw [Set.mem_singleton_iff] at h0
    rw [sp_range_eq hr ha' hS]
    exact ⟨e 0, h0⟩
  · rintro ⟨u, rfl⟩
    refine ⟨k, r, hr, rfl, 0, fun _ => u, fun x y _ => Fin.ext (by have := x.isLt; have := y.isLt; omega), ?_⟩
    ext x
    constructor
    · intro hx
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact sp_mem_span_vertex (r ∘ fun _ : Fin (0 + 1) => u) 0
    · rintro ⟨t, h1, _, rfl⟩
      simp only [Function.comp, Set.mem_singleton_iff]
      rw [← Finset.sum_smul, h1, one_smul]

private lemma sp_linIndep_comp {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) : IsLinIndepPoints (a ∘ e) := by
  rw [isLinIndepPoints_iff_affineIndependent] at *
  exact ha.comp_embedding ⟨e, he⟩

private lemma sp_vertex_mem_hull_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (V : Set (Fin (m + 1))) (j : Fin (m + 1)) : a j ∈ convexHull ℝ (a '' V) ↔ j ∈ V := by
  constructor
  · intro h
    rw [isLinIndepPoints_iff_affineIndependent] at ha
    exact (ha.mem_affineSpan_iff j V).1 (convexHull_subset_affineSpan _ h)
  · intro h
    exact subset_convexHull ℝ _ ⟨j, h, rfl⟩

/-- The face spanned by a nonempty set of vertices, and its barycentre. -/
private lemma sp_face_bary {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    IsFaceOf (convexHull ℝ (a '' ↑V)) (simplexSpan a) ∧
      IsBarycenterOfSimplex (convexHull ℝ (a '' ↑V)) (cen a V) := by
  obtain ⟨k, hk⟩ : ∃ k, V.card = k + 1 := ⟨V.card - 1, by have := hV.card_pos; omega⟩
  have hlin : IsLinIndepPoints (a ∘ (V.orderEmbOfFin hk)) :=
    sp_linIndep_comp ha (V.orderEmbOfFin hk).injective
  have hS : convexHull ℝ (a '' ↑V) = simplexSpan (a ∘ (V.orderEmbOfFin hk)) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin]
  refine ⟨⟨m, a, ha, rfl, k, V.orderEmbOfFin hk, (V.orderEmbOfFin hk).injective, hS⟩, k, _, hlin, hS, ?_⟩
  have hsum := Finset.sum_map Finset.univ (V.orderEmbOfFin hk).toEmbedding a
  rw [Finset.map_orderEmbOfFin_univ] at hsum
  rw [cen, barycenterOf, hsum, Finset.smul_sum, hk]
  push_cast
  rfl

private lemma sp_face_form {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    ∃ (kk : ℕ) (h : Fin (kk + 1) → Fin (m + 1)), F = simplexSpan (a ∘ h) := by
  obtain ⟨m', a', ha', hS, kk, e, _, hT⟩ := hF
  choose g hg using sp_vertex_mem ha' hS
  exact ⟨kk, g ∘ e, by rw [hT]; congr 1; funext k; exact hg (e k)⟩

private lemma sp_face_eq_hull {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    F = convexHull ℝ (a '' {j | a j ∈ F}) := by
  obtain ⟨kk, h, hFh⟩ := sp_face_form hF
  have hv : ∀ k, a (h k) ∈ F := fun k => by
    rw [hFh]; exact sp_mem_span_vertex (a ∘ h) k
  have e1 : simplexSpan (a ∘ h) ⊆ convexHull ℝ (a '' {j | a j ∈ F}) := by
    rw [simplexSpan_eq_convexHull]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨k, rfl⟩
    exact subset_convexHull ℝ _ ⟨h k, hv k, rfl⟩
  have hconv : Convex ℝ F := by rw [hFh, simplexSpan_eq_convexHull]; exact convex_convexHull ℝ _
  refine Set.Subset.antisymm (hFh.subset.trans e1) (convexHull_min ?_ hconv)
  rintro _ ⟨j, hj, rfl⟩
  exact hj

private lemma sp_face_nonempty {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) : ∃ j, a j ∈ F := by
  obtain ⟨kk, h, hFh⟩ := sp_face_form hF
  exact ⟨h 0, by rw [hFh]; exact sp_mem_span_vertex (a ∘ h) 0⟩

/-! ### The model describes the `l`-th barycentric subdivision -/

/-- A strictly decreasing chain of `k+1` nonempty subsets of `Fin N` has `k + 1 ≤ N`, and if `k + 1 = N` it is
a full chain. -/
private lemma chain_card {N k : ℕ} (W : Fin (k + 1) → Finset (Fin N)) (hne : ∀ i, (W i).Nonempty)
    (hlt : ∀ i j, i < j → W j ⊂ W i) :
    k + 1 ≤ N ∧ (k + 1 = N → ∀ i : Fin (k + 1), (W i).card = N - i) := by
  have hdown : ∀ d : ℕ, ∀ i : Fin (k + 1), i.val + d = k → d + 1 ≤ (W i).card := by
    intro d
    induction d with
    | zero =>
      intro i _
      have := (hne i).card_pos
      omega
    | succ d ih =>
      intro i hi
      have hlt' : i.val + 1 < k + 1 := by omega
      have h1 := ih ⟨i.val + 1, hlt'⟩ (by simp only; omega)
      have h2 := Finset.card_lt_card (hlt i ⟨i.val + 1, hlt'⟩ (by rw [Fin.lt_def]; simp))
      omega
  have hup : ∀ t : ℕ, ∀ ht : t < k + 1, (W ⟨t, ht⟩).card + t ≤ (W 0).card := by
    intro t
    induction t with
    | zero => intro _; simp
    | succ t ih =>
      intro ht
      have h1 := ih (by omega)
      have h2 := Finset.card_lt_card (hlt ⟨t, by omega⟩ ⟨t + 1, ht⟩ (by rw [Fin.lt_def]; simp))
      omega
  have hW0 : (W 0).card ≤ N := by
    have := Finset.card_le_univ (W 0)
    simpa using this
  have h0 := hdown k 0 (by simp)
  refine ⟨by omega, fun hN i => ?_⟩
  have e1 := hdown (k - i.val) i (by have := i.isLt; omega)
  have e2 := hup i.val i.isLt
  simp only [Fin.eta] at e2
  omega

/-- Changing the enumeration of the vertices does not change the family of barycentric chains. -/
private lemma relabel {n k : ℕ} {a r : Fin k → (Fin n → ℝ)} (hr : Function.Injective r)
    (h : Finset.univ.image r = Finset.univ.image a) {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) :
    ∃ T' ∈ FC k, (fun i => cen r (T i)) = (fun i => cen a (T' i)) := by
  have hσ : ∀ u, ∃ v, a v = r u := fun u => by
    have : r u ∈ Finset.univ.image a := h ▸ Finset.mem_image_of_mem r (Finset.mem_univ u)
    obtain ⟨v, _, hv⟩ := Finset.mem_image.1 this
    exact ⟨v, hv⟩
  choose σ hσ using hσ
  have hσi : Function.Injective σ := fun u u' h => hr (by rw [← hσ u, ← hσ u', h])
  refine ⟨fun i => (T i).image σ, ?_, ?_⟩
  · rw [mem_FC] at hT ⊢
    exact ⟨fun i => by rw [Finset.card_image_of_injective _ hσi, hT.1],
      fun i j hij => Finset.image_subset_image (hT.2 i j hij)⟩
  · funext i
    simp only [cen, Finset.card_image_of_injective _ hσi, Finset.sum_image (fun x _ y _ h => hσi h), hσ]

private lemma TopL_succ_eq {n k : ℕ} (l : ℕ) (a : Fin k → (Fin n → ℝ)) :
    TopL (l + 1) a = (FC k).biUnion (fun T => TopL l (fun i => cen a (T i))) := rfl

/-- The `(l+1)`-st stage is obtained by subdividing each simplex of the `l`-th stage. -/
private lemma TopL_succ_iff {n : ℕ} : ∀ (l : ℕ) {k : ℕ} (a : Fin k → (Fin n → ℝ)), AffineIndependent ℝ a →
    ∀ d, d ∈ TopL (l + 1) a ↔ ∃ c ∈ TopL l a, ∃ r : Fin k → (Fin n → ℝ), AffineIndependent ℝ r ∧
      c = Finset.univ.image r ∧ ∃ T ∈ FC k, d = Finset.univ.image (fun i => cen r (T i))
  | 0, k, a, ha, d => by
    rw [TopL_succ_eq, Finset.mem_biUnion]
    simp only [TopL, Finset.mem_singleton]
    constructor
    · rintro ⟨T, hT, rfl⟩; exact ⟨_, rfl, a, ha, rfl, T, hT, rfl⟩
    · rintro ⟨c, rfl, r, hr, hcr, T, hT, rfl⟩
      obtain ⟨T', hT', heq⟩ := relabel hr.injective hcr.symm hT
      exact ⟨T', hT', by rw [heq]⟩
  | l + 1, k, a, ha, d => by
    rw [TopL_succ_eq, Finset.mem_biUnion]
    constructor
    · rintro ⟨T, hT, hdT⟩
      obtain ⟨c, hc, r, hr, hcr, T', hT', hd⟩ := (TopL_succ_iff l _ (aff_fq ha hT) d).1 hdT
      exact ⟨c, by rw [TopL_succ_eq, Finset.mem_biUnion]; exact ⟨T, hT, hc⟩, r, hr, hcr, T', hT', hd⟩
    · rintro ⟨c, hc, r, hr, hcr, T', hT', hd⟩
      rw [TopL_succ_eq, Finset.mem_biUnion] at hc
      obtain ⟨T, hT, hcT⟩ := hc
      exact ⟨T, hT, (TopL_succ_iff l _ (aff_fq ha hT) d).2 ⟨c, hcT, r, hr, hcr, T', hT', hd⟩⟩

/-- The barycentres of a full chain of faces of a face of `simplexSpan aR` span a simplex of the barycentric
subdivision of `simplexSpan aR`. -/
private lemma bs_of_chain {n m' k : ℕ} {aR : Fin (m' + 1) → (Fin n → ℝ)} (haR : IsLinIndepPoints aR)
    {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r) (hsub : Set.range r ⊆ Set.range aR)
    {T : Fin (k + 1) → Finset (Fin (k + 1))} (hT : T ∈ FC (k + 1)) :
    IsBarycentricSubdivisionSimplex (simplexSpan aR) (simplexSpan (fun i => cen r (T i))) := by
  have hT' := mem_FC.1 hT
  refine ⟨k, fun i => convexHull ℝ (r '' ↑(T i)), fun i => cen r (T i), fun i => ?_, fun i j hij => ?_,
    fun i => (sp_face_bary hr (FC_nonempty hT i)).2, rfl⟩
  · classical
    let W : Finset (Fin (m' + 1)) := Finset.univ.filter (fun w => aR w ∈ r '' ↑(T i))
    have hWeq : aR '' ↑W = r '' ↑(T i) := by
      ext x
      simp only [W, Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_image]
      constructor
      · rintro ⟨w, hw, rfl⟩; exact hw
      · rintro ⟨u, hu, rfl⟩
        obtain ⟨w, hw⟩ := hsub ⟨u, rfl⟩
        exact ⟨w, ⟨u, hu, hw.symm⟩, hw⟩
    have hWne : W.Nonempty := by
      obtain ⟨u, hu⟩ := FC_nonempty hT i
      obtain ⟨w, hw⟩ := hsub ⟨u, rfl⟩
      exact ⟨w, Finset.mem_filter.2 ⟨Finset.mem_univ _, u, hu, hw.symm⟩⟩
    show IsFaceOf (convexHull ℝ (r '' ↑(T i))) _
    rw [← hWeq]
    exact (sp_face_bary haR hWne).1
  · have hsubT : T j ⊆ T i := hT'.2 i j hij.le
    refine ⟨convexHull_mono (Set.image_mono (Finset.coe_subset.2 hsubT)), fun hsup => ?_⟩
    have hc : (T j).card < (T i).card := by
      rw [hT'.1, hT'.1]; rw [Fin.lt_def] at hij; have := j.isLt; omega
    obtain ⟨u, hu, hu'⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
    have : r u ∈ convexHull ℝ (r '' ↑(T j)) := hsup (subset_convexHull ℝ _ ⟨u, hu, rfl⟩)
    exact hu' ((sp_vertex_mem_hull_iff hr _ u).1 this)

private lemma lin_fq {n k : ℕ} {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r)
    {T : Fin (k + 1) → Finset (Fin (k + 1))} (hT : T ∈ FC (k + 1)) :
    IsLinIndepPoints (fun i => cen r (T i)) :=
  (isLinIndepPoints_iff_affineIndependent _).2 (aff_fq ((isLinIndepPoints_iff_affineIndependent r).1 hr) hT)

private lemma hull_image {n k : ℕ} (b : Fin (k + 1) → (Fin n → ℝ)) :
    convexHull ℝ (↑(Finset.univ.image b) : Set (Fin n → ℝ)) = simplexSpan b := by
  rw [simplexSpan_eq_convexHull, Finset.coe_image, Finset.coe_univ, Set.image_univ]

/-- Every simplex of the model (for a face `a ∘ e`) has its vertices among the vertices of a simplex of the
`l`-th subdivision; for the whole simplex it is itself a simplex of the subdivision. -/
private lemma bridge_fwd {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ∀ (l k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
    ∀ c ∈ TopL l (a ∘ e), ∃ R ∈ barycentricIterate (simplexSpan a) l, ∃ (k' : ℕ) (aR : Fin (k' + 1) → (Fin n → ℝ)),
      IsLinIndepPoints aR ∧ R = simplexSpan aR ∧ (↑c : Set (Fin n → ℝ)) ⊆ Set.range aR ∧
        (Function.Surjective e → R = convexHull ℝ ↑c)
  | 0, k, e, he, c, hc => by
    simp only [TopL, Finset.mem_singleton] at hc
    subst hc
    refine ⟨simplexSpan a, rfl, m, a, ha, rfl, ?_, fun hs => ?_⟩
    · intro v hv
      simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ] at hv
      obtain ⟨i, rfl⟩ := hv
      exact ⟨e i, rfl⟩
    · rw [hull_image, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull, Set.range_comp, hs.range_eq,
        Set.image_univ]
  | l + 1, k, e, he, c, hc => by
    have hae : IsLinIndepPoints (a ∘ e) := sp_linIndep_comp ha he
    obtain ⟨c0, hc0, r, hr, rfl, T, hT, rfl⟩ :=
      (TopL_succ_iff l _ ((isLinIndepPoints_iff_affineIndependent _).1 hae) c).1 hc
    obtain ⟨R0, hR0, k0, aR0, haR0, rfl, hsub, -⟩ := bridge_fwd a ha l k e he _ hc0
    have hr' : IsLinIndepPoints r := (isLinIndepPoints_iff_affineIndependent _).2 hr
    have hrsub : Set.range r ⊆ Set.range aR0 := by
      rw [← Set.image_univ, ← Finset.coe_univ, ← Finset.coe_image]; exact hsub
    refine ⟨simplexSpan (fun i => cen r (T i)), ⟨simplexSpan aR0, hR0, bs_of_chain haR0 hr' hrsub hT⟩,
      k, _, lin_fq hr' hT, rfl, ?_, fun _ => (hull_image _).symm⟩
    rw [Finset.coe_image, Finset.coe_univ, Set.image_univ]

/-- Every simplex of the `l`-th subdivision is spanned by at most `m+1` points, and the `m`-dimensional ones
come from the model. -/
private lemma bridge_back {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ∀ (l : ℕ), ∀ R ∈ barycentricIterate (simplexSpan a) l, ∃ k, k ≤ m ∧ ∃ r : Fin (k + 1) → (Fin n → ℝ),
      IsLinIndepPoints r ∧ R = simplexSpan r ∧ (k = m → Finset.univ.image r ∈ TopL l a)
  | 0, R, hR => by
    rw [barycentricIterate, Set.mem_singleton_iff] at hR
    subst hR
    exact ⟨m, le_rfl, a, ha, rfl, fun _ => by simp [TopL]⟩
  | l + 1, R, hR => by
    obtain ⟨R0, hR0, k, F, b, hF, hchain, hb, rfl⟩ := hR
    obtain ⟨k0, hk0, r0, hr0, rfl, htop⟩ := bridge_back a ha l R0 hR0
    classical
    let W : Fin (k + 1) → Finset (Fin (k0 + 1)) := fun i => Finset.univ.filter (fun u => r0 u ∈ F i)
    have hFW : ∀ i, F i = convexHull ℝ (r0 '' ↑(W i)) := fun i => by
      rw [sp_face_eq_hull (hF i)]; simp [W]
    have hWne : ∀ i, (W i).Nonempty := fun i => by
      obtain ⟨j, hj⟩ := sp_face_nonempty (hF i)
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩⟩
    have hWlt : ∀ i j, i < j → W j ⊂ W i := by
      intro i j hij
      rw [Finset.ssubset_iff_subset_ne]
      refine ⟨fun u hu => ?_, fun heq => (hchain i j hij).ne ?_⟩
      · simp only [W, Finset.mem_filter, Finset.mem_univ, true_and] at hu ⊢
        exact (hchain i j hij).1 hu
      · rw [hFW i, hFW j, heq]
    have hbW : ∀ i, b i = cen r0 (W i) := fun i => by
      have h1 := hb i
      rw [hFW i] at h1
      exact sp_bary_unique h1 (sp_face_bary hr0 (hWne i)).2
    have hblin : IsLinIndepPoints b := linIndep_barycenters_of_strictChain_faces r0 hr0 k F hF hchain b hb
    obtain ⟨hkk, hfull⟩ := chain_card W hWne hWlt
    refine ⟨k, by omega, b, hblin, rfl, fun hkm => ?_⟩
    have hk0m : k0 = m := by omega
    subst hkm
    subst hk0m
    have hWFC : W ∈ FC _ := by
      rw [mem_FC]
      refine ⟨hfull rfl, fun i j hij => ?_⟩
      rcases hij.lt_or_eq with h | h
      · exact (hWlt i j h).1
      · rw [h]
    have hbeq : b = fun i => cen r0 (W i) := funext hbW
    rw [TopL_succ_iff l a ((isLinIndepPoints_iff_affineIndependent a).1 ha)]
    exact ⟨_, htop rfl, r0, (isLinIndepPoints_iff_affineIndependent _).1 hr0, rfl, W, hWFC, by rw [hbeq]⟩

/-- Engelking 7.3.App.sperner (Sperner's lemma). Let `P` be the `l`-th barycentric subdivision of an `m`-simplex
`a₀ … a_m` in `ℝⁿ`, and let `V` be the set of vertices of the simplexes of `P`. If `h : V → {0, …, m}` satisfies
`h v ∈ {i₀, …, i_k}` whenever `v` lies in the face `a_{i₀} … a_{i_k}`, then the number of simplexes of `P` on whose
vertices `h` takes every value in `{0, …, m}` is odd. -/
theorem sperner_card_fullyLabelled_odd {n m l : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (P : Set (Set (Fin n → ℝ)))
    (hP : P = barycentricIterate (simplexSpan a) l)
    (V : Set (Fin n → ℝ)) (hV : V = {v | ∃ S ∈ P, IsVertexOf v S})
    (h : (Fin n → ℝ) → Fin (m + 1))
    (hh : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
      ∀ v ∈ V, v ∈ simplexSpan (a ∘ e) → h v ∈ Set.range e) :
    Odd {S : Set (Fin n → ℝ) | S ∈ P ∧ ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S ∧ h v = j}.ncard := by
  subst hP
  subst hV
  have ha' : AffineIndependent ℝ a := (isLinIndepPoints_iff_affineIndependent a).1 ha
  -- the labelling condition for the vertices of the model
  have hSH : ∀ (k : ℕ) (e : Fin k → Fin (m + 1)), Function.Injective e →
      ∀ c ∈ TopL l (a ∘ e), ∀ v ∈ c, h v ∈ Set.range e := by
    intro k e he c hc v hv
    cases k with
    | zero =>
      rw [TopL_fin0, Finset.mem_singleton] at hc
      subst hc
      simp at hv
    | succ k =>
      obtain ⟨R, hR, k', aR, haR, rfl, hsub, -⟩ := bridge_fwd a ha l k e he c hc
      have hvV : v ∈ {v | ∃ S ∈ barycentricIterate (simplexSpan a) l, IsVertexOf v S} :=
        ⟨_, hR, (sp_isVertexOf_iff haR v).2 (hsub (Finset.mem_coe.2 hv))⟩
      obtain ⟨b, _, rfl, hbin⟩ := TopL_cells l _ (ha'.comp_embedding ⟨e, he⟩) c hc
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hv
      exact hh k e he _ hvV ((InH_iff_simplexSpan _ _).1 (hbin j))
  have hodd := sperner_comb m l a h ha' hSH
  -- the fully labelled simplexes of the subdivision are the fully labelled simplexes of the model
  have hset : {S : Set (Fin n → ℝ) | S ∈ barycentricIterate (simplexSpan a) l ∧
      ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S ∧ h v = j} =
      (fun c : Finset (Fin n → ℝ) => convexHull ℝ (↑c : Set (Fin n → ℝ))) ''
        ↑((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)) := by
    ext S
    constructor
    · rintro ⟨hS, hfull⟩
      obtain ⟨k, hk, r, hr, rfl, htop⟩ := bridge_back a ha l S hS
      have hkm : k = m := by
        have hsurj : Function.Surjective (h ∘ r) := fun j => by
          obtain ⟨v, hv, hvj⟩ := hfull j
          obtain ⟨u, rfl⟩ := (sp_isVertexOf_iff hr v).1 hv
          exact ⟨u, hvj⟩
        have := Fintype.card_le_of_surjective _ hsurj
        simp only [Fintype.card_fin] at this
        omega
      subst hkm
      refine ⟨Finset.univ.image r, Finset.mem_filter.2 ⟨htop rfl, fun j => ?_⟩, hull_image r⟩
      obtain ⟨v, hv, hvj⟩ := hfull j
      obtain ⟨u, rfl⟩ := (sp_isVertexOf_iff hr v).1 hv
      exact ⟨r u, Finset.mem_image_of_mem _ (Finset.mem_univ _), hvj⟩
    · rintro ⟨c, hc, rfl⟩
      rw [Finset.mem_coe, Finset.mem_filter] at hc
      obtain ⟨R, hR, -, -, -, -, -, hsurj⟩ :=
        bridge_fwd a ha l m id Function.injective_id c (by simpa using hc.1)
      have hRc : R = convexHull ℝ (↑c : Set (Fin n → ℝ)) := hsurj Function.surjective_id
      refine ⟨by show convexHull ℝ (↑c : Set (Fin n → ℝ)) ∈ _; rw [← hRc]; exact hR, fun j => ?_⟩
      obtain ⟨v, hv, hvj⟩ := hc.2 j
      obtain ⟨b, hb, rfl, -⟩ := TopL_cells l a ha' _ hc.1
      refine ⟨v, ?_, hvj⟩
      show IsVertexOf v (convexHull ℝ ↑(Finset.univ.image b))
      rw [hull_image, sp_isVertexOf_iff ((isLinIndepPoints_iff_affineIndependent b).2 hb)]
      obtain ⟨u, _, rfl⟩ := Finset.mem_image.1 hv
      exact ⟨u, rfl⟩
  have hinj : Set.InjOn (fun c : Finset (Fin n → ℝ) => convexHull ℝ (↑c : Set (Fin n → ℝ)))
      ↑((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)) := by
    intro c hc c' hc' heq
    obtain ⟨b, hb, rfl, -⟩ := TopL_cells l a ha' c (Finset.mem_filter.1 hc).1
    obtain ⟨b', hb', rfl, -⟩ := TopL_cells l a ha' c' (Finset.mem_filter.1 hc').1
    have hS : simplexSpan b = simplexSpan b' := by
      have := heq
      simp only at this
      rwa [hull_image, hull_image] at this
    have hr := sp_range_eq ((isLinIndepPoints_iff_affineIndependent b).2 hb)
      ((isLinIndepPoints_iff_affineIndependent b').2 hb') hS
    apply Finset.coe_injective
    simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ]
    exact hr
  rw [hset, hinj.ncard_image, Set.ncard_coe_finset]
  exact hodd

end Engelking
