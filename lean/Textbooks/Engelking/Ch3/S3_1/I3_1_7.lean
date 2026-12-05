import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_3

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a finite pointwise infimum of continuous maps into the unit interval is continuous. -/
private lemma continuous_finset_inf_unitInterval {X : Type*} [TopologicalSpace X] {ι : Type*}
    (t : Finset ι) (F : ι → X → unitInterval) (hF : ∀ i, Continuous (F i)) :
    Continuous (t.inf F) := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    simp only [Finset.inf_empty, Pi.top_def]
    exact continuous_const
  | insert a s ha ih =>
    rw [Finset.inf_insert]
    exact (hF a).inf' ih

/-- Engelking 3.1.7. In a Tychonoff space, a compact set and a disjoint closed set can be separated
by a continuous function to the unit interval, taking the value `0` on the compact set and `1` on
the closed set. -/
theorem exists_continuous_zero_one_of_isCompact_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsTychonoff X) {A B : Set X} (hA : IsCompact A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ A, f x = 0) ∧ (∀ x ∈ B, f x = 1) := by
  classical
  -- For each point of `A`, a function vanishing there and equal to `1` on `B`.
  have hpt : ∀ x ∈ A, ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ B, f y = 1 :=
    fun x hx => hX.2 x B hB (Set.disjoint_left.1 hAB hx)
  choose! F hFc hF0 hF1 using hpt
  -- The sets `{F x < 1/2}`, `x ∈ A`, are open and cover `A`; extract a finite subcover.
  let U : A → Set X := fun x => {y | (F x y : ℝ) < 1 / 2}
  have hUo : ∀ x, IsOpen (U x) := fun x =>
    isOpen_lt (continuous_subtype_val.comp (hFc x x.2)) continuous_const
  have hcov : A ⊆ ⋃ x : A, U x := by
    intro y hy
    simp only [mem_iUnion]
    refine ⟨⟨y, hy⟩, ?_⟩
    show ((F y y : unitInterval) : ℝ) < 1 / 2
    rw [hF0 y hy]
    norm_num
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hUo hcov
  -- The finite pointwise minimum `g` of the functions `F x`, `x ∈ t`.
  let g : X → unitInterval := t.inf (fun i : A => F (i : X))
  have hgc : Continuous g := continuous_finset_inf_unitInterval t _ (fun i => hFc i i.2)
  have hgle : ∀ (i : A), i ∈ t → ∀ y, g y ≤ F (i : X) y := fun i hi y =>
    (Finset.inf_le (f := fun i : A => F (i : X)) hi) y
  -- `g < 1/2` on `A`.
  have hlt : ∀ y ∈ A, (g y : ℝ) < 1 / 2 := by
    intro y hy
    have hy' := ht hy
    simp only [mem_iUnion, exists_prop] at hy'
    obtain ⟨i, hi, hyi⟩ := hy'
    have h1 : g y ≤ F (i : X) y := hgle i hi y
    have h2 : (g y : ℝ) ≤ (F (i : X) y : ℝ) := Subtype.coe_le_coe.2 h1
    have h3 : (F (i : X) y : ℝ) < 1 / 2 := hyi
    linarith
  -- `g = 1` on `B`.
  have hge : ∀ y ∈ B, (1 : ℝ) ≤ g y := by
    intro y hy
    have hinf : g y = t.inf (fun i : A => F (i : X) y) := by
      simp only [g, Finset.inf_apply]
    have : (1 : unitInterval) ≤ g y := by
      rw [hinf]
      apply Finset.le_inf
      intro i _
      rw [hF1 (i : X) i.2 y hy]
    exact Subtype.coe_le_coe.2 this
  -- Rescale: `f = 2 * max (g - 1/2) 0`, written as `max 0 (2 g - 1)`.
  have hmem : ∀ y, max 0 (2 * (g y : ℝ) - 1) ∈ unitInterval := fun y =>
    ⟨le_max_left _ _, max_le zero_le_one (by linarith [(g y).2.2])⟩
  refine ⟨fun y => ⟨max 0 (2 * (g y : ℝ) - 1), hmem y⟩, ?_, ?_, ?_⟩
  · apply Continuous.subtype_mk
    exact continuous_const.max
      ((continuous_const.mul (continuous_subtype_val.comp hgc)).sub continuous_const)
  · intro x hx
    apply Subtype.ext
    have := hlt x hx
    show max 0 (2 * (g x : ℝ) - 1) = 0
    exact max_eq_left (by linarith)
  · intro y hy
    apply Subtype.ext
    have heq : (g y : ℝ) = 1 := le_antisymm (g y).2.2 (hge y hy)
    show max 0 (2 * (g y : ℝ) - 1) = 1
    rw [heq]
    norm_num

end Engelking
