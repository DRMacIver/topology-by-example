/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomotopyMoreLong
import all TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# The long line has no H-space multiplication

Homotopies of the identity preserve unboundedness on every final segment.
Taking the two arguments of a hypothetical multiplication to opposite
ends forces a failure of continuity already on a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample
namespace LongLineMultiplication

variable {A : Type*} [ConditionallyCompleteLinearOrder A] [TopologicalSpace A]
    [OrderTopology A] [NoMaxOrder A]

/-- On an ordered space where countable sets are bounded above, a self-map
homotopic to the identity is unbounded on every final segment. -/
theorem unbounded (hb : ∀ S : Set A, S.Countable → BddAbove S)
    {f : C(A, A)} (hf : f.Homotopic (ContinuousMap.id A)) (a b : A) :
    ∃ x ≥ a, b ≤ f x := by
  by_contra! h
  obtain ⟨F⟩ := hf.symm
  obtain ⟨D, hd, ht⟩ := exists_countable_dense I
  let L (t : I) (b : A) := {x : A | F (t,x) ≤ b}
  have hc (t b) : IsClosed (L t b) :=
    isClosed_le (F.continuous.comp (continuous_const.prodMk continuous_id)) continuous_const
  let T := {t ∈ D | ∃ b, ¬ BddAbove (L t b)}
  have : Countable T := (hd.mono (show T ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose u hu using fun t : T ↦ t.property.2
  obtain ⟨c, hc'⟩ := hb _ ((countable_range u).insert (max a b))
  obtain ⟨d, hcd⟩ := exists_gt c
  obtain ⟨e, hde⟩ := exists_gt d
  have : Countable (D \ T : Set I) := (hd.mono sdiff_subset).to_subtype
  have hu' (t : (D \ T : Set I)) : BddAbove (L t e) := by
    by_contra h
    exact t.property.2 ⟨t.property.1, e, h⟩
  choose r hr using hu'
  obtain ⟨m, hm⟩ := hb _ ((countable_range r).insert e)
  obtain ⟨n, hmn⟩ := exists_gt m
  obtain ⟨x, hx, he⟩ := HomotopyMore.meet hb (fun t : T ↦ L t (u t)) (fun _ ↦ hc _ _) hu n
  have hmx := hmn.trans_le hx
  have hdx := hde.le.trans ((hm (.inl rfl)).trans hmx.le)
  have hab : max a b ≤ c := hc' (.inl rfl)
  have hf' : Continuous fun t ↦ F (t,x) :=
    F.continuous.comp (continuous_id.prodMk continuous_const)
  have hs : D ⊆ (fun t ↦ F (t,x)) ⁻¹' (Ioo c e)ᶜ := by
    intro t ht ht'
    change F (t,x) ∈ Ioo c e at ht'
    by_cases hk : t ∈ T
    · exact ht'.1.not_ge (le_trans (he ⟨t, hk⟩) (hc' (.inr (mem_range_self _))))
    exact hmx.not_ge (le_trans (hr ⟨t, ht, hk⟩ ht'.2.le) (hm (.inr (mem_range_self _))))
  have hw : d ∈ Icc (F (1,x)) (F (0,x)) := by
    rw [show F (1,x) = f x from F.map_one_left x, show F (0,x) = x from F.map_zero_left x]
    have hd := hab.trans hcd.le
    exact ⟨(h x ((le_max_left _ _).trans (hd.trans hdx))).le.trans
      ((le_max_right _ _).trans hd), hdx⟩
  obtain ⟨t, rt⟩ := intermediate_value_univ 1 0 hf' hw
  exact closure_minimal hs (isOpen_Ioo.isClosed_compl.preimage hf') (ht t)
    (show F (t,x) ∈ Ioo c e by rw [show F (t,x) = d from rt]; exact ⟨hcd, hde⟩)

/-- No path connected, conditionally complete line without endpoints
in which every countable set is bounded admits an H-space structure. -/
theorem obstruction [NoMinOrder A] [h : PathPreconnectedSpace A]
    (hb : ∀ S : Set A, S.Countable → BddAbove S ∧ BddBelow S) :
    ¬AdmitsHSpaceStructure A := by
  rintro ⟨⟨H⟩⟩
  let m := H.hmul
  let r (y : A) := m.comp ((ContinuousMap.id A).prodMk (ContinuousMap.const A y))
  let l (x : A) := m.comp ((ContinuousMap.const A x).prodMk (ContinuousMap.id A))
  have hr (y : A) : (r y).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined y H.e
    have hp : (r y).Homotopic (r H.e) := ⟨{
      toFun z := m (z.2, p z.1)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.hmulE.toHomotopy⟩
  have hl (x : A) : (l x).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined x H.e
    have hp : (l x).Homotopic (l H.e) := ⟨{
      toFun z := m (p z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.eHmul.toHomotopy⟩
  let a := H.e
  obtain ⟨b, hab⟩ := exists_gt a
  have step (z : A × A) : ∃ w : A × A,
      z.1 ≤ w.1 ∧ w.2 ≤ z.2 ∧ b ≤ m (w.1, z.2) ∧ m w ≤ a := by
    obtain ⟨x, hx, hbx⟩ := unbounded (fun S hs ↦ (hb S hs).1) (hr z.2) z.1 b
    obtain ⟨y, hy, hay⟩ := unbounded (A := Aᵒᵈ) (fun S hs ↦ (hb S hs).2)
      (f := l x) (hl x) z.2 a
    exact ⟨(x,y), hx, hy, hbx, hay⟩
  choose next hn using step
  let z : ℕ → A × A := Nat.rec (a,a) (fun _ w ↦ next w)
  let x := fun n ↦ (z n).1
  let y := fun n ↦ (z n).2
  have hx : Monotone x := monotone_nat_of_le_succ fun n ↦ (hn (z n)).1
  have hy : Antitone y := antitone_nat_of_succ_le fun n ↦ (hn (z n)).2.1
  have tx := tendsto_atTop_ciSup hx (hb _ (countable_range x)).1
  have ty := tendsto_atTop_ciInf hy (hb _ (countable_range y)).2
  have tx' := tx.comp (tendsto_add_atTop_nat 1)
  have ty' := ty.comp (tendsto_add_atTop_nat 1)
  have hu := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty)
  have hv := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty')
  exact hab.not_ge ((ge_of_tendsto hu (Eventually.of_forall fun n ↦ (hn (z n)).2.2.1)).trans
    (le_of_tendsto hv (Eventually.of_forall fun n ↦ (hn (z n)).2.2.2)))

/-- The two-sided long line does not admit an H-space structure. -/
theorem not_hspace : ¬AdmitsHSpaceStructure LongLine :=
  obstruction (fun _ ↦ LongLine.bddAbove_bddBelow_of_countable)

/-- The long line is weakly contractible since each compact set lies in an arc. -/
theorem weak : LocalHomotopy.WeakContractible LongLine := by
  apply LocalHomotopy.weakContractible_of_compact_subsets
  intro K hk
  obtain ⟨a, ha⟩ := hk.bddBelow
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨u, hu, hv⟩ := exists_ge_ge a b
  obtain ⟨c, hc⟩ := exists_gt u
  obtain ⟨e⟩ := LongLine.nonempty_homeomorph_Icc (hu.trans_lt hc)
  exact ⟨Icc a c, fun _ hz ↦ ⟨ha hz, (hb hz).trans (hv.trans hc.le)⟩,
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end LongLineMultiplication

end TopologyByExample
