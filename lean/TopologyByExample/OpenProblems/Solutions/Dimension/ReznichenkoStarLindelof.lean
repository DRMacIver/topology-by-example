/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.StarLindelof
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.OkunevTamanoRays
public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaPair
public import TopologyByExample.OpenProblems.Solutions.Dimension.PartitionTopology

/-!
# Reznichenko's groups `G₁` and `H₁`: Lindelöf groups whose product is not star-Lindelöf

Let `A` and `B` be disjoint sets of reals, each meeting every fat closed set (so that the finite
powers of the real line with the points outside `A`, respectively `B`, isolated are Lindelöf), with
uncountable complement `C = (A ∪ B)ᶜ`. Following E. Reznichenko (arXiv:2303.06369, Section 3), let
`L[A]` be the set `L = A ∪ C = Bᶜ` with the Euclidean topology refined by isolating the points of
`C`, and `R[B]` the set `R = B ∪ C = Aᶜ` with the points of `C` isolated. In `L[A] × R[B]` the
singletons of the diagonal points `(c, c)`, `c ∈ C`, form a discrete family of open sets
(Reznichenko, Proposition 2(1)).

Reznichenko takes the free Boolean topological groups `G₁ = B(L[A])` and `H₁ = B(R[B])`, which
are Lindelöf and retract onto `L[A]` and `R[B]` (Theorem 5(1)); so `G₁ × H₁` has a discrete family
of `2^ω` nonempty open sets. We formalize these groups: they are Lindelöf because the finite powers
of their spaces are (`FreeBoolean.lindelofSpace`), Hausdorff, and retract onto their spaces
(`exists_retraction_isoSpace`). The retraction is the tree retraction of Gartside, Reznichenko and
Sipacheva for the coding of a point `x` by the cuts `[x < dᵢ]` at a countable dense set
`{dᵢ} ⊆ Lᶜ`; it is continuous for the linear topology, which is coarser than the free one. Then:

* `lindelof_and_not_starLindelofSpace_prod`: `G₁ × H₁` is not star-Lindelöf, since the preimages
  of the diagonal singletons under the product of the retractions form an uncountable locally
  finite family of disjoint nonempty clopen sets (`StarLindelof.lean`);
* each factor, being Lindelöf, is star-Lindelöf.

The spaces, the groups, the discrete diagonal family and the retraction idea are Reznichenko's
(and, for the retraction, Gartside–Reznichenko–Sipacheva's). The cut coding and the passage through
the linear topology are the formalization's own route to the retraction, and the star-Lindelöf
deduction is an elementary step not stated by Reznichenko, who does not discuss star-Lindelöf
spaces.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023, preprint), Section 3, Proposition 2(1) and Theorem 5(1).
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129, Theorem 7 (version 2).
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.ReznichenkoIso

open IsolatedOutside

