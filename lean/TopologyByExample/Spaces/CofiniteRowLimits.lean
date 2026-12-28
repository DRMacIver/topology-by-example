/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.PiBases

/-!
# Cofinite rows with prescribed limits

Add points to a sum of countable cofinite spaces. At each added point
take uniform tails over a prescribed set of rows. If every countable
collection of rows has a common limit, selections from a sequence of
nonempty open sets can be arranged to converge.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RowLimits

variable {I J : Type*}

/-- The rows and the points attached to them, with row sets prescribed by `S`. -/
inductive Space (S : J → Set I)
  /-- A point of row `i` at level `n`. -/
  | row (i : I) (n : ℕ)
  /-- A limit of the rows indexed by `S j`. -/
  | tip (j : J)

open Space

variable {S : J → Set I}

instance [Nonempty I] : Nontrivial (Space S) :=
  ⟨row (Classical.arbitrary I) 0, row (Classical.arbitrary I) 1, by simp⟩

instance : TopologicalSpace (Space S) where
  IsOpen U :=
    (∀ i n, row i n ∈ U → ∃ k, ∀ l ≥ k, row i l ∈ U) ∧
    (∀ j, tip j ∈ U → ∃ k, ∀ i ∈ S j, ∀ l ≥ k, row i l ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩, fun _ _ ↦ ⟨0, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro i n hn
      obtain ⟨k, hk⟩ := hu.1 i n hn.1
      obtain ⟨l, hl⟩ := hv.1 i n hn.2
      exact ⟨max k l, fun m hm ↦ ⟨hk m (le_of_max_le_left hm), hl m (le_of_max_le_right hm)⟩⟩
    intro j hj
    obtain ⟨k, hk⟩ := hu.2 j hj.1
    obtain ⟨l, hl⟩ := hv.2 j hj.2
    exact ⟨max k l, fun i hi m hm ↦
      ⟨hk i hi m (le_of_max_le_left hm), hl i hi m (le_of_max_le_right hm)⟩⟩
  isOpen_sUnion T ht := by
    constructor
    · intro i n hn
      obtain ⟨U, hu, h⟩ := mem_sUnion.mp hn
      obtain ⟨k, hk⟩ := (ht U hu).1 i n h
      exact ⟨k, fun m hm ↦ mem_sUnion.mpr ⟨U, hu, hk m hm⟩⟩
    intro j hj
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hj
    obtain ⟨k, hk⟩ := (ht U hu).2 j h
    exact ⟨k, fun i hi m hm ↦ mem_sUnion.mpr ⟨U, hu, hk i hi m hm⟩⟩

private def patch (A : Set I) (B : Set J) : Set (Space S) :=
  {x | match x with
    | row i _ => i ∈ A
    | tip j => j ∈ B}

private theorem open_patch {A : Set I} {B : Set J} (h : ∀ j ∈ B, S j ⊆ A) :
    IsOpen (patch (S := S) A B) :=
  ⟨fun _ _ hi ↦ ⟨0, fun _ _ ↦ hi⟩, fun j hj ↦ ⟨0, fun _ hi _ _ ↦ h j hj hi⟩⟩

private theorem closed_discrete_tips :
    IsClosed (range (tip : J → Space S)) ∧ IsDiscrete (range (tip : J → Space S)) := by
  constructor
  · refine isOpen_compl_iff.mp ⟨fun i _ _ ↦ ⟨0, fun _ _ ↦ by simp⟩, ?_⟩
    exact fun j hj ↦ (hj (mem_range_self j)).elim
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨j, rfl⟩
  refine ⟨patch univ {j}, open_patch (fun _ _ ↦ subset_univ _), ?_⟩
  ext x
  cases x <;> simp [patch]

private theorem closed_discrete_level (n : ℕ) :
    IsClosed (range (fun i ↦ row i n : I → Space S)) ∧
      IsDiscrete (range (fun i ↦ row i n : I → Space S)) := by
  constructor
  · have ha (i : I) (m : ℕ) (hm : n + 1 ≤ m) :
        row i m ∉ range (fun i ↦ row i n : I → Space S) := by
      rintro ⟨j, h⟩
      exact (Nat.ne_of_lt hm) (row.inj h).2
    exact isOpen_compl_iff.mp
      ⟨fun i _ _ ↦ ⟨n + 1, ha i⟩, fun _ _ ↦ ⟨n + 1, fun i _ ↦ ha i⟩⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨patch {i} ∅, open_patch (by simp), ?_⟩
  ext x
  cases x <;> simp [patch, eq_comm]

/-- The tips and then the levels give a cover by closed discrete sets. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace (Space S) := by
  let D : ℕ → Set (Space S)
    | 0 => range tip
    | n + 1 => range fun i ↦ row i n
  refine ⟨D, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · cases x with
    | row i n => exact mem_iUnion.mpr ⟨n + 1, i, rfl⟩
    | tip j => exact mem_iUnion.mpr ⟨0, j, rfl⟩
  cases n with
  | zero => exact closed_discrete_tips
  | succ n => exact closed_discrete_level n

private theorem tail_in_open (hs : ∀ j, (S j).Nonempty) {U : Set (Space S)}
    (ho : IsOpen U) (hne : U.Nonempty) : ∃ i k, ∀ l ≥ k, row i l ∈ U := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | row i n => exact ⟨i, ho.1 i n hx⟩
  | tip j =>
    obtain ⟨i, hi⟩ := hs j
    obtain ⟨k, hk⟩ := ho.2 j hx
    exact ⟨i, k, hk i hi⟩

private theorem convergent_selection (hs : ∀ j, (S j).Nonempty)
    (hc : ∀ f : ℕ → I, ∃ j, range f ⊆ S j) (U : ℕ → Set (Space S))
    (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty) :
    ∃ u : ℕ → Space S, (∀ n, u n ∈ U n) ∧ ∃ x, Tendsto u atTop (𝓝 x) := by
  choose i k hk using fun n ↦ tail_in_open hs (ho n) (hn n)
  obtain ⟨j, hj⟩ := hc i
  refine ⟨fun n ↦ row (i n) (max n (k n)), fun n ↦ hk n _ (le_max_right _ _), tip j, ?_⟩
  apply tendsto_nhds.mpr
  intro V hv hjv
  obtain ⟨N, hN⟩ := hv.2 j hjv
  exact (eventually_ge_atTop N).mono fun n hn' ↦
    hN _ (hj (mem_range_self n)) _ (hn'.trans (le_max_left _ _))

/-- The selected sequence with its limit is a compact transversal. -/
theorem compactBounded (hs : ∀ j, (S j).Nonempty)
    (hc : ∀ f : ℕ → I, ∃ j, range f ⊆ S j) : CompactBoundedSpace (Space S) := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := convergent_selection hs hc U ho hn
  exact ⟨_, hx.isCompact_insert_range, fun n ↦ ⟨_, hu n, Or.inr (mem_range_self n)⟩⟩

/-- Selections from every sequence of nonempty open sets can be made to converge. -/
theorem selectivelySequential (hs : ∀ j, (S j).Nonempty)
    (hc : ∀ f : ℕ → I, ∃ j, range f ⊆ S j) :
    SelectivelySequentiallyPseudocompactSpace (Space S) := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := convergent_selection hs hc U ho hn
  exact ⟨u, hu, x, id, strictMono_id, hx⟩

/-- The rows are disjoint nonempty open sets. -/
theorem not_ccc [Uncountable I] :
    ¬ (∀ T : Set (Set (Space S)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := by
  intro hc
  let f (i : I) : Set (Space S) := patch {i} ∅
  have hi : Function.Injective f := by
    intro i j he
    exact (show row i 0 ∈ f j by rw [← he]; exact rfl)
  have hs : (range f).Countable := by
    apply hc
    · rintro _ ⟨i, rfl⟩
      exact ⟨open_patch (by simp), row i 0, rfl⟩
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    refine disjoint_left.mpr ?_
    rintro (⟨k, n⟩ | ⟨l⟩) hx hy
    · exact hne (congrArg f ((show k = i from hx).symm.trans hy))
    exact hx
  exact not_countable_univ (α := I) ((hs.preimage hi).mono fun i _ ↦ mem_range_self (f := f) i)

/-- With a tip over every row at once, one open set in each cover is dense. -/
theorem quasiHClosed [Nonempty I] [Nonempty J] :
    QuasiHClosedSpace (Space (fun _ : J ↦ (univ : Set I))) := by
  intro T ho he
  let j := Classical.arbitrary J
  obtain ⟨U, hu, hj⟩ := mem_sUnion.mp (he.symm.subset (mem_univ (tip j)))
  obtain ⟨n, hn⟩ := (ho U hu).2 j hj
  refine ⟨{U}, singleton_subset_iff.mpr hu, finite_singleton _, fun x ↦ ⟨U, rfl, ?_⟩⟩
  refine mem_closure_iff.mpr fun V hv hx ↦ ?_
  obtain ⟨i, k, hk⟩ := tail_in_open (fun _ ↦ univ_nonempty) hv ⟨x, hx⟩
  exact ⟨_, hk (max k n) (le_max_left _ _), hn i (mem_univ _) _ (le_max_right _ _)⟩

/-- With just one row and all tips over it the space is hyperconnected. -/
theorem hyperconnected : PreirreducibleSpace (Space (fun _ : J ↦ (univ : Set Unit))) := by
  refine ⟨fun U V hu hv he he' ↦ ?_⟩
  rw [univ_inter] at he he' ⊢
  obtain ⟨⟨⟩, n, hn⟩ := tail_in_open (fun _ ↦ univ_nonempty) hu he
  obtain ⟨⟨⟩, k, hk⟩ := tail_in_open (fun _ ↦ univ_nonempty) hv he'
  exact ⟨_, hn (max n k) (le_max_left _ _), hk _ (le_max_right _ _)⟩

/-- One tip over each sequence of rows. -/
abbrev SequenceTips (I : Type*) := Space (range : (ℕ → I) → Set I)

private def cover (f : ℕ → I) : Set (SequenceTips I) := patch (range f) {f}

private theorem cover_open (f : ℕ → I) : IsOpen (cover f) :=
  open_patch (by rintro g rfl; exact subset_rfl)

private theorem cover_countable (f : ℕ → I) : (cover f).Countable := by
  let u : ℕ × ℕ → SequenceTips I := fun p ↦ row (f p.1) p.2
  refine ((countable_range u).insert (tip f)).mono ?_
  rintro (⟨i, n⟩ | ⟨g⟩) h
  · obtain ⟨m, hm⟩ := (show i ∈ range f from h)
    exact Or.inr ⟨(m, n), by simp [u, hm]⟩
  exact Or.inl (congrArg tip (show g = f from h))

private theorem cover_all : ⋃₀ range cover = (univ : Set (SequenceTips I)) := by
  refine eq_univ_of_forall ?_
  rintro (⟨i, n⟩ | ⟨f⟩)
  · exact mem_sUnion.mpr ⟨_, mem_range_self (fun _ ↦ i), (show i ∈ range (fun _ : ℕ ↦ i) from
      ⟨0, rfl⟩)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self f, rfl⟩

/-- A neighbourhood of each point uses only countably many rows. -/
theorem locallyCountable : LocallyCountableSpace (SequenceTips I) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨_, ⟨f, rfl⟩, hx⟩ := mem_sUnion.mp (cover_all.symm.subset (mem_univ x))
  exact ⟨_, (cover_open _).mem_nhds hx, cover_countable f⟩

/-- A countable union of cover members misses the whole neighbourhood of
a tip corresponding to a constant sequence. -/
theorem not_starLindelof [Uncountable I] : ¬ StarCover.StarLindelof (SequenceTips I) := by
  intro h
  obtain ⟨V, hv, hc, he⟩ := h (range cover) (by rintro _ ⟨f, rfl⟩; exact cover_open f) cover_all
  have hs : (⋃₀ V).Countable := (show V.Countable from hc).sUnion fun U hu ↦ by
    obtain ⟨f, rfl⟩ := hv hu
    exact cover_countable f
  let key : SequenceTips I → I
    | row i _ => i
    | tip f => f 0
  refine not_countable_univ (α := I) ((hs.image key).mono fun i _ ↦ ?_)
  let f : ℕ → I := fun _ ↦ i
  obtain ⟨_, ⟨g, rfl⟩, hg, x, hx, hx'⟩ :=
    StarCover.mem_star.mp (he.symm.subset (mem_univ (tip f)))
  have hg' : f = g := hg
  subst g
  refine ⟨x, hx, ?_⟩
  cases x with
  | row l n =>
    obtain ⟨m, hm⟩ := (show l ∈ range f from hx')
    exact hm.symm
  | tip t => exact congrFun (show t = f from hx') 0

/-- For one row its tails form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight (Space (fun _ : J ↦ (univ : Set Unit))) := by
  let U (k : ℕ) : Set (Space (fun _ : J ↦ (univ : Set Unit))) :=
    {x | match x with
      | row _ n => k ≤ n
      | tip _ => False}
  refine ⟨range U, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨k, rfl⟩
    exact ⟨⟨fun _ _ _ ↦ ⟨k, fun _ hn ↦ hn⟩, fun _ h ↦ False.elim h⟩, row () k, le_refl k⟩
  intro V hv hn
  obtain ⟨⟨⟩, k, hk⟩ := tail_in_open (fun _ ↦ univ_nonempty) hv hn
  refine ⟨_, mem_range_self k, ?_⟩
  rintro (⟨⟨⟩, n⟩ | ⟨j⟩) h
  · exact hk n h
  exact False.elim h

end TopologyByExample.RowLimits
