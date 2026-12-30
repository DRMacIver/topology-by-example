/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionSelection
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Separating the marks from the swept limit points

Complete normality separates two sets: the positions of the marked points and
the sweep of the limit points. Pulling back the separation gives a countable
closed cover of the marks missing all the limit points, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {T : Tower X} {H : Collapse X Y}

namespace Escape

variable {E : Escape T H} {R : E.Ready} (f : OmegaOne → Mark R)

/-- These points lie either before each marked position or in its continuation set.
Every cluster point of a sequence of distinct marks belongs here. -/
def limits : Set X := {x | x ∈ E.Z.set ∧ x ∈ T.base ∧
  ∀ i, x ∈ T.part (f i).cut ∪ (f i).next.set}

theorem away : Disjoint (E.sweep (limits f)) (closure (range fun i ↦ E.b (f i).x)) := by
  have hs : (range fun i ↦ E.b (f i).x) ⊆ H.atTime 0 '' T.base := by
    rintro _ ⟨i, rfl⟩
    exact E.b_mem (R.sub (f i).mem) (f i).low
  refine disjoint_left.2 fun y hy he ↦ ?_
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 hy
  exact E.miss n x hx.1 hx.2.1 (closure_mono hs he)

/-- For one mark, the initial piece is controlled by a compact image, and the
remaining sweep is controlled by the choice of the continuation set. -/
theorem away_closure [T2Space Y] (i : OmegaOne) : E.b (f i).x ∉ closure (E.sweep (limits f)) := by
  let D := E.Z.set ∩ T.part (f i).cut
  let K := H.run '' (insert E.s (range E.u) ×ˢ D)
  have hc : IsClosed K :=
    ((E.tends.isCompact_insert_range.prod
      ((T.compact _).inter_left E.Z.closed)).image H.cont).isClosed
  have hnot : E.b (f i).x ∉ K := by
    rintro ⟨⟨t, z⟩, ⟨ht, hz, hm⟩, hp⟩
    have hb := T.part_subset _ hm
    rcases ht with rfl | ⟨n, rfl⟩
    · apply (f i).late
      apply (E.keep _ (R.sub (f i).mem) (f i).low _).mp
      change E.b (f i).x ∈ _
      rw [← hp]
      exact (E.keep _ hz hb _).mpr hm
    · apply E.miss n z hz hb
      change H.run (E.u n, z) ∈ _
      rw [hp]
      exact subset_closure (E.b_mem (R.sub (f i).mem) (f i).low)
  have hs : E.sweep (limits f) ⊆ K ∪ E.sweep ((f i).next.set ∩ T.base) := by
    intro y hy
    obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.1 hy
    rcases hz.2.2 i with h | h
    · exact Or.inl ⟨(E.u n, z), ⟨Or.inr (mem_range_self n), hz.1, h⟩, rfl⟩
    · exact Or.inr (mem_iUnion.2 ⟨n, z, ⟨h, hz.2.1⟩, rfl⟩)
  intro he
  have hu := closure_mono hs he
  rw [closure_union, hc.closure_eq] at hu
  exact hu.elim hnot (f i).avoids

