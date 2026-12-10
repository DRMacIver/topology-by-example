/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PermTopology.Pointwise
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.Perm.Cycle.Concrete

/-!
# Closed normal subgroups of an infinite symmetric group

For an infinite type `X`, every normal subgroup `N ≠ ⊥` of `Equiv.Perm X` contains a three-cycle,
and then it meets every basic open set `{n | ∀ x ∈ F, n x = p x}` of the topology of pointwise
convergence. Hence the only closed normal subgroups of `Equiv.Perm X` are `⊥` and `⊤`. These are
standard facts about symmetric groups; the proofs here are our own.

We also record the neighbourhoods and closures in the pointwise topology in terms of finite
sets.

## Main results

* `TbeOp2435.mem_nhds_pointwise_iff`: `U` is a neighbourhood of `g` iff it contains
  `{q | ∀ x ∈ F, q x = g x}` for a finite set `F`.
* `TbeOp2435.mem_closure_pointwise_iff`: `q` lies in the closure of `A` iff `A` meets each
  `{a | ∀ x ∈ F, a x = q x}`.
* `TbeOp2435.exists_swap_mul_swap_mem`: a nontrivial normal subgroup contains a three-cycle.
* `TbeOp2435.normal_eq_bot_or_eq_top`: a closed normal subgroup is `⊥` or `⊤`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace Topology

open Equiv Equiv.Perm

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

variable {X : Type*}

/-- The basic set of permutations agreeing with `g` on the finite set `F`. -/
def agreeSet (g : Perm X) (F : Finset X) : Set (Perm X) := {q | ∀ x ∈ F, q x = g x}

theorem mem_agreeSet {g q : Perm X} {F : Finset X} : q ∈ agreeSet g F ↔ ∀ x ∈ F, q x = g x :=
  Iff.rfl

theorem self_mem_agreeSet (g : Perm X) (F : Finset X) : g ∈ agreeSet g F := fun _ _ => rfl

theorem isOpen_agreeSet (g : Perm X) (F : Finset X) :
    IsOpen[pointwiseTopology X] (agreeSet g F) := by
  let := pointwiseTopology X
  have : agreeSet g F = ⋂ x ∈ F, {q : Perm X | q x = g x} := by
    ext q
    simp [mem_agreeSet]
  rw [this]
  exact F.finite_toSet.isOpen_biInter fun x _ => isOpen_pointwiseTopology_setOf_apply_eq x (g x)

/-- Neighbourhoods in the pointwise topology. -/
theorem mem_nhds_pointwise_iff {g : Perm X} {U : Set (Perm X)} :
    U ∈ @nhds _ (pointwiseTopology X) g ↔ ∃ F : Finset X, agreeSet g F ⊆ U := by
  let := pointwiseTopology X
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hgV⟩ := mem_nhds_iff.1 hU
    suffices h : ∀ V : Set (Perm X), GenerateOpen {U | ∃ x y : X, U = {g | g x = y}} V →
        ∀ g ∈ V, ∃ F : Finset X, agreeSet g F ⊆ V by
      obtain ⟨F, hF⟩ := h V hV g hgV
      exact ⟨F, hF.trans hVU⟩
    intro V hV
    induction hV with
    | basic s hs =>
      obtain ⟨x, y, rfl⟩ := hs
      intro g hg
      refine ⟨{x}, fun q hq => ?_⟩
      have := hq x (Finset.mem_singleton_self x)
      simp only [mem_ofPred_eq] at hg ⊢
      rw [this, hg]
    | univ => exact fun g _ => ⟨∅, subset_univ _⟩
    | inter s t _ _ ihs iht =>
      intro g hg
      obtain ⟨F₁, h₁⟩ := ihs g hg.1
      obtain ⟨F₂, h₂⟩ := iht g hg.2
      classical
      refine ⟨F₁ ∪ F₂, fun q hq => ⟨h₁ fun x hx => hq x (Finset.mem_union_left _ hx),
        h₂ fun x hx => hq x (Finset.mem_union_right _ hx)⟩⟩
    | sUnion S _ ih =>
      intro g hg
      obtain ⟨s, hs, hgs⟩ := hg
      obtain ⟨F, hF⟩ := ih s hs g hgs
      exact ⟨F, hF.trans (subset_sUnion_of_mem hs)⟩
  · rintro ⟨F, hF⟩
    exact Filter.mem_of_superset ((isOpen_agreeSet g F).mem_nhds (self_mem_agreeSet g F)) hF

/-- Closures in the pointwise topology. -/
theorem mem_closure_pointwise_iff {q : Perm X} {A : Set (Perm X)} :
    q ∈ @closure _ (pointwiseTopology X) A ↔ ∀ F : Finset X, ∃ a ∈ A, ∀ x ∈ F, a x = q x := by
  let := pointwiseTopology X
  rw [mem_closure_iff_nhds]
  constructor
  · intro h F
    obtain ⟨a, haF, haA⟩ := h _ (mem_nhds_pointwise_iff.2 ⟨F, subset_rfl⟩)
    exact ⟨a, haA, haF⟩
  · intro h U hU
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hU
    obtain ⟨a, haA, ha⟩ := h F
    exact ⟨a, hF ha, haA⟩

