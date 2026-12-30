/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersFamily
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# The labelled cylinder space

To the space of infinite words add one point per row of a maximal family. Cylinders
and tails lift to a point-countable clopen basis. The resulting space admits a clopen
cover for which no subfamily smaller than the space has full star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat Cardinal

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

/-! ## The topology of the extension -/

/-- The product with one extra point for each row in the maximal family. -/
inductive Space (ι : Type) [Infinite ι]
  /-- An ordinary point is an infinite word. -/
  | ordinary (d : Word ι)
  /-- A point approached by the labelled cells of an accepted row. -/
  | added (r : family ι)

open Space

/-- Adjoin the rows that eventually lie inside a set of words. -/
def enlarge (F : Set (Word ι)) : Set (Space ι) :=
  {x | match x with
    | ordinary d => d ∈ F
    | added r => ∃ k, r.val.tail k ⊆ F}

/-- Enlargement preserves inclusion. -/
theorem enlarge_mono : Monotone (enlarge (ι := ι)) := by
  intro F G h x hx
  cases x with
  | ordinary _ => exact h hx
  | added _ =>
    obtain ⟨k, hk⟩ := hx
    exact ⟨k, hk.trans h⟩

/-- Enlargement preserves disjointness by the nonemptiness of every tail. -/
theorem enlarge_disjoint {F G : Set (Word ι)} (h : Disjoint F G) :
    Disjoint (enlarge F) (enlarge G) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  cases x with
  | ordinary _ => exact disjoint_left.mp h hx hy
  | added r =>
    obtain ⟨a, ha⟩ := hx
    obtain ⟨b, hb⟩ := hy
    obtain ⟨d, hd⟩ := r.val.tail_nonempty (max a b)
    exact disjoint_left.mp h (ha (r.val.tail_anti (le_max_left _ _) hd))
      (hb (r.val.tail_anti (le_max_right _ _) hd))

/-- A trace on the word space, either a cylinder or a tail. -/
def traceAt : Space ι → ℕ → Set (Word ι)
  | ordinary d => cylinder d
  | added r => r.val.tail

/-- Centred basic neighbourhoods in the extension. -/
def basic (x : Space ι) (n : ℕ) : Set (Space ι) := enlarge (traceAt x n)

/-- Ordinary points in a basic set are exactly the prescribed trace. -/
theorem ordinary_mem {d : Word ι} {x : Space ι} {n : ℕ} :
    ordinary d ∈ basic x n ↔ d ∈ traceAt x n := Iff.rfl

/-- The traces decrease. -/
theorem trace_anti (x : Space ι) : Antitone (traceAt x) := by
  cases x with
  | ordinary d => exact fun _ _ h ↦ cylinder_anti d h
  | added r => exact r.val.tail_anti

/-- The basic sets at each point are nested. -/
theorem basic_anti (x : Space ι) : Antitone (basic x) :=
  fun _ _ h ↦ enlarge_mono (trace_anti x h)

/-- A centred basic set contains its centre. -/
theorem self_mem_basic (x : Space ι) (n : ℕ) : x ∈ basic x n := by
  cases x with
  | ordinary d => exact self_mem_cylinder d n
  | added r => exact ⟨n, Subset.rfl⟩

/-- All basic sets have nonempty open trace in the product. -/
theorem trace_open_nonempty (x : Space ι) (n : ℕ) :
    IsOpen (traceAt x n) ∧ (traceAt x n).Nonempty := by
  cases x with
  | ordinary d =>
    exact ⟨isOpen_cylinder _ _ _, d, self_mem_cylinder _ _⟩
  | added r =>
    refine ⟨isOpen_iff_mem_nhds.mpr ?_, r.val.tail_nonempty n⟩
    rintro d ⟨j, hj, hd⟩
    have ho : IsOpen (r.val.cell j) := isOpen_cylinder _ _ _
    exact mem_of_superset (ho.mem_nhds hd) fun u hu ↦ ⟨j, hj, hu⟩

omit [Infinite ι] in
/-- Every neighbourhood of a word contains a cylinder centred there. -/
theorem exists_cylinder {d : Word ι} {F : Set (Word ι)} (h : F ∈ 𝓝 d) :
    ∃ n, cylinder d n ⊆ F := by
  obtain ⟨_, ⟨u, n, rfl⟩, hd, hs⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ (Letter ι))).mem_nhds_iff.mp h
  exact ⟨n, (mem_cylinder_iff_eq.mp hd).subset.trans hs⟩

