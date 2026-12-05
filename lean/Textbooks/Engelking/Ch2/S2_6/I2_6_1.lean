import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Characterisation of formula (1) by `ε`-approximation: `f` is a uniform limit of a sequence in `A`
iff for every `ε > 0` some `g ∈ A` lies within `ε` of `f` everywhere. The forward direction picks
the `k`-th term of the sequence; the backward direction builds the sequence from `1/(n+1)`-approximants
(the diagonal choice of the book's step (6)). -/
private theorem mem_uniformClosure_iff' {X : Type*} [TopologicalSpace X] {A : Set C(X, ℝ)} {f : C(X, ℝ)} :
    f ∈ uniformClosure A ↔ ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε := by
  constructor
  · rintro ⟨fi, hA, hlim⟩ ε hε
    obtain ⟨k, hk⟩ := hlim ε hε
    exact ⟨fi k, hA k, fun x => hk x k le_rfl⟩
  · intro h
    choose g hgA hg using fun n : ℕ => h (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨g, hgA, ?_⟩
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun x i hi => ?_⟩
    have hNi : (N : ℝ) ≤ i := by exact_mod_cast hi
    have hle : (1 : ℝ) / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact ((hg i x).trans_le hle).trans hN

/-- Every set is contained in its uniform closure: use the constant sequence. -/
private theorem subset_uniformClosure' {X : Type*} [TopologicalSpace X] (A : Set C(X, ℝ)) : A ⊆ uniformClosure A :=
  fun f hf => mem_uniformClosure_iff'.2 fun ε hε => ⟨f, hf, fun x => by simp [hε]⟩

/-- Formula (2): the closure is monotone. -/
private theorem uniformClosure_mono' {X : Type*} [TopologicalSpace X] {A B : Set C(X, ℝ)} (h : A ⊆ B) :
    uniformClosure A ⊆ uniformClosure B := fun f hf =>
  mem_uniformClosure_iff'.2 fun ε hε => by
    obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf ε hε
    exact ⟨g, h hg, hfg⟩

/-- Engelking 2.6.1. The uniform closure operator on `ℝ^X` (the closure given by uniform limits of
sequences, formula (1)) satisfies the closure-operator axioms (CO1)–(CO4). -/
theorem uniformClosure_closureOpAxioms {X : Type u} [TopologicalSpace X] :
    ClosureOpAxioms (uniformClosure : Set C(X, ℝ) → Set C(X, ℝ)) := by
  refine ⟨?_, fun A => subset_uniformClosure' A, ?_, ?_⟩
  · -- (CO1): the empty set has no sequence in it, so nothing is a limit of one.
    ext f
    simp only [Set.mem_empty_iff_false, iff_false]
    intro hf
    obtain ⟨g, hg, -⟩ := mem_uniformClosure_iff'.1 hf 1 one_pos
    simp at hg
  · -- (CO3), first the easy inclusion and then the subsequence argument of the book.
    intro A B
    apply Set.Subset.antisymm
    · intro f hf
      by_contra hnot
      have h1 : ¬ ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε :=
        fun h => hnot (Or.inl (mem_uniformClosure_iff'.2 h))
      have h2 : ¬ ∀ ε : ℝ, 0 < ε → ∃ g ∈ B, ∀ x, |f x - g x| < ε :=
        fun h => hnot (Or.inr (mem_uniformClosure_iff'.2 h))
      simp only [not_forall, not_exists, not_and, not_lt, exists_prop] at h1 h2
      obtain ⟨ε₁, hε₁, h₁⟩ := h1
      obtain ⟨ε₂, hε₂, h₂⟩ := h2
      obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf (min ε₁ ε₂) (lt_min hε₁ hε₂)
      rcases hg with hgA | hgB
      · obtain ⟨x, hx⟩ := h₁ g hgA
        have h3 := hfg x
        have h4 := min_le_left ε₁ ε₂
        linarith
      · obtain ⟨x, hx⟩ := h₂ g hgB
        have h3 := hfg x
        have h4 := min_le_right ε₁ ε₂
        linarith
    · rintro f (hf | hf)
      · exact uniformClosure_mono' Set.subset_union_left hf
      · exact uniformClosure_mono' Set.subset_union_right hf
  · -- (CO4), the book's step (4): a closure point of the closure is approximated by points
    -- of the closure, which are in turn approximated by points of `A`.
    intro A
    apply Set.Subset.antisymm
    · intro f hf
      refine mem_uniformClosure_iff'.2 fun ε hε => ?_
      obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf (ε / 2) (by linarith)
      obtain ⟨k, hk, hgk⟩ := mem_uniformClosure_iff'.1 hg (ε / 2) (by linarith)
      refine ⟨k, hk, fun x => ?_⟩
      have h3 := abs_sub_le (f x) (g x) (k x)
      linarith [hfg x, hgk x]
    · exact subset_uniformClosure' _

end Engelking
