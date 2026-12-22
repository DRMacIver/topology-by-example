/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableLadderTree
public import TopologyByExample.Spaces.IntervalTree
public import TopologyByExample.Theorems.CopiesWithLimit
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaceCovers
import all TopologyByExample.Theorems.CoverGames

/-!
# Copies of a compactified tree converging along the ladder tree

The ladder tree with countable exceptional sets embeds in the one-point compactification of the
interval tree. Take countably many copies of this compact space and a limit point whose
neighbourhoods contain, for each point of the ladder tree, a fixed neighbourhood of it in all but
finitely many copies. The result is σ-compact, k-Rothberger, KC, semiregular, compactly
generated and strongly Choquet, but the second player has no winning strategy in the k-Menger
game.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

open LadderTree (I)

/-- A space is semiregular if it has a set of isolated points such that each neighbourhood of a
point contains an open neighbourhood whose removal leaves all points outside the first
neighbourhood in the closure of the isolated points. -/
theorem semiregularSpace_of_isolated {X : Type*} [TopologicalSpace X] (E : Set X)
    (hE : ∀ e ∈ E, IsOpen ({e} : Set X))
    (h : ∀ x U, IsOpen U → x ∈ U →
      ∃ M, IsOpen M ∧ x ∈ M ∧ M ⊆ U ∧ ∀ c ∉ U, c ∈ closure (E \ M)) : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x U hx hU ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  obtain ⟨M, hM, hxM, -, hc⟩ := h x U hU hx
  refine ⟨interior (closure M), interior_closure_idem, interior_maximal subset_closure hM hxM,
    fun y hy ↦ ?_⟩
  by_contra hyU
  obtain ⟨e, he, heE, heM⟩ := mem_closure_iff.mp (hc y hyU) _ isOpen_interior hy
  obtain ⟨_, rfl, h'⟩ := mem_closure_iff.mp (interior_subset he) _ (hE e heE) rfl
  exact heM h'

namespace IntervalTree

/-- The countable ordinals have a least element. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

theorem isOpen_stop {t : List I} {l : I} (h : (∃ b, b < l) → ∃ b < l, Ioo b l = ∅) :
    IsOpen ({stop t l} : Set IntervalTree) := by
  refine ⟨fun _ h ↦ (nomatch h), fun s m hs hm ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := stop.inj hs
  obtain ⟨b, hb, he⟩ := h hm
  refine ⟨b, hb, ?_⟩
  rintro x (⟨k, hk, rfl⟩ | ⟨a, ha, -⟩)
  · rcases hk.2.eq_or_lt with rfl | h
    · rfl
    · exact (he.subset ⟨hk.1, h⟩).elim
  · exact (he.subset ha).elim

/-- The limits below a point over the same sequence, and an infinite sequence itself. -/
def shadow : IntervalTree → Set IntervalTree
  | node t => range (stop t)
  | stop t l => stop t '' Iic l
  | branch c => {branch c}

private theorem exists_isolated_between (t : List I) {b c : I} (h : b < c) :
    ∃ m, b < m ∧ m ≤ c ∧ IsOpen ({stop t m} : Set IntervalTree) := by
  obtain ⟨m, hm, hmin⟩ := (wellFounded_lt (α := I)).has_min (Ioi b) ⟨c, h⟩
  exact ⟨m, hm, not_lt.mp (hmin c h), isOpen_stop fun _ ↦ ⟨b, hm,
    eq_empty_of_forall_notMem fun a ha ↦ hmin a ha.1 ha.2⟩⟩

