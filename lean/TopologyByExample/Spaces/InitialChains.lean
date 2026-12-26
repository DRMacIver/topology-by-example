/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle019
public import TopologyByExample.Theorems.SeparationMore

/-!
# A nonseparable compact space in which every closed set is a Gδ

Use the initial chains of a special Aronszajn tree. A subbasic open set requires
the chain to meet a specified level or to omit a specified node. An ultrafilter
of chains converges to the chain formed by the nodes it sees almost everywhere.

To see that every open set is Fσ, consider unions of basic open sets with at most
`n` requirements. If the union contains all sufficiently tall chains, only
countably many requirements matter below that height. Otherwise an ultrafilter
of arbitrarily tall chains outside the union gives a countable list of nodes.
Each basic set in the union must omit one of these nodes, so induction applies
after removing that requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InitialChains

open SpecialWalk SpecialWalk.WalkTree

/-- A possibly empty downward closed chain of the walk tree. -/
structure Space where
  /-- The nodes on the chain. -/
  nodes : Set WalkTree
  /-- Every predecessor of a node on the chain also belongs to the chain. -/
  lower : IsLowerSet nodes
  /-- The nodes are pairwise comparable. -/
  linear : ∀ x ∈ nodes, ∀ y ∈ nodes, x ≤ y ∨ y ≤ x

/-- The chains containing a given node. -/
def cone (t : WalkTree) : Set Space := {x | t ∈ x.nodes}

/-- The chains meeting a given level. -/
def tail (a : OmegaOne) : Set Space := {x | ∃ t ∈ x.nodes, ht t = a}

private theorem tail_of_node {x : Space} {t : WalkTree} (hx : t ∈ x.nodes)
    {a : OmegaOne} (ha : a ≤ ht t) : x ∈ tail a := by
  rcases ha.eq_or_lt with rfl | h
  · exact ⟨t, hx, rfl⟩
  obtain ⟨s, hs, he⟩ := isSpecialTree.exists_pred t a h
  exact ⟨s, x.lower hs.le hx, he⟩

private theorem tail_anti : Antitone tail := by
  rintro a b hab x ⟨t, ht, rfl⟩
  exact tail_of_node ht hab

private theorem tail_nonempty (a : OmegaOne) : (tail a).Nonempty := by
  obtain ⟨t, ht⟩ := nonempty_level a
  exact ⟨⟨Iic t, IsLowerSet.Iic t, fun _ hx _ hy ↦ isSpecialTree.le_total_of_le hx hy⟩,
    t, mem_Iic.mpr le_rfl, ht⟩

/-- A requirement specifies either a level to reach or a node to omit. -/
abbrev Test := OmegaOne ⊕ WalkTree

/-- The subbasic open set determined by one requirement. -/
def test : Test → Set Space
  | .inl a => tail a
  | .inr t => (cone t)ᶜ

/-- The basic open set determined by finitely many requirements. -/
def basic (F : Finset Test) : Set Space := {x | ∀ i ∈ F, x ∈ test i}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ F, x ∈ basic F ∧ basic F ⊆ U
  isOpen_univ _ _ := ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    classical
    obtain ⟨F, hF, hU⟩ := hu x hx.1
    obtain ⟨G, hG, hV⟩ := hv x hx.2
    refine ⟨F ∪ G, fun i hi ↦ (Finset.mem_union.mp hi).elim (hF i) (hG i), fun y hy ↦ ?_⟩
    exact ⟨hU fun i hi ↦ hy i (Finset.mem_union_left G hi),
      hV fun i hi ↦ hy i (Finset.mem_union_right F hi)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨F, hF, hU⟩ := hS U hu x hx
    exact ⟨F, hF, hU.trans (subset_sUnion_of_mem hu)⟩

private theorem test_open (i : Test) : IsOpen (test i) := by
  intro x hx
  refine ⟨{i}, ?_, fun _ hy ↦ hy i (Finset.mem_singleton_self _)⟩
  intro j hj
  exact (Finset.mem_singleton.mp hj).symm ▸ hx

