/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.NaturalExtension
public import TopologyByExample.Theorems.CompactLimits

/-!
# General-topology tools for tree-like continua

This file collects facts about spaces with tree covers (`HasTreeCovers`) used to recognise
tree-like continua.

* `hasTreeCovers_of_separating`: a compact metrizable space has tree covers if it carries a
  sequence of continuous surjections onto Hausdorff spaces with tree covers, each factoring
  through the next, which together separate points. A single map far enough along the sequence
  has all its fibres inside members of a given open cover, and a tree cover of its target pulls
  back.
* `connectedSpace_of_hasTreeRefinements`: a nonempty space with tree refinements is connected.
* `hasTreeCovers_of_isClosed`: a closed connected subset of a space with tree covers has tree
  covers.
* `image_iInter_range_iterate`, `isClosed_iInter_range_iterate`,
  `isConnected_iInter_range_iterate`: for a self-map `f` of a compact Hausdorff space, the
  intersection of the ranges of the iterates of `f` is closed, is mapped onto itself by `f`, and
  is connected when the space is.
* `isTreeLikeContinuum_of_hasTreeCovers`: a nontrivial compact metrizable Hausdorff space with
  tree covers is a tree-like continuum in the sense of the catalogue.
* `not_all_three_of_ppf`: a self-map without periodic points of a tree-like continuum, restricted
  to the intersection of the ranges of its iterates, becomes a surjection without periodic points
  of a tree-like continuum, so it settles negatively the three catalogue forms of the
  periodic-point question for tree-like continua.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Connectedness -/

section Connected

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty space with tree covers is connected. -/
theorem connectedSpace_of_hasTreeCovers [Nonempty X] (h : HasTreeCovers X) : ConnectedSpace X := by
  refine connectedSpace_iff_clopen.mpr ⟨‹_›, fun s hs ↦ ?_⟩
  have hWo : ∀ i, IsOpen (![s, sᶜ] i) := by
    intro i
    fin_cases i
    · exact hs.isOpen
    · exact hs.isClosed.isOpen_compl
  have hWc : ⋃ i, ![s, sᶜ] i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ s
    · exact ⟨0, hx⟩
    · exact ⟨1, hx⟩
  obtain ⟨ι, _, G, U, hT, hR⟩ := h 2 ![s, sᶜ] hWo hWc
  have hside : ∀ j, U j ⊆ s ∨ U j ⊆ sᶜ := by
    intro j
    obtain ⟨i, hi⟩ := hR j
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
  have hadj : ∀ a b, G.Adj a b → U a ⊆ s → U b ⊆ s := by
    intro a b hab ha
    obtain ⟨x, hxa, hxb⟩ := (hT.adj_iff a b hab.ne).mp hab
    rcases hside b with hb | hb
    · exact hb
    · exact absurd (ha hxa) (hb hxb)
  have hreach : ∀ a b (_ : G.Walk a b), U a ⊆ s → U b ⊆ s := by
    intro a b w
    induction w with
    | nil => exact id
    | cons h _ ih => exact fun ha ↦ ih (hadj _ _ h ha)
  have : Nonempty ι := hT.isTree.connected.nonempty
  obtain ⟨j₀⟩ := this
  rcases hside j₀ with h₀ | h₀
  · right
    refine eq_univ_of_univ_subset ?_
    rw [← hT.iUnion_eq]
    refine iUnion_subset fun j ↦ ?_
    obtain ⟨w⟩ := hT.isTree.connected.preconnected j₀ j
    exact hreach _ _ w h₀
  · left
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx' : x ∈ ⋃ j, U j := by rw [hT.iUnion_eq]; trivial
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    rcases hside j with hjs | hjs
    · obtain ⟨w⟩ := hT.isTree.connected.preconnected j j₀
      obtain ⟨y, hy⟩ := hT.nonempty j₀
      exact h₀ hy (hreach _ _ w hjs hy)
    · exact hjs hj hx

