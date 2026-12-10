/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Halves
public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete

/-!
# TBE-OP-3279: single-fixed-point involutions of subgroups of `ℝ` are conjugate to negation

Buzyakova and West (*Three questions on special homeomorphisms on subgroups of `ℝ` and `ℝ^∞`*,
arXiv:1703.01716, Question 1.3 and its re-formulation) ask whether every involution `f` of a
subgroup `G ⊆ ℝ` with a single fixed point is topologically conjugate to `x ↦ -x` on `G`
(catalogue statement `BuzyakovaWestSubgroupRealsInvolutionConjugateNegation`). The answer is yes,
for every subgroup.

After moving the fixed point to `0`, the sets `{x < f x}` and `{f x < x}` are open transversals of
`f` on `G \ {0}`, and it suffices to find a homeomorphism from one of them onto the positive part
of `G` that respects small neighbourhoods of `0`. For `G = ℝ` an involution with one fixed point is
decreasing; a non-dense subgroup is cyclic and discrete. For a dense proper subgroup, choosing cuts
in a coset `h + G` disjoint from `G`, traces on `G` of real open sets of equal Lebesgue measure are
homeomorphic (`TopologyByExample.OpenProblems.Solutions.TbeOp3279.Packing`); windows about `0` with
measures outside `G` (`Windows`) and an adjustment of the outer part (`Tail`) assemble the required
homeomorphism (`Layers`, `Double`, `Halves`).

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Filter Topology

noncomputable section

variable {G : AddSubgroup ℝ}

private theorem infinite_half [Nontrivial G] {f : G ≃ₜ G} {S : Set G} (hs : Half f S)
    (hi : ∀ x, f (f x) = x) : S.Infinite := by
  intro h
  apply (infinite_univ (α := G)) (((h.union (h.image f)).union (finite_singleton 0)).subset ?_)
  intro x _
  by_cases hx : x = 0
  · exact Or.inr hx
  by_cases hm : x ∈ S
  · exact Or.inl (Or.inl hm)
  · exact Or.inl (Or.inr ⟨f x, (hs.exchange x hx).mpr hm, hi x⟩)

private theorem discrete_near [DiscreteTopology G] {S T : Set G} (hs : 0 ∉ S) (e : S → T) :
    NearZero e := by
  obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.mp (isOpen_discrete ({0} : Set G)) 0 rfl
  refine fun _ _ ↦ ⟨δ, hδ, fun x hx ↦ ?_⟩
  have hx' : x.val ∈ Metric.ball (0 : G) δ := by
    change |x.val.val - 0| < δ
    simpa only [sub_zero] using hx
  have he : x.val = 0 := h hx'
  exact (hs (he ▸ x.property)).elim

private theorem cyclic_case [IsAddCyclic G] [Nontrivial G] (f : G ≃ₜ G)
    (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0) (hu : ∀ x, f x = x → x = 0) :
    ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
  have : DiscreteTopology G := AddSubgroup.isAddCyclic_iff_discreteTopology.mp inferInstance
  obtain ⟨_, hg⟩ := exists_zsmul_surjective G
  have : Countable G := hg.countable
  have hs := (order_halves f hi h0 hu).1
  have ht := positive_half G
  have := (infinite_half hs hi).to_subtype
  have := (infinite_half ht (fun x ↦ neg_neg x)).to_subtype
  obtain ⟨e⟩ : Nonempty (lower f ≃ positive G) := nonempty_equiv_of_countable
  exact conjugate_from_half hs ht hi (fun x ↦ neg_neg x) h0 neg_zero (Homeomorph.ofDiscrete e)
    (discrete_near hs.zero_notMem _) (discrete_near ht.zero_notMem _)

