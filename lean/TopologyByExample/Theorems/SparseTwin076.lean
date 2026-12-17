/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Morita.Balogh.Orderly
import TopologyByExample.Theorems.Morita.Balogh.Ctrl

/-!
# `TopologyByExample.Theorems.SparseTwin076`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.Morita.Balogh.Basic
section _Consolidated_001

/-!
# Balogh's spaces are `T₁`, strongly zero-dimensional and normal

For `κ ≥ ℵ₁` this file proves the easy half of Balogh's Lemma 2.1 for the space `BaloghX κ`
built in `Balogh.Setup`, together with the facts about the row prefixes `W μ`:

* `exists_stage`: every open set is already open before some stage,
  because each open set is a union of at most `2 ^ κ` finite intersections of subbasic sets and
  the cofinality of `2 ^ (2 ^ κ)` exceeds `2 ^ κ`;
* `exists_served`, `served_unique`: every binary open cover is served at exactly one stage;
* `exists_isClopen_shrink_baloghX`: every binary open cover has a clopen shrinking (strong
  zero-dimensionality in the binary form); `T1Space`, `normalSpace`;
* `exists_open_seq_iInter_eq` and `isGδ_prod_univ` (Lemma 2.1(b)): `Y × ω₁` is a countable
  intersection of open sets for every set of columns `Y`;
* the row prefixes `W μ = 2 ^ κ × μ` are open, increase, cover the space, and every point of
  `W μ` lies in `W (ν + 1)` for some `ν < μ`.