/-- A nonempty space with tree refinements is connected. -/
theorem connectedSpace_of_hasTreeRefinements [Nonempty X] (h : HasTreeRefinements X) :
    ConnectedSpace X :=
  connectedSpace_of_hasTreeCovers (hasTreeCovers_of_hasTreeRefinements h)

end Connected

/-- A nontrivial compact metrizable Hausdorff space with tree covers is a tree-like continuum in
the sense of the catalogue. -/
theorem isTreeLikeContinuum_of_hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [MetrizableSpace X] [Nontrivial X] (h : HasTreeCovers X) :
    TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X :=
  have hr := hasTreeRefinements_of_treeCovers h
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_of_hasTreeRefinements hr, inferInstance⟩,
    inferInstance⟩, hr⟩

/-! ### The eventual image of a self-map -/

section Iterate

variable {X : Type*}

/-- The range of `f^[k + 1]` lies in the range of `f^[k]`. -/
theorem range_iterate_succ_subset (f : X → X) (k : ℕ) :
    Set.range (f^[k + 1]) ⊆ Set.range (f^[k]) := by
  rw [Function.iterate_succ]
  exact range_comp_subset_range _ _

/-- The ranges of the iterates of a self-map decrease. -/
theorem antitone_range_iterate (f : X → X) : Antitone fun k ↦ Set.range (f^[k]) :=
  antitone_nat_of_succ_le (range_iterate_succ_subset f)