section Normal

section Decidable

variable [DecidableEq X]

/-- The permutation identity behind the three-cycle extraction. -/
theorem swap_mul_swap_mul_conj {a b c d e : X} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hae : a ≠ e) (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e)
    (hde : d ≠ e) :
    swap b d * swap a c * (swap c e * (swap b d * swap a c) * swap c e) = swap a c * swap a e := by
  have := hab.symm; have := hac.symm; have := had.symm; have := hae.symm; have := hbc.symm
  have := hbd.symm; have := hbe.symm; have := hcd.symm; have := hce.symm; have := hde.symm
  ext x
  simp only [Perm.coe_mul, Function.comp_apply]
  by_cases h1 : x = a
  · subst h1; simp [swap_apply_def, *]
  by_cases h2 : x = b
  · subst h2; simp [swap_apply_def, *]
  by_cases h3 : x = c
  · subst h3; simp [swap_apply_def, *]
  by_cases h4 : x = d
  · subst h4; simp [swap_apply_def, *]
  by_cases h5 : x = e
  · subst h5; simp [swap_apply_def, *]
  simp [swap_apply_of_ne_of_ne, *]

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, contains a three-cycle
`swap a b * swap a c`. -/
theorem exists_swap_mul_swap_mem {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) :
    ∃ a b c : X, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ swap a b * swap a c ∈ N := by
  obtain ⟨⟨h, hhN⟩, hh1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hne
  have hh1' : h ≠ 1 := fun h' => hh1 (Subtype.ext h')
  obtain ⟨a, ha⟩ : ∃ a, h a ≠ a := by
    by_contra! H
    exact hh1' (Equiv.ext H)
  obtain ⟨c, hc⟩ := Infinite.exists_notMem_finset ({a, h a, h⁻¹ a} : Finset X)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
  obtain ⟨hca, hcb, hcb'⟩ := hc
  have hk : swap (h a) (h c) * swap a c ∈ N := by
    rw [swap_apply_apply]
    have := hN.conj_mem _ (N.inv_mem hhN) (swap a c)
    rw [swap_inv] at this
    have := N.mul_mem hhN this
    simpa [mul_assoc] using this
  have hca' : h c ≠ a := fun e => hcb' (by rw [← e]; simp)
  have hcb'' : h c ≠ h a := fun e => hca (h.injective e)
  by_cases hfix : h c = c
  · rw [hfix] at hk
    refine ⟨c, h a, a, hcb, hca, ha, ?_⟩
    rwa [swap_comm c, swap_comm c]
  · obtain ⟨e, he⟩ := Infinite.exists_notMem_finset ({a, h a, c, h c} : Finset X)
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at he
    obtain ⟨hea, heb, hec, hed⟩ := he
    have hk' := hN.conj_mem _ hk (swap c e)
    rw [swap_inv] at hk'
    have := N.mul_mem hk hk'
    rw [swap_mul_swap_mul_conj (Ne.symm ha) (Ne.symm hca) (Ne.symm hca') (Ne.symm hea)
      (fun e => hcb e.symm) hcb''.symm (Ne.symm heb) (Ne.symm hfix) (Ne.symm hec)
      (Ne.symm hed)] at this
    exact ⟨a, c, e, Ne.symm hca, Ne.symm hea, Ne.symm hec, this⟩

end Decidable

variable [Infinite X]

/-- A normal subgroup `N ≠ ⊥` of `Equiv.Perm X`, for an infinite `X`, meets every basic open set
of the pointwise topology. -/
theorem exists_mem_agreeSet {N : Subgroup (Perm X)} [hN : N.Normal] (hne : N ≠ ⊥) (p : Perm X)
    (F : Finset X) : ∃ n ∈ N, n ∈ agreeSet p F := by
  classical
  obtain ⟨a, b, c, hab, hac, hbc, habc⟩ := exists_swap_mul_swap_mem hne
  obtain ⟨e₁, he₁⟩ := Infinite.exists_notMem_finset (F ∪ F.image p)
  obtain ⟨e₂, he₂⟩ := Infinite.exists_notMem_finset (F ∪ F.image p ∪ {e₁})
  let S : Finset X := F ∪ F.image p ∪ {a, b, c, e₁, e₂}
  have hSF : ∀ x ∈ F, x ∈ S := fun x hx => by simp [S, hx]
  have hSp : ∀ x ∈ F, p x ∈ S := fun x hx => by simp [S, Finset.mem_image_of_mem p hx]
  have hS : ∀ x ∈ ({a, b, c, e₁, e₂} : Finset X), x ∈ S := fun x hx =>
    Finset.mem_union_right _ hx
  let H : Subgroup (Perm S) := N.comap (ofSubtype : Perm S →* Perm X)
  have hHn : H.Normal := hN.comap _
  let a' : S := ⟨a, hS a (by simp)⟩
  let b' : S := ⟨b, hS b (by simp)⟩
  let c' : S := ⟨c, hS c (by simp)⟩
  have h3 : (swap a' b' * swap a' c').IsThreeCycle :=
    isThreeCycle_swap_mul_swap_same (fun e => hab (congrArg Subtype.val e))
      (fun e => hac (congrArg Subtype.val e)) (fun e => hbc (congrArg Subtype.val e))
  have h3H : swap a' b' * swap a' c' ∈ H := by
    change ofSubtype (swap a' b' * swap a' c') ∈ N
    rwa [map_mul, ofSubtype_swap_eq, ofSubtype_swap_eq]
  have hAlt : alternatingGroup S ≤ H := by
    rw [← closure_three_cycles_eq_alternating, Subgroup.closure_le]
    intro σ hσ
    obtain ⟨g, rfl⟩ := isConj_iff.1
      (isConj_iff_cycleType_eq.2 (h3.cycleType.trans (hσ : σ.IsThreeCycle).cycleType.symm))
    exact hHn.conj_mem _ h3H g
  -- the restriction of `p` to `F`, as a bijection onto `p '' F` inside `S`
  let e : {s : S // (s : X) ∈ F} ≃ {s : S // (s : X) ∈ F.image p} :=
    Equiv.ofBijective
      (fun s => ⟨⟨p s.val, hSp _ s.property⟩, Finset.mem_image_of_mem p s.property⟩) (by
      constructor
      · intro s t hst
        exact Subtype.ext (Subtype.ext (p.injective (congrArg (fun u => (u.val : X)) hst)))
      · rintro ⟨⟨y, hyS⟩, hy⟩
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨⟨⟨x, hSF x hx⟩, hx⟩, rfl⟩)
  let ψ₀ : Perm S := e.extendSubtype
  have hψ₀ : ∀ s : S, (s : X) ∈ F → ((ψ₀ s : S) : X) = p s := fun s hs => by
    simp only [ψ₀, extendSubtype_apply_of_mem e s hs]
    rfl
  let e₁' : S := ⟨e₁, hS e₁ (by simp)⟩
  let e₂' : S := ⟨e₂, hS e₂ (by simp)⟩
  have he₁₂ : e₁' ≠ e₂' := fun h => he₂ (by simp [show e₂ = e₁ from (congrArg Subtype.val h).symm])
  have hfix : ∀ s : S, (s : X) ∈ F → swap e₁' e₂' (ψ₀ s) = ψ₀ s := by
    intro s hs
    refine swap_apply_of_ne_of_ne ?_ ?_
    · intro h
      apply he₁
      rw [show e₁ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem p hs)
    · intro h
      apply he₂
      rw [show e₂ = ((ψ₀ s : S) : X) from congrArg Subtype.val h.symm, hψ₀ s hs]
      exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_image_of_mem p hs))
  obtain ⟨ψ, hψA, hψ⟩ : ∃ ψ : Perm S, ψ ∈ alternatingGroup S ∧
      ∀ s : S, (s : X) ∈ F → ((ψ s : S) : X) = p s := by
    rcases Int.units_eq_one_or (sign ψ₀) with h | h
    · exact ⟨ψ₀, mem_alternatingGroup.2 h, hψ₀⟩
    · refine ⟨swap e₁' e₂' * ψ₀, mem_alternatingGroup.2 ?_, fun s hs => ?_⟩
      · rw [sign_mul, sign_swap he₁₂, h]
        rfl
      · rw [Perm.coe_mul, Function.comp_apply, hfix s hs, hψ₀ s hs]
  refine ⟨ofSubtype ψ, hAlt hψA, fun x hx => ?_⟩
  rw [ofSubtype_apply_of_mem ψ (hSF x hx)]
  exact hψ ⟨x, hSF x hx⟩ hx

/-- For an infinite `X`, a closed normal subgroup of `Equiv.Perm X` (pointwise topology) is
`⊥` or `⊤`. -/
theorem normal_eq_bot_or_eq_top {N : Subgroup (Perm X)} [N.Normal]
    (hN : IsClosed[pointwiseTopology X] (N : Set (Perm X))) : N = ⊥ ∨ N = ⊤ := by
  let := pointwiseTopology X
  by_cases hne : N = ⊥
  · exact Or.inl hne
  refine Or.inr (eq_top_iff.2 fun p _ => ?_)
  rw [← SetLike.mem_coe, ← hN.closure_eq, mem_closure_pointwise_iff]
  intro F
  exact exists_mem_agreeSet hne p F

end Normal

end TopologyByExample.OpenProblems.Solutions.TbeOp2435
