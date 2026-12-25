/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A zero-dimensional space with one point at the end of a tree of fans

The points of the space `Pt` are `p`, the points `star t` and the points `pt t m ξ`, where `t` is a
finite sequence of elements of `ω₁ × ω`, `m < ω` and `ξ < ω₁`. The points `pt t m ξ` are isolated,
and a neighbourhood of `star t` contains all but finitely many of the points `pt t m ξ` for every
`m`. A set of points other than `p`, open and closed in the space of these points, is small if for
every sequence `b` of elements of `ω₁ × ω` with initial segments `b|i` the set of all `m` for which
it contains `pt (b|i) m θ` does not belong to a fixed nonprincipal ultrafilter, for almost all `i`;
here `θ` is the least ordinal above all first coordinates of `b`. The complements of small sets are
the basic neighbourhoods of `p`. We show that `Pt` is a zero-dimensional Hausdorff space and
describe its compact subsets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingSpace

/-- Finite sequences of elements of `ω₁ × ω`, the last element first. -/
abbrev Node : Type := List (OmegaOne × ℕ)

/-- The points of the space. -/
inductive Pt : Type
  /-- The point at the end. -/
  | p : Pt
  /-- The centre of a fan. -/
  | star (t : Node) : Pt
  /-- The isolated points. -/
  | pt (t : Node) (m : ℕ) (ξ : OmegaOne) : Pt

/-- The least ordinal above all first coordinates of a sequence. -/
@[expose] noncomputable def theta (b : ℕ → OmegaOne × ℕ) : OmegaOne := sInf {θ | ∀ k, (b k).1 < θ}

theorem lt_theta (b : ℕ → OmegaOne × ℕ) (k : ℕ) : (b k).1 < theta b := by
  have h : {θ | ∀ k, (b k).1 < θ}.Nonempty := by
    obtain ⟨θ, hθ⟩ := OmegaOne.bddAbove_of_countable (countable_range fun k ↦ (b k).1)
    obtain ⟨θ', h⟩ := exists_gt θ
    exact ⟨θ', fun k ↦ (hθ (mem_range_self k)).trans_lt h⟩
  exact csInf_mem h k

theorem theta_le {b : ℕ → OmegaOne × ℕ} {θ : OmegaOne} (h : ∀ k, (b k).1 < θ) : theta b ≤ θ :=
  csInf_le' h

/-- The first condition on small sets: they are open and closed among the points other
than `p`. -/
@[expose] def Clop (Z : Set Pt) : Prop :=
  Pt.p ∉ Z ∧ (∀ t m, .star t ∈ Z → {ξ | Pt.pt t m ξ ∉ Z}.Finite) ∧
    ∀ t m, .star t ∉ Z → {ξ | Pt.pt t m ξ ∈ Z}.Finite

/-- The second condition on small sets. -/
@[expose] def Thin (Z : Set Pt) : Prop :=
  ∀ b : ℕ → OmegaOne × ℕ, ∀ᶠ i in atTop,
    {m | Pt.pt (PiNat.res b i) m (theta b) ∈ Z} ∉ hyperfilter ℕ

/-- The small sets. -/
@[expose] def Small (Z : Set Pt) : Prop := Clop Z ∧ Thin Z

theorem Small.empty : Small ∅ :=
  ⟨⟨id, fun _ _ h ↦ h.elim, fun _ _ _ ↦ finite_empty⟩, fun _ ↦ .of_forall fun _ ↦
    notMem_hyperfilter_of_finite finite_empty⟩

theorem Small.union {Z W : Set Pt} (hZ : Small Z) (hW : Small W) : Small (Z ∪ W) := by
  refine ⟨⟨fun h ↦ h.elim hZ.1.1 hW.1.1, fun t m h ↦ ?_, fun t m h ↦ ?_⟩, fun b ↦ ?_⟩
  · rcases h with h | h
    · exact (hZ.1.2.1 t m h).subset fun ξ hξ hz ↦ hξ (.inl hz)
    · exact (hW.1.2.1 t m h).subset fun ξ hξ hz ↦ hξ (.inr hz)
  · refine ((hZ.1.2.2 t m fun h1 ↦ h (.inl h1)).union
      (hW.1.2.2 t m fun h1 ↦ h (.inr h1))).subset fun ξ hξ ↦ hξ
  · filter_upwards [hZ.2 b, hW.2 b] with i h1 h2 h
    exact (Ultrafilter.union_mem_iff.1 h).elim h1 h2