/-- `f` maps the range of `f^[k]` onto the range of `f^[k + 1]`. -/
theorem image_range_iterate (f : X → X) (k : ℕ) :
    f '' Set.range (f^[k]) = Set.range (f^[k + 1]) := by
  rw [Function.iterate_succ', range_comp]

variable [TopologicalSpace X]

/-- In a compact Hausdorff space, the intersection of the ranges of the iterates of a continuous
self-map is closed. -/
theorem isClosed_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    IsClosed (⋂ k, Set.range (f^[k])) :=
  isClosed_iInter fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed

/-- In a compact Hausdorff space, a continuous self-map maps the intersection of the ranges of
its iterates onto itself. -/
theorem image_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    f '' (⋂ k, Set.range (f^[k])) = ⋂ k, Set.range (f^[k]) := by
  apply Subset.antisymm
  · refine (image_iInter_subset _ _).trans fun y hy ↦ mem_iInter.mpr fun k ↦ ?_
    have hk := mem_iInter.mp hy k
    rw [image_range_iterate] at hk
    exact range_iterate_succ_subset f k hk
  · intro y hy
    have hcl : ∀ k, IsClosed (f ⁻¹' {y} ∩ Set.range (f^[k])) := fun k ↦
      (isClosed_singleton.preimage f.continuous).inter
        (isCompact_range (f.continuous.iterate k)).isClosed
    have hne : ∀ k, (f ⁻¹' {y} ∩ Set.range (f^[k])).Nonempty := by
      intro k
      obtain ⟨x, hx, hfx⟩ : y ∈ f '' Set.range (f^[k]) := by
        rw [image_range_iterate]
        exact mem_iInter.mp hy (k + 1)
      exact ⟨x, hfx, hx⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun k ↦ f ⁻¹' {y} ∩ Set.range (f^[k]))
      (fun k ↦ inter_subset_inter_right _ (range_iterate_succ_subset f k))
      hne (hcl 0).isCompact hcl
    exact ⟨x, mem_iInter.mpr fun k ↦ (mem_iInter.mp hx k).2, (mem_iInter.mp hx 0).1⟩

/-- In a compact connected Hausdorff space, the intersection of the ranges of the iterates of a
continuous self-map is connected. -/
theorem isConnected_iInter_range_iterate [CompactSpace X] [T2Space X] [ConnectedSpace X]
    (f : C(X, X)) : IsConnected (⋂ k, Set.range (f^[k])) :=
  CompactLimits.isConnected_iInter _ (antitone_range_iterate f)
    (fun k ↦ isCompact_range (f.continuous.iterate k))
    (fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed)
    (fun k ↦ isConnected_range (f.continuous.iterate k))

end Iterate

/-! ### Separating sequences of maps -/

/-- A compact metrizable space has tree covers if it carries a sequence of continuous surjections
`σ k` onto Hausdorff spaces with tree covers such that `σ (k + 1)` determines `σ k` and the maps
together separate points: some `σ k` has every fibre inside a member of a given finite open
cover, and a tree cover of its target refining the images of that cover pulls back. -/
theorem hasTreeCovers_of_separating {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {T : ℕ → Type*} [∀ k, TopologicalSpace (T k)] [∀ k, T2Space (T k)]
    (σ : ∀ k, C(X, T k)) (hsurj : ∀ k, Function.Surjective (σ k))
    (hmono : ∀ k x x', σ (k + 1) x = σ (k + 1) x' → σ k x = σ k x')
    (hsep : ∀ x x', x ≠ x' → ∃ k, σ k x ≠ σ k x')
    (htree : ∀ k, HasTreeCovers (T k)) : HasTreeCovers X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  intro n W hWo hWc
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hWo (by rw [hWc])
  let F : ℕ → Set (X × X) := fun k ↦ {p | σ k p.1 = σ k p.2}
  have hFmono : Antitone F := antitone_nat_of_succ_le fun k p hp ↦ hmono k p.1 p.2 hp
  have hFcl : ∀ k, IsClosed (F k) := fun k ↦
    isClosed_eq ((σ k).continuous.comp continuous_fst) ((σ k).continuous.comp continuous_snd)
  have hO : IsOpen {p : X × X | dist p.1 p.2 < δ} :=
    isOpen_lt (continuous_fst.dist continuous_snd) continuous_const
  have hsub : (⋂ k, F k) ⊆ {p : X × X | dist p.1 p.2 < δ} := by
    intro p hp
    by_cases he : p.1 = p.2
    · simp [he, hδ]
    · obtain ⟨k, hk⟩ := hsep _ _ he
      exact absurd (mem_iInter.mp hp k) hk
  obtain ⟨k, hk⟩ := exists_subset_nhds_of_isCompact' hFmono.directed_ge
    (fun k ↦ (hFcl k).isCompact) hFcl (hO.mem_nhdsSet.mpr hsub)
  have hfib : ∀ x, ∃ i, ∀ x', σ k x' = σ k x → x' ∈ W i := by
    intro x
    obtain ⟨i, hi⟩ := hball x (mem_univ x)
    exact ⟨i, fun x' hx' ↦ hi (hk (show (x', x) ∈ F k from hx'))⟩
  let V : Fin n → Set (T k) := fun i ↦ (σ k '' (W i)ᶜ)ᶜ
  have hVo : ∀ i, IsOpen (V i) := fun i ↦
    ((σ k).continuous.isClosedMap _ (hWo i).isClosed_compl).isOpen_compl
  have hVc : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨x, rfl⟩ := hsurj k t
    obtain ⟨i, hi⟩ := hfib x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rintro ⟨x', hx', he⟩
    exact hx' (hi x' he)
  obtain ⟨ι, hι, G, U, hT, hR⟩ := htree k n V hVo hVc
  refine ⟨ι, hι, G, fun j ↦ σ k ⁻¹' U j, hT.preimage (σ k).continuous (hsurj k), fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  refine ⟨i, fun x hx ↦ ?_⟩
  by_contra hxW
  exact hi hx ⟨x, hxW, rfl⟩

/-! ### Closed connected subsets -/

/-- A closed connected subset of a space with tree covers has tree covers: extend an open cover of
the subset by the complement, refine it by a tree cover, and keep the traces of the members that
meet the subset. The new nerve is a subgraph of the old tree, and it is connected because the
subset is. -/
theorem hasTreeCovers_of_isClosed {X : Type*} [TopologicalSpace X] (h : HasTreeCovers X)
    {C : Set X} (hC : IsClosed C) (hconn : IsConnected C) : HasTreeCovers C := by
  classical
  intro n W hWo hWc
  choose O hOo hOW using fun i ↦ isOpen_induced_iff.mp (hWo i)
  let W' : Fin (n + 1) → Set X := Fin.cons Cᶜ O
  have hW'o : ∀ i, IsOpen (W' i) := by
    intro i
    induction i using Fin.cases with
    | zero => simpa [W'] using hC.isOpen_compl
    | succ i => simpa [W'] using hOo i
  have hW'c : ⋃ i, W' i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ C
    · have hxW : (⟨x, hx⟩ : C) ∈ ⋃ i, W i := hWc ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxW
      rw [← hOW i] at hi
      exact mem_iUnion.mpr ⟨i.succ, by simpa [W'] using hi⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [W'] using hx⟩
  obtain ⟨ι, hι, G, U, hT, hR⟩ := h (n + 1) W' hW'o hW'c
  let κ : Type := {j : ι // (U j ∩ C).Nonempty}
  let U' : κ → Set C := fun j ↦ Subtype.val ⁻¹' U j.val
  have hU'o : ∀ j, IsOpen (U' j) := fun j ↦ (hT.isOpen j.val).preimage continuous_subtypeVal
  have hU'ne : ∀ j, (U' j).Nonempty := fun j ↦
    let ⟨x, hxU, hxC⟩ := j.property
    ⟨⟨x, hxC⟩, hxU⟩
  have hcov : ∀ x : C, ∃ j : κ, x ∈ U' j := fun x ↦
    have hx : x.val ∈ ⋃ i, U i := hT.iUnion_eq ▸ mem_univ _
    let ⟨j, hj⟩ := mem_iUnion.mp hx
    ⟨⟨j, x.val, hj, x.property⟩, hj⟩
  have hsub : nerveGraph U' ≤ G.comap (Function.Embedding.subtype _) := by
    rintro a b ⟨hab, x, hxa, hxb⟩
    exact (hT.adj_iff a.val b.val fun he ↦ hab (Subtype.ext he)).mpr ⟨x.val, hxa, hxb⟩
  have hconnG : (nerveGraph U').Connected := by
    have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hconn
    obtain ⟨x₀, hx₀⟩ := hconn.nonempty
    obtain ⟨j₀, -⟩ := hcov ⟨x₀, hx₀⟩
    have : Nonempty κ := ⟨j₀⟩
    let A : Set C := ⋃ j ∈ {j | (nerveGraph U').Reachable j₀ j}, U' j
    have hstep : ∀ a b (y : C), (nerveGraph U').Reachable j₀ a → y ∈ U' a → y ∈ U' b →
        (nerveGraph U').Reachable j₀ b := by
      intro a b y ha hya hyb
      by_cases hab : a = b
      · exact hab ▸ ha
      · exact ha.trans (SimpleGraph.Adj.reachable ⟨hab, y, hya, hyb⟩)
    have hAo : IsOpen A := isOpen_biUnion fun j _ ↦ hU'o j
    have hAc : IsOpen Aᶜ := by
      refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
      obtain ⟨b, hb⟩ := hcov y
      refine ⟨U' b, fun z hz hzA ↦ ?_, hU'o b, hb⟩
      obtain ⟨a, ha, hza⟩ := mem_iUnion₂.mp hzA
      exact hy (mem_iUnion₂.mpr ⟨b, hstep a b z ha hza hz, hb⟩)
    have hA : A = univ := by
      rcases isClopen_iff.mp ⟨isOpen_compl_iff.mp hAc, hAo⟩ with hA | hA
      · obtain ⟨x, hx⟩ := hU'ne j₀
        have hxA : x ∈ A := mem_iUnion₂.mpr ⟨j₀, SimpleGraph.Reachable.refl _, hx⟩
        rw [hA] at hxA
        exact hxA.elim
      · exact hA
    have hall : ∀ b, (nerveGraph U').Reachable j₀ b := fun b ↦ by
      obtain ⟨y, hy⟩ := hU'ne b
      have hyA : y ∈ A := hA ▸ mem_univ y
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp hyA
      exact hstep a b y ha hya hy
    exact SimpleGraph.Connected.mk fun a b ↦ (hall a).symm.trans (hall b)
  refine ⟨κ, inferInstance, nerveGraph U', U',
    ⟨⟨hconnG, (hT.isTree.isAcyclic.of_comap _).anti hsub⟩, hU'o, hU'ne, ?_,
      fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, ?_⟩, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hcov x)
  · intro a b c hab hbc hac
    have h3 := hT.inter_inter_eq_empty a.val b.val c.val (fun he ↦ hab (Subtype.ext he))
      (fun he ↦ hbc (Subtype.ext he)) (fun he ↦ hac (Subtype.ext he))
    simp only [U', ← preimage_inter, h3, preimage_empty]
  · intro j
    obtain ⟨i, hi⟩ := hR j.val
    induction i using Fin.cases with
    | zero =>
      obtain ⟨x, hxU, hxC⟩ := j.property
      exact absurd hxC (by simpa [W'] using hi hxU)
    | succ i =>
      refine ⟨i, ?_⟩
      rw [← hOW i]
      exact preimage_mono (by simpa [W'] using hi)

/-! ### Periodic-point-free self-maps -/

open TopologyByExample.OpenProblems in
/-- A continuous self-map without periodic points of a tree-like continuum gives negative answers
to the three catalogue forms of the periodic-point question for tree-like continua. The
intersection `C` of the ranges of the iterates of `f` is a closed connected subset onto which `f`
maps, so `C` is a tree-like continuum (it has two points because `f` has no fixed point) and `f`
restricts to a surjection of `C` without periodic points. -/
theorem not_all_three_of_ppf {X : Type} [TopologicalSpace X]
    (hX : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X) (f : C(X, X))
    (hf : ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  obtain ⟨⟨⟨_, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  have htc : HasTreeCovers X := hasTreeCovers_of_hasTreeRefinements htr
  have hCcl := isClosed_iInter_range_iterate f
  have hCconn := isConnected_iInter_range_iterate f
  have himg := image_iInter_range_iterate f
  set C := ⋂ k, Set.range ((⇑f)^[k])
  have : CompactSpace C := isCompact_iff_compactSpace.mp hCcl.isCompact
  have hmaps : MapsTo f C C := fun x hx ↦ himg ▸ mem_image_of_mem f hx
  let g : C(C, C) := ⟨fun x ↦ ⟨f x, hmaps x.property⟩,
    (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have hg_iter : ∀ n (x : C), ((⇑g)^[n] x).val = (⇑f)^[n] x.val := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
      rfl
  have hgs : Function.Surjective g := by
    rintro ⟨y, hy⟩
    rw [← himg] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨⟨x, hx⟩, rfl⟩
  have : Nontrivial C := by
    obtain ⟨x, hx⟩ := hCconn.nonempty
    refine ⟨⟨⟨x, hx⟩, g ⟨x, hx⟩, fun h ↦ hf 1 one_pos x ?_⟩⟩
    exact (congrArg Subtype.val h).symm
  exact PeriodicPoint.not_all_three_of_surjective_ppf ⟨C, inferInstance, g,
    isTreeLikeContinuum_of_hasTreeCovers (hasTreeCovers_of_isClosed htc hCcl hCconn),
    g.continuous, hgs, fun n hn x hx ↦ hf n hn x.val (by rw [← hg_iter, hx])⟩

end TopologyByExample.TreeLike.PeriodicPointFree