/-- Every neighbourhood of a point meets its shadow in an isolated point. -/
theorem exists_isolated_shadow {x : IntervalTree} {W : Set IntervalTree} (hW : IsOpen W)
    (hx : x ∈ W) : ∃ e ∈ W, e ∈ shadow x ∧ IsOpen ({e} : Set IntervalTree) := by
  cases x with
  | node t =>
    obtain ⟨b, hb⟩ := hW.1 t hx
    obtain ⟨c, hc⟩ := exists_gt b
    obtain ⟨m, hm, -, ho⟩ := exists_isolated_between t hc
    exact ⟨_, hb (Or.inr (stop_mem_block.mpr hm)), mem_range_self m, ho⟩
  | stop t l =>
    by_cases hl : ∃ b, b < l
    · obtain ⟨b, hbl, hb⟩ := hW.2 t l hx hl
      obtain ⟨m, hm, hml, ho⟩ := exists_isolated_between t hbl
      exact ⟨_, hb (stop_mem_block.mpr ⟨hm, hml⟩), mem_image_of_mem _ hml, ho⟩
    · exact ⟨_, hx, mem_image_of_mem _ (mem_Iic.mpr le_rfl), isOpen_stop fun h ↦ (hl h).elim⟩
  | branch c => exact ⟨_, hx, rfl, isOpen_branch c⟩

theorem mem_cone_of_shadow {x e : IntervalTree} (he : e ∈ shadow x) {t : List I}
    (h : e ∈ cone t) : x ∈ cone t := by
  cases x with
  | node s =>
    obtain ⟨l, rfl⟩ := he
    exact h
  | stop s l =>
    obtain ⟨m, -, rfl⟩ := he
    exact h
  | branch c =>
    rw [show e = branch c from he] at h
    exact h

theorem mem_up_of_shadow {x e : IntervalTree} (he : e ∈ shadow x) {t : List I} {b : I}
    (h : e ∈ up t b) : x ∈ up t b := by
  rcases h with rfl | ⟨m, hm, rfl⟩ | ⟨a, ha, h⟩
  · cases x with
    | node s => obtain ⟨l, h⟩ := he; cases h
    | stop s l => obtain ⟨m, -, h⟩ := he; cases h
    | branch c => cases he
  · cases x with
    | node s =>
      obtain ⟨l, h⟩ := he
      rw [(stop.inj h).1]
      exact mem_insert _ _
    | stop s l =>
      obtain ⟨k, hk, h⟩ := he
      obtain ⟨rfl, rfl⟩ := stop.inj h
      exact Or.inr (stop_mem_block.mpr (mem_Ioi.mpr ((mem_Ioi.mp hm).trans_le (mem_Iic.mp hk))))
    | branch c => cases he
  · exact Or.inr (Or.inr ⟨a, ha, mem_cone_of_shadow he h⟩)

/-- Adding the shadows of its points keeps a set compact. -/
theorem isCompact_hull {C : Set IntervalTree} (hC : IsCompact C) :
    IsCompact (C ∪ ⋃ x ∈ C, shadow x) := by
  refine isCompact_of_tubes (isOpen_compl_iff.mp ⟨fun t ht ↦ ?_, fun t l hl hb ↦ ?_⟩) fun c ↦ ?_
  · obtain ⟨b, hb⟩ := hC.isClosed.isOpen_compl.1 t fun h ↦ ht (Or.inl h)
    refine ⟨b, fun x hx hxC ↦ ?_⟩
    rcases hxC with h | h
    · exact hb hx h
    · obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp h
      exact hb (mem_up_of_shadow h hx) hy
  · obtain ⟨b, hbl, hb⟩ := hC.isClosed.isOpen_compl.2 t l (fun h ↦ hl (Or.inl h)) hb
    refine ⟨b, hbl, fun x hx hxC ↦ ?_⟩
    rcases hxC with h | h
    · exact hb hx h
    obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp h
    rcases hx with ⟨m, hm, rfl⟩ | ⟨a, ha, hx⟩
    · cases y with
      | node s =>
        obtain ⟨k, hk⟩ := h
        obtain ⟨rfl, rfl⟩ := stop.inj hk
        exact hl (Or.inr (mem_biUnion hy (mem_range_self l)))
      | stop s k =>
        obtain ⟨i, hi, h⟩ := h
        obtain ⟨rfl, rfl⟩ := stop.inj h
        rcases le_or_gt k l with hkl | hkl
        · exact hb (stop_mem_block.mpr ⟨hm.1.trans_le (mem_Iic.mp hi), hkl⟩) hy
        · exact hl (Or.inr (mem_biUnion hy (mem_image_of_mem _ (mem_Iic.mpr hkl.le))))
      | branch c => cases h
    · exact hb (Or.inr ⟨a, ha, mem_cone_of_shadow h hx⟩) hy
  · obtain ⟨n, hn⟩ := exists_tube_inter_subset hC c
    refine ⟨n, fun x ⟨hx, hxn⟩ ↦ ?_⟩
    rcases hx with hx | hx
    · exact hn ⟨hx, hxn⟩
    · obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp hx
      rw [show y = branch c from hn ⟨hy, mem_cone_of_shadow h hxn⟩] at h
      exact h

