/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongFrechetUrysohn

/-!
# Ultrafilters for strong Fréchet selection

Extend a decreasing sequence at a common closure point to an ultrafilter
converging to the point. From a countable family belonging to this
ultrafilter one can diagonalise by taking finite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StronglyFrechetUrysohn

variable {X : Type*} [TopologicalSpace X] {A : ℕ → Set X} {x : X}

/-- A common closure point of decreasing sets is the limit of an
ultrafilter containing all of them. -/
theorem ultrafilter_rows (hd : Antitone A) (hx : ∀ n, x ∈ closure (A n)) :
    ∃ p : Ultrafilter X, (p : Filter X) ≤ 𝓝 x ∧ ∀ n, A n ∈ p := by
  have hm : Antitone fun n ↦ 𝓝[A n] x := fun _ _ h ↦ nhdsWithin_mono x (hd h)
  have : NeBot (⨅ n, 𝓝[A n] x) :=
    iInf_neBot_of_directed' hm.directed_ge fun n ↦ mem_closure_iff_nhdsWithin_neBot.mp (hx n)
  let p := Ultrafilter.of (⨅ n, 𝓝[A n] x)
  have hp (n : ℕ) : (p : Filter X) ≤ 𝓝[A n] x :=
    (Ultrafilter.of_le _).trans (iInf_le _ n)
  exact ⟨p, (hp 0).trans nhdsWithin_le_nhds, fun n ↦ hp n self_mem_nhdsWithin⟩

omit [TopologicalSpace X] in
/-- Simultaneously satisfy countably many eventual membership conditions. -/
theorem select_countable {p : Ultrafilter X} (ha : ∀ n, A n ∈ p)
    {S : Set (Set X)} (hc : S.Countable) (hs : ∀ U ∈ S, U ∈ p) :
    ∃ f : ℕ → X, (∀ n, f n ∈ A n) ∧ ∀ U ∈ S, ∀ᶠ n in atTop, f n ∈ U := by
  obtain ⟨V, hv⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hm (i : ℕ) : V i ∈ p := by
    have h : V i ∈ insert univ S := hv.symm ▸ mem_range_self i
    rcases h with h | h
    · rw [h]
      exact univ_mem
    exact hs _ h
  have he (n : ℕ) : ∃ y ∈ A n, ∀ i ≤ n, y ∈ V i := by
    have hd : ∀ᶠ y in (p : Filter X), ∀ i ∈ Iic n, y ∈ V i :=
      (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ hm i
    exact (Eventually.and (show ∀ᶠ y in (p : Filter X), y ∈ A n from ha n) hd).exists
  choose f hf hg using he
  refine ⟨f, hf, fun U hu ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (show U ∈ range V by rw [← hv]; exact Or.inr hu)
  exact (eventually_ge_atTop i).mono fun n hn ↦ hg n i hn

end TopologyByExample.StronglyFrechetUrysohn
