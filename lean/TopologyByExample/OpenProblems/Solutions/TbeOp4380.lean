/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4380.Spaces

/-!
# `k`-bounded sober spaces are not reflective in `Top_k`

Problem TBE-OP-4380 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 7.21) asks whether the category of `k`-bounded sober spaces is reflective in the category
`Top_k` of `T₀` spaces and continuous maps preserving existing suprema of irreducible sets.
Lu, Wang, Wu and Zhao (*Nonexistence of k-bounded sobrification*, arXiv:2011.11606, preprint,
Proposition 3.8) answered no. This file formalizes their argument.

The space is Johnstone's dcpo with a top adjoined, `PPt`, with the Alexandroff topology. Suppose
`μ : PPt → R` were a reflection. Let `S` be the image under `μ` of Johnstone's dcpo `J`.

* `S` is preirreducible (`isPreirreducible_image`). Since `μ` preserves the supremum `(m, ∞)` of
  each column `(m, 0) < (m, 1) < ⋯` and `R` is `k`-bounded sober, an open set containing
  `μ (m, ∞)` contains some `μ (m, k)` (`exists_fin_mem`), and Johnstone's argument applies.
* If the closure of `S` has a supremum `s`, the reflection of the map `PPt → YPt` sending the top
  to `t1` would send `s` to a supremum of a set containing `(0, ∞)` and `(1, ∞)` lying below both
  `t1` and `t2`, which does not exist.
* Otherwise, as `μ top` is an upper bound of `S`, some upper bound `x₀` of `S` does not lie above
  `μ top`. Let `f̄` be the reflection of the map `PPt → YPt` sending the top to `t3`. Then
  `f̄ x₀` is not in `J`, and a second map `R → YPt` (`competitor`) agreeing with `f̄` where `f̄`
  takes values in `J`, sending the remaining points below `x₀` to a point `c ∈ {t1, t2}` other
  than `f̄ x₀` and all other points to `t3`, is continuous, extends the same map, and differs from
  `f̄` at `x₀`. Since every continuous map out of a `k`-bounded sober space preserves existing
  irreducible suprema (`preservesIrreducibleSup_of_continuous`), this contradicts uniqueness.

## Comparison with the source

The paper proves Proposition 3.8 by reference to its Theorem 3.3 (the same statement for
`Top_0`). The proof here follows that argument with these differences, all our own:

* The paper uses two target spaces, `X` (Johnstone's dcpo with two incomparable tops) in Case 1
  and `Y` (with `t1, t2 < t3`) in Case 2. Here `Y` serves both cases, since Johnstone's dcpo has no
  supremum in `Y` either.
* The paper's Subcases 1 and 2 of Case 2 use two different competing maps (`g ∘ f̄`, with `g`
  collapsing `t1, t2` to `t3`, and `f̂`). Here one map `competitor` handles both, by choosing
  `c ∈ {t1, t2}` different from `f̄ x₀`.
* The catalogue statement asks for uniqueness only among maps preserving irreducible suprema, and
  states that preservation for nonempty irreducible *closed* sets. The paper's appeal to its
  Propositions 2.4 and 2.6 is replaced by `preservesIrreducibleSup_of_continuous`. In a `T₀` space
  a set and its closure have the same upper bounds (`upperBound_closure_iff`), so the closed form
  is applied to the closure of `S`; this is the paper's Proposition 2.1 (4).
* The paper's claims that the Scott space `Y` is `k`-bounded sober ("easy to check") and that the
  maps `PPt → YPt` preserve irreducible suprema are proved in `TbeOp4380/Spaces`, with our own
  proofs.

The catalogue statement is reflectivity in `Top_k` written out objectwise: a `k`-bounded sober
`R` and a `Top_k` morphism `μ : X → R` through which every `Top_k` morphism into a `k`-bounded
sober space factors uniquely by a `Top_k` morphism. The paper's notion of preserving irreducible
suprema refers to all irreducible subsets and the catalogue's to irreducible closed sets; for
continuous maps the two agree, since a set and its closure have the same upper bounds and the image
of the closure lies in the closure of the image (`upperBound_closure_iff`,
`upperBound_image_closure`).

The arXiv version (v1) of the paper of Lu, Wang, Wu and Zhao, an unrefereed preprint, was read
directly, Sections 2 and 3 in full; no journal version of it was found. Question 7.21 of Xu and
Zhao (Topology Appl. 2021), who attribute the question to the paper of Lu, Wang, Wu and Zhao, was
also read directly.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4380

open SpmAndArxivSurveys JPt

