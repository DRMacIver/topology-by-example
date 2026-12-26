/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Tactic.DeriveCountable
import Mathlib.Topology.DiscreteSubset

/-!
# A fan of fences with a free ultrafilter at each vertex

Each vertex of a countable fan of fences becomes a countable set of isolated
points. At an edge, neighbourhoods meet each adjacent vertex set in a member
of a fixed free ultrafilter. This keeps the obstruction to star-finite
refinements while ensuring that every compact subset is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.UltrafilterFenceFan

/-- A point of the fan, with the last coordinate indexing the vertex set. -/
inductive Space
  | apex
  | edge (m n : ℕ)
  | vertex (m n k : ℕ)
  deriving Countable

open Space

instance : Nontrivial Space := ⟨apex, edge 0 0, by simp⟩

/-- The tail including the apex and all points of height at least the given bound. -/
def tail (N : ℕ) : Set Space :=
  {x | match x with
    | apex => True
    | edge _ n | vertex _ n _ => N ≤ n}

/-- The set of points belonging to arm m. -/
def arm (m : ℕ) : Set Space :=
  {x | match x with
    | apex => False
    | edge i _ | vertex i _ _ => i = m}

/-- An edge with all the points of its two adjacent vertex sets. -/
def patch (m n : ℕ) : Set Space :=
  insert (edge m n) (range (vertex m n) ∪ range (vertex m (n + 1)))

/-- A set meets a vertex set in a member of the fixed free ultrafilter. -/
abbrev large (U : Set Space) (m n : ℕ) : Prop :=
  vertex m n ⁻¹' U ∈ (hyperfilter ℕ).toFilter

variable {U V : Set Space} {m n : ℕ}