/-- A basic set can be refined at any of its points. -/
theorem refine_basic {x y : Space ι} {n : ℕ} (h : x ∈ basic y n) :
    ∃ k, basic x k ⊆ basic y n := by
  cases x with
  | ordinary d =>
    obtain ⟨k, hk⟩ := exists_cylinder ((trace_open_nonempty y n).1.mem_nhds h)
    exact ⟨k, enlarge_mono hk⟩
  | added r =>
    obtain ⟨k, hk⟩ := h
    exact ⟨k, enlarge_mono hk⟩

/-- The enlarged cylinders and enlarged tails. -/
def basis (ι : Type) [Infinite ι] : Set (Set (Space ι)) := {U | ∃ x n, U = basic x n}

instance : TopologicalSpace (Space ι) := generateFrom (basis ι)

/-- The two kinds of basic neighbourhood form a basis for the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis (basis ι) where
  exists_subset_inter := by
    rintro _ ⟨x, n, rfl⟩ _ ⟨y, k, rfl⟩ z ⟨hx, hy⟩
    obtain ⟨a, ha⟩ := refine_basic hx
    obtain ⟨b, hb⟩ := refine_basic hy
    exact ⟨_, ⟨z, max a b, rfl⟩, self_mem_basic _ _,
      subset_inter ((basic_anti z (le_max_left _ _)).trans ha)
        ((basic_anti z (le_max_right _ _)).trans hb)⟩
  sUnion_eq := sUnion_eq_univ_iff.mpr fun x ↦ ⟨_, ⟨x, 0, rfl⟩, self_mem_basic x 0⟩
  eq_generateFrom := rfl

/-- The prescribed basic sets are open. -/
theorem isOpen_basic (x : Space ι) (n : ℕ) : IsOpen (basic x n) :=
  (isTopologicalBasis (ι := ι)).isOpen ⟨x, n, rfl⟩

/-- A neighbourhood contains a centred basic neighbourhood. -/
theorem mem_nhds_iff {x : Space ι} {U : Set (Space ι)} :
    U ∈ 𝓝 x ↔ ∃ k, basic x k ⊆ U := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨_, ⟨y, n, rfl⟩, hx, hs⟩ := (isTopologicalBasis (ι := ι)).mem_nhds_iff.mp h
    obtain ⟨k, hk⟩ := refine_basic hx
    exact ⟨k, hk.trans hs⟩
  · rintro ⟨k, hk⟩
    exact mem_of_superset ((isOpen_basic _ _).mem_nhds (self_mem_basic _ _)) hk

/-- The word space retains exactly its product topology as a dense subspace. -/
theorem denseEmbedding : IsEmbedding (ordinary (ι := ι)) ∧ DenseRange (ordinary (ι := ι)) := by
  refine ⟨⟨isInducing_iff_nhds.mpr fun d ↦ le_antisymm ?_ ?_, fun _ _ h ↦ ordinary.inj h⟩, ?_⟩
  · intro F hF
    obtain ⟨U, hU, hs⟩ := mem_comap.mp hF
    obtain ⟨n, hn⟩ := mem_nhds_iff.mp hU
    have ho : IsOpen (cylinder d n) := isOpen_cylinder _ _ _
    exact mem_of_superset (ho.mem_nhds (self_mem_cylinder d n)) fun u hu ↦ hs (hn hu)
  · intro F hF
    obtain ⟨n, hn⟩ := exists_cylinder hF
    exact mem_comap.mpr ⟨basic (ordinary d) n, mem_nhds_iff.mpr ⟨n, Subset.rfl⟩, hn⟩
  · intro x
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨n, hn⟩ := mem_nhds_iff.mp hU
    obtain ⟨d, hd⟩ := (trace_open_nonempty x n).2
    exact ⟨ordinary d, hn hd, mem_range_self _⟩

/-! ## Separation -/