The proofs follow the paper (§2), with details supplied by us; nothing here is claimed as new. The
stage-bound and normality arguments are adapted from the library's formalization of Balogh's
screenable Dowker space (`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Frame`).

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1–2 (Lemma 2.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

/-! ## Open sets of the subbase -/

theorem isOpen_of_mem_subbase {U : Set (Pt κ)} (h : U ∈ subbase (κ := κ)) :
    IsOpen[baloghTop κ] U :=
  isOpen_generateFrom_of_mem h

theorem isOpen_of_mem_base0 {U : Set (Pt κ)} (h : U ∈ (base0 : Set (Set (Pt κ)))) :
    IsOpen[baloghTop κ] U :=
  isOpen_of_mem_subbase (Or.inl h)

theorem isOpen_Wset (μ : Omega1) : IsOpen[baloghTop κ] (Wset μ) :=
  isOpen_of_mem_base0 (Or.inl ⟨μ, rfl⟩)

theorem isOpen_compl_singleton_pt (x : Pt κ) : IsOpen[baloghTop κ] ({x}ᶜ : Set (Pt κ)) :=
  isOpen_of_mem_base0 (Or.inr ⟨x, rfl⟩)

theorem isOpen_of_mem_stageSets {η : Stage κ} {U : Set (Pt κ)} (h : U ∈ stageSets Served η) :
    IsOpen[baloghTop κ] U := by
  refine isOpen_of_mem_subbase (Or.inr ?_)
  simp only [mem_iUnion]
  exact ⟨η, mem_univ η, h⟩

/-- The pieces added at a served stage are open. -/
theorem isOpen_piece {ξ : Stage κ} (hξ : Served ξ) {c : Cover κ} (hreq : req κ ξ = .inr c)
    (b : Bool) : IsOpen[baloghTop κ] (piece c b) := by
  refine isOpen_of_mem_stageSets (η := ξ) (Or.inl ⟨hξ, ?_⟩)
  simp only [reqPieces, hreq, Sum.elim_inr, coverPieces]
  cases b
  exacts [Or.inl rfl, Or.inr rfl]

/-- The pieces added at a served stage are clopen. -/
theorem isClopen_piece {ξ : Stage κ} (hξ : Served ξ) {c : Cover κ} (hreq : req κ ξ = .inr c)
    (b : Bool) : @IsClopen (BaloghX κ) _ (piece c b) := by
  refine ⟨⟨?_⟩, isOpen_piece hξ hreq b⟩
  change @IsOpen (Pt κ) (baloghTop κ) (piece c b)ᶜ
  rw [compl_piece c b]
  exact isOpen_piece hξ hreq _

/-- The sets `gset Y n` of a set-of-columns stage are open. -/
theorem isOpen_gset_of_req {ξ : Stage κ} {Y : Set (Col κ)} (hreq : req κ ξ = .inl Y) (n : ℕ) :
    IsOpen[baloghTop κ] (gset Y n) := by
  refine isOpen_of_mem_stageSets (η := ξ) (Or.inr ?_)
  simp only [reqG, hreq, Sum.elim_inl]
  exact ⟨n, rfl⟩

/-! ## Monotonicity of the stage topologies -/

theorem subbaseOf_mono {s t : Set (Stage κ)} (h : s ⊆ t) :
    subbaseOf Served s ⊆ subbaseOf Served t := by
  rintro U (hU | hU)
  · exact Or.inl hU
  · simp only [mem_iUnion] at hU
    obtain ⟨η, hη, hU⟩ := hU
    exact Or.inr (by simp only [mem_iUnion]; exact ⟨η, h hη, hU⟩)

theorem isOpen_topBelow_mono {ξ η : Stage κ} (h : ξ ≤ η) {U : Set (Pt κ)}
    (hU : IsOpen[topBelow ξ] U) : IsOpen[topBelow η] U :=
  hU.mono (generateFrom_anti (subbaseOf_mono (Iio_subset_Iio h)))

/-- A set open before some stage is open. -/
theorem isOpen_of_isOpen_topBelow {ξ : Stage κ} {U : Set (Pt κ)} (hU : IsOpen[topBelow ξ] U) :
    IsOpen[baloghTop κ] U :=
  hU.mono (generateFrom_anti (subbaseOf_mono (subset_univ _)))

/-! ## Every open set is open before some stage -/

theorem exists_finset_of_mem_subbase {U : Set (Pt κ)} (h : U ∈ subbase (κ := κ)) :
    ∃ s : Finset (Stage κ), U ∈ subbaseOf Served (s : Set (Stage κ)) := by
  classical
  rcases h with h | h
  · exact ⟨∅, Or.inl h⟩
  · simp only [mem_iUnion] at h
    obtain ⟨η, -, h⟩ := h
    exact ⟨{η}, Or.inr (by simp only [mem_iUnion]; exact ⟨η, by simp, h⟩)⟩

theorem exists_finset_of_isOpen {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) {x : Pt κ}
    (hx : x ∈ U) : ∃ (s : Finset (Stage κ)) (V : Set (Pt κ)), x ∈ V ∧ V ⊆ U ∧
      IsOpen[generateFrom (subbaseOf Served (s : Set (Stage κ)))] V := by
  classical
  let _ : TopologicalSpace (Pt κ) := baloghTop κ
  have hB := @isTopologicalBasis_of_subbasis _ (baloghTop κ) _ rfl
  obtain ⟨_, ⟨f, ⟨hfin, hfs⟩, rfl⟩, hxf, hfU⟩ := hB.exists_subset_of_mem_open hx hU
  have hstage : ∀ t, ∃ s : Finset (Stage κ), t ∈ f → t ∈ subbaseOf Served (s : Set (Stage κ)) := by
    intro t
    by_cases ht : t ∈ f
    · obtain ⟨s, hs⟩ := exists_finset_of_mem_subbase (hfs ht)
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨∅, fun h ↦ absurd h ht⟩
  choose g hg using hstage
  refine ⟨hfin.toFinset.biUnion g, ⋂₀ f, hxf, hfU, ?_⟩
  refine @Finite.isOpen_sInter _ (generateFrom (subbaseOf Served
    ((hfin.toFinset.biUnion g : Finset (Stage κ)) : Set (Stage κ)))) _ hfin fun t ht ↦
      isOpen_generateFrom_of_mem ?_
  refine subbaseOf_mono ?_ (hg t ht)
  intro η hη
  simp only [Finset.coe_biUnion, Finite.coe_toFinset, mem_iUnion]
  exact ⟨t, ht, hη⟩

/-- Families of finite sets of stages indexed by the points are bounded. -/
theorem exists_stage_bound (hκ : ℵ₁ ≤ κ) (g : Pt κ → Finset (Stage κ)) :
    ∃ ξ : Stage κ, ∀ y, ∀ η ∈ g y, η < ξ := by
  have h0 := aleph0_le_of_aleph_one_le hκ
  have h2 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ κ := (aleph0_lt_two_power h0).le
  have hb : ∀ y, ∃ ξ : Stage κ, ∀ η ∈ g y, η < ξ := fun y ↦ by
    obtain ⟨ξ, hξ⟩ := exists_stage_above h0 (ι := g y) (Cardinal.mk_le_aleph0.trans h2)
      Subtype.val
    exact ⟨ξ, fun η hη ↦ hξ ⟨η, hη⟩⟩
  choose b hb using hb
  obtain ⟨ξ, hξ⟩ := exists_stage_above h0 (mk_col_prod_omega1 h0).le b
  exact ⟨ξ, fun y η hη ↦ (hb y η hη).trans (hξ y)⟩

/-- Every open set is open before some stage. -/
theorem exists_stage (hκ : ℵ₁ ≤ κ) {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) :
    ∃ ξ, IsOpen[topBelow ξ] U := by
  classical
  have hloc : ∀ x : Pt κ, ∃ (s : Finset (Stage κ)) (V : Set (Pt κ)),
      x ∈ U → x ∈ V ∧ V ⊆ U ∧ IsOpen[generateFrom (subbaseOf Served (s : Set (Stage κ)))] V := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨s, V, h⟩ := exists_finset_of_isOpen hU hx
      exact ⟨s, V, fun _ ↦ h⟩
    · exact ⟨∅, ∅, fun h ↦ absurd h hx⟩
  choose s V hV using hloc
  obtain ⟨ξ, hξ⟩ := exists_stage_bound hκ s
  refine ⟨ξ, ?_⟩
  have hUe : U = ⋃ x ∈ U, V x := by
    apply Subset.antisymm
    · intro x hx
      exact mem_biUnion hx (hV x hx).1
    · exact iUnion₂_subset fun x hx ↦ (hV x hx).2.1
  rw [hUe]
  let _ : TopologicalSpace (Pt κ) := topBelow ξ
  refine isOpen_biUnion fun x hx ↦ ?_
  refine (hV x hx).2.2.mono (generateFrom_anti (subbaseOf_mono ?_))
  intro η hη
  exact hξ x η hη

/-! ## Served stages -/

/-- A request is served at most once. -/
theorem served_unique {ξ η : Stage κ} (hξ : Served ξ) (hη : Served η)
    (h : req κ ξ = req κ η) : ξ = η := by
  rcases lt_trichotomy ξ η with hlt | heq | hgt
  · exact absurd h (((served_iff η).1 hη).choose_spec.2.2.2 ξ hlt hξ)
  · exact heq
  · exact absurd h.symm (((served_iff ξ).1 hξ).choose_spec.2.2.2 η hgt hη)

/-- **Every binary open cover is served** at some stage. -/
theorem exists_served (hκ : ℵ₁ ≤ κ) {c : Cover κ} (hcov : c.1 ∪ c.2 = univ)
    (h₀ : IsOpen[baloghTop κ] c.1) (h₁ : IsOpen[baloghTop κ] c.2) :
    ∃ ξ, Served ξ ∧ req κ ξ = .inr c := by
  obtain ⟨ξ₀, hξ₀⟩ := exists_stage hκ h₀
  obtain ⟨ξ₁, hξ₁⟩ := exists_stage hκ h₁
  obtain ⟨η, hη, hreq⟩ := req_inr_frequently hκ c (max ξ₀ ξ₁)
  by_cases hA : Served η
  · exact ⟨η, hA, hreq⟩
  · by_contra hno
    refine hA ((served_iff η).2 ⟨c, hreq, hcov, fun b ↦ ?_, fun η' _ hη' he ↦ ?_⟩)
    · cases b
      · exact isOpen_topBelow_mono ((le_max_left _ _).trans hη.le) hξ₀
      · exact isOpen_topBelow_mono ((le_max_right _ _).trans hη.le) hξ₁
    · exact hno ⟨η', hη', he.trans hreq⟩

/-! ## Lemma 2.1(a): `T₁`, strongly zero-dimensional, normal -/

/-- Points are closed: complements of points are subbasic. -/
instance : T1Space (BaloghX κ) :=
  ⟨fun x ↦ by
    rw [← isOpen_compl_iff]
    exact isOpen_compl_singleton_pt (κ := κ) x⟩

/-- **Strong zero-dimensionality (binary form).** Every binary open cover `(U₀, U₁)` has a clopen
shrinking: a clopen `P ⊆ U₁` with `Pᶜ ⊆ U₀`. -/
theorem exists_isClopen_shrink_baloghX (hκ : ℵ₁ ≤ κ) {U₀ U₁ : Set (BaloghX κ)}
    (h₀ : IsOpen U₀) (h₁ : IsOpen U₁) (hcov : U₀ ∪ U₁ = univ) :
    ∃ P : Set (BaloghX κ), IsClopen P ∧ P ⊆ U₁ ∧ Pᶜ ⊆ U₀ := by
  obtain ⟨ξ, hξ, hreq⟩ := exists_served (c := (U₀, U₁)) hκ hcov h₀ h₁
  refine ⟨piece (U₀, U₁) true, isClopen_piece hξ hreq true, piece_true_subset hcov, ?_⟩
  intro x hx
  apply piece_false_subset (c := (U₀, U₁)) hcov
  have : side (U₀, U₁) x ≠ true := hx
  change side (U₀, U₁) x = false
  simpa using this

/-- **Normality.** -/
theorem normalSpace (hκ : ℵ₁ ≤ κ) : NormalSpace (BaloghX κ) := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hcov : tᶜ ∪ sᶜ = univ := by
    rw [← compl_inter, inter_comm, hst.inter_eq, compl_empty]
  obtain ⟨P, hP, hP₁, hP₀⟩ :=
    exists_isClopen_shrink_baloghX hκ ht.isOpen_compl hs.isOpen_compl hcov
  refine ⟨Pᶜ, P, hP.compl.isOpen, hP.isOpen, fun x hx hxP ↦ hP₁ hxP hx, fun x hx ↦ ?_,
    disjoint_compl_left⟩
  by_contra hxP
  exact hP₀ hxP hx

/-! ## Lemma 2.1(b): `Y × ω₁` is a `G_δ` -/

/-- **Lemma 2.1(b).** For every set of columns `Y`, `Y × ω₁` is the intersection of a sequence of
open sets (the sets `gset Y n` of the unique stage requesting `Y`). -/
theorem exists_open_seq_iInter_eq (hκ : ℵ₁ ≤ κ) (Y : Set (Col κ)) :
    ∃ G : ℕ → Set (Pt κ), (∀ n, IsOpen[baloghTop κ] (G n)) ∧ ⋂ n, G n = Y ×ˢ univ := by
  obtain ⟨ξ, hξ, -⟩ := req_inl_existsUnique hκ Y
  exact ⟨gset Y, isOpen_gset_of_req hξ, iInter_gset Y⟩

theorem isGδ_prod_univ (hκ : ℵ₁ ≤ κ) (Y : Set (Col κ)) :
    @IsGδ (BaloghX κ) _ (Y ×ˢ univ) := by
  obtain ⟨G, hG, hGY⟩ := exists_open_seq_iInter_eq hκ Y
  let _ : TopologicalSpace (Pt κ) := baloghTop κ
  have : IsGδ (⋂ n, G n) := IsGδ.iInter_of_isOpen hG
  rw [hGY] at this
  exact this

/-! ## The row prefixes -/

theorem wset_mono : Monotone (Wset (κ := κ)) :=
  fun _ _ h _ hx ↦ lt_of_lt_of_le hx h

theorem iUnion_wset : ⋃ μ, Wset (κ := κ) μ = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨Order.succ x.2, Order.lt_succ x.2⟩

/-- Continuity at limits: every point of `W μ` lies in `W (ν + 1)` for some `ν < μ`. -/
theorem wset_cont (x : Pt κ) (μ : Omega1) (hx : x ∈ Wset μ) :
    ∃ ν < μ, x ∈ Wset (Order.succ ν) :=
  ⟨x.2, hx, Order.lt_succ x.2⟩

end TopologyByExample.Morita.Balogh

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.Balogh.NbhdBase
section _Consolidated_002

/-!
# Balogh's spaces: the neighbourhood base and complete neighbourhoods

Fix a point `x = (α, μ)` of Balogh's space. For a served stage `ξ` (one carrying a binary cover
`c`), the *side* `sideAt ξ x` of `x` is the index of the piece of the partition serving `c` that
contains `x`. A *neighbourhood datum* `d : NbhdData κ` consists of finite sets `t1` of stages,
`t2` of pairs (stage, index) and `K` of points; it is valid at `x` (`NbhdData.Valid`) when the
stages of `t1` are served, every `(ξ, n) ∈ t2` is a set-of-columns stage `ξ` whose `n`th set
contains `x` (we require this so that the neighbourhood contains `x`), and `K` consists of
points other than `x` of height at most `μ`. The set `nbhd x d` is `V_{t¹,t²,K}(x)` of the
paper: the points with the same side as `x` at every stage of `t1`, lying in the `n`th set of
every `(ξ, n) ∈ t2`, of height at most `μ`, and outside `K`.

