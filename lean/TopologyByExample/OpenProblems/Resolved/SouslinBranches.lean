/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Axioms.BinarySouslinTree

/-!
# The branch space of a Souslin tree

The points are the maximal branches of a normal binary Souslin tree, and a base is given by the
sets of all branches through a given node. Two such sets are disjoint or comparable. The union of
any family of basic sets is the union of the basic sets of its minimal nodes, and there are
countably many of these. So the space is regular and hereditarily Lindelöf, and therefore perfectly
normal. Branches are countable, and a countable set of branches misses all nodes of some height, so
the space is not separable. Being Lindelöf, it is not metrizable.

So the statement of TBE-OP-1395 holds if there is a Souslin tree. This is well known; the question
of P. J. Nyikos is whether there is an example in ZFC, which is not addressed here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Order Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SouslinBranches

open SuslinLine PearlTopologyProceedings2

variable (T : BinarySouslinTree)

private theorem antisymm {s t : T.Node} (h : T.Prefix s t) (h' : T.height t ≤ T.height s) :
    s = t := by
  have he := h.1.antisymm h'
  refine Subtype.ext (funext fun a => ?_)
  rcases lt_or_ge a (T.height s) with ha | ha
  · exact h.2 a ha
  · exact (T.zero s a ha).trans (T.zero t a (he ▸ ha)).symm

private theorem comparable {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u) :
    T.Prefix s t ∨ T.Prefix t s := by
  rcases le_total (T.height s) (T.height t) with h | h
  · exact Or.inl ⟨h, fun a ha => (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩
  · exact Or.inr ⟨h, fun a ha => (ht.2 a ha).trans (hs.2 a (ha.trans_le h)).symm⟩

/-- The maximal branches. -/
private def Branch : Type := {c : Set T.Node // IsMaxChain T.Prefix c}

variable {T}

private theorem mem_of_comparable (c : Branch T) {t : T.Node}
    (h : ∀ s ∈ c.val, T.Prefix s t ∨ T.Prefix t s) : t ∈ c.val := by
  have h1 : IsChain T.Prefix (insert t c.val) :=
    c.property.isChain.insert fun s hs _ => (h s hs).symm
  rw [c.property.2 h1 (subset_insert _ _)]
  exact mem_insert _ _

private theorem total (c : Branch T) {s t : T.Node} (hs : s ∈ c.val) (ht : t ∈ c.val) :
    T.Prefix s t ∨ T.Prefix t s := by
  by_cases h : s = t
  · exact Or.inl (h ▸ T.prefix_refl s)
  · exact c.property.isChain hs ht h

private theorem mem_of_prefix (c : Branch T) {s t : T.Node} (ht : t ∈ c.val)
    (h : T.Prefix s t) : s ∈ c.val := by
  refine mem_of_comparable c fun u hu => ?_
  rcases total c hu ht with h1 | h1
  · exact comparable T h1 h
  · exact Or.inr (T.prefix_trans h h1)

private theorem exists_branch (t : T.Node) : ∃ c : Branch T, t ∈ c.val := by
  obtain ⟨c, hc, htc⟩ := (IsChain.singleton (r := T.Prefix) (a := t)).exists_maxChain
  exact ⟨⟨c, hc⟩, htc rfl⟩

private theorem Branch.nonempty (c : Branch T) : c.val.Nonempty := by
  by_contra! h
  obtain ⟨t⟩ : Nonempty T.Node := inferInstance
  have : t ∈ c.val := mem_of_comparable c fun s hs => by simp [h] at hs
  rwa [h] at this

/-- A node of the branch incomparable with a node outside. -/
private theorem exists_incomparable (c : Branch T) {t : T.Node} (h : t ∉ c.val) :
    ∃ s ∈ c.val, ¬ (T.Prefix s t ∨ T.Prefix t s) := by
  by_contra! h1
  exact h (mem_of_comparable c h1)

private theorem countable_branch (c : Branch T) : c.val.Countable := by
  classical
  have h (t : T.Node) : ∃ s, T.Prefix t s ∧ T.height s = succ (T.height t) ∧ s ∉ c.val := by
    by_contra! h1
    have hl := h1 _ (T.prefix_left t) (T.height_left t)
    have hr := h1 _ (T.prefix_right t) (T.height_right t)
    have h2 : T.left t = T.right t := by
      rcases total c hl hr with h | h
      · exact antisymm T h (by rw [T.height_left, T.height_right])
      · exact (antisymm T h (by rw [T.height_left, T.height_right])).symm
    have h3 := T.left_value t
    rw [h2, T.right_value] at h3
    norm_num at h3
  choose f hf hh hc using h
  have key {s t : T.Node} (ht : t ∈ c.val) (hst : T.height s < T.height t) :
      ¬ T.Prefix (f s) (f t) := by
    intro h
    have h1 : T.height (f s) ≤ T.height t := by
      rw [hh]
      exact succ_le_of_lt hst
    refine hc s (mem_of_prefix c ht ⟨h1, fun a ha => ?_⟩)
    exact (h.2 a ha).trans ((hf t).2 a (ha.trans_le h1)).symm
  have hinj : InjOn f c.val := by
    intro s hs t ht h
    have h1 : T.height s = T.height t := by
      have := congrArg T.height h
      rw [hh, hh] at this
      exact succ_injective this
    rcases total c hs ht with h2 | h2
    · exact antisymm T h2 h1.ge
    · exact (antisymm T h2 h1.le).symm
  refine countable_of_injective_of_countable_image hinj (T.antichains _ ?_)
  rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne h
  rcases lt_trichotomy (T.height s) (T.height t) with h1 | h1 | h1
  · exact key ht h1 h
  · refine hne (antisymm T h ?_)
    rw [hh, hh, h1]
  · have := h.1
    rw [hh, hh, succ_le_succ_iff] at this
    exact this.not_gt h1

/-- The branches through a node. -/
private def cone (t : T.Node) : Set (Branch T) := {c | t ∈ c.val}

private instance : TopologicalSpace (Branch T) := generateFrom (range cone)

private theorem cone_disjoint_or (s t : T.Node) :
    Disjoint (cone s) (cone t) ∨ cone s ⊆ cone t ∨ cone t ⊆ cone s := by
  by_cases h : ∃ c : Branch T, s ∈ c.val ∧ t ∈ c.val
  · obtain ⟨c, hs, ht⟩ := h
    rcases total c hs ht with h1 | h1
    · exact Or.inr (Or.inr fun d hd => mem_of_prefix d hd h1)
    · exact Or.inr (Or.inl fun d hd => mem_of_prefix d hd h1)
  · exact Or.inl (disjoint_left.mpr fun c hs ht => h ⟨c, hs, ht⟩)

private theorem isBasis : IsTopologicalBasis (range (cone (T := T))) where
  exists_subset_inter := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ c ⟨hs, ht⟩
    rcases cone_disjoint_or s t with h | h | h
    · exact absurd ht (disjoint_left.mp h hs)
    · exact ⟨_, ⟨s, rfl⟩, hs, subset_inter subset_rfl h⟩
    · exact ⟨_, ⟨t, rfl⟩, ht, subset_inter h subset_rfl⟩
  sUnion_eq := by
    refine eq_univ_of_forall fun c => ?_
    obtain ⟨t, ht⟩ := c.nonempty
    exact mem_sUnion.mpr ⟨_, ⟨t, rfl⟩, ht⟩
  eq_generateFrom := rfl

private theorem isClopen_cone (t : T.Node) : IsClopen (cone t) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun c hc => ?_),
    isBasis.isOpen (mem_range_self t)⟩
  obtain ⟨s, hs, h⟩ := exists_incomparable c hc
  refine mem_of_superset ((isBasis.isOpen (mem_range_self s)).mem_nhds hs) fun d hd hdt => ?_
  exact h (total d hd hdt)

private theorem exists_cone {U : Set (Branch T)} (hU : IsOpen U) {c : Branch T} (hc : c ∈ U) :
    ∃ t, c ∈ cone t ∧ cone t ⊆ U := by
  obtain ⟨_, ⟨t, rfl⟩, h, h'⟩ := isBasis.exists_subset_of_mem_open hc hU
  exact ⟨t, h, h'⟩

private instance : T1Space (Branch T) := by
  refine t1Space_iff_exists_open.mpr fun c d hcd => ?_
  have h : ∃ t ∈ c.val, t ∉ d.val := by
    by_contra! h
    exact hcd (Subtype.ext (c.property.2 d.property.isChain h))
  obtain ⟨t, htc, htd⟩ := h
  exact ⟨cone t, (isClopen_cone t).isOpen, htc, htd⟩

private instance : RegularSpace (Branch T) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun c U hU => ?_
  obtain ⟨V, hVU, hV, hc⟩ := mem_nhds_iff.mp hU
  obtain ⟨t, hct, htV⟩ := exists_cone hV hc
  exact ⟨cone t, (isClopen_cone t).isOpen.mem_nhds hct, (isClopen_cone t).isClosed,
    htV.trans hVU⟩

/-- A union of basic sets is a countable subunion. -/
private theorem exists_countable (S : Set T.Node) :
    ∃ M ⊆ S, M.Countable ∧ ⋃ t ∈ S, cone t ⊆ ⋃ t ∈ M, cone t := by
  let M : Set T.Node := {t ∈ S | ∀ s ∈ S, T.Prefix s t → s = t}
  refine ⟨M, fun t ht => ht.1, T.antichains M fun s hs t ht hst h => hst (ht.2 s hs.1 h),
    iUnion₂_subset fun t ht c hc => ?_⟩
  obtain ⟨s, ⟨hsS, hsc⟩, hmin⟩ := (InvImage.wf T.height wellFounded_lt).has_min
    {s | s ∈ S ∧ s ∈ c.val} ⟨t, ht, hc⟩
  refine mem_biUnion (show s ∈ M from ⟨hsS, fun u hu hus => ?_⟩) hsc
  exact antisymm T hus (not_lt.mp (hmin u ⟨hu, mem_of_prefix c hsc hus⟩))

private instance : LindelofSpace (Branch T) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcover => ?_⟩
  let S : Set T.Node := {t | ∃ i, cone t ⊆ U i}
  obtain ⟨M, hMS, hM, hSM⟩ := exists_countable S
  choose i hi using fun t : M => hMS t.property
  have := hM.to_subtype
  refine ⟨range i, countable_range i, fun c _ => ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcover (mem_univ c))
  obtain ⟨t, hct, htU⟩ := exists_cone (hU j) hj
  obtain ⟨s, hs, hcs⟩ := mem_iUnion₂.mp (hSM (mem_biUnion (show t ∈ S from ⟨j, htU⟩) hct))
  exact mem_biUnion (mem_range_self ⟨s, hs⟩) (hi ⟨s, hs⟩ hcs)

private instance : PerfectlyNormalSpace (Branch T) where
  closed_gdelta F hF := by
    obtain ⟨M, hMS, hM, hSM⟩ := exists_countable {t : T.Node | cone t ⊆ Fᶜ}
    have h : F = ⋂ t ∈ M, (cone t)ᶜ := by
      refine subset_antisymm (subset_iInter₂ fun t ht c hc h => hMS ht h hc) fun c hc => ?_
      by_contra h
      obtain ⟨t, hct, htF⟩ := exists_cone hF.isOpen_compl h
      obtain ⟨s, hs, hcs⟩ := mem_iUnion₂.mp (hSM (mem_biUnion htF hct))
      exact mem_iInter₂.mp hc s hs hcs
    rw [h]
    exact IsGδ.biInter hM fun t _ => (isClopen_cone t).compl.isOpen.isGδ

private theorem not_separableSpace : ¬ SeparableSpace (Branch T) := by
  rintro ⟨D, hD, hd⟩
  have h1 : (⋃ c ∈ D, c.val).Countable := hD.biUnion fun c _ => countable_branch c
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (h1.image T.height)
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨t⟩ : Nonempty T.Node := inferInstance
  obtain ⟨s, hs, -⟩ := T.normal t _ (le_max_left (T.height t) b)
  obtain ⟨c, hcD, hc⟩ := hd.exists_mem_open (isClopen_cone s).isOpen (exists_branch s)
  have h2 := ha (mem_image_of_mem T.height (mem_biUnion hcD hc))
  rw [hs] at h2
  exact ((le_max_right _ _).trans h2).not_gt hb

/-- If there is a binary Souslin tree, then there is a perfectly normal non-Archimedean space that
is not metrizable. -/
theorem op1395 (h : ExistsBinarySouslinTree) :
    RudinD12PerfectlyNormalNonArchimedeanNonmetrizable := by
  obtain ⟨T⟩ := h
  refine ⟨Branch T, inferInstance, inferInstance, ⟨inferInstance, range cone, isBasis, ?_⟩,
    fun h => not_separableSpace (T := T) inferInstance⟩
  rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
  exact cone_disjoint_or s t

end TopologyByExample.OpenProblems.Resolved.SouslinBranches