/-- Isolated points converging to the added point of the compactification. -/
def far (k : ℕ) : IntervalTree := stop ((List.range k).map fun _ ↦ ⊥) ⊥

theorem isOpen_far (k : ℕ) : IsOpen ({far k} : Set IntervalTree) :=
  isOpen_stop fun ⟨_, hb⟩ ↦ (not_lt_bot hb).elim

theorem tendsto_far :
    Tendsto (fun k ↦ (far k : OnePoint IntervalTree)) atTop (𝓝 OnePoint.infty) :=
  tendsto_infty (c := fun _ ↦ ⊥) (fun _ ↦ stop_mem_cone.mpr List.prefix_rfl) fun _ ↦ nofun

private theorem far_notMem_block {t : List I} {P Q : Set I} (hP : ⊥ ∉ P) (hQ : ⊥ ∉ Q) (k : ℕ) :
    far k ∉ block t P Q := by
  rintro (⟨l, hl, h⟩ | ⟨a, ha, h⟩)
  · exact hQ ((stop.inj h).2 ▸ hl)
  · have hlt : t.length < k := by
      simpa using (stop_mem_cone.mp h).length_le
    have h1 := (mem_cone_append.mp h).2
    simp only [far, entry, List.getElem?_map, List.getElem?_range hlt, Option.map_some] at h1
    exact hP (Option.some.inj h1 ▸ ha)

theorem far_notMem_up (t : List I) (b : I) (k : ℕ) : far k ∉ up t b := by
  rintro (h | h)
  · cases h
  · exact far_notMem_block (fun h ↦ not_lt_bot (mem_Ioi.mp h))
      (fun h ↦ not_lt_bot (mem_Ioi.mp h)) k h

/-- Each point has clopen neighbourhoods containing almost none of the chosen isolated points. -/
theorem exists_clopen {x : IntervalTree} {U : Set IntervalTree} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ K, IsClopen K ∧ x ∈ K ∧ K ⊆ U ∧ ∀ᶠ k in atTop, far k ∉ K := by
  by_cases ho : IsOpen ({x} : Set IntervalTree)
  · refine ⟨{x}, ⟨isClosed_singleton, ho⟩, rfl, singleton_subset_iff.mpr hx, ?_⟩
    filter_upwards [tendsto_far.eventually (isOpen_compl_singleton.mem_nhds
      (OnePoint.infty_ne_coe x))] with k hk h
    exact hk (congrArg _ h)
  cases x with
  | node t =>
    obtain ⟨b, hb⟩ := hU.1 t hx
    exact ⟨_, isClopen_up t b, mem_insert _ _, hb, .of_forall (far_notMem_up t b)⟩
  | stop t l =>
    obtain ⟨b, hbl, hb⟩ := hU.2 t l hx (by
      by_contra h
      exact ho (isOpen_stop fun h' ↦ (h h').elim))
    exact ⟨_, isClopen_mid, stop_mem_mid hbl, hb, .of_forall
      (far_notMem_block (fun h ↦ not_lt_bot h.1) fun h ↦ not_lt_bot h.1)⟩
  | branch c => exact (ho (isOpen_branch c)).elim

end IntervalTree

namespace LadderTreeCopies

open CoverGames IntervalTree CopiesWithLimit

/-- The ladder tree inside the interval tree. -/
def intoTree : CountableLadderTree.Space → IntervalTree
  | .node t => node t
  | .branch d => branch (LadderTree.rung d)

/-- The ladder tree inside the one-point compactification of the interval tree. -/
def into (x : CountableLadderTree.Space) : OnePoint IntervalTree := intoTree x

