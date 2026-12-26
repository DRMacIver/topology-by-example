/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridSpace
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# A target which is not first countable

The families of finite support indexed by the real line, with the product topology, are a
topological vector space of cardinality the continuum which is not first countable. We show that a
graph with values in this space is not metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

section

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {K U : Type} [Countable K] {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- Every element of the target is the invisible coordinate of points of the graph whose visible
coordinates are arbitrarily close to zero. -/
theorem exists_small (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) (u : U)
    {O : Set (K → (Fin 5 → Base F) × M)} (hO : O ∈ 𝓝 0) :
    ∃ x ∈ graph S refl, x.1 ∈ O ∧ x.2 = u := by
  choose r hr x hx hxu h using fun n : ℕ ↦ exists_near (refl := refl) S
    (0, u) (δ := 1 / ((n : ℝ) + 1))
    ⟨by positivity, by
      rw [div_le_one (by positivity)]
      linarith [n.cast_nonneg (α := ℝ)]⟩
  have hu : Tendsto (fun n : ℕ ↦ (Base.upTo (1 / ((n : ℝ) + 1) * r n) : Base F)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (a := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) (fun n ↦ ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 : 1 / ((n : ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [n.cast_nonneg (α := ℝ)]
    have h0 : 0 ≤ 1 / ((n : ℝ) + 1) := by positivity
    rw [Base.norm_upTo ⟨mul_nonneg h0 (hr n).1,
      (mul_le_of_le_one_right h0 (hr n).2).trans h1⟩]
    exact mul_le_of_le_one_right h0 (hr n).2
  have h2 : Tendsto (fun n ↦ (x n).1) atTop (𝓝 0) := by
    refine tendsto_pi_nhds.mpr fun k ↦ ?_
    have h3 := ((continuous_single (A := fun _ : Fin 5 ↦ Base F) 1).tendsto 0).comp hu
    rw [Pi.single_zero] at h3
    refine Tendsto.congr (fun n ↦ ?_) (h3.prodMk_nhds (tendsto_const_nhds (x := (0 : M))))
    rw [(h n k).2]
    exact Prod.ext (zero_add _).symm rfl
  obtain ⟨n, hn⟩ := (h2.eventually hO).exists
  exact ⟨x n, hx n, hn, hxu n⟩

end

variable (F : Type) [NormedField F] [TrivialNorm F]

/-- Families of finite support indexed by the real line, with the product topology. -/
def fineTarget : Submodule F (ℝ → Base F) where
  carrier := {f | {d | f d ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := fun {f g} hf hg ↦ (hf.union hg).subset fun d hd ↦ by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hd (by simp [h.1, h.2])
  smul_mem' := fun c f hf ↦ hf.subset fun d hd h ↦ hd (by simp [h])

variable {F} [Countable F] [CompleteSpace F]

instance : PathConnectedSpace (fineTarget F) :=
  pathConnected_of_cut
    (fun t f ↦ ⟨fun d ↦ Base.mul (Base.upTo t) (f.val d), Set.Finite.subset f.property
      fun d hd h ↦ hd (by simp [h])⟩)
    (fun f ↦ (continuous_pi fun d ↦ (Base.continuous_mul_right (f.val d)).comp
      ((continuous_upTo.comp continuous_subtypeVal).congr fun t ↦ by
        rw [comp_apply, projIcc_of_mem _ t.property])).subtype_mk _)
    (fun f ↦ Subtype.ext (funext fun d ↦ by simp [Base.upTo_zero]))
    (fun f ↦ Subtype.ext (funext fun d ↦ by simp [Base.one_mul]))

omit [CompleteSpace F] in
omit [TrivialNorm F] in
theorem mk_fineTarget_le : #(fineTarget F) ≤ 𝔠 := by
  have h : Injective fun f : fineTarget F ↦ Finsupp.ofSupportFinite f.val f.property :=
    fun f g h ↦ Subtype.ext (congrArg (fun k : ℝ →₀ Base F ↦ (k : ℝ → Base F)) h)
  refine (mk_le_of_injective h).trans ?_
  have : Nontrivial (Base F) := ⟨⟨_, _, upTo_one_ne_zero⟩⟩
  rw [mk_finsupp_of_infinite, mk_real]
  exact max_le le_rfl mk_base_le_continuum

omit [TrivialNorm F] [Countable F] [CompleteSpace F] in
/-- A graph with values in this target is not metrizable. -/
theorem not_metrizable_fine
    {M' : Type} [AddCommGroup M'] [Module F M']
    [TopologicalSpace M'] {M : Submodule F M'} {K : Type} {k₀ : K}
    {q : Quadratic F M (fineTarget F)} {A : K → Type} {a : ∀ k, A k → M}
    {w : A k₀ → fineTarget F} (S : Skeleton M K k₀ (fineTarget F) q.Q a w) (refl : K → Prop) :
    ¬ MetrizableSpace (Sharp S refl) := by
  classical
  intro hm
  have hp : PseudoMetrizableSpace (Sharp S refl) := hm.toPseudoMetrizableSpace
  have hf : FirstCountableTopology (Sharp S refl) := hp.firstCountableTopology
  have hg := hf.nhds_generated_countable (origin : Sharp S refl)
  obtain ⟨V, hV⟩ := (𝓝 (origin : Sharp S refl)).exists_antitone_basis
  have key (n : ℕ) : ∃ s : Set ℝ, s.Finite ∧ ∀ u : fineTarget F, (∀ i ∈ s, u.val i = 0) →
      ∃ x : Sharp S refl, x ∈ V n ∧ x.val.2 = u := by
    have h1 : V n ∈ 𝓝 (origin : Sharp S refl) := hV.mem n
    rw [nhds_induced, origin_val, mem_comap] at h1
    obtain ⟨O, hO, hOV⟩ := h1
    rw [show (0 : Ambient F M K (fineTarget F)) = (0, 0) from rfl, mem_nhds_prod_iff] at hO
    obtain ⟨P, hP, B, hB, hPB⟩ := hO
    rw [nhds_induced, mem_comap] at hB
    obtain ⟨B', hB', hBB⟩ := hB
    rw [nhds_pi, Filter.mem_pi] at hB'
    obtain ⟨s, hs, t, ht, hst⟩ := hB'
    refine ⟨s, hs, fun u hu ↦ ?_⟩
    obtain ⟨x, hx, hxP, hxu⟩ := exists_small S refl u hP
    refine ⟨⟨x, hx⟩, hOV (hPB ⟨hxP, hBB (hst fun i hi ↦ ?_)⟩), hxu⟩
    rw [hxu, hu i hi]
    exact mem_of_mem_nhds (ht i)
  choose s hs hsV using key
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ n, s n := by
    by_contra! h
    exact Cardinal.not_countable_real ((countable_iUnion fun n ↦ (hs n).countable).mono
      fun x _ ↦ h x)
  have hW : {x : Sharp S refl | ‖x.val.2.val i‖ < 1} ∈ 𝓝 (origin : Sharp S refl) := by
    refine IsOpen.mem_nhds (isOpen_lt ?_ continuous_const) ?_
    · exact ((continuous_apply i).comp (continuous_subtypeVal.comp
        (continuous_snd.comp continuous_subtypeVal))).norm
    · rw [mem_ofPred_eq, origin_val]
      exact (norm_zero (E := Base F)).trans_lt one_pos
  obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.mp hW
  let u : fineTarget F := ⟨Pi.single i (Base.upTo 1), (finite_singleton i).subset fun j hj ↦ by
    by_contra h
    exact hj (Pi.single_eq_of_ne h _)⟩
  obtain ⟨x, hx, hxu⟩ := hsV n u fun j hj ↦
    Pi.single_eq_of_ne (ne_of_mem_of_not_mem hj fun h ↦ hi (mem_iUnion.mpr ⟨n, h⟩)) _
  have h1 : ‖x.val.2.val i‖ < 1 := hn hx
  rw [hxu] at h1
  change ‖(Pi.single i (Base.upTo 1) : ℝ → Base F) i‖ < 1 at h1
  rw [Pi.single_eq_same, Base.norm_upTo (right_mem_Icc.mpr zero_le_one)] at h1
  exact lt_irrefl _ h1

end TopologyByExample.SharpGraphs
