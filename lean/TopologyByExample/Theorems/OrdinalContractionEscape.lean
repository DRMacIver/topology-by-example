/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionMotion

/-!
# Thinning the filtration twice

The first refinement synchronizes the times at which trajectories leave the
initial closed set. The second rules out extraneous accumulation at a retained
position for each of those times separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

open scoped unitInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {T : Tower X} (H : Collapse X Y)

/-- Choose unboundedly many points whose trajectories leave the initial closed
set simultaneously at a sequence of times approaching the first exit. -/
structure Escape (T : Tower X) (H : Collapse X Y) where
  /-- The closed set of retained points. -/
  Z : T.Stage
  /-- The first exit time. -/
  s : I
  /-- The approximating times. -/
  u : ℕ → I
  /-- The times converge to the first exit. -/
  tends : Tendsto u atTop (𝓝 s)
  /-- Each cut still separates the trajectories at the first exit. -/
  keep : ∀ x ∈ Z.set, x ∈ T.base → ∀ i, H.atTime s x ∈ H.atTime 0 '' T.part i ↔
    x ∈ T.part i
  /-- Each chosen time moves all retained points outside the initial closed set. -/
  miss : ∀ n, ∀ x ∈ Z.set, x ∈ T.base →
    H.atTime (u n) x ∉ closure (H.atTime 0 '' T.base)

/-- The first thinning. Decide each time in a countable dense set by taking
a closed preimage or discarding an initial section. -/
theorem exists_escape [T2Space X] [T2Space Y] (T : Tower X) : Nonempty (Escape T H) := by
  obtain ⟨d, hd⟩ := exists_dense_seq I
  let A := fun n ↦ H.atTime (d n) ⁻¹' closure (H.atTime 0 '' T.base)
  let P := fun n (V : Set X) ↦ V ⊆ A n ∨ ∀ x ∈ V, x ∈ T.base → x ∉ A n
  have step (n) (W : T.Stage) (_ : W.set ⊆ T.full.set) :
      ∃ V : T.Stage, V.set ⊆ W.set ∧ P n V.set := by
    by_cases h : T.Large (W.set ∩ A n)
    · exact ⟨⟨_, W.closed.inter (isClosed_closure.preimage (H.continuous_atTime _)), h⟩,
        inter_subset_left, Or.inl inter_subset_right⟩
    obtain ⟨i, hi⟩ := Tower.not_large_iff.mp h
    exact ⟨W.cut i, inter_subset_left, Or.inr fun x hx hb hm ↦
      T.tail_not_mem hx.2 (hi x ⟨hx.1, hm⟩ hb)⟩
  obtain ⟨Z, -, hZ⟩ := T.full.refine P step
  obtain ⟨s, u, ht, hu, hs⟩ := H.first_exit Z d hd
  refine ⟨⟨Z, s, u, ht, fun _ ↦ H.keep Z hs, ?_⟩⟩
  intro n x hx hb
  obtain ⟨he, k, hk⟩ := hu n
  rw [← hk] at he ⊢
  obtain ⟨V, hV, h⟩ := hZ k
  rcases h with h | h
  · obtain ⟨y, hy, -, hny⟩ := he
    exact (hny (h (hV hy))).elim
  · exact h x (hV hx) hb

namespace Escape

variable {H : Collapse X Y} (E : Escape T H)

/-- The position at the first exit. -/
def b (x : X) : Y := H.atTime E.s x

/-- Positions at the selected times. -/
def g (n : ℕ) (x : X) : Y := H.atTime (E.u n) x

theorem cont_g (n : ℕ) : Continuous (E.g n) := H.continuous_atTime _

theorem limit (x : X) : Tendsto (fun n ↦ E.g n x) atTop (𝓝 (E.b x)) :=
  (H.continuous_path x).continuousAt.tendsto.comp E.tends

theorem b_mem {x : X} (hx : x ∈ E.Z.set) (hb : x ∈ T.base) :
    E.b x ∈ H.atTime 0 '' T.base := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hb
  exact image_mono (T.part_subset i) ((E.keep x hx hb i).mpr hi)

theorem b_late {x : X} (hx : x ∈ E.Z.set) (hb : x ∈ T.base) {i : OmegaOne}
    (hn : x ∉ T.part i) : E.b x ∈ H.atTime 0 '' (T.base \ T.part i) := by
  obtain ⟨z, hz, he⟩ := E.b_mem hx hb
  exact ⟨z, ⟨hz, fun h ↦ hn ((E.keep x hx hb i).mp ⟨z, h, he⟩)⟩, he⟩

