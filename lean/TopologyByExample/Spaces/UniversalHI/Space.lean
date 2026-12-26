/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Stages
public import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.TinyBundle037
import Mathlib.Topology.MetricSpace.PiNat

/-!
# The universal hereditarily indecomposable continuum

Every Hilbert cube embedding of a hereditarily indecomposable metric continuum
lifts to the inverse limit. Conversely, incomparable intersecting subcontinua of
the limit would still have incomparable images at some finite stage. One of
the scheduled folds forces those subcontinua onto disjoint outer sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

open SequentialInverseLimit TopologicalSpace

/-- The limit of the folded Hilbert cubes. -/
abbrev Space := Limit (X := Level) bond

/-- Read the stage in the ambient Hilbert cube. -/
def value (n : ℕ) : C(Space, Q) where
  toFun x := (projection bond n x).val
  continuous_toFun := continuous_subtypeVal.comp (projection bond n).continuous

theorem shift_value (n : ℕ) (x : Space) : shift (value (n + 1) x) = value n x :=
  congrArg Subtype.val (x.property n)

theorem iterate_shift_value {n m : ℕ} (hm : n ≤ m) (x : Space) :
    shift^[m - n] (value m x) = value n x := by
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    rw [show m + 1 - n = m - n + 1 from by omega, Function.iterate_succ_apply, shift_value, ih]

theorem surjective_value_zero : Surjective (value 0) := by
  intro y
  obtain ⟨x, hx⟩ := surjective_projection bond surjective_bond 0 (⟨y, mem_univ _⟩ : Level 0)
  exact ⟨x, congrArg Subtype.val hx⟩

instance : Nontrivial Space := surjective_value_zero.nontrivial

/-- Compactness ensures that a missing point remains missing in all late projections. -/
theorem projection_gap {A : Set Space} (ha : IsCompact A) {x : Space} (hx : x ∉ A) :
    ∃ n, ∀ m ≥ n, value m x ∉ value m '' A := by
  obtain ⟨n, hn⟩ := not_forall.mp (mt (mem_compact_iff_projections bond ha x).mpr hx)
  refine ⟨n, fun m hm h ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := h
  exact hn ⟨y, hy, projection_eq_of_le bond hm (Subtype.ext he)⟩

/-- The scheduled test of the earlier stage controls the new height. -/
theorem allowed_test (n j : ℕ) (x : Space) :
    Allowed (test Q j (value n x)) (value (Nat.pair n j + 1) x 0) := by
  let m := Nat.pair n j
  have h : Allowed (task m (shift (value (m + 1) x))) (value (m + 1) x 0) :=
    (refines m).allowed (projection bond (m + 1) x)
  rw [shift_value, task_pair, iterate_shift_value (Nat.left_le_pair n j)] at h
  exact h

/-- Any two intersecting subcontinua are nested. -/
theorem hasNestedSubcontinua : HasNestedSubcontinua Space := by
  rintro A B ha hca hb hcb ⟨z, hza, hzb⟩
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨a, h₁⟩ := projection_gap hb hx'
  obtain ⟨b, h₂⟩ := projection_gap ha hy'
  let n := max a b
  obtain ⟨j, hxj, hyj, hA, hB⟩ := exists_test (ha.image (value n).continuous)
    (hb.image (value n).continuous) (mem_image_of_mem _ hx) (h₁ n (le_max_left _ _))
    (mem_image_of_mem _ hy) (h₂ n (le_max_right _ _))
  have hf := (test Q j).continuous.comp (value n).continuous
  have hr := (continuous_apply 0).comp (value (Nat.pair n j + 1)).continuous
  have hu := left_sheet hca hf hr (fun u _ ↦ allowed_test n j u)
    (fun u hu ↦ hA _ (mem_image_of_mem _ hu)) hx hxj z hza
  have hv := right_sheet hcb hf hr (fun u _ ↦ allowed_test n j u)
    (fun u hu ↦ hB _ (mem_image_of_mem _ hu)) hy hyj z hzb
  exact zero_ne_one (hu.symm.trans hv)

/-- Every continuous map from a hereditarily indecomposable continuum to the
Hilbert cube lifts through the zeroth projection. -/
theorem exists_lift {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ConnectedSpace X] (hn : HasNestedSubcontinua X) {p : X → Q} (hp : Continuous p) :
    ∃ g : C(X, Space), ∀ x, value 0 (g x) = p x := by
  let p₀ : C(X, Level 0) := ⟨fun x ↦ ⟨p x, mem_univ _⟩, hp.subtype_mk _⟩
  let u : ∀ n, C(X, Level n) := Nat.rec p₀ (fun n q ↦ (lift_bond hn n q).choose)
  have hu (n : ℕ) (x : X) : bond n (u (n + 1) x) = u n x := (lift_bond hn n (u n)).choose_spec x
  exact ⟨lift bond u hu, fun _ ↦ rfl⟩

/-- The limit contains a topological copy of every hereditarily indecomposable
compact connected metrizable space. -/
theorem universal {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    [ConnectedSpace X] (hn : HasNestedSubcontinua X) : ∃ e : X → Space, IsEmbedding e := by
  let := metrizableSpaceMetric X
  obtain ⟨p, hp⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  obtain ⟨g, hg⟩ := exists_lift hn hp.continuous
  have hi : Injective g := fun x y h ↦
    hp.injective ((hg x).symm.trans ((congrArg (value 0) h).trans (hg y)))
  exact ⟨g, (g.continuous.isClosedEmbedding hi).isEmbedding⟩

end TopologyByExample.UniversalHI
