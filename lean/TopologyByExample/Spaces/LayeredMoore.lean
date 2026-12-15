/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.PseudoProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# A Moore space with two functionally inseparable ends

Every pair of vertices on successive levels with distinct labels has a
common incident edge. Agreement of the labels on long initial segments
forces this edge into prescribed neighbourhoods. This gives countable
local bases while preventing separation of entire adjacent levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LayeredMoore

/-- Labels of the vertices on each level. -/
abbrev Label := ℕ → Bool

/-- The first k bits of a label. -/
def bits (k : ℕ) (x : Label) : Fin k → Bool := fun i ↦ x i

private theorem bits_mono {k l : ℕ} {x y : Label} (h : k ≤ l) (e : bits l x = bits l y) :
    bits k x = bits k y :=
  funext fun i ↦ congrFun e ⟨i, lt_of_lt_of_le i.isLt h⟩

private theorem bits_sep (x y : Label) : ∃ k, x ≠ y → bits k x ≠ bits k y := by
  by_cases e : x = y
  · exact ⟨0, fun h ↦ (h e).elim⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.mp e
  exact ⟨i + 1, fun _ h ↦ hi (congrFun h ⟨i, i.lt_succ_self⟩)⟩

/-- Vertices, isolated edge points, and ends. -/
inductive Space
  | vertex (n : ℤ) (x : Label)
  | edge (n : ℤ) (x y : Label)
  | pole (e : Bool)

open Space

instance : Nontrivial Space := ⟨pole true, pole false, by simp⟩

/-- Signed height in the direction of an end. -/
def ht (e : Bool) (n : ℤ) : ℤ := if e then n else -n

/-- A tail with separate cutoffs for vertices and edges. -/
def tail (e : Bool) (a b : ℤ) : Set Space :=
  {z | match z with
  | vertex n _ => a ≤ ht e n
  | edge n _ _ => b ≤ ht e n
  | pole d => d = e}

/-- Neighbourhoods indexed by the length of the common initial segment. -/
def U (k : ℕ) : Space → Set Space
  | pole e => tail e (k + 1) k
  | edge n x y => {edge n x y}
  | vertex n x => {z | match z with
    | pole _ => False
    | vertex m y => m = n ∧ y = x
    | edge m y z => y ≠ z ∧ bits k y = bits k z ∧
      ((m = n ∧ y = x) ∨ (m + 1 = n ∧ z = x))}

private theorem self (z : Space) (k : ℕ) : z ∈ U k z := by
  cases z <;> simp [U, tail]

private theorem mono {k l : ℕ} (h : k ≤ l) (x : Space) : U l x ⊆ U k x := by
  match x with
  | edge _ _ _ => exact Subset.rfl
  | vertex _ _ =>
    rintro (_ | _ | _) hv
    · exact hv
    · exact ⟨hv.1, bits_mono h hv.2.1, hv.2.2⟩
    exact hv
  | pole _ =>
    rintro (_ | _ | _) hv <;> simp [U, tail] at * <;> omega