/-- The set of chains containing a particular node is closed. -/
theorem isClosed_cone (t : WalkTree) : IsClosed (cone t) :=
  isOpen_compl_iff.mp (test_open (.inr t))

/-- Each level gives an open set of chains. -/
theorem isOpen_tail (a : OmegaOne) : IsOpen (tail a) := test_open (.inl a)

private def limit (u : Ultrafilter Space) : Space where
  nodes := {t | cone t ∈ u}
  lower := fun _ _ h hx ↦ mem_of_superset hx fun x hx ↦ x.lower h hx
  linear := by
    intro s hs t ht
    obtain ⟨x, hxs, hxt⟩ := Filter.nonempty_of_mem (inter_mem
      (show cone s ∈ (u : Filter Space) from hs) (show cone t ∈ (u : Filter Space) from ht))
    exact x.linear s hxs t hxt

private theorem basic_mem {u : Ultrafilter Space} {F : Finset Test}
    (h : ∀ i ∈ F, test i ∈ u) : basic F ∈ u := by
  change ∀ᶠ x in (u : Filter Space), ∀ i ∈ (F : Set Test), x ∈ test i
  exact (eventually_all_finite F.finite_toSet).mpr h

instance : CompactSpace Space := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.mpr fun u _ ↦ ⟨limit u, mem_univ _, ?_⟩⟩
  intro U hU
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨F, hF, hsub⟩ := ho _ hx
  refine mem_of_superset (basic_mem ?_) (hsub.trans hV)
  rintro (a | t) hi
  · obtain ⟨t, ht, he⟩ := hF _ hi
    exact mem_of_superset (show cone t ∈ (u : Filter Space) from ht) fun x h ↦ ⟨t, h, he⟩
  · exact Ultrafilter.compl_mem_iff_notMem.mpr (hF _ hi)

instance : Nonempty Space :=
  (tail_nonempty ⊥).to_subtype.map Subtype.val

instance : T1Space Space := by
  rw [t1Space_iff_exists_open]
  intro x y hne
  by_cases h : y.nodes ⊆ x.nodes
  · have hn : ¬ x.nodes ⊆ y.nodes := by
      intro h'
      have he := Subset.antisymm h' h
      exact hne (by cases x; cases y; congr)
    obtain ⟨t, hxt, hy⟩ := Set.not_subset.mp hn
    refine ⟨tail (ht t), isOpen_tail _, ⟨t, hxt, rfl⟩, ?_⟩
    rintro ⟨s, hs, he⟩
    rcases x.linear s (h hs) t hxt with hst | hts
    · exact he.not_lt (isSpecialTree.ht_lt (lt_of_le_of_ne hst (by
        rintro rfl
        exact hy hs)))
    exact hy (y.lower hts hs)
  obtain ⟨t, ht, hx⟩ := Set.not_subset.mp h
  exact ⟨_, (isClosed_cone t).isOpen_compl, hx, fun hn ↦ hn ht⟩

