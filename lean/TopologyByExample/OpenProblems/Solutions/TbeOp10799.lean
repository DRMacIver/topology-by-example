/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.LocallyFinite
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# A locally compact space without convergent sequences that is not countably paracompact
(TBE-OP-10799)

Let `B ⊆ βℝ` (the space of ultrafilters on the discrete set `ℝ`) consist of the ultrafilters
containing a countable set; it is open. The space is the open subspace of `βℝ × βℕ` formed by
`B × βℕ` together with the rows `βℝ × {n}`, `n ∈ ℕ`.

* An open subspace of a compact Hausdorff space is locally compact, so every point has a
  closed compact neighbourhood.
* `βℝ` and `βℕ` are extremally disconnected and Hausdorff, so their convergent sequences are
  eventually constant; hence the same holds in the product and in the subspace, which therefore
  has no injective convergent sequence.
* Cover the space by `B × βℕ` and the rows. Fix an ultrafilter `u` containing all co-countable
  sets, so `u ∉ B`. In an open refinement, the point `(u, n)` lies in a member contained in the
  `n`-th row, which contains a point `(a_n, n)` with `a_n` principal. The closure in `βℝ` of the
  countably many `a_n` lies in `B`, so its product with `βℕ` is a compact subset of the space
  meeting infinitely many members of the refinement; the refinement is not locally finite.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10799

/-- The ultrafilters on `ℝ` that contain a countable set. -/
def B : Set (Ultrafilter ℝ) := {u | ∃ C : Set ℝ, C.Countable ∧ C ∈ u}

/-- The points of `βℝ × βℕ` whose first coordinate lies in `B` or whose second coordinate is
principal. -/
def S : Set (Ultrafilter ℝ × Ultrafilter ℕ) := {p | p.1 ∈ B ∨ ∃ n : ℕ, p.2 = pure n}

/-- The space: the subspace `S` of `βℝ × βℕ`. -/
abbrev Space : Type := S

/-- The set `B` is open. -/
theorem isOpen_B : IsOpen B := by
  have : B = ⋃ C : {C : Set ℝ // C.Countable}, {u : Ultrafilter ℝ | (C : Set ℝ) ∈ u} := by
    ext u
    simp [B]
  rw [this]
  exact isOpen_iUnion fun C ↦ ultrafilter_isOpen_basic _

/-- An ultrafilter on `ℕ` equals `pure n` exactly when it contains `{n}`. -/
theorem eq_pure_iff {v : Ultrafilter ℕ} {n : ℕ} : v = pure n ↔ ({n} : Set ℕ) ∈ v := by
  constructor
  · rintro rfl
    exact Ultrafilter.mem_pure.2 rfl
  · intro h
    exact Ultrafilter.eq_of_le (le_pure_iff.2 h)

/-- The set `S` is open. -/
theorem isOpen_S : IsOpen S := by
  have : S = Prod.fst ⁻¹' B ∪ ⋃ n : ℕ, Prod.snd ⁻¹' {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
    ext p
    simp [S, eq_pure_iff]
  rw [this]
  exact (isOpen_B.preimage continuous_fst).union
    (isOpen_iUnion fun n ↦ (ultrafilter_isOpen_basic _).preimage continuous_snd)

/-- The space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : TopologyByExample.LocallyRelativelyCompactSpace Space := by
  have : LocallyCompactSpace Space := isOpen_S.locallyCompactSpace
  refine TopologyByExample.locallyRelativelyCompactSpace_iff_closed.2 fun x ↦ ?_
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds x
  exact ⟨K, hK, hKc.isClosed, hKc⟩

/-- Convergent sequences of ultrafilters are eventually constant. -/
theorem eventually_eq_of_tendsto {α : Type} {u : ℕ → Ultrafilter α} {x : Ultrafilter α}
    (h : Tendsto u atTop (𝓝 x)) : ∀ᶠ n in atTop, u n = x := by
  have := TopologyByExample.extremallyDisconnected_ultrafilter α
  have : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter α) :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact TopologyByExample.SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x h

/-- The space has no injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ TopologyByExample.HasNontrivialConvergentSequence Space := by
  rintro ⟨f, x, hinj, hfx⟩
  have h := continuous_subtypeVal.tendsto x |>.comp hfx
  have h1 := eventually_eq_of_tendsto ((continuous_fst.tendsto _).comp h)
  have h2 := eventually_eq_of_tendsto ((continuous_snd.tendsto _).comp h)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.and h2)
  have heq : ∀ n ≥ N, f n = x := fun n hn ↦
    Subtype.ext (Prod.ext (hN n hn).1 (hN n hn).2)
  exact absurd (hinj ((heq N le_rfl).trans (heq (N + 1) (Nat.le_succ N)).symm)) (by omega)