/-- The one-point compactification of the interval tree is a compactly generated space in which
compact sets are closed. -/
theorem compactSpace_kc_k2 :
    KCSpace (OnePoint IntervalTree) ∧ CompactlyGeneratedSpace (OnePoint IntervalTree) :=
  ⟨inferInstance, inferInstance⟩

theorem intoTree_mem_cone {x : CountableLadderTree.Space} {t : List I} :
    intoTree x ∈ cone t ↔ x ∈ CountableLadderTree.cone t := by
  cases x <;> rfl

theorem intoTree_mem_up {x : CountableLadderTree.Space} {t : List I} {b : I} :
    intoTree x ∈ up t b ↔ x = .node t ∨ ∃ a, b < a ∧ x ∈ CountableLadderTree.cone (t ++ [a]) := by
  constructor
  · rintro (h | ⟨l, -, h⟩ | ⟨a, ha, h⟩)
    · cases x with
      | node s => exact Or.inl (congrArg _ (node.inj h))
      | branch d => cases h
    · cases x <;> cases h
    · exact Or.inr ⟨a, ha, intoTree_mem_cone.mp h⟩
  · rintro (rfl | ⟨a, ha, h⟩)
    · exact mem_insert _ _
    · exact Or.inr (Or.inr ⟨a, ha, intoTree_mem_cone.mpr h⟩)

theorem into_injective : Function.Injective into := fun x y h ↦ by
  have h := OnePoint.coe_injective h
  cases x <;> cases y
  · exact congrArg _ (node.inj h)
  · cases h
  · cases h
  · exact congrArg _ (LadderTree.rung_injective (branch.inj h))

theorem infty_notMem_range : OnePoint.infty ∉ range into := by
  rintro ⟨x, h⟩
  exact OnePoint.coe_ne_infty _ h

theorem isInducing_into : IsInducing into := by
  refine OnePoint.isOpenEmbedding_coe.isInducing.comp ⟨?_⟩
  refine TopologicalSpace.ext (funext fun U ↦ propext ?_)
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    have hex (t : List I) : ∃ b, (LadderTree.Space.node t : CountableLadderTree.Space) ∈ U →
        intoTree ⁻¹' up t b ⊆ U := by
      by_cases ht : (LadderTree.Space.node t : CountableLadderTree.Space) ∈ U
      · obtain ⟨S, hS, h⟩ := CountableLadderTree.isOpen_iff.mp hU t ht
        obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable hS
        refine ⟨b, fun _ x hx ↦ ?_⟩
        rcases intoTree_mem_up.mp hx with rfl | ⟨a, ha, hx⟩
        · exact ht
        · exact h a (fun haS ↦ (mem_Iio.mp (hb haS)).not_gt ha) hx
      · exact ⟨Classical.arbitrary I, fun h ↦ (ht h).elim⟩
    choose b hb using hex
    refine ⟨(⋃ t ∈ {t | (LadderTree.Space.node t : CountableLadderTree.Space) ∈ U}, up t (b t)) ∪
      ⋃ d ∈ {d | (LadderTree.Space.branch d : CountableLadderTree.Space) ∈ U},
        {branch (LadderTree.rung d)}, (isOpen_biUnion fun t _ ↦ isOpen_up _ _).union
      (isOpen_biUnion fun d _ ↦ isOpen_branch _), Subset.antisymm ?_ fun x hx ↦ ?_⟩
    · rintro x (hx | hx)
      · obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp hx
        exact hb t ht hx
      · obtain ⟨d, hd, hx⟩ := mem_iUnion₂.mp hx
        rwa [into_injective (a₁ := x) (a₂ := .branch d)
          (congrArg OnePoint.some (mem_singleton_iff.mp hx))]
    · cases x with
      | node t => exact Or.inl (mem_biUnion (x := t) hx (mem_insert _ _))
      | branch d => exact Or.inr (mem_biUnion (x := d) hx rfl)
  · rintro ⟨W, hW, rfl⟩ t ht
    obtain ⟨b, hb⟩ := hW.1 t ht
    refine ⟨Iic b, ?_, fun a ha x hx ↦ hb (intoTree_mem_up.mpr (Or.inr ⟨a, not_le.mp ha, hx⟩))⟩
    obtain ⟨c, hc⟩ := exists_gt b
    exact (to_countable (Iio c)).mono (Iic_subset_Iio.mpr hc)