* `isOpen_nbhd`, `mem_nbhd_self`: `nbhd x d` is an open neighbourhood of `x`, in every topology
  `generateFrom (subbaseOf Served s)` with `s` containing the stages of `d`; in particular in
  Balogh's topology (`isOpen_nbhd_baloghTop`) and, for stages below `η`, in `topBelow η`.
* `exists_nbhd_subset`: these sets form a neighbourhood base at `x`, and if `U` is open in
  `generateFrom (subbaseOf Served s)` the datum can be taken with all stages in `s`
  (`exists_nbhd_subset_baloghTop`, `exists_nbhd_subset_topBelow`).
* `NbhdData.Complete` (Definition 2.4 of the paper): for every `ξ ∈ t1`, the truncation of the
  neighbourhood at `ξ` (keeping the stages below `ξ` and all of `K`) lies in the member of the
  cover at `ξ` indexed by the side of `x`.
* `exists_complete_ext` (Lemma 2.5 of the paper): every valid datum has a complete valid
  extension. We induct on the greatest failing index, and we let the set `K` of the repaired
  datum range over the points of height at most `μ` (it may contain points of `x`'s row).
* `exists_complete_mem`, `exists_complete_insert`: the two forms in which the lemma is used when
  the system of complete neighbourhoods is built: a complete datum containing a given served
  stage, and a complete extension of a datum by one more served stage.

The proofs follow the paper; the induction measure and the other details are ours. Nothing here
is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §2 (Definition 2.4, Lemma 2.5 and the neighbourhood base before them).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

namespace NbhdBase

/-- The points of height at most `μ` form a row prefix `Wset ν`. -/
theorem exists_wset_eq (μ : Omega1) : ∃ ν : Omega1, (Wset ν : Set (Pt κ)) = {y | y.2 ≤ μ} := by
  obtain ⟨ν, hν, hmin⟩ := wellFounded_lt.has_min {ν : Omega1 | μ < ν} (exists_gt μ)
  refine ⟨ν, ?_⟩
  ext y
  simp only [Wset, mem_ofPred_eq]
  refine ⟨fun hy ↦ ?_, fun hy ↦ lt_of_le_of_lt hy hν⟩
  by_contra h
  exact hmin y.2 (lt_of_not_ge h) hy

end NbhdBase

open NbhdBase

/-! ## Sides, members and the sets of Case 2, indexed by stages -/

/-- The side `x(ξ)` of `x` at the stage `ξ`: its side in the partition serving the cover requested
at `ξ` (`false` if a set of columns is requested at `ξ`). -/
def sideAt (ξ : Stage κ) (x : Pt κ) : Bool :=
  Sum.elim (fun _ ↦ false) (fun c ↦ side c x) (req κ ξ)

/-- The member `U^b_ξ` of the cover requested at `ξ` (`univ` if a set of columns is
requested). -/
def reqPart (ξ : Stage κ) (b : Bool) : Set (Pt κ) :=
  Sum.elim (fun _ ↦ univ) (fun c ↦ coverPart c b) (req κ ξ)

/-- The `n`th set `G^n_ξ` of Case 2 for the set of columns requested at `ξ` (`univ` if a cover is
requested). -/
def reqGset (ξ : Stage κ) (n : ℕ) : Set (Pt κ) :=
  Sum.elim (fun Y ↦ gset Y n) (fun _ ↦ univ) (req κ ξ)

theorem sideAt_of_req {ξ : Stage κ} {c : Cover κ} (h : req κ ξ = .inr c) (x : Pt κ) :
    sideAt ξ x = side c x := by
  simp [sideAt, h]

theorem reqPart_of_req {ξ : Stage κ} {c : Cover κ} (h : req κ ξ = .inr c) (b : Bool) :
    reqPart ξ b = coverPart c b := by
  simp [reqPart, h]

theorem reqGset_of_req {ξ : Stage κ} {Y : Set (Col κ)} (h : req κ ξ = .inl Y) (n : ℕ) :
    reqGset ξ n = gset Y n := by
  simp [reqGset, h]

/-- At a served stage, a point lies in the member of the cover indexed by its side. -/
theorem mem_reqPart_sideAt {ξ : Stage κ} (hξ : Served ξ) (x : Pt κ) :
    x ∈ reqPart ξ (sideAt ξ x) := by
  obtain ⟨c, hc, hcov, -⟩ := (served_iff ξ).1 hξ
  rw [sideAt_of_req hc, reqPart_of_req hc]
  exact mem_coverPart_side hcov x

/-- At a served stage `ξ`, the members of the cover are open in `topBelow ξ`. -/
theorem isOpen_reqPart {ξ : Stage κ} (hξ : Served ξ) (b : Bool) :
    IsOpen[topBelow ξ] (reqPart ξ b) := by
  obtain ⟨c, hc, -, hop, -⟩ := (served_iff ξ).1 hξ
  rw [reqPart_of_req hc]
  exact hop b

/-! ## Neighbourhood data -/

variable (κ) in
/-- A neighbourhood datum `(t¹, t², K)`: finite sets of stages, of (stage, index) pairs and of
points. -/
structure NbhdData where
  /-- The served stages whose pieces are used. -/
  t1 : Finset (Stage κ)
  /-- The pairs `(ξ, n)` whose sets `G^n_ξ` are used. -/
  t2 : Finset (Stage κ × ℕ)
  /-- The removed points. -/
  K : Finset (Pt κ)

namespace NbhdData

/-- Validity of a datum at `x`: the stages of `t1` are served, every `(ξ, n) ∈ t2` is a
set-of-columns stage whose `n`th set contains `x`, and the points of `K` are points other than
`x` of height at most that of `x`. -/
structure Valid (x : Pt κ) (d : NbhdData κ) : Prop where
  /-- The stages of `t1` are served. -/
  t1_served : ∀ ξ ∈ d.t1, Served ξ
  /-- Every pair of `t2` is a set-of-columns stage whose set contains `x`. -/
  t2_mem : ∀ p ∈ d.t2, ∃ Y, req κ p.1 = .inl Y ∧ x ∈ gset Y p.2
  /-- The points of `K` lie in `W_{μ+1} \ {x}`. -/
  K_sub : ∀ y ∈ d.K, y.2 ≤ x.2 ∧ y ≠ x

/-- Extension of data: each of the three sets grows. -/
structure Le (d e : NbhdData κ) : Prop where
  /-- `t1` grows. -/
  t1 : d.t1 ⊆ e.t1
  /-- `t2` grows. -/
  t2 : d.t2 ⊆ e.t2
  /-- `K` grows. -/
  K : d.K ⊆ e.K

theorem Le.refl (d : NbhdData κ) : d.Le d := ⟨subset_rfl, subset_rfl, subset_rfl⟩

theorem Le.trans {d e f : NbhdData κ} (h : d.Le e) (h' : e.Le f) : d.Le f :=
  ⟨h.t1.trans h'.t1, h.t2.trans h'.t2, h.K.trans h'.K⟩

open Classical in
/-- The union of two data. -/
def union (d e : NbhdData κ) : NbhdData κ := ⟨d.t1 ∪ e.t1, d.t2 ∪ e.t2, d.K ∪ e.K⟩

theorem le_union_left (d e : NbhdData κ) : d.Le (d.union e) := by
  classical
  exact ⟨Finset.subset_union_left, Finset.subset_union_left, Finset.subset_union_left⟩

theorem le_union_right (d e : NbhdData κ) : e.Le (d.union e) := by
  classical
  exact ⟨Finset.subset_union_right, Finset.subset_union_right, Finset.subset_union_right⟩

theorem mem_union_t1 {d e : NbhdData κ} {ξ : Stage κ} :
    ξ ∈ (d.union e).t1 ↔ ξ ∈ d.t1 ∨ ξ ∈ e.t1 := by
  classical
  simp [union]

theorem mem_union_t2 {d e : NbhdData κ} {p : Stage κ × ℕ} :
    p ∈ (d.union e).t2 ↔ p ∈ d.t2 ∨ p ∈ e.t2 := by
  classical
  simp [union]

theorem mem_union_K {d e : NbhdData κ} {y : Pt κ} :
    y ∈ (d.union e).K ↔ y ∈ d.K ∨ y ∈ e.K := by
  classical
  simp [union]

theorem Valid.union {x : Pt κ} {d e : NbhdData κ} (hd : d.Valid x) (he : e.Valid x) :
    (d.union e).Valid x where
  t1_served ξ h := (mem_union_t1.1 h).elim (hd.t1_served ξ) (he.t1_served ξ)
  t2_mem p h := (mem_union_t2.1 h).elim (hd.t2_mem p) (he.t2_mem p)
  K_sub y h := (mem_union_K.1 h).elim (hd.K_sub y) (he.K_sub y)

/-- The empty datum. -/
def empty : NbhdData κ := ⟨∅, ∅, ∅⟩

theorem valid_empty (x : Pt κ) : (empty : NbhdData κ).Valid x :=
  ⟨by simp [empty], by simp [empty], by simp [empty]⟩

/-- The truncation of a datum at `ξ`: the stages below `ξ`, with `K` kept. -/
def trunc (d : NbhdData κ) (ξ : Stage κ) : NbhdData κ :=
  ⟨d.t1.filter (· < ξ), d.t2.filter (·.1 < ξ), d.K⟩

theorem trunc_le (d : NbhdData κ) (ξ : Stage κ) : (d.trunc ξ).Le d :=
  ⟨Finset.filter_subset _ _, Finset.filter_subset _ _, subset_rfl⟩

theorem Le.trunc {d e : NbhdData κ} (h : d.Le e) (ξ : Stage κ) : (d.trunc ξ).Le (e.trunc ξ) :=
  ⟨Finset.filter_subset_filter _ h.t1, Finset.filter_subset_filter _ h.t2, h.K⟩

end NbhdData

open NbhdData

/-- The neighbourhood `V_{t¹,t²,K}(x)` of the paper: the points with the side of `x` at every
stage of `t1`, in `G^n_ξ` for every `(ξ, n) ∈ t2`, of height at most that of `x`, and not in
`K`. -/
def nbhd (x : Pt κ) (d : NbhdData κ) : Set (Pt κ) :=
  {y | (∀ ξ ∈ d.t1, sideAt ξ y = sideAt ξ x) ∧ (∀ p ∈ d.t2, y ∈ reqGset p.1 p.2) ∧
    y.2 ≤ x.2 ∧ y ∉ d.K}

theorem nbhd_anti {x : Pt κ} {d e : NbhdData κ} (h : d.Le e) : nbhd x e ⊆ nbhd x d :=
  fun _ hy ↦ ⟨fun ξ hξ ↦ hy.1 ξ (h.t1 hξ), fun p hp ↦ hy.2.1 p (h.t2 hp), hy.2.2.1,
    fun hK ↦ hy.2.2.2 (h.K hK)⟩

theorem nbhd_union (x : Pt κ) (d e : NbhdData κ) :
    nbhd x (d.union e) = nbhd x d ∩ nbhd x e := by
  refine Subset.antisymm (fun y hy ↦ ⟨nbhd_anti (le_union_left d e) hy,
    nbhd_anti (le_union_right d e) hy⟩) ?_
  rintro y ⟨hd, he⟩
  refine ⟨fun ξ hξ ↦ ?_, fun p hp ↦ ?_, hd.2.2.1, fun hK ↦ ?_⟩
  · exact (mem_union_t1.1 hξ).elim (hd.1 ξ) (he.1 ξ)
  · exact (mem_union_t2.1 hp).elim (hd.2.1 p) (he.2.1 p)
  · exact (mem_union_K.1 hK).elim hd.2.2.2 he.2.2.2

/-- A valid neighbourhood contains its point. -/
theorem mem_nbhd_self {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) : x ∈ nbhd x d := by
  refine ⟨fun _ _ ↦ rfl, fun p hp ↦ ?_, le_rfl, fun hK ↦ (hd.K_sub x hK).2 rfl⟩
  obtain ⟨Y, hY, hx⟩ := hd.t2_mem p hp
  rwa [reqGset_of_req hY]

theorem nbhd_eq_inter (x : Pt κ) (d : NbhdData κ) :
    nbhd x d = (⋂ ξ ∈ d.t1, {y | sideAt ξ y = sideAt ξ x}) ∩ (⋂ p ∈ d.t2, reqGset p.1 p.2) ∩
      ({y | y.2 ≤ x.2} ∩ ⋂ z ∈ d.K, ({z}ᶜ : Set (Pt κ))) := by
  ext y
  simp only [nbhd, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨⟨h1, h2⟩, h3, fun z hz hyz ↦ h4 (hyz ▸ hz)⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨h1, h2, h3, fun hK ↦ h4 y hK rfl⟩

/-- `V_{t¹,t²,K}(x)` is open in the topology generated by `base0` and the sets added at the stages
of `s`, provided `s` contains the stages of the datum. -/
theorem isOpen_nbhd {s : Set (Stage κ)} {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x)
    (h1 : ∀ ξ ∈ d.t1, ξ ∈ s) (h2 : ∀ p ∈ d.t2, p.1 ∈ s) :
    IsOpen[generateFrom (subbaseOf Served s)] (nbhd x d) := by
  let _ : TopologicalSpace (Pt κ) := generateFrom (subbaseOf Served s)
  have hstage : ∀ η ∈ s, ∀ u ∈ stageSets Served η, IsOpen u := fun η hη u hu ↦
    isOpen_generateFrom_of_mem (Or.inr (mem_biUnion hη hu))
  rw [nbhd_eq_inter]
  refine ((isOpen_biInter_finset fun ξ hξ ↦ ?_).inter
    (isOpen_biInter_finset fun p hp ↦ ?_)).inter
    (IsOpen.inter ?_ (isOpen_biInter_finset fun z _ ↦ ?_))
  · obtain ⟨c, hc, -⟩ := (served_iff ξ).1 (hd.t1_served ξ hξ)
    refine hstage ξ (h1 ξ hξ) _ (Or.inl ⟨hd.t1_served ξ hξ, ?_⟩)
    have : {y | sideAt ξ y = sideAt ξ x} = piece c (side c x) := by
      ext y; simp [piece, sideAt_of_req hc]
    rw [this]
    simp only [reqPieces, hc, Sum.elim_inr, coverPieces]
    cases side c x <;> simp
  · obtain ⟨Y, hY, -⟩ := hd.t2_mem p hp
    refine hstage p.1 (h2 p hp) _ (Or.inr ?_)
    simp only [reqG, hY, Sum.elim_inl, reqGset_of_req hY]
    exact mem_range_self _
  · obtain ⟨ν, hν⟩ := exists_wset_eq (κ := κ) x.2
    rw [← hν]
    exact isOpen_generateFrom_of_mem (Or.inl (Or.inl (mem_range_self ν)))
  · exact isOpen_generateFrom_of_mem (Or.inl (Or.inr (mem_range_self z)))

/-- `V_{t¹,t²,K}(x)` is open in Balogh's topology. -/
theorem isOpen_nbhd_baloghTop {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) :
    IsOpen[baloghTop κ] (nbhd x d) :=
  isOpen_nbhd hd (fun _ _ ↦ mem_univ _) fun _ _ ↦ mem_univ _

/-- `V_{t¹,t²,K}(x)` is a neighbourhood of `x` in Balogh's space. -/
theorem nbhd_mem_nhds {x : BaloghX κ} {d : NbhdData κ} (hd : d.Valid x) :
    (nbhd x d : Set (BaloghX κ)) ∈ 𝓝 x :=
  @IsOpen.mem_nhds (BaloghX κ) _ _ _ (isOpen_nbhd_baloghTop hd) (mem_nbhd_self hd)

/-! ## The neighbourhood base -/

/-- The sets `V_{t¹,t²,K}(x)` form a neighbourhood base at `x` in the topology generated by `base0`
and the sets added at the stages of `s`, with data whose stages lie in `s`. -/
theorem exists_nbhd_subset {s : Set (Stage κ)} {U : Set (Pt κ)}
    (hU : IsOpen[generateFrom (subbaseOf Served s)] U) {x : Pt κ} (hx : x ∈ U) :
    ∃ d : NbhdData κ, d.Valid x ∧ (∀ ξ ∈ d.t1, ξ ∈ s) ∧ (∀ p ∈ d.t2, p.1 ∈ s) ∧
      nbhd x d ⊆ U := by
  induction hU generalizing x with
  | basic u hu =>
    rcases hu with (⟨ν, rfl⟩ | ⟨z, rfl⟩) | hu
    · refine ⟨empty, valid_empty x, by simp [empty], by simp [empty], fun y hy ↦ ?_⟩
      exact lt_of_le_of_lt hy.2.2.1 hx
    · by_cases hz : z.2 ≤ x.2
      · have hxz : x ≠ z := hx
        refine ⟨⟨∅, ∅, {z}⟩, ⟨by simp, by simp, ?_⟩, by simp, by simp, fun y hy hyz ↦ ?_⟩
        · simp only [Finset.mem_singleton]
          rintro y rfl
          exact ⟨hz, hxz.symm⟩
        · exact hy.2.2.2 (Finset.mem_singleton.2 hyz)
      · refine ⟨empty, valid_empty x, by simp [empty], by simp [empty], fun y hy hyz ↦ ?_⟩
        exact hz (hyz ▸ hy.2.2.1)
    · obtain ⟨η, hη, hu⟩ := mem_iUnion₂.1 hu
      rcases hu with ⟨hser, hu⟩ | hu
      · obtain ⟨c, hc, -⟩ := (served_iff η).1 hser
        simp only [reqPieces, hc, Sum.elim_inr, coverPieces, mem_insert_iff,
          mem_singleton_iff] at hu
        have hux : u = piece c (side c x) := by
          rcases hu with rfl | rfl <;> exact (congrArg (piece c) hx).symm
        refine ⟨⟨{η}, ∅, ∅⟩, ⟨by simpa using hser, by simp, by simp⟩, by simpa using hη,
          by simp, fun y hy ↦ ?_⟩
        have := hy.1 η (Finset.mem_singleton_self η)
        rw [sideAt_of_req hc, sideAt_of_req hc] at this
        rw [hux]
        exact this
      · cases hY : req κ η with
        | inr c => simp [reqG, hY] at hu
        | inl Y =>
          simp only [reqG, hY, Sum.elim_inl, mem_range] at hu
          obtain ⟨n, rfl⟩ := hu
          refine ⟨⟨∅, {(η, n)}, ∅⟩, ⟨by simp, ?_, by simp⟩, by simp, by simpa using hη,
            fun y hy ↦ ?_⟩
          · simp only [Finset.mem_singleton]
            rintro p rfl
            exact ⟨Y, hY, hx⟩
          · have := hy.2.1 (η, n) (Finset.mem_singleton_self _)
            rwa [reqGset_of_req hY] at this
  | univ =>
    exact ⟨empty, valid_empty x, by simp [empty], by simp [empty], subset_univ _⟩
  | inter u v _ _ ihu ihv =>
    obtain ⟨d, hd, hd1, hd2, hdu⟩ := ihu hx.1
    obtain ⟨e, he, he1, he2, hev⟩ := ihv hx.2
    refine ⟨d.union e, hd.union he, fun ξ hξ ↦ ?_, fun p hp ↦ ?_, ?_⟩
    · exact (mem_union_t1.1 hξ).elim (hd1 ξ) (he1 ξ)
    · exact (mem_union_t2.1 hp).elim (hd2 p) (he2 p)
    · rw [nbhd_union]
      exact inter_subset_inter hdu hev
  | sUnion S _ ih =>
    obtain ⟨u, huS, hxu⟩ := mem_sUnion.1 hx
    obtain ⟨d, hd, hd1, hd2, hdu⟩ := ih u huS hxu
    exact ⟨d, hd, hd1, hd2, hdu.trans (subset_sUnion_of_mem huS)⟩

/-- The neighbourhood base at `x` in Balogh's space. -/
theorem exists_nbhd_subset_baloghTop {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) {x : Pt κ}
    (hx : x ∈ U) : ∃ d : NbhdData κ, d.Valid x ∧ nbhd x d ⊆ U := by
  obtain ⟨d, hd, -, -, h⟩ := exists_nbhd_subset hU hx
  exact ⟨d, hd, h⟩

/-- For a set open in `topBelow η`, the neighbourhood can be chosen with all stages below `η`. -/
theorem exists_nbhd_subset_topBelow {η : Stage κ} {U : Set (Pt κ)} (hU : IsOpen[topBelow η] U)
    {x : Pt κ} (hx : x ∈ U) :
    ∃ d : NbhdData κ, d.Valid x ∧ (∀ ξ ∈ d.t1, ξ < η) ∧ (∀ p ∈ d.t2, p.1 < η) ∧
      nbhd x d ⊆ U :=
  exists_nbhd_subset hU hx

/-! ## Complete neighbourhoods (Definition 2.4, Lemma 2.5) -/

namespace NbhdData

/-- Definition 2.4 of the paper: `V_{t¹,t²,K}(x)` is complete if for every `ξ ∈ t¹` the truncation
`V_{t¹|ξ,t²|ξ,K}(x)` lies in the member `U^{x(ξ)}_ξ` of the cover at `ξ`. -/
def Complete (x : Pt κ) (d : NbhdData κ) : Prop :=
  ∀ ξ ∈ d.t1, nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x)

open Classical in
/-- The failing indices of a datum: the stages `ξ ∈ t¹` at which completeness fails. -/
def failing (x : Pt κ) (d : NbhdData κ) : Finset (Stage κ) :=
  d.t1.filter fun ξ ↦ ¬ nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x)

theorem mem_failing {x : Pt κ} {d : NbhdData κ} {ξ : Stage κ} :
    ξ ∈ d.failing x ↔ ξ ∈ d.t1 ∧ ¬ nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x) := by
  classical
  simp [failing]

