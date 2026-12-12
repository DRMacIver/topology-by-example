/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-4244: Dimensional kernel of a compact Hausdorff space of weight `> ℵ₀` need not be `F_σ`

We disprove `QagtPartQ2.MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma`
(Megaritis, QAGT 35(2), Question 5.6, p. 86): there exists a compact Hausdorff space `X` with
`w(X) > ℵ₀` and `ind(X) = 1` whose dimensional kernel `K(X) = {x ∈ X | ind_x(X) = 1}` is not an
`F_σ`-subset of `X`.

## Counterexample

Let `D := ℕ → Bool` carry the discrete topology, and let `X := OnePoint (D × unitInterval)` be the
one-point compactification of `D × [0, 1]`.

1. **Weight `> ℵ₀`:** The clopen fibres `{(d, t) | t ∈ [0, 1]}` (`d ∈ D`) form an uncountable
   family of pairwise disjoint nonempty open sets, so every topological basis of `X` has
   cardinality at least `#D = 𝔠 > ℵ₀`.
2. **Exact small inductive dimension `ind(X) = 1`:**
   - Every neighborhood of `∞` has compact complement in `D × [0, 1]`, whose projection to `D` is
     finite (`F`), so `X \ (F × [0, 1])` is a clopen neighborhood of `∞` inside it; thus
     `ind_∞(X) = 0`.
   - Every point `(d, t)` has arbitrarily small open interval neighborhoods `{d} × (t - ε, t + ε)`
     in its fibre whose frontier in `X` has at most two points (hence is finite Hausdorff, so
     `ind = 0`), giving `ind_{(d, t)}(X) ≤ 1`.
   - By connectedness of `[0, 1]`, no `(d, t)` has a clopen neighborhood omitting another point
     of its fibre, so `ind_{(d, t)}(X) ≠ 0`.
3. **Dimensional kernel `K(X) = X \ {∞}` is not `F_σ`:** Any closed subset of `X` contained in
   `X \ {∞}` is compact in `D × [0, 1]`, hence projects onto a finite subset of `D`. A countable
   union of such closed sets can therefore project onto only a countable subset of `D`,
   contradicting that `D = ℕ → Bool` is uncountable.

The same construction is described in PR 222, using an uncountable family of intervals.

This file was written by Gemini 4 Neon (Google), using Antigravity under the direction of
Evgenii Pavlov. Codex (OpenAI) checked the proof and prepared it for submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4244

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Cardinal

/-- An uncountable discrete index type `ℕ → Bool` wrapped so it carries the discrete topology. -/
structure DiscIdx where
  /-- The underlying sequence of booleans. -/
  val : ℕ → Bool

instance : TopologicalSpace DiscIdx := ⊥

instance : DiscreteTopology DiscIdx := ⟨rfl⟩

instance : Uncountable DiscIdx := by
  rw [← not_countable_iff]
  intro h
  have _ : Nonempty DiscIdx := ⟨⟨fun _ ↦ false⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat DiscIdx
  obtain ⟨n, hn⟩ := hf ⟨fun k ↦ !(f k).val k⟩
  have hfn : (f n).val n = !(f n).val n := congrFun (congrArg DiscIdx.val hn) n
  cases hval : (f n).val n <;> simp [hval] at hfn

/-- The counterexample space: the one-point compactification of `DiscIdx × [0, 1]`. -/
abbrev CounterSpace := OnePoint (DiscIdx × unitInterval)

/-- The fibre of `d : DiscIdx` embedded into `CounterSpace`. -/
def fibre (d : DiscIdx) : Set CounterSpace :=
  ((↑) : DiscIdx × unitInterval → CounterSpace) ''
    (({d} : Set DiscIdx) ×ˢ (univ : Set unitInterval))

lemma isOpen_fibre (d : DiscIdx) : IsOpen (fibre d) := by
  rw [fibre, OnePoint.isOpen_image_coe]
  exact (isOpen_discrete {d}).prod isOpen_univ

lemma mem_fibre_zero (d : DiscIdx) : ((d, (0 : unitInterval)) : CounterSpace) ∈ fibre d :=
  ⟨(d, 0), ⟨rfl, trivial⟩, rfl⟩

