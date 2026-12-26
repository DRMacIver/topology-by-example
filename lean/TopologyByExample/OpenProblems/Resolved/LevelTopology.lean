/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentLevels

/-!
# Topologies on `ω₁ × ℕ` given by partitions of the initial levels

A datum at `α < ω₁` consists of a function `c` on the points of level less than `α` and of sets
`B k` of natural numbers. The basic neighbourhoods of the point `(α, k)` consist of this point and
of the fibres of `c` over the elements of `B k` from some number on. We describe the conditions on
the data under which the space is locally compact and Hausdorff and the fibres are compact open
sets, and show that compactness and openness of sets of points of level less than `α` depend only on
the data below `α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.LevelTopology

open RankedSpaces

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- A function on the points and a sequence of sets of natural numbers. -/
abbrev Datum : Type := (Ω₁ × ℕ → ℕ) × (ℕ → Set ℕ)

/-- The set `ω₁ × ℕ` with the topology given by the data `f`. -/
@[expose] def Sp (_ : Ω₁ → Datum) : Type := Ω₁ × ℕ

/-- The part with number `n` of the partition of the points of level less than `α`. -/
@[expose] def part (d : Datum) (α : Ω₁) (n : ℕ) : Set (Ω₁ × ℕ) := {y | y.1 < α ∧ d.1 y = n}

/-- The basic neighbourhoods. -/
@[expose] def nb (f : Ω₁ → Datum) (x : Ω₁ × ℕ) (m : ℕ) : Set (Ω₁ × ℕ) :=
  insert x (⋃ n ∈ {n ∈ (f x.1).2 x.2 | m ≤ n}, part (f x.1) x.1 n)

theorem mem_nb {f : Ω₁ → Datum} {x y : Ω₁ × ℕ} {m : ℕ} :
    y ∈ nb f x m ↔ y = x ∨ ∃ n ∈ (f x.1).2 x.2, m ≤ n ∧ y ∈ part (f x.1) x.1 n := by
  simp only [nb, mem_insert_iff, mem_iUnion, exists_prop, mem_sep_iff, and_assoc]

theorem nb_anti (f : Ω₁ → Datum) (x : Ω₁ × ℕ) {m m' : ℕ} (h : m ≤ m') :
    nb f x m' ⊆ nb f x m := fun _ hy ↦
  mem_nb.2 ((mem_nb.1 hy).imp id fun ⟨n, h1, h2, h3⟩ ↦ ⟨n, h1, h.trans h2, h3⟩)

theorem self_mem_nb (f : Ω₁ → Datum) (x : Ω₁ × ℕ) (m : ℕ) : x ∈ nb f x m := mem_nb.2 (Or.inl rfl)

theorem fst_lt_of_mem_nb {f : Ω₁ → Datum} {x y : Ω₁ × ℕ} {m : ℕ} (h : y ∈ nb f x m)
    (hne : y ≠ x) : y.1 < x.1 := by
  obtain h | ⟨n, -, -, h⟩ := mem_nb.1 h
  · exact (hne h).elim
  · exact h.1

/-- A set is open if it contains a basic neighbourhood of each of its points. -/
instance (f : Ω₁ → Datum) : TopologicalSpace (Sp f) where
  IsOpen U := ∀ x ∈ U, ∃ m, nb f x m ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨m', hm'⟩ := hV x hx.2
    exact ⟨max m m', subset_inter ((nb_anti f x (le_max_left _ _)).trans hm)
      ((nb_anti f x (le_max_right _ _)).trans hm')⟩
  isOpen_sUnion 𝒰 h x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨m, hm⟩ := h U hU x hxU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {f : Ω₁ → Datum} {U : Set (Ω₁ × ℕ)} :
    IsOpen (X := Sp f) U ↔ ∀ x ∈ U, ∃ m, nb f x m ⊆ U := Iff.rfl

/-- The conditions on the datum `d` at `α`, given the data `g` below `α` and sets `S`. -/
structure Gd (S : Ω₁ → Set (Ω₁ × ℕ)) (g : Ω₁ → Datum) (α : Ω₁) (d : Datum) : Prop where
  isCompact : ∀ n, IsCompact (X := Sp g) (part d α n)
  isOpen : ∀ n, IsOpen (X := Sp g) (part d α n)
  coherent : ∀ β < α, {n | ¬ ∃ m, part (g β) β n ⊆ part d α m}.Finite
  top : ∀ δ < α, (∀ β < α, β ≤ δ) → ∀ n, ∃ x ∈ part d α n, x.1 = δ
  disjoint : ∀ k k' n, n ∈ d.2 k → n ∈ d.2 k' → k = k'
  dense : ∀ k, ∀ σ < α, {n ∈ d.2 k | ∃ x ∈ part d α n, x.1 = σ}.Infinite
  guess : ∀ k, {n | (part d α n ∩ S α).Nonempty}.Infinite →
    {n ∈ d.2 k | (part d α n ∩ S α).Nonempty}.Infinite

/-- The conditions hold at the levels in `I`, and the points of the other levels are isolated. -/
structure Sys (S : Ω₁ → Set (Ω₁ × ℕ)) (f : Ω₁ → Datum) (I : Set Ω₁) : Prop where
  off : ∀ β ∉ I, ∀ k, (f β).2 k = ∅
  good : ∀ β ∈ I, Gd S f β (f β)

/-! ### Dependence on the data -/

theorem isOpen_lt (f : Ω₁ → Datum) (α : Ω₁) : IsOpen (X := Sp f) {x : Ω₁ × ℕ | x.1 < α} := by
  refine isOpen_iff.2 fun x hx ↦ ⟨0, fun y hy ↦ ?_⟩
  rcases eq_or_ne y x with rfl | hne
  · exact hx
  · exact (fst_lt_of_mem_nb hy hne).trans hx

theorem isOpen_congr {f f' : Ω₁ → Datum} {α : Ω₁} (h : ∀ β < α, f β = f' β) {U : Set (Ω₁ × ℕ)}
    (hU : ∀ x ∈ U, x.1 < α) (ho : IsOpen (X := Sp f) U) : IsOpen (X := Sp f') U := by
  refine isOpen_iff.2 fun x hx ↦ ?_
  obtain ⟨m, hm⟩ := isOpen_iff.1 ho x hx
  refine ⟨m, ?_⟩
  rwa [nb, ← h _ (hU x hx)]

theorem isCompact_congr {f f' : Ω₁ → Datum} {α : Ω₁} (h : ∀ β < α, f β = f' β)
    {P : Set (Ω₁ × ℕ)} (hP : ∀ x ∈ P, x.1 < α) (hc : IsCompact (X := Sp f) P) :
    IsCompact (X := Sp f') P := by
  refine isCompact_of_finite_subcover fun {ι} U hU hPU ↦ ?_
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun i ↦ (U i ∩ {x : Ω₁ × ℕ | x.1 < α} : Set (Ω₁ × ℕ)))
    (fun i ↦ isOpen_congr (fun β hβ ↦ (h β hβ).symm) (fun x hx ↦ hx.2)
      ((hU i).inter (isOpen_lt f' α))) fun x hx ↦ by
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hPU hx)
        exact mem_iUnion.2 ⟨i, hi, hP x hx⟩
  exact ⟨t, ht.trans (iUnion₂_mono fun i _ ↦ inter_subset_left)⟩

theorem Gd.congr {S : Ω₁ → Set (Ω₁ × ℕ)} {g g' : Ω₁ → Datum} {α : Ω₁} {d : Datum}
    (h : ∀ β < α, g β = g' β) (H : Gd S g α d) : Gd S g' α d where
  isCompact n := isCompact_congr h (fun _ hx ↦ hx.1) (H.isCompact n)
  isOpen n := isOpen_congr h (fun _ hx ↦ hx.1) (H.isOpen n)
  coherent β hβ := h β hβ ▸ H.coherent β hβ
  top := H.top
  disjoint := H.disjoint
  dense := H.dense
  guess := H.guess

/-! ### Properties of the topology -/

section

variable {S : Ω₁ → Set (Ω₁ × ℕ)} {f : Ω₁ → Datum} {I : Set Ω₁}

theorem Sys.isOpen_nb (H : Sys S f I) (x : Ω₁ × ℕ) (m : ℕ) : IsOpen (X := Sp f) (nb f x m) := by
  refine isOpen_iff.2 fun y hy ↦ ?_
  obtain rfl | ⟨n, hn, hmn, hy⟩ := mem_nb.1 hy
  · exact ⟨m, Subset.rfl⟩
  have hx : x.1 ∈ I := by
    by_contra hx
    rw [H.off _ hx] at hn
    exact hn
  obtain ⟨m', hm'⟩ := isOpen_iff.1 ((H.good _ hx).isOpen n) y hy
  exact ⟨m', fun z hz ↦ mem_nb.2 (Or.inr ⟨n, hn, hmn, hm' hz⟩)⟩

theorem Sys.mem_nhds_iff (H : Sys S f I) {x : Sp f} {V : Set (Sp f)} :
    V ∈ 𝓝 x ↔ ∃ m, nb f x m ⊆ V := by
  constructor
  · intro h
    obtain ⟨U, hUV, hU, hx⟩ := _root_.mem_nhds_iff.1 h
    obtain ⟨m, hm⟩ := isOpen_iff.1 hU x hx
    exact ⟨m, hm.trans hUV⟩
  · rintro ⟨m, hm⟩
    exact mem_of_superset ((H.isOpen_nb x m).mem_nhds (self_mem_nb f x m)) hm

theorem Sys.isCompact_nb (H : Sys S f I) (x : Sp f) (m : ℕ) :
    IsCompact (X := Sp f) (nb f x m) := by
  classical
  refine isCompact_iff_ultrafilter_le_nhds.2 fun F hF ↦ ?_
  by_cases hFx : (F : Filter (Sp f)) ≤ 𝓝 x
  · exact ⟨x, self_mem_nb f x m, hFx⟩
  obtain ⟨V, hV, hVF⟩ := not_subset.1 hFx
  obtain ⟨m', hm'⟩ := H.mem_nhds_iff.1 hV
  let t : Finset ℕ := (Finset.range m').filter fun n ↦ n ∈ (f x.1).2 x.2 ∧ m ≤ n
  have hQ : IsCompact (X := Sp f) (⋃ n ∈ t, part (f x.1) x.1 n) := by
    refine t.isCompact_biUnion fun n hn ↦ ?_
    have hx : x.1 ∈ I := by
      by_contra hx
      have := (Finset.mem_filter.1 hn).2.1
      rw [H.off _ hx] at this
      exact this
    exact (H.good _ hx).isCompact n
  have hQF : (⋃ n ∈ t, part (f x.1) x.1 n : Set (Sp f)) ∈ F := by
    have h1 : (V : Set (Sp f))ᶜ ∈ F := Ultrafilter.compl_mem_iff_notMem.2 hVF
    filter_upwards [h1, le_principal_iff.1 hF] with y hyV hy
    obtain rfl | ⟨n, hn, hmn, hy⟩ := mem_nb.1 hy
    · exact (hyV (hm' (self_mem_nb f _ m'))).elim
    · refine mem_iUnion₂.2 ⟨n, Finset.mem_filter.2 ⟨Finset.mem_range.2 ?_, hn, hmn⟩, hy⟩
      by_contra! hle
      exact hyV (hm' (mem_nb.2 (Or.inr ⟨n, hn, hle, hy⟩)))
  obtain ⟨a, ha, hFa⟩ := isCompact_iff_ultrafilter_le_nhds.1 hQ F (le_principal_iff.2 hQF)
  obtain ⟨n, hn, ha⟩ := mem_iUnion₂.1 ha
  exact ⟨a, mem_nb.2 (Or.inr ⟨n, (Finset.mem_filter.1 hn).2.1, (Finset.mem_filter.1 hn).2.2, ha⟩),
    hFa⟩

private theorem Sys.separated (H : Sys S f I) {x y : Ω₁ × ℕ} (hle : y.1 ≤ x.1) (hne : x ≠ y) :
    ∃ m, Disjoint (nb f x m) (nb f y m) := by
  by_cases hx : x.1 ∈ I
  swap
  · refine ⟨0, disjoint_left.2 fun z hz hz' ↦ ?_⟩
    obtain rfl | ⟨n, hn, -⟩ := mem_nb.1 hz
    · exact (fst_lt_of_mem_nb hz' hne).not_ge hle
    · rw [H.off _ hx] at hn
      exact hn
  rcases hle.eq_or_lt with heq | hlt
  · refine ⟨0, disjoint_left.2 fun z hz hz' ↦ ?_⟩
    obtain rfl | ⟨n, hn, -, hzn⟩ := mem_nb.1 hz
    · exact (fst_lt_of_mem_nb hz' hne).ne heq.symm
    obtain rfl | ⟨n', hn', -, hzn'⟩ := mem_nb.1 hz'
    · exact hzn.1.ne heq
    rw [heq] at hn' hzn'
    obtain rfl : n = n' := hzn.2.symm.trans hzn'.2
    exact hne (Prod.ext heq.symm ((H.good _ hx).disjoint _ _ n hn hn'))
  · let n := (f x.1).1 y
    obtain ⟨m, hm⟩ := isOpen_iff.1 ((H.good _ hx).isOpen n) y ⟨hlt, rfl⟩
    refine ⟨max m (n + 1), disjoint_left.2 fun z hz hz' ↦ ?_⟩
    have h1 := hm (nb_anti f y (le_max_left _ _) hz')
    obtain rfl | ⟨n', -, hle', hzn'⟩ := mem_nb.1 hz
    · exact h1.1.false
    · have h2 : n + 1 ≤ n' := (le_max_right _ _).trans hle'
      exact absurd (h1.2.symm.trans hzn'.2) (by omega)

theorem Sys.t2Space (H : Sys S f I) : T2Space (Sp f) := by
  refine ⟨fun x y hne ↦ ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, Disjoint (nb f x m) (nb f y m) := by
    rcases le_total y.1 x.1 with h | h
    · exact H.separated h hne
    · obtain ⟨m, hm⟩ := H.separated h (Ne.symm hne)
      exact ⟨m, hm.symm⟩
  exact ⟨_, _, H.isOpen_nb x m, H.isOpen_nb y m, self_mem_nb f x m, self_mem_nb f y m, hm⟩

theorem Sys.base (H : Sys S f I) : CompactOpenBase (Sp f) := by
  intro x V hV
  obtain ⟨m, hm⟩ := H.mem_nhds_iff.1 hV
  exact ⟨_, hm, H.isCompact_nb x m, H.isOpen_nb x m, self_mem_nb f x m⟩

theorem Sys.exists_nhds (H : Sys S f I) (x : Sp f) :
    ∃ V ∈ 𝓝 x, ∀ y ∈ V, y ≠ x → (y : Ω₁ × ℕ).1 < (x : Ω₁ × ℕ).1 :=
  ⟨nb f x 0, H.mem_nhds_iff.2 ⟨0, Subset.rfl⟩, fun _ hy hne ↦ fst_lt_of_mem_nb hy hne⟩

theorem Sys.exists_mem (H : Sys S f I) {x : Sp f} (hx : (x : Ω₁ × ℕ).1 ∈ I) {V : Set (Sp f)}
    (hV : V ∈ 𝓝 x) {σ : Ω₁} (hσ : σ < (x : Ω₁ × ℕ).1) : ∃ y ∈ V, (y : Ω₁ × ℕ).1 = σ := by
  obtain ⟨m, hm⟩ := H.mem_nhds_iff.1 hV
  obtain ⟨n, ⟨hn, y, hy, hyσ⟩, hmn⟩ := ((H.good _ hx).dense x.2 σ hσ).exists_gt m
  exact ⟨y, hm (mem_nb.2 (Or.inr ⟨n, hn, hmn.le, hy⟩)), hyσ⟩

end

end TopologyByExample.OpenProblems.Resolved.LevelTopology
