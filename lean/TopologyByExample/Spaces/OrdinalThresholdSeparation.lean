/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalThreshold
public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Separation and γ-subcovers of the ordinal threshold space

Two consecutive levels that are limits of isolated points cannot be separated by open sets.
Moving the lower one to the higher one is a retraction onto a subset that is not closed.
Every open ω-cover has a γ-subcover, and the second player wins the strong Choquet game.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OrdinalThreshold

open OmegaOne SelectionPrinciples

private theorem open_iff {U : Set OrdinalThreshold} :
    IsOpen U ↔ ∀ n, level n ∈ U → ∃ α : OmegaOne,
      ∀ β γ, α ≤ γ → γ < β → coherentSeq β γ ≤ n → isolated β ∈ U := Iff.rfl

/-- Countably many bounds have a common bound, so countable intersections of open sets are open. -/
instance pSpace : PSpace OrdinalThreshold := by
  refine ⟨fun s ⟨T, hT, hc, hs⟩ ↦ open_iff.mpr fun n hn ↦ ?_⟩
  subst hs
  choose! a ha using fun t (ht : t ∈ T) ↦ open_iff.mp (hT t ht) n (hn t ht)
  obtain ⟨b, hb⟩ := bddAbove_of_countable (hc.image a)
  exact ⟨b, fun β γ hγ hβ h t ht ↦ ha t ht β γ ((hb (mem_image_of_mem a ht)).trans hγ) hβ h⟩

/-- Some level is a limit of isolated points. -/
private theorem exists_limit : ∃ n, ∀ α : OmegaOne, ∃ β γ, α ≤ γ ∧ γ < β ∧
    coherentSeq β γ ≤ n := by
  by_contra! h
  choose a ha using h
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range a)
  obtain ⟨β, hβ⟩ := exists_gt b
  exact (ha _ β b (hb (mem_range_self _)) hβ).false

/-- Neighbourhoods of two consecutive levels meet at an isolated point. -/
private theorem meet {n : ℕ} (hn : ∀ α : OmegaOne, ∃ β γ, α ≤ γ ∧ γ < β ∧ coherentSeq β γ ≤ n)
    {U V : Set OrdinalThreshold} (hU : IsOpen U) (hV : IsOpen V) (hnU : level n ∈ U)
    (hnV : level (n + 1) ∈ V) : ∃ β, isolated β ∈ U ∩ V := by
  obtain ⟨a, ha⟩ := open_iff.mp hU n hnU
  obtain ⟨b, hb⟩ := open_iff.mp hV _ hnV
  obtain ⟨β, γ, hγ, hβ, h⟩ := hn (max a b)
  exact ⟨β, ha β γ ((le_max_left _ _).trans hγ) hβ h,
    hb β γ ((le_max_right _ _).trans hγ) hβ (h.trans n.le_succ)⟩

/-- An isolated point is a compact neighbourhood of itself. -/
theorem not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace OrdinalThreshold := by
  intro h
  have ho : IsOpen ({isolated ⊥} : Set OrdinalThreshold) :=
    open_iff.mpr fun _ hn ↦ absurd hn nofun
  exact (singleton_nonempty _).ne_empty (ho.interior_eq.symm.trans (h.out _ isCompact_singleton))

/-- The space is not Hausdorff. -/
theorem not_t2 : ¬T2Space OrdinalThreshold := by
  intro _
  obtain ⟨n, hn⟩ := exists_limit
  obtain ⟨U, V, hU, hV, hnU, hnV, hd⟩ := t2_separation
    (show level n ≠ level (n + 1) from fun h ↦ n.succ_ne_self (level.inj h).symm)
  obtain ⟨β, hβ⟩ := meet hn hU hV hnU hnV
  exact disjoint_left.mp hd hβ.1 hβ.2

/-- Some retract is not closed. -/
theorem not_closedRetracts : ¬ClosedRetracts OrdinalThreshold := by
  classical
  intro h
  obtain ⟨n, hn⟩ := exists_limit
  let f (x : OrdinalThreshold) := if x = level n then level (n + 1) else x
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hU ↦ open_iff.mpr fun k hk ↦ ?_
    have hiso (β : OmegaOne) : f (isolated β) = isolated β := ite_eq_right nofun
    by_cases he : k = n
    · subst he
      obtain ⟨a, ha⟩ := open_iff.mp hU (k + 1) (by simpa [f] using hk)
      exact ⟨a, fun β γ hγ hβ hc ↦ by
        rw [mem_preimage, hiso]; exact ha β γ hγ hβ (hc.trans k.le_succ)⟩
    · obtain ⟨a, ha⟩ := open_iff.mp hU k (by simpa [f, he] using hk)
      exact ⟨a, fun β γ hγ hβ hc ↦ by rw [mem_preimage, hiso]; exact ha β γ hγ hβ hc⟩
  have hc := h.out {level n}ᶜ f hf (fun x ↦ by
    by_cases hx : x = level n <;> simp [f, hx]) (fun x hx ↦ ite_eq_right hx)
  obtain ⟨a, ha⟩ := open_iff.mp (isOpen_compl_iff.mpr hc) n (by simp)
  obtain ⟨β, γ, hγ, hβ, h⟩ := hn a
  simpa using ha β γ hγ hβ h

