import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_4
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- In an extremally disconnected space the closure of an open set is clopen. -/
private lemma isClopen_closure_of_isOpen (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {U : Set X} (hU : IsOpen U) : IsClopen (closure U) :=
  ⟨isClosed_closure, hED U hU⟩

/-- The indicator function of a clopen set is continuous. -/
private lemma continuous_indicator_clopen {C : Set X} (hC : IsClopen C) :
    Continuous (C.indicator (fun _ => (1 : ℝ))) := by
  classical
  have h : Continuous (C.piecewise (fun _ => (1 : ℝ)) (fun _ => (0 : ℝ))) := by
    refine Continuous.piecewise ?_ continuous_const continuous_const
    intro a ha
    rw [hC.frontier_eq] at ha
    exact absurd ha (Set.notMem_empty a)
  convert h using 1
  funext x
  by_cases hx : x ∈ C <;> simp [Set.indicator, Set.piecewise, hx]

/-- A continuous function which is `< 1/2` on `A` yields a clopen set containing `A` on which it is `≤ 1/2`. -/
private lemma exists_clopen_of_lt (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {φ : X → ℝ} (hφ : Continuous φ) {A : Set X} (hA : ∀ x ∈ A, φ x < 1 / 2) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ ∀ x ∈ U, φ x ≤ 1 / 2 := by
  have hO : IsOpen {x | φ x < 1 / 2} := isOpen_lt hφ continuous_const
  have hsub : closure {x | φ x < 1 / 2} ⊆ {x | φ x ≤ 1 / 2} :=
    closure_minimal (fun x hx => show φ x ≤ 1 / 2 from le_of_lt hx) (isClosed_le hφ continuous_const)
  exact ⟨closure {x | φ x < 1 / 2}, isClopen_closure_of_isOpen hED hO,
    fun x hx => subset_closure (hA x hx), fun x hx => hsub hx⟩

/-- In a regular space, a point off a closed set has a clopen neighbourhood missing the set. -/
private lemma exists_clopen_nhd_disjoint (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    (hreg : IsRegularSpace X) {x : X} {F : Set X} (hF : IsClosed F) (hx : x ∉ F) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ Fᶜ := by
  obtain ⟨U₁, U₂, h1, h2, hx1, hF2, hdis⟩ := hreg.2 x F hF hx
  have hdis' : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdis
  have hsub : closure U₁ ⊆ U₂ᶜ :=
    closure_minimal (fun y hy hy2 => Set.disjoint_left.1 hdis' hy hy2) h2.isClosed_compl
  refine ⟨closure U₁, isClopen_closure_of_isOpen hED h1, subset_closure hx1, ?_⟩
  intro y hy hyF
  exact hsub hy (hF2 hyF)

/-- Shrinking lemma: for finitely many nonnegative continuous functions and a clopen set `F` covered by the
cozero sets of those functions, there are pairwise disjoint clopen sets inside the cozero sets covering `F`. -/
private lemma shrink_clopen (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {ι : Type*} [DecidableEq ι] (g : ι → X → ℝ) (hg : ∀ i, Continuous (g i))
    (hnn : ∀ i x, 0 ≤ g i x) (s : Finset ι) :
    ∀ F : Set X, IsClopen F → (∀ x ∈ F, ∃ i ∈ s, g i x ≠ 0) →
      ∃ C : ι → Set X, (∀ i ∈ s, IsClopen (C i) ∧ C i ⊆ F ∧ C i ⊆ {x | g i x ≠ 0}) ∧
        (∀ i ∈ s, ∀ j ∈ s, i ≠ j → Disjoint (C i) (C j)) ∧ F ⊆ ⋃ i ∈ s, C i := by
  induction s using Finset.induction_on with
  | empty =>
    intro F _ hcov
    refine ⟨fun _ => ∅, by simp, by simp, ?_⟩
    intro x hx
    obtain ⟨i, hi, -⟩ := hcov x hx
    exact absurd hi (Finset.notMem_empty i)
  | insert a s ha ih =>
    intro F hF hcov
    obtain ⟨q, hq⟩ : ∃ q : X → ℝ, ∀ x, q x = ∑ i ∈ s, g i x := ⟨fun x => ∑ i ∈ s, g i x, fun x => rfl⟩
    obtain ⟨ind, hind⟩ : ∃ ind : X → ℝ, ∀ x, ind x = Fᶜ.indicator (fun _ => (1 : ℝ)) x :=
      ⟨_, fun x => rfl⟩
    have hqc : Continuous q := by
      have : q = fun x => ∑ i ∈ s, g i x := funext hq
      rw [this]
      exact continuous_finsetSum _ (fun i _ => hg i)
    have hind_c : Continuous ind := by
      have : ind = Fᶜ.indicator (fun _ => (1 : ℝ)) := funext hind
      rw [this]
      exact continuous_indicator_clopen hF.compl
    have hq_nn : ∀ x, 0 ≤ q x := fun x => by
      rw [hq]; exact Finset.sum_nonneg (fun i _ => hnn i x)
    have hind0 : ∀ x ∈ F, ind x = 0 := fun x hx => by
      rw [hind, Set.indicator_of_notMem (show x ∉ Fᶜ from fun h => h hx)]
    have hind1 : ∀ x, x ∉ F → ind x = 1 := fun x hx => by
      rw [hind, Set.indicator_of_mem (show x ∈ Fᶜ from hx)]
    have hind_nn : ∀ x, 0 ≤ ind x := fun x => by
      by_cases hx : x ∈ F
      · rw [hind0 x hx]
      · rw [hind1 x hx]; norm_num
    have hd_pos : ∀ x, 0 < g a x + q x + ind x := by
      intro x
      have hpn := hnn a x
      have hqn := hq_nn x
      by_cases hx : x ∈ F
      · obtain ⟨i, hi, hne⟩ := hcov x hx
        have hpos := lt_of_le_of_ne (hnn i x) (Ne.symm hne)
        rcases Finset.mem_insert.1 hi with rfl | hi'
        · rw [hind0 x hx]; linarith
        · have h1 : g i x ≤ q x := by
            rw [hq]; exact Finset.single_le_sum (fun j _ => hnn j x) hi'
          rw [hind0 x hx]; linarith
      · rw [hind1 x hx]; linarith [hind_nn x]
    obtain ⟨φ, hφdef⟩ : ∃ φ : X → ℝ, ∀ x, φ x = q x / (g a x + q x + ind x) :=
      ⟨fun x => q x / (g a x + q x + ind x), fun x => rfl⟩
    have hφc : Continuous φ := by
      have : φ = fun x => q x / (g a x + q x + ind x) := funext hφdef
      rw [this]
      exact hqc.div (((hg a).add hqc).add hind_c) (fun x => (hd_pos x).ne')
    -- the clopen set `U` separating the closed piece `F ∩ {q = 0}` from `F ∩ {g a = 0}`
    have hK : ∀ x ∈ F ∩ {x | q x = 0}, φ x < 1 / 2 := by
      intro x hx
      have hq0 : q x = 0 := hx.2
      rw [hφdef, hq0, zero_div]
      norm_num
    obtain ⟨U, hU, hKU, hUφ⟩ := exists_clopen_of_lt hED hφc hK
    have hC0 : IsClopen (U ∩ F) := hU.inter hF
    have hC0g : U ∩ F ⊆ {x | g a x ≠ 0} := by
      intro x hx
      by_contra hga
      have hga0 : g a x = 0 := not_not.1 hga
      obtain ⟨i, hi, hne⟩ := hcov x hx.2
      rcases Finset.mem_insert.1 hi with rfl | hi'
      · exact hne hga0
      · have hqpos : 0 < q x := by
          rw [hq]
          exact lt_of_lt_of_le (lt_of_le_of_ne (hnn i x) (Ne.symm hne))
            (Finset.single_le_sum (fun j _ => hnn j x) hi')
        have h1 : φ x = 1 := by
          rw [hφdef, hga0, hind0 x hx.2, zero_add, add_zero, div_self hqpos.ne']
        have := hUφ x hx.1
        linarith
    have hF'' : IsClopen (F ∩ (U ∩ F)ᶜ) := hF.inter hC0.compl
    have hcov'' : ∀ x ∈ F ∩ (U ∩ F)ᶜ, ∃ i ∈ s, g i x ≠ 0 := by
      intro x hx
      by_contra hno
      simp only [not_exists, not_and, ne_eq, not_not] at hno
      have hq0 : q x = 0 := by
        rw [hq]; exact Finset.sum_eq_zero (fun i hi => hno i hi)
      exact hx.2 ⟨hKU ⟨hx.1, hq0⟩, hx.1⟩
    obtain ⟨C', hC', hdisj', hcov'⟩ := ih (F ∩ (U ∩ F)ᶜ) hF'' hcov''
    refine ⟨Function.update C' a (U ∩ F), ?_, ?_, ?_⟩
    · intro i hi
      rcases Finset.mem_insert.1 hi with rfl | hi
      · rw [Function.update_self]
        exact ⟨hC0, inter_subset_right, hC0g⟩
      · have hia : i ≠ a := fun h => ha (h ▸ hi)
        rw [Function.update_of_ne hia]
        exact ⟨(hC' i hi).1, (hC' i hi).2.1.trans inter_subset_left, (hC' i hi).2.2⟩
    · intro i hi j hj hij
      rcases Finset.mem_insert.1 hi with hia | hi' <;> rcases Finset.mem_insert.1 hj with hja | hj'
      · exact absurd (hia.trans hja.symm) hij
      · rw [hia, Function.update_self, Function.update_of_ne (show j ≠ a from fun h => ha (h ▸ hj'))]
        exact Set.disjoint_left.2 (fun y hy1 hy2 => ((hC' j hj').2.1 hy2).2 hy1)
      · rw [hja, Function.update_self, Function.update_of_ne (show i ≠ a from fun h => ha (h ▸ hi'))]
        exact Set.disjoint_left.2 (fun y hy1 hy2 => ((hC' i hi').2.1 hy1).2 hy2)
      · rw [Function.update_of_ne (show i ≠ a from fun h => ha (h ▸ hi')),
          Function.update_of_ne (show j ≠ a from fun h => ha (h ▸ hj'))]
        exact hdisj' i hi' j hj' hij
    · intro x hx
      by_cases hxC : x ∈ U ∩ F
      · exact Set.mem_iUnion₂.2 ⟨a, Finset.mem_insert_self a s, by rw [Function.update_self]; exact hxC⟩
      · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (hcov' ⟨hx, hxC⟩)
        refine Set.mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, ?_⟩
        have hia : i ≠ a := fun h => ha (h ▸ hi)
        rw [Function.update_of_ne hia]
        exact hxi

end Helpers

/-- Engelking 6.2.25. Every non-empty extremally disconnected regular space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_nonempty_extremallyDisconnected_regular
    {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hED : IsExtremallyDisconnected X) (hreg : IsRegularSpace X) :
    IsStronglyZeroDimensional X := by
  have hT2 : T2Space X := (isExtremallyDisconnected_iff.1 hED).1
  have hED' : ∀ U : Set X, IsOpen U → IsOpen (closure U) := (isExtremallyDisconnected_iff.1 hED).2
  have := hT2
  have hT : IsTychonoff X := by
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    obtain ⟨U, hU, hxU, hUF⟩ := exists_clopen_nhd_disjoint hED' hreg hF hx
    have hr : Continuous (Uᶜ.indicator (fun _ => (1 : ℝ))) := continuous_indicator_clopen hU.compl
    have hr01 : ∀ y, 0 ≤ Uᶜ.indicator (fun _ => (1 : ℝ)) y ∧ Uᶜ.indicator (fun _ => (1 : ℝ)) y ≤ 1 := by
      intro y
      by_cases hy : y ∈ Uᶜ
      · simp [Set.indicator_of_mem hy]
      · simp [Set.indicator_of_notMem hy]
    refine ⟨fun y => ⟨Uᶜ.indicator (fun _ => (1 : ℝ)) y, hr01 y⟩, hr.subtype_mk (fun y => hr01 y), ?_, ?_⟩
    · apply Subtype.ext
      simp [Set.indicator_of_notMem (show x ∉ Uᶜ from fun h => h hxU)]
    · intro y hy
      apply Subtype.ext
      simp [Set.indicator_of_mem (show y ∈ Uᶜ from fun h => hUF h hy)]
  refine ⟨hne, hT, ?_⟩
  intro k U hU
  obtain ⟨hcovU, hfo⟩ := hU
  have hfo' : ∀ i, ∃ f : X → unitInterval, Continuous f ∧ (U i)ᶜ = f ⁻¹' {0} := fun i => hfo i
  choose f hfc hfeq using hfo'
  have hgc : ∀ i, Continuous (fun x => (f i x : ℝ)) := fun i => continuous_subtype_val.comp (hfc i)
  have hgnn : ∀ i x, 0 ≤ (f i x : ℝ) := fun i x => (f i x).2.1
  have hzero : ∀ i x, ((f i x : unitInterval) : ℝ) = 0 ↔ f i x = 0 := fun i x =>
    ⟨fun h => Subtype.ext h, fun h => by rw [h]; rfl⟩
  have hmem : ∀ i x, x ∈ U i ↔ (f i x : ℝ) ≠ 0 := by
    intro i x
    have hiff := Set.ext_iff.1 (hfeq i) x
    rw [Set.mem_compl_iff, Set.mem_preimage, Set.mem_singleton_iff] at hiff
    rw [Ne]
    constructor
    · intro hx h0
      exact hiff.2 ((hzero i x).1 h0) hx
    · intro hne0
      by_contra hx
      exact hne0 ((hzero i x).2 (hiff.1 hx))
  have hcovg : ∀ x ∈ (Set.univ : Set X), ∃ i ∈ (Finset.univ : Finset (Fin k)), (f i x : ℝ) ≠ 0 := by
    intro x _
    have hx : x ∈ ⋃ i, U i := by rw [hcovU]; exact Set.mem_univ x
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, Finset.mem_univ i, (hmem i x).1 hi⟩
  obtain ⟨C, hC, hdisj, hcovC⟩ :=
    shrink_clopen hED' (fun i x => (f i x : ℝ)) hgc hgnn Finset.univ Set.univ isClopen_univ hcovg
  refine ⟨k, C, ⟨?_, fun i => (hC i (Finset.mem_univ i)).1.isOpen⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall (fun x => ?_)
    have := hcovC (Set.mem_univ x)
    simpa using this
  · intro t
    exact ⟨t, fun x hx => (hmem t x).2 ((hC t (Finset.mem_univ t)).2.2 hx)⟩
  · intro i j hij
    exact Set.disjoint_iff_inter_eq_empty.1 (hdisj i (Finset.mem_univ i) j (Finset.mem_univ j) hij)

end Engelking
