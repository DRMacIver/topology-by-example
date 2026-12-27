/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# Core-compact spaces with unique sequential limits are strongly Choquet

Let `V (n + 1)` be way below `V n` for every `n`, where all `V n` are nonempty and open. A minimal
closed set `F` meeting all `V n` exists by Zorn's lemma, and any choice of points of `F ∩ V n`
converges to every point of `F`. If sequential limits are unique, then `F` is a single point, which
lies in all `V n`. So the second player wins the strong Choquet game by answering with open sets
way below the last move.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoreCompactGame

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem exists_subset_compl {c : Set (Set X)} (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    {ℱ : Set (Set X)} (hf : ℱ.Finite) : ℱ ⊆ compl '' c → ∃ F ∈ c, ⋃₀ ℱ ⊆ Fᶜ := by
  refine Set.Finite.induction_on
    (motive := fun ℱ _ ↦ ℱ ⊆ compl '' c → ∃ F ∈ c, ⋃₀ ℱ ⊆ Fᶜ) ℱ hf ?_ ?_
  · obtain ⟨F, hF⟩ := hne
    exact fun _ ↦ ⟨F, hF, by simp⟩
  · intro A ℱ _ _ ih h
    obtain ⟨F, hF, hs⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨G, hG, rfl⟩ := h (mem_insert _ _)
    obtain hFG | hGF := hc.total hF hG
    · exact ⟨F, hF, by
        rw [sUnion_insert]
        exact union_subset (compl_subset_compl.mpr hFG) hs⟩
    · exact ⟨G, hG, by
        rw [sUnion_insert]
        exact union_subset subset_rfl (hs.trans (compl_subset_compl.mpr hGF))⟩

private theorem exists_mem_all [UniqueSequentialLimitsSpace X] {V : ℕ → Set X}
    (hw : ∀ n, WayBelowOpen (V (n + 1)) (V n)) (hne : ∀ n, (V n).Nonempty) :
    ∃ x, ∀ n, x ∈ V n := by
  have hanti : Antitone V := antitone_nat_of_succ_le fun n ↦ (hw n).1
  obtain ⟨F, -, hF⟩ := zorn_superset_nonempty
    {F : Set X | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty} (by
      intro c hcS hc hcne
      refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
        fun F hF ↦ sInter_subset_of_mem hF⟩
      by_contra he
      obtain ⟨ℱ, hℱ, hfin, hcov⟩ := (hw n).2 (compl '' c)
        (by rintro _ ⟨F, hF, rfl⟩; exact (hcS hF).1.isOpen_compl)
        (fun x hx ↦ by
          by_contra hn
          refine he ⟨x, fun F hF ↦ ?_, hx⟩
          by_contra hxF
          exact hn ⟨Fᶜ, mem_image_of_mem _ hF, hxF⟩)
      obtain ⟨F, hF, hs⟩ := exists_subset_compl hc hcne hfin hℱ
      obtain ⟨x, hxF, hxV⟩ := (hcS hF).2 (n + 1)
      exact hs (hcov hxV) hxF) univ ⟨isClosed_univ, fun n ↦ by simpa using hne n⟩
  choose x hx using hF.prop.2
  have ht : ∀ y ∈ F, Tendsto x atTop (𝓝 y) := by
    intro y hy
    refine tendsto_nhds.mpr fun O hO hyO ↦ ?_
    by_contra hn
    have hS : F \ O ∈ {F : Set X | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty} := by
      refine ⟨hF.prop.1.sdiff hO, fun n ↦ ?_⟩
      by_contra he
      refine hn (mem_atTop_sets.mpr ⟨n, fun m hm ↦ ?_⟩)
      by_contra hxO
      exact he ⟨x m, ⟨(hx m).1, hxO⟩, hanti hm (hx m).2⟩
    exact (hF.le_of_le hS sdiff_subset hy).2 hyO
  exact ⟨x 0, fun n ↦ UniqueSequentialLimitsSpace.eq_of_tendsto (ht _ (hx n).1)
    (ht _ (hx 0).1) ▸ (hx n).2⟩

/-- A core-compact space with unique sequential limits is strongly Choquet. -/
theorem stronglyChoquet [CoreCompactSpace X] [UniqueSequentialLimitsSpace X] :
    StronglyChoquetSpace X := by
  have h : ∀ p : X × Set X, ∃ V : Set X, p.2 ∈ 𝓝 p.1 →
      IsOpen V ∧ p.1 ∈ V ∧ WayBelowOpen V (interior p.2) := by
    intro p
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨V, hV⟩ := CoreCompactSpace.exists_wayBelowOpen (interior p.2) isOpen_interior p.1
        (mem_interior_iff_mem_nhds.mpr hp)
      exact ⟨V, fun _ ↦ hV⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose V hV using h
  refine ⟨fun _ _ p ↦ V p, fun _ _ p hp ↦ ⟨(hV p hp).1.mem_nhds (hV p hp).2.1,
    (hV p hp).2.2.1.trans interior_subset⟩, fun p hp hs ↦ ?_⟩
  have hw : ∀ n, WayBelowOpen (V (p (n + 1))) (V (p n)) := by
    intro n
    have hi : interior (p (n + 1)).2 ⊆ V (p n) := interior_subset.trans (hs n)
    have hw := (hV _ (hp (n + 1))).2.2
    exact ⟨hw.1.trans hi, fun 𝒰 ho hc ↦ hw.2 𝒰 ho (hi.trans hc)⟩
  obtain ⟨x, hx⟩ := exists_mem_all (V := fun n ↦ V (p n)) hw fun n ↦ ⟨_, (hV _ (hp n)).2.1⟩
  exact ⟨x, fun n ↦ interior_subset ((hV _ (hp n)).2.2.1 (hx n))⟩

/-- No core-compact space with unique sequential limits fails to be strongly Choquet. -/
theorem op11282 : ¬ FrontierMined.RankedTriple0094 := by
  rintro ⟨X, _, _, hs, _⟩
  exact hs stronglyChoquet

end TopologyByExample.OpenProblems.Resolved.CoreCompactGame