instance : FirstCountableTopology Space where
  nhds_generated_countable x := by
    classical
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      ((isSpecialTree.countable_of_isChain x.linear).image ht)
    obtain ⟨a, ha⟩ := exists_gt b
    let L : Set Test := Sum.inl '' Iic a ∪ Sum.inr '' {t : WalkTree | ht t ≤ a}
    have hc : L.Countable := ((OmegaOne.countable_Iic a).image _).union
      ((isSpecialTree.countable_ht_le a).image _)
    have hl (i : Test) (hi : x ∈ test i) : ∃ j : L, x ∈ test j ∧ test j ⊆ test i := by
      rcases i with d | t
      · obtain ⟨s, hs, he⟩ := hi
        have hd : d ≤ a := (hb ⟨s, hs, he⟩).trans ha.le
        exact ⟨⟨.inl d, Or.inl ⟨d, hd, rfl⟩⟩, ⟨s, hs, he⟩, Subset.rfl⟩
      rcases le_or_gt (ht t) a with h | h
      · exact ⟨⟨.inr t, Or.inr ⟨t, h, rfl⟩⟩, hi, Subset.rfl⟩
      obtain ⟨s, hs, he⟩ := isSpecialTree.exists_pred t a h
      exact ⟨⟨.inr s, Or.inr ⟨s, he.le, rfl⟩⟩, fun hx ↦ ha.not_ge (hb ⟨s, hx, he⟩),
        fun y hy hyt ↦ hy (y.lower hs.le hyt)⟩
    let _ : Countable L := hc.to_subtype
    have base : (𝓝 x).HasBasis (fun F : Finset L ↦ ∀ i ∈ F, x ∈ test i)
        (fun F ↦ ⋂ i ∈ F, test i) := by
      rw [hasBasis_iff]
      intro U
      constructor
      · intro hu
        obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
        obtain ⟨F, hF, hs⟩ := ho x hx
        choose g hg hsub using fun i : ↥F ↦ hl i.val (hF _ i.property)
        refine ⟨Finset.univ.image g, ?_, fun y hy ↦ hv (hs fun i hi ↦ ?_)⟩
        · rintro i hi
          obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
          exact hg j
        exact hsub ⟨i, hi⟩ (mem_iInter₂.mp hy _ (Finset.mem_image_of_mem _
          (Finset.mem_univ _)))
      rintro ⟨F, hf, hs⟩
      have ho : IsOpen (⋂ i ∈ F, test i.val) :=
        isOpen_biInter_finset fun i _ ↦ test_open i.val
      exact mem_of_superset (ho.mem_nhds (mem_iInter₂.mpr hf)) hs
    exact base.isCountablyGenerated

/-- Countably many chains miss some nonempty open set of chains. -/
theorem not_separable : ¬ SeparableSpace Space := by
  intro _
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Space
  have h : (⋃ x ∈ D, x.nodes).Countable :=
    hc.biUnion fun x _ ↦ isSpecialTree.countable_of_isChain x.linear
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (h.image ht)
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨x, hx, t, ht, he⟩ := hd.exists_mem_open (isOpen_tail b) (tail_nonempty b)
  exact hb.not_ge (ha ⟨t, mem_iUnion₂.mpr ⟨x, hx, ht⟩, he⟩)

private theorem compl_tail (a : OmegaOne) : IsGδ (tail a)ᶜ := by
  have e : tail a = ⋃ t ∈ ht ⁻¹' {a}, cone t := by
    ext x
    exact ⟨fun ⟨t, hx, he⟩ ↦ mem_iUnion₂.mpr ⟨t, he, hx⟩, fun h ↦ by
      obtain ⟨t, he, hx⟩ := mem_iUnion₂.mp h
      exact ⟨t, hx, he⟩⟩
  rw [e, compl_iUnion₂]
  exact IsGδ.biInter (isSpecialTree.countable_level a)
    fun t _ ↦ (isClosed_cone t).isOpen_compl.isGδ