/-- If a map `μ : PPt → R` into a `k`-bounded sober space preserves existing irreducible suprema,
then every open set containing `μ (m, ∞)` contains some `μ (m, k)`. -/
theorem exists_fin_mem {R : Type} [TopologicalSpace R] (hR : IsKBoundedSober R) {μ : PPt → R}
    (hμ : PreservesIrreducibleSup μ) {U : Set R} (hU : IsOpen U) {m : ℕ}
    (h : μ (PPt.j (inf m)) ∈ U) : ∃ k, μ (PPt.j (fin m k)) ∈ U := by
  obtain ⟨hub, hlub⟩ := PPt.isLUB_col m
  obtain ⟨hub', hlub'⟩ := hμ.2 _ _ (PPt.colSet_nonempty m) (PPt.isClosed_colSet m)
    (PPt.isPreirreducible_colSet m) hub hlub
  have hmem := mem_closure_of_isSup hR ((PPt.colSet_nonempty m).image μ)
    ((PPt.isPreirreducible_colSet m).image μ hμ.1.continuousOn) hub' hlub'
  obtain ⟨_, hU', _, ⟨k, rfl⟩, rfl⟩ := mem_closure_iff.mp hmem U hU h
  exact ⟨k, hU'⟩

/-- If a map `μ : PPt → R` into a `k`-bounded sober space preserves existing irreducible suprema,
then the image of Johnstone's dcpo is preirreducible. -/
theorem isPreirreducible_image {R : Type} [TopologicalSpace R] (hR : IsKBoundedSober R)
    {μ : PPt → R} (hμ : PreservesIrreducibleSup μ) : IsPreirreducible (μ '' range PPt.j) := by
  rintro u v hu hv ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, hxu⟩ ⟨_, ⟨_, ⟨y, rfl⟩, rfl⟩, hyv⟩
  have hup : ∀ {U : Set R}, IsOpen U → ∀ {a b : PPt}, a ≤ b → μ a ∈ U → μ b ∈ U :=
    fun hU _ _ hab ha => specLe_mem_of_isOpen hU (specLe_map hμ.1 (PPt.specLe_iff.2 hab)) ha
  obtain ⟨k, hk⟩ := exists_fin_mem hR hμ hu (hup hu (PPt.j_le_j.2 (le_inf_col x)) hxu)
  obtain ⟨k', hk'⟩ := exists_fin_mem hR hμ hv (hup hv (PPt.j_le_j.2 (le_inf_col y)) hyv)
  refine ⟨μ (PPt.j (inf (k + k'))), ⟨_, ⟨_, rfl⟩, rfl⟩, hup hu ?_ hk, hup hv ?_ hk'⟩ <;>
    simp only [PPt.j_le_j, fin_le_inf_iff] <;> omega

/-- Whether a point of `YPt` lies in Johnstone's dcpo. -/
def YPt.isJ : YPt → Bool
  | .j _ => true
  | _ => false

open Classical in
/-- The competing map of Case 2: equal to `fb` where `fb` takes values in Johnstone's dcpo, and
otherwise `c` below `x₀` and `t3` elsewhere. -/
noncomputable def competitor {R : Type} [TopologicalSpace R] (fb : R → YPt) (x₀ : R) (c : YPt) :
    R → YPt := fun x =>
  if (fb x).isJ then fb x else if SpecLe x x₀ then c else .t3

/-- The competing map is continuous whenever `fb` is and `c` is `t1` or `t2`. -/
theorem continuous_competitor {R : Type} [TopologicalSpace R] {fb : R → YPt} (hfb : Continuous fb)
    (x₀ : R) {c : YPt} (hc : c = .t1 ∨ c = .t2) : Continuous (competitor fb x₀ c) := by
  rw [continuous_iff_isClosed]
  intro B hB
  have hlow := IsScott.isLowerSet_of_isClosed hB
  by_cases h3 : YPt.t3 ∈ B
  · have : B = univ := eq_univ_of_forall fun y => hlow (YPt.le_t3 y) h3
    simp [this]
  have hJc : ∀ x : JPt, YPt.j x ≤ c := fun x => by rcases hc with rfl | rfl <;> simp
  have hc3 : c ≠ .t3 := by rcases hc with rfl | rfl <;> simp
  have heq : competitor fb x₀ c ⁻¹' B =
      fb ⁻¹' (B ∩ (Iic .t1 ∩ Iic .t2)) ∪ {x | c ∈ B ∧ SpecLe x x₀} := by
    ext x
    simp only [mem_preimage, competitor, mem_union, mem_inter_iff, mem_Iic, mem_ofPred_eq]
    rcases hfx : fb x with y | _ | _ | _
    · simp only [YPt.isJ, ite_true, YPt.j_le_t1, YPt.j_le_t2, and_true]
      exact ⟨Or.inl, fun h => h.elim id fun h' => hlow (hJc y) h'.1⟩
    all_goals
      by_cases hx : SpecLe x x₀ <;> simp [YPt.isJ, hx, h3]
  rw [heq]
  refine (hB.inter (isClosed_Iic.inter isClosed_Iic)).preimage hfb |>.union ?_
  by_cases hcB : c ∈ B
  · simp only [hcB, true_and]
    exact isClosed_closure
  · simp [hcB]

/-- **TBE-OP-4380** fails: the Alexandroff space of Johnstone's dcpo with a top adjoined has no
reflection into `k`-bounded sober spaces in `Top_k`. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoKBSobReflectiveInTopK := by
  intro H
  obtain ⟨R, tR, μ, hR, hμ, hU⟩ := H PPt
  have hSne : (μ '' range PPt.j).Nonempty := ⟨_, ⟨_, ⟨fin 0 0, rfl⟩, rfl⟩⟩
  have hSirr : IsPreirreducible (μ '' range PPt.j) := isPreirreducible_image hR hμ
  have hinfS : ∀ m, μ (PPt.j (inf m)) ∈ μ '' range PPt.j := fun m => ⟨_, ⟨inf m, rfl⟩, rfl⟩
  by_cases hsup : ∃ s : R, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x s) ∧
      ∀ y : R, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x y) → SpecLe s y
  · -- Case 1: the closure of the image of Johnstone's dcpo has a supremum `s`.
    obtain ⟨s, hsub, hslub⟩ := hsup
    obtain ⟨g, ⟨hg, hgμ⟩, -⟩ := hU YPt YPt.isKBoundedSober (PPt.toY .t1)
      (PPt.preservesIrreducibleSup_toY fun _ => YPt.j_le_t1)
    have hgJ : ∀ x : JPt, g (μ (PPt.j x)) = YPt.j x := fun x => congrFun hgμ (PPt.j x)
    obtain ⟨hgub, hglub⟩ := hg.2 (closure _) s hSne.closure isClosed_closure hSirr.closure hsub
      hslub
    have hbound : ∀ w : YPt, (∀ x : JPt, YPt.j x ≤ w) → g s ≤ w := fun w hw =>
      YPt.specLe_iff.1 <| hglub w <| upperBound_image_closure hg.1 <| by
        rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        rw [hgJ]
        exact YPt.specLe_iff.2 (hw x)
    have hbelow : ∀ m, YPt.j (inf m) ≤ g s := fun m =>
      YPt.specLe_iff.1 (hgub _ ⟨_, subset_closure (hinfS m), hgJ _⟩)
    have h0 := hbelow 0
    have h1 := hbelow 1
    have ht1 := hbound .t1 fun _ => YPt.j_le_t1
    have ht2 := hbound .t2 fun _ => YPt.j_le_t2
    generalize g s = t at h0 h1 ht1 ht2
    rcases t with (⟨a, b⟩ | a) | _ | _ | _ <;> simp at h0 h1 ht1 ht2
    omega
  · -- Case 2: it has no supremum; `μ top` is an upper bound, so some upper bound `x₀` is not
    -- above `μ top`.
    have ha : ∀ x ∈ closure (μ '' range PPt.j), SpecLe x (μ PPt.top) :=
      upperBound_closure_iff.2 <| by
        rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        exact specLe_map hμ.1 (PPt.specLe_iff.2 PPt.j_le_top)
    obtain ⟨x₀, hx₀, hax₀⟩ : ∃ x₀, (∀ x ∈ closure (μ '' range PPt.j), SpecLe x x₀) ∧
        ¬ SpecLe (μ PPt.top) x₀ := by
      by_contra hcon
      push Not at hcon
      exact hsup ⟨_, ha, hcon⟩
    obtain ⟨fb, ⟨hfb, hfbμ⟩, huniq⟩ := hU YPt YPt.isKBoundedSober (PPt.toY .t3)
      (PPt.preservesIrreducibleSup_toY fun _ => YPt.j_le_t3)
    have hfbJ : ∀ x : JPt, fb (μ (PPt.j x)) = YPt.j x := fun x => congrFun hfbμ (PPt.j x)
    have hfbtop : fb (μ PPt.top) = .t3 := congrFun hfbμ PPt.top
    -- `fb x₀` lies above `(0, ∞)` and `(1, ∞)`, so it is not in Johnstone's dcpo.
    have hx₀J : (fb x₀).isJ = false := by
      have hbelow : ∀ m, YPt.j (inf m) ≤ fb x₀ := fun m => by
        rw [← hfbJ]
        exact YPt.specLe_iff.1 (specLe_map hfb.1 (hx₀ _ (subset_closure (hinfS m))))
      have h0 := hbelow 0
      have h1 := hbelow 1
      generalize fb x₀ = t at h0 h1 ⊢
      rcases t with (⟨a, b⟩ | a) | _ | _ | _ <;> simp [YPt.isJ] at h0 h1 ⊢
      omega
    obtain ⟨c, hc, hcne⟩ : ∃ c : YPt, (c = .t1 ∨ c = .t2) ∧ c ≠ fb x₀ := by
      by_cases h : fb x₀ = .t1
      · exact ⟨.t2, Or.inr rfl, by simp [h]⟩
      · exact ⟨.t1, Or.inl rfl, Ne.symm h⟩
    have hext : competitor fb x₀ c ∘ μ = PPt.toY .t3 := by
      funext p
      rcases p with x | _
      · simp [competitor, hfbJ, YPt.isJ, PPt.toY]
      · simp [competitor, hfbtop, YPt.isJ, hax₀, PPt.toY]
    have heq := huniq _ ⟨preservesIrreducibleSup_of_continuous hR
      (continuous_competitor hfb.1 x₀ hc), hext⟩
    have hx := congrFun heq x₀
    simp only [competitor, hx₀J, Bool.false_eq_true, ite_false, specLe_refl, ite_true] at hx
    exact hcne hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4380
