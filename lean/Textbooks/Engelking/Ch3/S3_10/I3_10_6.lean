import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Helper: on a countably compact space, a continuous real function is bounded above. The countable
open cover `{x | f x < n}`, `n ∈ ℕ`, has a finite subcover; the largest index used bounds `f`. -/
private theorem bddAbove_range_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    BddAbove (Set.range f) := by
  let U : ℕ → Set X := fun n => {x | f x < (n : ℝ)}
  have hcount : (Set.range U).Countable := Set.countable_range U
  have hopen : ∀ V ∈ Set.range U, IsOpen V := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_lt hf continuous_const
  have hcov : ⋃₀ Set.range U = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := exists_nat_gt (f x)
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ := hX.2 (Set.range U) hcount hopen hcov
  have hch : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! idx hidx using hch
  refine ⟨((h𝒱fin.toFinset.sup idx : ℕ) : ℝ), ?_⟩
  rintro _ ⟨x, rfl⟩
  have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 hx
  have hxU : x ∈ U (idx V) := by
    rw [hidx V hV]
    exact hxV
  have hlt : f x < (idx V : ℝ) := hxU
  have hle : idx V ≤ h𝒱fin.toFinset.sup idx :=
    Finset.le_sup (h𝒱fin.mem_toFinset.2 hV)
  have hcast : (idx V : ℝ) ≤ ((h𝒱fin.toFinset.sup idx : ℕ) : ℝ) := Nat.cast_le.2 hle
  linarith

/-- Engelking 3.10.6. Every continuous real-valued function on a countably compact space is bounded
(its range is a bounded subset of `ℝ`). -/
theorem isBoundedFunction_of_continuous_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    IsBoundedFunction f := by
  refine isBoundedFunction_iff.2 ⟨bddAbove_range_of_isCountablyCompactSpace hX f hf, ?_⟩
  obtain ⟨M, hM⟩ := bddAbove_range_of_isCountablyCompactSpace hX (fun x => -f x) hf.neg
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h1 : -f x ≤ M := hM ⟨x, rfl⟩
  linarith

/-- Engelking 3.10.6. Every continuous real-valued function on a nonempty countably compact space attains
its bounds: there are points `a` and `b` such that `f b ≤ f x ≤ f a` for every point `x`.
The hypothesis `Nonempty X` is added (D7): on the empty space there is no point at which to attain a bound. -/
theorem exists_attained_bounds_of_continuous_of_isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    [Nonempty X] (hX : IsCountablyCompactSpace X) (f : X → ℝ) (hf : Continuous f) :
    ∃ a b : X, ∀ x : X, f b ≤ f x ∧ f x ≤ f a := by
  have hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g) := fun g hg =>
    (isBoundedFunction_iff.1 (isBoundedFunction_of_continuous_of_isCountablyCompactSpace hX g hg)).1
  obtain ⟨a, ha⟩ := exists_max_of_bddAbove hbd hf
  obtain ⟨b, hb⟩ := exists_max_of_bddAbove hbd hf.neg
  refine ⟨a, b, fun x => ⟨?_, ha x⟩⟩
  have h1 : -f x ≤ -f b := hb x
  linarith

end Engelking
