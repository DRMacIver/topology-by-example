import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_19
import Engelking.Ch5.S5_2.I5_2_4
open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: it is the preimage of the open set `ℝ \ {0}`. -/
private lemma isOpen_of_isFunctionallyOpen_aux {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact hg.isOpen_preimage _ isOpen_compl_singleton

/-- Engelking 5.2.5. A perfectly normal space is countably paracompact (a consequence of 5.2.4). -/
theorem isCountablyParacompact_of_isPerfectlyNormal {X : Type u} [TopologicalSpace X]
    (hX : IsPerfectlyNormal X) :
    IsCountablyParacompact X := by
  classical
  have hN : IsNormalSpace X := hX.1
  have hT1 : T1Space X := (isNormalSpace_iff.1 hN).1
  have hNS : NormalSpace X := (isNormalSpace_iff.1 hN).2
  -- In a perfectly normal space every open set is functionally open (1.5.19).
  have hVed : ∀ V : Set X, IsOpen V → IsFunctionallyOpen V := (vedenissoff_tfae.out 1 2).1 hX
  unfold IsCountablyParacompact
  refine ⟨inferInstance, ?_⟩
  intro S hS A hA
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  -- Re-index the cover by `ℕ`: the `n`-th member is `A s` if `n = e s`, and empty otherwise.
  obtain ⟨U, hUe, hUo, hUn⟩ : ∃ U : ℕ → Set X, (∀ s, U (e s) = A s) ∧ (∀ n, IsOpen (U n)) ∧
      ∀ n, ∀ x ∈ U n, ∃ s, U n ⊆ A s := by
    refine ⟨fun n => if h : ∃ s, e s = n then A h.choose else ∅, fun s => ?_, fun n => ?_,
      fun n x hx => ?_⟩
    · have h : ∃ s', e s' = e s := ⟨s, rfl⟩
      show (if h' : ∃ s', e s' = e s then A h'.choose else ∅) = A s
      simp only [h, ↓reduceDIte]
      rw [he h.choose_spec]
    · dsimp only
      split_ifs
      · exact hA.2 _
      · exact isOpen_empty
    · dsimp only at hx ⊢
      split_ifs at hx ⊢ with h
      · exact ⟨h.choose, subset_rfl⟩
      · simp at hx
  have hUcov : IsCover U := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA.1 x
    exact ⟨e s, by rw [hUe]; exact hs⟩
  -- Apply the star-finite refinement lemma 5.2.4.
  obtain ⟨T, B, hTc, hBcov, hBref, hBsf, hBfo⟩ :=
    exists_countable_starFinite_functionallyOpen_refinement U hUcov (fun n => hVed _ (hUo n))
  have hBo : ∀ t, IsOpen (B t) := fun t => isOpen_of_isFunctionallyOpen_aux (hBfo t)
  -- Discard empty members of the refinement, so that each one lies in some `A s`.
  let T' := {t : T // (B t).Nonempty}
  let B' : T' → Set X := fun t => B t.1
  have hB'cov : IsCover B' := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hBcov x
    exact ⟨⟨t, ⟨x, ht⟩⟩, ht⟩
  have hB'ref : IsRefinement B' A := by
    intro t'
    obtain ⟨n, hn⟩ := hBref t'.1
    obtain ⟨x, hx⟩ := t'.2
    obtain ⟨s, hs⟩ := hUn n x (hn hx)
    exact ⟨s, (hn : B t'.1 ⊆ U n).trans hs⟩
  have hB'sf : IsStarFinite B' := by
    intro s₀
    have hfin : (Subtype.val ⁻¹' {t : T | (B t ∩ B s₀.1).Nonempty} : Set T').Finite :=
      Set.Finite.preimage (Subtype.val_injective.injOn) (hBsf s₀.1)
    refine hfin.subset ?_
    intro s hs
    exact hs
  exact ⟨T', B', ⟨hB'cov, fun t => hBo t.1⟩, hB'ref,
    IsStarFinite.locallyFiniteFamily_of_isOpenCover ⟨hB'cov, fun t => hBo t.1⟩ hB'sf⟩

end Engelking
