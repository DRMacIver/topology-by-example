/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Space
public import TopologyByExample.Forcing.EfimovTree.Principle

/-!
# A sub-Ostaszewski space from the tree splitting principle

Let `S` be a cohesive system and `x` a branch. The sides at the restrictions of `x` of a branch
which first differs from `x` at `d` depend only on `d`. They give a point `trace S x d` of a product
of discrete spaces, and so a topology on the countable ordinals. With the sides of `x` itself added,
these points form a continuous image of the compact space of the system. So the topology is locally
compact. We show that it is sub-Ostaszewski and countably compact.

A set of ordinals in which `x` is not a limit is contained in a compact set. As some node of `x`
separates infinitely many terms of each sequence from `x`, the topology is countably compact.

Let `A` be an uncountable set of ordinals, and suppose that uncountably many ordinals are not in its
closure. Choose for each `u` a branch `z u` which leaves `x` at an ordinal above `u` outside the
closure, and a branch `w u` which leaves `x` at a member of `A` above `u`. These branches have the
same restriction to `u`. As the system is cohesive, some neighbourhood of `z u` which misses all
branches leaving `x` in `A` contains some `w v`, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System} {x : Branch} {a d : OmegaOne}

/-- The sides of a point at the restrictions of `x`. -/
private def sidesAt (S : System) (x : Branch) (y : S.Space) : OmegaOne → Bool :=
  fun b ↦ S.side x b y

private theorem continuous_sidesAt : Continuous (sidesAt S x) :=
  continuous_pi fun b ↦ continuous_discrete_rng.mpr fun v ↦ (isClopen_side x b v).isOpen

/-- A branch which first differs from `x` at `d`. -/
private def leave (x : Branch) (d : OmegaOne) : Branch :=
  open Classical in fun b ↦ if b = d then !x b else x b

private theorem isDiff_leave (x : Branch) (d : OmegaOne) : IsDiff x (leave x d) d := by
  refine ⟨fun b hb ↦ ?_, ?_⟩ <;> simp [leave, *, ne_of_lt]

/-- The sides at the restrictions of `x` of the branches which first differ from `x` at `d`. -/
private def trace (S : System) (x : Branch) (d : OmegaOne) : OmegaOne → Bool :=
  sidesAt S x (leave x d)

