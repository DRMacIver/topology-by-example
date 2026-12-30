/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Baire.BaireMeasurable
import all TopologyByExample.Theorems.PointGames

/-!
# The Baire property of strongly Choquet subspaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.MeasureInterval

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open set together with a record of the moves played so far. -/
private abbrev Cell (X Y : Type*) := Set X × (ℕ → Y × Set Y)

variable (e : Y → X) (V : (n : ℕ) → (Fin n → Y × Set Y) → Y × Set Y → Set Y)
    (D : ℕ → Set (X × X))

/-- A child records the next marked neighbourhood. Its open set
lies over the reply and controls the next diagonal test. -/
private structure Child (n : ℕ) (c d : Cell X Y) : Prop where
  isOpen : IsOpen d.1
  subset : d.1 ⊆ c.1
  agree : ∀ i < n, d.2 i = c.2 i
  valid : (d.2 n).2 ∈ 𝓝 (d.2 n).1
  move : (d.2 n).2 ⊆ e ⁻¹' c.1
  reply : e ⁻¹' d.1 ⊆ V n (past c.2 n) (d.2 n)
  test : d.1 ×ˢ (e '' (d.2 n).2) ⊆ D n

variable {e V D}

private theorem child (he : IsInducing e)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, diagonal X ⊆ D n) (n : ℕ)
    {c : Cell X Y} (hc : IsOpen c.1) {O : Set X} (hO : IsOpen O)
    (hn : (O ∩ c.1 ∩ range e).Nonempty) :
    ∃ d, Child e V D n c d ∧ d.1 ⊆ O ∧ (d.1 ∩ range e).Nonempty := by
  classical
  obtain ⟨_, ⟨h₀, h₁⟩, y, rfl⟩ := hn
  obtain ⟨A, B, ha, hb, hA, hB, hs⟩ :=
    isOpen_prod_iff.mp (ho n) _ _ (hd n (mem_diagonal (e y)))
  let W := (A ∩ B) ∩ (O ∩ c.1)
  have hw : IsOpen W := (ha.inter hb).inter (hO.inter hc)
  have hy : e y ∈ W := ⟨⟨hA, hB⟩, h₀, h₁⟩
  let p := (y, e ⁻¹' W)
  have hp : p.2 ∈ 𝓝 p.1 := (hw.preimage he.continuous).mem_nhds hy
  obtain ⟨G, hg, heq⟩ := he.isOpen_iff.mp (isOpen_interior (s := V n (past c.2 n) p))
  have hgy : e y ∈ G := by
    change y ∈ e ⁻¹' G
    rw [heq]
    exact mem_interior_iff_mem_nhds.mpr (hv _ _ _ hp).1
  refine ⟨(G ∩ W, update c.2 n p), ?_, fun _ h ↦ h.2.2.1,
    ⟨_, ⟨hgy, hy⟩, mem_range_self y⟩⟩
  constructor
  · exact hg.inter hw
  · exact fun _ h ↦ h.2.2.2
  · exact fun i hi ↦ update_of_ne hi.ne _ _
  · simpa only [update_self] using hp
  · simp only [update_self]
    exact preimage_mono (show W ⊆ c.1 from fun _ h ↦ h.2.2)
  · simp only [update_self, preimage_inter, heq]
    exact inter_subset_left.trans interior_subset
  · simp only [update_self]
    rintro ⟨x, _⟩ ⟨hx, y', hy', rfl⟩
    exact hs ⟨hx.2.1.1, hy'.1.2⟩

/-- The union of the cells meets the range inside every open set
that meets the range. -/
private def Fills (e : Y → X) (L : Set (Cell X Y)) : Prop :=
  ∀ O, IsOpen O → (O ∩ range e).Nonempty → ∃ c ∈ L, (O ∩ c.1 ∩ range e).Nonempty

private theorem next_level (he : IsInducing e)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, diagonal X ⊆ D n) (n : ℕ)
    (L : Set (Cell X Y)) (hc : ∀ c ∈ L, IsOpen c.1) (hl : Fills e L) :
    ∃ R : Set (Cell X Y), (∀ d ∈ R, ∃ c ∈ L, Child e V D n c d) ∧
      R.Pairwise (Disjoint on fun c ↦ c.1 ∩ range e) ∧ Fills e R := by
  let F := {R : Set (Cell X Y) | (∀ d ∈ R, ∃ c ∈ L, Child e V D n c d) ∧
    R.Pairwise (Disjoint on fun c ↦ c.1 ∩ range e)}
  obtain ⟨R, hR⟩ := zorn_subset F fun C hC hch ↦ ⟨⋃₀ C, ⟨fun d ⟨T, hT, h⟩ ↦ (hC hT).1 d h,
    (pairwise_sUnion hch.directedOn).mpr fun T hT ↦ (hC hT).2⟩,
    fun T hT ↦ subset_sUnion_of_mem hT⟩
  refine ⟨R, hR.prop.1, hR.prop.2, fun O hO hn ↦ ?_⟩
  obtain ⟨c, hL, hm⟩ := hl O hO hn
  obtain ⟨d, hdc, hsub, x, hx, hx'⟩ := child he hv ho hd n (hc c hL) hO hm
  by_contra! hem
  have hdisj (b) (hb : b ∈ R) : Disjoint (d.1 ∩ range e) (b.1 ∩ range e) :=
    disjoint_left.mpr fun _ hy hy' ↦ (hem b hb).subset ⟨⟨hsub hy.1, hy'.1⟩, hy.2⟩
  have hin : d ∈ R := hR.le_of_ge (y := insert d R) ⟨?_, ?_⟩ (subset_insert d R) (mem_insert d R)
  · exact disjoint_left.mp (hdisj d hin) ⟨hx, hx'⟩ ⟨hx, hx'⟩
  · rintro b (rfl | hb)
    exacts [⟨c, hL, hdc⟩, hR.prop.1 b hb]
  · exact hR.prop.2.insert fun b hb _ ↦ ⟨hdisj b hb, (hdisj b hb).symm⟩

