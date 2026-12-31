/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpace
public import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.Separation.Regular
import Mathlib.Order.Filter.Finite

/-!
# Countably supported ultrafilters on normal Δ-spaces

A nonconvergent ultrafilter containing a countable set has a countable
open cover outside it. Otherwise normality and the Δ property give a
countably complete ultrafilter containing every closed set whose every
open neighbourhood lies in the original ultrafilter. For the chosen open
neighbourhoods of points, their traces on the countable support would
then be constant on a large set, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

/-- A closed set whose every open neighbourhood belongs to the filter. -/
private def Near (p : Ultrafilter X) (F : Set X) : Prop :=
  IsClosed F ∧ ∀ U, IsOpen U → F ⊆ U → U ∈ p

/-- Normality allows the intersection of two such closed sets. -/
private theorem near_inter [NormalSpace X] {p : Ultrafilter X} {F G : Set X}
    (hf : Near p F) (hg : Near p G) : Near p (F ∩ G) := by
  refine ⟨hf.1.inter hg.1, fun U hu hs ↦ ?_⟩
  have hd : Disjoint (F \ U) (G \ U) :=
    disjoint_left.mpr fun _ ha hb ↦ ha.2 (hs ⟨ha.1, hb.1⟩)
  obtain ⟨V, W, hv, hw, hfv, hgw, hvw⟩ :=
    normal_separation (hf.1.sdiff hu) (hg.1.sdiff hu) hd
  have hpv : U ∪ V ∈ p := hf.2 _ (hu.union hv) fun _ hy ↦
    or_iff_not_imp_left.mpr fun hn ↦ hfv ⟨hy, hn⟩
  have hpw : U ∪ W ∈ p := hg.2 _ (hu.union hw) fun _ hy ↦
    or_iff_not_imp_left.mpr fun hn ↦ hgw ⟨hy, hn⟩
  refine mem_of_superset (inter_mem hpv hpw) fun _ hy ↦ ?_
  by_contra hn
  exact disjoint_left.mp hvw (hy.1.resolve_left hn) (hy.2.resolve_left hn)

/-- Extend the closed sets near the first ultrafilter to another ultrafilter. -/
private theorem extend_near [NormalSpace X] (p : Ultrafilter X) :
    ∃ q : Ultrafilter X, ∀ F, Near p F → F ∈ q := by
  let l : Filter X := {
    sets := {S | ∃ F, Near p F ∧ F ⊆ S}
    univ_sets := ⟨univ, ⟨isClosed_univ, fun _ _ hs ↦ mem_of_superset univ_mem hs⟩, Subset.rfl⟩
    sets_of_superset := fun ⟨F, hf, hs⟩ h ↦ ⟨F, hf, hs.trans h⟩
    inter_sets := fun ⟨F, hf, hs⟩ ⟨G, hg, ht⟩ ↦
      ⟨F ∩ G, near_inter hf hg, inter_subset_inter hs ht⟩ }
  have : l.NeBot := by
    refine ⟨fun he ↦ ?_⟩
    obtain ⟨F, hf, hs⟩ := (show ∃ F, Near p F ∧ F ⊆ ∅ from empty_mem_iff_bot.mpr he)
    exact empty_notMem (p : Filter X) (hf.2 _ isOpen_empty hs)
  exact ⟨Ultrafilter.of l, fun F hf ↦ Ultrafilter.of_le l
    (show F ∈ l from ⟨F, hf, Subset.rfl⟩)⟩

