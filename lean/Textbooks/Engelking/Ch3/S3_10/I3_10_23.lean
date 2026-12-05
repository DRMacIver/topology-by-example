import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_22
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.23. For a Tychonoff space `X` the following are equivalent: (i) `X` is pseudocompact;
(ii) for every decreasing sequence of nonempty open sets, the intersection of their closures is nonempty;
(iii) for every countable family of open sets with the finite intersection property, the intersection of their
closures is nonempty. Sequences are indexed from `0` (glossary convention), so `W (i + 1) ⊆ W i` is the
book's `W₁ ⊃ W₂ ⊃ …`, read with non-strict inclusion. Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_isPseudocompactSpace_closure_inter {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X) :
    [IsPseudocompactSpace X,
      ∀ W : ℕ → Set X, (∀ i, IsOpen (W i)) → (∀ i, (W i).Nonempty) → (∀ i, W (i + 1) ⊆ W i) →
        (⋂ i, closure (W i)).Nonempty,
      ∀ V : ℕ → Set X, (∀ i, IsOpen (V i)) → FiniteIntersectionProperty V →
        (⋂ i, closure (V i)).Nonempty].TFAE := by
  tfae_have 1 → 2 := by
    intro hP W hopen hne hdec
    -- Theorem 3.10.22 (i)⇒(ii) with the index set `ℕ`: a locally finite family of non-empty open sets
    -- is finite, so `W` is not locally finite.
    have key := (tfae_isPseudocompactSpace_locallyFinite.{u, 0} hT).out 1 2
    have hfam := key.1 hP ℕ W hopen hne
    by_contra hcon
    have hcon' : ∀ x, ∃ n, x ∉ closure (W n) := by
      intro x
      by_contra h
      push Not at h
      exact hcon ⟨x, mem_iInter.2 h⟩
    choose N hN using hcon'
    have hanti : Antitone W := antitone_nat_of_succ_le hdec
    have hlf : LocallyFiniteFamily W := by
      intro x
      refine ⟨(closure (W (N x)))ᶜ, ⟨isOpen_compl_iff.2 isClosed_closure, hN x⟩, ?_⟩
      refine (Set.finite_lt_nat (N x)).subset ?_
      rintro s ⟨y, hy1, hy2⟩
      show s < N x
      by_contra hs
      push Not at hs
      exact hy1 (subset_closure (hanti hs hy2))
    exact Infinite.not_finite (hfam hlf)
  tfae_have 2 → 3 := by
    intro h V hopen hfip
    -- The decreasing sequence `V 0 ⊇ V 0 ∩ V 1 ⊇ …`.
    set W : ℕ → Set X := fun n => ⋂ k ∈ Finset.range (n + 1), V k with hWdef
    have hWopen : ∀ i, IsOpen (W i) := fun i => isOpen_biInter_finset fun k _ => hopen k
    have hWne : ∀ i, (W i).Nonempty := fun i => hfip.2 (Finset.range (i + 1)) (by simp)
    have hWdec : ∀ i, W (i + 1) ⊆ W i := fun i y hy =>
      mem_iInter₂.2 fun k hk => mem_iInter₂.1 hy k (Finset.mem_range.2 (by
        have := Finset.mem_range.1 hk
        omega))
    obtain ⟨x, hx⟩ := h W hWopen hWne hWdec
    refine ⟨x, mem_iInter.2 fun i => ?_⟩
    have hxi := mem_iInter.1 hx i
    exact closure_mono (fun y hy => mem_iInter₂.1 hy i (Finset.mem_range.2 (Nat.lt_succ_self i))) hxi
  tfae_have 3 → 1 := by
    intro h
    refine ⟨hT, fun f hf => ?_⟩
    by_contra hbd
    -- `f` is unbounded, so the sets `{|f| > i}` have the finite intersection property.
    have hunb : ∀ M : ℝ, ∃ x, M < |f x| := by
      intro M
      by_contra hM
      push Not at hM
      apply hbd
      rw [isBoundedFunction_iff]
      exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact le_trans (le_abs_self _) (hM x)⟩,
        ⟨-M, by rintro _ ⟨x, rfl⟩; exact le_trans (neg_le_neg (hM x)) (neg_abs_le (f x))⟩⟩
    have hVopen : ∀ i : ℕ, IsOpen {x | (i : ℝ) < |f x|} := fun i =>
      isOpen_lt continuous_const hf.abs
    have hfip : FiniteIntersectionProperty fun i : ℕ => {x | (i : ℝ) < |f x|} := by
      refine ⟨⟨0⟩, fun T hT' => ?_⟩
      obtain ⟨x, hx⟩ := hunb (((T.sup id : ℕ)) : ℝ)
      refine ⟨x, mem_iInter₂.2 fun s hs => ?_⟩
      have hs' : (s : ℝ) ≤ ((T.sup id : ℕ) : ℝ) := Nat.cast_le.2 (Finset.le_sup (f := id) hs)
      exact lt_of_le_of_lt hs' hx
    obtain ⟨x, hx⟩ := h (fun i : ℕ => {x | (i : ℝ) < |f x|}) hVopen hfip
    obtain ⟨n, hn⟩ := exists_nat_gt (|f x|)
    have hxn := mem_iInter.1 hx n
    have hcl : closure {x | (n : ℝ) < |f x|} ⊆ {x | (n : ℝ) ≤ |f x|} :=
      closure_minimal (fun y (hy : (n : ℝ) < |f y|) => le_of_lt hy) (isClosed_le continuous_const hf.abs)
    have := hcl hxn
    exact (not_le.2 hn) this
  tfae_finish

end Engelking
