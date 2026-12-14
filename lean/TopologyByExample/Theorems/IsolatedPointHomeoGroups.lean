/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenComposition

/-!
# Compact-open inversion and permutations of isolated points

Any permutation of finitely many isolated points of a `T₁` space, extended by the identity, is a
homeomorphism. Such permutations already break continuity of inversion in the compact-open
topology on the homeomorphism group as soon as isolated points can be found arbitrarily close to
two distinct points but outside any prescribed compact set.

Let `x` be a limit of isolated points lying in a compact set `K₀`, and let `x'` be a second point
outside `K₀`, with disjoint neighbourhoods `W₀ ⊇ K₀` and `U' ∋ x'`. The inverse test is
"`h⁻¹` maps `K₀` into `W₀`". Any compact-open neighbourhood of the identity only checks a compact
set `K` and closeness at `x`; the three-cycle `c ↦ d ↦ b ↦ c`, with `c ∈ K₀` an isolated point
near `x`, `d` an isolated point near `x` outside `K ∪ K₀`, and `b ∈ U'` an isolated point outside
`K`, passes those checks, but its inverse sends `c` to `b ∉ W₀`.

* `TopologyByExample.HomeoGroups.isolatedSwap`: the transposition of two isolated points.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape`: the general
  criterion described above.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_of_ne`: a
  first-countable Hausdorff space with a dense set of isolated points and two distinct points
  without compact neighbourhoods.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`:
  a second-countable Hausdorff space with a dense set of isolated points that is not
  `σ`-compact.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

section Swap

variable [T1Space X] [DecidableEq X]

/-- The transposition of two isolated points of a `T₁` space is continuous. -/
theorem continuous_swap_of_isOpen_singleton {p q : X} (hp : IsOpen ({p} : Set X))
    (hq : IsOpen ({q} : Set X)) : Continuous (Equiv.swap p q) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z = p ∨ z = q
  · have hzo : IsOpen ({z} : Set X) := by rcases hz with rfl | rfl <;> assumption
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure z).mp hzo]
    exact tendsto_pure_nhds _ _
  · simp only [not_or] at hz
    have hn : ({p, q} : Set X)ᶜ ∈ 𝓝 z :=
      ((Set.toFinite _).isClosed).isOpen_compl.mem_nhds (by simp [hz.1, hz.2])
    refine continuousAt_id.congr (mem_of_superset hn fun w hw ↦ ?_)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hw
    exact (Equiv.swap_apply_of_ne_of_ne hw.1 hw.2).symm

/-- The transposition of two isolated points of a `T₁` space, as a homeomorphism. -/
noncomputable def isolatedSwap {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X)) :
    X ≃ₜ X where
  toEquiv := Equiv.swap p q
  continuous_toFun := continuous_swap_of_isOpen_singleton hp hq
  continuous_invFun := by
    simpa [Equiv.symm_swap] using continuous_swap_of_isOpen_singleton hp hq

@[simp]
theorem isolatedSwap_apply {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X))
    (z : X) : isolatedSwap hp hq z = Equiv.swap p q z :=
  rfl

end Swap

variable [T2Space X]

/-- Inversion is not continuous for the compact-open topology on the homeomorphism group if
there are a compact set `K₀`, a point `x ∈ K₀` in the closure of the isolated points of `K₀`, and
a point `x' ∉ K₀`, such that near `x` and near `x'` there are isolated points outside any given
compact set. -/
theorem not_compactOpenHomeoGroup_of_isolated_escape {K₀ : Set X} (hK₀ : IsCompact K₀) {x x' : X}
    (hxK : x ∈ closure (K₀ ∩ {z | IsOpen ({z} : Set X)})) (hx'K : x' ∉ K₀)
    (esc : ∀ y ∈ ({x, x'} : Set X), ∀ V L : Set X, IsOpen V → y ∈ V → IsCompact L →
      ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L) :
    ¬ CompactOpenHomeoGroup X := by
  classical
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨W₀, U', hW₀, hU', hKW, hxU, hd⟩ :=
    SeparatedNhds.of_isCompact_isCompact hK₀ isCompact_singleton
      (disjoint_singleton_right.mpr hx'K)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ W₀}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hW₀).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' B := by
    exact fun z hz ↦ hKW hz
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨c, hcV, hcK₀, hc⟩ := mem_closure_iff.mp hxK V hV hxV
  obtain ⟨d, hd₁, hdV, hdL⟩ := esc x (by simp) V (K ∪ K₀) hV hxV (hK.union hK₀)
  obtain ⟨b, hb₁, hbU, hbL⟩ := esc x' (by simp) U' (insert d K) hU' (hxU rfl) (hK.insert d)
  simp only [mem_union, not_or] at hdL
  simp only [mem_insert_iff, not_or] at hbL
  have hbW : b ∉ W₀ := fun hb ↦ disjoint_left.mp hd hb hbU
  have hbc : b ≠ c := fun hbc ↦ hbW (hKW (hbc ▸ hcK₀))
  have hdc : d ≠ c := fun hdc ↦ hdL.2 (hdc ▸ hcK₀)
  let g : X ≃ₜ X := (isolatedSwap hb₁ hd₁).trans (isolatedSwap hc hd₁)
  have hgc : g c = d := by
    simp [g, Equiv.swap_apply_of_ne_of_ne hbc.symm hdc.symm]
  have hgy : ∀ y, y ≠ b → y ≠ d → y ≠ c → g y = y := by
    intro y hyb hyd hyc
    simp [g, Equiv.swap_apply_of_ne_of_ne hyb hyd, Equiv.swap_apply_of_ne_of_ne hyc hyd]
  have hgb : g.symm c = b := by
    rw [Homeomorph.symm_apply_eq]
    simp [g]
  have hp : g ∈ Homeomorph.symm ⁻¹' B := by
    rw [← he]
    apply test
    intro y hy
    by_cases hyc : y = c
    · subst hyc
      exact Or.inr ⟨hcV, hgc ▸ hdV⟩
    · exact Or.inl (hgy y (fun h ↦ hbL.2 (h ▸ hy)) (fun h ↦ hdL.1 (h ▸ hy)) hyc)
  exact hbW (hgb ▸ (show MapsTo g.symm K₀ W₀ from hp) hcK₀)

/-- In a Hausdorff space with a dense set of isolated points, a point without a compact
neighbourhood has isolated points arbitrarily close to it outside any compact set. -/
theorem exists_isolated_mem_not_mem_of_dense_isolated
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {y : X}
    (hy : ∀ K : Set X, IsCompact K → K ∉ 𝓝 y) {V L : Set X} (hV : IsOpen V) (hyV : y ∈ V)
    (hL : IsCompact L) : ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L := by
  have hne : (V \ L).Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
    exact hy L hL (mem_of_superset (hV.mem_nhds hyV) hn)
  obtain ⟨d, ⟨hdV, hdL⟩, hd⟩ := hdense.inter_open_nonempty _ (hV.sdiff hL.isClosed) hne
  exact ⟨d, hd, hdV, hdL⟩

/-- A first-countable Hausdorff space with a dense set of isolated points and two distinct points
without compact neighbourhoods does not have a topological homeomorphism group in the compact-open
topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_of_ne [FirstCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {x x' : X} (hxx' : x ≠ x')
    (hx : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x) (hx' : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x') :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.mp (hdense.closure_eq ▸ mem_univ x)
  have hiso : ∀ y : X, (∀ K : Set X, IsCompact K → K ∉ 𝓝 y) → ¬ IsOpen ({y} : Set X) :=
    fun y hy ho ↦ hy {y} isCompact_singleton (ho.mem_nhds rfl)
  refine not_compactOpenHomeoGroup_of_isolated_escape (K₀ := insert x (range a))
    hlim.isCompact_insert_range (x := x) (x' := x') ?_ ?_ ?_
  · refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ⟨?_, ha n⟩)
    exact mem_insert_of_mem _ (mem_range_self n)
  · rintro (h | ⟨n, hn⟩)
    · exact hxx' h.symm
    · exact hiso x' hx' (hn ▸ ha n)
  · rintro y hy V L hV hyV hL
    rcases hy with rfl | rfl
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx hV hyV hL
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx' hV hyV hL

omit [T2Space X] in
/-- In a second-countable space that is not `σ`-compact, every finite set misses a point
without a compact neighbourhood. -/
theorem exists_not_mem_nhds_compact_of_not_sigmaCompact [SecondCountableTopology X]
    (hσ : ¬ SigmaCompactSpace X) {s : Set X} (hs : s.Finite) :
    ∃ y ∉ s, ∀ K : Set X, IsCompact K → K ∉ 𝓝 y := by
  by_contra! hc
  choose K hK hKy using hc
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable
    (fun y : ↥(sᶜ : Set X) ↦ interior (K y.val y.property)) (fun _ ↦ isOpen_interior)
  apply hσ
  rw [← isSigmaCompact_univ_iff]
  have hcov : univ ⊆ (⋃ y ∈ T, K y.val y.property) ∪ ⋃ z ∈ s, {z} := by
    intro z _
    by_cases hz : z ∈ s
    · exact Or.inr (mem_biUnion hz rfl)
    · have hm : z ∈ ⋃ y : ↥(sᶜ : Set X), interior (K y.val y.property) :=
        mem_iUnion.mpr ⟨⟨z, hz⟩, mem_interior_iff_mem_nhds.mpr (hKy z hz)⟩
      rw [← hTU] at hm
      obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hm
      exact Or.inl (mem_biUnion hy (interior_subset hzy))
  rw [univ_subset_iff.mp hcov |>.symm]
  rw [union_eq_iUnion]
  refine isSigmaCompact_iUnion _ fun i ↦ ?_
  cases i
  · exact isSigmaCompact_biUnion hs.countable fun _ _ ↦ isCompact_singleton.isSigmaCompact
  · exact isSigmaCompact_biUnion hT fun y _ ↦ (hK y.val y.property).isSigmaCompact

/-- A second-countable Hausdorff space with a dense set of isolated points that is not
`σ`-compact does not have a topological homeomorphism group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact [SecondCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) (hσ : ¬ SigmaCompactSpace X) :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨x, -, hx⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ finite_empty
  obtain ⟨x', hx's, hx'⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ (finite_singleton x)
  exact not_compactOpenHomeoGroup_of_dense_isolated_of_ne hdense (Ne.symm hx's) hx hx'

end TopologyByExample.HomeoGroups
