/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Cardinals.Basic

/-!
# A star-compact space with large cellularity

On each branch the minimal neighbourhoods of the markers exhaust the branch.
At the apex the neighbourhoods see just the isolated points beyond a uniform
level. In every cover, the star of any member containing the apex covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.BranchStars

/-- The set of labels has cardinality strictly above the continuum. -/
abbrev Label := Set (Set ℕ)

/-- Each branch consists of isolated points and markers, one pair per level. -/
inductive Space
  | dot : Label → ℕ → Space
  | mark : Label → ℕ → Space
  | apex : Space

open Space

instance : Nontrivial Space := ⟨apex, dot ∅ 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ i n, mark i n ∈ U → ∀ m ≤ n, mark i m ∈ U ∧ dot i m ∈ U) ∧
    (apex ∈ U → ∃ n : ℕ, ∀ m ≥ n, ∀ i, dot i m ∈ U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    constructor
    · intro i n hi m hm
      exact ⟨⟨(hu.1 i n hi.1 m hm).1, (hv.1 i n hi.2 m hm).1⟩,
        (hu.1 i n hi.1 m hm).2, (hv.1 i n hi.2 m hm).2⟩
    intro ha
    obtain ⟨n, hn⟩ := hu.2 ha.1
    obtain ⟨m, hm⟩ := hv.2 ha.2
    exact ⟨max n m, fun k hk i ↦ ⟨hn k (le_of_max_le_left hk) i, hm k (le_of_max_le_right hk) i⟩⟩
  isOpen_sUnion S h := by
    constructor
    · intro i n hi m hm
      obtain ⟨U, hu, hi⟩ := mem_sUnion.mp hi
      obtain ⟨ha, hb⟩ := (h U hu).1 i n hi m hm
      exact ⟨mem_sUnion.mpr ⟨_, hu, ha⟩, mem_sUnion.mpr ⟨_, hu, hb⟩⟩
    intro ha
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp ha
    obtain ⟨n, hn⟩ := (h U hu).2 ha
    exact ⟨n, fun m hm i ↦ mem_sUnion.mpr ⟨_, hu, hn m hm i⟩⟩

private def block (i : Label) (n : ℕ) : Set Space :=
  {x | match x with
    | dot j m | mark j m => i = j ∧ m ≤ n
    | apex => False}

private def tail (n : ℕ) : Set Space :=
  {x | match x with
    | dot _ m => n ≤ m
    | mark _ _ => False
    | apex => True}

private theorem open_dot (i : Label) (n : ℕ) : IsOpen ({dot i n} : Set Space) :=
  ⟨by simp, by simp⟩

private theorem open_block (i : Label) (n : ℕ) : IsOpen (block i n) := by
  refine ⟨fun j k h m hm ↦ ?_, fun h ↦ False.elim h⟩
  exact ⟨⟨h.1, hm.trans h.2⟩, h.1, hm.trans h.2⟩

private theorem open_tail (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ _ h ↦ False.elim h, fun _ ↦ ⟨n, fun _ h _ ↦ h⟩⟩

private def layer (n : ℕ) : Set (Set Space) :=
  insert (tail n) (range (fun i ↦ block i n) ∪ range (fun i ↦ ({dot i n} : Set Space)))

private theorem basis : IsTopologicalBasis (⋃ n, layer n) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨n, h⟩ := mem_iUnion.mp hu
    rcases h with rfl | (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact open_tail n
    · exact open_block i n
    · exact open_dot i n
  rintro (⟨i, n⟩ | ⟨i, n⟩ | _) U hx hu
  · exact ⟨{dot i n}, mem_iUnion.mpr ⟨n, .inr (.inr ⟨i, rfl⟩)⟩, rfl, singleton_subset_iff.mpr hx⟩
  · refine ⟨block i n, mem_iUnion.mpr ⟨n, .inr (.inl ⟨i, rfl⟩)⟩,
      ⟨rfl, le_rfl⟩, ?_⟩
    intro y hy
    cases y with
    | apex => contradiction
    | mark j m =>
      obtain ⟨rfl, hm⟩ : i = j ∧ m ≤ n := hy
      exact (hu.1 i n hx m hm).1
    | dot j m =>
      obtain ⟨rfl, hm⟩ : i = j ∧ m ≤ n := hy
      exact (hu.1 i n hx m hm).2
  · obtain ⟨n, hn⟩ := hu.2 hx
    refine ⟨tail n, mem_iUnion.mpr ⟨n, .inl rfl⟩, trivial, ?_⟩
    intro y hy
    cases y with
    | apex => exact hx
    | mark _ _ => contradiction
    | dot j m => exact hn m hy j

private def label : Space → Label
  | dot i _ | mark i _ => i
  | apex => ∅

private theorem label_block {i : Label} {n : ℕ} {x : Space} (hx : x ∈ block i n) :
    i = label x := by
  cases x with
  | apex => contradiction
  | dot _ _ | mark _ _ => exact hx.1

private theorem finite_layer (n : ℕ) : LocallyFinite (fun b : layer n ↦ b.val) := by
  have branch (i : Label) (m : ℕ) :
      {b : layer n | (b.val ∩ block i m).Nonempty}.Finite := by
    have hf : ({tail n, block i n, {dot i n}} : Set (Set Space)).Finite := by simp
    refine (hf.preimage (f := Subtype.val) Subtype.val_injective.injOn).subset ?_
    rintro ⟨U, hu⟩ ⟨x, hx, hy⟩
    change x ∈ U at hx
    change U ∈ ({tail n, block i n, {dot i n}} : Set (Set Space))
    rcases hu with rfl | (⟨j, rfl⟩ | ⟨j, rfl⟩)
    · exact .inl rfl
    · have e : i = j := (label_block hy).trans (label_block hx).symm
      subst j
      exact .inr (.inl rfl)
    · obtain rfl : x = dot j n := hx
      have e : i = j := label_block hy
      subst j
      exact .inr (.inr rfl)
  intro x
  cases x with
  | mark i m => exact ⟨_, (open_block i m).mem_nhds ⟨rfl, le_rfl⟩, branch i m⟩
  | dot i m => exact ⟨_, (open_block i m).mem_nhds ⟨rfl, le_rfl⟩, branch i m⟩
  | apex =>
    have hf : ({tail n} : Set (Set Space)).Finite := finite_singleton _
    refine ⟨_, (open_tail (n + 1)).mem_nhds trivial,
      (hf.preimage (f := Subtype.val) Subtype.val_injective.injOn).subset ?_⟩
    rintro ⟨U, hu⟩ ⟨x, hx, hy⟩
    change x ∈ U at hx
    rcases hu with h | (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact h
    · cases x with
      | apex => contradiction
      | dot j m => exact ((Nat.not_succ_le_self n) (le_trans hy hx.2)).elim
      | mark _ _ => contradiction
    · obtain rfl : x = dot i n := hx
      exact (Nat.not_succ_le_self n hy).elim

/-- Each layer of the displayed base is locally finite. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase Space :=
  ⟨⟨layer, basis, finite_layer⟩⟩

/-- The star of a single cover member containing the apex covers the space. -/
theorem starCompact : StarCover.StarCompact Space := by
  intro 𝒰 ho hc
  obtain ⟨V, hv, ha⟩ := mem_sUnion.mp (show apex ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
  obtain ⟨n, hn⟩ := (ho V hv).2 ha
  refine ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton _, eq_univ_of_forall ?_⟩
  have reach (i : Label) (m : ℕ) : ∃ W ∈ 𝒰, mark i m ∈ W ∧ dot i m ∈ W ∧
      (W ∩ V).Nonempty := by
    obtain ⟨W, hw, hx⟩ := mem_sUnion.mp
      (show mark i (max m n) ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
    have h := (ho W hw).1 i _ hx
    obtain ⟨hm, hd⟩ := h m (le_max_left _ _)
    exact ⟨W, hw, hm, hd, dot i n, (h n (le_max_right _ _)).2, hn n le_rfl i⟩
  intro x
  apply StarCover.mem_family_star.mpr
  cases x with
  | apex => exact ⟨V, hv, ha, V, rfl, apex, ha, ha⟩
  | dot i m =>
    obtain ⟨W, hw, -, hd, h⟩ := reach i m
    exact ⟨W, hw, hd, V, rfl, h⟩
  | mark i m =>
    obtain ⟨W, hw, hm, -, h⟩ := reach i m
    exact ⟨W, hw, hm, V, rfl, h⟩

private theorem large : 𝔠 < #Label := by
  unfold Label
  rw [mk_set, mk_set, mk_nat, two_power_aleph0]
  exact cantor _

/-- A dense set has to contain an isolated point from every branch. -/
theorem not_smallDensity : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have hs : Function.Surjective (fun z : D ↦ label z.val) :=
    fun i ↦ ⟨⟨dot i 0, hd.mem_of_isOpen_singleton (open_dot i 0)⟩, rfl⟩
  exact large.not_ge ((mk_le_of_surjective hs).trans hn)

/-- Every neighbourhood of the apex contains a whole level of isolated points. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out apex
  obtain ⟨W, hs, ho, ha⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := ho.2 ha
  let f (i : Label) : U := ⟨dot i n, hs (hn n le_rfl i)⟩
  have hi : Function.Injective f := fun _ _ he ↦ congrArg (fun x : U ↦ label x.val) he
  let P (i : Label) : Set U := {f i}
  have hp : (range P).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact disjoint_left.mpr fun x hx hy ↦ he (congrArg P (hi
      ((show x = f i from hx).symm.trans (show x = f j from hy))))
  have hopen (i : Label) : IsOpen (P i) := by
    have e : P i = Subtype.val ⁻¹' ({dot i n} : Set Space) := by
      ext x
      exact Subtype.ext_iff
    rw [e]
    exact (open_dot i n).preimage continuous_subtypeVal
  have hm := hc (range P) (forall_mem_range.mpr fun i ↦ ⟨hopen i, singleton_nonempty _⟩) hp
  have hinj : Function.Injective P := singleton_injective.comp hi
  have hcnt : (univ : Set Label).Countable := by
    simpa only [preimage_range] using hm.preimage hinj
  exact large.not_ge ((mk_le_aleph0_iff.mpr (countable_univ_iff.mp hcnt)).trans
    aleph0_le_continuum)

end TopologyByExample.BranchStars
