import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_2
open Set Topology
namespace Engelking

universe u

/-- A real-valued continuous function `d` that is `0` exactly on a clopen set `D` and is non-negative. -/
private lemma exists_real_indicator {X : Type u} [TopologicalSpace X] {D : Set X} (hD : IsClopen D) :
    ∃ d : X → ℝ, Continuous d ∧ ∀ x, 0 ≤ d x ∧ (d x = 0 ↔ x ∈ D) := by
  classical
  refine ⟨fun x => if x ∈ D then 0 else 1, ?_, fun x => ?_⟩
  · refine Continuous.if (fun a ha => ?_) continuous_const continuous_const
    simp [hD.frontier_eq] at ha
  · by_cases hx : x ∈ D <;> simp [hx]

/-- Engelking 6.2.3 style partition, for functionally open covers: inside a clopen set `D` covered by
finitely many functionally open sets `U i`, there are pairwise disjoint clopen sets `W i ⊆ U i`
covering `D`, each contained in `D`. Proved by induction on the number of sets, peeling off one set at a time
using the separation hypothesis. -/
private lemma exists_clopen_partition_aux {X : Type u} [TopologicalSpace X]
    (hsep : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ) :
    ∀ (k : ℕ) (D : Set X), IsClopen D → ∀ U : Fin k → Set X, (∀ i, IsFunctionallyOpen (U i)) →
      D ⊆ ⋃ i, U i → ∃ W : Fin k → Set X, (∀ i, IsClopen (W i)) ∧ (∀ i, W i ⊆ D) ∧
        (∀ i, W i ⊆ U i) ∧ (∀ i j, i ≠ j → W i ∩ W j = ∅) ∧ D ⊆ ⋃ i, W i := by
  intro k
  induction k with
  | zero =>
    intro D _ U _ hDU
    refine ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i,
      fun i => Fin.elim0 i, ?_⟩
    intro x hx
    have := hDU hx
    simp at this
  | succ k ih =>
    intro D hD U hU hDU
    have hfun : ∀ j, ∃ f : X → unitInterval, Continuous f ∧ ∀ x, x ∈ U j ↔ f x ≠ 0 := by
      intro j
      obtain ⟨f, hf, heq⟩ := hU j
      refine ⟨f, hf, fun x => ?_⟩
      have h : x ∈ (U j)ᶜ ↔ x ∈ f ⁻¹' {0} := by rw [heq]
      simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
      constructor
      · intro hx h0
        exact h.2 h0 hx
      · intro hne
        by_contra hx
        exact hne (h.1 hx)
    choose f hfc hfU using hfun
    obtain ⟨d, hdc, hd⟩ := exists_real_indicator hD
    obtain ⟨a, ha_def⟩ : ∃ a : X → ℝ, ∀ x, a x = d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) :=
      ⟨fun x => d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ), fun x => rfl⟩
    obtain ⟨b, hb_def⟩ : ∃ b : X → ℝ, ∀ x, b x = ((f (Fin.last k) x : unitInterval) : ℝ) :=
      ⟨fun x => ((f (Fin.last k) x : unitInterval) : ℝ), fun x => rfl⟩
    have hcoe : ∀ t : unitInterval, (t : ℝ) = 0 ↔ t = 0 := fun t =>
      ⟨fun h => Subtype.ext h, fun h => by rw [h]; rfl⟩
    have hterm : ∀ j x, ((f j x : unitInterval) : ℝ) = 0 ↔ x ∉ U j := by
      intro j x
      rw [hcoe, hfU j x]
      exact ⟨fun h hne => hne h, fun h => by by_contra h'; exact h h'⟩
    have ha_nn : ∀ x, 0 ≤ a x := fun x => by
      rw [ha_def x]
      exact add_nonneg (hd x).1 (Finset.sum_nonneg fun i _ => unitInterval.nonneg _)
    have hb_nn : ∀ x, 0 ≤ b x := fun x => by
      rw [hb_def x]
      exact unitInterval.nonneg _
    have hbz : ∀ x, b x = 0 ↔ x ∉ U (Fin.last k) := fun x => by
      rw [hb_def x]
      exact hterm _ x
    have ha_zero : ∀ x, a x = 0 ↔ x ∈ D ∧ ∀ i : Fin k, x ∉ U i.castSucc := by
      intro x
      have hsnn : 0 ≤ ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) :=
        Finset.sum_nonneg fun i _ => unitInterval.nonneg _
      have hsum : ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) = 0 ↔
          ∀ i : Fin k, x ∉ U i.castSucc := by
        rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => unitInterval.nonneg _]
        constructor
        · intro h i
          exact (hterm _ _).1 (h i (Finset.mem_univ i))
        · intro h i _
          exact (hterm _ _).2 (h i)
      rw [ha_def x]
      constructor
      · intro h
        have hd_zero : d x = 0 := by linarith [(hd x).1]
        have hs_zero : ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) = 0 := by
          linarith [(hd x).1]
        exact ⟨(hd x).2.mp hd_zero, hsum.mp hs_zero⟩
      · rintro ⟨hxD, hno⟩
        rw [(hd x).2.mpr hxD, hsum.mpr hno, zero_add]
    have hlast : ∀ x, a x = 0 → x ∈ U (Fin.last k) := by
      intro x hx
      obtain ⟨hxD, hno⟩ := (ha_zero x).1 hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hDU hxD)
      rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
      · exact absurd hj (hno i)
      · exact hj
    have hac : Continuous a := by
      have : a = fun x => d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) := funext ha_def
      rw [this]
      exact hdc.add (continuous_finsetSum _ fun i _ => (hfc _).subtype_val)
    have hbc : Continuous b := by
      have : b = fun x => ((f (Fin.last k) x : unitInterval) : ℝ) := funext hb_def
      rw [this]
      exact (hfc _).subtype_val
    have hpos : ∀ x, a x + b x ≠ 0 := by
      intro x h
      have ha0 : a x = 0 := by linarith [ha_nn x, hb_nn x]
      have hb0 : b x = 0 := by linarith [ha_nn x, hb_nn x]
      exact (hbz x).1 hb0 (hlast x ha0)
    have hφ : ∀ x, 0 ≤ a x / (a x + b x) ∧ a x / (a x + b x) ≤ 1 := by
      intro x
      have hp : 0 < a x + b x :=
        lt_of_le_of_ne (add_nonneg (ha_nn x) (hb_nn x)) (fun h => hpos x h.symm)
      exact ⟨div_nonneg (ha_nn x) hp.le, (div_le_one hp).2 (by linarith [hb_nn x])⟩
    let φ : X → unitInterval := fun x => ⟨a x / (a x + b x), hφ x⟩
    have hφc : Continuous φ := Continuous.subtype_mk (hac.div (hac.add hbc) hpos) _
    have hCS : CompletelySeparated {x | a x = 0} (U (Fin.last k))ᶜ := by
      unfold CompletelySeparated Separates
      refine ⟨φ, hφc, fun x hx => ?_, fun x hx => ?_⟩
      · apply Subtype.ext
        show a x / (a x + b x) = 0
        rw [show a x = 0 from hx, zero_div]
      · have hb0 : b x = 0 := (hbz x).2 hx
        have ha0 : a x ≠ 0 := fun h => hx (hlast x h)
        apply Subtype.ext
        show a x / (a x + b x) = 1
        rw [hb0, add_zero, div_self ha0]
    obtain ⟨W0, hW0cl, hAW0, hW0B⟩ := hsep _ _ hCS
    have hW0B' : W0 ⊆ U (Fin.last k) := fun x hx => not_not.1 (hW0B hx)
    have hW0D : IsClopen (W0 ∩ D) := hW0cl.inter hD
    have hAW0D : ∀ x, a x = 0 → x ∈ W0 ∩ D := fun x hx => ⟨hAW0 hx, ((ha_zero x).1 hx).1⟩
    have hD' : IsClopen (D ∩ (W0 ∩ D)ᶜ) := hD.inter hW0D.compl
    have hD'U : D ∩ (W0 ∩ D)ᶜ ⊆ ⋃ i : Fin k, U i.castSucc := by
      rintro x ⟨hxD, hxW⟩
      by_contra hno
      have hno' : ∀ i : Fin k, x ∉ U i.castSucc := fun i hi => hno (mem_iUnion.2 ⟨i, hi⟩)
      exact hxW (hAW0D x ((ha_zero x).2 ⟨hxD, hno'⟩))
    obtain ⟨W', hW'cl, hW'D, hW'sub, hW'disj, hW'cov⟩ :=
      ih (D ∩ (W0 ∩ D)ᶜ) hD' (fun i => U i.castSucc) (fun i => hU _) hD'U
    obtain ⟨W, hWlast, hWcast⟩ : ∃ W : Fin (k + 1) → Set X,
        W (Fin.last k) = W0 ∩ D ∧ ∀ j : Fin k, W j.castSucc = W' j :=
      ⟨Fin.lastCases (motive := fun _ => Set X) (W0 ∩ D) W', by simp, fun j => by simp⟩
    refine ⟨W, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact hW'cl j
      · rw [hWlast]
        exact hW0D
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact fun x hx => (hW'D j hx).1
      · rw [hWlast]
        exact inter_subset_right
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact hW'sub j
      · rw [hWlast]
        exact fun x hx => hW0B' hx.1
    · intro i i' hne
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rcases Fin.eq_castSucc_or_eq_last i' with ⟨j', rfl⟩ | rfl
        · rw [hWcast, hWcast]
          exact hW'disj j j' (fun h => hne (by rw [h]))
        · rw [hWcast, hWlast]
          ext x
          simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
          exact fun hx => (hW'D j hx.1).2 hx.2
      · rcases Fin.eq_castSucc_or_eq_last i' with ⟨j', rfl⟩ | rfl
        · rw [hWlast, hWcast]
          ext x
          simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
          exact fun hx => (hW'D j' hx.2).2 hx.1
        · exact absurd rfl hne
    · intro x hx
      by_cases hW0x : x ∈ W0 ∩ D
      · exact mem_iUnion.2 ⟨Fin.last k, by rw [hWlast]; exact hW0x⟩
      · obtain ⟨j, hj⟩ := mem_iUnion.1 (hW'cov ⟨hx, hW0x⟩)
        exact mem_iUnion.2 ⟨j.castSucc, by rw [hWcast]; exact hj⟩

/-- Engelking 6.2.4. For a non-empty Tychonoff space, strong zero-dimensionality is equivalent to the
following separation property: any two completely separated sets are separated by a clopen set. -/
theorem isStronglyZeroDimensional_iff_clopen_between {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hT : IsTychonoff X) :
    IsStronglyZeroDimensional X ↔
      ∀ A B : Set X, CompletelySeparated A B →
        ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ := by
  constructor
  · intro hX A B hAB
    exact exists_isClopen_between_of_completelySeparated hX hAB
  · intro hsep
    refine ⟨hne, hT, fun k U hU => ?_⟩
    have hcov : (⋃ i, U i) = univ := hU.1
    obtain ⟨W, hWcl, -, hWsub, hWdisj, hWcov⟩ :=
      exists_clopen_partition_aux hsep k univ isClopen_univ U (fun i => hU.2 i)
        (fun x _ => by rw [hcov]; exact mem_univ x)
    have hWcov' : (⋃ i, W i) = univ := eq_univ_of_forall fun x => hWcov (mem_univ x)
    exact ⟨k, W, ⟨hWcov', fun i => (hWcl i).isOpen⟩, fun i => ⟨i, hWsub i⟩, hWdisj⟩

end Engelking