/-- The co-countable filter on `ℝ` is proper. -/
theorem cocountable_neBot : (Filter.cocountable : Filter ℝ).NeBot := by
  rw [Filter.neBot_iff, Ne, ← Filter.empty_mem_iff_bot, Filter.mem_cocountable, compl_empty]
  exact Set.not_countable_univ

/-- An ultrafilter on `ℝ` containing every co-countable set. -/
noncomputable def u₀ : Ultrafilter ℝ :=
  @Ultrafilter.of _ Filter.cocountable cocountable_neBot

/-- The ultrafilter `u₀` contains no countable set. -/
theorem u₀_notMem_B : u₀ ∉ B := by
  have := cocountable_neBot
  rintro ⟨C, hC, hCu⟩
  have hc : Cᶜ ∈ (Filter.cocountable : Filter ℝ) := by
    rw [Filter.mem_cocountable, compl_compl]
    exact hC
  exact (Ultrafilter.compl_mem_iff_notMem.1 (Ultrafilter.of_le _ hc)) hCu

/-- The point of the `n`-th row with first coordinate `a`. -/
def rowPoint (n : ℕ) (a : Ultrafilter ℝ) : Space := ⟨(a, pure n), Or.inr ⟨n, rfl⟩⟩

/-- The points of a row depend continuously on the first coordinate. -/
theorem continuous_rowPoint (n : ℕ) : Continuous (rowPoint n) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The `n`-th row. -/
def row (n : ℕ) : Set Space := {x | x.val.2 = pure n}

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬ TopologyByExample.CountablyParacompactSpace Space := by
  rintro ⟨h⟩
  let Bpart : Set Space := {x | x.val.1 ∈ B}
  have hBpart : IsOpen Bpart := isOpen_B.preimage (continuous_fst.comp continuous_subtypeVal)
  have hrow : ∀ n, IsOpen (row n) := fun n ↦ by
    have : row n = (fun x : Space ↦ x.val.2) ⁻¹' {v | ({n} : Set ℕ) ∈ v} := by
      ext x
      simp [row, eq_pure_iff]
    rw [this]
    exact (ultrafilter_isOpen_basic _).preimage (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := h (insert Bpart (range row))
    ((countable_range row).insert _)
    (by
      rintro _ (rfl | ⟨n, rfl⟩)
      · exact hBpart
      · exact hrow n)
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      rcases x.property with hx | ⟨n, hn⟩
      · exact ⟨Bpart, mem_insert _ _, hx⟩
      · exact ⟨row n, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩)
  have hv : ∀ n, ∃ v ∈ V, rowPoint n u₀ ∈ v := fun n ↦ by
    obtain ⟨v, hvV, hv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ (rowPoint n u₀))
    exact ⟨v, hvV, hv⟩
  choose v hvV hvu using hv
  have hvrow : ∀ n, v n ⊆ row n := by
    intro n
    obtain ⟨w, hw, hvw⟩ := hVref (v n) (hvV n)
    rcases hw with rfl | ⟨k, rfl⟩
    · exact absurd (hvw (hvu n)) u₀_notMem_B
    · have hk : (pure n : Ultrafilter ℕ) = pure k := hvw (hvu n)
      obtain rfl := Ultrafilter.pure_injective hk
      exact hvw
  have ha : ∀ n, ∃ a : ℝ, rowPoint n (pure a) ∈ v n := fun n ↦
    denseRange_pure.exists_mem_open ((hVo _ (hvV n)).preimage (continuous_rowPoint n))
      ⟨u₀, hvu n⟩
  choose a ha using ha
  let K : Set (Ultrafilter ℝ × Ultrafilter ℕ) := {u : Ultrafilter ℝ | range a ∈ u} ×ˢ univ
  have hKS : K ⊆ S := fun p hp ↦ Or.inl ⟨range a, countable_range a, hp.1⟩
  have hK : IsCompact (Subtype.val ⁻¹' K : Set Space) := by
    rw [Subtype.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.2 hKS]
    exact (ultrafilter_isClosed_basic _).isCompact.prod isCompact_univ
  have hfin := hVlf.finite_nonempty_inter_compact hK
  refine (infinite_of_injective_forall_mem (f := fun n ↦ (⟨v n, hvV n⟩ : V)) ?_ ?_) hfin
  · intro m n hmn
    have hmn' : v m = v n := congrArg Subtype.val hmn
    have hm := hvrow n (hmn' ▸ ha m)
    exact Ultrafilter.pure_injective hm
  · intro n
    exact ⟨rowPoint n (pure (a n)), ha n, Ultrafilter.mem_pure.2 ⟨n, rfl⟩, mem_univ _⟩

/-- Resolution of `TBE-OP-10799`: the subspace `(B × βℕ) ∪ (βℝ × ℕ)` of `βℝ × βℕ` is locally
relatively compact, not countably paracompact, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10799 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10799 :=
  ⟨Space, inferInstance, locallyRelativelyCompactSpace, not_countablyParacompactSpace,
    not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10799