theorem large.mono (h : large U m n) (h' : U ⊆ V) : large V m n :=
  mem_of_superset h (preimage_mono h')

theorem large.inter (h : large U m n) (h' : large V m n) : large (U ∩ V) m n :=
  inter_mem h h'

theorem large_of_forall (h : ∀ k, vertex m n k ∈ U) : large U m n :=
  mem_of_superset univ_mem (fun k _ ↦ h k)

theorem tail_antitone : Antitone tail := by
  intro m n h x hx
  cases x with
  | apex => trivial
  | edge _ _ | vertex _ _ _ => exact h.trans hx

instance : TopologicalSpace Space where
  IsOpen W := (∀ i j, edge i j ∈ W → large W i j ∧ large W i (j + 1)) ∧
    (apex ∈ W → ∃ k, tail k ⊆ W)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨large_of_forall fun _ ↦ trivial, large_of_forall fun _ ↦ trivial⟩,
    fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter W Z hw hz := by
    constructor
    · intro i j he
      obtain ⟨h₁, h₂⟩ := hw.1 i j he.1
      obtain ⟨h₃, h₄⟩ := hz.1 i j he.2
      exact ⟨h₁.inter h₃, h₂.inter h₄⟩
    · intro hp
      obtain ⟨a, ha⟩ := hw.2 hp.1
      obtain ⟨b, hb⟩ := hz.2 hp.2
      exact ⟨max a b, subset_inter ((tail_antitone (le_max_left _ _)).trans ha)
        ((tail_antitone (le_max_right _ _)).trans hb)⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro i j ⟨W, hw, he⟩
      obtain ⟨h₁, h₂⟩ := (hs _ hw).1 i j he
      exact ⟨h₁.mono (subset_sUnion_of_mem hw), h₂.mono (subset_sUnion_of_mem hw)⟩
    · rintro ⟨W, hw, hp⟩
      obtain ⟨k, hk⟩ := (hs _ hw).2 hp
      exact ⟨k, hk.trans (subset_sUnion_of_mem hw)⟩

theorem open_vertex (m n k : ℕ) : IsOpen ({vertex m n k} : Set Space) := by
  refine ⟨fun i j h ↦ ?_, fun h ↦ ?_⟩ <;> cases mem_singleton_iff.mp h

theorem open_patch (m n : ℕ) : IsOpen (patch m n) := by
  refine ⟨fun i j h ↦ ?_, by simp [patch]⟩
  obtain ⟨rfl, rfl⟩ : i = m ∧ j = n := by simpa [patch] using h
  exact ⟨large_of_forall fun k ↦ Or.inr (Or.inl (mem_range_self k)),
    large_of_forall fun k ↦ Or.inr (Or.inr (mem_range_self k))⟩

theorem open_tail (N : ℕ) : IsOpen (tail N) :=
  ⟨fun _ _ h ↦ ⟨large_of_forall fun _ ↦ h, large_of_forall fun _ ↦ Nat.le.step h⟩,
    fun _ ↦ ⟨N, subset_rfl⟩⟩

theorem open_arm (m : ℕ) : IsOpen (arm m) :=
  ⟨fun _ _ h ↦ ⟨large_of_forall fun _ ↦ h, large_of_forall fun _ ↦ h⟩, fun h ↦ False.elim h⟩

/-- Remove the isolated points, then the edges, leaving only the apex. -/
theorem scattered : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_cases hv : ∃ i j k, vertex i j k ∈ s
  · obtain ⟨i, j, k, h⟩ := hv
    exact ⟨_, h, _, (open_vertex i j k).mem_nhds rfl, inter_subset_left⟩
  push Not at hv
  by_cases he : ∃ i j, edge i j ∈ s
  · obtain ⟨i, j, h⟩ := he
    refine ⟨_, h, _, (open_patch i j).mem_nhds (Or.inl rfl), ?_⟩
    rintro _ ⟨rfl | ⟨k, rfl⟩ | ⟨k, rfl⟩, hx⟩
    · rfl
    · exact (hv _ _ _ hx).elim
    · exact (hv _ _ _ hx).elim
  push Not at he
  obtain ⟨x, hx⟩ := hs
  have only : s ⊆ {apex} := by
    rintro (_ | ⟨i, j⟩ | ⟨i, j, k⟩) h
    · rfl
    · exact (he _ _ h).elim
    · exact (hv _ _ _ h).elim
  exact ⟨_, (show x = apex from only hx) ▸ hx, univ, univ_mem, inter_subset_right.trans only⟩

/-! ## Compact subsets -/

private theorem thin {s : Set ℕ} (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ tᶜ ∈ hyperfilter ℕ := by
  let e := hs.natEmbedding s
  let f : ℕ → ℕ := Subtype.val ∘ e
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let t (a : ℕ) := range fun k ↦ f (2 * k + a)
  have hsub (a) : t a ⊆ s := by
    rintro _ ⟨k, rfl⟩
    exact (e _).property
  have hinf (a) : (t a).Infinite := by
    apply infinite_range_of_injective
    intro j k he
    have := hf he
    omega
  rcases (hyperfilter ℕ).mem_or_compl_mem (t 0) with h | h
  · refine ⟨t 1, hsub 1, hinf 1, mem_of_superset h ?_⟩
    rintro _ ⟨k, rfl⟩ ⟨j, he⟩
    have := hf he
    omega
  · exact ⟨t 0, hsub 0, hinf 0, h⟩

private theorem closed_sparse (m n : ℕ) {s : Set ℕ} (hs : sᶜ ∈ hyperfilter ℕ) :
    IsClosed (vertex m n '' s) := by
  have h (i j : ℕ) : large (vertex m n '' s)ᶜ i j := by
    apply mem_of_superset hs
    rintro k hk ⟨l, hl, he⟩
    exact hk ((vertex.inj he).2.2 ▸ hl)
  refine isOpen_compl_iff.mp ⟨fun i j _ ↦ ⟨h i j, h i (j + 1)⟩, fun _ ↦ ⟨n + 1, ?_⟩⟩
  rintro _ hx ⟨k, _, rfl⟩
  exact Nat.not_succ_le_self n hx

private theorem compact_trace {K : Set Space} (hk : IsCompact K) (m n : ℕ) :
    (vertex m n ⁻¹' K).Finite := by
  by_contra hi
  obtain ⟨s, hs, hinf, h⟩ := thin hi
  have hc := hk.of_isClosed_subset (closed_sparse m n h) (image_subset_iff.mpr hs)
  have hd : IsDiscrete (vertex m n '' s) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨k, h, rfl⟩
    exact ⟨_, open_vertex m n k, inter_eq_left.mpr
      (singleton_subset_iff.mpr (mem_image_of_mem _ h))⟩
  exact (hinf.image (show Function.Injective (vertex m n) from
    fun _ _ he ↦ (vertex.inj he).2.2).injOn) (hc.finite hd)

private def low (N : ℕ) : Set Space :=
  {x | match x with
    | apex => False
    | edge _ n => n < N
    | vertex _ n _ => n ≤ N}

private theorem open_low (N : ℕ) : IsOpen (low N) :=
  ⟨fun _ _ h ↦ ⟨large_of_forall fun _ ↦ Nat.le_of_lt h, large_of_forall fun _ ↦ h⟩,
    fun h ↦ False.elim h⟩

private theorem avoids_tail {K : Set Space} (hk : IsCompact K) (hp : apex ∉ K) :
    ∃ n, tail n ⊆ Kᶜ := by
  have h : K ⊆ ⋃ n, low n := by
    intro x hx
    cases x with
    | apex => exact (hp hx).elim
    | edge _ n => exact mem_iUnion.mpr ⟨n + 1, Nat.lt_succ_self n⟩
    | vertex _ n _ => exact mem_iUnion.mpr ⟨n, Nat.le_refl n⟩
  have hm : Monotone low := by
    intro i j hij x hx
    cases x with
    | apex => exact False.elim hx
    | edge _ _ => exact lt_of_lt_of_le hx hij
    | vertex _ _ _ => exact le_trans hx hij
  obtain ⟨n, hn⟩ := hk.elim_directed_cover low open_low h hm.directed_le
  refine ⟨n + 1, fun x hx hk ↦ ?_⟩
  have h' := hn hk
  cases x with
  | apex => exact hp hk
  | edge _ _ => exact Nat.not_succ_le_self n (le_trans hx (Nat.le_of_lt h'))
  | vertex _ _ _ => exact Nat.not_succ_le_self n (le_trans hx h')

/-- Compact subsets of the fan are closed. -/
theorem kc : KCSpace Space where
  isClosed_of_isCompact K hk := by
    have h (i j) : large Kᶜ i j := (compact_trace hk i j).compl_mem_hyperfilter
    exact isOpen_compl_iff.mp ⟨fun i j _ ↦ ⟨h i j, h i (j + 1)⟩, avoids_tail hk⟩

/-! ## Locally finite refinements -/

private theorem in_arm {x : Space} (h : x ≠ apex) : ∃ m, x ∈ arm m := by
  cases x with
  | apex => exact (h rfl).elim
  | edge m _ | vertex m _ _ => exact ⟨m, rfl⟩

private theorem patch_arm (m n : ℕ) : patch m n ⊆ arm m := by
  rintro _ (rfl | ⟨_, rfl⟩ | ⟨_, rfl⟩) <;> rfl

private theorem arm_unique {x : Space} (h : x ∈ arm m) (h' : x ∈ arm n) : m = n := by
  cases x with
  | apex => exact False.elim h
  | edge i _ | vertex i _ _ => exact (show i = m from h).symm.trans h'

private theorem low_patch {N : ℕ} (hn : n < N) {x : Space} (hx : x ∈ patch m n) :
    x ∉ tail (N + 1) := by
  rcases hx with rfl | ⟨k, rfl⟩ | ⟨k, rfl⟩
  · exact not_le.mpr (Nat.lt_succ_of_lt hn)
  · exact not_le.mpr (Nat.lt_succ_of_lt hn)
  · exact not_le.mpr (Nat.succ_lt_succ hn)

private theorem local_patches (N : ℕ) (W : ℕ × Fin N → Set Space)
    (hw : ∀ p, W p ⊆ patch p.1 p.2) :
    LocallyFinite (fun v : ↥(insert (tail N) (range W)) ↦ (v : Set Space)) := by
  apply locallyFinite_subtype_iff.mpr
  intro x
  by_cases he : x = apex
  · subst x
    refine ⟨tail (N + 1), (open_tail _).mem_nhds trivial, (finite_singleton (tail N)).subset ?_⟩
    rintro _ ⟨h | ⟨p, rfl⟩, y, hy, ht⟩
    · exact h
    · exact (low_patch p.2.isLt (hw p hy) ht).elim
  obtain ⟨i, hi⟩ := in_arm he
  refine ⟨arm i, (open_arm i).mem_nhds hi,
    ((finite_range fun n : Fin N ↦ W (i, n)).insert (tail N)).subset ?_⟩
  rintro _ ⟨h | ⟨⟨m, n⟩, rfl⟩, y, hy, ha⟩
  · exact Or.inl h
  · have he : m = i := arm_unique (patch_arm _ _ (hw (m, n) hy)) ha
    exact Or.inr ⟨n, by rw [he]⟩

private theorem add_singletons {A : Set (Set Space)} (ho : ∀ a ∈ A, IsOpen a)
    (hf : LocallyFinite fun a : A ↦ (a : Set Space))
    (hi : ∀ x ∉ ⋃₀ A, IsOpen ({x} : Set Space)) :
    LocallyFinite (fun w : ↥(A ∪ (fun x ↦ {x}) '' (⋃₀ A)ᶜ) ↦ (w : Set Space)) := by
  apply locallyFinite_subtype_iff.mpr
  intro x
  have hv : ∃ v ∈ 𝓝 x, ∀ y ∈ v, y ∉ ⋃₀ A → y = x := by
    by_cases hx : x ∈ ⋃₀ A
    · exact ⟨_, (isOpen_sUnion ho).mem_nhds hx, fun _ hy h ↦ (h hy).elim⟩
    · exact ⟨_, (hi x hx).mem_nhds rfl, fun _ hy _ ↦ hy⟩
  obtain ⟨v, hv, h'⟩ := hv
  obtain ⟨u, hu, hfin⟩ := locallyFinite_subtype_iff.mp hf x
  refine ⟨u ∩ v, inter_mem hu hv, (hfin.insert {x}).subset ?_⟩
  rintro _ ⟨ha | ⟨y, hy, rfl⟩, z, hz, hzu, hzv⟩
  · exact Or.inr ⟨ha, z, hz, hzu⟩
  · obtain rfl := mem_singleton_iff.mp hz
    exact Or.inl (congrArg (fun a : Space ↦ ({a} : Set Space)) (h' _ hzv hy))

/-- Use one tail, finitely many patches on each arm and isolated singletons. -/
theorem paracompact : ParacompactSpace Space := by
  apply paracompactSpace_iff_sets.mpr
  intro U ho hc
  choose C hm hx using Refinements.member hc
  obtain ⟨N, hn⟩ := (ho _ (hm apex)).2 (hx apex)
  let W (p : ℕ × Fin N) := C (edge p.1 p.2) ∩ patch p.1 p.2
  let A := insert (tail N) (range W)
  have hA : ∀ a ∈ A, IsOpen a := by
    rintro _ (rfl | ⟨p, rfl⟩)
    · exact open_tail N
    · exact (ho _ (hm _)).inter (open_patch _ _)
  have hr : ∀ x ∉ ⋃₀ A, IsOpen ({x} : Set Space) := by
    intro x h
    cases x with
    | vertex m n k => exact open_vertex m n k
    | apex => exact (h ⟨_, Or.inl rfl, trivial⟩).elim
    | edge m n =>
      rcases le_or_gt N n with he | he
      · exact (h ⟨_, Or.inl rfl, he⟩).elim
      exact (h ⟨_, Or.inr (mem_range_self (m, ⟨n, he⟩)), hx _, Or.inl rfl⟩).elim
  have hfin := local_patches N W fun _ ↦ inter_subset_right
  refine ⟨_, ?_, ?_, add_singletons hA hfin hr, ?_⟩
  · rintro _ (ha | ⟨x, h, rfl⟩)
    · exact hA _ ha
    · exact hr x h
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ ⋃₀ A
    · obtain ⟨u, hu, h⟩ := h
      exact mem_sUnion.mpr ⟨_, Or.inl hu, h⟩
    exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, h, rfl⟩, rfl⟩
  · rintro _ ((rfl | ⟨p, rfl⟩) | ⟨x, _, rfl⟩)
    · exact ⟨_, hm apex, hn⟩
    · exact ⟨_, hm (edge p.1 p.2), inter_subset_left⟩
    · exact ⟨_, hm x, singleton_subset_iff.mpr (hx x)⟩

/-! ## Failure of star-finite refinements -/

private theorem overlap (hu : IsOpen U) (hv : IsOpen V) (h : edge m n ∈ U)
    (h' : edge m (n + 1) ∈ V) : (U ∩ V).Nonempty := by
  have hm := (hu.1 m n h).2.inter (hv.1 m _ h').1
  obtain ⟨k, hk⟩ := Filter.nonempty_of_mem hm
  exact ⟨vertex m (n + 1) k, hk⟩

/-- Finite stars would propagate a finite cover at one level down to the bottom. -/
theorem not_stronglyParacompact : ¬StronglyParacompactSpace Space := by
  intro h
  let A := {U : Set Space | IsOpen U ∧ {m | edge m 0 ∈ U}.Finite}
  have hc : ⋃₀ A = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases he : x = apex
    · subst x
      exact mem_sUnion.mpr ⟨tail 1, ⟨open_tail 1, finite_empty.subset
        fun _ hx ↦ (Nat.not_succ_le_zero 0 hx).elim⟩, trivial⟩
    obtain ⟨m, hm⟩ := in_arm he
    exact mem_sUnion.mpr ⟨arm m, ⟨open_arm m, (finite_singleton m).subset fun _ hx ↦ hx⟩, hm⟩
  obtain ⟨B, hr, hf⟩ := h.refineCover A (fun _ hu ↦ hu.1) hc
  have hr₀ := hr 0
  choose W hw he using fun n i ↦ Refinements.member hr₀.cover (edge i n)
  obtain ⟨T, ht, hp⟩ := Refinements.member hr₀.cover apex
  obtain ⟨N, hn⟩ := (hr₀.isOpen T ht).2 hp
  have start : (range (W N)).Finite := by
    apply (hf T ht).subset
    rintro _ ⟨i, rfl⟩
    exact ⟨hw N i, edge i N, he N i, hn (Nat.le_refl N)⟩
  have down (n : ℕ) : (range (W n)).Finite → (range (W 0)).Finite := by
    induction n with
    | zero => exact id
    | succ n ih =>
      intro hfin
      have hs := hfin.biUnion (t := fun t ↦ {u ∈ B 0 | (u ∩ t).Nonempty})
        (by rintro _ ⟨i, rfl⟩; exact hf _ (hw (n + 1) i))
      apply ih
      apply hs.subset
      rintro _ ⟨i, rfl⟩
      exact mem_biUnion (mem_range_self i) ⟨hw n i, overlap
        (hr₀.isOpen _ (hw n i)) (hr₀.isOpen _ (hw (n + 1) i)) (he n i) (he (n + 1) i)⟩
  have hfin : (⋃ U ∈ range (W 0), {i | edge i 0 ∈ U}).Finite := by
    apply (down N start).biUnion
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hu, hs⟩ := hr₀.refines _ (hw 0 i)
    exact hu.2.subset fun _ hx ↦ hs hx
  exact infinite_univ (α := ℕ) (hfin.subset fun i _ ↦ mem_biUnion (mem_range_self i) (he 0 i))

end TopologyByExample.UltrafilterFenceFan
