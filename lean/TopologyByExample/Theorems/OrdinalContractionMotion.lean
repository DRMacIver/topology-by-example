/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContraction
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Finding the first moving time

At the first exit from the initial closed set, every trajectory still lies on
the same side of every clopen cut. We approach this time through a countable
dense set so that a single refinement can handle all the trajectories.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nullhomotopy of an embedding. -/
structure Collapse (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- All the trajectories. -/
  run : I × X → Y
  /-- Joint continuity. -/
  cont : Continuous run
  /-- Start at an embedding. -/
  start : IsEmbedding fun x ↦ run (0, x)
  /-- End at a point. -/
  finish : ∀ x y, run (1, x) = run (1, y)

namespace Collapse

variable (H : Collapse X Y) {T : Tower X} (Z : T.Stage)

/-- Evaluation at a given time. -/
def atTime (t : I) (x : X) : Y := H.run (t, x)

theorem continuous_atTime (t : I) : Continuous (H.atTime t) :=
  H.cont.comp (continuous_const.prodMk continuous_id)

theorem continuous_path (x : X) : Continuous (fun t ↦ H.atTime t x) :=
  H.cont.comp (continuous_id.prodMk continuous_const)

/-- Times at which at least one retained point leaves the closed set spanned by the
initial image of the filtration. -/
def exits : Set I := {t | ∃ x ∈ Z.set, x ∈ T.base ∧
  H.atTime t x ∉ closure (H.atTime 0 '' T.base)}

theorem exits_open : IsOpen (H.exits Z) := by
  refine isOpen_iff_mem_nhds.2 fun t ⟨x, hx, hb, he⟩ ↦ ?_
  have hmem : (closure (H.atTime 0 '' T.base))ᶜ ∈ 𝓝 (H.atTime t x) :=
    isClosed_closure.isOpen_compl.mem_nhds he
  exact mem_of_superset ((H.continuous_path x).continuousAt.preimage_mem_nhds hmem)
    fun _ h ↦ ⟨x, hx, hb, h⟩

theorem zero_notMem_exits : (0 : I) ∉ H.exits Z := by
  rintro ⟨x, -, hb, he⟩
  exact he (subset_closure (mem_image_of_mem _ hb))

theorem disjoint (i : OmegaOne) :
    Disjoint (H.atTime 0 '' T.part i) (closure (H.atTime 0 '' (T.base \ T.part i))) := by
  refine disjoint_left.2 ?_
  rintro _ ⟨x, hx, rfl⟩ he
  apply disjoint_left.1 (T.sep i) hx
  rw [H.start.closure_eq_preimage_closure_image]
  exact he

variable [T2Space Y]

/-- No trajectory can cross a cut while staying in the initial closed set. -/
theorem keep {s : I} (hs : ∀ t ≤ s, t ∉ H.exits Z) {x : X} (hx : x ∈ Z.set)
    (hb : x ∈ T.base) (i : OmegaOne) : H.atTime s x ∈ H.atTime 0 '' T.part i ↔
      x ∈ T.part i := by
  let A := H.atTime 0 '' T.part i
  let B := closure (H.atTime 0 '' (T.base \ T.part i))
  have hd : Disjoint A B := H.disjoint i
  have ha : IsClosed A := ((T.compact i).image (H.continuous_atTime 0)).isClosed
  have hc : closure (H.atTime 0 '' T.base) ⊆ A ∪ B := by
    refine closure_minimal ?_ (ha.union isClosed_closure)
    rintro _ ⟨u, hu, rfl⟩
    by_cases ht : u ∈ T.part i
    · exact Or.inl (mem_image_of_mem _ ht)
    · exact Or.inr (subset_closure (mem_image_of_mem _ ⟨hu, ht⟩))
  let p := fun t ↦ H.atTime t x
  have hp : IsPreconnected (p '' Iic s) :=
    isPreconnected_Iic.image p (H.continuous_path x).continuousOn
  have hcov : p '' Iic s ⊆ A ∪ B := by
    rintro _ ⟨t, ht, rfl⟩
    exact hc (Classical.byContradiction fun hm ↦ hs t ht ⟨x, hx, hb, hm⟩)
  have he : p '' Iic s ∩ (A ∩ B) = ∅ := by rw [disjoint_iff_inter_eq_empty.mp hd, inter_empty]
  have h₀ : H.atTime 0 x ∈ p '' Iic s := ⟨0, mem_Iic.mpr unitInterval.nonneg', rfl⟩
  have h₁ : H.atTime s x ∈ p '' Iic s := mem_image_of_mem _ self_mem_Iic
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp hp A B ha isClosed_closure hcov he with
    h | h
  · obtain ⟨y, hy, heq⟩ := h h₀
    exact iff_of_true (h h₁) (H.start.injective heq ▸ hy)
  · exact iff_of_false (fun hm ↦ disjoint_left.1 hd hm (h h₁))
      fun hm ↦ disjoint_left.1 hd (mem_image_of_mem _ hm) (h h₀)

theorem exits_nonempty : (H.exits Z).Nonempty := by
  by_contra hn
  have hs (t : I) (_ : t ≤ 1) : t ∉ H.exits Z := fun h ↦ hn ⟨t, h⟩
  obtain ⟨x, hx, hb, -⟩ := Z.large ⊥
  obtain ⟨i, hi⟩ := mem_iUnion.mp hb
  obtain ⟨y, hy, hb', hyi⟩ := Z.large i
  apply hyi
  apply (H.keep Z hs hy hb' i).mp
  rw [show H.atTime 1 y = H.atTime 1 x from H.finish y x]
  exact (H.keep Z hs hx hb i).mpr hi

/-- Approach the first exit through any prescribed dense set of times. -/
theorem first_exit (d : ℕ → I) (hd : DenseRange d) :
    ∃ (s : I) (u : ℕ → I), Tendsto u atTop (𝓝 s) ∧
      (∀ n, u n ∈ H.exits Z ∩ range d) ∧ ∀ t ≤ s, t ∉ H.exits Z := by
  let s := sInf (H.exits Z)
  have he : s ∈ closure (H.exits Z ∩ range d) := by
    apply closure_minimal (t := closure (H.exits Z ∩ range d)) _ isClosed_closure
      (sInf_mem_closure (H.exits_nonempty Z))
    exact fun t ht ↦ (H.exits_open Z).inter_closure ⟨ht, hd t⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp he
  refine ⟨s, u, ht, hu, ?_⟩
  intro t hts hm
  have hst : s ≤ t := sInf_le hm
  obtain rfl := le_antisymm hts hst
  have hne : s ≠ 0 := fun h ↦ H.zero_notMem_exits Z (h ▸ hm)
  have : NeBot (𝓝[<] s) :=
    nhdsLT_neBot_of_exists_lt ⟨0, unitInterval.pos_iff_ne_zero.mpr hne⟩
  obtain ⟨r, hrt, hr⟩ := Filter.nonempty_of_mem
    (inter_mem_nhdsWithin (Iio s) ((H.exits_open Z).mem_nhds hm))
  exact (show r < s from hrt).not_ge (sInf_le hr)

end Collapse

end TopologyByExample.OrdinalContraction