/-- The fan over `t`. -/
@[expose] def fan (t : Node) : Set Pt := {x | x = .star t ∨ ∃ m ξ, x = .pt t m ξ}

theorem Small.of_subset_fan {Z : Set Pt} {t : Node} (hZ : Clop Z) (h : Z ⊆ fan t) : Small Z := by
  refine ⟨hZ, fun b ↦ ?_⟩
  filter_upwards [eventually_gt_atTop t.length] with i hi
  refine notMem_hyperfilter_of_finite ((finite_empty (α := ℕ)).subset fun m hm ↦ ?_)
  rcases h hm with h | ⟨m', ξ, h⟩
  · cases h
  · have h1 := PiNat.res_length b i
    simp only [Pt.pt.injEq] at h
    rw [h.1] at h1
    omega

instance : TopologicalSpace Pt where
  IsOpen U := (∀ t m, .star t ∈ U → {ξ | Pt.pt t m ξ ∉ U}.Finite) ∧
    (.p ∈ U → ∃ Z, Small Z ∧ Uᶜ ⊆ Z)
  isOpen_univ := ⟨fun _ _ _ ↦ finite_empty.subset fun _ h ↦ h trivial,
    fun _ ↦ ⟨∅, .empty, fun _ h ↦ h trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun t m h ↦ ((hU.1 t m h.1).union (hV.1 t m h.2)).subset fun ξ hξ ↦ ?_, fun h ↦ ?_⟩
    · exact not_and_or.1 hξ
    · obtain ⟨Z, hZ, h1⟩ := hU.2 h.1
      obtain ⟨W, hW, h2⟩ := hV.2 h.2
      refine ⟨Z ∪ W, hZ.union hW, ?_⟩
      rw [compl_inter]
      exact union_subset_union h1 h2
  isOpen_sUnion S hS := by
    refine ⟨fun t m ⟨U, hU, h⟩ ↦ ((hS U hU).1 t m h).subset fun ξ hξ h1 ↦ hξ ⟨U, hU, h1⟩,
      fun ⟨U, hU, h⟩ ↦ ?_⟩
    obtain ⟨Z, hZ, h1⟩ := (hS U hU).2 h
    exact ⟨Z, hZ, fun x hx ↦ h1 fun hxU ↦ hx ⟨U, hU, hxU⟩⟩

theorem isOpen_iff {U : Set Pt} : IsOpen U ↔
    (∀ t m, .star t ∈ U → {ξ | Pt.pt t m ξ ∉ U}.Finite) ∧ (.p ∈ U → ∃ Z, Small Z ∧ Uᶜ ⊆ Z) :=
  Iff.rfl

theorem isOpen_of_notMem {U : Set Pt} (hp : .p ∉ U)
    (h : ∀ t m, .star t ∈ U → {ξ | Pt.pt t m ξ ∉ U}.Finite) : IsOpen U :=
  isOpen_iff.2 ⟨h, fun h ↦ (hp h).elim⟩

theorem Small.isClopen {Z : Set Pt} (hZ : Small Z) : IsClopen Z := by
  refine ⟨⟨isOpen_iff.2 ⟨fun t m h ↦ ?_, fun _ ↦ ⟨Z, hZ, by rw [compl_compl]⟩⟩⟩,
    isOpen_of_notMem hZ.1.1 hZ.1.2.1⟩
  exact (hZ.1.2.2 t m h).subset fun ξ hξ ↦ not_not.1 hξ

theorem small_fan (t : Node) : Small (fan t) := by
  refine .of_subset_fan ⟨?_, fun s m h ↦ ?_, fun s m h ↦ ?_⟩ subset_rfl
  · rintro (h | ⟨_, _, h⟩) <;> cases h
  · rcases h with h | ⟨_, _, h⟩ <;> cases h
    exact finite_empty.subset fun ξ hξ ↦ hξ (.inr ⟨m, ξ, rfl⟩)
  · refine finite_empty.subset fun ξ hξ ↦ ?_
    rcases hξ with h' | ⟨_, _, h'⟩ <;> cases h'
    exact h (.inl rfl)

