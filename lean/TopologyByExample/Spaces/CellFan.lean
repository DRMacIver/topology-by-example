/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CellLadders
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# The cell fan

We adjoin one common limit to countably many isolated points, arranged in blocks of cells. Under
diamond the supports converging to the limit can be chosen so that the space is k-Menger. Every
choice of a cell in each block is followed by some support, so the space is not k-Rothberger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CellLadders

open OrdinalCombinatorics Coloured CoverGames

/-- The isolated points and their common limit. -/
inductive Fan (d : System)
  /-- The limit. -/
  | tip
  /-- An isolated point. -/
  | pt (p : Pt)

/-- The fan associated with a choice of system under diamond. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (exists_system h))

open Fan

variable {d : System}

/-- The support of a given index. -/
def System.A (d : System) (i : I) : Set Pt := graph (d.g i) (d.h i)

instance : TopologicalSpace (Fan d) where
  IsOpen U := tip ∈ U → ∀ i, {x ∈ d.A i | pt x ∉ U}.Finite
  isOpen_univ := fun _ _ ↦ by simp
  isOpen_inter U V hu hv h i := by
    refine ((hu h.1 i).union (hv h.2 i)).subset fun x hx ↦ ?_
    by_cases h' : pt x ∈ U
    · exact Or.inr ⟨hx.1, fun h'' ↦ hx.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨hx.1, h'⟩
  isOpen_sUnion S hs := by
    rintro ⟨U, hU, ht⟩ i
    exact (hs U hU ht i).subset fun _ h ↦ ⟨h.1, fun hx ↦ h.2 (mem_sUnion_of_mem hx hU)⟩

instance : Nontrivial (Fan d) := ⟨tip, pt (0, 0, 0), fun h ↦ by cases h⟩

/-- The space is countable. -/
theorem countable : Countable (Fan d) := by
  have : Function.Surjective fun o : Option Pt ↦ (o.elim tip pt : Fan d) := by
    rintro (_ | p)
    · exact ⟨none, rfl⟩
    · exact ⟨some p, rfl⟩
  exact this.countable

private theorem isolated (p : Pt) : IsOpen ({pt p} : Set (Fan d)) :=
  fun h ↦ nomatch (show (tip : Fan d) = pt p from h)

private theorem isOpen_compl_pts {s : Set Pt} (hs : ∀ i, (s ∩ d.A i).Finite) :
    IsOpen (pt '' s : Set (Fan d))ᶜ :=
  fun _ i ↦ (hs i).subset fun x hx ↦ ⟨by simpa using hx.2, hx.1⟩

/-- The space is Hausdorff. -/
theorem t2Space : T2Space (Fan d) := by
  have h (p : Pt) : ∃ U V : Set (Fan d), IsOpen U ∧ IsOpen V ∧ tip ∈ U ∧ pt p ∈ V ∧ Disjoint U V :=
    ⟨(pt '' {p})ᶜ, {pt p}, isOpen_compl_pts fun i ↦ (finite_singleton p).inter_of_left _,
      isolated p, by simp, rfl, by simp⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with _ | p <;> rcases y with _ | p'
  · exact (hxy rfl).elim
  · exact h p'
  · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := h p
    exact ⟨V, U, hV, hU, hy, hx, hd.symm⟩
  · exact ⟨_, _, isolated p, isolated p', rfl, rfl, disjoint_singleton.mpr hxy⟩

/-- Every point other than the limit is isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace (Fan d) := by
  refine ⟨tip, fun h ↦ ?_, ?_⟩
  · obtain ⟨i, -⟩ := d.onto (fun _ ↦ 0) fun _ ↦ Nat.zero_le _
    refine infinite_range_of_injective (f := fun k ↦ (k, d.g i k, d.h i k))
      (fun a b h ↦ congrArg Prod.fst h) ((h rfl i).subset fun p hp ↦ ⟨hp, by simp⟩)
  · rintro (_ | p) hx
    · exact (hx rfl).elim
    · exact isolated p

/-- The space is Fréchet-Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (Fan d) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact subset_seqClosure h
    cases x with
    | pt a =>
      obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (isolated a) rfl
      exact (h hm).elim
    | tip =>
      have hex : ∃ i, {x ∈ d.A i | pt x ∈ S}.Infinite := by
        by_contra! hf
        have ho : IsOpen Sᶜ := fun _ a ↦ by simpa using hf a
        exact (h ((isOpen_compl_iff.mp ho).closure_eq ▸ hx : tip ∈ S)).elim
      obtain ⟨a, ha⟩ := hex
      let e := ha.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, ?_⟩
      refine tendsto_nhds.mpr fun U hu ht ↦ ?_
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu ht a).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property.1, hh⟩

