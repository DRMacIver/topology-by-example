/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Column
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Transfer

/-!
# The matrix in the generic extension

Every finite pattern, countable vertical prescription, and countable
family of accessible lists belongs to the ground model. The generic
filter meets the corresponding dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I Y w J s A B : ZFSet.{u}} {hy : Y ∈ V} {hi : I ∈ V} {G : Set ZFSet.{u}}

/-- The union of the bit graphs in a filter. -/
def matrix (hy : Y ∈ V) (G : Set ZFSet.{u}) :=
  ZFSet.sUnion (dom (genericSet (order hy) G))

theorem systems_generic (hg : IsGeneric (order hy) G) :
    Systems hy (genericSet (order hy) G) := by
  refine ⟨fun _ hp ↦ hg.subset ((mem_genericSet hg.subset).mp hp), fun _ hp _ hq ↦ ?_⟩
  obtain ⟨r, hr, hl, hr'⟩ := hg.directed ((mem_genericSet hg.subset).mp hp)
    ((mem_genericSet hg.subset).mp hq)
  exact ⟨_, (mem_genericSet hg.subset).mpr hr, hl, hr'⟩

theorem graph_generic (hg : IsGeneric (order hy) G) {p} (hp : p ∈ G) : fst p ⊆ matrix hy G :=
  (systems_generic hg).graph ((mem_genericSet hg.subset).mpr hp)

theorem meets (hg : IsGeneric (order hy) G) {R : ZFSet.{u} → Prop}
    (hd : Definable1 V R)
    (he : ∀ p ∈ (order hy).P, ∃ q, (order hy).Le q p ∧ R q) :
    ∃ q ∈ G, R q := by
  apply hg.meets_of_refinements hd
  intro p hp
  obtain ⟨q, hl, hq⟩ := he _ (hg.subset hp)
  exact ⟨q, hl.mem_left, hl, hq⟩

theorem matrix_function (hg : IsGeneric (order hy) G) :
    ZFSet.IsFunc (ZFSet.prod (aleph1In V) Y) (zfNat 2) (matrix hy G) := by
  refine ⟨(systems_generic hg).sub_graph, fun x hx ↦ ?_⟩
  obtain ⟨r, hr, y, hym, rfl⟩ := ZFSet.mem_prod.mp hx
  have hrm := trans aleph1In_mem hr
  have hyy := trans hy hym
  obtain ⟨p, hp, h⟩ := meets hg (R := fun p ↦ ZFSet.pair r y ∈ dom (fst p)) (by
    zfdef [definable_fst (V := V)]
    exact fun _ h ↦ fst_mem h)
    fun _ h ↦ coordinate h hr hym
  obtain ⟨v, hv⟩ := mem_dom.mp h
  have hgv := graph_generic hg hp hv
  exact ⟨v, hgv, fun _ hx ↦ (systems_generic hg).fn.2 _ _ _ hx hgv⟩

theorem matrix_dense (hg : IsGeneric (order hy) G) (hs : s ∈ patterns V Y) :
    ∃ r ∈ aleph1In V, Contains (matrix hy G) r s := by
  have hm := trans (patterns_mem hy) hs
  have ha := aleph1In_mem (M := V)
  obtain ⟨p, hp, r, hr, h⟩ := meets hg
    (R := fun p ↦ ∃ r ∈ aleph1In V, Contains (fst p) r s) (by
      unfold Contains
      zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
        first | exact fun _ hx ↦ fst_mem hx | exact fun _ hx ↦ snd_mem hx)
    fun _ h ↦ fresh_row h hs
  exact ⟨r, hr, fun z hz ↦ graph_generic hg hp (h z hz)⟩

theorem matrix_columns (hg : IsGeneric (order (prod_mem hi omega_mem)) G)
    (hu : ¬ IsCountableIn V I) (hj : J ∈ cntSubsetsIn V (aleph1In V))
    (hw : w ∈ funsIn V (ZFSet.prod J ZFSet.omega) (zfNat 2)) (hb : B ∈ cntSubsetsIn V I) :
    ∃ i ∈ I, i ∉ B ∧ Records (matrix (prod_mem hi omega_mem) G) i w := by
  have hjm := trans (cntSubsetsIn_mem aleph1In_mem) hj
  have hwm := trans (funsIn_mem (prod_mem hjm omega_mem) two_mem) hw
  have hbm := trans (cntSubsetsIn_mem hi) hb
  obtain ⟨p, hp, i, him, hne, h⟩ := meets hg
    (R := fun p ↦ ∃ i ∈ I, i ∉ B ∧ Records (fst p) i w) (by
      unfold Records
      zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
        first | exact fun _ hx ↦ fst_mem hx | exact fun _ hx ↦ snd_mem hx)
    fun _ h ↦ column (hi := hi) h hu hj hw hb
  exact ⟨i, him, hne, fun z hz ↦ graph_generic hg hp (h z hz)⟩

theorem matrix_lists (hg : IsGeneric (order hy) G)
    (ha : A ∈ cntSubsetsIn V (lists V (patterns V Y))) :
    ∃ E ∈ cntSubsetsIn V (aleph1In V), Valid (assignments V Y) (matrix hy G) {ZFSet.pair E A} := by
  have hm := trans (cntSubsetsIn_mem (lists_mem (patterns_mem hy))) ha
  have he := cntSubsetsIn_mem (aleph1In_mem (M := V))
  obtain ⟨p, hp, E, hE, h⟩ := meets hg
    (R := fun p ↦ ∃ E ∈ cntSubsetsIn V (aleph1In V), ZFSet.pair E A ∈ snd p) (by
      zfdef [definable_snd (V := V)]
      exact fun _ hx ↦ snd_mem hx)
    fun _ h ↦ promise h ha
  have hs := systems_generic hg
  refine ⟨E, hE, fun b hb ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp hb
  exact hs.valid _ (hs.promises ((mem_genericSet hg.subset).mpr hp) h)

theorem matrix_extension {M : CTM.{u}} {hI : I ∈ M.carrier}
    (hg : IsGeneric (order (prod_mem hI omega_mem)) G) (hu : ¬ IsCountableIn M.carrier I)
    (hb : HasInjectionIn (M.extend _ hg).carrier
      (powersetIn (M.extend _ hg).carrier (aleph1In (M.extend _ hg).carrier)) I) :
    MatrixIn (M.extend _ hg).carrier := by
  have hy := prod_mem hI omega_mem
  have hc := closed hy
  have he := countablyClosed_aleph1In_eq M _ hc hg
  have hm : matrix hy G ∈ (M.extend _ hg).carrier :=
    sUnion_mem (dom_mem (genericSet_mem_genericExtension _ hg.toIsFilter))
  refine ⟨I, subset_genericExtension _ hg.one_mem hI, hb, _, hm, ?_, ?_, ?_, ?_⟩
  · rw [he]
    exact matrix_function hg
  · rw [he, patterns_eq hg hy]
    exact fun _ hs ↦ matrix_dense hg hs
  · rw [row_sets_eq hc hg, countable_subsets_eq hc hg hI]
    intro J hj
    rw [vertical_eq hc hg hj]
    exact fun _ hw _ hb ↦ matrix_columns (hi := hI) hg hu hj hw hb
  rw [families_eq hc hg hy, row_sets_eq hc hg, assignments_eq hc hg hy]
  exact fun _ ha ↦ matrix_lists hg ha

end TopologyByExample.Forcing.FinalRows
