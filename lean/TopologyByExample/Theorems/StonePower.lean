/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneFiniteCode

/-!
# `TopologyByExample.Theorems.StonePower`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.StoneCodeLimits
section _Consolidated_001

/-!
# Coherent limits of finite coordinate codes

The assigned values of an increasing sequence of finite codes agree wherever
both are defined. A finite set of coordinates meets their union in an initial
support of the sequence. These facts permit the two distinguished default
values in Stone's separation argument to be compared inside finite cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- Functions for which only one distinguished value may have a repeated fibre. -/
def exceptional (k : ℕ) : Set (ι → ℕ) :=
  {x | ∀ i j, x i = x j → x i ≠ k → i = j}

/-- A finite injective code with constant default lies in its exceptional-fibre set. -/
theorem Code.point_mem_exceptional (p : Code ι) (k : ℕ) : p.point k ∈ exceptional k := by
  intro i j hij hik
  have hi : i ∈ p.support := by
    by_contra hn
    exact hik (p.point_of_notMem k hn)
  have hj : j ∈ p.support := by
    by_contra hn
    exact hik (hij.trans (p.point_of_notMem k hn))
  rw [p.point_of_mem k hi, p.point_of_mem k hj] at hij
  exact p.injective hi hj hij

namespace Code

/-- Use the coherent assigned value when present, and a default elsewhere. -/
def limit (c : ℕ → Code ι) (k : ℕ) : ι → ℕ := by
  classical
  exact fun i ↦ if h : ∃ n, i ∈ (c n).support then (c h.choose).value i else k

/-- The limit agrees with every earlier assignment. -/
theorem limit_of_mem (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ)
    {n : ℕ} {i : ι} (hi : i ∈ (c n).support) : limit c k i = (c n).value i := by
  classical
  have hex : ∃ m, i ∈ (c m).support := ⟨n, hi⟩
  simp only [limit, dite_eq_left hex]
  have h₁ := hc (le_max_left n hex.choose)
  have h₂ := hc (le_max_right n hex.choose)
  exact (h₂.2 i hex.choose_spec).symm.trans (h₁.2 i hi)

/-- The limit takes its default at unassigned coordinates. -/
theorem limit_of_notMem (c : ℕ → Code ι) (k : ℕ) {i : ι}
    (hi : ¬∃ n, i ∈ (c n).support) : limit c k i = k := by
  simp [limit, hi]

/-- The limit retains injectivity away from its distinguished default value. -/
theorem limit_mem_exceptional (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ) :
    limit c k ∈ exceptional k := by
  intro i j hij hik
  have hi : ∃ n, i ∈ (c n).support := by
    by_contra hn
    exact hik (limit_of_notMem c k hn)
  have hj : ∃ n, j ∈ (c n).support := by
    by_contra hn
    exact hik (hij.trans (limit_of_notMem c k hn))
  obtain ⟨n, hn⟩ := hi
  obtain ⟨m, hm⟩ := hj
  have hi' := (hc (le_max_left n m)).1 hn
  have hj' := (hc (le_max_right n m)).1 hm
  rw [limit_of_mem c hc k hi', limit_of_mem c hc k hj'] at hij
  exact (c (max n m)).injective hi' hj' hij

/-- A finite set meets the union of increasing supports already in one support. -/
theorem exists_support_bound (c : ℕ → Code ι) (hc : Monotone c) (G : Finset ι) :
    ∃ n, ∀ i ∈ G, (∃ m, i ∈ (c m).support) → i ∈ (c n).support := by
  classical
  let N (i : ι) := if h : ∃ m, i ∈ (c m).support then h.choose else 0
  refine ⟨G.sup N, ?_⟩
  intro i hi hex
  have hmem : i ∈ (c (N i)).support := by
    simpa only [N, dite_eq_left hex] using hex.choose_spec
  exact (hc (Finset.le_sup (f := N) hi)).1 hmem

end Code
end TopologyByExample.StoneProduct

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.StonePower
section _Consolidated_002

/-!
# Stone's nonnormality theorem for arbitrary uncountable powers