theorem countableInterFilter_into (x : CountableLadderTree.Space) :
    CountableInterFilter (𝓝 (into x)) := by
  rw [into, OnePoint.nhds_coe_eq]
  have : CountableInterFilter (𝓝 (intoTree x)) := by
    cases x with
    | node t => exact countableInterFilter_node t
    | branch d => exact countableInterFilter_branch _
  infer_instance

theorem avoids_into : Avoids into := avoids_of_pPoint countableInterFilter_into

/-- Copies of the compactified interval tree with a limit point. -/
abbrev Space : Type := CopiesWithLimit into

instance : KCSpace Space := CopiesWithLimit.kcSpace

instance : CompactlyGeneratedSpace Space := compactlyGeneratedSpace countableInterFilter_into

instance : StronglyChoquetSpace Space :=
  CopiesWithLimit.stronglyChoquetSpace Reply reply_step reply_win

theorem not_t2Space : ¬T2Space Space := CopiesWithLimit.not_t2Space not_t2Space_onePoint

theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace Space :=
  CopiesWithLimit.not_nowhereLocallyCompactSpace

theorem not_locallyCompactSpace : ¬LocallyCompactSpace Space := by
  refine CopiesWithLimit.not_locallyCompactSpace isInducing_into.continuous into_injective
    avoids_into (z := .node []) fun h ↦ ?_
  obtain ⟨S, hS, h⟩ := CountableLadderTree.isOpen_iff.mp h [] rfl
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable hS
  have := h b (fun h ↦ lt_irrefl b (hb h)) (LadderTree.mem_cone_self _)
  simpa using LadderTree.Space.node.inj (mem_singleton_iff.mp this)

theorem kRothberger : Wins .compact .one .sequence Space :=
  wins_compact isInducing_into.continuous avoids_into PSpace.omegaRothberger

theorem rothberger : Wins .point .one .sequence Space :=
  CopiesWithLimit.rothberger rothberger_onePoint

theorem not_strategicKMenger : ¬Wins .compact .fin .history Space := fun h ↦
  CountableLadderTree.not_strategicMenger
    (strategicMenger_of_compact isInducing_into avoids_into infty_notMem_range h)

/-! ### Regular open neighbourhoods -/

private def isolated : Set Space := {x | ∃ e n, IsOpen ({e} : Set IntervalTree) ∧ x = pt ↑e n}

private theorem mem_closure_pt {y : IntervalTree} {n : ℕ} {M : Set Space}
    (h : ∀ e ∈ shadow y, pt ↑e n ∉ M) : pt ↑y n ∈ closure (isolated \ M) := by
  refine mem_closure_iff.mpr fun W hW hy ↦ ?_
  obtain ⟨e, he, hes, ho⟩ := exists_isolated_shadow
    ((hW.1 n).preimage OnePoint.continuous_coe) hy
  exact ⟨_, he, ⟨e, n, ho, rfl⟩, h e hes⟩

private theorem mem_closure_infty {n : ℕ} {M : Set Space}
    (h : ∀ᶠ k in atTop, pt ↑(far k) n ∉ M) :
    pt OnePoint.infty n ∈ closure (isolated \ M) :=
  mem_closure_of_tendsto (((continuous_pt n).tendsto _).comp tendsto_far)
    (h.mono fun k hk ↦ ⟨⟨far k, n, isOpen_far k, rfl⟩, hk⟩)

private theorem mem_closure_row {n k : ℕ} {M : Set Space} (hM : ∀ s, pt s k ∉ M)
    (hkn : k = n) (s : OnePoint IntervalTree) : pt s n ∈ closure (isolated \ M) := by
  subst hkn
  induction s with
  | infty => exact mem_closure_infty (.of_forall fun _ ↦ hM _)
  | coe y => exact mem_closure_pt fun _ _ ↦ hM _

