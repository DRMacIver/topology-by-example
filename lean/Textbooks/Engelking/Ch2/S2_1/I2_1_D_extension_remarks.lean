import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.extension-remarks.
Some continuous mapping defined on a subspace has no continuous extension over the whole space:
there are a space `X`, a subspace `M` of `X`, a space `Y` and a continuous `f : M → Y` that is
not continuously extendable over `X`. -/
theorem exists_continuous_not_isContinuouslyExtendable :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : M → Y), Continuous f ∧ ¬ IsContinuouslyExtendable M f := by
  classical
  -- Take the real line, lifted to universe `u`, and remove `0`: the two half-lines are clopen
  -- in the subspace, so sending the positive half to `true` and the negative half to `false`
  -- is continuous. A continuous extension would be constant on the connected line, which is
  -- impossible since it takes the values `true` at `1` and `false` at `-1`.
  refine ⟨ULift.{u} ℝ, inferInstance, {x | x.down ≠ 0}, ULift.{u} Bool, inferInstance,
    fun x => ULift.up (decide (0 < x.1.down)), ?_, ?_⟩
  · rw [continuous_discrete_rng]
    intro b
    rcases b with ⟨_ | _⟩
    · have h : (fun x : {x : ULift.{u} ℝ | x.down ≠ 0} =>
          ULift.up (decide (0 < x.1.down))) ⁻¹' {ULift.up false} =
          Subtype.val ⁻¹' {x : ULift.{u} ℝ | x.down < 0} := by
        ext ⟨x, hx⟩
        simp only [mem_preimage, mem_singleton_iff, ULift.up_inj, mem_ofPred_eq,
          decide_eq_false_iff_not]
        constructor
        · intro h
          exact lt_of_le_of_ne (not_lt.1 h) hx
        · intro h
          exact not_lt.2 h.le
      rw [h]
      exact (isOpen_lt continuous_uliftDown continuous_const).preimage continuous_subtype_val
    · have h : (fun x : {x : ULift.{u} ℝ | x.down ≠ 0} =>
          ULift.up (decide (0 < x.1.down))) ⁻¹' {ULift.up true} =
          Subtype.val ⁻¹' {x : ULift.{u} ℝ | 0 < x.down} := by
        ext ⟨x, hx⟩
        simp only [mem_preimage, mem_singleton_iff, ULift.up_inj, mem_ofPred_eq,
          decide_eq_true_iff]
      rw [h]
      exact (isOpen_lt continuous_const continuous_uliftDown).preimage continuous_subtype_val
  · rintro ⟨F, hF, hFM⟩
    have hH : Continuous (fun t : ℝ => F (ULift.up t)) := hF.comp continuous_uliftUp
    have hp : (ULift.up (1 : ℝ) : ULift.{u} ℝ) ∈ {x : ULift.{u} ℝ | x.down ≠ 0} := by
      simp
    have hq : (ULift.up (-1 : ℝ) : ULift.{u} ℝ) ∈ {x : ULift.{u} ℝ | x.down ≠ 0} := by
      simp
    have hc := (isPreconnected_univ (α := ℝ)).constant hH.continuousOn
      (mem_univ (1 : ℝ)) (mem_univ (-1 : ℝ))
    have h1 : F (ULift.up 1) = ULift.up true := by
      have := congrFun hFM ⟨ULift.up 1, hp⟩
      simp only [Set.domRestrict_apply] at this
      simpa using this
    have h2 : F (ULift.up (-1)) = ULift.up false := by
      have := congrFun hFM ⟨ULift.up (-1), hq⟩
      simp only [Set.domRestrict_apply] at this
      have hd : decide ((0 : ℝ) < -1) = false := by norm_num
      simp only [hd] at this
      exact this
    rw [h1, h2] at hc
    simp at hc

/-- Engelking 2.1.D.extension-remarks (Urysohn's lemma restated as an extension theorem).
Let `X` be a normal space and let the subspace `M` be the union of two disjoint closed subsets
`A` and `B` of `X`. If `f : M → I` is `0` on `A` and `1` on `B`, then `f` is continuously
extendable over `X`. -/
theorem isContinuouslyExtendable_of_urysohn
    {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) (hM : A ∪ B = M) (f : M → unitInterval)
    (hf0 : ∀ x : M, (x : X) ∈ A → f x = 0) (hf1 : ∀ x : M, (x : X) ∈ B → f x = 1) :
    IsContinuouslyExtendable M f := by
  -- Urysohn's lemma gives a separating map `g : X → I` for `A` and `B`; it extends `f`.
  obtain ⟨g, hgc, hg0, hg1⟩ :=
    exists_separates_of_isNormalSpace X hX A B hA hB (Set.disjoint_iff_inter_eq_empty.1 hAB)
  refine ⟨g, hgc, ?_⟩
  funext x
  rw [Set.domRestrict_apply]
  have hxAB : (x : X) ∈ A ∪ B := by
    rw [hM]
    exact x.2
  rcases hxAB with hxA | hxB
  · rw [hg0 _ hxA, hf0 x hxA]
  · rw [hg1 _ hxB, hf1 x hxB]

end Engelking