private theorem avoid_cylinder {x : Space ι} {d : Word ι} {n : ℕ}
    (hx : x ∉ enlarge (cylinder d n)) :
    ∃ k, Disjoint (traceAt x k) (cylinder d n) := by
  cases x with
  | ordinary e =>
    refine ⟨n, disjoint_left.mpr fun y hy hy' ↦ hx ?_⟩
    exact fun i hi ↦ (hy i hi).symm.trans (hy' i hi)
  | added r =>
    rcases le_or_gt n r.val.split with h | h
    · refine ⟨0, disjoint_left.mpr ?_⟩
      rintro y ⟨j, -, hj⟩ hy
      refine hx ⟨0, ?_⟩
      rintro z ⟨l, -, hl⟩ i hi
      exact (Row.agrees hl i (hi.trans_le h)).trans
        ((Row.agrees hj i (hi.trans_le h)).symm.trans (hy i hi))
    · obtain ⟨k, hk⟩ := r.val.avoids d
      exact ⟨k, hk.mono_right (cylinder_anti d h)⟩

private theorem avoid_tail {x : Space ι} {r : family ι} {k : ℕ} (hx : x ∉ basic (added r) k) :
    ∃ a, Disjoint (traceAt x a) (r.val.tail k) := by
  have he : ∃ a b, Disjoint (traceAt x a) (r.val.tail b) := by
    cases x with
    | ordinary d =>
      obtain ⟨b, hb⟩ := r.val.avoids d
      exact ⟨_, b, hb.symm⟩
    | added s =>
      have hne : s.val ≠ r.val := by
        intro heq
        exact hx ⟨k, heq ▸ Subset.rfl⟩
      exact family_pairwise s.property r.property hne
  obtain ⟨a, b, hab⟩ := he
  induction b generalizing a with
  | zero => exact ⟨a, hab.mono_right (r.val.tail_anti (Nat.zero_le _))⟩
  | succ b ih =>
    by_cases hb : k ≤ b
    · have hs : r.val.cell b ⊆ r.val.tail k := fun _ hw ↦ ⟨b, hb, hw⟩
      have hx' : x ∉ enlarge (r.val.cell b) := fun h ↦ hx (enlarge_mono hs h)
      obtain ⟨c, hc⟩ := avoid_cylinder hx'
      apply ih (a := max a c)
      refine disjoint_left.mpr ?_
      rintro d hd ⟨j, hj, hj'⟩
      rcases hj.eq_or_lt with rfl | hj
      · exact disjoint_left.mp hc (trace_anti x (le_max_right _ _) hd) hj'
      · exact disjoint_left.mp hab (trace_anti x (le_max_left _ _) hd) ⟨j, hj, hj'⟩
    · exact ⟨a, hab.mono_right (r.val.tail_anti (lt_of_not_ge hb))⟩

/-- Both kinds of basic set are clopen. -/
theorem isClopen_basic (x : Space ι) (n : ℕ) : IsClopen (basic x n) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_), isOpen_basic _ _⟩
  have h : ∃ k, Disjoint (traceAt y k) (traceAt x n) := by
    cases x with
    | ordinary d => exact avoid_cylinder hy
    | added r => exact avoid_tail hy
  obtain ⟨k, hk⟩ := h
  exact mem_nhds_iff.mpr ⟨k, fun _ hz ↦ disjoint_left.mp (enlarge_disjoint hk) hz⟩

instance : ZeroDimensionalSpace (Space ι) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ isTopologicalBasis
  rintro _ ⟨x, n, rfl⟩
  exact isClopen_basic x n

private theorem separate {x y : Space ι} (h : x ≠ y) :
    ∃ m n, Disjoint (traceAt x m) (traceAt y n) := by
  cases x <;> cases y
  · rename_i d e
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (show d ≠ e from fun he ↦ h (congrArg ordinary he))
    exact ⟨i + 1, i + 1, disjoint_left.mpr fun _ hd he ↦
      hi ((hd i (Nat.lt_succ_self _)).symm.trans (he i (Nat.lt_succ_self _)))⟩
  · rename_i d r
    obtain ⟨k, hk⟩ := r.val.avoids d
    exact ⟨_, k, hk.symm⟩
  · rename_i r d
    obtain ⟨k, hk⟩ := r.val.avoids d
    exact ⟨k, _, hk⟩
  · rename_i r s
    exact family_pairwise r.property s.property fun he ↦ h (congrArg added (Subtype.ext he))

instance : T2Space (Space ι) where
  t2 := by
    intro x y h
    obtain ⟨m, n, hd⟩ := separate h
    exact ⟨_, _, isOpen_basic x m, isOpen_basic y n, self_mem_basic _ _, self_mem_basic _ _,
      enlarge_disjoint hd⟩

/-! ## Multiplicity and branching -/

instance : Nontrivial (Space ι) :=
  (show Injective (ordinary (ι := ι)) from fun _ _ h ↦ ordinary.inj h).nontrivial

