/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# TBE-OP-4924: a strongly infinite-dimensional totally path disconnected compactum

We prove `disproved : ¬ ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim`, with the
countable power of the pseudo-arc `P` as witness. For each `ε > 0` there is a map of `P` onto the
unit interval sending two fixed points `a`, `b` to `0` and `1` whose fibres have diameter less
than `ε`.
Taking such maps coordinatewise transfers the essentiality of the opposite faces of the cube `Iⁿ`
to the faces `{x i = a}`, `{x i = b}` of `Pⁿ`; by compactness the sequence of these face pairs in
`ℕ → P` admits no partitions with empty intersection.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4924

open Set Metric PseudoArcConstruction

private noncomputable abbrev P := PseudoArcConstruction.Space

private def a : P := ⟨(0, 0), zero_mem_carrier⟩
private def b : P := ⟨(1, 0), one_mem_carrier⟩

private theorem intervalQuotient {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(P, unitInterval), Function.Surjective f ∧ f a = 0 ∧ f b = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  let s := stage n
  refine ⟨s.intervalMap, s.surjective_intervalMap, s.intervalMap_zero, s.intervalMap_one, ?_⟩
  intro x y hxy
  obtain ⟨i, hx, hy⟩ := s.intervalMap_fiber_link (iInter_subset _ n) hxy
  exact hn.hasMesh i _ hx _ hy

/-- A Lebesgue number which also respects closed subsets assigned to the cover members. -/
private theorem faceRadius {X J : Type*} [MetricSpace X] [CompactSpace X] [Finite J]
    (F U : J → Set X) (hF : ∀ j, IsClosed (F j)) (hU : ∀ j, IsOpen (U j))
    (hsub : ∀ j, F j ⊆ U j) (hcov : ∀ x, ∃ j, x ∈ U j) :
    ∃ ε > 0, ∀ x : X, (∃ j, ball x ε ⊆ U j) ∧
      ∀ j, (∃ z ∈ ball x ε, z ∈ F j) → ball x ε ⊆ U j := by
  classical
  let W (x : X) := ⋂ j, if x ∈ U j then U j else (F j)ᶜ
  have hopen (x : X) : IsOpen (W x) := by
    apply isOpen_iInter_of_finite
    intro j
    split <;> first | exact hU j | exact (hF j).isOpen_compl
  have hself (x : X) : x ∈ W x := by
    refine mem_iInter.mpr fun j ↦ ?_
    split_ifs with h
    · exact h
    · exact fun hx ↦ h (hsub j hx)
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hopen
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hself x⟩)
  refine ⟨ε, hε, fun x ↦ ?_⟩
  obtain ⟨c, hc⟩ := hball x (mem_univ x)
  have incl (j : J) : ball x ε ⊆ (if c ∈ U j then U j else (F j)ᶜ) :=
    hc.trans (iInter_subset _ j)
  obtain ⟨j, hj⟩ := hcov c
  refine ⟨⟨j, by simpa [hj] using incl j⟩, fun k ⟨z, hz, hzF⟩ ↦ ?_⟩
  by_cases hk : c ∈ U k
  · simpa [hk] using incl k
  · exact False.elim ((show z ∉ F k by simpa [hk] using incl k hz) hzF)

private def wholeFiber {X Y : Type*} (f : X → Y) (U : Set X) : Set Y :=
  {y | ∀ x, f x = y → x ∈ U}

