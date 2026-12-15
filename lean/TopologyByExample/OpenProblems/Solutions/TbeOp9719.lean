/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import Mathlib.Analysis.Real.Cardinality

/-!
# A homogeneous sequentially compact space without countable tightness (TBE-OP-9719)

Consider the subspace of the Cantor cube `2^ℝ` consisting of the indicator functions of the
countable and the cocountable subsets of `ℝ`. It is closed under pointwise exclusive or, so the
translations `f ↦ f xor k` act transitively by homeomorphisms and the space is homogeneous.
A sequence has a subsequence of a single type, say all with countable support; off the union `E`
of the supports the terms are constant, and since `2^E` is a compact metrizable cube a further
subsequence converges on `E`; the limit, extended constantly off `E`, is again in the space. The
constant function `1` lies in the closure of the finitely supported functions, but no countable
family of them accumulates at `1`, because they all vanish at a common coordinate.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9719

/-- The indicator functions of countable and cocountable subsets of `ℝ`. -/
def countableCocountable : Set (ℝ → Bool) :=
  {f | (f ⁻¹' {true}).Countable ∨ (f ⁻¹' {false}).Countable}

/-- The countable–cocountable subspace of `2^ℝ`. -/
abbrev CountableCocountable : Type := countableCocountable

namespace CountableCocountable

theorem xor_mem {f k : ℝ → Bool} (hf : f ∈ countableCocountable) (hk : k ∈ countableCocountable) :
    (fun i ↦ xor (f i) (k i)) ∈ countableCocountable := by
  rcases hf with hf | hf <;> rcases hk with hk | hk
  · refine Or.inl ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inr ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inr ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all
  · refine Or.inl ((hf.union hk).mono fun i hi ↦ ?_)
    simp only [mem_preimage, mem_singleton_iff, mem_union] at hi ⊢
    cases hfi : f i <;> cases hki : k i <;> simp_all

/-- Translation by `k`: pointwise exclusive or. -/
def translate (k : CountableCocountable) : CountableCocountable ≃ₜ CountableCocountable where
  toFun f := ⟨fun i ↦ xor (f.val i) (k.val i), xor_mem f.property k.property⟩
  invFun f := ⟨fun i ↦ xor (f.val i) (k.val i), xor_mem f.property k.property⟩
  left_inv f := by
    ext i
    simp
  right_inv f := by
    ext i
    simp
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (k.val i))).comp
      ((continuous_apply i).comp continuous_subtypeVal)
  continuous_invFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (k.val i))).comp
      ((continuous_apply i).comp continuous_subtypeVal)

theorem homogeneousSpace : HomogeneousSpace CountableCocountable := by
  refine ⟨fun x y ↦ ⟨translate ⟨fun i ↦ xor (x.val i) (y.val i),
    xor_mem x.property y.property⟩, ?_⟩⟩
  ext i
  simp [translate]