private theorem countable_at_word (d : Word ι) : {U ∈ basis ι | ordinary d ∈ U}.Countable := by
  have hR : {r : family ι | label ι r.val ∈ range d}.Countable :=
    (countable_range d).preimage ((label ι).injective.comp Subtype.val_injective)
  refine ((countable_range (basic (ordinary d))).union
    (hR.biUnion fun r _ ↦ countable_range (basic (added r)))).mono ?_
  rintro _ ⟨⟨x, n, rfl⟩, hx⟩
  cases x with
  | ordinary e =>
    exact .inl ⟨n, congrArg enlarge (mem_cylinder_iff_eq.mp hx)⟩
  | added r =>
    obtain ⟨j, _, hj⟩ := hx
    exact .inr (mem_iUnion₂.mpr ⟨r, ⟨_, Row.letter_eq hj⟩, mem_range_self n⟩)

/-- Only countably many basic sets contain each point. -/
theorem basis_countable (x : Space ι) : {U ∈ basis ι | x ∈ U}.Countable := by
  cases x with
  | ordinary d => exact countable_at_word d
  | added r =>
    choose d hd using r.val.cell_nonempty
    refine (countable_iUnion fun n ↦ countable_at_word (d n)).mono ?_
    rintro _ ⟨⟨x, k, rfl⟩, hp⟩
    obtain ⟨i, hi⟩ := hp
    exact mem_iUnion.mpr ⟨i, ⟨x, k, rfl⟩, hi ⟨i, le_rfl, hd i⟩⟩