theorem small_singleton (t : Node) (m : ℕ) (ξ : OmegaOne) : Small {.pt t m ξ} := by
  refine .of_subset_fan (t := t) ⟨?_, fun s m h ↦ ?_, fun s m h ↦ ?_⟩ ?_
  · rintro ⟨⟩
  · cases h
  · refine (finite_singleton ξ).subset fun ζ hζ ↦ ?_
    cases hζ
    rfl
  · rintro _ rfl
    exact .inr ⟨m, ξ, rfl⟩

/-- An open set inside a fan which contains the centre is small. -/
theorem small_inter_fan {U : Set Pt} (hU : IsOpen U) {t : Node} (ht : .star t ∈ U) :
    Small (U ∩ fan t) := by
  refine .of_subset_fan ⟨fun h ↦ (small_fan t).1.1 h.2, fun s m h ↦ ?_, fun s m h ↦ ?_⟩
    inter_subset_right
  · refine (((isOpen_iff.1 hU).1 s m h.1).union ((small_fan t).1.2.1 s m h.2)).subset
      fun ξ hξ ↦ not_and_or.1 hξ
  · by_cases hs : s = t
    · subst hs
      exact (h ⟨ht, .inl rfl⟩).elim
    · refine finite_empty.subset fun ξ hξ ↦ ?_
      rcases hξ.2 with h' | ⟨_, _, h'⟩ <;> cases h'
      exact hs rfl

instance : ZeroDimensionalSpace Pt := by
  refine .of_isTopologicalBasis (u := {s | IsClopen s}) (fun s hs ↦ hs)
    (isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) fun x U hx hU ↦ ?_)
  cases x with
  | p =>
    obtain ⟨Z, hZ, h⟩ := (isOpen_iff.1 hU).2 hx
    exact ⟨Zᶜ, hZ.isClopen.compl, hZ.1.1, compl_subset_comm.1 h⟩
  | star t =>
    exact ⟨U ∩ fan t, (small_inter_fan hU hx).isClopen, ⟨hx, .inl rfl⟩, inter_subset_left⟩
  | pt t m ξ => exact ⟨_, (small_singleton t m ξ).isClopen, rfl, singleton_subset_iff.2 hx⟩

instance : T0Space Pt := by
  refine ⟨fun x y h ↦ ?_⟩
  have key : ∀ Z, Small Z → (x ∈ Z ↔ y ∈ Z) := fun Z hZ ↦ h.mem_open_iff hZ.isClopen.isOpen
  cases x with
  | p =>
    cases y with
    | p => rfl
    | star t => exact ((small_fan t).1.1 ((key _ (small_fan t)).2 (.inl rfl))).elim
    | pt t m ξ => exact ((small_fan t).1.1 ((key _ (small_fan t)).2 (.inr ⟨m, ξ, rfl⟩))).elim
  | star t =>
    rcases (key _ (small_fan t)).1 (.inl rfl) with h | ⟨m, ξ, h⟩
    · exact h.symm
    · subst h
      cases (key _ (small_singleton t m ξ)).2 rfl
  | pt t m ξ => exact ((key _ (small_singleton t m ξ)).1 rfl).symm

instance : T35Space Pt := inferInstance

/-! ### Compact sets -/

/-- A sequence in a compact set has a point each neighbourhood of which contains infinitely many
terms. -/
theorem exists_cluster {K : Set Pt} (hK : IsCompact K) {x : ℕ → Pt} (hx : ∀ n, x n ∈ K) :
    ∃ y, ∀ O, IsOpen O → y ∈ O → {n | x n ∈ O}.Infinite := by
  obtain ⟨y, -, hy⟩ := hK.exists_mapClusterPt (f := atTop) (u := x)
    (by simpa using ⟨0, fun n _ ↦ hx n⟩)
  exact ⟨y, fun O hO hyO ↦ Nat.frequently_atTop_iff_infinite.1 (hy.frequently (hO.mem_nhds hyO))⟩

/-- A compact set which does not contain the centre of a fan contains only finitely many points of
each ray. -/
theorem finite_ray {K : Set Pt} (hK : IsCompact K) {t : Node} (ht : .star t ∉ K) (m : ℕ) :
    {ξ | Pt.pt t m ξ ∈ K}.Finite :=
  ((isOpen_iff.1 hK.isClosed.isOpen_compl).1 t m ht).subset fun _ hξ h ↦ h hξ

