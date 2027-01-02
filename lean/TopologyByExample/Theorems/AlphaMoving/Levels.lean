/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Tests

/-!
# A test space for decreasing selection

The isolated addresses have a level n and a label in Y. To converge
to the extra point they must go up through the levels and converge
in the labels. Strong Fréchet–Urysohn selection in Y transfers to
this space, without requiring any separation in Y.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Product

variable {Y : Type*} [TopologicalSpace Y]

/-- Neighbourhoods of the extra point impose both requirements. -/
@[instance_reducible] def levels (f : ℕ → ℕ → Y) (y : Y) : TopologicalSpace D where
  IsOpen U := none ∈ U → ∃ n, ∃ V ∈ 𝓝 y, ∀ i ≥ n, ∀ j, f i j ∈ V → some (i, j) ∈ U
  isOpen_univ _ := ⟨0, univ, univ_mem, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv h := by
    obtain ⟨n, S, hs, hS⟩ := hu h.1
    obtain ⟨m, T, ht, hT⟩ := hv h.2
    exact ⟨max n m, S ∩ T, inter_mem hs ht, fun _ hi _ hj ↦
      ⟨hS _ (le_trans (le_max_left _ _) hi) _ hj.1, hT _ (le_trans (le_max_right _ _) hi) _ hj.2⟩⟩
  isOpen_sUnion S hs h := by
    obtain ⟨U, hu, hm⟩ := h
    obtain ⟨n, V, hv, he⟩ := hs U hu hm
    exact ⟨n, V, hv, fun i hi j hj ↦ mem_sUnion.mpr ⟨U, hu, he i hi j hj⟩⟩

/-- Addresses at or above level n, including the extra point. -/
def late (n : ℕ) : Set D := {a | ∀ i j, a = some (i, j) → n ≤ i}

/-- Extend the labelling by y. -/
def label (f : ℕ → ℕ → Y) (y : Y) (a : D) := a.elim y (uncurry f)

variable (f : ℕ → ℕ → Y) (y : Y)


/-- A useful neighbourhood basis. -/
theorem mem_iff {U : Set D} :
    U ∈ @nhds D (levels f y) none ↔ ∃ n, ∃ V ∈ 𝓝 y, late n ∩ label f y ⁻¹' V ⊆ U := by
  let := levels f y
  constructor
  · intro hu
    obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, V, hv, he⟩ := ho hm
    refine ⟨n, V, hv, ?_⟩
    rintro (_ | ⟨i, j⟩) h
    · exact hw hm
    exact hw (he i (h.1 _ _ rfl) j h.2)
  rintro ⟨n, V, hv, hs⟩
  have ho : IsOpen (late n ∩ label f y ⁻¹' V) := by
    refine fun _ ↦ ⟨n, V, hv, fun i hi j hj ↦ ⟨?_, hj⟩⟩
    rintro a b e
    exact (show i = a from congrArg Prod.fst (Option.some.inj e)) ▸ hi
  exact mem_of_superset (ho.mem_nhds ⟨fun _ _ ↦ nofun, show y ∈ V from mem_of_mem_nhds hv⟩) hs

/-- The labelling converges along the root filter. -/
theorem tendsto_label : Tendsto (label f y) (@nhds D (levels f y) none) (𝓝 y) :=
  fun V hv ↦ (mem_iff f y).mpr ⟨0, V, hv, inter_subset_right⟩

/-- Every fixed initial segment of levels is avoided. -/
theorem late_mem (n : ℕ) : late n ∈ @nhds D (levels f y) none :=
  (mem_iff f y).mpr ⟨n, univ, univ_mem, inter_subset_left⟩

/-- The level topology gives another member of the very same test class. -/
theorem levels_test (hy : StronglyFrechetUrysohn Y) : Test (levels f y) := by
  let := levels f y
  have hi (b : D) (hn : b ≠ none) : IsOpen {b} := fun hm ↦ (hn (Eq.symm hm)).elim
  refine ⟨?_, hi, ?_⟩
  · have hc (b : D) : IsOpen ({b} : Set D)ᶜ := by
      rintro hn
      obtain _ | ⟨i, j⟩ := b
      · exact (hn rfl).elim
      refine ⟨i + 1, univ, univ_mem, fun k hk l _ h ↦ ?_⟩
      exact hk.not_gt (show k < i + 1 by
        rw [show k = i from congrArg Prod.fst (Option.some.inj h)]
        exact Nat.lt_succ_self _)
    constructor
    intro a b hn
    by_cases ha : a = none
    · exact ⟨_, _, hc b, hi b (hn.symm.trans_eq ha), hn, rfl, disjoint_compl_left⟩
    exact ⟨_, _, hi a ha, hc a, rfl, hn.symm, disjoint_compl_right⟩
  intro A a ha hs
  by_cases hn : a = none
  case neg =>
    have hm (i) : a ∈ A i := by
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hs i) _ (hi a hn) rfl
      exact (show z = a from hz) ▸ hz'
    exact ⟨fun _ ↦ a, hm, tendsto_const_nhds⟩
  subst a
  let B (n : ℕ) := label f y '' (A n ∩ late n)
  have hd : Antitone B := by
    intro i j hij
    exact image_mono (inter_subset_inter (ha hij) fun _ h k l he ↦ hij.trans (h k l he))
  have hm (n) : y ∈ closure (B n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨a, hp, hq⟩ := mem_closure_iff_nhds.mp (hs n) _
      (inter_mem (late_mem f y n) (tendsto_label f y hv))
    exact ⟨_, hp.2, a, ⟨hq, hp.1⟩, rfl⟩
  obtain ⟨u, hu, ht⟩ := hy B y hd hm
  choose v hv he using hu
  refine ⟨v, fun i ↦ (hv i).1, tendsto_def.mpr fun U hU ↦ ?_⟩
  obtain ⟨n, V, hV, hs⟩ := (mem_iff f y).mp hU
  filter_upwards [eventually_ge_atTop n, ht.eventually hV] with i hi hi'
  exact hs ⟨fun _ _ e ↦ hi.trans ((hv i).2 _ _ e), show label f y (v i) ∈ V from
    (he i).symm ▸ hi'⟩

end TopologyByExample.Alpha.Product