/-- If the desired open cover fails, the extending ultrafilter is closed
under countable intersections. -/
private theorem all_inter (h : DeltaSetSpace X) {p q : Ultrafilter X}
    (hq : ∀ F, Near p F → F ∈ q)
    (hn : ¬ ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ p) ∧ (⋃ n, U n) = univ)
    {S : ℕ → Set X} (hs : ∀ n, S n ∈ q) : (⋂ n, S n) ∈ q := by
  by_contra hnot
  let H (n : ℕ) := (⋂ i ∈ Iic n, S i) ∩ (⋂ i, S i)ᶜ
  have hm : Antitone H := fun _ _ hle ↦ inter_subset_inter
    (biInter_subset_biInter_left (Iic_subset_Iic.mpr hle)) Subset.rfl
  have he : (⋂ n, H n) = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy ↦ (mem_iInter.mp hy 0).2 ?_
    exact mem_iInter.mpr fun n ↦ mem_iInter₂.mp (mem_iInter.mp hy n).1 n self_mem_Iic
  obtain ⟨V, hv, hV⟩ := h H hm he
  have hu (n : ℕ) : ∃ U, IsOpen U ∧ (V n)ᶜ ⊆ U ∧ U ∉ p := by
    by_contra! hbad
    have hqv := hq _ ⟨(hv n).1.isClosed_compl, hbad⟩
    have hqH : H n ∈ q := inter_mem ((biInter_mem (finite_Iic n)).mpr fun i _ ↦ hs i)
      (Ultrafilter.compl_mem_iff_notMem.mpr hnot)
    exact Ultrafilter.compl_mem_iff_notMem.mp hqv (mem_of_superset hqH (hv n).2)
  choose U ho hu' hp using hu
  refine hn ⟨U, fun n ↦ ⟨ho n, hp n⟩, eq_univ_of_forall fun y ↦ ?_⟩
  have : y ∉ ⋂ n, V n := by rw [hV]; exact notMem_empty _
  obtain ⟨n, hny⟩ := not_forall.mp (mt mem_iInter.mpr this)
  exact mem_iUnion.mpr ⟨n, hu' n hny⟩

/-- A countably supported ultrafilter with no limit in a normal Δ-space
admits a countable open cover by sets outside the ultrafilter. -/
theorem open_cover_of_no_limit [NormalSpace X] (h : DeltaSetSpace X) (p : Ultrafilter X)
    {C : Set X} (hc : C.Countable) (hpc : C ∈ p)
    (hp : ∀ y, ¬(p : Filter X) ≤ 𝓝 y) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ p) ∧ (⋃ n, U n) = univ := by
  classical
  by_contra hn
  obtain ⟨q, hq⟩ := extend_near p
  have aux (y : X) : ∃ U, y ∈ U ∧ IsOpen U ∧ U ∉ p := by
    have hy := hp y
    rw [le_nhds_iff] at hy
    push Not at hy
    exact hy
  choose U hy ho hu using aux
  have := hc.to_subtype
  have : Nonempty C := (Filter.nonempty_of_mem (show C ∈ (p : Filter X) from hpc)).to_subtype
  obtain ⟨c, hc'⟩ := exists_surjective_nat C
  let S (n : ℕ) := {y | (c n).val ∈ U y}
  let T (n : ℕ) := if S n ∈ q then S n else (S n)ᶜ
  have ht (n) : T n ∈ q := by
    unfold T
    split
    · assumption
    exact Ultrafilter.compl_mem_iff_notMem.mpr ‹S n ∉ q›
  let E := ⋂ n, T n
  have he : E ∈ q := all_inter h hq hn ht
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem (show E ∈ (q : Filter X) from he)
  let W := ⋃ y ∈ E, U y
  have hw : IsOpen W := isOpen_biUnion fun y _ ↦ ho y
  have hwp : W ∉ p := by
    intro hm
    refine hu z (mem_of_superset (inter_mem hm hpc) fun w hwc ↦ ?_)
    obtain ⟨y, hey, hwy⟩ := mem_iUnion₂.mp hwc.1
    obtain ⟨n, hn'⟩ := hc' ⟨w, hwc.2⟩
    have hw' : (c n).val = w := congrArg Subtype.val hn'
    have hsy : y ∈ S n := by change (c n).val ∈ U y; rwa [hw']
    have hsz : z ∈ S n := by
      have hty := mem_iInter.mp hey n
      have htz := mem_iInter.mp hz n
      by_cases hsn : S n ∈ q
      · rwa [show T n = S n from ite_eq_left hsn] at htz
      rw [show T n = (S n)ᶜ from ite_eq_right hsn] at hty
      exact (hty hsy).elim
    change (c n).val ∈ U z at hsz
    rwa [hw'] at hsz
  have hpn : Wᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hwp
  have hqn : Wᶜ ∈ q := hq _ ⟨hw.isClosed_compl, fun _ _ hs ↦ mem_of_superset hpn hs⟩
  exact Ultrafilter.compl_mem_iff_notMem.mp hqn (mem_of_superset he fun y hey ↦
    mem_iUnion₂.mpr ⟨y, hey, hy y⟩)

end TopologyByExample.DeltaSetSpace
