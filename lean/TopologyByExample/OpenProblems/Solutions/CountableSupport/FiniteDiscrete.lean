/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CountableSupport.Basic

/-!
# Closures in the Σ-product of a finite discrete group

Let `M` be a discrete group and `I` a type. This file proves tools about the Σ-product
`sigmaProduct I M` (the countably supported elements of the compact group `I → M` when `M` is
finite):

* `mem_closure_iff_cylinder`: closure in `I → M` described by finite sets of coordinates;
* `exists_countable_closed_off`: a countable set of coordinates closed under a countable-valued
  operation on its finite subsets;
* `disjoint_closure_of_isClosed`: two disjoint closed subsets of `sigmaProduct I M` have disjoint
  closures in `I → M`. This is the key lemma behind normality and `ℝ`-factorizability in
  `CountableSupport.FiniteDiscreteProps`.

The arguments were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.CountableSupport

variable {I M : Type*} [Group M]

/-- The support of an element of `sigmaProduct I M` is countable. -/
theorem countable_support (x : sigmaProduct I M) : {i | x.val i ≠ 1}.Countable :=
  x.property

open scoped Classical in
/-- Extension of a function on `J` by `1` outside `J`. -/
def padFun (J : Set I) (y : J → M) : I → M := fun i => if h : i ∈ J then y ⟨i, h⟩ else 1

/-- `padFun J y` agrees with `y` on `J`. -/
theorem padFun_of_mem {J : Set I} (y : J → M) {i : I} (h : i ∈ J) : padFun J y i = y ⟨i, h⟩ := by
  simp [padFun, h]

/-- `padFun J y` is `1` off `J`. -/
theorem padFun_of_notMem {J : Set I} (y : J → M) {i : I} (h : i ∉ J) : padFun J y i = 1 := by
  simp [padFun, h]

/-- The support of `padFun J y` lies in `J`. -/
theorem padFun_support_subset (J : Set I) (y : J → M) : {i | padFun J y i ≠ 1} ⊆ J :=
  fun i hi => by
    by_contra h
    exact hi (padFun_of_notMem y h)

/-- The underlying function of `pad J hJ y` is `padFun J y`. -/
theorem pad_val {J : Set I} (hJ : J.Countable) (y : J → M) : (pad J hJ y).val = padFun J y := rfl

/-- Restricting `padFun J y` to `J` gives back `y`. -/
theorem restrict_padFun (J : Set I) (y : J → M) : (fun i : J => padFun J y i) = y :=
  funext fun i => padFun_of_mem y i.property

