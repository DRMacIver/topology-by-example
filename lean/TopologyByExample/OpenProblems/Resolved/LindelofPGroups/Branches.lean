/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinTreePFA
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Bounding the number of branches under the Proper Forcing Axiom

Apply Baumgartner's covering theorem to a tree of height `ω₁` and size `ℵ₁`.
Each branch meets at most countably many nodes in the listed antichains. After the
last such levels it must agree with a single listed tail. Distinct tails have
distinct starting nodes. See J. E. Baumgartner, Applications of the proper forcing
axiom, Handbook of Set-Theoretic Topology (1984), Section 7.

This file adapts the tree covering arguments written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open SetTheory ThinTrees

variable {I T : Type} [LinearOrder I] [PartialOrder T] {ht : T → I}

/-- Beyond the countably many antichain colours, the branch must follow a listed tail. -/
private theorem follows (hT : IsThinTree ht) (C : Covering I ht id)
    {b : I → T} (hb : IsBranch ht b) : ∃ r ∈ C.tails, b = r.1 := by
  classical
  have hb' : StrictMono b := fun i j h ↦ (hb.mono h.le).lt_of_ne fun he ↦
    h.ne ((hb.ht_eq i).symm.trans ((congrArg ht he).trans (hb.ht_eq j)))
  have hc (n) : {i | b i ∈ C.colour n}.Countable := by
    apply Set.Subsingleton.countable
    intro i hi j hj
    exact le_antisymm (le_of_not_gt fun h ↦ C.not_lt n _ hj _ hi (hb' h))
      (le_of_not_gt fun h ↦ C.not_lt n _ hi _ hj (hb' h))
  obtain ⟨i, hi⟩ := hT.bounded _ (countable_iUnion hc)
  have tail (u) (hu : u ∈ C.levels) (hiu : i ≤ u.2) :
      ∃ r ∈ C.tails, r.2 < i ∧ r.1 u.2 = b u.2 := by
    rcases C.cover u hu _ (hb.ht_eq _) with ⟨n, hn⟩ | ⟨r, hr, hru, he⟩
    · exact (hiu.not_gt (hi _ (mem_iUnion.mpr ⟨n, hn⟩))).elim
    refine ⟨r, hr, ?_, he⟩
    have hrb := C.branch r hr
    have ht : r.1 r.2 = b r.2 := hT.eq_of_ht_eq (hrb.mono hru.le)
      (he.symm ▸ hb.mono hru.le) ((hrb.ht_eq _).trans (hb.ht_eq _).symm)
    obtain ⟨v, hv, hv'⟩ := C.mem r hr
    rcases C.cover v hv (r.1 r.2) ((hrb.ht_eq _).trans hv'.symm) with
      ⟨n, hn⟩ | ⟨s, hs, hs', hs''⟩
    · exact hi _ (mem_iUnion.mpr ⟨n, show b r.2 ∈ C.colour n from ht ▸ hn⟩)
    rw [hv'] at hs' hs''
    have hne := C.split r hr s hs fun h ↦ hs'.ne (congrArg Prod.snd h.symm)
    rw [max_eq_left hs'.le] at hne
    exact (hne hs''.symm).elim
  obtain ⟨u, hu, -, hiu⟩ := C.exists_level i
  obtain ⟨r, hr, hri, he⟩ := tail u hu hiu
  refine ⟨r, hr, funext fun j ↦ ?_⟩
  obtain ⟨v, hv, -, hv'⟩ := C.exists_level (max i j)
  have hiv : i ≤ v.2 := (le_max_left _ _).trans hv'
  have hjv : j ≤ v.2 := (le_max_right _ _).trans hv'
  obtain ⟨s, hs, hsi, he'⟩ := tail v hv hiv
  have same : r = s := by
    by_contra hne
    have hd := max_le hri.le hsi.le
    have hr' := C.branch r hr
    have hs' := C.branch s hs
    have eq : r.1 _ = b (max r.2 s.2) :=
      hT.eq_of_ht_eq (hr'.mono (hd.trans hiu))
        (he.symm ▸ hb.mono (hd.trans hiu)) ((hr'.ht_eq _).trans (hb.ht_eq _).symm)
    have eq' : s.1 _ = b (max r.2 s.2) :=
      hT.eq_of_ht_eq (hs'.mono (hd.trans hiv))
        (he'.symm ▸ hb.mono (hd.trans hiv)) ((hs'.ht_eq _).trans (hb.ht_eq _).symm)
    exact C.split r hr s hs hne (eq.trans eq'.symm)
  subst s
  exact hT.eq_of_ht_eq (hb.mono hjv) (he' ▸ (C.branch r hr).mono hjv)
    ((hb.ht_eq _).trans ((C.branch r hr).ht_eq _).symm)

/-- Under PFA a tree of size at most `ℵ₁` indexed by `ω₁` has at most `ℵ₁` cofinal
branches. More generally the same bound holds for a linearly ordered index with the
same size and cofinality. -/
theorem branch_bound (h : PFA) (hT : IsThinTree ht) (hI : #I = ℵ₁) (hc : #T ≤ ℵ₁)
    {Y : Type} (b : Y → I → T) (he : Injective b) (hb : ∀ y, IsBranch ht (b y)) :
    #Y ≤ ℵ₁ := by
  classical
  have hi : Nonempty I := mk_ne_zero_iff.mp (hI.symm ▸ (aleph_pos 1).ne')
  by_cases hn : Nonempty Y
  · have : Nonempty T := ⟨b hn.some hi.some⟩
    have hcont : ℵ₁ < (𝔠 : Cardinal.{0}) :=
      (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne
        (martinsAxiomKappa_alephOne_of_pfa h)).trans_le
          CardinalCharacteristics.pseudoIntersectionNumber_le_continuum
    obtain ⟨C⟩ := nonempty_covering hcont h hT hT.bounded hI id
    choose r hr hre using fun y ↦ follows hT C (hb y)
    refine (mk_le_of_injective (f := fun y ↦ (r y).1 (r y).2) ?_).trans hc
    intro y z hyz
    have eq : (r y).2 = (r z).2 := ((C.branch _ (hr y)).ht_eq _).symm.trans
      ((congrArg ht hyz).trans ((C.branch _ (hr z)).ht_eq _))
    have hrs : r y = r z := by
      by_contra hne
      apply C.split _ (hr y) _ (hr z) hne
      rw [max_eq_left eq.ge]
      exact hyz.trans (congrArg (r z).1 eq.symm)
    exact he ((hre y).trans ((congrArg Prod.fst hrs).trans (hre z).symm))
  · have : IsEmpty Y := not_nonempty_iff.mp hn
    simp

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