private theorem mem_closure_limit {n : ℕ} {M : Set Space} (hM : ∀ k ≠ n, ∀ s, pt s k ∉ M) :
    limit ∈ closure (isolated \ M) := by
  have h : ∀ᶠ k in atTop, (pt (into (.node [])) k : Space) ∈ closure (isolated \ M) := by
    filter_upwards [eventually_gt_atTop n] with k hk
    exact mem_closure_row (hM k hk.ne') rfl _
  exact isClosed_closure.mem_of_tendsto (tendsto_limit _) h

instance : SemiregularSpace Space := by
  refine semiregularSpace_of_isolated isolated ?_ fun x U hU hx ↦ ?_
  · rintro _ ⟨e, n, he, rfl⟩
    simpa using isOpen_image (j := into) (n := n) (OnePoint.isOpen_image_coe.mpr he)
  have row {n : ℕ} {W : Set (OnePoint IntervalTree)} {k : ℕ} (hk : k ≠ n)
      (s : OnePoint IntervalTree) : (pt s k : Space) ∉ (fun s ↦ pt s n) '' W :=
    fun ⟨_, _, h⟩ ↦ hk (pt.inj h).2.symm
  cases x with
  | limit =>
    have hex (z : CountableLadderTree.Space) : ∃ N, IsOpen N ∧ intoTree z ∈ N ∧
        (∀ y e, e ∈ shadow y → e ∈ N → y ∈ N) ∧ (∀ k, far k ∉ N) ∧
        ∃ m, ∀ n ≥ m, ∀ y ∈ N, pt ↑y n ∈ U := by
      obtain ⟨N, hN, m, hm⟩ := hU.2 hx z
      obtain ⟨W, hWN, hW, hz⟩ := mem_nhds_iff.mp hN
      have hW' := hW.preimage OnePoint.continuous_coe
      cases z with
      | node t =>
        obtain ⟨b, hb⟩ := hW'.1 t hz
        exact ⟨up t b, isOpen_up t b, mem_insert _ _, fun y e he h ↦ mem_up_of_shadow he h,
          far_notMem_up t b, m, fun n hn y hy ↦ hm n hn _ (hWN (hb hy))⟩
      | branch d =>
        refine ⟨{branch (LadderTree.rung d)}, isOpen_branch _, rfl, ?_, fun k h ↦ (nomatch h),
          m, ?_⟩
        · rintro y _ he rfl
          cases y with
          | node s => obtain ⟨l, h⟩ := he; cases h
          | stop s l => obtain ⟨k, -, h⟩ := he; cases h
          | branch c => exact he.symm
        · rintro n hn _ rfl
          exact hm n hn _ (hWN hz)
    choose N hNo hzN hsh hfar m hm using hex
    let M : Set Space := insert limit {x | ∃ z, ∃ n ≥ m z, ∃ y ∈ N z, x = pt ↑y n}
    have hMpt {y : IntervalTree} {n : ℕ} : pt ↑y n ∈ M ↔ ∃ z, m z ≤ n ∧ y ∈ N z := by
      constructor
      · rintro (h | ⟨z, k, hk, w, hw, h⟩)
        · cases h
        · obtain ⟨h', rfl⟩ := pt.inj h
          exact ⟨z, hk, OnePoint.coe_injective h' ▸ hw⟩
      · exact fun ⟨z, hz, hy⟩ ↦ Or.inr ⟨z, n, hz, y, hy, rfl⟩
    have hMo : IsOpen M := by
      refine ⟨fun n ↦ ?_, fun _ z ↦ ⟨_, (OnePoint.isOpen_image_coe.mpr (hNo z)).mem_nhds
        (mem_image_of_mem _ (hzN z)), m z, ?_⟩⟩
      · have : {s | pt s n ∈ M} = ⋃ z ∈ {z | m z ≤ n}, (↑) '' N z := by
          ext s
          simp only [M, mem_ofPred_eq, mem_iUnion₂, mem_insert_iff, reduceCtorEq, false_or]
          constructor
          · rintro ⟨z, k, hk, y, hy, h⟩
            obtain ⟨rfl, rfl⟩ := pt.inj h
            exact ⟨z, hk, y, hy, rfl⟩
          · rintro ⟨z, hz, y, hy, rfl⟩
            exact ⟨z, n, hz, y, hy, rfl⟩
        rw [this]
        exact isOpen_biUnion fun z _ ↦ OnePoint.isOpen_image_coe.mpr (hNo z)
      · rintro n hn _ ⟨y, hy, rfl⟩
        exact hMpt.mpr ⟨z, hn, hy⟩
    have hMU : M ⊆ U := by
      rintro _ (rfl | ⟨z, n, hn, y, hy, rfl⟩)
      · exact hx
      · exact hm z n hn y hy
    refine ⟨M, hMo, mem_insert _ _, hMU, fun c hc ↦ ?_⟩
    cases c with
    | limit => exact (hc hx).elim
    | pt s n =>
      induction s with
      | infty => exact mem_closure_infty (.of_forall fun k h ↦
          let ⟨z, _, hy⟩ := hMpt.mp h
          hfar z k hy)
      | coe y =>
        refine mem_closure_pt fun e he h ↦ ?_
        obtain ⟨z, hz, h⟩ := hMpt.mp h
        exact hc (hMU (hMpt.mpr ⟨z, hz, hsh z y e he h⟩))
  | pt s n =>
    induction s with
    | infty =>
      have hC := (OnePoint.isOpen_def.mp (hU.1 n)).1 hx
      have hH := isCompact_hull hC
      have hHo := OnePoint.isOpen_compl_image_coe.mpr ⟨hH.isClosed, hH⟩
      refine ⟨_, isOpen_image (n := n) hHo, mem_image_of_mem _ OnePoint.infty_notMem_image_coe,
        ?_, fun c hc ↦ ?_⟩
      · rintro _ ⟨s, hs, rfl⟩
        induction s with
        | infty => exact hx
        | coe y => exact not_not.mp fun h ↦ hs ⟨y, Or.inl h, rfl⟩
      cases c with
      | limit => exact mem_closure_limit fun k hk s ↦ row hk s
      | pt s k =>
        by_cases hk : k = n
        · subst hk
          induction s with
          | infty => exact (hc hx).elim
          | coe y =>
            refine mem_closure_pt fun e he ⟨s, hs, h⟩ ↦ hs ?_
            rw [(pt.inj h).1]
            exact ⟨e, Or.inr (mem_biUnion (x := y) hc he), rfl⟩
        · exact mem_closure_row (row hk) rfl s
    | coe y =>
      obtain ⟨K, hK, hyK, hKU, hfar⟩ := exists_clopen
        ((hU.1 n).preimage OnePoint.continuous_coe) hx
      refine ⟨_, isOpen_image (n := n) (OnePoint.isOpen_image_coe.mpr hK.isOpen),
        mem_image_of_mem _ (mem_image_of_mem _ hyK), ?_, fun c hc ↦ ?_⟩
      · rintro _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
        exact hKU hw
      have hrow {w : IntervalTree} : (pt ↑w n : Space) ∈
          (fun s ↦ pt s n) '' ((↑) '' K : Set (OnePoint IntervalTree)) ↔ w ∈ K := by
        rw [(pt_injective n).mem_set_image, OnePoint.coe_injective.mem_set_image]
      cases c with
      | limit => exact mem_closure_limit fun k hk s ↦ row hk s
      | pt s k =>
        by_cases hk : k = n
        · subst hk
          induction s with
          | infty => exact mem_closure_infty (hfar.mono fun i hi h ↦ hi (hrow.mp h))
          | coe w =>
            have hw : w ∉ K := fun h ↦ hc (hKU h)
            refine mem_closure_iff.mpr fun W hW hwW ↦ ?_
            obtain ⟨e, he, -, ho⟩ := exists_isolated_shadow
              (((hW.1 k).preimage OnePoint.continuous_coe).inter hK.compl.isOpen) ⟨hwW, hw⟩
            exact ⟨_, he.1, ⟨e, k, ho, rfl⟩, fun h ↦ he.2 (hrow.mp h)⟩
        · exact mem_closure_row (row hk) rfl s

end LadderTreeCopies

end TopologyByExample