/-- A function supported in `J` is the extension by `1` of its restriction to `J`. -/
theorem padFun_restrict {J : Set I} {x : I → M} (hx : {i | x i ≠ 1} ⊆ J) :
    padFun J (fun i : J => x i) = x := by
  funext i
  by_cases h : i ∈ J
  · exact padFun_of_mem _ h
  · rw [padFun_of_notMem _ h]
    by_contra h'
    exact h (hx fun e => h' e.symm)

variable [TopologicalSpace M]

/-- Extension by `1` is continuous. -/
theorem continuous_padFun (J : Set I) : Continuous (padFun (M := M) J) := by
  refine continuous_pi fun i => ?_
  by_cases h : i ∈ J
  · simpa only [padFun_of_mem _ h] using continuous_apply (⟨i, h⟩ : J)
  · simpa only [padFun_of_notMem _ h] using (continuous_const : Continuous fun _ : J → M => (1 : M))

section Discrete

variable [DiscreteTopology M]

omit [Group M] in
/-- In a power of a discrete space, a point lies in the closure of `T` iff for every finite set
of coordinates some point of `T` agrees with it there. -/
theorem mem_closure_iff_cylinder {T : Set (I → M)} {p : I → M} :
    p ∈ closure T ↔ ∀ F : Finset I, ∃ t ∈ T, ∀ i ∈ F, t i = p i := by
  constructor
  · intro hp F
    have ho : IsOpen {t : I → M | ∀ i ∈ F, t i = p i} := by
      have e : {t : I → M | ∀ i ∈ F, t i = p i} = ⋂ i ∈ F, (fun t : I → M => t i) ⁻¹' {p i} := by
        ext; simp
      rw [e]
      exact isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage (continuous_apply i)
    obtain ⟨t, ht, htT⟩ := mem_closure_iff.1 hp _ ho fun _ _ => rfl
    exact ⟨t, htT, ht⟩
  · intro h
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨F, u, hu, hFU⟩ := isOpen_pi_iff.1 hU p hpU
    obtain ⟨t, htT, ht⟩ := h F
    exact ⟨t, hFU fun i hi => (ht i hi) ▸ (hu i hi).2, htT⟩

end Discrete

/-- Closing off: for an operation `g` sending finite sets of coordinates to countable sets, there
is a countable set `J` containing `g F` for every finite `F ⊆ J`. -/
theorem exists_countable_closed_off (g : Finset I → Set I) (hg : ∀ F, (g F).Countable) :
    ∃ J : Set I, J.Countable ∧ ∀ F : Finset I, (F : Set I) ⊆ J → g F ⊆ J := by
  let step : Set I → Set I := fun s => s ∪ ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ s}, g F
  let Js : ℕ → Set I := fun n => step^[n] ∅
  have hsucc (n : ℕ) : Js (n + 1) = step (Js n) := iterate_succ_apply' _ _ _
  have hc (n : ℕ) : (Js n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      rw [hsucc]
      refine ih.union (Set.Countable.biUnion ?_ fun F _ => hg F)
      refine Set.Countable.mono ?_
        ((countable_ofPred_finite_subset ih).preimage Finset.coe_injective)
      exact fun F hF => ⟨F.finite_toSet, hF⟩
  have hmono : Monotone Js := monotone_nat_of_le_succ fun n => by
    rw [hsucc]
    exact subset_union_left
  refine ⟨⋃ n, Js n, countable_iUnion hc, fun F hF => ?_⟩
  obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hF
  refine Subset.trans ?_ (subset_iUnion Js (n + 1))
  rw [hsucc]
  have hF' : F ∈ {F : Finset I | (F : Set I) ⊆ Js n} := hn
  exact (subset_biUnion_of_mem (u := g) hF').trans subset_union_right

variable [DiscreteTopology M]

/-- If `C` is closed in `sigmaProduct I M`, `J` is countable, and for every finite `F` some point of
`C`, supported in `J` whenever `F ⊆ J`, agrees with `p` on `F`, then `p` truncated to `J` lies
in `C`. -/
private theorem pad_mem_of_closed {C : Set (sigmaProduct I M)} (hC : IsClosed C) {J : Set I}
    (hJ : J.Countable) (p : I → M) (c : Finset I → sigmaProduct I M) (hcC : ∀ F, c F ∈ C)
    (hcp : ∀ F, ∀ i ∈ F, (c F).val i = p i)
    (hcJ : ∀ F : Finset I, (F : Set I) ⊆ J → {i | (c F).val i ≠ 1} ⊆ J) :
    pad J hJ (fun i : J => p i) ∈ C := by
  classical
  rw [← hC.closure_eq, closure_subtype, mem_closure_iff_cylinder]
  intro E
  refine ⟨(c (E.filter (· ∈ J))).val, mem_image_of_mem _ (hcC _), fun i hi => ?_⟩
  rw [pad_val]
  by_cases hiJ : i ∈ J
  · rw [padFun_of_mem _ hiJ]
    exact hcp _ i (Finset.mem_filter.2 ⟨hi, hiJ⟩)
  · rw [padFun_of_notMem _ hiJ]
    by_contra h
    exact hiJ (hcJ _ (fun j hj => (Finset.mem_filter.1 hj).2) h)

/-- **Coordinate lemma.** Disjoint closed subsets of `sigmaProduct I M` have disjoint closures in
the full power `I → M`. -/
theorem disjoint_closure_of_isClosed {A B : Set (sigmaProduct I M)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  rw [Set.disjoint_left]
  intro p hpA hpB
  have key : ∀ {C : Set (sigmaProduct I M)}, p ∈ closure (Subtype.val '' C) →
      ∀ F : Finset I, ∃ x ∈ C, ∀ i ∈ F, x.val i = p i := by
    intro C hC F
    obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := mem_closure_iff_cylinder.1 hC F
    exact ⟨x, hx, h⟩
  choose a haA hap using key hpA
  choose b hbB hbp using key hpB
  obtain ⟨J, hJ, hJF⟩ := exists_countable_closed_off
    (fun F => {i | (a F).val i ≠ 1} ∪ {i | (b F).val i ≠ 1})
    (fun F => (countable_support (a F)).union (countable_support (b F)))
  exact disjoint_left.1 hAB
    (pad_mem_of_closed hA hJ p a haA hap fun F hF => subset_union_left.trans (hJF F hF))
    (pad_mem_of_closed hB hJ p b hbB hbp fun F hF => subset_union_right.trans (hJF F hF))

end TopologyByExample.OpenProblems.Solutions.CountableSupport