/-- Every retained position has a closed neighbourhood disjoint from a final segment. -/
theorem early_nhds [RegularSpace Y] {x : X} (hx : x ∈ E.Z.set) (hb : x ∈ T.base) :
    ∃ (i : OmegaOne) (D : Set Y), D ∈ 𝓝 (E.b x) ∧ IsClosed D ∧
      Disjoint D (H.atTime 0 '' (T.base \ T.part i)) := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hb
  have ho := (isClosed_closure (s := H.atTime 0 '' (T.base \ T.part i))).isOpen_compl
  have hm := ho.mem_nhds (x := E.b x) (show E.b x ∉ closure _ from
    fun h ↦ disjoint_left.1 (H.disjoint i) ((E.keep x hx hb i).mpr hi) h)
  obtain ⟨D, hD, hc, hs⟩ := exists_mem_nhds_isClosed_subset hm
  exact ⟨i, D, hD, hc, disjoint_left.2 fun _ hd hy ↦ hs hd (subset_closure hy)⟩

/-- After a second thinning, each individual selected time avoids a neighbourhood
of each retained position. If a bounded target neighbourhood attracts unboundedly
many points, restrict to those preimages. Otherwise all relevant preimages fit in
one compact section. -/
theorem individual [T2Space X] [RegularSpace Y] [T2Space Y] :
    ∃ W : T.Stage, W.set ⊆ E.Z.set ∧ ∀ n, ∀ x ∈ W.set, x ∈ T.base →
      E.b x ∉ closure (E.g n '' (W.set ∩ T.base)) := by
  let P := fun n (D : Set X) ↦ ∀ x ∈ D, x ∈ T.base →
    E.b x ∉ closure (E.g n '' (D ∩ T.base))
  have step (n) (V : T.Stage) (hV : V.set ⊆ E.Z.set) :
      ∃ W : T.Stage, W.set ⊆ V.set ∧ P n W.set := by
    by_cases h : ∃ (i : OmegaOne) (D : Set Y), IsClosed D ∧
        Disjoint D (H.atTime 0 '' (T.base \ T.part i)) ∧
          T.Large (V.set ∩ E.g n ⁻¹' D)
    · obtain ⟨i, D, hc, hd, h⟩ := h
      let Q : T.Stage := ⟨_, V.closed.inter (hc.preimage (E.cont_g n)), h⟩
      refine ⟨Q.cut i, fun _ hy ↦ hy.1.1, ?_⟩
      intro x hx hb he
      have hs : E.g n '' ((Q.cut i).set ∩ T.base) ⊆ D := by
        rintro _ ⟨_, hy, rfl⟩
        exact hy.1.1.2
      exact disjoint_left.1 hd (closure_minimal hs hc he)
        (E.b_late (hV hx.1.1) hb (T.tail_not_mem hx.2))
    refine ⟨V, Subset.rfl, ?_⟩
    intro x hx hb he
    obtain ⟨i, D, hD, hc, hd⟩ := E.early_nhds (hV hx) hb
    obtain ⟨j, hj⟩ := Tower.not_large_iff.mp
      (show ¬T.Large (V.set ∩ E.g n ⁻¹' D) from fun hl ↦ h ⟨i, D, hc, hd, hl⟩)
    have hs : interior D ∩ E.g n '' (V.set ∩ T.base) ⊆ E.g n '' (V.set ∩ T.part j) := by
      rintro _ ⟨hm, y, hy, rfl⟩
      have hh : E.g n y ∈ D := interior_subset hm
      exact ⟨y, ⟨hy.1, hj y ⟨hy.1, hh⟩ hy.2⟩, rfl⟩
    have hk := (((T.compact j).inter_left V.closed).image (E.cont_g n)).isClosed
    obtain ⟨y, hy, hyx⟩ := closure_minimal hs hk
      (isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.mpr hD, he⟩)
    apply E.miss n y (hV hy.1) (T.part_subset j hy.2)
    change E.g n y ∈ _
    rw [hyx]
    exact subset_closure (E.b_mem (hV hx) hb)
  obtain ⟨W, hw, hs⟩ := E.Z.refine P step
  refine ⟨W, hw, fun n x hx hb he ↦ ?_⟩
  obtain ⟨V, hV, hp⟩ := hs n
  exact hp x (hV hx) hb (closure_mono (image_mono (inter_subset_inter_left _ hV)) he)

end Escape

end TopologyByExample.OrdinalContraction