instance : TopologicalSpace Space where
  IsOpen S := ∀ z ∈ S, ∃ k, U k z ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter S T hs ht := by
    intro z hz
    obtain ⟨k, hk⟩ := hs z hz.1
    obtain ⟨l, hl⟩ := ht z hz.2
    exact ⟨max k l, subset_inter ((mono (le_max_left k l) _).trans hk)
      ((mono (le_max_right k l) _).trans hl)⟩
  isOpen_sUnion S hs := by
    intro z hz
    obtain ⟨s, hs', hz⟩ := mem_sUnion.mp hz
    obtain ⟨k, hk⟩ := hs s hs' z hz
    exact ⟨k, hk.trans (subset_sUnion_of_mem hs')⟩

private theorem op {S : Set Space} : IsOpen S ↔ ∀ z ∈ S, ∃ k, U k z ⊆ S := Iff.rfl

private theorem tail_open (e : Bool) (k : ℤ) : IsOpen (tail e (k + 1) k) := by
  apply op.mpr
  rintro (⟨n, x⟩ | ⟨n, x, y⟩ | ⟨d⟩) hz
  · refine ⟨0, ?_⟩
    rintro (_ | _ | _) h
    · simpa [tail, h.1] using hz
    · rcases h.2.2 with ⟨h, _⟩ | ⟨h, _⟩ <;> cases e <;> simp [ht, tail] at * <;> omega
    exact False.elim h
  · exact ⟨0, singleton_subset_iff.mpr hz⟩
  rw [show d = e from hz]
  refine ⟨k.toNat, ?_⟩
  rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega

private theorem basic_open (k) (z) : IsOpen (U k z) := by
  match z with
  | pole _ => exact tail_open _ _
  | edge _ _ _ =>
    apply op.mpr
    rintro _ rfl
    exact ⟨k, Subset.rfl⟩
  | vertex n x =>
    apply op.mpr
    rintro (⟨m, y⟩ | _ | _) h
    · rw [show m = n from h.1, show y = x from h.2]
      exact ⟨k, Subset.rfl⟩
    · exact ⟨0, singleton_subset_iff.mpr h⟩
    exact False.elim h

private theorem basis {S : Set Space} {x} (hs : S ∈ 𝓝 x) : ∃ k, U k x ⊆ S := by
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨k, hk⟩ := op.mp hv' x hx
  exact ⟨k, hk.trans hv⟩

private theorem unique_centre (z : Space) : ∃ k, ∀ w, z ∈ U k w → w = z := by
  match z with
  | pole e =>
    refine ⟨0, ?_⟩
    rintro (_ | _ | _) h <;> simp [U, tail] at h
    exact congrArg pole h.symm
  | vertex n x =>
    refine ⟨n.natAbs + 1, ?_⟩
    rintro (_ | _ | e) h
    · exact (show vertex n x = _ from congrArg₂ vertex h.1 h.2).symm
    · simp [U] at h
    have := le_abs_self n
    have := neg_le_abs n
    cases e <;> simp [U, ht, tail] at h <;> omega
  | edge n x y =>
    obtain ⟨k, hk⟩ := bits_sep x y
    refine ⟨max k (n.natAbs + 1), ?_⟩
    rintro (_ | _ | e) h
    · exact (hk h.1 (bits_mono (le_max_left _ _) h.2.1)).elim
    · exact (mem_singleton_iff.mp h).symm
    have := le_abs_self n
    have := neg_le_abs n
    cases e <;> simp [U, ht, tail] at h <;> omega

instance : T1Space Space := by
  refine t1Space_iff_exists_open.mpr ?_
  intro x y h
  obtain ⟨k, hk⟩ := unique_centre y
  exact ⟨U k x, basic_open _ _, self _ _, fun e ↦ h (hk x e)⟩

instance : Develop.Developable Space := by
  refine ⟨U, fun k z ↦ ⟨basic_open _ _, self _ _⟩, ?_⟩
  intro z S hs
  obtain ⟨k, hk⟩ := unique_centre z
  obtain ⟨l, hl⟩ := basis hs
  refine ⟨max k l, fun w hw ↦ ?_⟩
  rw [hk w (mono (le_max_left _ _) w hw)]
  exact (mono (le_max_right _ _) z).trans hl

private theorem tail_closed (e : Bool) (k : ℤ) : IsClosed (tail e k (k + 1)) := by
  apply isOpen_compl_iff.mp
  have h : (tail e k (k + 1))ᶜ = tail (!e) (-k + 1) (-k) := by
    ext z
    cases z <;> cases e <;> simp [tail, ht] <;> omega
  rw [h]
  exact tail_open _ _

private theorem patch_closed (k : ℕ) (n : ℤ) (x : Label) : IsClosed (U k (vertex n x)) := by
  apply isOpen_compl_iff.mp
  apply op.mpr
  rintro (⟨m, y⟩ | _ | e) hz
  · obtain ⟨l, hl⟩ := bits_sep x y
    refine ⟨l, ?_⟩
    rintro (⟨i, z⟩ | ⟨i, a, b⟩ | _) hv hp
    · exact hz ⟨hv.1.symm.trans hp.1, hv.2.symm.trans hp.2⟩
    · obtain ⟨hne, hbits, h⟩ := hv
      rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;>
        rcases hp.2.2 with ⟨h', rfl⟩ | ⟨h', rfl⟩
      · exact hz ⟨h.symm.trans h', rfl⟩
      · exact hl hne.symm hbits.symm
      · exact hl hne hbits
      exact hz ⟨h.symm.trans h', rfl⟩
    exact False.elim hv
  · exact ⟨0, singleton_subset_iff.mpr hz⟩
  have := le_abs_self n
  have := neg_le_abs n
  refine ⟨n.natAbs + 2, ?_⟩
  rintro (_ | _ | _) hv hp
  · cases e <;> simp [U, tail, ht] at hv hp <;> omega
  · rcases hp.2.2 with ⟨h', _⟩ | ⟨h', _⟩ <;> cases e <;> simp [U, tail, ht] at hv <;> omega
  exact False.elim hp

instance : RegularSpace Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z S hs
  obtain ⟨k, hk⟩ := basis hs
  match z with
  | vertex _ _ =>
    exact ⟨_, (basic_open k _).mem_nhds (self _ _), patch_closed _ _ _, hk⟩
  | edge _ _ _ =>
    exact ⟨_, (basic_open k _).mem_nhds (self _ _), isClosed_singleton, hk⟩
  | pole e =>
    refine ⟨_, mem_of_superset ((basic_open (k + 2) _).mem_nhds (self _ _)) ?_,
      tail_closed e (k + 1), Subset.trans ?_ hk⟩ <;>
      rintro (_ | _ | _) h <;> simp [U, tail] at * <;> omega

instance : Develop.Moore Space := ⟨⟨inferInstance, inferInstance⟩, inferInstance⟩

/-- Only countably many labels can be separated across a given adjacent pair of levels
by the same two disjoint open sets. -/
theorem countable_labels (n : ℤ) {A B : Set Space} (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) :
    {x | vertex n x ∈ A ∧ vertex (n + 1) x ∈ B}.Countable := by
  let W (k : ℕ) := {x | U k (vertex n x) ⊆ A ∧ U k (vertex (n + 1) x) ⊆ B}
  have hw (k) : (W k).Finite := by
    refine Set.Finite.of_injOn (f := bits k) (mapsTo_univ _ _) ?_ (finite_univ)
    intro x hx y hy he
    by_contra hn
    have ha : edge n x y ∈ A := hx.1 ⟨hn, he, Or.inl ⟨rfl, rfl⟩⟩
    have hb : edge n x y ∈ B := hy.2 ⟨hn, he, Or.inr ⟨rfl, rfl⟩⟩
    exact disjoint_left.mp hd ha hb
  apply (countable_iUnion fun k ↦ (hw k).countable).mono
  intro x hx
  obtain ⟨k, hk⟩ := op.mp ha _ hx.1
  obtain ⟨l, hl⟩ := op.mp hb _ hx.2
  exact mem_iUnion.mpr ⟨max k l, (mono (le_max_left k l) _).trans hk,
    (mono (le_max_right k l) _).trans hl⟩

private theorem labels_large : ¬ (univ : Set Label).Countable := by
  have : Uncountable Label := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa [Label, Cardinal.mk_arrow] using Cardinal.aleph0_lt_continuum
  exact not_countable_univ

/-- Every continuous real function takes equal values at the two ends. -/
theorem equal_poles (f : C(Space, ℝ)) : f (pole true) = f (pole false) := by
  let bad (n : ℤ) := {x | f (vertex n x) ≠ f (vertex (n + 1) x)}
  have hc (n) : (bad n).Countable := by
    let A (q : ℚ) := f ⁻¹' Iio (q : ℝ)
    let B (q : ℚ) := f ⁻¹' Ioi (q : ℝ)
    have ha q : IsOpen (A q) := isOpen_Iio.preimage f.continuous
    have hb q : IsOpen (B q) := isOpen_Ioi.preimage f.continuous
    have hd q : Disjoint (A q) (B q) :=
      disjoint_left.mpr fun _ h h' ↦ lt_asymm (show f _ < _ from h) h'
    refine (countable_iUnion fun q ↦ (countable_labels n (ha q) (hb q) (hd q)).union
      (countable_labels n (hb q) (ha q) (hd q).symm)).mono ?_
    intro x hx
    rcases lt_or_gt_of_ne (show f (vertex n x) ≠ _ from hx) with h | h
    · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
      exact mem_iUnion.mpr ⟨q, Or.inl ⟨hq, hq'⟩⟩
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact mem_iUnion.mpr ⟨q, Or.inr ⟨hq', hq⟩⟩
  obtain ⟨x, _, hx⟩ := not_subset.mp
    (show ¬ univ ⊆ ⋃ n, bad n from fun h ↦ labels_large ((countable_iUnion hc).mono h))
  have step (n : ℤ) : f (vertex n x) = f (vertex (n + 1) x) :=
    Classical.byContradiction fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
  have eq (n : ℤ) : f (vertex n x) = f (vertex 0 x) := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (step _).symm.trans ih
    | pred n ih => exact (step _).trans (by simpa using ih)
  have ends (e : Bool) : f (pole e) = f (vertex 0 x) := by
    by_contra h
    obtain ⟨k, hk⟩ := op.mp ((isClosed_singleton (x := f (vertex 0 x))).isOpen_compl.preimage
      f.continuous) (pole e) h
    exact hk (show vertex (ht e (k + 1)) x ∈ U k (pole e) by cases e <;> simp [U, tail, ht])
      (eq _)
  exact (ends true).trans (ends false).symm

/-- The two ends cannot be separated by a continuous real function. -/
theorem not_functionallyHausdorff : ¬ FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h (pole true) (pole false) (by simp)
  exact hf (equal_poles f)

private theorem level_closed (n : ℤ) : IsClosed (range (vertex n)) := by
  apply isOpen_compl_iff.mp
  apply op.mpr
  rintro (⟨m, x⟩ | _ | e) h
  · refine ⟨0, ?_⟩
    rintro _ h' ⟨y, rfl⟩
    exact h ⟨y, congrArg₂ vertex h'.1 h'.2⟩
  · exact ⟨0, singleton_subset_iff.mpr h⟩
  refine ⟨(ht e n).toNat, ?_⟩
  rintro _ h' ⟨x, rfl⟩
  change ((ht e n).toNat : ℤ) + 1 ≤ ht e n at h'
  omega

/-- Every neighbourhood of the positive end contains an open nonnormal tail. -/
theorem not_locallyMetrizable : ¬ LocallyMetrizableSpace Space := by
  intro h
  obtain ⟨S, hs, hmet⟩ := h.out (pole true)
  obtain ⟨k, hk⟩ := basis hs
  let T := U k (pole true)
  have ht : IsOpen T := basic_open _ _
  have : MetrizableSpace T := (IsEmbedding.inclusion hk).metrizableSpace
  let n : ℤ := k + 1
  have ha (x) : vertex n x ∈ T := show n ≤ n from le_rfl
  have hb (x) : vertex (n + 1) x ∈ T := show n ≤ n + 1 from le_add_of_nonneg_right zero_le_one
  have hd : Disjoint (range (vertex n)) (range (vertex (n + 1))) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    have := (vertex.inj he).1
    omega
  obtain ⟨A, B, hA, hB, hA', hB', hD⟩ := normal_separation
    ((level_closed n).preimage (continuous_subtypeVal (p := (· ∈ T))))
    ((level_closed (n + 1)).preimage continuous_subtypeVal) (hd.preimage _)
  apply labels_large
  refine (countable_labels n (ht.isOpenMap_subtypeVal _ hA) (ht.isOpenMap_subtypeVal _ hB)
    (disjoint_image_of_injective Subtype.val_injective hD)).mono ?_
  intro x _
  exact ⟨⟨⟨_, ha x⟩, hA' (mem_range_self x), rfl⟩, ⟨⟨_, hb x⟩, hB' (mem_range_self x), rfl⟩⟩

end TopologyByExample.LayeredMoore