private theorem cone_gdelta (t : WalkTree) : IsGδ (cone t) := by
  let others := (ht ⁻¹' {ht t}) \ {t}
  have e : cone t = tail (ht t) ∩ ⋂ s ∈ others, (cone s)ᶜ := by
    ext x
    constructor
    · intro hx
      refine ⟨⟨t, hx, rfl⟩, mem_iInter₂.mpr fun s hs hy ↦ ?_⟩
      have he : ht s = ht t := hs.1
      have hn : s ≠ t := hs.2
      rcases x.linear s hy t hx with h | h
      · exact (isSpecialTree.ht_lt (lt_of_le_of_ne h hn)).ne he
      exact (isSpecialTree.ht_lt (lt_of_le_of_ne h hn.symm)).ne he.symm
    rintro ⟨⟨s, hx, he⟩, h⟩
    by_cases hst : s = t
    · exact hst ▸ hx
    exact (mem_iInter₂.mp h s ⟨he, hst⟩ hx).elim
  rw [e]
  exact (isOpen_tail _).isGδ.inter (IsGδ.biInter
    ((isSpecialTree.countable_level _).mono (sdiff_subset (t := {t})))
    fun s _ ↦ (isClosed_cone s).isOpen_compl.isGδ)

private theorem compl_basic (F : Finset Test) : IsGδ (basic F)ᶜ := by
  have e : basic F = ⋂ i ∈ (F : Set Test), test i :=
    Set.ext fun _ ↦ mem_iInter₂.symm
  rw [e, compl_iInter₂]
  refine IsGδ.biUnion F.finite_toSet ?_
  rintro (a | t) _
  · exact compl_tail a
  · simpa only [test, compl_compl] using cone_gdelta t

private theorem of_tail_subset {U : Set Space} (ho : IsOpen U) {a : OmegaOne}
    (ha : tail a ⊆ U) : IsGδ Uᶜ := by
  classical
  let low : Set Test := Sum.inl '' Iic a ∪ Sum.inr '' {t : WalkTree | ht t ≤ a}
  have hl : low.Countable := ((OmegaOne.countable_Iic a).image _).union
    ((isSpecialTree.countable_ht_le a).image _)
  let L := {F : Finset Test | (F : Set Test) ⊆ low ∧ basic F ⊆ U}
  have hc : L.Countable := by
    refine ((countable_ofPred_finite_subset hl).preimage
      (f := fun F : Finset Test ↦ (F : Set Test)) Finset.coe_injective).mono ?_
    exact fun F hF ↦ ⟨F.finite_toSet, hF.1⟩
  have e : U = tail a ∪ ⋃ F ∈ L, basic F := by
    refine Subset.antisymm (fun x hx ↦ ?_)
      (union_subset ha (iUnion₂_subset fun _ h ↦ h.2))
    by_cases h : x ∈ tail a
    · exact Or.inl h
    obtain ⟨F, hF, hU⟩ := ho x hx
    refine Or.inr (mem_iUnion₂.mpr ⟨F.filter (· ∈ low), ⟨?_, ?_⟩, ?_⟩)
    · exact fun _ hi ↦ (Finset.mem_filter.mp hi).2
    · intro y hy
      by_cases h' : y ∈ tail a
      · exact ha h'
      apply hU
      rintro (b | t) hi
      · have hb : b ≤ a := le_of_not_ge fun hab ↦ h (tail_anti hab (hF _ hi))
        exact hy _ (Finset.mem_filter.mpr ⟨hi, Or.inl ⟨b, hb, rfl⟩⟩)
      · intro hyt
        have ht : ht t ≤ a := le_of_not_ge fun hat ↦ h' (tail_of_node hyt hat)
        exact hy _ (Finset.mem_filter.mpr ⟨hi, Or.inr ⟨t, ht, rfl⟩⟩) hyt
    · exact fun i hi ↦ hF i (Finset.mem_filter.mp hi).1
  rw [e, compl_union, compl_iUnion₂]
  exact (compl_tail a).inter (IsGδ.biInter hc fun F _ ↦ compl_basic F)

private theorem blocker {U : Set Space} (h : ¬ ∃ a, tail a ⊆ U) :
    ∃ C : Space, ∀ F : Finset Test, basic F ⊆ U → ∃ t ∈ C.nodes, Sum.inr t ∈ F := by
  have p (a) : ∃ x ∈ tail a, x ∉ U := Set.not_subset.mp (fun ha ↦ h ⟨a, ha⟩)
  choose f hf ho using p
  let v := Ultrafilter.of (atTop : Filter OmegaOne)
  let u := Ultrafilter.map f v
  refine ⟨limit u, fun F hF ↦ ?_⟩
  by_contra! hn
  have mem : basic F ∈ u := by
    apply basic_mem
    rintro (a | t) hi
    · exact Ultrafilter.mem_map.mpr (Ultrafilter.of_le _ (mem_of_superset (Ici_mem_atTop a)
        fun b hb ↦ tail_anti hb (hf b)))
    · exact Ultrafilter.compl_mem_iff_notMem.mpr fun ht ↦ hn t ht hi
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem
    (show f ⁻¹' basic F ∈ (v : Filter OmegaOne) from Ultrafilter.mem_map.mp mem)
  exact ho a (hF ha)

private def fragment (U : Set Space) (n : ℕ) : Set Space :=
  {x | ∃ F : Finset Test, F.card ≤ n ∧ x ∈ basic F ∧ basic F ⊆ U}

private theorem fragment_open (U : Set Space) (n : ℕ) : IsOpen (fragment U n) := by
  rintro x ⟨F, h, hx, hs⟩
  exact ⟨F, hx, fun _ hy ↦ ⟨F, h, hy, hs⟩⟩

private theorem fragment_compl (n : ℕ) (U : Set Space) : IsGδ (fragment U n)ᶜ := by
  classical
  induction n generalizing U with
  | zero =>
    rcases (fragment U 0).eq_empty_or_nonempty with h | ⟨x, F, h, _, hs⟩
    · rw [h, compl_empty]
      exact isOpen_univ.isGδ
    have he : F = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero h)
    refine of_tail_subset (fragment_open _ _) (a := ⊥) fun y _ ↦ ⟨F, h, ?_, hs⟩
    exact fun i hi ↦ (Finset.notMem_empty i (he ▸ hi)).elim
  | succ n ih =>
    by_cases h : ∃ a, tail a ⊆ fragment U (n + 1)
    · exact of_tail_subset (fragment_open _ _) h.choose_spec
    obtain ⟨C, hC⟩ := blocker h
    have e : fragment U (n + 1) = ⋃ t ∈ C.nodes, (cone t)ᶜ ∩ fragment (U ∪ cone t) n := by
      ext x
      constructor
      · rintro ⟨F, hk, hx, hs⟩
        obtain ⟨t, ht, hi⟩ := hC F fun _ hy ↦ ⟨F, hk, hy, hs⟩
        refine mem_iUnion₂.mpr ⟨t, ht, hx _ hi, F.erase (.inr t), ?_, ?_, ?_⟩
        · rw [Finset.card_erase_of_mem hi]
          omega
        · exact fun i h ↦ hx i (Finset.mem_of_mem_erase h)
        intro y hy
        by_cases ht : y ∈ cone t
        · exact Or.inr ht
        refine Or.inl (hs fun i h ↦ ?_)
        by_cases he : i = .inr t
        · exact he.symm ▸ show y ∈ test (.inr t) from ht
        exact hy i (Finset.mem_erase.mpr ⟨he, h⟩)
      intro hx
      obtain ⟨t, _, ht, F, hk, hx, hs⟩ := mem_iUnion₂.mp hx
      refine ⟨insert (.inr t) F, (Finset.card_insert_le _ _).trans (Nat.succ_le_succ hk), ?_, ?_⟩
      · intro i hi
        rcases Finset.mem_insert.mp hi with rfl | hi
        · exact ht
        exact hx i hi
      intro y hy
      exact (hs fun i hi ↦ hy i (Finset.mem_insert_of_mem hi)).resolve_right
        (hy _ (Finset.mem_insert_self _ _))
    rw [e, compl_iUnion₂]
    refine IsGδ.biInter (isSpecialTree.countable_of_isChain C.linear) fun t _ ↦ ?_
    rw [compl_inter, compl_compl]
    exact (cone_gdelta _).union (ih _)

instance : GDeltaSpace Space where
  out := by
    intro U h
    have e : Uᶜ = ⋃ n, fragment Uᶜ n := by
      refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun _ _ ⟨_, _, hx, hs⟩ ↦ hs hx)
      obtain ⟨F, hF, hs⟩ := h.isOpen_compl x hx
      exact mem_iUnion.mpr ⟨F.card, F, le_rfl, hF, hs⟩
    rw [← compl_compl U, e, compl_iUnion]
    exact IsGδ.iInter fun n ↦ fragment_compl n _

end TopologyByExample.InitialChains
