import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space of Example 1.1.8 (the set `X` with the
topology `cofiniteAtPoint x₀`, which is `A(𝔪)` with `𝔪 = #X`), a point other than `x₀` has a
neighbourhood contained in the singleton of that point. -/
theorem cofiniteAtPoint_isolated_of_ne (X : Type u) (x₀ : X) (y : X) (hy : y ≠ x₀) :
    ∃ U : Set X, IsOpen[cofiniteAtPoint x₀] U ∧ y ∈ U ∧ U ⊆ {y} :=
  ⟨{y}, (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hy (mem_singleton_iff.1 h).symm),
    mem_singleton y, subset_rfl⟩

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)` (with `X` infinite), the point
`x₀` is an accumulation point: every open neighbourhood of `x₀` contains a point other than `x₀`. -/
theorem cofiniteAtPoint_accPoint_x₀ (X : Type u) [Infinite X] (x₀ : X) :
    ∀ U : Set X, IsOpen[cofiniteAtPoint x₀] U → x₀ ∈ U → ∃ z ∈ U, z ≠ x₀ := by
  intro U hU hx
  -- Since `x₀ ∈ U`, openness forces `Uᶜ` to be finite.
  have hfin : Uᶜ.Finite := ((isOpen_cofiniteAtPoint_iff x₀ U).1 hU).resolve_left (fun h => h hx)
  by_contra hcon
  push Not at hcon
  -- Otherwise `U ⊆ {x₀}`, so `Uᶜ` contains the infinite set `{x₀}ᶜ`.
  have hsub : ({x₀}ᶜ : Set X) ⊆ Uᶜ := by
    intro z hz hzU
    exact (mem_compl_iff _ _).1 hz (mem_singleton_iff.2 (hcon z hzU))
  have hinf : ({x₀}ᶜ : Set X).Infinite := (finite_singleton x₀).infinite_compl
  exact (Set.Infinite.mono hsub hinf) hfin

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)`, every `F_σ`-set that does not
contain `x₀` is countable. -/
theorem countable_of_isFsigma_not_mem_cofiniteAtPoint (X : Type u) (x₀ : X) (S : Set X)
    (hS : @IsFsigma X (cofiniteAtPoint x₀) S) (hx : x₀ ∉ S) :
    S.Countable := by
  obtain ⟨F, hF, rfl⟩ := hS
  have key : ∀ n, (F n).Finite := by
    intro n
    have hxF : x₀ ∉ F n := fun h' => hx (mem_iUnion.2 ⟨n, h'⟩)
    have hopen : IsOpen[cofiniteAtPoint x₀] (F n)ᶜ :=
      (@isOpen_compl_iff X (F n) (cofiniteAtPoint x₀)).2 (hF n)
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 hopen with h2 | h2
    · exact (hxF (by simpa using h2)).elim
    · simpa using h2
  exact Set.countable_iUnion fun n => (key n).countable

/-- Engelking 1.5.D.A-not-perfectly-normal. In the space `A(𝔪)` with `𝔪 > ℵ₀`, the open set
`A(𝔪) \ {x₀}` is not an `F_σ`-set. -/
theorem not_isFsigma_univ_diff_singleton_cofiniteAtPoint (X : Type u) (x₀ : X)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ @IsFsigma X (cofiniteAtPoint x₀) (univ \ {x₀}) := by
  intro hS
  have hcount := countable_of_isFsigma_not_mem_cofiniteAtPoint X x₀ _ hS (by simp)
  -- Adding back `x₀` gives a countable cover of `X`, so `X` would be countable.
  have hu : (univ : Set X).Countable :=
    (hcount.union (countable_singleton x₀)).mono fun z _ => by
      by_cases hz : z = x₀
      · exact Or.inr (mem_singleton_iff.2 hz)
      · exact Or.inl ⟨mem_univ z, fun h => hz (mem_singleton_iff.1 h)⟩
  have hcard : Cardinal.mk X ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hu)
  exact (not_lt.2 hcard) hX

/-- Engelking 1.5.D.A-not-perfectly-normal. The space `A(𝔪)` is not perfectly normal whenever
`𝔪 = #X > ℵ₀`. -/
theorem not_isPerfectlyNormal_cofiniteAtPoint (X : Type u) (x₀ : X)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ @IsPerfectlyNormal X (cofiniteAtPoint x₀) := by
  intro h
  obtain ⟨_, hP⟩ := h
  -- `{x₀}` is closed, so it is a `G_δ`; hence its complement `univ \ {x₀}` is `F_σ`.
  have hc : @IsClosed X (cofiniteAtPoint x₀) {x₀} :=
    (@isOpen_compl_iff X {x₀} (cofiniteAtPoint x₀)).1
      ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x₀)))
  have hG : @IsGδ X (cofiniteAtPoint x₀) {x₀} := hP _ hc
  apply not_isFsigma_univ_diff_singleton_cofiniteAtPoint X x₀ hX
  rw [@isFsigma_iff_isGδ_compl X (cofiniteAtPoint x₀)]
  have hcompl : (univ \ {x₀} : Set X)ᶜ = {x₀} := by ext; simp
  rw [hcompl]
  exact hG

end Engelking