/-- In a space with a Gδ diagonal, a strongly Choquet subspace
contains the intersection of its closure with a sequence of dense
open sets. -/
theorem dense_tests [h : StronglyChoquetSpace Y] (he : IsInducing e)
    (hg : IsGδ (diagonal X)) :
    ∃ E : ℕ → Set X, (∀ n, IsOpen (E n) ∧ Dense (E n)) ∧
      closure (range e) ∩ ⋂ n, E n ⊆ range e := by
  classical
  rcases isEmpty_or_nonempty Y with hem | hne
  · have hnil : range e = ∅ := eq_empty_iff_forall_notMem.mpr fun _ ⟨y, _⟩ ↦ isEmptyElim y
    exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, dense_univ⟩, by simp [hnil]⟩
  obtain ⟨a⟩ := hne
  obtain ⟨D, ho, heq⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hd (n : ℕ) : diagonal X ⊆ D n := heq ▸ iInter_subset D n
  obtain ⟨V, hv, hw⟩ := h.out
  let root : Cell X Y := (univ, fun _ ↦ (a, univ))
  let Level := {L : Set (Cell X Y) // (∀ c ∈ L, IsOpen c.1) ∧ Fills e L ∧
    L.Pairwise (Disjoint on fun c ↦ c.1 ∩ range e)}
  have step (n : ℕ) (L : Level) :
      ∃ R : Level, ∀ d ∈ R.val, ∃ c ∈ L.val, Child e V D n c d := by
    obtain ⟨R, hr, hp, hf⟩ := next_level he hv ho hd n L.val L.property.1 L.property.2.1
    refine ⟨⟨R, fun d h ↦ ?_, hf, hp⟩, hr⟩
    obtain ⟨_, _, hcd⟩ := hr d h
    exact hcd.isOpen
  choose next hnext using step
  let L : ℕ → Level := Nat.rec ⟨{root}, by
    refine ⟨by rintro _ rfl; exact isOpen_univ, ?_, pairwise_singleton _ _⟩
    rintro O _ ⟨x, hx, hr⟩
    exact ⟨root, rfl, x, ⟨hx, trivial⟩, hr⟩⟩ next
  let E n := (⋃ c ∈ (L n).val, c.1) ∪ (closure (range e))ᶜ
  refine ⟨E, fun n ↦ ⟨(isOpen_biUnion (L n).property.1).union isClosed_closure.isOpen_compl,
    dense_iff_inter_open.mpr ?_⟩, ?_⟩
  · rintro O hO ⟨x, hx⟩
    by_cases hm : (O ∩ range e).Nonempty
    · obtain ⟨c, hc, y, ⟨hy, hy'⟩, _⟩ := (L n).property.2.1 O hO hm
      exact ⟨y, hy, .inl (mem_iUnion₂.mpr ⟨c, hc, hy'⟩)⟩
    exact ⟨x, hx, .inr fun h ↦ hm (mem_closure_iff.mp h O hO hx)⟩
  rintro x ⟨hcl, hx⟩
  have hcell (n : ℕ) : ∃ c ∈ (L n).val, x ∈ c.1 :=
    by simpa using ((mem_iInter.mp hx n).resolve_right fun h ↦ h hcl)
  choose c hc hxc using hcell
  have hchild (n) : Child e V D n (c n) (c (n + 1)) := by
    obtain ⟨b, hb, hd⟩ := hnext n (L n) (c (n + 1)) (hc (n + 1))
    have hbc : b = c n := by
      by_contra hn
      obtain ⟨y, ⟨hy, hy'⟩, hr⟩ := mem_closure_iff.mp hcl _
        (((L n).property.1 b hb).inter ((L n).property.1 _ (hc n))) ⟨hd.subset (hxc _), hxc _⟩
      exact disjoint_left.mp ((L n).property.2.2 hb (hc n) hn) ⟨hy, hr⟩ ⟨hy', hr⟩
    exact hbc ▸ hd
  let p (n : ℕ) := (c (n + 1)).2 n
  have hagree {i n} (hi : i < n) : (c n).2 i = p i := by
    induction n, hi using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ((hchild n).agree i hn).trans ih
  obtain ⟨y, hy⟩ := hw p (fun n ↦ (hchild n).valid) fun n ↦ by
    have hp : past p n = past (c n).2 n := funext fun i ↦ (hagree i.isLt).symm
    rw [hp]
    exact (hchild (n + 1)).move.trans (hchild n).reply
  refine ⟨y, Eq.symm (show x = e y from ?_)⟩
  change (x, e y) ∈ diagonal X
  rw [heq]
  exact mem_iInter.mpr fun n ↦ (hchild n).test ⟨hxc (n + 1), mem_image_of_mem e (hy n)⟩

/-- In particular, a strongly Choquet subspace of a space with a
Gδ diagonal has the property of Baire. -/
theorem property_of_baire [StronglyChoquetSpace Y] (he : IsInducing e)
    (hg : IsGδ (diagonal X)) : BaireMeasurableSet (range e) := by
  obtain ⟨E, ho, hs⟩ := dense_tests he hg
  have hb : BaireMeasurableSet (closure (range e)) :=
    isClosed_closure.isOpen_compl.baireMeasurableSet.of_compl
  apply hb.congr
  rw [eventuallyEqSet_iff]
  filter_upwards [countable_iInter_mem.mpr
    (fun n ↦ residual_of_dense_open (ho n).1 (ho n).2)] with x hx
  exact ⟨fun h ↦ hs ⟨h, hx⟩, fun h ↦ subset_closure h⟩

/-- A strongly Choquet subspace of a space with a Gδ diagonal has the property
of Baire, and its closure adds only a meagre set. -/
theorem baire_property_remainder [StronglyChoquetSpace Y] (he : IsInducing e)
    (hg : IsGδ (diagonal X)) :
    BaireMeasurableSet (range e) ∧ IsMeagre (closure (range e) \ range e) := by
  refine ⟨property_of_baire he hg, ?_⟩
  obtain ⟨E, ho, hs⟩ := dense_tests he hg
  unfold IsMeagre
  filter_upwards [countable_iInter_mem.mpr
    (fun n ↦ residual_of_dense_open (ho n).1 (ho n).2)] with x hx
  exact fun h ↦ h.2 (hs ⟨h.1, hx⟩)

end TopologyByExample.MeasureInterval
