/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ManySelective
public import TopologyByExample.Theorems.TowerUltrafilterPoints
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Limits along selective ultrafilters

Let `d` and `d'` be selective ultrafilters on the natural numbers, and let `x` be a limit along `d`
of a sequence of ultrafilters which differ from `x`, and also a limit of such a sequence along
`d'`. A decreasing sequence of members of `x` which excludes the terms of both sequences gives a
function `q` such that the image of `x` under `q` is an image of `d` under a function injective on
a member, and in the same way an image of `d'`. So `d` and `d'` are isomorphic. The continuum
hypothesis gives `2 ^ 𝔠` pairwise non-isomorphic selective ultrafilters, and with them positive
answers to two problems of V. Saks from the problem section of *Topology Proceedings*
(TBE-OP-4274 and TBE-OP-4275).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectiveLimits

open TopologyByExample.UltrafilterProperties
open FinitePowerDrop (Equivalent exists_injOn_map_of_map_eq)

/-- Let `x` be the limit of `s` along `d`. Members `W m` of `x`, one of which is missing from
almost every term of the sequence, give a common image of `d` and `x`. -/
theorem map_eq_map_of_tendsto {d : Ultrafilter ℕ} {s : ℕ → Ultrafilter ℕ} {x : Ultrafilter ℕ}
    (hs : Tendsto s (d : Filter ℕ) (𝓝 x)) {W : ℕ → Set ℕ} (hW : ∀ m, W m ∈ x)
    (hsW : ∀ᶠ k in (d : Filter ℕ), ∃ m, W m ∉ s k) {q : ℕ → ℕ}
    (hq : ∀ a m, a ∉ W m → (∀ l < m, a ∈ W l) → q a = m) (hd : IsSelective d) :
    ∃ i : ℕ → ℕ, x.map q = d.map i ∧ ∃ H ∈ d, InjOn i H := by
  classical
  have hlim {E : Set ℕ} (hE : E ∈ x) : ∀ᶠ k in (d : Filter ℕ), E ∈ s k :=
    hs ((ultrafilter_isOpen_basic E).mem_nhds hE)
  let i (k : ℕ) : ℕ := if h : ∃ m, W m ∉ s k then Nat.find h else 0
  have hi {k : ℕ} (h : ∃ m, W m ∉ s k) : W (i k) ∉ s k ∧ ∀ l < i k, W l ∈ s k := by
    have h1 : i k = Nat.find h := dite_eq_left h
    rw [h1]
    exact ⟨Nat.find_spec h, fun l hl ↦ not_not.1 (Nat.find_min h hl)⟩
  have hqs {k : ℕ} (h : ∃ m, W m ∉ s k) : {a | q a = i k} ∈ s k := by
    have h1 : (W (i k))ᶜ ∩ ⋂ l ∈ Finset.range (i k), W l ∈ (s k : Filter ℕ) :=
      inter_mem (Ultrafilter.compl_mem_iff_notMem.2 (hi h).1)
        ((biInter_finset_mem _).2 fun l hl ↦ (hi h).2 l (Finset.mem_range.1 hl))
    refine mem_of_superset h1 fun a ha ↦ hq a _ ha.1 fun l hl ↦ ?_
    exact mem_iInter₂.1 ha.2 l (Finset.mem_range.2 hl)
  refine ⟨i, ?_, ?_⟩
  · refine (Ultrafilter.eq_of_le (f := d.map i) (g := x.map q) fun X hX ↦ ?_).symm
    have hX' : q ⁻¹' X ∈ x := Ultrafilter.mem_map.1 hX
    refine Ultrafilter.mem_map.2 ?_
    filter_upwards [hlim hX', hsW] with k hk h
    obtain ⟨a, ha, ha'⟩ := (s k).nonempty_of_mem (inter_mem hk (hqs h))
    have h1 : q a = i k := ha'
    rw [mem_preimage, ← h1]
    exact ha
  · obtain ⟨H, hH, ⟨m, hm⟩ | hinj⟩ := hd i
    · obtain ⟨k, ⟨hk, hkH⟩, h⟩ := d.nonempty_of_mem (inter_mem (inter_mem (hlim (hW m)) hH) hsW)
      exact absurd hk (hm k hkH ▸ (hi h).1)
    · exact ⟨H, hH, hinj⟩

/-- Two selective ultrafilters with a common nontrivial limit are isomorphic. -/
theorem equivalent_of_tendsto {d d' : Ultrafilter ℕ} (hd : IsSelective d) (hd' : IsSelective d')
    {s t : ℕ → Ultrafilter ℕ} {x : Ultrafilter ℕ} (hs : Tendsto s (d : Filter ℕ) (𝓝 x))
    (hsx : ∀ᶠ n in (d : Filter ℕ), s n ≠ x) (ht : Tendsto t (d' : Filter ℕ) (𝓝 x))
    (htx : ∀ᶠ n in (d' : Filter ℕ), t n ≠ x) : Equivalent d d' := by
  classical
  have hex (y : Ultrafilter ℕ) : ∃ E ∈ x, y ≠ x → E ∉ y := by
    by_cases h : y = x
    · exact ⟨univ, univ_mem, fun h' ↦ absurd h h'⟩
    · by_contra! hcon
      exact h (Ultrafilter.eq_of_le fun E hE ↦ (hcon E hE).2)
  choose E hE hEs using fun n ↦ hex (s n)
  choose G hG hGt using fun n ↦ hex (t n)
  let W (m : ℕ) : Set ℕ := E m ∩ G m
  let q (a : ℕ) : ℕ := if h : ∃ m, a ∉ W m then Nat.find h else 0
  have hq (a m : ℕ) (ha : a ∉ W m) (hlt : ∀ l < m, a ∈ W l) : q a = m := by
    have h : ∃ m, a ∉ W m := ⟨m, ha⟩
    have h1 : q a = Nat.find h := dite_eq_left h
    rw [h1, Nat.find_eq_iff]
    exact ⟨ha, fun l hl ↦ not_not.2 (hlt l hl)⟩
  have hW (m) : W m ∈ x := inter_mem (hE m) (hG m)
  obtain ⟨i, hi, H, hH, hinj⟩ := map_eq_map_of_tendsto hs hW (hsx.mono fun n hn ↦
    ⟨n, fun h ↦ hEs n hn (mem_of_superset h inter_subset_left)⟩) hq hd
  obtain ⟨i', hi', H', hH', hinj'⟩ := map_eq_map_of_tendsto ht hW (htx.mono fun n hn ↦
    ⟨n, fun h ↦ hGt n hn (mem_of_superset h inter_subset_right)⟩) hq hd'
  obtain ⟨e, R, hR, he, h⟩ := exists_injOn_map_of_map_eq hH hH' hinj hinj' (hi.symm.trans hi')
  exact ⟨e, R, hR, he, h⟩

/-- A set of free ultrafilters has the same size as the corresponding set in the remainder. -/
private theorem mk_remainder_set {D : Set (Ultrafilter ℕ)}
    (hD : ∀ d ∈ D, (d : Filter ℕ) ≤ cofinite) :
    #{u : BetaNatRemainder | u.val ∈ D} = #D := by
  refine Cardinal.mk_congr ⟨fun u ↦ ⟨u.val.val, u.property⟩, fun d ↦ ⟨⟨d.val, hD d d.property⟩,
    d.property⟩, fun u ↦ rfl, fun d ↦ rfl⟩

/-- TBE-OP-4274 holds under the continuum hypothesis. -/
theorem op4274_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlTopologyProceedings1.PearlP10TwoPowCUltrafiltersDisjointLimitSets := by
  obtain ⟨D, hcard, hD, hne⟩ := exists_many hCH
  refine ⟨{u | u.val ∈ D}, (mk_remainder_set fun d hd ↦ (hD d hd).1).trans hcard, ?_⟩
  rintro d hd d' hd' hdd' s t x y hs hsx ht hty rfl
  exact hdd' (Subtype.ext (hne _ hd _ hd'
    (equivalent_of_tendsto (hD _ hd).2 (hD _ hd').2 hs hsx ht hty)))

/-- A free image of a selective ultrafilter is selective and isomorphic to it. -/
theorem selective_map {d u : Ultrafilter ℕ} (hd : IsSelective d) {f : ℕ → ℕ} (h : d.map f = u)
    (hu : (u : Filter ℕ) ≤ cofinite) : IsSelective u ∧ Equivalent d u := by
  subst h
  refine ⟨fun g ↦ ?_, ?_⟩
  · obtain ⟨H, hH, ⟨k, hk⟩ | hinj⟩ := hd (g ∘ f)
    · refine ⟨f '' H, Ultrafilter.mem_map.2 (mem_of_superset hH (subset_preimage_image f H)),
        Or.inl ⟨k, ?_⟩⟩
      rintro _ ⟨n, hn, rfl⟩
      exact hk n hn
    · refine ⟨f '' H, Ultrafilter.mem_map.2 (mem_of_superset hH (subset_preimage_image f H)),
        Or.inr ?_⟩
      rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hmn
      rw [hinj hm hn hmn]
  · obtain ⟨H, hH, ⟨k, hk⟩ | hinj⟩ := hd f
    · have h1 : {k}ᶜ ∈ d.map f := hu (finite_singleton k).compl_mem_cofinite
      obtain ⟨n, hn, hn'⟩ := d.nonempty_of_mem (inter_mem hH (Ultrafilter.mem_map.1 h1))
      exact absurd (hk n hn) hn'
    · exact ⟨f, H, hH, hinj, rfl⟩

/-- A point is not in the closure of a set all of whose elements omit one of its members. -/
theorem notMem_closure {u : BetaNatRemainder} {C : Set BetaNatRemainder} {H : Set ℕ}
    (hH : H ∈ u.val) (hC : ∀ c ∈ C, H ∉ c.val) : u ∉ closure C := fun h ↦ by
  obtain ⟨c, hc, hcC⟩ := mem_closure_iff.1 h _ (TowerUltrafilter.isOpen_basicClopen H) hH
  exact hC c hcC hc

/-- A selective ultrafilter has a member which belongs to none of countably many other free
ultrafilters. -/
theorem exists_mem_notMem {u : BetaNatRemainder} (hu : IsSelective u.val)
    {C : Set BetaNatRemainder} (hC : C.Countable) (huC : u ∉ C) :
    ∃ H ∈ u.val, ∀ c ∈ C, H ∉ c.val := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact ⟨univ, univ_mem, by simp⟩
  obtain ⟨c, rfl⟩ := hC.exists_eq_range hne
  have h1 (n) : ∃ A ∈ u.val, A ∉ (c n).val := by
    by_contra! hcon
    exact huC ⟨n, Subtype.ext (Ultrafilter.eq_of_le fun A hA ↦ hcon A hA)⟩
  choose A hA hAc using h1
  obtain ⟨H, hH, hfin⟩ := hu.pseudointersection A hA
  refine ⟨H, hH, ?_⟩
  rintro _ ⟨n, rfl⟩ h2
  refine hAc n (mem_of_superset (inter_mem h2 ((c n).property (hfin n).compl_mem_cofinite)) ?_)
  rintro a ⟨ha, ha'⟩
  by_contra h3
  exact ha' ⟨ha, h3⟩

/-- Disjoint countable sets of selective ultrafilters have disjoint closures. -/
theorem disjoint_closure {A B : Set BetaNatRemainder} (hA : A.Countable) (hB : B.Countable)
    (hAs : ∀ a ∈ A, IsSelective a.val) (hBs : ∀ b ∈ B, IsSelective b.val) (hAB : Disjoint A B) :
    Disjoint (closure A) (closure B) := by
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · simp
  rcases B.eq_empty_or_nonempty with rfl | hBne
  · simp
  obtain ⟨a, rfl⟩ := hA.exists_eq_range hAne
  obtain ⟨b, rfl⟩ := hB.exists_eq_range hBne
  choose X hX hXb using fun n ↦ exists_mem_notMem (hAs _ (mem_range_self n)) hB
    (disjoint_left.1 hAB (mem_range_self n))
  choose Y hY hYa using fun n ↦ exists_mem_notMem (hBs _ (mem_range_self n)) hA
    (disjoint_right.1 hAB (mem_range_self n))
  let X' (n : ℕ) : Set ℕ := X n ∩ ⋂ j ∈ Finset.range (n + 1), (Y j)ᶜ
  let Y' (n : ℕ) : Set ℕ := Y n ∩ ⋂ j ∈ Finset.range (n + 1), (X j)ᶜ
  have hX' (n) : X' n ∈ (a n).val := inter_mem (hX n) ((biInter_finset_mem _).2 fun j _ ↦
    Ultrafilter.compl_mem_iff_notMem.2 (hYa j _ (mem_range_self n)))
  have hY' (n) : Y' n ∈ (b n).val := inter_mem (hY n) ((biInter_finset_mem _).2 fun j _ ↦
    Ultrafilter.compl_mem_iff_notMem.2 (hXb j _ (mem_range_self n)))
  have hd : Disjoint (⋃ n, X' n) (⋃ n, Y' n) := by
    refine disjoint_iUnion_left.2 fun m ↦ disjoint_iUnion_right.2 fun n ↦
      disjoint_left.2 fun k hk hk' ↦ ?_
    rcases le_total m n with h | h
    · exact mem_iInter₂.1 hk'.2 m (Finset.mem_range.2 (Nat.lt_succ_of_le h)) hk.1
    · exact mem_iInter₂.1 hk.2 n (Finset.mem_range.2 (Nat.lt_succ_of_le h)) hk'.1
  refine disjoint_left.2 fun x hxA hxB ↦ ?_
  by_cases hx : (⋃ n, X' n) ∈ x.val
  · refine notMem_closure hx ?_ hxB
    rintro _ ⟨n, rfl⟩ h
    have h1 := inter_mem h (mem_of_superset (hY' n) (subset_iUnion Y' n))
    rw [hd.inter_eq] at h1
    exact (b n).val.empty_notMem h1
  · refine notMem_closure (Ultrafilter.compl_mem_iff_notMem.2 hx) ?_ hxA
    rintro _ ⟨n, rfl⟩ h
    exact Ultrafilter.compl_mem_iff_notMem.1 h (mem_of_superset (hX' n) (subset_iUnion X' n))

/-- TBE-OP-4275 holds under the continuum hypothesis. -/
theorem op4275_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PearlTopologyProceedings1.PearlP11WeakPPointsCountableClosureIsolation := by
  obtain ⟨D, hcard, hD, hne⟩ := exists_many hCH
  refine ⟨{u | u.val ∈ D}, (mk_remainder_set fun d hd ↦ (hD d hd).1).trans hcard,
    fun d hd C hC hdC ↦ ?_, fun A x hA hAD hx ↦ ?_⟩
  · obtain ⟨H, hH, h⟩ := exists_mem_notMem (hD _ hd).2 hC hdC
    exact notMem_closure hH h
  have hF {S : Set BetaNatRemainder} {u : BetaNatRemainder}
      (hu : u ∈ ⋃ d ∈ S, {u : BetaNatRemainder | ∃ f : ℕ → ℕ, d.val.map f = u.val}) :
      ∃ d ∈ S, d.val ∈ D → IsSelective u.val ∧ Equivalent d.val u.val := by
    obtain ⟨d, hd, f, hf⟩ := mem_iUnion₂.1 hu
    exact ⟨d, hd, fun h ↦ selective_map (hD _ h).2 hf u.property⟩
  choose! g hg hg' using fun u (hu : u ∈ A) ↦ hF (hAD hu)
  refine ⟨g '' A, image_subset_iff.2 hg, hA.image g, fun B hB hBD hxB ↦ ?_⟩
  refine disjoint_left.1 (disjoint_closure hA hB (fun a ha ↦ (hg' a ha (hg a ha)).1)
    (fun b hb ↦ ?_) (disjoint_left.2 fun u huA huB ↦ ?_)) hx hxB
  · obtain ⟨d, hd, h⟩ := hF (hBD hb)
    exact (h hd.1).1
  · obtain ⟨d, hd, h⟩ := hF (hBD huB)
    have h1 := (hg' u huA (hg u huA)).2.trans (h hd.1).2.symm
    exact hd.2 ⟨u, huA, Subtype.ext (hne _ (hg u huA) _ hd.1 h1)⟩

end TopologyByExample.OpenProblems.Resolved.SelectiveLimits

end
