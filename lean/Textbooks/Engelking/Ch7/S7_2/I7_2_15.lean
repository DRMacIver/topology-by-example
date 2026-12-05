import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_14
import Engelking.Ch7.S7_1.I7_1_4
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_6
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_2.I7_2_12
import Engelking.Ch7.S7_2.I7_2_13
import Engelking.Ch7.S7_2.I7_2_14
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem ch7_15_fc_isClosed {A : Set X} (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 h
  exact isClosed_singleton.preimage hg

private theorem ch7_15_fo_isOpen {A : Set X} (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

private theorem ch7_15_fo_compl {A : Set X} (h : IsFunctionallyClosed A) :
    IsFunctionallyOpen Aᶜ := by
  unfold IsFunctionallyOpen
  rw [compl_compl]
  exact h

private theorem ch7_15_fc_union {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) : IsFunctionallyClosed (A ∪ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => g x * h x, hg.mul hh, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem ch7_15_fc_iUnion {m : ℕ} (A : Fin m → Set X)
    (hA : ∀ i, IsFunctionallyClosed (A i)) : IsFunctionallyClosed (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyClosed_iff_exists_real.1 (hA i)
  refine isFunctionallyClosed_iff_exists_real.2
    ⟨fun x => ∏ i, g i x, continuous_finsetProd _ (fun i _ => hg i), ?_⟩
  ext x
  simp [hAg, Finset.prod_eq_zero_iff]

private theorem ch7_15_fo_inter {A B : Set X} (hA : IsFunctionallyOpen A)
    (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (A ∩ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => g x * h x, hg.mul hh, ?_⟩
  ext x
  simp [mul_eq_zero]

private theorem ch7_15_fo_iUnion {m : ℕ} (A : Fin m → Set X)
    (hA : ∀ i, IsFunctionallyOpen (A i)) : IsFunctionallyOpen (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyOpen_iff_exists_real.1 (hA i)
  refine isFunctionallyOpen_iff_exists_real.2
    ⟨fun x => ∑ i, g i x * g i x, continuous_finsetSum _ (fun i _ => (hg i).mul (hg i)), ?_⟩
  ext x
  simp only [hAg, mem_iUnion, mem_preimage, mem_compl_iff, mem_singleton_iff]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg _)]
  simp

private theorem ch7_15_urysohn_fc {C D : Set X} (hC : IsFunctionallyClosed C)
    (hD : IsFunctionallyClosed D) (hCD : C ∩ D = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x ∈ C, f x = 0) ∧ (∀ x ∈ D, f x = 1) := by
  obtain ⟨f, hf, hC', hD'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B hC hD hCD
  refine ⟨fun x => (f x : ℝ), continuous_subtype_val.comp hf, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hC'] at hx
    simp only [mem_preimage, mem_singleton_iff] at hx
    simp [hx]
  · rw [hD'] at hx
    simp only [mem_preimage, mem_singleton_iff] at hx
    simp [hx]

private theorem ch7_15_urysohn_closed [NormalSpace X] {C D : Set X} (hC : IsClosed C)
    (hD : IsClosed D) (hCD : C ∩ D = ∅) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x ∈ C, f x = 0) ∧ (∀ x ∈ D, f x = 1) := by
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hC hD
    (Set.disjoint_iff_inter_eq_empty.2 hCD)
  exact ⟨f, f.continuous, fun x hx => h0 hx, fun x hx => h1 hx⟩

private theorem ch7_15_half_fc {f : X → ℝ} (hf : Continuous f) :
    IsFunctionallyClosed (f ⁻¹' {1/2}) := by
  refine isFunctionallyClosed_iff_exists_real.2 ⟨fun x => f x - 1/2, hf.sub continuous_const, ?_⟩
  ext x
  simp [sub_eq_zero]

private theorem ch7_15_partition_half {A B : Set X} {f : X → ℝ} (hf : Continuous f)
    (hA : ∀ x ∈ A, f x = 0) (hB : ∀ x ∈ B, f x = 1) : IsPartition (f ⁻¹' {1/2}) A B := by
  refine ⟨isClosed_singleton.preimage hf, {x | f x < 1/2}, {x | 1/2 < f x},
    isOpen_lt hf continuous_const, isOpen_lt continuous_const hf, ?_, ?_, ?_, ?_⟩
  · intro x hx
    show f x < 1/2
    rw [hA x hx]
    norm_num
  · intro x hx
    show 1/2 < f x
    rw [hB x hx]
    norm_num
  · ext x
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    linarith
  · ext x
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff, mem_union, mem_ofPred_eq]
    constructor
    · intro h
      exact lt_or_gt_of_ne h
    · rintro (h | h) h'
      · linarith
      · linarith

omit [TopologicalSpace X] in
/-- Core of the necessity direction: the Urysohn level sets `f i ⁻¹' {1/2}` have empty total
intersection, because a point in all of them lies in every `U' j` and cannot lie in the closed cover. -/
private theorem ch7_15_necessity_core {n : ℕ} (B : Fin (n + 1) → Set X)
    (U F : Fin (n + 2) → Set X) (f : Fin (n + 1) → X → ℝ)
    (hU : ⋂ i, U i = ∅) (hFcov : ⋃ i, F i = univ) (hFU : ∀ i, F i ⊆ U i)
    (hf0 : ∀ i, ∀ x ∈ (U (Fin.castSucc i))ᶜ, f i x = 0)
    (hf1 : ∀ i, ∀ x ∈ F (Fin.castSucc i) ∪ B i, f i x = 1) :
    ⋂ i, (f i ⁻¹' {1/2}) = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hxL : ∀ i, f i x = 1/2 := fun i => by
    have := Set.mem_iInter.1 hx i
    simpa using this
  have hxU : ∀ i : Fin (n + 1), x ∈ U (Fin.castSucc i) := by
    intro i
    by_contra h
    have h0 := hf0 i x h
    rw [hxL i] at h0
    norm_num at h0
  have hxF : ∀ i : Fin (n + 1), x ∉ F (Fin.castSucc i) := by
    intro i h
    have h1 := hf1 i x (Or.inl h)
    rw [hxL i] at h1
    norm_num at h1
  have hlast : x ∈ F (Fin.last (n + 1)) := by
    have hcov : x ∈ ⋃ i, F i := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hcov
    induction j using Fin.lastCases with
    | last => exact hj
    | cast i => exact absurd hj (hxF i)
  have hall : x ∈ ⋂ j, U j := by
    refine mem_iInter.2 fun j => ?_
    induction j using Fin.lastCases with
    | last => exact hFU _ hlast
    | cast i => exact hxU i
  rw [hU] at hall
  exact hall

omit [TopologicalSpace X] in
/-- Core of the sufficiency direction: from a partition family `L` (with `P i`, `Q i` the open
sets of the partitions) one builds the shrinking `Q` on the first `n+1` indices and
`U (last) ∩ ⋃ P` on the last index. -/
private theorem ch7_15_sufficiency_core {n : ℕ} (U F : Fin (n + 2) → Set X)
    (hFcov : ⋃ i, F i = univ) (hFU : ∀ i, F i ⊆ U i)
    (P Q L : Fin (n + 1) → Set X)
    (hPQ : ∀ i, P i ∩ Q i = ∅) (hLc : ∀ i, (L i)ᶜ = P i ∪ Q i)
    (hAP : ∀ i, (U (Fin.castSucc i))ᶜ ⊆ P i) (hFQ : ∀ i, F (Fin.castSucc i) ⊆ Q i)
    (hL : ⋂ i, L i = ∅) :
    ∃ W : Fin (n + 2) → Set X, (∀ i, W (Fin.castSucc i) = Q i) ∧
      W (Fin.last (n + 1)) = U (Fin.last (n + 1)) ∩ ⋃ i, P i ∧
      IsCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅ := by
  obtain ⟨W, hWc, hWl⟩ : ∃ W : Fin (n + 2) → Set X, (∀ i, W (Fin.castSucc i) = Q i) ∧
      W (Fin.last (n + 1)) = U (Fin.last (n + 1)) ∩ ⋃ i, P i :=
    ⟨Fin.snoc (α := fun _ => Set X) Q (U (Fin.last (n + 1)) ∩ ⋃ i, P i),
      fun i => by simp, by simp⟩
  have hcov : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun x => ?_
    rw [mem_iUnion]
    by_cases hxU : x ∈ U (Fin.last (n + 1))
    · have hex : ∃ i, x ∉ L i := by
        by_contra h
        exact (Set.eq_empty_iff_forall_notMem.1 hL) x
          (mem_iInter.2 fun i => by_contra fun hi => h ⟨i, hi⟩)
      obtain ⟨i, hi⟩ := hex
      have hx : x ∈ (L i)ᶜ := hi
      rw [hLc i] at hx
      rcases hx with hP | hQ
      · exact ⟨Fin.last (n + 1), by rw [hWl]; exact ⟨hxU, mem_iUnion.2 ⟨i, hP⟩⟩⟩
      · exact ⟨Fin.castSucc i, by rw [hWc]; exact hQ⟩
    · have hcov' : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hcov'
      induction j using Fin.lastCases with
      | last => exact absurd (hFU _ hj) hxU
      | cast i => exact ⟨Fin.castSucc i, by rw [hWc]; exact hFQ i hj⟩
  have hsub : IsShrinking U W := by
    refine ⟨hcov, fun j => ?_⟩
    induction j using Fin.lastCases with
    | last => rw [hWl]; exact inter_subset_left
    | cast i =>
      rw [hWc]
      intro x hx
      by_contra hxU
      exact (Set.eq_empty_iff_forall_notMem.1 (hPQ i)) x ⟨hAP i hxU, hx⟩
  have hempty : ⋂ i, W i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hlast := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hWl] at hlast
    obtain ⟨i, hi⟩ := mem_iUnion.1 hlast.2
    have hq := Set.mem_iInter.1 hx (Fin.castSucc i)
    rw [hWc] at hq
    exact (Set.eq_empty_iff_forall_notMem.1 (hPQ i)) x ⟨hi, hq⟩
  exact ⟨W, hWc, hWl, hcov, hsub, hempty⟩

/-- Necessity, Tychonoff case: from `dim X ≤ n` build the family of functionally closed sets
`Bp` (the `B i`, and the union of the `A i` as the last member), shrink the complements, swell
the closed cover, and separate with Urysohn functions. -/
private theorem ch7_15_nec_T (hX : IsTychonoff X) (n : ℕ) (hD : DimLE (n : ℤ) X)
    (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ := by
  obtain ⟨Bp, hBp_cs, hBp_last⟩ : ∃ Bp : Fin (n + 2) → Set X,
      (∀ i, Bp (Fin.castSucc i) = B i) ∧ Bp (Fin.last (n + 1)) = ⋃ j, A j :=
    ⟨Fin.snoc (α := fun _ => Set X) B (⋃ j, A j), fun i => by simp, by simp⟩
  have hBp_fc : ∀ i, IsFunctionallyClosed (Bp i) := by
    intro i
    induction i using Fin.lastCases with
    | last => rw [hBp_last]; exact ch7_15_fc_iUnion A (fun j => (hAB j).1)
    | cast i => rw [hBp_cs]; exact (hAB i).2.1
  have hBp_empty : ⋂ i, Bp i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hl := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hBp_last] at hl
    obtain ⟨j, hj⟩ := mem_iUnion.1 hl
    have hc := Set.mem_iInter.1 hx (Fin.castSucc j)
    rw [hBp_cs] at hc
    exact Set.disjoint_left.1 (hAB j).2.2 hj hc
  have hV : IsFunctionallyOpenCover (fun i => (Bp i)ᶜ) := by
    refine ⟨?_, fun i => ch7_15_fo_compl (hBp_fc i)⟩
    show ⋃ i, (Bp i)ᶜ = univ
    rw [← compl_iInter, hBp_empty, compl_empty]
  have hGall : ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
      ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
        OrderLE V (n : ℤ) :=
    ((dim_le_tfae_of_isTychonoff hX n).out 1 2).1 ((dim_le_iff X n).2 hD)
  obtain ⟨G, hGsh, hGfo, hGord⟩ := hGall (n + 2) _ hV
  have hGe : ⋂ i, G i = ∅ := by
    have := hGord Finset.univ (by simp)
    simpa using this
  have hGcov : ⋃ i, G i = univ := hGsh.1
  have hFfc : ∀ i, IsFunctionallyClosed ((G i)ᶜ) := fun i => hGfo i
  have hFsub : ∀ i, Bp i ⊆ (G i)ᶜ := fun i x hx hg => hGsh.2 i hg hx
  have hFcov : ⋃ i, (G i)ᶜ = univ := by
    rw [← compl_iInter, hGe, compl_empty]
  have hFe : ⋂ i, (G i)ᶜ = ∅ := by
    rw [← compl_iUnion, hGcov, compl_univ]
  obtain ⟨U, hUsw, hUfo⟩ :=
    exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed (fun i => (G i)ᶜ) hFfc
  have hUe : ⋂ i, U i = ∅ := by
    have h := (hUsw.2 Finset.univ).1 (by simpa using hFe)
    simpa using h
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, (G i)ᶜ := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, hUsw.1 i hi⟩
  have hAU : ∀ i, A i ⊆ U (Fin.last (n + 1)) := by
    intro i x hx
    have hx' : x ∈ Bp (Fin.last (n + 1)) := by
      rw [hBp_last]
      exact mem_iUnion.2 ⟨i, hx⟩
    exact hUsw.1 _ (hFsub _ hx')
  obtain ⟨U', hU'cs, hU'last⟩ : ∃ U' : Fin (n + 2) → Set X,
      (∀ i : Fin (n + 1), U' (Fin.castSucc i) = U (Fin.castSucc i) ∩ (A i)ᶜ) ∧
      U' (Fin.last (n + 1)) = U (Fin.last (n + 1)) :=
    ⟨Fin.snoc (α := fun _ => Set X) (fun i => U (Fin.castSucc i) ∩ (A i)ᶜ)
      (U (Fin.last (n + 1))), fun i => by simp, by simp⟩
  have hU'fo : ∀ j, IsFunctionallyOpen (U' j) := by
    intro j
    induction j using Fin.lastCases with
    | last => rw [hU'last]; exact hUfo _
    | cast i => rw [hU'cs]; exact ch7_15_fo_inter (hUfo _) (ch7_15_fo_compl (hAB i).1)
  have hU'sub : ∀ j, U' j ⊆ U j := by
    intro j
    induction j using Fin.lastCases with
    | last => simp [hU'last]
    | cast i => rw [hU'cs]; exact inter_subset_left
  have hU'e : ⋂ j, U' j = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    apply (Set.eq_empty_iff_forall_notMem.1 hUe) x
    exact mem_iInter.2 fun j => hU'sub j (mem_iInter.1 hx j)
  have hU'cov : ⋃ j, U' j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hxl : x ∈ U (Fin.last (n + 1))
    · exact mem_iUnion.2 ⟨Fin.last (n + 1), by rw [hU'last]; exact hxl⟩
    · have hx : x ∈ ⋃ j, U j := by
        rw [hUcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      induction j using Fin.lastCases with
      | last => exact absurd hj hxl
      | cast i =>
        refine mem_iUnion.2 ⟨Fin.castSucc i, ?_⟩
        rw [hU'cs]
        exact ⟨hj, fun hai => hxl (hAU i hai)⟩
  have hB_sub : ∀ i, B i ⊆ U' (Fin.castSucc i) := by
    intro i x hx
    have hxB : x ∈ Bp (Fin.castSucc i) := by
      rw [hBp_cs]
      exact hx
    rw [hU'cs]
    exact ⟨hUsw.1 (Fin.castSucc i) (hFsub _ hxB),
      fun hai => Set.disjoint_left.1 (hAB i).2.2 hai hx⟩
  obtain ⟨Fp, -, hFpsh, hFpfc, -, -, -⟩ :=
    exists_shrinkings_of_isFunctionallyOpenCover (n + 2) U' ⟨hU'cov, hU'fo⟩
  have hD_fc : ∀ i, IsFunctionallyClosed (Fp (Fin.castSucc i) ∪ B i) :=
    fun i => ch7_15_fc_union (hFpfc _) (hAB i).2.1
  have hCD : ∀ i, (U' (Fin.castSucc i))ᶜ ∩ (Fp (Fin.castSucc i) ∪ B i) = ∅ := by
    intro i
    apply Set.eq_empty_iff_forall_notMem.2
    rintro x ⟨hxC, hxD⟩
    apply hxC
    rcases hxD with h | h
    · exact hFpsh.2 _ h
    · exact hB_sub i h
  choose f hf hf0 hf1 using fun i =>
    ch7_15_urysohn_fc (hU'fo (Fin.castSucc i)) (hD_fc i) (hCD i)
  have hcore := ch7_15_necessity_core B U' Fp f hU'e hFpsh.1 hFpsh.2
    (fun i x hx => hf0 i x hx) (fun i x hx => hf1 i x hx)
  have hAU' : ∀ i, A i ⊆ (U' (Fin.castSucc i))ᶜ := fun i x hx hu => by
    rw [hU'cs] at hu
    exact hu.2 hx
  refine ⟨fun i => f i ⁻¹' {1/2}, fun i => ⟨ch7_15_half_fc (hf i),
    ch7_15_partition_half (hf i) (fun x hx => hf0 i x (hAU' i hx))
      (fun x hx => hf1 i x (Or.inr hx))⟩, hcore⟩

/-- Necessity, normal case: the same argument as `ch7_15_nec_T` with open covers, closed
shrinkings and closed Urysohn data. -/
private theorem ch7_15_nec_N (hX : IsNormalSpace X) (n : ℕ) (hD : DimLE (n : ℤ) X)
    (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨Bp, hBp_cs, hBp_last⟩ : ∃ Bp : Fin (n + 2) → Set X,
      (∀ i, Bp (Fin.castSucc i) = B i) ∧ Bp (Fin.last (n + 1)) = ⋃ j, A j :=
    ⟨Fin.snoc (α := fun _ => Set X) B (⋃ j, A j), fun i => by simp, by simp⟩
  have hBp_cl : ∀ i, IsClosed (Bp i) := by
    intro i
    induction i using Fin.lastCases with
    | last => rw [hBp_last]; exact isClosed_iUnion_of_finite (fun j => (hAB j).1)
    | cast i => rw [hBp_cs]; exact (hAB i).2.1
  have hBp_empty : ⋂ i, Bp i = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hl := Set.mem_iInter.1 hx (Fin.last (n + 1))
    rw [hBp_last] at hl
    obtain ⟨j, hj⟩ := mem_iUnion.1 hl
    have hc := Set.mem_iInter.1 hx (Fin.castSucc j)
    rw [hBp_cs] at hc
    exact Set.disjoint_left.1 (hAB j).2.2 hj hc
  have hV : IsOpenCover (fun i => (Bp i)ᶜ) := by
    refine ⟨?_, fun i => (hBp_cl i).isOpen_compl⟩
    show ⋃ i, (Bp i)ᶜ = univ
    rw [← compl_iInter, hBp_empty, compl_empty]
  have hGall : ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
      ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsOpen (V i)) ∧ OrderLE V (n : ℤ) :=
    ((tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)).out 1 3).1
      ((dim_le_iff X n).2 hD)
  obtain ⟨G, hGsh, hGo, hGord⟩ := hGall (n + 2) _ hV
  have hGe : ⋂ i, G i = ∅ := by
    have := hGord Finset.univ (by simp)
    simpa using this
  have hGcov : ⋃ i, G i = univ := hGsh.1
  have hFcl : ∀ i, IsClosed ((G i)ᶜ) := fun i => (hGo i).isClosed_compl
  have hFsub : ∀ i, Bp i ⊆ (G i)ᶜ := fun i x hx hg => hGsh.2 i hg hx
  have hFcov : ⋃ i, (G i)ᶜ = univ := by
    rw [← compl_iInter, hGe, compl_empty]
  have hFe : ⋂ i, (G i)ᶜ = ∅ := by
    rw [← compl_iUnion, hGcov, compl_univ]
  obtain ⟨U, hUsw, hUfo⟩ :=
    exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace hX (fun i => (G i)ᶜ) hFcl
  have hUo : ∀ i, IsOpen (U i) := fun i => ch7_15_fo_isOpen (hUfo i)
  have hUe : ⋂ i, U i = ∅ := by
    have h := (hUsw.2 Finset.univ).1 (by simpa using hFe)
    simpa using h
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, (G i)ᶜ := by
      rw [hFcov]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, hUsw.1 i hi⟩
  have hAU : ∀ i, A i ⊆ U (Fin.last (n + 1)) := by
    intro i x hx
    have hx' : x ∈ Bp (Fin.last (n + 1)) := by
      rw [hBp_last]
      exact mem_iUnion.2 ⟨i, hx⟩
    exact hUsw.1 _ (hFsub _ hx')
  obtain ⟨U', hU'cs, hU'last⟩ : ∃ U' : Fin (n + 2) → Set X,
      (∀ i : Fin (n + 1), U' (Fin.castSucc i) = U (Fin.castSucc i) ∩ (A i)ᶜ) ∧
      U' (Fin.last (n + 1)) = U (Fin.last (n + 1)) :=
    ⟨Fin.snoc (α := fun _ => Set X) (fun i => U (Fin.castSucc i) ∩ (A i)ᶜ)
      (U (Fin.last (n + 1))), fun i => by simp, by simp⟩
  have hU'o : ∀ j, IsOpen (U' j) := by
    intro j
    induction j using Fin.lastCases with
    | last => rw [hU'last]; exact hUo _
    | cast i => rw [hU'cs]; exact (hUo _).inter (hAB i).1.isOpen_compl
  have hU'sub : ∀ j, U' j ⊆ U j := by
    intro j
    induction j using Fin.lastCases with
    | last => simp [hU'last]
    | cast i => rw [hU'cs]; exact inter_subset_left
  have hU'e : ⋂ j, U' j = ∅ := by
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    apply (Set.eq_empty_iff_forall_notMem.1 hUe) x
    exact mem_iInter.2 fun j => hU'sub j (mem_iInter.1 hx j)
  have hU'cov : ⋃ j, U' j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hxl : x ∈ U (Fin.last (n + 1))
    · exact mem_iUnion.2 ⟨Fin.last (n + 1), by rw [hU'last]; exact hxl⟩
    · have hx : x ∈ ⋃ j, U j := by
        rw [hUcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      induction j using Fin.lastCases with
      | last => exact absurd hj hxl
      | cast i =>
        refine mem_iUnion.2 ⟨Fin.castSucc i, ?_⟩
        rw [hU'cs]
        exact ⟨hj, fun hai => hxl (hAU i hai)⟩
  have hB_sub : ∀ i, B i ⊆ U' (Fin.castSucc i) := by
    intro i x hx
    have hxB : x ∈ Bp (Fin.castSucc i) := by
      rw [hBp_cs]
      exact hx
    rw [hU'cs]
    exact ⟨hUsw.1 (Fin.castSucc i) (hFsub _ hxB),
      fun hai => Set.disjoint_left.1 (hAB i).2.2 hai hx⟩
  obtain ⟨Fp, -, hFpsh, hFpfc, -, -, -⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX (n + 2) U' ⟨hU'cov, hU'o⟩
  have hD_cl : ∀ i, IsClosed (Fp (Fin.castSucc i) ∪ B i) :=
    fun i => (ch7_15_fc_isClosed (hFpfc _)).union (hAB i).2.1
  have hCD : ∀ i, (U' (Fin.castSucc i))ᶜ ∩ (Fp (Fin.castSucc i) ∪ B i) = ∅ := by
    intro i
    apply Set.eq_empty_iff_forall_notMem.2
    rintro x ⟨hxC, hxD⟩
    apply hxC
    rcases hxD with h | h
    · exact hFpsh.2 _ h
    · exact hB_sub i h
  choose f hf hf0 hf1 using fun i =>
    ch7_15_urysohn_closed (hU'o (Fin.castSucc i)).isClosed_compl (hD_cl i) (hCD i)
  have hcore := ch7_15_necessity_core B U' Fp f hU'e hFpsh.1 hFpsh.2
    (fun i x hx => hf0 i x hx) (fun i x hx => hf1 i x hx)
  have hAU' : ∀ i, A i ⊆ (U' (Fin.castSucc i))ᶜ := fun i x hx hu => by
    rw [hU'cs] at hu
    exact hu.2 hx
  refine ⟨fun i => f i ⁻¹' {1/2}, fun i => ⟨isClosed_singleton.preimage (hf i),
    ch7_15_partition_half (hf i) (fun x hx => hf0 i x (hAU' i hx))
      (fun x hx => hf1 i x (Or.inr hx))⟩, hcore⟩

/-- Sufficiency, Tychonoff case: the partition property gives, for a functionally open cover
`U` of `n+2` members, the functionally open shrinking `W` with empty total intersection. -/
private theorem ch7_15_suf_T (hX : IsTychonoff X) (n : ℕ)
    (hP : ∀ A B : Fin (n + 1) → Set X,
      (∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅) :
    DimLE (n : ℤ) X := by
  refine (dim_le_iff X n).1 (dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty hX n ?_)
  intro U hU
  obtain ⟨F, -, hFsh, hFfc, -, -, -⟩ :=
    exists_shrinkings_of_isFunctionallyOpenCover (n + 2) U hU
  obtain ⟨L, hLp, hLe⟩ := hP (fun i => (U (Fin.castSucc i))ᶜ) (fun i => F (Fin.castSucc i))
    (fun i => ⟨hU.2 _, hFfc _, Set.disjoint_left.2 fun x hxU hxF => hxU (hFsh.2 _ hxF)⟩)
  choose P Q hPo hQo hAP hBQ hPQ hLc using fun i => (hLp i).2.exists_open
  have hfo : ∀ i, IsFunctionallyOpen (P i) ∧ IsFunctionallyOpen (Q i) := fun i =>
    isFunctionallyOpen_of_functionallyClosed_partition (hLp i).1 (hLp i).2 (P i) (Q i)
      (hPo i) (hQo i) (hAP i) (hBQ i) (hPQ i) (hLc i)
  obtain ⟨W, hWc, hWl, hWcov, hWsh, hWe⟩ :=
    ch7_15_sufficiency_core U F hFsh.1 hFsh.2 P Q L hPQ hLc hAP hBQ hLe
  refine ⟨W, ⟨hWcov, ?_⟩, hWsh, hWe⟩
  intro j
  induction j using Fin.lastCases with
  | last => rw [hWl]; exact ch7_15_fo_inter (hU.2 _) (ch7_15_fo_iUnion P (fun i => (hfo i).1))
  | cast i => rw [hWc]; exact (hfo i).2

/-- Sufficiency, normal case: the closed partition property gives the open shrinking. -/
private theorem ch7_15_suf_N (hX : IsNormalSpace X) (n : ℕ)
    (hP : ∀ A B : Fin (n + 1) → Set X,
      (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅) :
    DimLE (n : ℤ) X := by
  refine (dim_le_iff X n).1 (dim_le_of_forall_open_shrinking_iInter_eq_empty hX n ?_)
  intro U hU
  obtain ⟨F, -, hFsh, hFfc, -, -, -⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX (n + 2) U hU
  obtain ⟨L, hLp, hLe⟩ := hP (fun i => (U (Fin.castSucc i))ᶜ) (fun i => F (Fin.castSucc i))
    (fun i => ⟨(hU.2 _).isClosed_compl, ch7_15_fc_isClosed (hFfc _),
      Set.disjoint_left.2 fun x hxU hxF => hxU (hFsh.2 _ hxF)⟩)
  choose P Q hPo hQo hAP hBQ hPQ hLc using fun i => (hLp i).2.exists_open
  obtain ⟨W, hWc, hWl, hWcov, hWsh, hWe⟩ :=
    ch7_15_sufficiency_core U F hFsh.1 hFsh.2 P Q L hPQ hLc hAP hBQ hLe
  refine ⟨W, ⟨hWcov, ?_⟩, hWsh, hWe⟩
  intro j
  induction j using Fin.lastCases with
  | last => rw [hWl]; exact (hU.2 _).inter (isOpen_iUnion (fun i => hPo i))
  | cast i => rw [hWc]; exact hQo i

end Helpers

/-- Engelking 7.2.15. For a Tychonoff space `X` and a natural number `n`, covering dimension at most `n` is equivalent
to the following partition property: for every family of `n + 1` pairs of disjoint functionally closed sets, there are
functionally closed partitions `L i` between the `i`-th pair whose intersection is empty. -/
theorem dimLE_iff_functionallyClosed_partition_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    DimLE (n : ℤ) X ↔
      ∀ A B : Fin (n + 1) → Set X,
        (∀ i, IsFunctionallyClosed (A i) ∧ IsFunctionallyClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsFunctionallyClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ :=
  ⟨fun hD A B hAB => ch7_15_nec_T hX n hD A B hAB, fun hP => ch7_15_suf_T hX n hP⟩

/-- Engelking 7.2.15. For a normal space `X` and a natural number `n`, covering dimension at most `n` is equivalent
to the closed version of the partition property: for every family of `n + 1` pairs of disjoint closed sets, there are
closed partitions `L i` between the `i`-th pair whose intersection is empty. -/
theorem dimLE_iff_closed_partition_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    DimLE (n : ℤ) X ↔
      ∀ A B : Fin (n + 1) → Set X,
        (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
        ∃ L : Fin (n + 1) → Set X,
          (∀ i, IsClosed (L i) ∧ IsPartition (L i) (A i) (B i)) ∧ ⋂ i, L i = ∅ :=
  ⟨fun hD A B hAB => ch7_15_nec_N hX n hD A B hAB, fun hP => ch7_15_suf_N hX n hP⟩

end Engelking
