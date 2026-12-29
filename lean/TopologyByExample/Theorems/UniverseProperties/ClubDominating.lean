/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenColouring.ContinuumTowers
import all TopologyByExample.Theorems.OpenColouring.ContinuumTowers
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Families of functions on the countable ordinals which dominate on clubs

A family of functions from `ω₁` to itself is club dominating if every such function is bounded on a
club by a member of the family. If there is an increasing `ω₁`-tower all of whose posets of Nyikos,
Soukup and Veličković are `σ`-centred, then there is a club dominating family of size at most `𝔠`.
Under the continuum hypothesis there is no such family.

For the first statement, a countable family `Z` of sets of integers and an index `x` determine an
index `b > x` such that no member of `Z` contains `A b \ A x` and is disjoint from
`A (b + 1) \ A b`. If the poset of the club `C` is `σ`-centred, then some countable `Z` separates
the two sets of each condition, so `b + 1` is not below the next member of `C` after `x`.

Below the least size of a club dominating family one can fit prescribed intervals into two
disjoint open sets of countable ordinals. Use a function exceeding each prescribed endpoint on
a stationary set, then another function doing the same after this change of starting point.
Take the starting ordinals from a common club of closure points.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

namespace NSVTowers

open OrdinalCombinatorics

/-- Every function from `ω₁` to `ω₁` is bounded by a member of the family on a club. -/
@[expose] def IsClubDominating (F : Set (OmegaOne → OmegaOne)) : Prop :=
  ∀ g : OmegaOne → OmegaOne, ∃ f ∈ F, ∃ C, IsClub C ∧ ∀ x ∈ C, g x ≤ f x

/-- There is a club dominating family of at most `𝔠` functions from `ω₁` to `ω₁`. -/
@[expose] def ClubDominatingContinuum : Prop :=
  ∃ F : Set (OmegaOne → OmegaOne), #F ≤ 𝔠 ∧ IsClubDominating F