private theorem compact_support (i : I) : IsCompact (insert tip (pt '' d.A i) : Set (Fan d)) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hf : (insert tip (pt '' d.A i) \ U j).Finite := by
    refine ((ho j hj i).image pt).subset ?_
    rintro x ⟨rfl | ⟨a, ha, rfl⟩, hn⟩
    · exact (hn hj).elim
    · exact ⟨a, ⟨ha, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert j F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U j
  · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
  obtain ⟨l, hl, hlx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨l, Finset.mem_insert_of_mem hl, hlx⟩

private theorem compact_piece (F : Finset I) (E : Finset Pt) :
    IsCompact (insert tip (pt '' ((⋃ i ∈ F, d.A i) ∪ ↑E)) : Set (Fan d)) := by
  have h : (insert tip (pt '' ((⋃ i ∈ F, d.A i) ∪ ↑E)) : Set (Fan d)) =
      (⋃ i ∈ F, insert tip (pt '' d.A i)) ∪ insert tip (pt '' ↑E) := by
    ext x
    rcases x with _ | p <;> simp
  rw [h]
  exact (F.finite_toSet.isCompact_biUnion fun i _ ↦ compact_support i).union
    ((E.finite_toSet.image pt).insert _).isCompact

/-- Compact sets are covered by finitely many supports up to finitely many points. -/
theorem compact_shape {K : Set (Fan d)} (hk : IsCompact K) :
    ∃ (F : Finset I) (E : Finset Pt), {p | pt p ∈ K} ⊆ (⋃ i ∈ F, d.A i) ∪ ↑E := by
  obtain ⟨F, hF⟩ := d.compact {p | pt p ∈ K} fun D hD hf ↦ by
    have hc : (pt '' D : Set (Fan d)).Finite := by
      apply (hk.of_isClosed_subset (isOpen_compl_iff.mp (isOpen_compl_pts hf))
        (image_subset_iff.mpr hD)).finite
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨_, isolated a, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_image_of_mem _ ha))⟩
    exact hc.of_finite_image fun _ _ _ _ he ↦ pt.inj he
  refine ⟨F, hF.toFinset, fun p hp ↦ ?_⟩
  by_cases h : p ∈ ⋃ i ∈ F, d.A i
  · exact Or.inl h
  · exact Or.inr (hF.mem_toFinset.mpr ⟨hp, h⟩)

