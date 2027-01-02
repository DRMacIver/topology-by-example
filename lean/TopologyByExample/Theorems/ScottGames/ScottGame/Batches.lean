/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Reflection
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# How much can the neighbourhood player control in one go?

At one point of any space, a win against single replies is equivalent
to a win against arbitrary countable sets of replies. Even sets generated
from below by countably many of their points work. At every round consult
all histories of bounded length made from an initial segment of each
earlier list. The resulting play forces eventual inclusion of the *whole*
reply in each neighbourhood. Only the trace property is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Batches

variable {X : Type*} [TopologicalSpace X] {x : X} {P Q : Set X → Prop}

/-- A strategy reading the full history of set-valued replies. -/
abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → Set X) → Set X

/-- Legal play with replies of class P. -/
def Legal (P : Set X → Prop) (σ : Strategy X) (r : ℕ → Set X) :=
  ∀ n, P (r n) ∧ r n ⊆ σ n (fun i ↦ r i)

/-- The player can eventually keep the whole reply in each neighbourhood. -/
def Wins (x : X) (P : Set X → Prop) :=
  ∃ σ : Strategy X, (∀ n h, σ n h ∈ 𝓝 x) ∧
    ∀ r, Legal P σ r → ∀ V ∈ 𝓝 x, ∀ᶠ n in atTop, r n ⊆ V

/-- A priori weaker version requiring a single successful turn per neighbourhood. -/
def Hits (x : X) (P : Set X → Prop) :=
  ∃ σ : Strategy X, (∀ n h, σ n h ∈ 𝓝 x) ∧
    ∀ r, Legal P σ r → ∀ V ∈ 𝓝 x, ∃ n, r n ⊆ V

/-- The usual neighbourhood game at just one point. -/
def PointWin (x : X) :=
  ∃ u : Moves X, (∀ n h, u n h ∈ 𝓝 x) ∧
    ∀ z : ℕ → X, (∀ n, z n ∈ u n (fun i ↦ z i)) → Tendsto z atTop (𝓝 x)

/-- A countable subset generates the reply by taking upper cones inside it. -/
def Generated (D : Set X) := ∃ A ⊆ D, A.Countable ∧ D ⊆ saturation A

theorem countable_generated {D : Set X} (h : D.Countable) : Generated D :=
  ⟨D, Subset.rfl, h, subset_saturation D⟩

theorem Wins.hits (h : Wins x P) : Hits x P := by
  obtain ⟨σ, hu, hw⟩ := h
  exact ⟨σ, hu, fun r hr V hv ↦ (hw r hr V hv).exists⟩

theorem Wins.mono (h : Wins x P) (hq : ∀ D, Q D → P D) : Wins x Q := by
  obtain ⟨σ, hu, hw⟩ := h
  exact ⟨σ, hu, fun r hr ↦ hw r fun n ↦ ⟨hq _ (hr n).1, (hr n).2⟩⟩

theorem Hits.trace (h : Hits x P) (hp : ∀ y, P {y}) : ∃ u : Moves X, TraceBases x u := by
  obtain ⟨σ, hu, hw⟩ := h
  let u : Moves X := fun n a ↦ σ n (fun i ↦ {a i})
  refine ⟨u, traceBases_of_hits (fun n a ↦ hu _ _) ?_⟩
  intro z hz V hv
  obtain ⟨n, hn⟩ := hw (fun n ↦ {z n}) (fun n ↦ ⟨hp _, singleton_subset_iff.mpr (hz n)⟩) V hv
  exact ⟨n, hn (mem_singleton _)⟩

theorem PointWin.trace (h : PointWin x) : ∃ u : Moves X, TraceBases x u := by
  obtain ⟨u, hu, hw⟩ := h
  exact ⟨u, traceBases_of_winning hu hw⟩

private theorem lists (x : X) :
    ∃ e : Set X → ℕ → X, ∀ D, Generated D →
      (∀ n, e D n ∈ insert x D) ∧ D ⊆ saturation (range (e D)) := by
  have step (D : Set X) : ∃ f : ℕ → X, Generated D →
      (∀ n, f n ∈ insert x D) ∧ D ⊆ saturation (range f) := by
    by_cases h : Generated D
    · obtain ⟨A, ha, hc, hs⟩ := h
      obtain ⟨f, hf⟩ := (hc.insert x).exists_eq_range (insert_nonempty _ _)
      refine ⟨f, fun _ ↦ ⟨fun n ↦ insert_subset_insert ha (hf.symm ▸ mem_range_self n), ?_⟩⟩
      intro y hy
      obtain ⟨a, h, hle⟩ := mem_saturation_iff.mp (hs hy)
      exact mem_saturation_iff.mpr ⟨a, hf ▸ mem_insert_of_mem x h, hle⟩
    exact ⟨fun _ ↦ x, fun he ↦ (h he).elim⟩
  exact Classical.axiomOfChoice step