/-- The set `Nᶜ` with the Euclidean topology refined by isolating the points outside `M`
(Reznichenko's `(ℝ ∖ N)[M]`). -/
abbrev IsoSpace (M N : Set ℝ) : Type := {x : IsolatedOutside M // toReal x ∈ Nᶜ}

variable {M N : Set ℝ}

/-- The real coordinate of a point of `IsoSpace M N`. -/
def val (x : IsoSpace M N) : ℝ := toReal x.val

/-- The real coordinate is continuous. -/
theorem continuous_val : Continuous (val : IsoSpace M N → ℝ) :=
  continuous_toReal.comp continuous_subtypeVal

/-- The real coordinate is injective. -/
theorem val_injective : Function.Injective (val : IsoSpace M N → ℝ) :=
  fun _ _ h => Subtype.ext (toReal.injective h)

/-- The real coordinate of a point of `IsoSpace M N` is not in `N`. -/
theorem val_notMem (x : IsoSpace M N) : val x ∉ N := x.property

/-- The point of `IsoSpace M N` with a given real coordinate. -/
def mk (t : ℝ) (ht : t ∉ N) : IsoSpace M N := ⟨toReal.symm t, by simpa using ht⟩

/-- The real coordinate of `mk t ht` is `t`. -/
@[simp] theorem val_mk (t : ℝ) (ht : t ∉ N) : val (mk (M := M) t ht) = t := by
  simp [val, mk]

/-- A point outside `M` is isolated. -/
theorem isOpen_singleton_of_notMem {x : IsoSpace M N} (hx : val x ∉ M) : IsOpen ({x} : Set _) := by
  have h := (IsolatedOutside.isOpen_singleton hx).preimage
    (continuous_subtypeVal (p := fun y : IsolatedOutside M => toReal y ∈ Nᶜ))
  convert h using 1
  ext y
  simp [Subtype.ext_iff]

/-- The neighbourhoods of a point of `M` are its Euclidean neighbourhoods. -/
theorem nhds_of_mem {x : IsoSpace M N} (hx : val x ∈ M) : 𝓝 x = comap val (𝓝 (val x)) := by
  refine (Topology.IsInducing.subtypeVal.nhds_eq_comap x).trans ?_
  rw [IsolatedOutside.nhds_of_mem hx, comap_comap]
  rfl

/-! ### The cut coding -/

/-- The coding of a point by the cuts at the reals `d i`. -/
noncomputable def cutCode (d : ℕ → ℝ) (x : IsoSpace M N) : ℕ → Bool := fun i => decide (val x < d i)

variable {d : ℕ → ℝ}

/-- The cut coding is continuous when the cuts lie in `N`. -/
theorem continuous_cutCode (hdN : ∀ i, d i ∈ N) : Continuous (cutCode (M := M) (N := N) d) := by
  refine continuous_pi fun i => continuous_discrete_rng.2 fun b => ?_
  cases b
  · have : (fun x : IsoSpace M N => cutCode d x i) ⁻¹' {false} = {x | d i < val x} := by
      ext x
      simp only [cutCode, mem_preimage, mem_singleton_iff, decide_eq_false_iff_not, not_lt]
      exact ⟨fun h => lt_of_le_of_ne h fun h' => val_notMem x (h' ▸ hdN i), fun h => le_of_lt h⟩
    rw [this]
    exact isOpen_lt continuous_const continuous_val
  · have : (fun x : IsoSpace M N => cutCode d x i) ⁻¹' {true} = {x | val x < d i} := by
      ext x
      simp [cutCode]
    rw [this]
    exact isOpen_lt continuous_val continuous_const

/-- A dense sequence of cuts separates any two reals. -/
theorem exists_cut_between (hd : Dense (range d)) {s t : ℝ} (h : s < t) :
    ∃ i, s < d i ∧ d i < t := by
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hd.exists_between h
  exact ⟨i, hi⟩

/-- The cut coding at a dense sequence is injective. -/
theorem cutCode_injective (hd : Dense (range d)) :
    Function.Injective (cutCode (M := M) (N := N) d) := by
  intro x y hxy
  by_contra hne
  have hv : val x ≠ val y := fun h => hne (val_injective h)
  rcases lt_or_gt_of_ne hv with h | h
  · obtain ⟨i, hi1, hi2⟩ := exists_cut_between hd h
    have := congrFun hxy i
    simp [cutCode, hi1, not_lt.2 hi2.le] at this
  · obtain ⟨i, hi1, hi2⟩ := exists_cut_between hd h
    have := congrFun hxy i
    simp [cutCode, hi1, not_lt.2 hi2.le] at this

/-- Cells are tree-closed. -/
theorem treeClosed_cell {X : Type*} (a : X → ℕ → Bool) (n : ℕ) (x : X) :
    TreeClosed a (cell a n x) := by
  intro y hy
  refine ⟨n, fun z hz hzx => hy ?_⟩
  have h1 : cell a n z = cell a n y := cell_eq_of_mem hz
  have h2 : cell a n z = cell a n x := cell_eq_of_mem hzx
  rw [← h2, h1]
  exact mem_cell_self n y

/-- Singletons are tree-closed for an injective coding. -/
theorem treeClosed_singleton {X : Type*} {a : X → ℕ → Bool} (ha : Function.Injective a) (x : X) :
    TreeClosed a {x} := by
  intro y hy
  have hne : a y ≠ a x := fun h => hy (ha h)
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
  refine ⟨i + 1, fun z hz hzx => hi ?_⟩
  rw [mem_singleton_iff.1 hzx] at hz
  exact (hz i (Nat.lt_succ_self i)).symm

/-- `IsoSpace M N` has a base of open tree-closed sets for the cut coding. -/
theorem exists_treeClosed_base (hdN : ∀ i, d i ∈ N) (hd : Dense (range d)) (x : IsoSpace M N) :
    ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed (cutCode d) F ∧ x ∈ F ∧ F ⊆ U := by
  intro U hU
  by_cases hx : val x ∈ M
  · rw [nhds_of_mem hx, mem_comap] at hU
    obtain ⟨t, ht, htU⟩ := hU
    obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 ht
    obtain ⟨i, hi1, hi2⟩ := exists_cut_between hd (show val x - ε < val x by linarith)
    obtain ⟨j, hj1, hj2⟩ := exists_cut_between hd (show val x < val x + ε by linarith)
    refine ⟨cell (cutCode d) (max i j + 1) x,
      isOpen_cell_of_continuous (continuous_cutCode hdN) _ x, treeClosed_cell _ _ x,
      mem_cell_self _ x, fun z hz => htU (hεt ?_)⟩
    have hzi := hz i (by omega)
    have hzj := hz j (by omega)
    simp only [cutCode, not_lt.2 hi2.le, hj1, decide_false, decide_true,
      decide_eq_false_iff_not, not_lt, decide_eq_true_eq] at hzi hzj
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith
  · exact ⟨{x}, isOpen_singleton_of_notMem hx, treeClosed_singleton (cutCode_injective hd) x,
      mem_singleton x, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩

/-- A dense set of reals contains a dense sequence. -/
theorem exists_dense_seq_of_dense (hN : Dense N) :
    ∃ d : ℕ → ℝ, (∀ i, d i ∈ N) ∧ Dense (range d) := by
  obtain ⟨t, htN, htc, htd⟩ := hN.exists_countable_dense_subset
  obtain ⟨d, rfl⟩ := htc.exists_eq_range htd.nonempty
  exact ⟨d, fun i => htN (mem_range_self i), htd⟩

/-- **`IsoSpace M N` is a retract of its free Boolean topological group**, which is Hausdorff
and, if `M` meets every fat closed set, Lindelöf. The retraction is the tree retraction for the
linear topology, composed with the continuous identity map from the free topology. -/
theorem exists_retraction_isoSpace (hM : MeetsFat M) (hMN : Disjoint M N) (hN : Dense N)
    [Nonempty (IsoSpace M N)] :
    TotallySeparatedSpace (IsoSpace M N) ∧ LindelofSpace (FreeBoolean (IsoSpace M N)) ∧
      ∃ r : FreeBoolean (IsoSpace M N) → IsoSpace M N, Continuous r ∧ Function.Surjective r := by
  obtain ⟨d, hdN, hd⟩ := exists_dense_seq_of_dense hN
  have hinj := cutCode_injective (M := M) (N := N) hd
  have hc := continuous_cutCode (M := M) hdN
  refine ⟨totallySeparatedSpace_of_injective hinj hc,
    FreeBoolean.lindelofSpace fun n =>
      IsolatedOutside.lindelofSpace_pi_subtype hM hMN.subset_compl_right _,
    retractionG₁ (cutCode d) (Classical.arbitrary _) ∘ toLin,
    (continuous_retractionG₁ hinj hc _ (exists_treeClosed_base hdN hd)).comp continuous_toLin,
    fun x => ⟨ι x, retractionG₁_ιLin _ _ x⟩⟩

/-! ### The diagonal family -/

variable {A B : Set ℝ}

/-- The diagonal point `(c, c)` of `L[A] × R[B]` for `c ∈ C = (A ∪ B)ᶜ`. -/
def diag (c : ↥((A ∪ B)ᶜ)) : IsoSpace A B × IsoSpace B A :=
  (mk c.val fun h => c.property (Or.inr h), mk c.val fun h => c.property (Or.inl h))

/-- The diagonal map is injective. -/
theorem diag_injective : Function.Injective (diag (A := A) (B := B)) := by
  intro c c' h
  have := congrArg (fun p => val p.1) h
  simp only [diag, val_mk] at this
  exact Subtype.ext this

/-- The diagonal singletons are open. -/
theorem isOpen_diag (c : ↥((A ∪ B)ᶜ)) : IsOpen ({diag c} : Set (IsoSpace A B × IsoSpace B A)) := by
  rw [← singleton_prod_singleton]
  refine (isOpen_singleton_of_notMem ?_).prod (isOpen_singleton_of_notMem ?_)
  · simp only [diag, val_mk]; exact fun h => c.property (Or.inl h)
  · simp only [diag, val_mk]; exact fun h => c.property (Or.inr h)

/-- The diagonal singletons form a locally finite family. -/
theorem locallyFinite_diag :
    LocallyFinite fun c : ↥((A ∪ B)ᶜ) => ({diag c} : Set (IsoSpace A B × IsoSpace B A)) := by
  rintro ⟨p, q⟩
  by_cases hpq : val p = val q
  · have hpA : val p ∉ A := fun h => val_notMem q (hpq ▸ h)
    have hqB : val q ∉ B := fun h => val_notMem p (hpq ▸ h)
    refine ⟨{p} ×ˢ {q}, ((isOpen_singleton_of_notMem hpA).prod
      (isOpen_singleton_of_notMem hqB)).mem_nhds ⟨mem_singleton _, mem_singleton _⟩, ?_⟩
    refine Subsingleton.finite fun c hc c' hc' => diag_injective ?_
    obtain ⟨_, h1, h2⟩ := hc
    obtain ⟨_, h1', h2'⟩ := hc'
    rw [mem_singleton_iff.1 h1] at h2
    rw [mem_singleton_iff.1 h1'] at h2'
    rw [mem_prod, mem_singleton_iff, mem_singleton_iff] at h2 h2'
    exact Prod.ext (h2.1.trans h2'.1.symm) (h2.2.trans h2'.2.symm)
  · have hδ : 0 < |val p - val q| / 2 := by
      have := abs_pos.2 (sub_ne_zero.2 hpq); linarith
    refine ⟨{z | dist (val z.1) (val p) < |val p - val q| / 2 ∧
      dist (val z.2) (val q) < |val p - val q| / 2}, ?_, ?_⟩
    · refine IsOpen.mem_nhds ?_ ⟨by simpa using hδ, by simpa using hδ⟩
      exact (isOpen_lt ((continuous_val.comp continuous_fst).dist continuous_const)
        continuous_const).inter
        (isOpen_lt ((continuous_val.comp continuous_snd).dist continuous_const) continuous_const)
    · refine finite_empty.subset fun c hc => ?_
      exfalso
      obtain ⟨_, h1, h2, h3⟩ := hc
      rw [mem_singleton_iff.1 h1] at h2 h3
      simp only [diag, val_mk, Real.dist_eq] at h2 h3
      have := abs_sub_le (val p) c (val q)
      rw [abs_sub_comm (val p) c] at this
      linarith

/-! ### The groups -/

/-- **Reznichenko's pair.** If `A` and `B` are disjoint, meet every fat closed set and have
uncountable complement, then the free Boolean topological groups `B(L[A])` and `B(R[B])` are
Lindelöf Hausdorff groups whose product is not star-Lindelöf. -/
theorem lindelof_and_not_starLindelofSpace_prod (hAB : Disjoint A B) (hA : MeetsFat A)
    (hB : MeetsFat B) (hC : ¬ ((A ∪ B)ᶜ).Countable) :
    T2Space (FreeBoolean (IsoSpace A B)) ∧ LindelofSpace (FreeBoolean (IsoSpace A B)) ∧
      T2Space (FreeBoolean (IsoSpace B A)) ∧ LindelofSpace (FreeBoolean (IsoSpace B A)) ∧
      ¬ StarLindelofSpace (FreeBoolean (IsoSpace A B) × FreeBoolean (IsoSpace B A)) := by
  have hCne : ((A ∪ B)ᶜ).Nonempty := by
    by_contra h
    exact hC (not_nonempty_iff_eq_empty.1 h ▸ countable_empty)
  obtain ⟨c₀, hc₀⟩ := hCne
  have : Nonempty (IsoSpace A B) := ⟨(diag ⟨c₀, hc₀⟩).1⟩
  have : Nonempty (IsoSpace B A) := ⟨(diag ⟨c₀, hc₀⟩).2⟩
  obtain ⟨hTL, hLL, rL, hrL, hsL⟩ := exists_retraction_isoSpace hA hAB hB.dense
  obtain ⟨hTR, hLR, rR, hrR, hsR⟩ := exists_retraction_isoSpace hB hAB.symm hA.dense
  refine ⟨inferInstance, hLL, inferInstance, hLR, ?_⟩
  have : Uncountable ↥((A ∪ B)ᶜ) := not_countable_iff.1 fun h => hC (countable_coe_iff.1 h)
  have hr : Continuous (Prod.map rL rR) := hrL.prodMap hrR
  refine StarLindelof.not_starLindelofSpace_of_locallyFinite
    (U := fun c => Prod.map rL rR ⁻¹' {diag c})
    (fun c => ⟨isClosed_singleton.preimage hr, (isOpen_diag c).preimage hr⟩)
    (fun c => ?_) (fun c c' hcc' => ?_) (locallyFinite_diag.preimage_continuous hr)
  · obtain ⟨g, hg⟩ := hsL (diag c).1
    obtain ⟨h, hh⟩ := hsR (diag c).2
    exact ⟨(g, h), by simp [hg, hh]⟩
  · refine disjoint_left.2 fun z hz hz' => hcc' (diag_injective ?_)
    exact (mem_singleton_iff.1 hz).symm.trans (mem_singleton_iff.1 hz')

end TopologyByExample.Dimension.ReznichenkoIso
