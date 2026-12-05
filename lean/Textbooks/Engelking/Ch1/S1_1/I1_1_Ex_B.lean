import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.Ex.B. The closure of a countable union is the union of the closures together
with the set of points lying in the closure of every tail `⋃ j, A (i + j)`. Indexing starts at `0`,
which does not change the statement since the tails are nested.
(Statement corrected 2026-12-04: a transcription error had put the closure on each `A (i + j)`
instead of on the tail union; see docs/DECISIONS.md, D4.) -/
theorem closure_iUnion_seq_eq_union_closure_union_inter_closure (A : ℕ → Set X) :
    closure (⋃ i, A i) = (⋃ i, closure (A i)) ∪ ⋂ i, closure (⋃ j, A (i + j)) := by
  apply Set.Subset.antisymm
  · intro x hx
    by_contra hcon
    -- x is in no closure of a single member, and for some i it is outside the tail closure.
    have hA : ∀ k, x ∉ closure (A k) := fun k hk => hcon (Or.inl (mem_iUnion.2 ⟨k, hk⟩))
    have hT : ∃ i, x ∉ closure (⋃ j, A (i + j)) := by
      by_contra h'
      push Not at h'
      exact hcon (Or.inr (mem_iInter.2 h'))
    obtain ⟨i, hi⟩ := hT
    -- Near x, each of the finitely many members A k (k < i) is absent.
    have hnotA : ∀ k, ∀ᶠ y in 𝓝 x, y ∉ A k := fun k =>
      Filter.mem_of_superset
        ((isOpen_compl_iff.mpr isClosed_closure).mem_nhds (hA k))
        (fun y hy hk => hy (subset_closure hk))
    have hfin : ∀ᶠ y in 𝓝 x, ∀ k ∈ Finset.range i, y ∉ A k :=
      (Filter.eventually_all_finset (Finset.range i)).2 (fun k _ => hnotA k)
    -- Near x, the tail union is absent as well.
    have hTail : ∀ᶠ y in 𝓝 x, y ∉ ⋃ j, A (i + j) :=
      Filter.mem_of_superset
        ((isOpen_compl_iff.mpr isClosed_closure).mem_nhds hi)
        (fun y hy hk => hy (subset_closure hk))
    -- Together: a neighbourhood of x misses the whole union.
    have hall : ∀ᶠ y in 𝓝 x, y ∉ ⋃ k, A k := by
      filter_upwards [hfin, hTail] with y h1 h2
      intro hy
      obtain ⟨k, hk⟩ := mem_iUnion.1 hy
      by_cases hki : k < i
      · exact h1 k (Finset.mem_range.2 hki) hk
      · apply h2
        refine mem_iUnion.2 ⟨k - i, ?_⟩
        rw [Nat.add_sub_of_le (by omega : i ≤ k)]
        exact hk
    -- This contradicts x being in the closure of the union.
    obtain ⟨y, hy1, hy2⟩ := mem_closure_iff_nhds.1 hx {y | y ∉ ⋃ k, A k} hall
    exact (show y ∉ ⋃ k, A k from hy1) hy2
  · intro x hx
    rcases hx with hx | hx
    · obtain ⟨k, hk⟩ := mem_iUnion.1 hx
      exact closure_mono (subset_iUnion A k) hk
    · have hi := mem_iInter.1 hx 0
      exact closure_mono (iUnion_subset fun j => subset_iUnion A (0 + j)) hi

/-- Engelking 1.1.Ex.B. Example: in the real line, there is a sequence of sets whose union has a
closure strictly larger than the union of the closures of its members. So the second term on the
right of the formula above cannot simply be dropped. -/
theorem exists_closure_iUnion_seq_ne_iUnion_closure :
    ∃ A : ℕ → Set ℝ, closure (⋃ i, A i) ≠ ⋃ i, closure (A i) := by
  -- Take the singletons {1/(i+1)}. Their union accumulates at 0, which lies in no member's closure.
  refine ⟨fun i => {(1:ℝ) / ((i:ℝ) + 1)}, ?_⟩
  intro h
  have h0 : (0:ℝ) ∈ closure (⋃ i : ℕ, ({(1:ℝ) / ((i:ℝ) + 1)} : Set ℝ)) := by
    apply mem_closure_of_tendsto (f := fun n : ℕ => (1:ℝ) / ((n:ℝ) + 1)) (b := Filter.atTop)
    · exact tendsto_one_div_add_atTop_nhds_zero_nat
    · exact Filter.Eventually.of_forall fun n => mem_iUnion.2 ⟨n, rfl⟩
  rw [h, mem_iUnion] at h0
  obtain ⟨i, hi⟩ := h0
  rw [isClosed_singleton.closure_eq, mem_singleton_iff] at hi
  have : (0:ℝ) < 1 / ((i:ℝ) + 1) := by positivity
  linarith

end Engelking