The functions with repeated fibres allowed only at zero and those with repeated
fibres allowed only at one are disjoint closed sets. A recursive finite-code
construction shows that any open neighbourhoods of these sets intersect.
No lower bound beyond uncountability is imposed on the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- The repeated-fibre restriction defines a closed set. -/
theorem isClosed_exceptional (k : ℕ) : IsClosed (exceptional (ι := ι) k) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  change ¬∀ i j, x i = x j → x i ≠ k → i = j at hx
  push Not at hx
  obtain ⟨i, j, hij, hik, hne⟩ := hx
  apply Filter.mem_of_superset
    ((DiscreteNaturalsPower.isOpen_cylinder x {i, j}).mem_nhds
      (DiscreteNaturalsPower.mem_cylinder x {i, j}))
  intro y hy hyA
  rw [DiscreteNaturalsPower.mem_cylinder_iff] at hy
  have hiy := hy i (by simp)
  have hjy := hy j (by simp)
  exact hne (hyA i j (hiy.trans (hij.trans hjy.symm)) (hiy ▸ hik))

/-- On an uncountable index set the two exceptional-fibre sets are disjoint. -/
theorem disjoint_exceptional (hι : ¬Countable ι) :
    Disjoint (exceptional (ι := ι) 0) (exceptional 1) := by
  apply disjoint_left.2
  intro x hx hy
  have hinj : Function.Injective x := by
    intro i j hij
    by_cases hi : x i = 0
    · exact hy i j hij (by omega)
    · exact hx i j hij hi
  exact hι (Function.Injective.countable hinj)

/-- Every two open neighbourhoods of the exceptional-fibre sets intersect. -/
theorem exceptional_neighbourhoods_intersect {U V : Set (ι → ℕ)}
    (hU : IsOpen U) (hV : IsOpen V) (hAU : exceptional 0 ⊆ U)
    (hAV : exceptional 1 ⊆ V) : (U ∩ V).Nonempty := by
  classical
  have hex (p : Code ι) := DiscreteNaturalsPower.exists_cylinder hU
    (hAU (p.point_mem_exceptional 0))
  choose F hF using hex
  let next (p : Code ι) := (p.exists_extension (F p)).choose
  have hnext (p : Code ι) : p ≤ next p ∧ F p ⊆ (next p).support :=
    (p.exists_extension (F p)).choose_spec
  let c : ℕ → Code ι := Nat.rec Code.empty (fun _ p ↦ next p)
  have hc : Monotone c := monotone_nat_of_le_succ fun n ↦ (hnext (c n)).1
  have hFc (n : ℕ) : F (c n) ⊆ (c (n + 1)).support := (hnext (c n)).2
  let y := Code.limit c 1
  have hyV : y ∈ V := hAV (Code.limit_mem_exceptional c hc 1)
  obtain ⟨G, hG⟩ := DiscreteNaturalsPower.exists_cylinder hV hyV
  obtain ⟨n, hn⟩ := Code.exists_support_bound c hc G
  let z : ι → ℕ := fun i ↦ if i ∈ F (c n) then (c n).point 0 i else y i
  refine ⟨z, hF (c n) ?_, hG ?_⟩
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    simp only [z, ite_eq_left hi]
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    by_cases hiF : i ∈ F (c n)
    · have hic : i ∈ (c n).support := hn i hi ⟨n + 1, hFc n hiF⟩
      simp only [z, ite_eq_left hiF, Code.point_of_mem _ _ hic]
      exact (Code.limit_of_mem c hc 1 hic).symm
    · simp only [z, ite_eq_right hiF]

/-- **Stone's theorem:** every uncountable power of the discrete naturals is nonnormal. -/
theorem not_normalSpace (hι : ¬Countable ι) : ¬NormalSpace (ι → ℕ) := by
  intro h
  let := h
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation
    (isClosed_exceptional (ι := ι) 0) (isClosed_exceptional 1) (disjoint_exceptional hι)
  obtain ⟨x, hxU, hxV⟩ := exceptional_neighbourhoods_intersect hU hV hAU hAV
  exact disjoint_left.1 hUV hxU hxV

end TopologyByExample.StoneProduct

end
end _Consolidated_002
