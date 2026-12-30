/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.EscapeExpand
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.TinyBundle028
import TopologyByExample.Operators.PairSelection
import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Countable metacompactness from finite dimension and a network

Given an increasing open cover, try to remove the trace of a network
member on the remaining points whenever the closure of this trace fits
in one member of the cover. If the process stops too early, choose
distinct closed points far out in these closures. Grouping the points
by colour gives disjoint closed sets whose open expansions must all be
dense on the remaining points, contradicting finite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SigmaLocallyFiniteNetwork

variable {X ι : Type*}

-- Reduce to countable families along components of the intersection graph.
private theorem representatives (A : ι → Set X) (hi : ∀ i, (A i).Infinite)
    (hp : ∀ x, {i | x ∈ A i}.Countable) :
    ∃ f : ι → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  classical
  have shrink (i) : ∃ B ⊆ A i, B.Countable ∧ B.Infinite := by
    let e := Set.Infinite.natEmbedding (A i) (hi i)
    exact ⟨range (fun n ↦ (e n).val), range_subset_iff.mpr fun n ↦ (e n).property,
      countable_range _, infinite_range_of_injective (Subtype.val_injective.comp e.injective)⟩
  choose B hB hb hiB using shrink
  let N (i : ι) := ⋃ x ∈ B i, {j | x ∈ B j}
  have hn (i : ι) : (N i).Countable :=
    (hb i).biUnion fun x _ ↦ (hp x).mono fun j hj ↦ hB j hj
  let R (i : ι) := ⋂ s ∈ {s : Set ι | i ∈ s ∧ ∀ j ∈ s, N j ⊆ s}, s
  have hr (i) : i ∈ R i := mem_iInter₂.mpr fun _ h ↦ h.1
  have hc (i) : (R i).Countable := by
    let L : ℕ → Set ι := Nat.rec {i} fun _ s ↦ ⋃ j ∈ s, N j
    have hL (n) : (L n).Countable := by
      induction n with
      | zero => exact countable_singleton _
      | succ n ih => exact ih.biUnion fun j _ ↦ hn j
    apply (countable_iUnion hL).mono
    refine iInter₂_subset (⋃ n, L n) ⟨mem_iUnion.mpr ⟨0, rfl⟩, ?_⟩
    intro j hj k hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hj
    exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨j, hn, hk⟩⟩
  have he {i j x} (hx : x ∈ B i) (hy : x ∈ B j) : R i ⊆ R j := by
    refine subset_iInter₂ ?_
    intro s hs
    exact iInter₂_subset s ⟨hs.2 j hs.1 (mem_iUnion₂.mpr ⟨x, hy, hx⟩), hs.2⟩
  have sel (s : Set ι) (hs : s.Countable) : ∃ f : ι → X, Set.InjOn f s ∧ ∀ i, f i ∈ B i := by
    have : Countable s := hs.to_subtype
    obtain ⟨g, hg, hmem⟩ := exists_injective_mem_of_infinite
      (A := fun i : s ↦ B i.val) fun i ↦ hiB i.val
    let f (i : ι) := if h : i ∈ s then g ⟨i, h⟩ else (hiB i).nonempty.choose
    refine ⟨f, ?_, fun i ↦ ?_⟩
    · intro i hi j hj hij
      simp only [f, dite_eq_left hi, dite_eq_left hj] at hij
      exact congrArg Subtype.val (hg hij)
    unfold f
    split
    · rename_i h
      exact hmem ⟨i, h⟩
    exact (hiB i).nonempty.choose_spec
  choose f hf hmem using sel
  refine ⟨fun i ↦ f (R i) (hc i) i, fun i j hij ↦ ?_, fun i ↦ hB i (hmem _ (hc i) i)⟩
  have hx := hmem (R i) (hc i) i
  have hy := hmem (R j) (hc j) j
  change f (R i) (hc i) i = f (R j) (hc j) j at hij
  rw [← hij] at hy
  have heq := Subset.antisymm (he hx hy) (he hy hx)
  have hf' (s t : Set ι) (hs : s.Countable) (ht : t.Countable) (e : s = t) :
      f s hs = f t ht := by subst t; rfl
  rw [← hf' _ _ (hc i) (hc j) heq] at hij
  exact hf _ (hc i) (hr i) (he hy hx (hr j)) hij

variable [TopologicalSpace X]

-- A network member can be used only once. Every previous assignment
-- must have covered its entire member together with the earlier ones.
private theorem remove_traces (A : ι → Set X) (G : ℕ → Set X)
    (h : ∀ T : Set X, T.Nonempty → ∃ i, (A i ∩ T).Nonempty ∧ ∃ n, closure (A i ∩ T) ⊆ G n) :
    ∃ C : ι → Set X, (∀ i, IsClosed (C i) ∧ C i ⊆ closure (A i) ∧ ∃ n, C i ⊆ G n) ∧
      ⋃ i, C i = univ := by
  classical
  let P (i : ι) (E : Set X) := IsClosed E ∧ E ⊆ closure (A i) ∧ ∃ n, E ⊆ G n
  let H := {s : Set (ι × Set X) | Set.InjOn Prod.fst s ∧
    ∀ p ∈ s, P p.1 p.2 ∧ ∀ x ∈ A p.1, ∃ q ∈ s, x ∈ q.2}
  obtain ⟨s, hs, hmax⟩ := zorn_subset H fun t ht hd ↦ by
    refine ⟨⋃₀ t, ⟨?_, ?_⟩, fun _ hu ↦ subset_sUnion_of_mem hu⟩
    · rintro p ⟨u, hu, hp⟩ q ⟨v, hv, hq⟩ hpq
      rcases hd.total hu hv with huv | hvu
      · exact (ht hv).1 (huv hp) hq hpq
      exact (ht hu).1 hp (hvu hq) hpq
    rintro p ⟨u, hu, hp⟩
    obtain ⟨hP, hA⟩ := (ht hu).2 p hp
    refine ⟨hP, fun x hx ↦ ?_⟩
    obtain ⟨q, hq, hmem⟩ := hA x hx
    exact ⟨q, mem_sUnion.mpr ⟨u, hu, hq⟩, hmem⟩
  have pick (i) : ∃ E, P i E ∧ ∀ p ∈ s, p.1 = i → p.2 = E := by
    by_cases he : ∃ p ∈ s, p.1 = i
    · obtain ⟨p, hp, rfl⟩ := he
      exact ⟨p.2, (hs.2 p hp).1, fun q hq he ↦ congrArg Prod.snd (hs.1 hq hp he)⟩
    exact ⟨∅, ⟨isClosed_empty, empty_subset _, 0, empty_subset _⟩, fun p hp h ↦
      (he ⟨p, hp, h⟩).elim⟩
  choose C hc he using pick
  refine ⟨C, hc, ?_⟩
  let T := {x | ∀ p ∈ s, x ∉ p.2}
  by_contra hn
  have hT : T.Nonempty := by
    obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall hn)
    exact ⟨x, fun p hp hxp ↦ hx (mem_iUnion.mpr ⟨p.1, he _ _ hp rfl ▸ hxp⟩)⟩
  obtain ⟨i, ⟨x, hx, hxt⟩, n, hn⟩ := h T hT
  have hnew (p) (hp : p ∈ s) : p.1 ≠ i := by
    rintro rfl
    obtain ⟨q, hq, hxq⟩ := (hs.2 p hp).2 x hx
    exact hxt q hq hxq
  let j := (i, closure (A i ∩ T))
  have hj : insert j s ∈ H := by
    constructor
    · rintro a (rfl | ha) b (rfl | hb) hab
      · rfl
      · exact (hnew _ hb hab.symm).elim
      · exact (hnew _ ha hab).elim
      exact hs.1 ha hb hab
    rintro p (rfl | hp)
    · refine ⟨⟨isClosed_closure, closure_mono inter_subset_left, n, hn⟩, fun y hy ↦ ?_⟩
      by_cases hyt : y ∈ T
      · exact ⟨j, mem_insert _ _, subset_closure ⟨hy, hyt⟩⟩
      simp only [T, mem_ofPred_eq, not_forall, not_not] at hyt
      obtain ⟨q, hq, hmem⟩ := hyt
      exact ⟨q, mem_insert_of_mem _ hq, hmem⟩
    refine ⟨(hs.2 p hp).1, fun y hy ↦ ?_⟩
    obtain ⟨q, hq, hyq⟩ := (hs.2 p hp).2 y hy
    exact ⟨q, mem_insert_of_mem _ hq, hyq⟩
  exact hnew j (hmax hj (subset_insert _ _) (mem_insert _ _)) rfl