/-- Every nonempty open set contains an alphabet-sized family of disjoint nonempty clopen sets. -/
theorem branches {U : Set (Space ι)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ W : Letter ι → Set (Space ι), (∀ a, IsClopen (W a) ∧ (W a).Nonempty ∧ W a ⊆ U) ∧
      Pairwise (fun a b ↦ Disjoint (W a) (W b)) := by
  obtain ⟨d, hd⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open hU hne
  obtain ⟨n, hn⟩ := mem_nhds_iff.mp (hU.mem_nhds hd)
  let c (a : Letter ι) := ordinary (update d n a)
  refine ⟨fun a ↦ basic (c a) (n + 1),
    fun a ↦ ⟨isClopen_basic _ _, ⟨_, self_mem_basic _ _⟩, ?_⟩, ?_⟩
  · have he := mem_cylinder_iff_eq.mp (update_mem_cylinder d n a)
    exact (enlarge_mono ((cylinder_anti _ (Nat.le_succ n)).trans he.subset)).trans hn
  · intro a b h
    apply enlarge_disjoint
    refine disjoint_left.mpr fun w ha hb ↦ h ?_
    exact (update_self n a d).symm.trans ((ha n (Nat.lt_succ_self _)).symm.trans
      ((hb n (Nat.lt_succ_self _)).trans (update_self n b d)))

/-- The point given by a constant word. -/
def constant (a : Letter ι) : Space ι := ordinary fun _ ↦ a

/-- The first letter recovers the constant word. -/
theorem constant_injective : Injective (constant (ι := ι)) :=
  fun _ _ he ↦ congrFun (ordinary.inj he) 0

/-- The space and the alphabet have the same cardinality. -/
theorem mk_space (ι : Type) [Infinite ι] : #(Space ι) = #(Letter ι) := by
  let f : Space ι → Word ι ⊕ Letter ι
    | ordinary d => .inl d
    | added r => .inr (label ι r.val)
  have hi : Injective f := by
    rintro (d | r) (e | s) h
    · exact congrArg ordinary (Sum.inl.inj h)
    · cases h
    · cases h
    · exact congrArg added (Subtype.ext ((label ι).injective (Sum.inr.inj h)))
  refine le_antisymm ((mk_le_of_injective hi).trans_eq ?_) (mk_le_of_injective constant_injective)
  simp only [Word, mk_sum, mk_arrow, lift_id, mk_nat, mk_letter_pow]
  exact Cardinal.add_eq_self (aleph0_le_mk _)

/-! ## First letters and the countable chain condition -/

/-- First letters seen in a trace at level one. -/
private def letters (x : Space ι) : Set (Letter ι) :=
  (fun d : Word ι ↦ d 0) '' traceAt x 1

private theorem letters_countable (x : Space ι) : (letters x).Countable := by
  cases x with
  | ordinary d =>
    apply (countable_singleton (d 0)).mono
    rintro _ ⟨e, he, rfl⟩
    exact he 0 Nat.zero_lt_one
  | added r =>
    apply (countable_range fun n ↦ r.val.word n 0).mono
    rintro _ ⟨e, ⟨n, _, he⟩, rfl⟩
    exact ⟨n, (r.val.cell_subset n he 0 ((Nat.zero_le _).trans_lt (r.val.lt_len n))).symm⟩

/-- At words use the first letter. At a row omit any cell meeting the constant words. -/
def cover : Space ι → Set (Space ι)
  | ordinary d => basic (ordinary d) 1
  | added r => basic (added r) ((r.val.avoids (fun _ ↦ label ι r.val)).choose + 1)

/-- The cover consists of clopen sets. -/
theorem isClopen_cover (x : Space ι) : IsClopen (cover x) := by
  cases x <;> exact isClopen_basic _ _

/-- Each point belongs to its assigned member of the cover. -/
theorem self_mem_cover (x : Space ι) : x ∈ cover x := by
  cases x <;> exact self_mem_basic _ _

private theorem cover_subset (x : Space ι) : cover x ⊆ basic x 1 := by
  cases x with
  | ordinary _ => exact Subset.rfl
  | added _ => exact basic_anti _ (Nat.succ_le_succ (Nat.zero_le _))

private theorem cover_at_constant {a : Letter ι} {x : Space ι} (hx : constant a ∈ cover x) :
    cover x = basic (constant a) 1 := by
  cases x with
  | ordinary d =>
    exact congrArg enlarge (mem_cylinder_iff_eq.mp hx).symm
  | added r =>
    obtain ⟨n, hn, hc⟩ := hx
    have ha : a = label ι r.val := Row.letter_eq hc
    subst a
    exact (disjoint_left.mp (r.val.avoids (fun _ ↦ label ι r.val)).choose_spec
      ⟨n, Nat.le_of_lt hn, hc⟩ (self_mem_cylinder _ _)).elim

/-- The star of a union covers all constant words only for a selection as large as the space. -/
theorem large_star {S : Set (Space ι)}
    (h : ∀ a, ∃ x, constant a ∈ cover x ∧ ∃ y ∈ S, (cover x ∩ cover y).Nonempty) :
    #(Space ι) ≤ #S := by
  have hu : (⋃ y ∈ S, letters y) = Set.univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨x, hx, y, hy, hxy⟩ := h a
    obtain ⟨d, hd, hd'⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
      ((isClopen_cover _).isOpen.inter (isClopen_cover _).isOpen) hxy
    rw [cover_at_constant hx] at hd
    exact mem_iUnion₂.mpr ⟨y, hy, d, cover_subset y hd', hd 0 Nat.zero_lt_one⟩
  have hle : #(Letter ι) ≤ #S * ℵ₀ := by
    rw [← mk_univ, ← hu]
    refine (mk_biUnion_le letters S).trans (mul_le_mul_right ?_ _)
    exact ciSup_le' fun (y : S) ↦ le_aleph0_iff_set_countable.mpr (letters_countable y.val)
  rw [mk_space]
  by_contra! hlt
  exact (max_lt hlt aleph0_lt_mk).not_ge
    (hle.trans (mul_le_max_of_aleph0_le_right le_rfl))

/-- No neighbourhood, even as a subspace, satisfies the countable chain condition. -/
theorem not_ccc_of_interior {S : Set (Space ι)} (hS : (interior S).Nonempty) :
    ¬ ∀ A : Set (Set S), (∀ U ∈ A, IsOpen U ∧ U.Nonempty) → A.PairwiseDisjoint id →
      A.Countable := by
  intro h
  obtain ⟨W, hw, hp⟩ := branches isOpen_interior hS
  let V (a : Letter ι) : Set S := Subtype.val ⁻¹' W a
  have hn (a) : (V a).Nonempty := by
    obtain ⟨x, hx⟩ := (hw a).2.1
    exact ⟨⟨x, interior_subset ((hw a).2.2 hx)⟩, hx⟩
  have hd : Pairwise fun a b ↦ Disjoint (V a) (V b) :=
    fun _ _ hab ↦ disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hp hab) ha hb
  have hi : Injective V := by
    intro a b hab
    by_contra hne
    obtain ⟨x, hx⟩ := hn a
    exact disjoint_left.mp (hd hne) hx (hab ▸ hx)
  have hc : (range V).Countable := by
    apply h
    · rintro _ ⟨a, rfl⟩
      exact ⟨(hw a).1.isOpen.preimage continuous_subtypeVal, hn a⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
      exact hd fun he ↦ hne (congrArg V he)
  apply not_countable_univ (α := Letter ι)
  apply (hc.preimage hi).mono
  exact fun a _ ↦ ⟨a, rfl⟩

/-- The example with an alphabet of cardinality continuum. -/
abbrev Example := Space ℕ

/-- With a countable index set the resulting space has cardinality continuum. -/
theorem cardinality_continuum : #Example = 𝔠 := by
  rw [Example, mk_space, mk_letter, mk_nat, aleph0_power_aleph0]

end TopologyByExample.LabelledCylinders