/-- A sequence all of whose terms take the value `b` only on a countable set has a convergent
subsequence. -/
theorem exists_tendsto_of_forall (w : ℕ → CountableCocountable) (b : Bool)
    (hw : ∀ n, ((w n).val ⁻¹' {b}).Countable) :
    ∃ (a : CountableCocountable) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (w ∘ φ) atTop (𝓝 a) := by
  let E : Set ℝ := ⋃ n, (w n).val ⁻¹' {b}
  have hE : E.Countable := countable_iUnion hw
  have := hE.to_subtype
  have hoff : ∀ n, ∀ i ∉ E, (w n).val i = !b := fun n i hi ↦ by
    by_contra h
    exact hi (mem_iUnion.2 ⟨n, by simpa using h⟩)
  obtain ⟨g, φ, hφ, hg⟩ := SeqCompactSpace.tendsto_subseq (fun n (i : E) ↦ (w n).val i)
  classical
  let F : ℝ → Bool := fun i ↦ if h : i ∈ E then g ⟨i, h⟩ else !b
  have hF : F ∈ countableCocountable := by
    have hsub : F ⁻¹' {b} ⊆ E := fun i hi ↦ by
      by_contra h
      simp [F, h] at hi
    cases b
    · exact Or.inr (hE.mono hsub)
    · exact Or.inl (hE.mono hsub)
  refine ⟨⟨F, hF⟩, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  by_cases hi : i ∈ E
  · have := (continuous_apply (⟨i, hi⟩ : E)).continuousAt.tendsto.comp hg
    simpa [F, hi, Function.comp_def] using this
  · have : (fun n ↦ ((w ∘ φ) n).val i) = fun _ ↦ F i := by
      ext n
      simp [F, hi, hoff _ i hi]
    simp only [Function.comp_def] at this ⊢
    rw [this]
    exact tendsto_const_nhds

theorem seqCompactSpace : SeqCompactSpace CountableCocountable := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, ((u n).val ⁻¹' {true}).Countable
  · obtain ⟨ψ, hψ, hψu⟩ := extraction_of_frequently_atTop h
    obtain ⟨a, φ, hφ, ha⟩ := exists_tendsto_of_forall (u ∘ ψ) true hψu
    exact ⟨a, mem_univ _, ψ ∘ φ, hψ.comp hφ, ha⟩
  · rw [not_frequently] at h
    have h' : ∃ᶠ n in atTop, ((u n).val ⁻¹' {false}).Countable :=
      (h.mono fun n hn ↦ (u n).property.resolve_left hn).frequently
    obtain ⟨ψ, hψ, hψu⟩ := extraction_of_frequently_atTop h'
    obtain ⟨a, φ, hφ, ha⟩ := exists_tendsto_of_forall (u ∘ ψ) false hψu
    exact ⟨a, mem_univ _, ψ ∘ φ, hψ.comp hφ, ha⟩

theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableCocountable := by
  rintro ⟨h⟩
  let one : CountableCocountable := ⟨fun _ ↦ true, Or.inr (by simp)⟩
  let A : Set CountableCocountable := {f | (f.val ⁻¹' {true}).Finite}
  have hA : one ∈ closure A := by
    rw [mem_closure_iff]
    intro o ho hone
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ho
    obtain ⟨I, u, hu, hIV⟩ := isOpen_pi_iff.1 hV _ hone
    classical
    let f : ℝ → Bool := fun i ↦ decide (i ∈ I)
    have hfin : (f ⁻¹' {true}).Finite := I.finite_toSet.subset fun i hi ↦ by simpa [f] using hi
    refine ⟨⟨f, Or.inl hfin.countable⟩, hIV fun i hi ↦ ?_, hfin⟩
    have hi' : i ∈ I := hi
    have := (hu i hi).2
    simpa [f, hi', one] using this
  obtain ⟨C, hCA, hC, hoC⟩ := h A one hA
  let T : Set ℝ := ⋃ c ∈ C, (c : CountableCocountable).val ⁻¹' {true}
  have hT : T.Countable := hC.biUnion fun c hc ↦ (hCA hc).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ T := by
    by_contra hcon
    push Not at hcon
    exact Cardinal.not_countable_real (hT.mono fun i _ ↦ hcon i)
  have ho : IsOpen ((fun f : CountableCocountable ↦ f.val i) ⁻¹' {true}) :=
    (isOpen_discrete {true}).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨c, hci, hcC⟩ := mem_closure_iff.1 hoC _ ho rfl
  exact hi (mem_biUnion hcC hci)

end CountableCocountable

/-- TBE-OP-9719 holds: the countable–cocountable subspace of `2^ℝ` is homogeneous and
sequentially compact but not countably tight. -/
theorem curated100Frontier9719 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9719 :=
  ⟨CountableCocountable, inferInstance, CountableCocountable.homogeneousSpace,
    CountableCocountable.seqCompactSpace, CountableCocountable.not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9719
