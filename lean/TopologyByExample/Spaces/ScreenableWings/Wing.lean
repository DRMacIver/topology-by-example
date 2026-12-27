/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Separation.Regular

/-!
# Split wings on the sequence space of countable ordinals

Use two copies of the space of sequences of countable ordinals.
Their basic open cylinders are extended by isolated points indexed by
entwined initial segments. Finitely many tests, constant on the cylinder,
determine which isolated points to include.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

/-- The sequences labelling each copy. -/
abbrev F := ℕ → OmegaOne

/-- A natural-valued test on the sequences. -/
abbrev Label := F → ℕ

/-- Agreement through the first n coordinates. -/
def Same (n : ℕ) (x y : F) : Prop := ∀ i < n, x i = y i

variable {x y z : F} {n m : ℕ}

theorem Same.refl (n) (x) : Same n x x := fun _ _ ↦ rfl

theorem Same.symm (h : Same n x y) : Same n y x := fun i hi ↦ (h i hi).symm

theorem Same.trans (h : Same n x y) (h' : Same n y z) : Same n x z :=
  fun i hi ↦ (h i hi).trans (h' i hi)

theorem Same.shorten (h : Same n x y) (hm : m ≤ n) : Same m x y :=
  fun i hi ↦ h i (hi.trans_le hm)

/-- Strict alternation of the two prefixes. -/
def Entwined (n : ℕ) (x y : F) : Prop :=
  ∀ i < n, x i < y i ∧ (i+1 < n → y i < x (i+1))

/-- An isolated point and the data prescribing the wings it meets. -/
structure Edge where
  /-- A sequence on each side. -/
  ends : Bool → F
  /-- Common length of the two prefixes. -/
  len : ℕ
  /-- The two prefixes alternate. -/
  twist : Entwined len (ends false) (ends true)
  /-- Values assigned to all the possible tests. -/
  table : Label → ℕ

/-- The two copies and their isolated links. -/
inductive Space
  | vertex (s : Bool) (x : F)
  | link (e : Edge)

open Space

/-- The length must be positive and the demanded tests must all be
constant on the cylinder. -/
def Fits (x : F) (n : ℕ) (L : Finset Label) : Prop :=
  0 < n ∧ ∀ g ∈ L, ∀ y, Same n x y → g y = g x

/-- A basic cylinder together with its isolated wing. -/
def wing (s : Bool) (x : F) (n : ℕ) (L : Finset Label) : Set Space :=
  {p | match p with
    | vertex t y => s = t ∧ Same n x y
    | link e => n ≤ e.len ∧ Same n x (e.ends s) ∧ ∀ g ∈ L, e.table g = g x}

variable {L M : Finset Label} {s t : Bool}

theorem fits_empty (x : F) (hn : 0 < n) : Fits x n ∅ :=
  ⟨hn, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩

theorem Fits.longer (h : Fits x n L) (hn : n ≤ m) : Fits x m L :=
  ⟨h.1.trans_le hn, fun g hg y hy ↦ h.2 g hg y (hy.shorten hn)⟩

theorem Fits.combine (h : Fits x n L) (h' : Fits x m M) [DecidableEq Label] :
    Fits x (max n m) (L ∪ M) := by
  refine ⟨h.1.trans_le (le_max_left _ _), ?_⟩
  intro g hg
  rcases Finset.mem_union.mp hg with h₁ | h₂
  · exact (h.longer (le_max_left _ _)).2 g h₁
  exact (h'.longer (le_max_right _ _)).2 g h₂

theorem Fits.recentre (h : Fits x n L) (he : Same n x y) : Fits y n L :=
  ⟨h.1, fun g hg z hz ↦ (h.2 g hg z (he.trans hz)).trans (h.2 g hg y he).symm⟩

theorem centre (s : Bool) (x : F) (n : ℕ) (L : Finset Label) : vertex s x ∈ wing s x n L :=
  ⟨rfl, Same.refl n x⟩

theorem wing_mono (hn : n ≤ m) (hL : L ⊆ M) : wing s x m M ⊆ wing s x n L := by
  rintro (⟨t, y⟩ | e) hp
  · exact ⟨hp.1, hp.2.shorten hn⟩
  exact ⟨hn.trans hp.1, hp.2.1.shorten hn, fun g hg ↦ hp.2.2 g (hL hg)⟩

theorem Fits.wing_sub (h : Fits x n L) (he : Same n x y) : wing s y n L ⊆ wing s x n L := by
  rintro (⟨t, z⟩ | e) hp
  · exact ⟨hp.1, he.trans hp.2⟩
  exact ⟨hp.1, he.trans hp.2.1, fun g hg ↦ (hp.2.2 g hg).trans (h.2 g hg y he)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ s x, vertex s x ∈ U → ∃ n L, Fits x n L ∧ wing s x n L ⊆ U
  isOpen_univ := fun s x _ ↦ ⟨1, ∅, fits_empty x Nat.zero_lt_one, subset_univ _⟩
  isOpen_inter := by
    classical
    intro A B hA hB s x h
    obtain ⟨n, L, hl, ha⟩ := hA s x h.1
    obtain ⟨m, M, hm, hb⟩ := hB s x h.2
    exact ⟨_, _, hl.combine hm, subset_inter
      ((wing_mono (le_max_left _ _) Finset.subset_union_left).trans ha)
      ((wing_mono (le_max_right _ _) Finset.subset_union_right).trans hb)⟩
  isOpen_sUnion := by
    rintro S hs s x ⟨U, hu, hx⟩
    obtain ⟨n, L, hl, h⟩ := hs U hu s x hx
    exact ⟨n, L, hl, h.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set Space} :
    IsOpen U ↔ ∀ s x, vertex s x ∈ U → ∃ n L, Fits x n L ∧ wing s x n L ⊆ U := Iff.rfl

theorem Fits.opened (h : Fits x n L) (s : Bool) : IsOpen (wing s x n L) := by
  apply open_iff.mpr
  rintro _ y ⟨rfl, hy⟩
  exact ⟨_, _, h.recentre hy, h.wing_sub hy⟩

theorem open_link (e : Edge) : IsOpen ({link e} : Set Space) := by
  refine open_iff.mpr fun s x h ↦ ?_
  cases mem_singleton_iff.mp h

theorem Fits.add [DecidableEq Label] (h : Fits x n L) (g : Label)
    (hg : ∀ y, Same n x y → g y = g x) : Fits x n (insert g L) := by
  refine ⟨h.1, ?_⟩
  intro f hf
  rcases Finset.mem_insert.mp hf with rfl | hf
  · exact hg
  exact h.2 _ hf

instance : T1Space Space where
  t1 p := by
    apply isOpen_compl_iff.mp
    apply open_iff.mpr
    intro s x hp
    cases p with
    | link e =>
      refine ⟨_, _, fits_empty x (Nat.zero_lt_succ e.len), ?_⟩
      rintro _ h rfl
      exact (Nat.not_succ_le_self _) h.1
    | vertex t y =>
      by_cases he : x = y
      · subst y
        refine ⟨_, _, fits_empty x Nat.zero_lt_one, ?_⟩
        rintro _ h rfl
        exact hp (congrArg (fun s ↦ vertex s x) h.1)
      obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      refine ⟨_, _, fits_empty x (Nat.zero_lt_succ i), ?_⟩
      rintro _ h rfl
      exact hi (h.2 i (Nat.lt_succ_self _))

theorem Edge.different (e : Edge) (h : 0 < e.len) (hne : s ≠ t) :
    e.ends s 0 ≠ e.ends t 0 := by
  cases s <;> cases t
  · exact (hne rfl).elim
  · exact (e.twist _ h).1.ne
  · exact (e.twist _ h).1.ne'
  exact (hne rfl).elim

private theorem clopen_wing (s : Bool) (h : Fits x n L) :
    ∃ W, IsClopen W ∧ vertex s x ∈ W ∧ W ⊆ wing s x n L := by
  classical
  let g : Label := fun z ↦ if Same n x z then 1 else 0
  have hg (y z : F) (he : Same n y z) : g z = g y := by
    have hiff : Same n x z ↔ Same n x y :=
      ⟨fun h ↦ h.trans he.symm, fun h ↦ h.trans he⟩
    simp only [g, hiff]
  let M := insert g L
  have hm : Fits x n M := h.add g (hg x)
  refine ⟨wing s x n M, ⟨?_, hm.opened _⟩, centre _ _ _ _,
    wing_mono le_rfl (Finset.subset_insert _ _)⟩
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  intro t y hy
  have h' : Fits y n {g} := (fits_empty y h.1).add g (hg y)
  refine ⟨_, _, h', ?_⟩
  rintro (⟨u, z⟩ | e) hp hq
  · exact hy ⟨hq.1.trans hp.1.symm, hq.2.trans hp.2.symm⟩
  have hgy : g x = g y :=
    (hq.2.2 g (Finset.mem_insert_self _ _)).symm.trans (hp.2.2 g (Finset.mem_singleton_self _))
  have hxy : Same n x y := by
    by_contra hn
    simp [g, Same.refl n x, hn] at hgy
  have hst : s ≠ t := fun he ↦ hy ⟨he, hxy⟩
  exact e.different (h.1.trans_le hp.1) hst
    ((hq.2.1 0 h.1).symm.trans ((hxy 0 h.1).trans (hp.2.1 0 h.1)))

theorem clopen_basis (p : Space) (U : Set Space) (hu : U ∈ 𝓝 p) :
    ∃ W, IsClopen W ∧ p ∈ W ∧ W ⊆ U := by
  cases p with
  | link e =>
    exact ⟨{link e}, ⟨isClosed_singleton, open_link _⟩, rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩
  | vertex s x =>
    obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
    obtain ⟨_, _, h, hs⟩ := open_iff.mp ho s x hp
    obtain ⟨W, hw, hx, hsub⟩ := clopen_wing s h
    exact ⟨W, hw, hx, hsub.trans (hs.trans hv)⟩

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  intro p U hu
  obtain ⟨W, hw, hp, hs⟩ := clopen_basis p U hu
  exact ⟨W, hw.isOpen.mem_nhds hp, hw.isClosed, hs⟩

theorem side_closed (s : Bool) : IsClosed (range (vertex s)) := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  intro t y hy
  refine ⟨_, _, fits_empty y Nat.zero_lt_one, ?_⟩
  rintro _ h ⟨x, rfl⟩
  exact hy ⟨y, congrArg (fun b ↦ vertex b y) h.1.symm⟩

end TopologyByExample.ScreenableWings
