/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.UniversalGrid
public import TopologyByExample.Theorems.ScottGames.ScottGame.Batches
import all TopologyByExample.Theorems.PointGames

/-!
# Equivalence of the universal statements in ZFC

The countable cover principle implies countable character at winning
points. Conversely, any failed cover produces the closed families and
therefore a locally compact W Scott dcpo failing sobriety and Baireness.
Failure even at a single point of a core-compact Scott space is enough.
The counterexample need not be the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ScottGame

open SequentialScott.Tokens

/-- The assertion at individually winning points, even if the surrounding
space has no game hypothesis. -/
def PointCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [ScottTopologySpace X] [CoreCompactSpace X]
    (x : X), Batches.PointWin x → (𝓝 x).IsCountablyGenerated

/-- Countable character for the narrower class in the sobriety question. -/
def DcpoCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [LocallyCompactSpace X] [WSpace X], FirstCountableTopology X

theorem countable_at_of_covers
    {Y : Type*} [TopologicalSpace Y] [CoreCompactSpace Y]
    (h : ∀ (K U : Set Y), WayBelowOpen K U → IsOpen U →
      ∀ f : OmegaOne → Y, (∀ i, f i ∈ K) →
        ∃ z : ℕ → Y, (∀ n, z n ∈ U) ∧ ∀ i, ∃ n, SpecLE (z n) (f i))
    {x : Y} {u : Moves Y} (hw : TraceBases x u) : (𝓝 x).IsCountablyGenerated := by
  classical
  apply hw.of_small_traces
  intro f
  apply hw.countable_trace
  intro U hu
  have heq : #OmegaOne = #(OmegaOne × ℕ) := by simp [OmegaOne, Cardinal.mul_eq_left]
  obtain ⟨e⟩ := Cardinal.eq.mp heq
  obtain ⟨K, hK, hx, hk⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hu)
  let g (i : OmegaOne) := if f (e i) ∈ K then f (e i) else x
  have hg (i) : g i ∈ K := by unfold g; split <;> assumption
  obtain ⟨z, hz, he⟩ := h K _ hk isOpen_interior g hg
  refine ⟨K, hK.mem_nhds hx, z, fun n ↦ interior_subset (hz n), ?_⟩
  rintro _ ⟨hy, j, rfl⟩
  obtain ⟨i, rfl⟩ := e.surjective j
  simpa only [g, ite_eq_left hy] using he i

theorem countable_of_no_families (h : ¬Nonempty CoverFamilies)
    {Y : Type*} [TopologicalSpace Y] [ScottTopologySpace Y] [CoreCompactSpace Y]
    {x : Y} {u : Moves Y} (hw : TraceBases x u) : (𝓝 x).IsCountablyGenerated := by
  apply countable_at_of_covers _ hw
  intro K U hk hu f hf
  exact by_contra fun hn ↦ h (CoverFamilies.of_failure hk hu hf hn)

theorem point_of_cover (h : SmallCovers) : PointCharacter := by
  intro X _ _ _ x hx
  obtain ⟨u, hu⟩ := hx.trace
  exact countable_at_of_covers (h X) hu

theorem point_of_no_families (h : ¬Nonempty CoverFamilies) : PointCharacter := by
  intro X _ _ _ x hx
  obtain ⟨u, hu⟩ := hx.trace
  exact countable_of_no_families h hu

theorem first_of_point (h : PointCharacter) : CountableCharacter := by
  intro X _ _ _ _
  exact ⟨fun x ↦ h X x (WSpace.out x)⟩

theorem dcpo_of_first (h : CountableCharacter) : DcpoCharacter := by
  intro X _ _ _ _ _
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact h X

theorem sober_of_dcpo (h : DcpoCharacter) : Sobriety := by
  intro X _ _ _ _ _
  have := h X
  exact FirstCountableScott.soberSpace

theorem order_of_sober (h : Sobriety) : OrderSobriety := by
  intro X _ _ _ _ _ hd
  have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
  have : DSpace X := FirstCountableScott.dSpace hd
  exact h X

theorem increasing_of_first (h : CountableCharacter) : IncreasingChoice := by
  intro X _ _ _ _ G ho hd O hO hn
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have := h X
  exact FirstCountableScott.exists_chain G ho hd hO hn