/-- A regular open neighbourhood of the higher of two limiting levels contains the lower. -/
theorem not_semiregular : ¬SemiregularSpace OrdinalThreshold := by
  intro h
  obtain ⟨n, hn⟩ := exists_limit
  have ho : IsOpen ({level n}ᶜ : Set OrdinalThreshold) :=
    (closed.out _ (countable_singleton _)).isOpen_compl
  obtain ⟨s, hs, hns, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show level (n + 1) ∈ ({level n}ᶜ : Set OrdinalThreshold) by simp) ho
  have hso : IsOpen s := h.isTopologicalBasis.isOpen hs
  have hmem : level n ∈ closure s := mem_closure_iff.mpr fun O hO hnO ↦
    let ⟨β, hβ⟩ := meet hn hO hso hnO hns
    ⟨_, hβ⟩
  have hi : IsOpen (insert (level n) s) := by
    refine open_iff.mpr fun k hk ↦ ?_
    rcases hk with hk | hk
    · obtain rfl := level.inj hk
      obtain ⟨a, ha⟩ := open_iff.mp hso _ hns
      exact ⟨a, fun β γ hγ hβ hc ↦ Or.inr (ha β γ hγ hβ (hc.trans k.le_succ))⟩
    · obtain ⟨a, ha⟩ := open_iff.mp hso _ hk
      exact ⟨a, fun β γ hγ hβ hc ↦ Or.inr (ha β γ hγ hβ hc)⟩
  have : level n ∈ interior (closure s) :=
    interior_maximal (insert_subset hmem subset_closure) hi (mem_insert _ _)
  rw [show interior (closure s) = s from hs] at this
  exact hsub this rfl

/-- The second player answers with a neighbourhood containing at most one level. -/
theorem stronglyChoquet : StronglyChoquetSpace OrdinalThreshold := by
  let r (x : OrdinalThreshold) := insert x {y | (∃ n, x = level n) ∧ ∃ β, y = isolated β}
  have hr (x) : r x ∈ 𝓝 x := by
    refine IsOpen.mem_nhds (open_iff.mpr fun k hk ↦ ?_) (mem_insert _ _)
    rcases hk with hk | ⟨-, β, hβ⟩
    · exact ⟨⊥, fun β _ _ _ _ ↦ Or.inr ⟨⟨k, hk.symm⟩, β, rfl⟩⟩
    · exact absurd hβ nofun
  refine ⟨fun _ _ p ↦ p.2 ∩ r p.1, fun _ _ p hp ↦ ⟨inter_mem hp (hr _), inter_subset_left⟩,
    fun p hp hs ↦ ?_⟩
  have hanti : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hs n).trans inter_subset_left
  have hstep (n) : (p (n + 1)).1 ∈ r (p n).1 := (hs n (mem_of_mem_nhds (hp _))).2
  obtain ⟨N, hN⟩ : ∃ N, ∀ m ≥ N, (p m).1 = (p N).1 := by
    by_cases h : ∃ n β, (p n).1 = isolated β
    · obtain ⟨n, β, hn⟩ := h
      refine ⟨n, fun m hm ↦ ?_⟩
      induction m, hm using Nat.le_induction with
      | base => rfl
      | succ m _ ih =>
        rcases hstep m with h | ⟨⟨k, hk⟩, -⟩
        · exact h.trans ih
        · exact absurd (hk.symm.trans (ih.trans hn)) nofun
    · push Not at h
      refine ⟨0, fun m _ ↦ ?_⟩
      induction m with
      | zero => rfl
      | succ m ih =>
        rcases hstep m with h' | ⟨-, β, hβ⟩
        · exact h'.trans (ih (Nat.zero_le _))
        · exact absurd hβ (h _ β)
  refine ⟨(p N).1, fun n ↦ hanti (le_max_left n N) ?_⟩
  rw [← hN _ (le_max_right n N)]
  exact mem_of_mem_nhds (hp _)

