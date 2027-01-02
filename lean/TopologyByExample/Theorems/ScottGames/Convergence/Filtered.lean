/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Equivalences
public import TopologyByExample.Theorems.WFiltered
import all TopologyByExample.Theorems.WFiltered
import all TopologyByExample.Theorems.PointGames

/-!
# Bisequential well-filtered spaces are quasi-sober

Apply the ultrafilter argument of LimitSober to the simultaneous convergence
argument of WFiltered. Any countable set of points of an irreducible subset
can be targeted along with all the terms of the sequence itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open BranchHedgehog

variable {X : Type*} [TopologicalSpace X] {S : Set X}

theorem generic_ultrafilter (hi : IsIrreducible S) :
    ∃ u : Ultrafilter X, S ∈ u ∧ ∀ x ∈ S, (u : Filter X) ≤ 𝓝 x := by
  obtain ⟨x, hx⟩ := hi.nonempty
  let F : Filter X := {
    sets := {A | ∃ U, IsOpen U ∧ (S ∩ U).Nonempty ∧ S ∩ U ⊆ A}
    univ_sets := ⟨univ, isOpen_univ, ⟨x, hx, trivial⟩, subset_univ _⟩
    sets_of_superset := fun ⟨U, ho, hn, hs⟩ hst ↦ ⟨U, ho, hn, hs.trans hst⟩
    inter_sets := fun ⟨U, hu, hn, ha⟩ ⟨V, hv, hm, hb⟩ ↦
      ⟨U ∩ V, hu.inter hv, hi.2 U V hu hv hn hm, fun _ hz ↦
        ⟨ha ⟨hz.1, hz.2.1⟩, hb ⟨hz.1, hz.2.2⟩⟩⟩ }
  have : F.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨U, _, ⟨z, hz⟩, hs⟩
    exact hs hz
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le F
  refine ⟨u, hu ⟨univ, isOpen_univ, ⟨x, hx, trivial⟩, inter_subset_left⟩, ?_⟩
  intro z hz A ha
  obtain ⟨U, hsub, ho, hU⟩ := mem_nhds_iff.mp ha
  exact hu ⟨U, ho, ⟨z, hz, hU⟩, inter_subset_right.trans hsub⟩

/-- Infinitely many prescribed target points. Also include all earlier
terms as soon as they become known. -/
theorem simultaneous (h : Bisequential X) (hi : IsIrreducible S) (a : ℕ → S) :
    ∃ s : ℕ → X, (∀ n, s n ∈ S) ∧ (∀ j, Tendsto s atTop (𝓝 (a j).val)) ∧
      ∀ j, Tendsto s atTop (𝓝 (s j)) := by
  obtain ⟨u, hu, hh⟩ := generic_ultrafilter hi
  choose B hb hd hv using fun y : S ↦ h.decreasing _ u (hh y.val y.property)
  let A (n : ℕ) (t : Fin n → S) :=
    {z : S | ∀ i : Fin n, z.val ∈ B (a i) n ∧ z.val ∈ B (t i) n}
  have ha (n : ℕ) (t : Fin n → S) : (A n t).Nonempty := by
    have he : ∀ᶠ z in (u : Filter X), ∀ i : Fin n,
        z ∈ B (a i) n ∧ z ∈ B (t i) n :=
      eventually_all.mpr fun i ↦ inter_mem (hb _ _) (hb _ _)
    obtain ⟨z, hz, he'⟩ := ((eventually_mem_set.mpr (show S ∈ (u : Filter X) from hu)).and
      he).exists
    exact ⟨⟨z, hz⟩, he'⟩
  obtain ⟨s, hs⟩ := WSpace.play _ ha
  refine ⟨fun n ↦ (s n).val, fun n ↦ (s n).property, fun j U hU ↦ ?_, fun j U hU ↦ ?_⟩
  · obtain ⟨m, hm⟩ := hv (a j) U hU
    change ∀ᶠ n in atTop, (s n).val ∈ U
    filter_upwards [eventually_gt_atTop j, eventually_ge_atTop m] with n hj hn
    exact hm (hd _ hn (hs n ⟨j, hj⟩).1)
  obtain ⟨m, hm⟩ := hv (s j) U hU
  change ∀ᶠ n in atTop, (s n).val ∈ U
  filter_upwards [eventually_gt_atTop j, eventually_ge_atTop m] with n hj hn
  exact hm (hd (s j) hn (hs n ⟨j, hj⟩).2)

variable [WellFilteredSpace X]

theorem upper (h : Bisequential X) (hi : IsIrreducible S)
    (hc : IsClosed S) (a : ℕ → S) :
    ∃ p ∈ S, ∀ j, SpecLE (a j).val p := by
  obtain ⟨s, hs, ha, ht⟩ := simultaneous h hi a
  let T (n : ℕ) := range fun i ↦ s (n + i)
  let K (n : ℕ) := saturation (T n)
  have hm : Antitone K := by
    intro i j hij z hz V hv
    refine hz V ⟨hv.1, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact hv.2 ⟨j + k - i, congrArg s (Nat.add_sub_cancel' (by omega))⟩
  have hk (n) : IsCompact (K n) := by
    have ht' : Tendsto (fun i ↦ s (n + i)) atTop (𝓝 (s n)) :=
      (ht n).comp (tendsto_atTop_mono (fun i ↦ Nat.le_add_left i n) tendsto_id)
    have he := ht'.isCompact_insert_range
    rw [insert_eq_of_mem (mem_range.mpr ⟨0, by simp⟩)] at he
    exact IsCompact.saturation he
  obtain ⟨p, hp, hpk⟩ := WSpace.meet_closed hc K hm.directed_ge hk
    (fun n ↦ isSaturated_saturation _) fun n ↦
    ⟨s (n + 0), subset_saturation _ (mem_range_self 0), hs _⟩
  refine ⟨p, hp, fun j ↦ specLE_iff_forall_isOpen.mpr fun U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp ((ha j).eventually (hu.eventually_mem hx))
  refine hpk n _ ⟨hu, ?_⟩
  rintro _ ⟨k, rfl⟩
  exact hn _ (Nat.le_add_right n k)

theorem quasi_sober (h : Bisequential X) : QuasiSober X := by
  refine ⟨fun {F} hF hc ↦ ?_⟩
  have := hF.nonempty.to_subtype
  let K (x : F) := saturation ({x.val} : Set X)
  have hd : Directed (· ⊇ ·) K := by
    intro a b
    let j (i : ℕ) := if i = 0 then a else b
    obtain ⟨p, hp, he⟩ := upper h hF hc j
    have ha : SpecLE a.val p := by simpa [j] using he 0
    have hb : SpecLE b.val p := by simpa [j] using he 1
    refine ⟨⟨p, hp⟩, ?_, ?_⟩ <;> intro z hz <;>
      simp only [K, saturation_singleton_eq, mem_ofPred_eq] at hz ⊢
    · exact ha.trans hz
    exact hb.trans hz
  obtain ⟨z, hz, hu⟩ := WSpace.meet_closed hc K hd
    (fun _ ↦ isCompact_saturation_singleton _) (fun _ ↦ isSaturated_saturation _)
    fun x ↦ ⟨x.val, mem_saturation_singleton _, x.property⟩
  refine ⟨z, subset_antisymm (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr hz))
    fun x hx ↦ ?_⟩
  simpa only [K, saturation_singleton_eq, mem_ofPred_eq, SpecLE] using hu ⟨x, hx⟩

end TopologyByExample.ScottGame.Convergence
