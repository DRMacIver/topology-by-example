/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GolombFanCells

/-!
# The Golomb fan

Neighbourhoods at one new point contain whole diagonal squares for every
sufficiently large index in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GolombFan

/-- A copy of the Golomb plane with one added point. -/
inductive Space
  /-- The new point. -/
  | apex
  /-- An original point. -/
  | old (x : Plane)

open Space

instance : Countable Space := by
  let g : Space → Option Plane
    | apex => none
    | old x => some x
  apply Function.Injective.countable (f := g)
  rintro (_ | _) (_ | _) he <;> simp_all [g]

instance : Nontrivial Space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty Plane)
  exact ⟨apex, old x, by simp⟩

/-- One of the diagonal squares. -/
noncomputable def cell (n : ℕ) : Set Plane := piece n ×ˢ piece n

theorem inhabited_cell (n : ℕ) : (cell n).Nonempty :=
  (nonempty_piece n).prod (nonempty_piece n)

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (apex ∈ U → ∀ i, ∀ᶠ j in atTop,
    cell (Nat.pair i j) ⊆ old ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h i ↦
    ((hu.2 h.1 i).and (hv.2 h.2 i)).mono fun _ hn ↦ subset_inter hn.1 hn.2⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨U, hu, ha⟩ i
    exact ((h U hu).2 ha i).mono fun _ hn ↦ hn.trans (preimage_mono (subset_sUnion_of_mem hu))

theorem cont_old : Continuous old :=
  continuous_def.mpr fun _ hu ↦ hu.1

theorem open_old : IsOpenMap old := by
  intro U hu
  exact ⟨by rwa [preimage_image_eq _ (fun _ _ h ↦ old.inj h)], by simp⟩

/-- The basic neighbourhood at the apex with the indicated squares. -/
def basic (S : Set ℕ) : Set Space := insert apex (old '' squares S)

theorem trace_basic (S : Set ℕ) : old ⁻¹' basic S = squares S := by
  ext x
  simp [basic]

theorem open_basic {S : Set ℕ} (h : ∀ i, ∀ᶠ j in atTop, Nat.pair i j ∈ S) :
    IsOpen (basic S) := by
  refine ⟨by rw [trace_basic]; exact open_squares _, fun _ i ↦ ?_⟩
  rw [trace_basic]
  exact (h i).mono fun j hj x hx ↦ ⟨_, hj, hx⟩

theorem dense_old : DenseRange old := by
  rintro (_ | x)
  · refine mem_closure_iff.mpr fun U ho ha ↦ ?_
    obtain ⟨j, hj⟩ := (ho.2 ha 0).exists
    obtain ⟨x, hx⟩ := inhabited_cell (Nat.pair 0 j)
    exact ⟨old x, hj hx, mem_range_self x⟩
  exact subset_closure (mem_range_self x)

instance : ConnectedSpace Space := by
  rw [connectedSpace_iff_univ, ← dense_old.closure_range]
  let : ConnectedSpace GolombSpace := ⟨inferInstance⟩
  exact (isConnected_range cont_old).closure

private theorem separate (x : Plane) : ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧
    apex ∈ U ∧ old x ∈ V ∧ Disjoint U V := by
  obtain ⟨W, ho, hx, n, hd⟩ := avoid_squares x
  refine ⟨basic (Ici n), old '' W,
    open_basic (fun i ↦ (eventually_ge_atTop n).mono fun j hj ↦ hj.trans (Nat.right_le_pair i j)),
    open_old W ho, mem_insert _ _, mem_image_of_mem _ hx, disjoint_left.mpr ?_⟩
  rintro _ hu ⟨y, hy, rfl⟩
  change y ∈ old ⁻¹' basic (Ici n) at hu
  rw [trace_basic] at hu
  exact disjoint_left.mp hd hy hu

instance : T2Space Space := by
  constructor
  rintro (_ | x) (_ | y) h
  · exact (h rfl).elim
  · exact separate y
  · obtain ⟨U, V, hu, hv, ha, hx, hd⟩ := separate x
    exact ⟨V, U, hv, hu, hx, ha, hd.symm⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (show x ≠ y from fun e ↦ h (congrArg old e))
  refine ⟨old '' U, old '' V, open_old _ hu, open_old _ hv, mem_image_of_mem _ hx,
    mem_image_of_mem _ hy, disjoint_left.mpr ?_⟩
  rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, he⟩
  exact disjoint_left.mp hd hp (old.inj he ▸ hq)

private theorem regular_trace {U : Set Space} (hr : IsRegularOpen (old ⁻¹' U))
    {x : Plane} (h : old x ∈ interior (closure U)) : old x ∈ U := by
  change x ∈ old ⁻¹' interior (closure U) at h
  rw [open_old.preimage_interior_eq_interior_preimage cont_old,
    open_old.preimage_closure_eq_closure_preimage cont_old, hr] at h
  exact h

instance : SemiregularSpace Space := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_
  rintro (_ | x) U hx ho
  · let S := {i | cell i ⊆ old ⁻¹' U}
    have hb : IsOpen (basic S) := open_basic (ho.2 hx)
    refine ⟨basic S, ?_, mem_insert _ _, insert_subset hx (image_subset_iff.mpr ?_)⟩
    · refine Subset.antisymm ?_ (interior_maximal subset_closure hb)
      rintro (_ | y) hy
      · exact mem_insert _ _
      exact regular_trace (by rw [trace_basic]; exact regular_squares _) hy
    rintro y ⟨i, hi, hy⟩
    exact hi hy
  obtain ⟨D, V, hd, hv, ha, hxv, hdis⟩ := separate x
  obtain ⟨W, hw, hxw, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace Plane)).exists_subset_of_mem_open
      (show x ∈ old ⁻¹' (U ∩ V) from ⟨hx, hxv⟩) (ho.inter hv).1
  have hsub := image_subset_iff.mpr hs
  refine ⟨old '' W, ?_, mem_image_of_mem _ hxw, hsub.trans inter_subset_left⟩
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_old _ hw.isOpen))
  rintro (_ | y) hy
  · obtain ⟨z, hz, he⟩ := mem_closure_iff.mp (interior_subset hy) D hd ha
    exact (disjoint_left.mp hdis hz (hsub he).2).elim
  exact regular_trace (by rwa [preimage_image_eq _ (fun _ _ h ↦ old.inj h)]) hy

instance : FrechetUrysohnSpace Space := by
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | old x =>
    change x ∈ old ⁻¹' closure A at hz
    rw [open_old.preimage_closure_eq_closure_preimage cont_old] at hz
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
    exact ⟨old ∘ u, hu, (cont_old.tendsto x).comp ht⟩
  | apex =>
    by_cases ha : apex ∈ A
    · exact subset_seqClosure ha
    obtain ⟨i, h⟩ : ∃ i : ℕ, ∀ k : ℕ, ∃ j ≥ k, ∃ x ∈ cell (Nat.pair i j), old x ∈ A := by
      by_contra! hn
      let S := {n | ∀ x ∈ cell n, old x ∉ A}
      have ho : IsOpen (basic S) := by
        apply open_basic
        intro i
        obtain ⟨k, hk⟩ := hn i
        exact eventually_atTop.mpr ⟨k, hk⟩
      obtain ⟨y, hy, he⟩ := mem_closure_iff.mp hz _ ho (mem_insert _ _)
      rcases hy with rfl | ⟨p, ⟨n, hs, hp⟩, rfl⟩
      · exact ha he
      exact hs p hp he
    choose j hj x hx ha using h
    refine ⟨fun k ↦ old (x k), ha, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
    obtain ⟨n, hn⟩ := eventually_atTop.mp (ho.2 hu i)
    exact (eventually_ge_atTop n).mono fun k hk ↦ hn _ (hk.trans (hj k)) (hx k)

/-- Diagonalisation against the rows rules out first countability. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  intro _
  obtain ⟨U, hU⟩ := (𝓝 apex).exists_antitone_basis
  have h (i : ℕ) : ∃ j, cell (Nat.pair i j) ⊆ old ⁻¹' U i := by
    obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp (hU.mem i)
    obtain ⟨j, hj⟩ := (ho.2 ha i).exists
    exact ⟨j, hj.trans (preimage_mono hv)⟩
  choose f hf using h
  let S := (range fun i ↦ Nat.pair i (f i))ᶜ
  have ho : IsOpen (basic S) := by
    refine open_basic fun i ↦ (eventually_gt_atTop (f i)).mono ?_
    rintro j hj ⟨k, he⟩
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact lt_irrefl _ hj
  obtain ⟨i, _, hi⟩ := hU.toHasBasis.mem_iff.mp (ho.mem_nhds (mem_insert _ _))
  obtain ⟨p, hp⟩ := inhabited_cell (Nat.pair i (f i))
  have hm : p ∈ old ⁻¹' basic S := hi (hf i hp)
  rw [trace_basic] at hm
  obtain ⟨j, hj, he, _⟩ := hm
  exact hj ⟨i, unique_piece hp.1 he⟩

end TopologyByExample.GolombFan
