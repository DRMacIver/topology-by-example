/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMultiplicity

/-!
# Compact incidence and the finite intersection property

Ultrafilters record all limit vectors of the incidences. An infinite
set of ones in such a vector amounts to an infinite indexed subfamily
with the finite intersection property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} {s : ℕ → Set X} {g : ℕ → ℕ}

/-- A compact-incidence array has no infinite centered subarray. -/
theorem compactIncidence_iff_centered :
    CompactIncidence s ↔ ∀ I : Set ℕ,
      (∀ J : Finset ℕ, ↑J ⊆ I → ∃ z, ∀ n ∈ J, z ∈ s n) → I.Finite := by
  classical
  constructor
  · intro h I hi
    have hf (T : Finset (Set X)) (ht : ↑T ⊆ s '' I) : (⋂₀ (↑T : Set (Set X))).Nonempty := by
      choose! a ha he using fun V hv ↦ ht (show V ∈ (T : Set (Set X)) from hv)
      obtain ⟨z, hz⟩ := hi (T.image a) (by
        intro n hn
        obtain ⟨V, hv, rfl⟩ := Finset.mem_image.mp hn
        exact ha V hv)
      refine ⟨z, mem_sInter.mpr fun V hv ↦ ?_⟩
      exact he V hv ▸ hz _ (Finset.mem_image_of_mem a hv)
    obtain ⟨u, hu⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty _ hf
    exact (h u).subset fun i hm ↦ hu (mem_image_of_mem _ hm)
  intro h u
  refine h _ fun J hj ↦ ?_
  have hm : (⋂ n ∈ (J : Set ℕ), s n) ∈ (u : Filter X) :=
    (biInter_mem J.finite_toSet).mpr fun n hn ↦ hj hn
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem hm
  exact ⟨z, fun n hn ↦ mem_iInter₂.mp hz n hn⟩

open scoped Classical in
/-- The incidence vector of one point. -/
noncomputable def incidence (s : ℕ → Set X) (z : X) (n : ℕ) : Bool := decide (z ∈ s n)

/-- The closure in Cantor space of the incidence vectors consists of
finite sets if and only if the incidence condition holds. -/
theorem compactIncidence_iff_closure :
    CompactIncidence s ↔ ∀ w ∈ closure (range (incidence s)), (decode w).Finite := by
  classical
  constructor
  · intro h w hw
    refine compactIncidence_iff_centered.mp h _ fun J hj ↦ ?_
    have hm : (⋂ n ∈ (J : Set ℕ), {u : ℕ → Bool | u n = true}) ∈ 𝓝 w := by
      refine (biInter_mem J.finite_toSet).mpr fun n hn ↦ ?_
      have ho : IsOpen {u : ℕ → Bool | u n = true} :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          (continuous_apply n : Continuous (fun u : ℕ → Bool ↦ u n))
      exact ho.mem_nhds (hj hn)
    obtain ⟨_, hz, z, rfl⟩ := mem_closure_iff_nhds.mp hw _ hm
    exact ⟨z, fun n hn ↦ of_decide_eq_true (mem_iInter₂.mp hz n hn)⟩
  intro h u
  let w (n : ℕ) := decide (s n ∈ u)
  have ht : Tendsto (incidence s) (u : Filter X) (𝓝 w) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    by_cases hn : s n ∈ u
    · filter_upwards [show s n ∈ (u : Filter X) from hn] with z hz
      simp only [incidence, hz, w, hn, decide_true]
    have hc : (s n)ᶜ ∈ (u : Filter X) := Ultrafilter.compl_mem_iff_notMem.mpr hn
    filter_upwards [hc] with z hz
    simp only [incidence, show z ∉ s n from hz, w, hn, decide_false]
  have he : {n | s n ∈ u} = decode w := by
    ext n
    exact decide_eq_true_iff.symm
  rw [he]
  exact h w (mem_closure_of_tendsto ht (Eventually.of_forall fun z ↦ mem_range_self z))

/-- Any bound depending on the individual row suffices, even if the
bounds are unbounded over all rows. -/
theorem RowBound.compactIncidence (h : RowBound g s) : CompactIncidence s := by
  apply compactIncidence_iff_centered.mpr
  intro I hi
  by_contra hin
  obtain ⟨n, hn⟩ := Set.Infinite.nonempty hin
  obtain ⟨J, hj, he⟩ := Set.Infinite.exists_subset_card_eq hin (g n + 1)
  obtain ⟨z, hz⟩ := hi (insert n J) (by
    rw [Finset.coe_insert]
    exact insert_subset hn hj)
  have hl := h n z (hz _ (Finset.mem_insert_self _ _)) J fun i hm ↦
    hz i (Finset.mem_insert_of_mem hm)
  exact (Nat.not_succ_le_self _) (he ▸ hl)

end TopologyByExample.Alpha
