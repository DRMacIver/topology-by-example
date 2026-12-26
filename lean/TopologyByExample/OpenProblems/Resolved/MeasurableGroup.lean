/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalUltrafilter
public import TopologyByExample.OpenProblems.Resolved.SubgroupTopology
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Topology.GDelta.Basic

/-!
# The Boolean group of a normal ultrafilter

Let `U` be a normal ultrafilter on a linear order `I`. The Boolean group with basis `I` has a group
topology in which the vectors with support in `A`, for `A` in `U`, are a base at zero. This group is
extremally disconnected (O. Sipacheva, arXiv:2104.11822) and it is a P-space. The least element
of the support of a vector is a locally constant function outside of zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MeasurableGroup

open NormalUltrafilter

variable {I : Type} [LinearOrder I]

/-- The Boolean group with basis `I`, to be given the topology of the ultrafilter. -/
def Gr (_U : Ultrafilter I) : Type := I →₀ ZMod 2

variable {U : Ultrafilter I}

noncomputable instance : AddCommGroup (Gr U) := inferInstanceAs (AddCommGroup (I →₀ ZMod 2))

/-- The support of an element. -/
def supp (g : Gr U) : Finset I := Finsupp.support g

/-- The coefficients of an element. -/
def cf (g : Gr U) (i : I) : ZMod 2 := (show I →₀ ZMod 2 from g) i

omit [LinearOrder I] in
theorem mem_supp {g : Gr U} {i : I} : i ∈ supp g ↔ cf g i ≠ 0 := Finsupp.mem_support_iff

omit [LinearOrder I] in
theorem cf_add (g h : Gr U) (i : I) : cf (g + h) i = cf g i + cf h i := rfl

/-- The basis vectors. -/
noncomputable def e (U : Ultrafilter I) (i : I) : Gr U := Finsupp.single i (1 : ZMod 2)

/-- The vectors with support in `A`. -/
def Sub (U : Ultrafilter I) (A : Set I) : AddSubgroup (Gr U) where
  carrier := {g | (supp g : Set I) ⊆ A}
  zero_mem' := by
    intro i hi
    exact (Finsupp.mem_support_iff.1 hi rfl).elim
  add_mem' {g h} hg hh i hi := by
    classical
    rcases Finset.mem_union.1 (Finsupp.support_add hi) with h | h
    · exact hg h
    · exact hh h
  neg_mem' {g} hg i hi := hg ((Finsupp.support_neg g).subset hi)

noncomputable instance : TopologicalSpace (Gr U) :=
  SubgroupTopology.topology {W | ∃ A ∈ U, W = Sub U A}

instance : IsTopologicalAddGroup (Gr U) := SubgroupTopology.isTopologicalAddGroup _

theorem mem_nhds_zero {O : Set (Gr U)} :
    O ∈ 𝓝 (0 : Gr U) ↔ ∃ A ∈ U, (Sub U A : Set (Gr U)) ⊆ O := by
  refine (SubgroupTopology.mem_nhds_zero _).trans ⟨?_, ?_⟩
  · rintro ⟨F, hF, hFs, h⟩
    choose! A hA hAF using fun W (hW : W ∈ F) ↦ hFs hW
    refine ⟨⋂ W ∈ F, A W, (biInter_mem hF).2 hA, fun g hg ↦ h ?_⟩
    refine AddSubgroup.mem_sInf.2 fun W hW ↦ ?_
    rw [hAF W hW]
    exact hg.trans (biInter_subset_of_mem hW)
  · rintro ⟨A, hA, h⟩
    refine ⟨{Sub U A}, finite_singleton _, ?_, by rwa [sInf_singleton]⟩
    rintro _ rfl
    exact ⟨A, hA, rfl⟩

theorem mem_nhds {g : Gr U} {O : Set (Gr U)} :
    O ∈ 𝓝 g ↔ ∃ A ∈ U, ∀ h ∈ Sub U A, g + h ∈ O := by
  rw [SubgroupTopology.mem_nhds_iff_add, mem_nhds_zero]
  rfl

omit [LinearOrder I] in
theorem add_self (g : Gr U) : g + g = 0 := by
  have h : ∀ z : ZMod 2, z + z = 0 := by decide
  exact Finsupp.ext fun i ↦ h _

theorem e_mem {A : Set I} {i : I} (hi : i ∈ A) : e U i ∈ Sub U A := by
  classical
  intro j hj
  have h : j = i := Finset.mem_singleton.1 (Finsupp.support_single_subset hj)
  exact h ▸ hi

