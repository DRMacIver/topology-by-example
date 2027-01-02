/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Scott

/-!
# Winning the neighbourhood game

The statement of the game is the field of TopologyByExample.WSpace,
inlined to keep these imports small. The final implication follows the
play argument in TopologyByExample.Theorems.PointGames.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequentialScott

open He HeDcpo

/-- Gruenhage's neighbourhood player can force convergence. -/
def Wins (Y : Type) [TopologicalSpace Y] :=
  ∀ x : Y, ∃ U : (n : ℕ) → (Fin n → Y) → Set Y,
    (∀ n h, U n h ∈ 𝓝 x) ∧
    ∀ s : ℕ → Y, (∀ n, s n ∈ U n (fun i ↦ s i)) → Tendsto s atTop (𝓝 x)

variable {X : Set HeDcpo}

/-- At time n list the first n successors of each previous point and avoid
all their principal ideals, except when they contain the target. -/
theorem Selected.wins (sel : Selected X) : Wins X := by
  classical
  intro x
  choose e he using fun y : X ↦ (sel.cone_countable y.property).exists_eq_range nonempty_Ici
  obtain ⟨t, _, ht, hl⟩ := exists_seq_strictMono_tendsto x.val.ht
  let avoid (n : ℕ) (h : Fin n → X) := (Finset.univ.biUnion fun i : Fin n ↦
    (Finset.range n).image (e (h i))).filter (fun w ↦ ¬x.val ≤ w)
  refine ⟨fun n h ↦ Subtype.val ⁻¹' W (t n) (avoid n h), ?_, ?_⟩
  · intro n h
    exact ((open_W _ _).preimage continuous_subtypeVal).mem_nhds
      (show x.val ∈ W (t n) (avoid n h) from
        ⟨ht n, fun _ hw ↦ (Finset.mem_filter.mp hw).2⟩)
  intro s hs
  apply IsEmbedding.subtypeVal.isInducing.tendsto_nhds_iff.mpr
  intro V hv
  obtain ⟨r, F, ⟨hr, hF⟩, hsub⟩ := refine_nhds hv
  have ha (w) (hw : w ∈ F) : ∀ᶠ n in atTop, ¬(s n).val ≤ w := by
    by_cases h : ∃ i, (s i).val ≤ w
    · obtain ⟨i, hi⟩ := h
      obtain ⟨j, rfl⟩ := (he _ ▸ hi : w ∈ range (e (s i)))
      filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with n hin hjn
      apply (hs n).2
      apply Finset.mem_filter.mpr
      exact ⟨Finset.mem_biUnion.mpr ⟨⟨i, hin⟩, Finset.mem_univ _,
        Finset.mem_image_of_mem _ (Finset.mem_range.mpr hjn)⟩, hF _ hw⟩
    exact Eventually.of_forall fun i hi ↦ h ⟨i, hi⟩
  change ∀ᶠ n in atTop, (s n).val ∈ V
  filter_upwards [(tendsto_order.mp hl).1 r hr,
    (eventually_all_finite F.finite_toSet).mpr ha] with n hn hn'
  exact hsub ⟨hn.trans (hs n).1, hn'⟩

theorem Wins.frechet {Y : Type} [TopologicalSpace Y] (h : Wins Y) :
    FrechetUrysohnSpace Y := by
  constructor
  intro D x hx
  obtain ⟨U, hu, hw⟩ := h x
  choose f hf using fun n t ↦ mem_closure_iff_nhds.mp hx _ (hu n t)
  let F (n : ℕ) (a : ∀ i < n, Y) := f n fun i ↦ a i i.isLt
  let s := Nat.lt_wfRel.wf.fix F
  have he (n) : s n = f n (fun i ↦ s i) := WellFounded.fix_eq _ _ _
  have hplay (n) : s n ∈ U n (fun i ↦ s i) ∩ D := by
    rw [he]
    exact hf _ _
  exact ⟨s, fun n ↦ (hplay n).2, hw s fun n ↦ (hplay n).1⟩

theorem Selected.sequential (sel : Selected X) : SequentialSpace X := by
  let := sel.wins.frechet
  infer_instance

end TopologyByExample.SequentialScott