/-- The supremum argument of FirstCountableScottSobriety needs only the
increasing choices, once they have been supplied. -/
theorem baire_of_increasing (h : IncreasingChoice) : Baire := by
  intro X _ _ _ _ _
  constructor
  intro G ho hd
  rw [dense_iff_inter_open]
  intro O hO hne
  obtain ⟨x, hx, hm, hs⟩ := h X G ho hd O hO hne
  have hle (i j : ℕ) (h : i ≤ j) : SpecLE (x i) (x j) := by
    induction h with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hs _)
  have hdir : DirectedOn SpecLE (range x) := directedOn_range.mpr fun i j ↦
    ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
  obtain ⟨z, hz, _⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty x) hdir
  exact ⟨z, specLE_iff_forall_isOpen.mp (hz.1 _ (mem_range_self 0)) _ hO hx,
    mem_iInter.mpr fun i ↦ specLE_iff_forall_isOpen.mp
      (hz.1 _ (mem_range_self i)) _ (ho i) (hm i)⟩

theorem no_families_of_order (h : OrderSobriety) : ¬Nonempty CoverFamilies := by
  rintro ⟨H⟩
  have he : specializationPreorder H.Space = (inferInstance : Preorder H.Space) :=
    Preorder.ext fun _ _ ↦ specializes_iff_mem_closure.trans spec_iff
  have : IsScott H.Space univ := by
    have hs := scottTopologySpace_iff_isScott.mp (inferInstance : ScottTopologySpace H.Space)
    rw [he] at hs
    exact hs
  have := H.win
  apply not_sober H.grid
  apply h H.Space
  intro D hn hd
  obtain ⟨s, hs⟩ := complete hn hd
  exact ⟨s, hs.lub⟩

theorem no_families_of_baire (h : Baire) : ¬Nonempty CoverFamilies := by
  rintro ⟨H⟩
  have := H.win
  exact not_baire H.grid (h H.Space)

theorem no_families_of_cover (h : SmallCovers) : ¬Nonempty CoverFamilies :=
  no_families_of_order (order_of_sober (sober_of_dcpo
    (dcpo_of_first (first_of_point (point_of_cover h)))))

/-- All equivalences here are between universal assertions. In particular
the argument does not infer first countability of an individual sober space. -/
theorem equivalences :
    (Sobriety ↔ PointCharacter) ∧ (Sobriety ↔ CountableCharacter) ∧
    (Sobriety ↔ DcpoCharacter) ∧ (Sobriety ↔ IncreasingChoice) ∧
    (Sobriety ↔ Baire) ∧ (Sobriety ↔ OrderSobriety) ∧
    (Sobriety ↔ SmallCovers) ∧ (Sobriety ↔ ¬Nonempty CoverFamilies) := by
  have so : Sobriety → ¬Nonempty CoverFamilies := no_families_of_order ∘ order_of_sober
  have sp : Sobriety → PointCharacter := point_of_no_families ∘ so
  have sc : Sobriety → CountableCharacter := first_of_point ∘ sp
  have cs : CountableCharacter → Sobriety := sober_of_dcpo ∘ dcpo_of_first
  have ns : (¬Nonempty CoverFamilies) → Sobriety := cs ∘ first_of_point ∘ point_of_no_families
  have bs : Baire → Sobriety := ns ∘ no_families_of_baire
  have si : Sobriety → IncreasingChoice := increasing_of_first ∘ sc
  exact ⟨⟨sp, cs ∘ first_of_point⟩, ⟨sc, cs⟩, ⟨dcpo_of_first ∘ sc, sober_of_dcpo⟩,
    ⟨si, bs ∘ baire_of_increasing⟩, ⟨baire_of_increasing ∘ si, bs⟩,
    ⟨order_of_sober, ns ∘ no_families_of_order⟩,
    ⟨fun h ↦ by_contra fun hn ↦ so h (CoverFamilies.of_not_small hn), ns ∘ no_families_of_cover⟩,
    ⟨so, ns⟩⟩

/-- Any bad winning point, even in a bigger ambient universe, gives
a nonsober locally compact W Scott dcpo in the base universe. -/
theorem bad_point {Y : Type*} [TopologicalSpace Y] [ScottTopologySpace Y] [CoreCompactSpace Y]
    {x : Y} (hw : Batches.PointWin x) (hc : ¬(𝓝 x).IsCountablyGenerated) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), DSpace Z ∧ ScottTopologySpace Z ∧
      LocallyCompactSpace Z ∧ WSpace Z ∧ ¬SoberSpace Z ∧ ¬BaireSpace Z ∧
      ∃ s : ℕ → Z, ∀ z, Tendsto s atTop (𝓝 z) := by
  obtain ⟨u, hu⟩ := hw.trace
  have hex : Nonempty CoverFamilies := by_contra fun h ↦ hc (countable_of_no_families h hu)
  obtain ⟨H⟩ := hex
  exact ⟨H.Space, inferInstance, inferInstance, inferInstance, inferInstance, H.win,
    not_sober _, not_baire _, peaks H.grid, all_limits⟩

end TopologyByExample.ScottGame