private theorem bounded_trace [T0Space X] [FiniteDimensionalSpace X]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (B : ℕ → Set (Set X)) (hb : Cardinals.IsNetwork (⋃ j, B j))
    (hl : ∀ j, LocallyFinite fun b : B j ↦ b.val)
    (G : ℕ → Set X) (hg : Monotone G) (ho : ∀ n, IsOpen (G n)) (he : ⋃ n, G n = univ)
    (T : Set X) (ht : T.Nonempty) :
    ∃ i : Σ j, B j, (i.2.val ∩ T).Nonempty ∧ ∃ n, closure (i.2.val ∩ T) ⊆ G n := by
  classical
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  by_contra! h
  let J (j : ℕ) := {b : B j // (b.val ∩ T).Nonempty}
  let Q := (Σ j, J j) × Fin (d + 2)
  let A (q : Q) := {x : X | IsClosed ({x} : Set X) ∧
    x ∈ closure (q.1.2.val.val ∩ T) ∧ x ∉ G q.1.1}
  have ha (q : Q) : (A q).Infinite := by
    intro hf
    obtain ⟨m, hm⟩ := hf.isCompact.elim_directed_cover G ho (he ▸ subset_univ _) hg.directed_le
    let b := q.1.2
    obtain ⟨y, hy, hny⟩ := not_subset.mp (h ⟨q.1.1, b.val⟩ b.property (max m q.1.1))
    obtain ⟨x, hx, hc⟩ := closedPoint_of_compact_closure_singleton y (hp y)
    have hn : x ∉ G (max m q.1.1) := fun hxg ↦
      hny ((specializes_iff_mem_closure.mpr hx).mem_open (ho _) hxg)
    exact hn (hg (le_max_left ..) (hm ⟨hc, closure_minimal (singleton_subset_iff.mpr hy)
      isClosed_closure hx, fun h ↦ hn (hg (le_max_right ..) h)⟩))
  have hlf (j) : LocallyFinite (fun b : J j ↦ closure b.val.val) :=
    (hl j).closure.comp_injective Subtype.val_injective
  have hc (x : X) : {q | x ∈ A q}.Countable := by
    let S (j) := {b : J j | x ∈ closure b.val.val}
    have hs (j) : (S j).Finite := (hlf j).point_finite x
    have ht' : (⋃ j, ⋃ c : Fin (d + 2), (fun b : J j ↦ (⟨j, b⟩, c) : J j → Q) '' S j).Countable :=
      countable_iUnion fun j ↦ countable_iUnion fun c ↦ (hs j).countable.image _
    refine ht'.mono ?_
    rintro ⟨⟨j, b⟩, c⟩ hx
    exact mem_iUnion₂.mpr ⟨j, c, b, closure_mono inter_subset_left hx.2.1, rfl⟩
  obtain ⟨f, hi, hf⟩ := representatives A ha hc
  let D (c : Fin (d + 2)) (j : ℕ) := ⋃ b : J j, {f (⟨j, b⟩, c)}
  have hd' (c j) : IsClosed (D c j) := by
    have : LocallyFinite fun b : J j ↦ ({f (⟨j, b⟩, c)} : Set X) :=
      (hlf j).subset fun b ↦ singleton_subset_iff.mpr
        (closure_mono inter_subset_left (hf (⟨j, b⟩, c)).2.1)
    exact this.isClosed_iUnion fun b ↦ (hf (⟨j, b⟩, c)).1
  have hdl (c) : LocallyFinite (D c) := by
    intro x
    obtain ⟨m, hm⟩ := iUnion_eq_univ_iff.mp he x
    refine ⟨_, (ho m).mem_nhds hm, (finite_Iio m).subset ?_⟩
    rintro j ⟨y, hy, hyg⟩
    obtain ⟨b, rfl⟩ := mem_iUnion.mp hy
    exact lt_of_not_ge fun hj ↦ (hf (⟨j, b⟩, c)).2.2 (hg hj hyg)
  let C (c : Fin (d + 2)) := ⋃ j, D c j
  have hdis : Pairwise (fun i j ↦ Disjoint (C i) (C j)) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨a, b, rfl⟩ := mem_iUnion₂.mp hx
    obtain ⟨k, l, heq⟩ := mem_iUnion₂.mp hy
    exact hij (congrArg Prod.snd (hi heq))
  obtain ⟨V, hv, hs, hem⟩ := Escape.expand hd C
    (fun c ↦ (hdl c).isClosed_iUnion (hd' c)) hdis
  have meet (s : Finset (Fin (d + 2))) : ∃ x ∈ T, ∀ i ∈ s, x ∈ V i := by
    induction s using Finset.induction_on with
    | empty =>
      obtain ⟨x, hx⟩ := ht
      exact ⟨x, hx, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨x, hx, hxs⟩ := ih
      obtain ⟨M, hm, hxm, hsub⟩ := hb x (⋂ k ∈ s, V k)
        (isOpen_biInter_finset fun _ _ ↦ hv _) (mem_iInter₂.mpr hxs)
      obtain ⟨j, hj⟩ := mem_iUnion.mp hm
      let b : J j := ⟨⟨M, hj⟩, x, hxm, hx⟩
      have hm' : f (⟨j, b⟩, i) ∈ V i := hs i (mem_iUnion₂.mpr ⟨j, b, rfl⟩)
      obtain ⟨y, hy, hym, hyt⟩ := mem_closure_iff.mp (hf (⟨j, b⟩, i)).2.1 _ (hv i) hm'
      refine ⟨y, hyt, fun k hk ↦ ?_⟩
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact hy
      exact mem_iInter₂.mp (hsub hym) k hk
  obtain ⟨x, -, hx⟩ := meet Finset.univ
  exact hem x fun i ↦ hx i (Finset.mem_univ _)

/-- A finite-dimensional T₀ space with a σ-locally finite network and
compact point closures is countably metacompact. -/
theorem countablyMetacompact_t0 [T0Space X] [FiniteDimensionalSpace X]
    [SigmaLocallyFiniteNetwork X] (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) :
    CountablyMetacompactSpace X := by
  classical
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hg ho he
  obtain ⟨C, hc, hcov⟩ := remove_traces (fun i : Σ j, B j ↦ i.2.val) G
    (bounded_trace hp B hb hl G hg ho he)
  let E (n j) (b : B j) := if C ⟨j, b⟩ ⊆ G n then C ⟨j, b⟩ else ∅
  refine ⟨fun n ↦ ⋃ j ∈ Iic n, ⋃ b, E n j b, fun n ↦ ?_, fun n ↦ ?_,
    eq_univ_of_forall fun x ↦ ?_⟩
  · apply (finite_Iic n).isClosed_biUnion
    intro j _
    have : LocallyFinite (E n j) := (hl j).closure.subset fun b ↦ by
      unfold E
      split
      · exact (hc _).2.1
      exact empty_subset _
    apply this.isClosed_iUnion
    intro b
    unfold E
    split
    · exact (hc _).1
    exact isClosed_empty
  · refine iUnion₂_subset fun j _ ↦ iUnion_subset fun b ↦ ?_
    unfold E
    split
    · assumption
    exact empty_subset _
  obtain ⟨⟨j, b⟩, hx⟩ := iUnion_eq_univ_iff.mp hcov x
  obtain ⟨n, hn⟩ := (hc ⟨j, b⟩).2.2
  have hs := hn.trans (hg (le_max_left n j))
  refine mem_iUnion.mpr ⟨max n j, mem_iUnion₂.mpr ⟨j, le_max_right n j, mem_iUnion.mpr ⟨b, ?_⟩⟩⟩
  simpa only [E, ite_eq_left hs] using hx

end TopologyByExample.SigmaLocallyFiniteNetwork