private theorem sidesAt_eq_trace {y : S.Space} (h : IsDiff x y d) :
    sidesAt S x y = trace S x d := by
  ext b : 1
  change S.side x b y = S.side x b (leave x d)
  have h' := isDiff_leave x d
  rcases lt_trichotomy b d with hb | rfl | hb
  · rw [side_of_agree (h.1.mono hb.le), side_of_agree (h'.1.mono hb.le), ← h.1 b hb, h'.1 b hb]
  · rw [side_of_agree h.1, side_of_agree h'.1, Bool.eq_not_of_ne h.2.symm,
      Bool.eq_not_of_ne h'.2.symm]
  · rw [side_of_isDiff h hb, side_of_isDiff h' hb]

private theorem trace_self (d : OmegaOne) : trace S x d d ≠ x d :=
  side_ne_of_isDiff (isDiff_leave x d)

private theorem trace_of_lt (h : a < d) : trace S x d a = x a := by
  change S.side x a (leave x d) = x a
  rw [side_of_agree ((isDiff_leave x d).1.mono h.le), (isDiff_leave x d).1 a h]

private theorem trace_injective : Function.Injective (trace S x) := by
  intro c d h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hcd | hcd
  · exact trace_self (S := S) c ((congrFun h c).trans (trace_of_lt hcd))
  · exact trace_self (S := S) d ((congrFun h d).symm.trans (trace_of_lt hcd))

private theorem leave_injective : Function.Injective (leave x) := fun c d h ↦
  (isDiff_leave x c).unique (h ▸ isDiff_leave x d)

/-- With the sides of `x` added, the traces form the image of the space. -/
private theorem range_trace : range (trace S x) = range (sidesAt S x) \ {x} := by
  ext p
  constructor
  · rintro ⟨d, rfl⟩
    exact ⟨⟨_, rfl⟩, fun h ↦ trace_self (S := S) d (congrFun h d)⟩
  · rintro ⟨⟨y, rfl⟩, hy⟩
    by_cases h : x = y
    · exact (hy (funext fun b ↦ h ▸ side_self x b)).elim
    · obtain ⟨b, hb⟩ := Function.ne_iff.mp h
      obtain ⟨d, -, hd⟩ := exists_isDiff_of_ne hb
      exact ⟨d, (sidesAt_eq_trace hd).symm⟩

private theorem isCompact_range_sidesAt : IsCompact (range (sidesAt S x)) :=
  isCompact_range continuous_sidesAt

/-- The set of the ordinals whose branches are separated from `x` by a given node. -/
private theorem image_compl (a : OmegaOne) :
    trace S x '' {d | trace S x d a ≠ x a} = range (sidesAt S x) ∩ {p | p a ≠ x a} := by
  ext p
  constructor
  · rintro ⟨d, hd, rfl⟩
    exact ⟨⟨_, rfl⟩, hd⟩
  · rintro ⟨hp, hpa⟩
    obtain ⟨d, rfl⟩ : p ∈ range (trace S x) :=
      range_trace ▸ ⟨hp, fun h ↦ hpa (congrFun h a)⟩
    exact ⟨d, hpa, rfl⟩

/-- **The space of a branch.** -/
theorem IsCohesive.existsCountablyCompactSubOstaszewskiSpace (hS : IsCohesive S) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  let x : Branch := fun _ ↦ false
  let _ : TopologicalSpace OmegaOne := .induced (trace S x) inferInstance
  have hind : IsInducing (trace S x) := ⟨rfl⟩
  have hemb : IsEmbedding (trace S x) := ⟨hind, trace_injective⟩
  have hcomp (a : OmegaOne) : IsCompact {d | trace S x d a ≠ x a} := by
    rw [hind.isCompact_iff, image_compl]
    have h : IsClosed ((fun p : OmegaOne → Bool ↦ p a) ⁻¹' {v | v ≠ x a}) :=
      (isClosed_discrete _).preimage (continuous_apply a)
    exact isCompact_range_sidesAt.inter_right h
  have hopen (a : OmegaOne) : IsOpen {d | trace S x d a ≠ x a} :=
    (isOpen_discrete {v : Bool | v ≠ x a}).preimage
      ((continuous_apply a).comp hind.continuous)
  have hun (Y : Set OmegaOne) (hY : ¬ Y.Countable) (u : OmegaOne) : ∃ y ∈ Y, u ≤ y := by
    by_contra! h
    exact hY ((countable_Iio u).mono fun y hy ↦ h y hy)
  obtain ⟨x₀, -⟩ := exists_forall_lt countable_empty
  refine ⟨OmegaOne, inferInstance, inferInstance, ⟨inferInstance, ?_, countable_Iio, fun a ↦ ?_,
    hemb.t2Space, ?_, fun A hA ↦ ?_⟩, ?_⟩
  · refine not_countable_iff.mp fun _ ↦ ?_
    obtain ⟨b, hb⟩ := exists_forall_lt (countable_univ (α := OmegaOne))
    exact (hb b (mem_univ _)).false
  · have : Iio a = ⋃ b ∈ Iio a, {d | trace S x d b ≠ x b} := by
      ext d
      simp only [mem_iUnion₂, exists_prop]
      refine ⟨fun hd ↦ ⟨d, hd, trace_self d⟩, fun ⟨b, hb, hd⟩ ↦ ?_⟩
      exact (not_lt.mp fun h ↦ hd (trace_of_lt h)).trans_lt hb
    rw [this]
    exact isOpen_biUnion fun b _ ↦ hopen b
  · refine hind.locallyCompactSpace ?_
    rw [range_trace, Set.sdiff_eq]
    exact isCompact_range_sidesAt.isClosed.isLocallyClosed.inter
      isClosed_singleton.isOpen_compl.isLocallyClosed
  · by_contra hB
    choose b hb hbu using hun _ hB
    choose w hw hwu using hun _ hA
    have hnhds (u : OmegaOne) : ∃ O : Set (OmegaOne → Bool), IsOpen O ∧
        trace S x (b u) ∈ O ∧ ∀ c ∈ A, trace S x c ∉ O := by
      obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (isClosed_closure (s := A)).isOpen_compl
      refine ⟨O, hO, (he ▸ hb u : b u ∈ trace S x ⁻¹' O), fun c hc h ↦ ?_⟩
      exact (he ▸ h : c ∈ (closure A)ᶜ) (subset_closure hc)
    choose O hO hbO hAO using hnhds
    choose F hF using fun u ↦ exists_hood_subset (S := S) (y := leave x (b u))
      (((hO u).preimage continuous_sidesAt).mem_nhds (hbO u))
    obtain ⟨u, v, -, hv⟩ := hS.earlier (fun u ↦ leave x (b u)) (fun u ↦ leave x (w u)) F
      (fun u ↦ ((isDiff_leave x _).1.mono (hbu u)).symm.trans ((isDiff_leave x _).1.mono (hwu u)))
      fun y ↦ by
        by_cases hy : ∃ d, leave x d = y
        · obtain ⟨d, rfl⟩ := hy
          obtain ⟨c, hc⟩ := exists_gt' d
          exact ⟨c, fun v hv h ↦ ((hc.trans_le hv).trans_le (hwu v)).ne' (leave_injective h)⟩
        · exact ⟨x₀, fun v _ h ↦ hy ⟨_, h⟩⟩
    exact hAO u (w v) (hw v) (hF u hv)
  · refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun f _ ↦ ?_⟩
    obtain ⟨a, ha⟩ := hS.separate x (fun n ↦ leave x (f n)) fun n h ↦
      (isDiff_leave x (f n)).2 (congrFun h _).symm
    obtain ⟨d, -, hd⟩ := (hcomp a).exists_mapClusterPt_of_frequently (f := f) ha
    exact ⟨d, mem_univ d, hd⟩

/-- **The tree splitting principle** gives a countably compact sub-Ostaszewski space. -/
theorem TreeSplitting.existsCountablyCompactSubOstaszewskiSpace (h : TreeSplitting) :
    ExistsCountablyCompactSubOstaszewskiSpace :=
  let ⟨_, hS⟩ := h
  hS.existsCountablyCompactSubOstaszewskiSpace

end TopologyByExample.EfimovTree
