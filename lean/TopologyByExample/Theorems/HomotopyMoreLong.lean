/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Gao
public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Spaces.LongLine

/-!
# Long spaces and a branching prefix order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A loop in a simply connected subspace contracts in the whole space. -/
theorem inside {s : Set X} {x : X} (p : Path x x) (hc : ContractibleSpace s)
    (hs : ∀ t, p t ∈ s) : p.Homotopic (.refl x) := by
  obtain ⟨F, _⟩ := (isSimplyConnected_iff_exists_homotopy_refl_forall_mem.mp
    (show IsSimplyConnected s from inferInstanceAs (SimplyConnectedSpace s))).2 x p hs
  exact ⟨F⟩

open Gao in
/-- A loop sees only words with a common prefix. -/
theorem gaoSimple : SimplyConnectedSpace Gao.Space := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  obtain ⟨k, hk⟩ := (isCompact_iff_bddBelow _).mp (isCompact_range p.continuous)
  obtain ⟨a, ha⟩ := (ones x).finite_toSet.bddBelow
  let b := min (min (k-1) (a-1)) 0
  let z := zero b (min_le_right _ _)
  let S := insert z (range p)
  have hz : HasFocalPoint S := by
    refine ⟨⟨⟨z, mem_insert _ _⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    apply specializes_iff_prefix.mpr
    rcases y with ⟨y, rfl | hy⟩
    · exact Prefix.refl _
    have hy' : k ≤ length y := hk (mem_image_of_mem _ hy)
    obtain ⟨q, hq⟩ := (isPathConnected_range p.continuous).joinedIn x
      ⟨0, p.source⟩ y hy
    have he := label_eq_endpoints q (k := k) (fun t ↦ hk (mem_image_of_mem _ (hq t)))
    change Prefix z y
    refine ⟨show b ≤ length y by unfold b; omega, fun i hi ↦ ?_⟩
    change i ≤ b at hi
    have hi' : i < k := by unfold b at hi; omega
    have hm : i ∉ ones y := by
      intro h
      have hs : i ∈ label k y := Finset.mem_filter.mpr ⟨h, hi'⟩
      rw [← he] at hs
      have hx : a ≤ i := ha (Finset.mem_filter.mp hs).1
      unfold b at hi
      omega
    simpa [z, ones, zero] using (show i ∉ y.val.2 from hm)
  exact inside (s := S) p HasFocalPoint.contractible (fun t ↦ .inr (mem_range_self t))

section Order
variable {A : Type*} [ConditionallyCompleteLinearOrder A] [TopologicalSpace A]
    [OrderTopology A] [NoMaxOrder A]
    (hb : ∀ S : Set A, S.Countable → BddAbove S)