/-- No family of at most `ℵ₁` functions is club dominating. -/
theorem not_isClubDominating_of_le_aleph_one {F : Set (OmegaOne → OmegaOne)} (hF : #F ≤ ℵ₁) :
    ¬IsClubDominating F := by
  intro hdom
  obtain ⟨f₀, hf₀, -⟩ := hdom id
  have : Nonempty F := ⟨⟨f₀, hf₀⟩⟩
  obtain ⟨e⟩ : Nonempty (F ↪ OmegaOne) := by
    rw [← Cardinal.le_def, OrdinalCardinalities.omegaOne]
    exact hF
  let l : OmegaOne → F := Function.invFun e
  have hl : Function.Surjective l := Function.invFun_surjective e.injective
  choose g hg using fun x ↦ exists_strict_bound
    ((OmegaOne.countable_Iic x).image fun v ↦ (l v).val x)
  obtain ⟨f, hf, C, hC, h⟩ := hdom g
  obtain ⟨v, hv⟩ := hl ⟨f, hf⟩
  obtain ⟨x, hx, hvx⟩ := hC.isCofinal v
  have : (l v).val x < g x := hg x _ ⟨v, hvx, rfl⟩
  rw [hv] at this
  exact (h x hx).not_gt this

/-- Under the continuum hypothesis no family of at most `𝔠` functions is club dominating. -/
theorem not_clubDominatingContinuum_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ClubDominatingContinuum := by
  rintro ⟨F, hF, hdom⟩
  exact not_isClubDominating_of_le_aleph_one (hF.trans_eq hCH) hdom

private theorem exists_exceeding_on_clubs {ι : Type} {f : ι → OmegaOne → OmegaOne}
    (hf : ¬IsClubDominating (range f)) :
    ∃ g : OmegaOne → OmegaOne, ∀ i C, IsClub C → ∃ x ∈ C, f i x < g x := by
  by_contra! h
  refine hf fun g ↦ ?_
  obtain ⟨i, C, hC, hle⟩ := h g
  exact ⟨f i, mem_range_self i, C, hC, hle⟩

/-- Below the least size of a club dominating family, one can choose two intervals with
prescribed right endpoints for each index, keeping the first family disjoint from the second. -/
theorem disjoint_intervals_of_not_clubDominating {ι : Type}
    (h : ∀ f : ι → OmegaOne → OmegaOne, ¬IsClubDominating (range f))
    (f : ι → OmegaOne → OmegaOne) :
    ∃ s t : ι → OmegaOne, ∀ i j, Disjoint (Ioc (s i) (f i (s i))) (Ioc (t j) (f j (t j))) := by
  obtain ⟨g₀, hg⟩ := exists_exceeding_on_clubs (h f)
  let g (x : OmegaOne) := max (g₀ x) x
  obtain ⟨u, hu⟩ := exists_exceeding_on_clubs (h fun i x ↦ f i (g x))
  have hC := (isClub_closed_under g).inter cof_omegaOne_ne (isClub_closed_under u)
  choose s hs hsg using fun i ↦ hg i _ hC
  choose v hv hvu using fun i ↦ hu i _ hC
  refine ⟨s, fun j ↦ g (v j), fun i j ↦ disjoint_left.mpr fun x hi hj ↦ ?_⟩
  rcases lt_trichotomy (s i) (v j) with hlt | he | hlt
  · exact hj.1.not_ge (hi.2.trans ((hsg i).le.trans ((le_max_left _ _).trans
      (((hv j).1 _ hlt).le.trans (le_max_right ..)))))
  · exact hj.1.not_ge (hi.2.trans ((hsg i).le.trans
      ((le_max_left _ _).trans_eq (congrArg g he))))
  · exact hi.1.not_ge (hj.2.trans ((hvu j).le.trans ((hs i).2 _ hlt).le))

/-- An increasing `ω₁`-tower whose posets of Nyikos, Soukup and Veličković are all `σ`-centred gives
a club dominating family of at most `𝔠` functions. -/
theorem clubDominatingContinuum_of_existsSigmaCentredNSVTower (h : ExistsSigmaCentredNSVTower) :
    ClubDominatingContinuum := by
  classical
  obtain ⟨A, hA, hSC⟩ := h
  choose b hxb hb using exists_not_separating hA
  refine ⟨range fun Z x ↦ Order.succ (b Z x), mk_range_le.trans (by simp), fun g ↦ ?_⟩
  let C : Set OmegaOne := {d | ∀ x < d, g x < d}
  have hC : IsClub C := isClub_closed_under g
  obtain ⟨𝒞, h𝒞, h𝒞c, h𝒞u⟩ := hSC C hC
  have h𝒞ne : 𝒞.Nonempty := by
    obtain ⟨c, hc, -⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ (Classical.arbitrary (nsvPoset A C)))
    exact ⟨c, hc⟩
  obtain ⟨Q, rfl⟩ := h𝒞.exists_eq_range h𝒞ne
  let Z (n : ℕ) : Set ℕ := ⋃ p ∈ Q n, nsvUnion A p.val.1
  refine ⟨_, ⟨Z, rfl⟩, C, hC, fun c _ ↦ ?_⟩
  by_contra! hlt
  -- No point of `C` lies between `c` and the successor of the index.
  have hgap (d : OmegaOne) (hd : d ∈ C) (hcd : c < d) : Order.succ (b Z c) < d :=
    hlt.trans (hd c hcd)
  let t₀ : nsvTriples C := ⟨(c, b Z c, 0), hxb Z c, fun d hd h ↦
    ((Order.le_succ _).trans_lt (hgap d hd h.1)).not_ge h.2⟩
  let t₁ : nsvTriples C := ⟨(b Z c, Order.succ (b Z c), 0), Order.lt_succ _, fun d hd h ↦
    (hgap d hd ((hxb Z c).trans h.1)).not_ge h.2⟩
  have h₀ : nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2 = A (b Z c) \ A c := by
    simp [nsvBasicSet, t₀]
  have h₁ : nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2 = A (Order.succ (b Z c)) \ A (b Z c) := by
    simp [nsvBasicSet, t₁]
  let p : nsvPoset A C := ⟨({t₀}, {t₁}), fun s hs t ht ↦ by
    rw [Finset.mem_singleton.mp hs, Finset.mem_singleton.mp ht, h₀, h₁]
    exact disjoint_left.mpr fun k hk hk' ↦ hk'.2 hk.1⟩
  obtain ⟨_, ⟨n, rfl⟩, hpn⟩ := mem_sUnion.mp (h𝒞u ▸ mem_univ p)
  refine hb Z c n ?_ ?_
  · rw [← h₀]
    exact (subset_biUnion_of_mem (u := fun t : nsvTriples C ↦
      nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) (Finset.mem_singleton_self t₀)).trans
      (subset_biUnion_of_mem (u := fun p : nsvPoset A C ↦ nsvUnion A p.val.1) hpn)
  · rw [← h₁]
    simp only [Z, disjoint_iUnion_right]
    intro q hq
    obtain ⟨r, hr⟩ := h𝒞c _ (mem_range_self n) {p, q} (by simp [insert_subset_iff, hpn, hq])
    have hd := disjoint_nsvUnion_iff.mpr r.property
    refine (hd.mono (nsvUnion_mono (hr q (by simp)).1)
      ((subset_biUnion_of_mem (u := fun t : nsvTriples C ↦
        nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2) (Finset.mem_singleton_self t₁)).trans
        (nsvUnion_mono (hr p (by simp)).2))).symm

end NSVTowers

end TopologyByExample