lemma pairwiseDisjoint_fibre : Pairwise fun d₁ d₂ ↦ Disjoint (fibre d₁) (fibre d₂) := by
  intro d₁ d₂ hne
  rw [Set.disjoint_left]
  rintro _ ⟨⟨a, t⟩, ⟨ha, _⟩, rfl⟩ ⟨⟨b, s⟩, ⟨hb, _⟩, heq⟩
  have hpair : (b, s) = (a, t) := OnePoint.coe_injective heq
  exact hne ((mem_singleton_iff.mp ha).symm.trans ((congrArg Prod.fst hpair).symm.trans
    (mem_singleton_iff.mp hb)))

/-- `topWeight CounterSpace > ℵ₀`. -/
lemma aleph0_lt_topWeight_counterSpace : ℵ₀ < topWeight CounterSpace := by
  have hcard : ℵ₀ < #DiscIdx := Cardinal.aleph0_lt_mk_iff.mpr inferInstance
  refine lt_of_lt_of_le hcard ?_
  unfold topWeight
  apply le_csInf
  · exact ⟨#{U : Set CounterSpace | IsOpen U}, {U : Set CounterSpace | IsOpen U},
      TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  · rintro κ ⟨B, hB, rfl⟩
    have hchoose : ∀ d : DiscIdx, ∃ V ∈ B, ((d, (0 : unitInterval)) : CounterSpace) ∈ V ∧
        V ⊆ fibre d := by
      intro d
      exact hB.exists_subset_of_mem_open (mem_fibre_zero d) (isOpen_fibre d)
    choose V hVB hVmem hVsub using hchoose
    have hinj : Function.Injective (fun d : DiscIdx ↦ (⟨V d, hVB d⟩ : B)) := by
      intro d₁ d₂ heq
      by_contra hne
      have hVeq : V d₁ = V d₂ := congrArg Subtype.val heq
      have hmem : ((d₁, (0 : unitInterval)) : CounterSpace) ∈ fibre d₂ :=
        hVsub d₂ (hVeq ▸ hVmem d₁)
      exact Set.disjoint_left.mp (pairwiseDisjoint_fibre hne) (mem_fibre_zero d₁) hmem
    exact Cardinal.mk_le_of_injective hinj

