/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# Generators with gaps along a dominating scale

Use an ultrafilter to choose between two families of widely spaced gaps.
At each stage the surviving set covers most intervals for all earlier
functions, where the starting points are measured by the same ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.GapFilter

open CardinalCharacteristics

/-- An ultrafilter can avoid all starting points whose intervals meet one
of the gaps, while the gaps occur arbitrarily late. -/
theorem exists_gaps (U : Ultrafilter ℕ) (f : ℕ → ℕ) :
    ∃ G : Set ℕ, {n | Icc n (f n) ⊆ G} ∈ U ∧
      ∀ k : ℕ, ∃ n ≥ k, Disjoint G (Icc n (f n)) := by
  obtain ⟨g, hg, hfg⟩ := exists_strictMono_majorant f
  let b : ℕ → ℕ := Nat.rec 0 fun _ n ↦ g (g n) + 1
  have step (i : ℕ) : g (g (b i)) < b (i+1) := Nat.lt_succ_self _
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun i ↦
    ((hg.id_le (b i)).trans (hg.id_le _)).trans_lt (step i)
  let hits (i n : ℕ) := n ≤ g (b i) ∧ b i ≤ g n
  have avoid {i j n} (hij : i < j) (hi : hits i n) (hj : hits j n) : False :=
    ((step i).trans_le (hb.monotone hij)).not_ge (hj.2.trans (hg.monotone hi.1))
  let T (p : ℕ) := {n | ∃ i, hits (2*i+p) n}
  have hd : Disjoint (T 0) (T 1) := by
    rw [disjoint_left]
    rintro n ⟨i, hi⟩ ⟨j, hj⟩
    by_cases h : i ≤ j
    · exact avoid (show 2*i+0 < 2*j+1 by omega) hi hj
    exact avoid (show 2*j+1 < 2*i+0 by omega) hj hi
  obtain ⟨p, hp⟩ : ∃ p, (T p)ᶜ ∈ U := by
    by_cases h : T 0 ∈ U
    · exact ⟨1, Filter.mem_of_superset h (disjoint_left.mp hd)⟩
    exact ⟨0, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
  let G := (⋃ i : ℕ, Icc (b (2*i+p)) (g (b (2*i+p))))ᶜ
  refine ⟨G, Filter.mem_of_superset hp ?_, fun k ↦ ?_⟩
  · intro n hn x hx hmem
    obtain ⟨i, hlow, hhigh⟩ := mem_iUnion.mp hmem
    exact hn ⟨i, hx.1.trans hhigh, hlow.trans (hx.2.trans (hfg n))⟩
  refine ⟨b (2*k+p), (show k ≤ 2*k+p by omega).trans (hb.id_le _), disjoint_left.mpr ?_⟩
  intro x hx hm
  exact hx (mem_iUnion.mpr ⟨k, hm.1, hm.2.trans (hfg _)⟩)


/-- Under b=d the generators satisfy simultaneous interval coverage outside
fewer than b exceptions, and still leave gaps for every prescribed function. -/
theorem exists_generators (hbd : boundingNumber = dominatingNumber) :
    ∃ (U : Filter ℕ) (A : Set (Set ℕ)), U.NeBot ∧ U ≤ cofinite ∧ (∀ a ∈ A, a ∈ U) ∧
      (∀ h : ℕ → ℕ, #{a : A | {n : ℕ | Icc n (h n) ⊆ a.val} ∉ U} < boundingNumber) ∧
      ∀ h : ℕ → ℕ, ∃ a ∈ A, ∀ k : ℕ, ∃ n ≥ k, Disjoint a (Icc n (h n)) := by
  obtain ⟨f, hm, hi, hd⟩ := exists_increasing_dominating_scale hbd
  let U := hyperfilter ℕ
  choose G hg hgap using fun a ↦ exists_gaps U (f a)
  refine ⟨U, range G, inferInstance, hyperfilter_le_cofinite, ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact Filter.mem_of_superset (hg a) fun i hs ↦ hs ⟨le_rfl, (hm a).id_le i⟩
  · obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd h
    let bad := {s : range G | {n | Icc n (h n) ⊆ s.val} ∉ (U : Filter ℕ)}
    have pick (s : bad) : ∃ i : Iio a, G i = s.val.val := by
      obtain ⟨b, hb⟩ := s.val.property
      refine ⟨⟨b, ?_⟩, hb⟩
      by_contra hn
      have hab : a ≤ b := le_of_not_gt hn
      have hle : h ≤ᶠ[atTop] f b := by
        rcases hab.eq_or_lt with rfl | hlt
        · exact ha
        exact ha.trans ((hi _ _ hlt).mono fun _ hn ↦ hn.le)
      apply s.property
      rw [← hb]
      filter_upwards [hg b, hle.filter_mono Nat.hyperfilter_le_atTop] with n hG hn
      exact fun _ hx ↦ hG ⟨hx.1, hx.2.trans hn⟩
    choose i he using pick
    have hinj : Function.Injective i := fun x y hxy ↦
      Subtype.ext (Subtype.ext ((he x).symm.trans (hxy.symm ▸ he y)))
    exact (mk_le_of_injective hinj).trans_lt (cardinal_initial_boundingIndex a)
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd h
  obtain ⟨m, hm⟩ := eventually_atTop.mp ha
  refine ⟨_, mem_range_self a, fun k ↦ ?_⟩
  obtain ⟨n, hn, hD⟩ := hgap a (max m k)
  exact ⟨n, le_trans (le_max_right _ _) hn, hD.mono_right
    (Icc_subset_Icc le_rfl (hm n (le_trans (le_max_left _ _) hn)))⟩

end TopologyByExample.GapFilter