theorem complete_of_failing_eq_empty {x : Pt κ} {d : NbhdData κ} (h : d.failing x = ∅) :
    d.Complete x := by
  intro ξ hξ
  by_contra hc
  have : ξ ∈ d.failing x := mem_failing.2 ⟨hξ, hc⟩
  simp [h] at this

/-- The complete neighbourhood lies in the member of the cover at every stage of `t¹`. -/
theorem Complete.nbhd_subset {x : Pt κ} {d : NbhdData κ} (hc : d.Complete x) {ξ : Stage κ}
    (hξ : ξ ∈ d.t1) : nbhd x d ⊆ reqPart ξ (sideAt ξ x) :=
  (nbhd_anti (d.trunc_le ξ)).trans (hc ξ hξ)

/-- One step of the proof of Lemma 2.5: repairing the greatest failing index `η` gives an
extension all of whose failing indices are below `η`. -/
theorem exists_step {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) {η : Stage κ}
    (hη : η ∈ d.failing x) (hmax : ∀ ξ ∈ d.failing x, ξ ≤ η) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ ∀ ξ ∈ d'.failing x, ξ < η := by
  have hηt := (mem_failing.1 hη).1
  have hser := hd.t1_served η hηt
  obtain ⟨e, he, he1, he2, heU⟩ :=
    exists_nbhd_subset_topBelow (isOpen_reqPart hser (sideAt η x)) (mem_reqPart_sideAt hser x)
  refine ⟨d.union e, hd.union he, le_union_left d e, fun ξ hξ ↦ ?_⟩
  obtain ⟨hξt, hξf⟩ := mem_failing.1 hξ
  by_contra hlt
  rcases (le_of_not_gt hlt).eq_or_lt with rfl | hgt
  · -- the repaired index
    refine hξf ((nbhd_anti ?_).trans heU)
    refine ⟨fun ξ' h' ↦ ?_, fun p h' ↦ ?_, (le_union_right d e).K⟩
    · exact Finset.mem_filter.2 ⟨(le_union_right d e).t1 h', he1 ξ' h'⟩
    · exact Finset.mem_filter.2 ⟨(le_union_right d e).t2 h', he2 p h'⟩
  · -- an index above the repaired one
    have hξd : ξ ∈ d.t1 := (mem_union_t1.1 hξt).resolve_right fun h ↦
      lt_asymm hgt (he1 ξ h)
    have hgood : nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x) := by
      by_contra hbad
      exact absurd (hmax ξ (mem_failing.2 ⟨hξd, hbad⟩)) (not_le.2 hgt)
    exact hξf ((nbhd_anti ((le_union_left d e).trunc ξ)).trans hgood)