/-- Local small inductive dimension at `OnePoint.infty` is `0`. -/
lemma smallIndAtLe_zero_infty : SmallIndAtLe 0 CounterSpace (OnePoint.infty : CounterSpace) := by
  intro U hUo hUinf
  have hcomp : IsCompact (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' U)ᶜ :=
    ((OnePoint.isOpen_iff_of_mem hUinf).mp hUo).2
  let F : Set DiscIdx := Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' U)ᶜ
  have hFcomp : IsCompact F := hcomp.image continuous_fst
  have hFfin : F.Finite := isCompact_iff_finite.mp hFcomp
  let K : Set (DiscIdx × unitInterval) := F ×ˢ (univ : Set unitInterval)
  have hKcomp : IsCompact K := hFcomp.prod isCompact_univ
  have hKclosed : IsClosed K := hFfin.isClosed.prod isClosed_univ
  have hKopen : IsOpen K := (isOpen_discrete F).prod isOpen_univ
  let V : Set CounterSpace := (((↑) : DiscIdx × unitInterval → CounterSpace) '' K)ᶜ
  have hVinf : (OnePoint.infty : CounterSpace) ∈ V := by
    rintro ⟨p, _, hp⟩
    exact OnePoint.coe_ne_infty p hp
  have hVpre : (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' V)ᶜ = K := by
    ext p
    simp [V, OnePoint.coe_injective.mem_set_image]
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_iff_of_mem hVinf, hVpre]
    exact ⟨hKclosed, hKcomp⟩
  have hVclosed : IsClosed V := by
    rw [isClosed_compl_iff, OnePoint.isOpen_image_coe]
    exact hKopen
  have hVsub : V ⊆ U := by
    intro x hxV
    induction x using OnePoint.rec with
    | infty => exact hUinf
    | coe p =>
      by_contra hpU
      have hpF : p.1 ∈ F := ⟨p, hpU, rfl⟩
      exact hxV ⟨p, ⟨hpF, trivial⟩, rfl⟩
  refine ⟨V, hVopen, hVinf, hVsub, ?_⟩
  rw [frontier, hVclosed.closure_eq, hVopen.interior_eq, sdiff_self]

/-- Any finite `T₁` space has small inductive dimension `0`. -/
lemma smallInductiveDimLe_zero_of_finite_t1 {Z : Type} [TopologicalSpace Z]
    [Finite Z] [T1Space Z] : SmallInductiveDimLe 0 Z := by
  intro z U _ hzU
  have hzo : IsOpen ({z} : Set Z) := isOpen_discrete {z}
  have hzc : IsClosed ({z} : Set Z) := isClosed_singleton
  refine ⟨{z}, hzo, mem_singleton z, singleton_subset_iff.mpr hzU, ?_⟩
  rw [frontier, hzc.closure_eq, hzo.interior_eq, sdiff_self]

/-- Local small inductive dimension at every finite point `(d, t)` is at most `1`. -/
lemma smallIndAtLe_one_coe (d : DiscIdx) (t : unitInterval) :
    SmallIndAtLe 1 CounterSpace ((d, t) : CounterSpace) := by
  intro U hUo hUmem
  let f : unitInterval → CounterSpace := fun s ↦ ((d, s) : CounterSpace)
  have hf_cont : Continuous f :=
    OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
  have hpre_open : IsOpen (f ⁻¹' U) := hUo.preimage hf_cont
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hpre_open t hUmem
  let J : Set unitInterval := {s : unitInterval | (t : ℝ) - ε < s ∧ (s : ℝ) < t + ε}
  let K : Set unitInterval := {s : unitInterval | (t : ℝ) - ε ≤ s ∧ (s : ℝ) ≤ t + ε}
  have hJopen : IsOpen J :=
    (isOpen_lt continuous_const continuous_subtypeVal).inter
      (isOpen_lt continuous_subtypeVal continuous_const)
  have hKclosed : IsClosed K :=
    (isClosed_le continuous_const continuous_subtypeVal).inter
      (isClosed_le continuous_subtypeVal continuous_const)
  have hKcomp : IsCompact K := hKclosed.isCompact
  have htJ : t ∈ J := ⟨by linarith, by linarith⟩
  have hJsub : J ⊆ f ⁻¹' U := by
    intro s hs
    apply hεsub
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
  let V : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) '' (({d} : Set DiscIdx) ×ˢ J)
  let C : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) '' (({d} : Set DiscIdx) ×ˢ K)
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_image_coe]
    exact (isOpen_discrete {d}).prod hJopen
  have hVmem : ((d, t) : CounterSpace) ∈ V := ⟨(d, t), ⟨rfl, htJ⟩, rfl⟩
  have hVsub : V ⊆ U := by
    rintro _ ⟨⟨a, s⟩, ⟨ha, hsJ⟩, rfl⟩
    dsimp only [mem_singleton_iff] at ha
    subst ha
    exact hJsub hsJ
  have hCclosed : IsClosed C := by
    have hnotinf : (OnePoint.infty : CounterSpace) ∉ C := by
      rintro ⟨p, _, hp⟩
      exact OnePoint.coe_ne_infty p hp
    rw [OnePoint.isClosed_iff_of_notMem hnotinf]
    have hpre : ((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' C = ({d} : Set DiscIdx) ×ˢ K := by
      ext p
      simp [C, OnePoint.coe_injective.mem_set_image]
    rw [hpre]
    exact ⟨isClosed_singleton.prod hKclosed, isCompact_singleton.prod hKcomp⟩
  have hVsubC : V ⊆ C := by
    rintro _ ⟨⟨a, s⟩, ⟨ha, hs⟩, rfl⟩
    exact ⟨(a, s), ⟨ha, le_of_lt hs.1, le_of_lt hs.2⟩, rfl⟩
  have hfrSub : frontier V ⊆
      ((↑) : DiscIdx × unitInterval → CounterSpace) ''
        (({d} : Set DiscIdx) ×ˢ {s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε}) := by
    intro x hx
    have hxC : x ∈ C := closure_minimal hVsubC hCclosed hx.1
    have hxnotV : x ∉ V := by
      rw [frontier, hVopen.interior_eq] at hx
      exact hx.2
    obtain ⟨⟨a, s⟩, ⟨ha, hs1, hs2⟩, rfl⟩ := hxC
    refine ⟨(a, s), ⟨ha, ?_⟩, rfl⟩
    by_contra hne
    rcases not_or.mp hne with ⟨hne1, hne2⟩
    exact hxnotV ⟨(a, s), ⟨ha, lt_of_le_of_ne hs1 (Ne.symm hne1), lt_of_le_of_ne hs2 hne2⟩, rfl⟩
  have hSfin : ({s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε}).Finite := by
    have hsub : {s : unitInterval | (s : ℝ) = t - ε ∨ (s : ℝ) = t + ε} ⊆
        (Subtype.val : unitInterval → ℝ) ⁻¹' {(t : ℝ) - ε, (t : ℝ) + ε} := by
      intro s hs
      exact hs
    exact (Set.toFinite ({(t : ℝ) - ε, (t : ℝ) + ε} : Set ℝ)).preimage
      Subtype.val_injective.injOn |>.subset hsub
  have hfrFin : (frontier V).Finite :=
    (((finite_singleton d).prod hSfin).image _).subset hfrSub
  have _ : Finite ↥(frontier V) := hfrFin.to_subtype
  have _ : T1Space CounterSpace := inferInstance
  exact ⟨V, hVopen, hVmem, hVsub, smallInductiveDimLe_zero_of_finite_t1⟩

/-- Local small inductive dimension at every finite point `(d, t)` is not `0`. -/
lemma not_smallIndAtLe_zero_coe (d : DiscIdx) (t : unitInterval) :
    ¬ SmallIndAtLe 0 CounterSpace ((d, t) : CounterSpace) := by
  intro h0
  obtain ⟨t', ht'ne⟩ : ∃ t' : unitInterval, t' ≠ t := by
    by_cases ht : t = 0
    · exact ⟨1, by rw [ht]; exact one_ne_zero⟩
    · exact ⟨0, Ne.symm ht⟩
  let U : Set CounterSpace :=
    ((↑) : DiscIdx × unitInterval → CounterSpace) ''
      (({d} : Set DiscIdx) ×ˢ ({t'}ᶜ : Set unitInterval))
  have hUopen : IsOpen U := by
    rw [OnePoint.isOpen_image_coe]
    exact (isOpen_discrete {d}).prod isClosed_singleton.isOpen_compl
  have hUmem : ((d, t) : CounterSpace) ∈ U := ⟨(d, t), ⟨rfl, Ne.symm ht'ne⟩, rfl⟩
  obtain ⟨V, hVo, hVmem, hVsub, hVfr⟩ := h0 U hUopen hUmem
  have hVc : IsClosed V := by
    rw [← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxV
    have : x ∈ frontier V := ⟨hx, by rwa [hVo.interior_eq]⟩
    rw [hVfr] at this
    exact this
  let f : unitInterval → CounterSpace := fun s ↦ ((d, s) : CounterSpace)
  have hf_cont : Continuous f :=
    OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
  have hclopen : IsClopen (f ⁻¹' V) := ⟨hVc.preimage hf_cont, hVo.preimage hf_cont⟩
  rcases isClopen_iff.mp hclopen with hempty | huniv
  · have : t ∈ (∅ : Set unitInterval) := hempty ▸ hVmem
    exact this
  · have ht'V : ((d, t') : CounterSpace) ∈ V := by
      have : t' ∈ f ⁻¹' V := by rw [huniv]; trivial
      exact this
    obtain ⟨⟨a, s⟩, ⟨_, hsne⟩, heq⟩ := hVsub ht'V
    have : s = t' := congrArg Prod.snd (OnePoint.coe_injective heq)
    exact hsne this

/-- `CounterSpace` has exact small inductive dimension `1`. -/
lemma smallIndEq_one_counterSpace : SmallIndEq 1 CounterSpace := by
  refine ⟨?_, by simp, ?_⟩
  · intro x U hUo hxU
    induction x using OnePoint.rec with
    | infty =>
      obtain ⟨V, hVo, hVmem, hVsub, hVfr⟩ := smallIndAtLe_zero_infty U hUo hxU
      refine ⟨V, hVo, hVmem, hVsub, ?_⟩
      intro z
      have hz : z.val ∈ (∅ : Set CounterSpace) := hVfr ▸ z.property
      exact False.elim hz
    | coe p =>
      exact smallIndAtLe_one_coe p.1 p.2 U hUo hxU
  · intro m hm hdim
    have hm0 : m = 0 := Nat.lt_one_iff.mp hm
    subst hm0
    let d₀ : DiscIdx := ⟨fun _ ↦ false⟩
    exact not_smallIndAtLe_zero_coe d₀ 0 (hdim ((d₀, (0 : unitInterval)) : CounterSpace))

/-- The dimensional kernel `dimKernelNat 1 CounterSpace` is `CounterSpace \ {∞}`. -/
lemma dimKernelNat_one_counterSpace :
    dimKernelNat 1 CounterSpace = {x : CounterSpace | x ≠ (OnePoint.infty : CounterSpace)} := by
  ext x
  induction x using OnePoint.rec with
  | infty =>
    simp only [dimKernelNat, mem_ofPred_eq, ne_eq, not_true_eq_false, iff_false, not_and,
      not_forall, not_not]
    intro _
    exact ⟨0, Nat.zero_lt_one, smallIndAtLe_zero_infty⟩
  | coe p =>
    simp only [dimKernelNat, mem_ofPred_eq, ne_eq, OnePoint.coe_ne_infty, not_false_eq_true,
      iff_true]
    refine ⟨smallIndAtLe_one_coe p.1 p.2, ?_⟩
    intro m hm
    have hm0 : m = 0 := Nat.lt_one_iff.mp hm
    subst hm0
    exact not_smallIndAtLe_zero_coe p.1 p.2

/-- The dimensional kernel `CounterSpace \ {∞}` is not an `F_σ`-set. -/
lemma not_isFSigmaSet_dimKernel : ¬ IsFSigmaSet (dimKernelNat 1 CounterSpace) := by
  rw [dimKernelNat_one_counterSpace]
  rintro ⟨F, hFc, hFeq⟩
  have hproj_fin : ∀ n : ℕ,
      (Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n)).Finite := by
    intro n
    have hnotinf : (OnePoint.infty : CounterSpace) ∉ F n := by
      intro hinf
      have hmem : (OnePoint.infty : CounterSpace) ∈ ⋃ k, F k := mem_iUnion.mpr ⟨n, hinf⟩
      rw [← hFeq] at hmem
      exact hmem rfl
    have hcomp : IsCompact (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n) :=
      ((OnePoint.isClosed_iff_of_notMem hnotinf).mp (hFc n)).2
    exact isCompact_iff_finite.mp (hcomp.image continuous_fst)
  have hcov : (univ : Set DiscIdx) =
      ⋃ n : ℕ, Prod.fst '' (((↑) : DiscIdx × unitInterval → CounterSpace) ⁻¹' F n) := by
    ext d
    simp only [mem_univ, mem_iUnion, mem_image, mem_preimage, true_iff]
    have hmem : ((d, (0 : unitInterval)) : CounterSpace) ∈ ⋃ n, F n := by
      rw [← hFeq]
      exact OnePoint.coe_ne_infty (d, 0)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact ⟨n, (d, 0), hn, rfl⟩
  have hcount : (univ : Set DiscIdx).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦ (hproj_fin n).countable
  have hDcount : Countable DiscIdx := countable_univ_iff.mp hcount
  have hDunc : ¬ Countable DiscIdx := not_countable_iff.mpr inferInstance
  exact hDunc hDcount

/-- **TBE-OP-4244** is false: `OnePoint ((ℕ → Bool) × [0, 1])` is a compact Hausdorff space of
weight `> ℵ₀` with `ind(X) = 1` whose dimensional kernel is not `F_σ`. -/
theorem disproved : ¬ QagtPartQ2.MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma := by
  intro h
  exact not_isFSigmaSet_dimKernel
    (h CounterSpace 1 le_rfl aleph0_lt_topWeight_counterSpace smallIndEq_one_counterSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4244