private theorem wholeFiber_open {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    {U : Set X} (hU : IsOpen U) : IsOpen (wholeFiber f U) := by
  have he : wholeFiber f U = (f '' Uᶜ)ᶜ := by
    ext y
    change (∀ x, f x = y → x ∈ U) ↔ y ∉ f '' Uᶜ
    constructor
    · rintro h ⟨x, hx, hxy⟩
      exact hx (h x hxy)
    · intro h x hxy
      by_contra hx
      exact h ⟨x, hx, hxy⟩
  rw [he]
  exact (hU.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl

private theorem finiteEssential (n : ℕ) (L : Fin n → Set (Fin n → P))
    (hL : ∀ i, IsPartitionBetween (L i) {x | x i = a} {x | x i = b}) :
    (⋂ i, L i).Nonempty := by
  classical
  by_contra hempty
  choose U V hU hV hUV hA hB hcompl using fun i ↦ (hL i).2
  let side (j : Fin n × Bool) := if j.2 then V j.1 else U j.1
  let pt (k : Bool) := if k then b else a
  let val (k : Bool) : unitInterval := if k then 1 else 0
  let face (j : Fin n × Bool) : Set (Fin n → P) := {x | x j.1 = pt j.2}
  have hopen (j) : IsOpen (side j) := by
    rcases j with ⟨i, _ | _⟩ <;> first | exact hU i | exact hV i
  have hsub (j) : face j ⊆ side j := by
    rcases j with ⟨i, _ | _⟩ <;> first | exact hA i | exact hB i
  have cover (x : Fin n → P) : ∃ j, x ∈ side j := by
    have hx : ¬ ∀ i, x ∈ L i := fun h ↦ hempty ⟨x, mem_iInter.mpr h⟩
    obtain ⟨i, hi⟩ := not_forall.mp hx
    have hm : x ∈ U i ∪ V i := (hcompl i).symm ▸ hi
    exact hm.elim (fun h ↦ ⟨(i, false), h⟩) (fun h ↦ ⟨(i, true), h⟩)
  obtain ⟨ε, hε, hc⟩ := faceRadius face side
    (fun j ↦ isClosed_eq (continuous_apply j.1) continuous_const) hopen hsub cover
  obtain ⟨f, hf, hfa, hfb, hsmall⟩ := intervalQuotient hε
  let q (x : Fin n → P) (i : Fin n) := f (x i)
  have hq : Continuous q := continuous_pi fun i ↦ f.continuous.comp (continuous_apply i)
  have honto : Function.Surjective q := fun y ↦
    ⟨fun i ↦ (hf (y i)).choose, funext fun i ↦ (hf (y i)).choose_spec⟩
  have near {x z : Fin n → P} (h : q z = q x) : z ∈ ball x ε :=
    (dist_pi_lt_iff hε).mpr fun i ↦ hsmall _ _ (congrFun h i)
  let W (j : Fin n × Bool) := wholeFiber q (side j)
  have hWo (j) : IsOpen (W j) := wholeFiber_open hq (hopen j)
  have hWcov (y : Fin n → unitInterval) : ∃ j, y ∈ W j := by
    obtain ⟨x, rfl⟩ := honto y
    obtain ⟨j, hj⟩ := (hc x).1
    exact ⟨j, fun z hz ↦ hj (near hz)⟩
  have hWface (i : Fin n) (k : Bool) : {y | y i = val k} ⊆ W (i, k) := by
    intro y hy
    obtain ⟨x, rfl⟩ := honto y
    let w := Function.update x i (pt k)
    have hpt : f (pt k) = val k := by cases k <;> assumption
    have hw : q w = q x := by
      funext l
      by_cases hl : l = i
      · subst l
        simpa [q, w] using hpt.trans hy.symm
      · simp [q, w, hl]
    have hwF : w ∈ face (i, k) := by simp [w, face]
    exact fun z hz ↦ (hc x).2 (i, k) ⟨w, near hw, hwF⟩ (near hz)
  let T (i : Fin n) := (W (i, false) ∪ W (i, true))ᶜ
  have hpart (i : Fin n) : IsPartitionBetween (T i) {y | y i = 0} {y | y i = 1} := by
    refine ⟨((hWo _).union (hWo _)).isClosed_compl, _, _, hWo _, hWo _, ?_,
      hWface i false, hWface i true, (compl_compl _).symm⟩
    refine Set.disjoint_left.mpr fun y hl hr ↦ ?_
    obtain ⟨x, hx⟩ := honto y
    exact Set.disjoint_left.mp (hUV i) (hl x hx) (hr x hx)
  obtain ⟨y, hy⟩ := PolishSpaces.cube_partition_nonempty_iInter n T hpart
  obtain ⟨⟨i, k⟩, hk⟩ := hWcov y
  have hi := mem_iInter.mp hy i
  cases k
  · exact hi (Or.inl hk)
  · exact hi (Or.inr hk)

private theorem infiniteEssential : ¬ WeaklyInfiniteDimensionalSpace (ℕ → P) := by
  intro h
  let A (n : ℕ) : Set (ℕ → P) := {x | x n = a}
  let B (n : ℕ) : Set (ℕ → P) := {x | x n = b}
  have hab : a ≠ b := by
    intro he
    have := congrArg (fun p : P ↦ p.val.1) he
    norm_num [a, b] at this
  obtain ⟨L, hL, hempty⟩ := h.out A B (fun i ↦
    ⟨isClosed_eq (continuous_apply i) continuous_const,
     isClosed_eq (continuous_apply i) continuous_const,
     Set.disjoint_left.mpr fun _ hx hy ↦ hab (hx.symm.trans hy)⟩)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed L (fun i ↦ (hL i).1)
    (hempty ▸ disjoint_empty _)
  let n := s.sup id + 1
  let pad (x : Fin n → P) (j : ℕ) := if hj : j < n then x ⟨j, hj⟩ else a
  have hpad : Continuous pad := by
    apply continuous_pi
    intro j
    by_cases hj : j < n <;> simp only [pad, hj, ↓reduceDIte] <;> fun_prop
  have hfin (i : Fin n) : IsPartitionBetween (pad ⁻¹' L i) {x | x i = a} {x | x i = b} := by
    obtain ⟨hclosed, U, V, hU, hV, hd, hl, hr, hc⟩ := hL i
    refine ⟨hclosed.preimage hpad, _, _, hU.preimage hpad, hV.preimage hpad, hd.preimage pad,
      fun x hx ↦ hl ?_, fun x hx ↦ hr ?_, ?_⟩
    · simpa [A, pad, i.isLt] using hx
    · simpa [B, pad, i.isLt] using hx
    · rw [← preimage_union, hc, preimage_compl]
  obtain ⟨x, hx⟩ := finiteEssential n _ hfin
  apply Set.disjoint_left.mp hs (mem_univ (pad x))
  refine mem_iInter₂.mpr fun j hj ↦ ?_
  exact mem_iInter.mp hx ⟨j, Nat.lt_succ_of_le (Finset.le_sup (f := id) hj)⟩

/-- The countable product of pseudo-arcs is a compact, completely metrizable, separable,
totally path disconnected space with an infinite essential family of closed pairs. -/
public theorem disproved :
    ¬ FrontierMined.ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim := by
  intro h
  let : TotallyPathDisconnectedSpace P := totallyPathDisconnectedSpace
  exact infiniteEssential (h (ℕ → P) inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4924