omit [NoMaxOrder A] in
include hb in
private theorem meet {ι : Type*} [Countable ι] (C : ι → Set A) (hc : ∀ i, IsClosed (C i))
    (hu : ∀ i, ¬ BddAbove (C i)) (a : A) : ∃ x ≥ a, ∀ i, x ∈ C i := by
  choose f hf hlt using fun i ↦ not_bddAbove_iff.mp (hu i)
  choose g hg using fun x ↦ hb _ ((countable_range (fun i ↦ f i x)).insert x)
  let s : ℕ → A := Nat.rec a (fun _ x ↦ g x)
  have h := isLUB_csSup (range_nonempty s) (hb _ (countable_range s))
  refine ⟨_, h.1 (mem_range_self 0), fun i ↦ ?_⟩
  have h' : IsLUB (range (f i ∘ s)) (sSup (range s)) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (hg (s n) (.inr (mem_range_self i))).trans (h.1 (mem_range_self (n+1)))
    · intro b hb
      refine h.2 ?_
      rintro _ ⟨n, rfl⟩
      exact (hlt i (s n)).le.trans (hb (mem_range_self n))
  exact closure_minimal (range_subset_iff.mpr fun n ↦ hf i (s n)) (hc i)
    (h'.mem_closure (range_nonempty _))

include hb in
private theorem long_not : ¬ContractibleSpace A := by
  intro h
  obtain ⟨a, ⟨F⟩⟩ := id_nullhomotopic A
  obtain ⟨D, hd, ht⟩ := exists_countable_dense I
  let L (t : I) (b : A) := {x : A | F (t,x) ≤ b}
  have hc (t b) : IsClosed (L t b) :=
    isClosed_le (F.continuous.comp (continuous_const.prodMk continuous_id)) continuous_const
  let T := {t ∈ D | ∃ b, ¬ BddAbove (L t b)}
  have : Countable T := (hd.mono (show T ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose b hu using fun t : T ↦ t.property.2
  obtain ⟨c, hc'⟩ := hb _ ((countable_range b).insert a)
  obtain ⟨d, hcd⟩ := exists_gt c
  obtain ⟨e, hde⟩ := exists_gt d
  have : Countable (D \ T : Set I) := (hd.mono sdiff_subset).to_subtype
  have hu' (t : (D \ T : Set I)) : BddAbove (L t e) := by
    by_contra h
    exact t.property.2 ⟨t.property.1, e, h⟩
  choose r hr using hu'
  obtain ⟨m, hm⟩ := hb _ ((countable_range r).insert e)
  obtain ⟨n, hmn⟩ := exists_gt m
  obtain ⟨x, hx, he⟩ := meet hb (fun t : T ↦ L t (b t)) (fun _ ↦ hc _ _) hu n
  have hmx := hmn.trans_le hx
  have hf : Continuous fun t ↦ F (t,x) :=
    F.continuous.comp (continuous_id.prodMk continuous_const)
  have hs : D ⊆ (fun t ↦ F (t,x)) ⁻¹' (Ioo c e)ᶜ := by
    intro t ht h
    change F (t,x) ∈ Ioo c e at h
    by_cases hk : t ∈ T
    · exact h.1.not_ge (le_trans (he ⟨t, hk⟩) (hc' (.inr (mem_range_self _))))
    exact hmx.not_ge (le_trans (hr ⟨t, ht, hk⟩ h.2.le) (hm (.inr (mem_range_self _))))
  have hw : d ∈ Icc (F (1,x)) (F (0,x)) := by
    rw [show F (1,x) = a from F.map_one_left x, show F (0,x) = x from F.map_zero_left x]
    exact ⟨(hc' (.inl rfl)).trans hcd.le, hde.le.trans ((hm (.inl rfl)).trans hmx.le)⟩
  obtain ⟨t, rt⟩ := intermediate_value_univ 1 0 hf hw
  exact closure_minimal hs (isOpen_Ioo.isClosed_compl.preimage hf) (ht t)
    (show F (t,x) ∈ Ioo c e by rw [show F (t,x) = d from rt]; exact ⟨hcd, hde⟩)

end Order

/-- The long ray cannot be contracted. -/
theorem longRay : ¬ContractibleSpace LongRay :=
  long_not (fun _ ↦ LongRay.bddAbove_of_countable)

/-- The same obstruction on the open long ray. -/
theorem openRay : ¬ContractibleSpace OpenLongRay :=
  long_not (fun _ ↦ OpenLongRay.bddAbove_of_countable)

/-- The same obstruction on the long line. -/
theorem longLine : ¬ContractibleSpace LongLine :=
  long_not (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).1)

private theorem arc {X : Type*} [TopologicalSpace X] (e : X ≃ₜ I) : ContractibleSpace X :=
  e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)

/-- Every loop lies in a closed arc. -/
theorem openRaySimple : SimplyConnectedSpace OpenLongRay := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  obtain ⟨a, ha⟩ := (isCompact_range p.continuous).bddBelow
  obtain ⟨b, hb⟩ := (isCompact_range p.continuous).bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨D, hd, ht⟩ := OpenLongRay.exists_countable_dense_Iic c
  obtain ⟨e⟩ := nonempty_homeomorph_Icc_of_countable_dense
    (show a < c from lt_of_le_of_lt ((ha (mem_range_self 0)).trans (hb (mem_range_self 0))) hc)
    hd (fun x y _ ↦ ht x y)
  exact inside p (arc e) fun t ↦ ⟨ha (mem_range_self t), (hb (mem_range_self t)).trans hc.le⟩

/-- On the long ray a loop is contained in a compact initial interval. -/
theorem longRaySimple : SimplyConnectedSpace LongRay := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance, PathPreconnectedSpace.joined⟩,
    fun x p ↦ ?_⟩
  obtain ⟨b, hb⟩ := (isCompact_range p.continuous).bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (bot_le.trans_lt hc)
  exact inside p (arc e) fun t ↦ ⟨bot_le, (hb (mem_range_self t)).trans hc.le⟩

end TopologyByExample.HomotopyMore
