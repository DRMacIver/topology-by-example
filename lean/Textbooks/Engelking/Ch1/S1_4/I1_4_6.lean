import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8
open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.4.6. In the space of 1.1.8 (an infinite set with the topology `cofiniteAtPoint x₀`),
every continuous real-valued function is constant outside some countable subset of the space. -/
theorem exists_countable_eq_of_continuous_cofiniteAtPoint (x₀ : X) [Infinite X] (f : X → ℝ)
    (hf : @Continuous X ℝ (cofiniteAtPoint x₀) _ f) :
    ∃ X₀ : Set X, X₀.Countable ∧ ∀ x ∈ X₀ᶜ, f x = f x₀ := by
  classical
  let _inst : TopologicalSpace X := cofiniteAtPoint x₀
  have hf' : Continuous f := hf
  -- A closed set missing `x₀` is finite: its complement is open and contains `x₀`,
  -- so it must have finite complement.
  have hfin : ∀ A : Set X, IsClosed A → x₀ ∉ A → A.Finite := by
    intro A hA hx
    have hopen : IsOpen Aᶜ := isOpen_compl_iff.2 hA
    rcases (isOpen_cofiniteAtPoint_iff x₀ Aᶜ).1 hopen with h | h
    · exact absurd (mem_compl hx) h
    · simpa using h
  -- The sets `S n = {x | 1/(n+1) ≤ |f x - f x₀|}` are closed and avoid `x₀`.
  let S : ℕ → Set X := fun n => {x | 1 / ((n : ℝ) + 1) ≤ |f x - f x₀|}
  have hSc : ∀ n, IsClosed (S n) := fun n =>
    isClosed_le continuous_const (continuous_abs.comp (hf'.sub continuous_const))
  have hSx : ∀ n, x₀ ∉ S n := by
    intro n h
    have h' : 1 / ((n : ℝ) + 1) ≤ 0 := by simpa [S, sub_self] using h
    linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
  refine ⟨⋃ n, S n, Set.countable_iUnion fun n => (hfin _ (hSc n) (hSx n)).countable, ?_⟩
  intro x hx
  have hlt : ∀ n : ℕ, |f x - f x₀| < 1 / ((n : ℝ) + 1) := by
    intro n
    have hn : x ∉ S n := fun h => hx (Set.mem_iUnion.2 ⟨n, h⟩)
    have := hn
    simp only [S, Set.mem_ofPred_eq, not_le] at this
    exact this
  by_contra hne
  have hpos : 0 < |f x - f x₀| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  linarith [hlt n]

end Engelking