omit [LinearOrder I] in
theorem sum_supp (g : Gr U) : ∑ i ∈ supp g, e U i = g := by
  have h1 : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide
  conv_rhs => rw [← Finsupp.sum_single g]
  exact Finset.sum_congr rfl fun i hi ↦ by
    rw [h1 _ (Finsupp.mem_support_iff.1 hi)]
    rfl

/-- If `g` is in the closure of the open set `W` but not in `W`, so is `g + e i` for almost
all `i`. -/
theorem eventually_mem_closure (hU : IsNormal U) {W : Set (Gr U)} {g : Gr U}
    (hg : g ∈ closure W) (hgW : g ∉ W) : ∀ᶠ i in U, g + e U i ∈ closure W := by
  classical
  by_contra hcon
  have hA : ∀ᶠ i in U, g + e U i ∉ closure W := Ultrafilter.eventually_not.2 hcon
  have hC : ∀ i, ∃ C ∈ U, g + e U i ∉ closure W →
      ∀ h ∈ Sub U C, g + e U i + h ∉ W := fun i ↦ by
    by_cases h : g + e U i ∈ closure W
    · exact ⟨univ, univ_mem, fun h' ↦ absurd h h'⟩
    obtain ⟨C, hC, hCs⟩ := mem_nhds.1 (isClosed_closure.isOpen_compl.mem_nhds h)
    exact ⟨C, hC, fun _ k hk hkW ↦ hCs k hk (subset_closure hkW)⟩
  choose C hCU hC using hC
  have hdiag := hU.diagonal (A := fun F ↦ ⋂ i ∈ F, C i)
    fun F ↦ (biInter_finset_mem F).2 fun i _ ↦ hCU i
  have hnhds : (W : Set (Gr U))ᶜ ∈ 𝓝 g := by
    refine mem_nhds.2 ⟨_, hdiag.and hA, fun k hk ↦ ?_⟩
    rcases (supp k).eq_empty_or_nonempty with h0 | hne
    · have h1 : k = 0 := by rw [← sum_supp k, h0, Finset.sum_empty]
      rwa [h1, add_zero]
    · have hm := (supp k).min'_mem hne
      have h1 := Finset.add_sum_erase (supp k) (e U) hm
      rw [sum_supp] at h1
      rw [← h1, ← add_assoc]
      refine hC _ (hk hm).2 _ (AddSubgroup.sum_mem _ fun j hj ↦ e_mem ?_)
      obtain ⟨h2, h3⟩ := Finset.mem_erase.1 hj
      have h4 := (hk h3).1 {(supp k).min' hne} fun x hx ↦ by
        rw [Finset.mem_singleton.1 hx]
        exact ((supp k).min'_le _ h3).lt_of_ne' h2
      exact mem_iInter₂.1 h4 _ (Finset.mem_singleton_self _)
  obtain ⟨x, hx, hxW⟩ := mem_closure_iff_nhds.1 hg _ hnhds
  exact hx hxW

/-- The group is extremally disconnected. -/
theorem extremallyDisconnected (hU : IsNormal U) : ExtremallyDisconnected (Gr U) := by
  classical
  refine SubgroupTopology.extremallyDisconnected fun V hV h0 ↦ ?_
  by_contra hcon
  let V' : Set (Gr U) := (closure V)ᶜ
  have hV' : IsOpen V' := isClosed_closure.isOpen_compl
  have h0' : (0 : Gr U) ∈ closure V' := by
    rw [closure_compl]
    exact fun h ↦ hcon (mem_interior_iff_mem_nhds.1 h)
  have hdisj : Disjoint V V' := disjoint_compl_right.mono_left subset_closure
  let und : Gr U → Prop := fun g ↦ g ∈ closure V ∧ g ∈ closure V'
  have hstep : ∀ g, und g → ∀ᶠ i in U, und (g + e U i) := fun g hg ↦
    (eventually_mem_closure hU hg.1 fun h ↦
      (hdisj.closure_right hV).le_bot ⟨h, hg.2⟩).and
    (eventually_mem_closure hU hg.2 fun h ↦
      (hdisj.closure_left hV').le_bot ⟨hg.1, h⟩)
  have hdiag := hU.diagonal
    (A := fun F ↦ {m | und (∑ k ∈ F, e U k) → und (∑ k ∈ F, e U k + e U m)}) fun F ↦ by
      by_cases h : und (∑ k ∈ F, e U k)
      · exact mem_of_superset (hstep _ h) fun m hm _ ↦ hm
      · exact mem_of_superset univ_mem fun m _ hm ↦ absurd hm h
  have hall : ∀ F : Finset I, (∀ m ∈ F, ∀ F' : Finset I, (∀ x ∈ F', x < m) →
      und (∑ k ∈ F', e U k) → und (∑ k ∈ F', e U k + e U m)) → und (∑ k ∈ F, e U k) := by
    intro F
    induction F using Finset.induction_on_max with
    | empty => exact fun _ ↦ by simpa using And.intro h0 h0'
    | insert a s has ih =>
      intro hF
      rw [Finset.sum_insert fun h ↦ (has a h).false, add_comm]
      exact hF a (Finset.mem_insert_self a s) s has
        (ih fun m hm ↦ hF m (Finset.mem_insert_of_mem hm))
  obtain ⟨x, hx, hxV⟩ := mem_closure_iff_nhds.1 h0 _ (mem_nhds_zero.2 ⟨_, hdiag, Subset.rfl⟩)
  have h1 := hall (supp x) fun m hm ↦ hx hm
  rw [sum_supp] at h1
  exact (hdisj.closure_right hV).le_bot ⟨hxV, h1.2⟩

theorem t2Space (hU : IsNormal U) : T2Space (Gr U) := by
  refine SubgroupTopology.t2Space fun g hg ↦ ?_
  have hne : (supp g).Nonempty := Finset.ne_empty_iff_nonempty.1 fun h ↦ hg (by
    rw [← sum_supp g, h, Finset.sum_empty])
  refine ⟨_, mem_nhds_zero.2 ⟨_, hU.unbounded (hne.choose), Subset.rfl⟩, fun h ↦ ?_⟩
  exact lt_irrefl _ (h hne.choose_spec)

/-- Countable intersections of neighbourhoods are neighbourhoods. -/
theorem countableInter (hU : IsNormal U) (g : Gr U) : CountableInterFilter (𝓝 g) := by
  have := hU.countable
  refine ⟨fun S hS h ↦ ?_⟩
  choose! A hA hAS using fun s hs ↦ mem_nhds.1 (h s hs)
  exact mem_nhds.2 ⟨⋂ s ∈ S, A s, (countable_bInter_mem hS).2 hA, fun k hk s hs ↦
    hAS s hs k (hk.trans (biInter_subset_of_mem hs))⟩

/-- The least element of the support. -/
def mn (g : Gr U) : WithTop I := (supp g).min

theorem mn_zero : mn (0 : Gr U) = ⊤ := rfl

theorem mn_e (i : I) : mn (e U i) = i := by
  have h : supp (e U i) = {i} := Finsupp.support_single i one_ne_zero
  rw [mn, h, Finset.min_singleton]

theorem mn_mem {A : Set I} {g : Gr U} (hg : g ∈ Sub U A) {i : I} (hi : mn g = i) : i ∈ A :=
  hg (Finset.mem_of_min hi)

/-- The least element of the support is locally constant outside of zero. -/
theorem eventually_mn (hU : IsNormal U) {g : Gr U} (hg : g ≠ 0) : ∀ᶠ h in 𝓝 g, mn h = mn g := by
  classical
  have hne : (supp g).Nonempty := Finset.ne_empty_iff_nonempty.1 fun h ↦ hg (by
    rw [← sum_supp g, h, Finset.sum_empty])
  let m := (supp g).max' hne
  refine mem_nhds.2 ⟨_, hU.unbounded m, fun h hh ↦ ?_⟩
  have h1 : mn g = (supp g).min' hne := (Finset.coe_min' hne).symm
  have hval {i : I} (hi : i ≤ m) : cf (g + h) i = cf g i := by
    have h2 : cf h i = 0 := by_contra fun h3 ↦ (hh (mem_supp.2 h3) : m < i).not_ge hi
    rw [cf_add, h2, add_zero]
  have h2 : (supp g).min' hne ∈ supp (g + h) := by
    rw [mem_supp, hval ((supp g).min'_le_max' hne)]
    exact mem_supp.1 ((supp g).min'_mem hne)
  change mn (g + h) = mn g
  rw [h1]
  refine le_antisymm (Finset.min_le h2) (Finset.le_min fun i hi ↦ WithTop.coe_le_coe.2 ?_)
  rcases le_or_gt i m with h3 | h3
  · have h4 := mem_supp.1 hi
    rw [hval h3] at h4
    exact (supp g).min'_le _ (mem_supp.2 h4)
  · exact ((supp g).min'_le_max' hne).trans h3.le

end TopologyByExample.OpenProblems.Resolved.MeasurableGroup