/-- Use all histories of length at most n from the first n entries
of each of the n reply lists received so far. -/
def together (u : Moves X) (e : Set X → ℕ → X) : Strategy X :=
  fun n h ↦ ⋂ k : Fin (n + 1), ⋂ a : Fin k.val → Fin n × Fin n,
    u k.val fun i ↦ e (h (a i).1) (a i).2

theorem together_mem {u : Moves X} (hu : TraceBases x u) (e : Set X → ℕ → X) (n a) :
    together u e n a ∈ 𝓝 x :=
  iInter_mem.mpr fun _ ↦ iInter_mem.mpr fun _ ↦ hu.mem _ _

omit [TopologicalSpace X] in
private theorem eventually_plays (u : Moves X) (e : Set X → ℕ → X) (r : ℕ → Set X)
    (z : ℕ × ℕ → X) (hz : ∀ p, z p = e (r p.1) p.2) (h : Hist (range z)) :
    ∀ᶠ n in atTop, together u e n (fun i ↦ r i) ⊆ playAt u h := by
  choose b hb using fun i ↦ (h.2 i).property
  have ht : ∀ᶠ n in atTop, ∀ i, (b i).1 < n ∧ (b i).2 < n :=
    eventually_all.mpr fun i ↦ (eventually_gt_atTop _).and (eventually_gt_atTop _)
  filter_upwards [ht, eventually_ge_atTop h.1] with n hn hle
  let a (i : Fin h.1) : Fin n × Fin n := (⟨_, (hn i).1⟩, ⟨_, (hn i).2⟩)
  intro y hy
  have he : (fun i ↦ e (r (a i).1) (a i).2) = Subtype.val ∘ h.2 :=
    funext fun i ↦ (hz (b i)).symm.trans (hb i)
  change y ∈ u h.1 (Subtype.val ∘ h.2)
  rw [← he]
  exact (mem_iInter.mp (mem_iInter.mp hy (⟨h.1, Nat.lt_succ_of_le hle⟩ : Fin (n + 1))) a :
    y ∈ u h.1 (fun i ↦ e (r (a i).1) (a i).2))

/-- A trace basis suffices to handle countably generated replies. -/
theorem wins_generated {u : Moves X} (hu : TraceBases x u) : Wins x Generated := by
  obtain ⟨e, he⟩ := lists x
  refine ⟨together u e, together_mem hu e, ?_⟩
  intro r hr V hv
  let z : ℕ × ℕ → X := fun p ↦ e (r p.1) p.2
  obtain ⟨h, hh⟩ := hu.refines (range z) (interior V)
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hv))
  filter_upwards [eventually_plays u e r z (fun _ ↦ rfl) h] with n hn
  intro y hy
  obtain ⟨w, ⟨i, rfl⟩, hw⟩ := mem_saturation_iff.mp ((he _ (hr n).1).2 hy)
  have hm : e (r n) i ∈ together u e n (fun j ↦ r j) := by
    rcases (he _ (hr n).1).1 i with h | h
    · exact h.symm ▸ mem_of_mem_nhds (together_mem hu e n (fun j ↦ r j))
    exact (hr n).2 h
  exact interior_subset (specLE_iff_forall_isOpen.mp hw _ isOpen_interior
    (hh ⟨hn hm, mem_range.mpr ⟨(n, i), rfl⟩⟩))

theorem Wins.point (h : Wins x P) (hp : ∀ y, P {y}) : PointWin x := by
  obtain ⟨σ, hu, hw⟩ := h
  refine ⟨fun n a ↦ σ n (fun i ↦ {a i}), fun _ _ ↦ hu _ _, ?_⟩
  intro z hz V hv
  exact (hw (fun n ↦ {z n}) (fun n ↦ ⟨hp _, singleton_subset_iff.mpr (hz n)⟩) V hv).mono
    fun _ hn ↦ hn (mem_singleton _)

theorem point_iff_trace : PointWin x ↔ ∃ u : Moves X, TraceBases x u :=
  ⟨PointWin.trace, by
    rintro ⟨u, hu⟩
    exact (wins_generated hu).point fun y ↦ countable_generated (countable_singleton y)⟩

theorem point_iff_generated : PointWin x ↔ Wins x Generated := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.point fun y ↦ countable_generated (countable_singleton y)⟩
  obtain ⟨_, hu⟩ := h.trace
  exact wins_generated hu

theorem point_iff_countable : PointWin x ↔ Wins x Set.Countable :=
  ⟨fun h ↦ (point_iff_generated.mp h).mono fun _ ↦ countable_generated,
    fun h ↦ h.point countable_singleton⟩

theorem point_iff_hits : PointWin x ↔ Hits x Set.Countable :=
  ⟨fun h ↦ (point_iff_countable.mp h).hits,
    fun h ↦ point_iff_trace.mpr (h.trace countable_singleton)⟩

theorem w_iff_countable : WSpace X ↔ ∀ x : X, Wins x Set.Countable :=
  ⟨fun h x ↦ point_iff_countable.mp (h.out x), fun h ↦ ⟨fun x ↦ point_iff_countable.mpr (h x)⟩⟩

end TopologyByExample.ScottGame.Batches