/-- Any countable family of closed sets covering the marks reaches a limit
point. An infinite subfamily of marks with one common index is enough. -/
theorem hit_limit [T2Space X] (hf : ∀ i j, i < j → (f i).Before (f j))
    (D : ℕ → Set X) (hc : ∀ m, IsClosed (D m)) (hd : ∀ i, ∃ m, (f i).x ∈ D m) :
    ∃ m, ∃ z ∈ limits f, z ∈ D m := by
  choose k hk using hd
  obtain ⟨m, hm⟩ := Cardinal.exists_infinite_fiber k (by
    rw [Cardinal.mk_nat]
    exact Cardinal.aleph0_lt_mk)
  let a := Infinite.natEmbedding (k ⁻¹' {m})
  let j : ℕ → OmegaOne := fun n ↦ (a n).val
  let p : ℕ → X := fun n ↦ (f (j n)).x
  have hij : Injective j := Subtype.val_injective.comp a.injective
  choose d hd' using fun n ↦ mem_iUnion.mp (f (j n)).low
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range d)
  obtain ⟨z, hz, ht⟩ := (T.compact b).exists_mapClusterPt (u := p) (f := atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall fun n ↦
      T.mono (hb (mem_range_self n)) (hd' n))))
  have hZ : z ∈ E.Z.set := E.Z.closed.mem_of_mapClusterPt ht
    (Eventually.of_forall fun n ↦ R.sub (f (j n)).mem)
  refine ⟨m, z, ⟨hZ, T.part_subset b hz, ?_⟩, (hc m).mem_of_mapClusterPt ht ?_⟩
  · intro i
    have he : ∀ᶠ n in atTop, j n ≠ i := by
      by_cases h : ∃ n, j n = i
      · obtain ⟨n, rfl⟩ := h
        exact (eventually_gt_atTop n).mono fun _ hne h ↦ hne.ne' (hij h)
      · exact Eventually.of_forall fun n he ↦ h ⟨n, he⟩
    apply ((T.compact _).isClosed.union (f i).next.closed).mem_of_mapClusterPt ht
    filter_upwards [he] with n hn
    rcases lt_or_gt_of_ne hn with h | h
    · exact Or.inl (hf _ _ h).1
    · exact Or.inr (hf _ _ h).2.1
  · exact Eventually.of_forall fun n ↦ (show k (j n) = m from (a n).property) ▸ hk (j n)

theorem contradiction [T2Space X] [T2Space Y] [CompletelyNormalSpace Y]
    (hf : ∀ i j, i < j → (f i).Before (f j)) : False := by
  have hd : Disjoint (closure (E.sweep (limits f))) (range fun i ↦ E.b (f i).x) := by
    refine disjoint_left.2 ?_
    rintro _ he ⟨i, rfl⟩
    exact away_closure f i he
  obtain ⟨U, V, hu, hv, ha, hb, huv⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hd (away f))
  let D : ℕ → Set X := fun m ↦ ⋂ n ≥ m, E.g n ⁻¹' Uᶜ
  have hc (m) : IsClosed (D m) := isClosed_iInter fun n ↦
    isClosed_iInter fun _ ↦ hu.isClosed_compl.preimage (E.cont_g n)
  have cover (i) : ∃ m, (f i).x ∈ D m := by
    have hm : V ∈ 𝓝 (E.b (f i).x) := hv.mem_nhds (hb (mem_range_self i))
    obtain ⟨m, hm⟩ := eventually_atTop.1 ((E.limit (f i).x).eventually hm)
    exact ⟨m, mem_iInter₂.2 fun n hn h ↦ disjoint_left.1 huv h (hm n hn)⟩
  obtain ⟨m, z, hz, hm⟩ := hit_limit f hf D hc cover
  exact mem_iInter₂.1 hm m le_rfl (ha (mem_iUnion.2 ⟨m, z, hz, rfl⟩))

end Escape

/-- A Hausdorff space with a tower of compact sections cannot be embedded
nullhomotopically into a completely normal Hausdorff space. -/
theorem Tower.not_nullhomotopic [T2Space X] [T2Space Y] [CompletelyNormalSpace Y]
    (T : Tower X) (e : C(X, Y)) (he : IsEmbedding e) : ¬e.Nullhomotopic := by
  rintro ⟨y, ⟨h⟩⟩
  let H : Collapse X Y :=
    { run := h
      cont := h.continuous
      start := by simpa using he
      finish := by intro x x'; simp }
  obtain ⟨E⟩ := exists_escape H T
  obtain ⟨W, hw, hs⟩ := E.individual
  let R : E.Ready := ⟨W, hw, hs⟩
  obtain ⟨f, hf⟩ := R.marks
  exact Escape.contradiction f hf

/-- In particular, a tower prevents contractibility. -/
theorem Tower.not_contractible [T2Space X] [CompletelyNormalSpace X] (T : Tower X) :
    ¬ContractibleSpace X := by
  intro h
  exact T.not_nullhomotopic (.id X) IsEmbedding.id (id_nullhomotopic X)

end TopologyByExample.OrdinalContraction