/-- The space is k-Menger. -/
theorem kMenger : Wins .compact .fin .sequence (Fan d) := by
  classical
  have main (U : ℕ → Set (Set (Fan d))) (hU : ∀ n, Legal .compact (U n)) :
      ∃ V : ℕ → Set (Set (Fan d)), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
        Covers .compact (⋃ n, V n) := by
    let W (n : ℕ) : Set (Set Pt) := {v | ∃ u ∈ U n, tip ∈ u ∧ v = {p | pt p ∉ u}}
    have ho (n) (v) (hv : v ∈ W n) (i : I) : (v ∩ d.A i).Finite := by
      obtain ⟨u, hu, ht, rfl⟩ := hv
      exact ((hU n).2.1 u hu ht i).subset fun p hp ↦ ⟨hp.2, hp.1⟩
    have hW (n) (F : Finset I) (E : Finset Pt) : ∃ v ∈ W n,
        Disjoint v ((⋃ i ∈ F, d.A i) ∪ ↑E) := by
      obtain ⟨u, hu, hs⟩ := (hU n).2.2.2 _ (compact_piece F E)
      exact ⟨_, ⟨u, hu, hs (mem_insert _ _), rfl⟩, disjoint_left.mpr fun p hp hp' ↦
        hp (hs (mem_insert_of_mem _ (mem_image_of_mem _ hp')))⟩
    obtain ⟨S, hS, hc⟩ := d.choose W ho hW
    choose u hu ht he using fun n (v : S n) ↦ hS n v.property
    refine ⟨fun n ↦ range (u n), fun n ↦ ⟨range_subset_iff.mpr (hu n), finite_range _⟩,
      fun K hK ↦ ?_⟩
    obtain ⟨F, E, hFE⟩ := compact_shape hK
    obtain ⟨n, v, hv, hd⟩ := hc F E
    refine ⟨u n ⟨v, hv⟩, mem_iUnion.mpr ⟨n, mem_range_self _⟩, ?_⟩
    rintro (_ | p) hp
    · exact ht n _
    · by_contra h
      exact disjoint_left.mp hd ((he n ⟨v, hv⟩).symm.subset h) (hFE hp)
  choose! V hV hc using main
  refine ⟨V, fun U W n h ↦ ?_, fun U hU ↦ ⟨hV U hU, hc U hU⟩⟩
  rw [show U = W from funext fun i ↦ h i trivial]

/-- The points of a cell. -/
private def cell (k i : ℕ) : Set Pt := {p | p.1 = k ∧ p.2.1 = i}

private theorem legal_cells (n : ℕ) : Legal .compact
    {u : Set (Fan d) | ∃ k i, k.unpair.1 = n ∧ i ≤ k ∧ u = (pt '' cell k i)ᶜ} := by
  classical
  refine ⟨⟨_, Nat.pair n 0, 0, by simp, Nat.zero_le _, rfl⟩, ?_, fun _ ⟨k, i, _, _, h⟩ ↦ ?_,
    fun K hK ↦ ?_⟩
  · rintro _ ⟨k, i, -, -, rfl⟩
    refine isOpen_compl_pts fun j ↦ (finite_singleton (k, d.g j k, d.h j k)).subset ?_
    rintro _ ⟨⟨hk, -⟩, m, rfl⟩
    obtain rfl : m = k := hk
    rfl
  · have : (pt (k, i, 0) : Fan d) ∈ (pt '' cell k i)ᶜ := h ▸ mem_univ _
    exact this ⟨_, ⟨rfl, rfl⟩, rfl⟩
  · obtain ⟨F, E, hFE⟩ := compact_shape hK
    let m := F.card + E.sup Prod.fst + 1
    have hm : m ≤ Nat.pair n m := Nat.right_le_pair n m
    obtain ⟨i, hi, hiF⟩ : ∃ i ∈ Finset.range (Nat.pair n m + 1),
        i ∉ F.image fun j ↦ d.g j (Nat.pair n m) := by
      refine Finset.exists_mem_notMem_of_card_lt_card (Finset.card_image_le.trans_lt ?_)
      rw [Finset.card_range]
      omega
    refine ⟨_, ⟨Nat.pair n m, i, by simp, Nat.lt_succ_iff.mp (Finset.mem_range.mp hi), rfl⟩, ?_⟩
    rintro _ hx ⟨p, ⟨hp, hpi⟩, rfl⟩
    rcases hFE hx with h | h
    · obtain ⟨j, hj, l, rfl⟩ := mem_iUnion₂.mp h
      simp only at hp hpi
      subst hp
      exact hiF (Finset.mem_image.mpr ⟨j, hj, hpi⟩)
    · have : p.1 ≤ E.sup Prod.fst := Finset.le_sup (f := Prod.fst) (Finset.mem_coe.mp h)
      omega

/-- The space is not k-Rothberger. -/
theorem not_kRothberger : ¬Wins .compact .one .sequence (Fan d) := by
  classical
  rintro ⟨F, -, hF⟩
  obtain ⟨hs, hc⟩ := hF _ (legal_cells (d := d))
  have hex (n : ℕ) : ∃ k i, k.unpair.1 = n ∧ i ≤ k ∧
      F (fun n ↦ {u | ∃ k i, k.unpair.1 = n ∧ i ≤ k ∧ u = (pt '' cell k i)ᶜ}) n =
        {(pt '' cell k i)ᶜ} := by
    obtain ⟨u, hu⟩ := (hs n).2
    obtain ⟨k, i, hk, hi, rfl⟩ := (hs n).1 (hu ▸ mem_singleton u)
    exact ⟨k, i, hk, hi, hu⟩
  choose k i hk hi he using hex
  let g (m : ℕ) : ℕ := if k m.unpair.1 = m then i m.unpair.1 else 0
  have hg (n : ℕ) : g (k n) = i n := by simp [g, hk n]
  obtain ⟨j, hj⟩ := d.onto g fun m ↦ by
    by_cases h : k m.unpair.1 = m
    · simpa only [g, h, ite_true] using (hi m.unpair.1).trans_eq h
    · simp [g, h]
  obtain ⟨u, hu, hsub⟩ := hc _ (compact_support j)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [he n] at hn
  obtain rfl := hn
  exact hsub (mem_insert_of_mem _ (mem_image_of_mem _ ⟨k n, rfl⟩))
    ⟨_, ⟨rfl, (congrFun hj (k n)).trans (hg n)⟩, rfl⟩

end TopologyByExample.CellLadders
