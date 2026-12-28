/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Amalgamation by local comparisons in the prefix extensions

For the finite-support argument of A. Dow, *Compact C-closed spaces need not be
sequential*, the merged values may be chosen externally. They form a condition in
the ground model because only a finite support is involved. When proving a comparison
at a coordinate one may assume both earlier restrictions are in the prefix generic.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

variable {M : CTM.{u}} {B : Book M} {p q u : ZFSet.{u}}

/-- Assign arbitrary countable ordinals to the coordinates of the union of
two finite supports. -/
theorem assign (hp : p ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hq : q ∈ fsDomain M.carrier (aleph2In M.carrier))
    (f : ZFSet.{u} → ZFSet.{u}) (hf : ∀ i ∈ dom p ∪ dom q, f i ∈ aleph1In M.carrier) :
    ∃ u ∈ fsDomain M.carrier (aleph2In M.carrier), dom u = dom p ∪ dom q ∧
      ∀ i ∈ dom u, apply u i = f i := by
  have ho : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨hpm, hps, -, hpf⟩ := (mem_fsDomain ho).mp hp
  obtain ⟨hqm, hqs, -, hqf⟩ := (mem_fsDomain ho).mp hq
  let D := dom p ∪ dom q
  have hD : D ⊆ aleph2In M.carrier := by
    intro i hi
    rcases ZFSet.mem_union.mp hi with h | h
    · obtain ⟨a, ha⟩ := mem_dom.mp h
      exact (ZFSet.pair_mem_prod.mp (hps ha)).1
    · obtain ⟨a, ha⟩ := mem_dom.mp h
      exact (ZFSet.pair_mem_prod.mp (hqs ha)).1
  have hfin := isFiniteIn_union (dom_mem hpm) (dom_mem hqm) hpf hqf
  have hI := (IsFiniteIn.finite hfin).image (fun i ↦ ZFSet.pair i (f i))
  obtain ⟨u, hum, -, hu⟩ := exists_isFiniteIn_of_finite (M := M.carrier) hI (by
    rintro _ ⟨i, hi, rfl⟩
    exact pair_mem (trans ho (hD hi)) (trans aleph1In_mem (hf i hi)))
  have he {i j} : ZFSet.pair i j ∈ u ↔ i ∈ D ∧ j = f i := by
    rw [hu]
    constructor
    · rintro ⟨k, hk, eq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ⟨hk, rfl⟩
    · rintro ⟨hi, rfl⟩
      exact ⟨i, hi, rfl⟩
  have hd : dom u = D := by
    ext i
    rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ (he.mp h).1, fun hi ↦ ⟨_, he.mpr ⟨hi, rfl⟩⟩⟩
  have hfun : IsFunction u := by
    refine ⟨fun a ha ↦ ?_, fun _ _ _ h₁ h₂ ↦ (he.mp h₁).2.trans (he.mp h₂).2.symm⟩
    obtain ⟨i, -, rfl⟩ := (hu a).mp ha
    exact ⟨_, _, rfl⟩
  refine ⟨u, (mem_fsDomain ho).mpr ⟨hum, ?_, hfun, hd.symm ▸ hfin⟩, hd, ?_⟩
  · intro x hx
    obtain ⟨i, hi, rfl⟩ := (hu x).mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hD hi, hf i hi⟩
  · intro i hi
    exact (he.mp (pair_apply_mem hfun hi)).2

/-- At each active coordinate the value of the merged condition strengthens
both old values, whenever the prefix generic contains all three restrictions. -/
def Checks (B : Book M) (p q u : ZFSet.{u}) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), β ∈ dom u → B.Good β →
    ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → restrict u β ∈ K →
      restrict p β ∈ K → restrict q β ∈ K →
      ∀ x, x = p ∨ x = q → β ∈ dom x →
        ZFSet.pair (apply u β) (apply x β) ∈ B.rel hβ K

/-- Simultaneous verification along the stages. After restricting all three
conditions, the earlier comparisons put both old prefixes in the current filter. -/
theorem merge (hp : p ∈ (B.poset B.index_top).P) (hq : q ∈ (B.poset B.index_top).P)
    (hu : u ∈ (B.poset B.index_top).P) (hd : dom u = dom p ∪ dom q) (h : Checks B p q u) :
    (B.poset B.index_top).Le u p ∧ (B.poset B.index_top).Le u q := by
  have ho : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hx (x) (hxp : x = p ∨ x = q) :
      x ∈ (B.poset B.index_top).P ∧ dom x ⊆ dom u := by
    rw [hd]
    rcases hxp with rfl | rfl
    · exact ⟨hp, fun _ ha ↦ ZFSet.mem_union.mpr (.inl ha)⟩
    · exact ⟨hq, fun _ ha ↦ ZFSet.mem_union.mpr (.inr ha)⟩
  have rest {α : ZFSet.{u}} (hα : B.Index α) {x} (hm : x ∈ (B.poset B.index_top).P) :=
    Book.restrict_mem_domain B.index_top hα (B.index_subset hα) hm
  have all (α) (hα : B.Index α) (x) (hxp : x = p ∨ x = q) :
      (B.poset hα).Le (restrict u α) (restrict x α) := by
    induction α using ZFSet.inductionOn generalizing x with
    | h α ih =>
      obtain ⟨hxm, hxsub⟩ := hx x hxp
      have hm := rest hα hu
      have hn := rest hα hxm
      refine (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mpr ⟨hm, hn, ?_, ?_⟩
      · rw [dom_restrict, dom_restrict]
        exact fun _ hi ↦ ZFSet.mem_inter.mpr
          ⟨hxsub (ZFSet.mem_inter.mp hi).1, (ZFSet.mem_inter.mp hi).2⟩
      intro β hb hg
      rw [dom_restrict] at hb
      obtain ⟨hbx, hβα⟩ := ZFSet.mem_inter.mp hb
      have hβ := B.index_subset hα hβα
      have hi := B.index_lt hβ
      rw [restrict_restrict_of_subset (B.subset_of_mem hα hβα),
        apply_restrict ((mem_fsDomain ho).mp hu).2.2.1 (hxsub hbx) hβα,
        apply_restrict ((mem_fsDomain ho).mp hxm).2.2.1 hbx hβα]
      refine (fsNameMem_iff_forall_generic M B.mem B.func hi (B.name_mem hβ) (rest hi hu)
        (Book.dom_apply B.index_top hu (hxsub hbx)).1 (Book.dom_apply B.index_top hxm hbx).1).mpr ?_
      intro K hK hku
      have hkp := hK.upward hku (rest hi hp) (ih β hβα hi p (.inl rfl))
      have hkq := hK.upward hku (rest hi hq) (ih β hβα hi q (.inr rfl))
      exact h β hβ (hxsub hbx) hg K hK hku hkp hkq x hxp hbx
  have ht (x) (hxp : x = p ∨ x = q) := all _ B.index_top x hxp
  have hp' := ht p (.inl rfl)
  have hq' := ht q (.inr rfl)
  rw [restrict_eq_self_of_mem_fsDomain ho hu, restrict_eq_self_of_mem_fsDomain ho hp] at hp'
  rw [restrict_eq_self_of_mem_fsDomain ho hu, restrict_eq_self_of_mem_fsDomain ho hq] at hq'
  exact ⟨hp', hq'⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