theorem exists_complete_ext_aux (x : Pt κ) (η : Stage κ) :
    ∀ d : NbhdData κ, d.Valid x → (∀ ξ ∈ d.failing x, ξ < η) →
      ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ d'.Complete x := by
  induction η using WellFoundedLT.induction with
  | ind η ih =>
    intro d hd hlt
    by_cases hne : (d.failing x).Nonempty
    · set η₀ := (d.failing x).max' hne
      obtain ⟨d', hd', hle, hlt'⟩ := exists_step hd ((d.failing x).max'_mem hne)
        fun ξ hξ ↦ (d.failing x).le_max' ξ hξ
      obtain ⟨d'', hd'', hle', hc⟩ :=
        ih η₀ (hlt η₀ ((d.failing x).max'_mem hne)) d' hd' hlt'
      exact ⟨d'', hd'', hle.trans hle', hc⟩
    · exact ⟨d, hd, Le.refl d,
        complete_of_failing_eq_empty (Finset.not_nonempty_iff_eq_empty.1 hne)⟩

end NbhdData

/-- **Completeness Lemma** (Lemma 2.5 of Balogh's paper): every valid neighbourhood datum at `x`
has a complete valid extension. The proof follows the paper; we induct on the greatest failing
index. -/
theorem exists_complete_ext {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ d'.Complete x := by
  by_cases hne : (d.failing x).Nonempty
  · obtain ⟨d', hd', hle, hlt⟩ := exists_step hd ((d.failing x).max'_mem hne)
      fun ξ hξ ↦ (d.failing x).le_max' ξ hξ
    obtain ⟨d'', hd'', hle', hc⟩ := exists_complete_ext_aux x _ d' hd' hlt
    exact ⟨d'', hd'', hle.trans hle', hc⟩
  · exact ⟨d, hd, Le.refl d,
      complete_of_failing_eq_empty (Finset.not_nonempty_iff_eq_empty.1 hne)⟩

/-- A complete valid datum at `x` whose `t¹` contains a given served stage `ξ₀` (property (N-1)
in the construction of the system of complete neighbourhoods). -/
theorem exists_complete_mem (x : Pt κ) {ξ₀ : Stage κ} (hξ₀ : Served ξ₀) :
    ∃ d : NbhdData κ, d.Valid x ∧ d.Complete x ∧ ξ₀ ∈ d.t1 := by
  obtain ⟨d, hd, hle, hc⟩ :=
    exists_complete_ext (d := ⟨{ξ₀}, ∅, ∅⟩) (x := x) ⟨by simpa using hξ₀, by simp, by simp⟩
  exact ⟨d, hd, hc, hle.t1 (Finset.mem_singleton_self ξ₀)⟩

open Classical in
/-- Extending a valid datum by one more served stage `θ` and completing (used for property (N-2)
in the construction of the system of complete neighbourhoods). -/
theorem exists_complete_insert {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) {θ : Stage κ}
    (hθ : Served θ) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ θ ∈ d'.t1 ∧ d'.Complete x := by
  have hv : (NbhdData.Valid x ⟨insert θ d.t1, d.t2, d.K⟩) :=
    ⟨fun ξ h ↦ (Finset.mem_insert.1 h).elim (fun h ↦ h ▸ hθ) (hd.t1_served ξ), hd.t2_mem,
      hd.K_sub⟩
  obtain ⟨d', hd', hle, hc⟩ := exists_complete_ext hv
  exact ⟨d', hd', ⟨(Finset.subset_insert θ d.t1).trans hle.t1, hle.t2, hle.K⟩,
    hle.t1 (Finset.mem_insert_self θ d.t1), hc⟩

end TopologyByExample.Morita.Balogh

end
end
end _Consolidated_002
