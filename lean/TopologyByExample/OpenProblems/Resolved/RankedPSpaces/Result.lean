/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Atoms
public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Density

/-!
# A non-pseudo-ℵ₁-compact product of two pseudo-ℵ₁-compact P-spaces

For Arhangel'skii and Tkachenko's Problem 8.6.1 (TBE-OP-2384), assume
`2 ^ ℵ₁ = ℵ₂`. On either side an uncountable discrete family of nonempty
open sets would yield uncountably many distinct singleton points. A node on
that side is contained in the selected set, contradicting discreteness. In
the product the diagonal family of isolated pairs is itself discrete. The
two sides use common tests and have only singleton points in common.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

open ArhangelskiiTkachenkoGroups2

variable {F : Node → Set Node} (hF : ∀ p, Splits p (F p))

include hF in
theorem pseudo {k : ℕ} (hk : k < 2) : IsPseudoAlephOneCompact (Point F k) := by
  classical
  intro ι U hu hd
  choose f hf using fun i ↦ has_atom hF (hu i).1 (hu i).2
  have inj : Injective f := by
    intro i j he
    obtain ⟨V, -, hv, hv'⟩ := hd (atom F k (f i))
    exact hv' i j ⟨_, hv, hf i⟩ ⟨_, hv, he.symm ▸ hf j⟩
  by_contra hn
  have hc : ¬ (range f).Countable := by
    intro h
    have hh := le_aleph0_iff_set_countable.mpr h
    rw [mk_range_eq _ inj] at hh
    exact hn (mk_le_aleph0_iff.mp hh)
  obtain ⟨p, hp, hp'⟩ := dense_side hF hk hc
  let x : Point F k := ⟨range p, Or.inr ⟨p, hp, rfl⟩⟩
  obtain ⟨V, hv, hx, hv'⟩ := hd x
  obtain ⟨a, -, ha⟩ := near_node hF hp x rfl hv hx countable_empty
  obtain ⟨b, hb, hb'⟩ := near_node hF hp x rfl hv hx (countable_singleton (p a))
  obtain ⟨i, hi⟩ := hp' (mem_range_self a)
  obtain ⟨j, hj⟩ := hp' (mem_range_self b)
  have hij := hv' i j ⟨_, ha, hi ▸ hf i⟩ ⟨_, hb', hj ▸ hf j⟩
  exact hb (hj.symm.trans ((congrArg f hij.symm).trans hi))

/-- The pair of isolated points with index `i`. -/
def pair (F : Node → Set Node) (i : I) := (atom F 0 i, atom F 1 i)

theorem pair_open (F : Node → Set Node) (i : I) :
    IsOpen ({pair F i} : Set _) := by
  simpa only [pair, singleton_prod_singleton] using (atom_open F 0 i).prod (atom_open F 1 i)

include hF in
theorem pair_discrete : IsDiscreteFamily (fun i ↦ ({pair F i} : Set _)) := by
  rintro ⟨x, y⟩
  by_cases he : x.area = y.area
  · have hx : ∃ i, x.area = {i} := by
      rcases x.good with hx | ⟨p, ⟨m, hp, hm⟩, hp'⟩
      · exact hx
      rcases y.good with ⟨i, hi⟩ | ⟨q, ⟨n, hq, hn⟩, hq'⟩
      · exact ⟨i, he.trans hi⟩
      have := eq_level hF hp hq (hp'.symm.trans (he.trans hq'))
      omega
    obtain ⟨i, hi⟩ := hx
    have he' : (x, y) = pair F i :=
      Prod.ext (Point.ext hi) (Point.ext (he.symm.trans hi))
    refine ⟨{pair F i}, pair_open F i, he', ?_⟩
    rintro j k ⟨z, hz, hz'⟩ ⟨w, hw, hw'⟩
    have h : pair F j = pair F k :=
      (mem_singleton_iff.mp hz').symm.trans ((mem_singleton_iff.mp hz).trans
        ((mem_singleton_iff.mp hw).symm.trans (mem_singleton_iff.mp hw')))
    exact singleton_injective (congrArg (fun z ↦ z.1.area) h)
  obtain ⟨t, ht⟩ := separate he
  refine ⟨box x {t} ×ˢ box y {t},
    (box_open x (countable_singleton t)).prod (box_open y (countable_singleton t)),
    ⟨self_box _ _, self_box _ _⟩, ?_⟩
  rintro i j ⟨z, hz, hz'⟩ -
  have h : z = pair F i := hz'
  subst z
  exact (ht ((hz.1 t rfl).symm.trans (hz.2 t rfl))).elim

include hF in
theorem product : ¬ IsPseudoAlephOneCompact (Point F 0 × Point F 1) := by
  intro h
  have hI := h I _ (fun i ↦ ⟨pair_open F i, singleton_nonempty _⟩) (pair_discrete hF)
  exact uncountable root (countable_range root)

theorem example_of_succ (h : (2 : Cardinal.{0}) ^ ℵ₁ = Order.succ ℵ₁) :
    TwoRegularPseudoAlephOneCompactPSpacesNonPseudoProductZFC := by
  choose F hf using split h
  exact ⟨Point F 0, Point F 1, inferInstance, inferInstance, inferInstance, inferInstance,
    isP _ _, pseudo hf (by decide), inferInstance, inferInstance, isP _ _, pseudo hf (by decide),
    product hf⟩

/-- The affirmative side of TBE-OP-2384 under GCH. -/
theorem op2384 (h : Cardinals.GCH.{0}) :
    TwoRegularPseudoAlephOneCompactPSpacesNonPseudoProductZFC :=
  example_of_succ (h _ aleph0_lt_aleph_one.le)

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