private theorem reals_case (f : (⊤ : AddSubgroup ℝ) ≃ₜ (⊤ : AddSubgroup ℝ))
    (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0) (hu : ∀ x, f x = x → x = 0) :
    ∃ t : (⊤ : AddSubgroup ℝ) ≃ₜ (⊤ : AddSubgroup ℝ), ∀ x, t (f x) = -(t x) := by
  let j : (⊤ : AddSubgroup ℝ) ≃ₜ ℝ := Homeomorph.Set.univ ℝ
  let k := j.symm.trans (f.trans j)
  have hk (x : ℝ) : k (k x) = x := by simp [k, hi]
  have hanti : StrictAnti k := by
    rcases k.continuous.strictMono_of_inj k.injective with hm | ha
    · have hid (x : ℝ) : k x = x := by
        rcases lt_trichotomy (k x) x with h | he | h
        · have hh := hm h
          rw [hk] at hh
          exact (h.asymm hh).elim
        · exact he
        · have hh := hm h
          rw [hk] at hh
          exact (h.asymm hh).elim
      let one : (⊤ : AddSubgroup ℝ) := ⟨1, trivial⟩
      have he : f one = one := Subtype.ext (hid 1)
      have hh : (1 : ℝ) = 0 := congrArg Subtype.val (hu one he)
      norm_num at hh
    · exact ha
  have hp := positive_half (⊤ : AddSubgroup ℝ)
  have hs : Half f (positive (⊤ : AddSubgroup ℝ)) := by
    refine ⟨hp.isOpen, hp.zero_notMem, fun x hx ↦ ?_⟩
    have hx' : x.val ≠ 0 := fun he ↦ hx (Subtype.ext he)
    have hk0 : k 0 = 0 := congrArg Subtype.val h0
    change 0 < k x.val ↔ ¬ 0 < x.val
    rcases lt_or_gt_of_ne hx' with h | h
    · have ha := hanti h
      rw [hk0] at ha
      exact iff_of_true ha (not_lt_of_ge h.le)
    · have ha := hanti h
      rw [hk0] at ha
      exact iff_of_false (not_lt_of_ge ha.le) (not_not_intro h)
  let e := Homeomorph.refl (positive (⊤ : AddSubgroup ℝ))
  have hnear : NearZero e := fun ε hε ↦ ⟨ε, hε, fun _ h ↦ h⟩
  exact conjugate_from_half hs hp hi (fun x ↦ neg_neg x) h0 neg_zero e hnear hnear

private theorem at_origin (f : G ≃ₜ G) (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0)
    (hu : ∀ x, f x = x → x = 0) : ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
  classical
  rcases subsingleton_or_nontrivial G with _ | _
  · exact ⟨Homeomorph.refl _, fun _ ↦ Subsingleton.elim _ _⟩
  by_cases h : G = ⊤
  · subst G
    exact reals_case f hi h0 hu
  rcases G.dense_or_isCyclic with hd | hcy
  · obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ G := by
      by_contra! hall
      exact h (top_unique fun x _ ↦ hall x)
    exact dense_proper_conjugacy hd ha f hi h0 hu
  · exact cyclic_case f hi h0 hu

/-- On every additive subgroup of the reals, each involution with exactly one fixed point
is topologically conjugate to negation. -/
theorem proved : QagtPartQ2.BuzyakovaWestSubgroupRealsInvolutionConjugateNegation := by
  intro S hS ha hn f hi hu
  let G : AddSubgroup ℝ :=
    { carrier := S, zero_mem' := hS, add_mem' := fun hx hy ↦ ha _ hx _ hy,
      neg_mem' := fun hx ↦ hn _ hx }
  change ∃! x : G, f x = x at hu
  obtain ⟨p, hp, huniq⟩ := hu
  let j : G ≃ₜ G := Homeomorph.addRight (-(p : G))
  let k : G ≃ₜ G := j.symm.trans (f.trans j)
  have hk (x : G) : k (k x) = x := by simp [k, hi]
  have hp0 : j p = 0 := add_neg_cancel (p : G)
  have hj : j.symm 0 = p := by rw [← hp0, j.symm_apply_apply]
  have hk0 : k 0 = 0 := by simp [k, hj, hp, hp0]
  have hku (x : G) (hx : k x = x) : x = 0 := by
    have he := congrArg j.symm hx
    change j.symm (j (f (j.symm x))) = j.symm x at he
    rw [j.symm_apply_apply] at he
    rw [← j.apply_symm_apply x, huniq _ he, hp0]
  obtain ⟨t, ht⟩ := at_origin k hk hk0 hku
  refine ⟨j.trans t, fun x ↦ ?_⟩
  have he := ht (j x)
  simpa [k] using congrArg Subtype.val he

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