/-- A compact set meets only finitely many rays in each fan. -/
theorem finite_rays {K : Set Pt} (hK : IsCompact K) (t : Node) :
    {m | ∃ ξ, Pt.pt t m ξ ∈ K}.Finite := by
  by_contra hinf
  let m := Set.Infinite.natEmbedding _ hinf
  choose ξ hξ using fun n ↦ (m n).property
  obtain ⟨y, hy⟩ := exists_cluster hK hξ
  have hinj : ∀ n k, (m n).val = (m k).val → n = k := fun n k h ↦ m.injective (Subtype.ext h)
  have h1 : Small (fan t \ range fun n ↦ Pt.pt t (m n).val (ξ n)) := by
    refine .of_subset_fan ⟨fun h ↦ (small_fan t).1.1 h.1, fun s l h ↦ ?_, fun s l h ↦ ?_⟩
      sdiff_subset
    · rcases h.1 with h' | ⟨_, _, h'⟩ <;> cases h'
      refine Set.Subsingleton.finite fun ζ hζ ζ' hζ' ↦ ?_
      have h2 : ∀ ζ, Pt.pt t l ζ ∉ fan t \ range (fun n ↦ Pt.pt t (m n).val (ξ n)) →
          ∃ n, (m n).val = l ∧ ξ n = ζ := fun ζ hζ ↦ by
        by_contra! h
        refine hζ ⟨.inr ⟨l, ζ, rfl⟩, ?_⟩
        rintro ⟨n, hn⟩
        simp only [Pt.pt.injEq, true_and] at hn
        exact h n hn.1 hn.2
      obtain ⟨n, hn, rfl⟩ := h2 ζ hζ
      obtain ⟨k, hk, rfl⟩ := h2 ζ' hζ'
      rw [hinj n k (hn.trans hk.symm)]
    · refine finite_empty.subset fun ζ hζ ↦ ?_
      rcases hζ.1 with h' | ⟨_, _, h'⟩ <;> cases h'
      refine h ⟨.inl rfl, ?_⟩
      rintro ⟨_, h⟩
      cases h
  by_cases hyt : y ∈ fan t
  · rcases hyt with rfl | ⟨l, ζ, rfl⟩
    · refine hy _ h1.isClopen.isOpen ⟨.inl rfl, ?_⟩ (finite_empty.subset fun n hn ↦ ?_)
      · rintro ⟨_, h⟩
        cases h
      · exact hn.2 ⟨n, rfl⟩
    · refine hy _ (small_singleton t l ζ).isClopen.isOpen rfl
        (Set.Subsingleton.finite fun n hn k hk ↦ hinj n k ?_)
      have h2 : (m n).val = l := by
        have h3 : Pt.pt t (m n).val (ξ n) = _ := hn
        exact (Pt.pt.inj h3).2.1
      have h3 : (m k).val = l := by
        have h3 : Pt.pt t (m k).val (ξ k) = _ := hk
        exact (Pt.pt.inj h3).2.1
      rw [h2, h3]
  · exact hy _ (small_fan t).isClopen.isClosed.isOpen_compl hyt
      (finite_empty.subset fun n hn ↦ hn (.inr ⟨_, _, rfl⟩))

/-- A set which contains the centre of a fan and otherwise only points of one ray is compact. -/
theorem isCompact_of_subset_ray {K : Set Pt} {t : Node} {m : ℕ} (ht : .star t ∈ K)
    (hK : ∀ x ∈ K, x = .star t ∨ ∃ ξ, x = .pt t m ξ) : IsCompact K := by
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc ht)
  have h1 : (K \ U i).Finite := by
    refine (((isOpen_iff.1 (hU i)).1 t m hi).image fun ξ ↦ Pt.pt t m ξ).subset fun x hx ↦ ?_
    rcases hK x hx.1 with rfl | ⟨ξ, rfl⟩
    · exact (hx.2 hi).elim
    · exact ⟨ξ, hx.2, rfl⟩
  obtain ⟨s, hs⟩ := h1.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hc)
  classical
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self i s) hxi
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hs ⟨hx, hxi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

end TopologyByExample.OpenProblems.Resolved.MovingSpace

end