/-- A bound closed under the choice of a bound for each finite set of points below it. -/
private theorem exists_closed_bound (g : Finset OrdinalThreshold → OmegaOne) :
    ∃ b, ∀ D : Finset OrdinalThreshold,
      (∀ β, isolated β ∈ D → β < b) → g D < b := by
  classical
  have step (a : OmegaOne) : ∃ c, a < c ∧ ∀ D : Finset OrdinalThreshold,
      (∀ β, isolated β ∈ D → β ≤ a) → g D < c := by
    let S : Set OrdinalThreshold := range level ∪ isolated '' Iic a
    have hS : S.Countable := (countable_range level).union ((countable_Iic a).image _)
    have := hS.to_subtype
    obtain ⟨x, hx⟩ := bddAbove_of_countable
      ((countable_range fun D : Finset S ↦ g (D.map (.subtype _))).insert a)
    obtain ⟨c, hc⟩ := exists_gt x
    refine ⟨c, (hx (mem_insert _ _)).trans_lt hc, fun D hD ↦ ?_⟩
    have hDS : ∀ y ∈ D, y ∈ S := by
      rintro (β | n) hy
      · exact Or.inr ⟨β, hD β hy, rfl⟩
      · exact Or.inl (mem_range_self n)
    refine (hx (mem_insert_of_mem _ ⟨D.subtype (· ∈ S), ?_⟩)).trans_lt hc
    exact congrArg g (Finset.subtype_map_of_mem hDS)
  choose c hc hgc using step
  let a : ℕ → OmegaOne := Nat.rec ⊥ fun _ x ↦ c x
  have hbdd := bddAbove_of_countable (countable_range a)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hc (a n)
  have hlt (n : ℕ) : a n < ⨆ k, a k := (ha n.lt_succ_self).trans_le (le_ciSup hbdd (n + 1))
  refine ⟨⨆ k, a k, fun D hD ↦ ?_⟩
  have hinj : Function.Injective isolated := fun _ _ h ↦ isolated.inj h
  obtain ⟨d, hd, hle⟩ := exists_lt_forall_le_of_finite (bot_le.trans_lt (hlt 0))
    (D.finite_toSet.preimage hinj.injOn) fun β hβ ↦ hD β hβ
  obtain ⟨k, hk⟩ := exists_lt_of_lt_ciSup hd
  exact (hgc (a k) D fun β hβ ↦ (hle β hβ).trans hk.le).trans (hlt (k + 1))

/-- Every open ω-cover has a γ-subcover. -/
theorem omegaGamma : OmegaGamma OrdinalThreshold := by
  classical
  intro 𝒰 h𝒰
  choose U hU hsub using fun (D : Finset OrdinalThreshold) (n : ℕ) ↦
    h𝒰.2.finite_subset (insert (level n) D)
  choose a ha using fun D n ↦ open_iff.mp (h𝒰.1.isOpen _ (hU D n)) n
    (hsub D n (Finset.mem_coe.mpr (Finset.mem_insert_self _ _)))
  choose g hg using fun D ↦ bddAbove_of_countable (countable_range (a D))
  obtain ⟨b, hb⟩ := exists_closed_bound g
  have hE : (range level ∪ isolated '' Iio b).Countable :=
    (countable_range level).union ((countable_Iio b).image _)
  obtain ⟨e, he⟩ := hE.exists_eq_range ⟨_, Or.inl (mem_range_self 0)⟩
  let D (n : ℕ) : Finset OrdinalThreshold := (Finset.range n).image e
  have hD (n) : g (D n) < b := hb _ fun β hβ ↦ by
    obtain ⟨i, -, hi⟩ := Finset.mem_image.mp hβ
    have hm : isolated β ∈ range level ∪ isolated '' Iio b := he ▸ ⟨i, hi⟩
    rcases hm with ⟨_, hm⟩ | ⟨_, hm, hh⟩
    · exact absurd hm nofun
    · exact isolated.inj hh ▸ hm
  let m (n : ℕ) := max n (coherentSeq b (g (D n)))
  have hmem (n) {β γ : OmegaOne} (hγ : g (D n) ≤ γ) (hβ : γ < β) (hc : coherentSeq β γ ≤ m n) :
      isolated β ∈ U (D n) (m n) :=
    ha (D n) (m n) β γ ((hg _ (mem_range_self _)).trans hγ) hβ hc
  refine ⟨range fun n ↦ U (D n) (m n), range_subset_iff.mpr fun n ↦ hU _ _,
    range_mem_gammaCovers_of_eventually _ (fun n ↦ h𝒰.1.isOpen _ (hU _ _))
      (fun n h ↦ h𝒰.1.not_univ (h ▸ hU _ _)) fun x ↦ ?_⟩
  by_cases hx : x ∈ range level ∪ isolated '' Iio b
  · obtain ⟨i, rfl⟩ := he ▸ hx
    filter_upwards [eventually_gt_atTop i] with n hn
    exact hsub _ _ (Finset.mem_coe.mpr (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem e (Finset.mem_range.mpr hn))))
  cases x with
  | level n => exact absurd (Or.inl (mem_range_self n)) hx
  | isolated β =>
    have hβ : b ≤ β := le_of_not_gt fun h ↦ hx (Or.inr ⟨β, h, rfl⟩)
    rcases hβ.eq_or_lt with rfl | hβ
    · exact Eventually.of_forall fun n ↦ hmem n le_rfl (hD n) (le_max_right _ _)
    · filter_upwards [eventually_ge_atTop (coherentSeq β b)] with n hn
      exact hmem n (hD n).le hβ (hn.trans (le_max_left _ _))

end TopologyByExample.OrdinalThreshold
