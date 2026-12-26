/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Elementary submodels in uniform stage specifications

Use the internal satisfaction relation on finite assignments to
state elementarity by a single formula in all stage models.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Natural constants are uniform. -/
theorem numeral (n : ℕ) : Term.{u} fun _ _ _ ↦ zfNat n :=
  ⟨fun _ _ _ _ ↦ zfNat_mem n, .bounded (.isNat n 0)⟩

/-- The same set of formula codes in every model. -/
theorem formulas : Term.{u} fun _ _ _ ↦ codedFormulas := by
  have hs : Uniform.{u} fun _ _ ρ ↦ IsFormationSeq ZFSet.omega (ρ 0) (ρ 1) :=
    Term.omega.bind (.bounded (pureDelta0_isFormationSeq 0 1 2))
  have hd : Uniform.{u} fun V _ ρ ↦ IsCodedFormulas V ZFSet.omega (ρ 0) := by
    unfold IsCodedFormulas
    udef [numeral, hs]
  exact ⟨fun _ _ _ _ ↦ codedFormulas_mem, hd.of_iff fun _ _ _ _ ↦
    isCodedFormulas_iff trans omega_mem (fun _ ha _ hb ↦ upair_mem ha hb)
      (fun _ ha ↦ sUnion_mem ha)⟩

/-- The finite assignments in a given set. -/
theorem assignments (ht : Term t) : Term fun V _ ρ ↦ finSeqs (t V ρ) := by
  have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 = finSeqs (ρ 1) :=
    (Term.omega.bind (.bounded (pureDelta0_isFinSeqs 0 2 1))).of_iff
      fun _ _ _ _ ↦ isFinSeqs_iff
  exact ⟨fun V _ ρ h ↦ finSeqs_mem_of_mem (ht.mem V ρ h),
    ht.shift.bind (hd.reindex fun | 0 => 1 | _ => 0)⟩

/-- The graph of satisfaction for a set is uniform in the set. -/
theorem satisfaction (ht : Term t) : Term fun V _ ρ ↦ satRel (t V ρ) := by
  refine ⟨fun V _ ρ h ↦ satRel_mem (ht.mem V ρ h), ?_⟩
  exact (ht.shift.bind ((assignments (Term.var 0)).bind (formulas.bind
    (Term.omega.bind (.bounded (pureDelta0_isSatRel 0 3 2 1 4)))))).of_iff
      fun _ _ _ _ ↦ isSatRel_iff

/-- A bounded comparison of two satisfaction relations. -/
def Agrees (H K : ZFSet.{u}) :=
  K ⊆ H ∧ ∀ c ∈ codedFormulas, ∀ s ∈ finSeqs K,
    ZFSet.pair c s ∈ satRel K ↔ ZFSet.pair c s ∈ satRel H

/-- The comparison is expressible in every model. -/
theorem agrees (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ Agrees (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun _ _ ↦ Agrees) _ ht hs
  unfold Agrees
  udef [satisfaction, formulas, assignments]

/-- The default for an assignment must belong to the smaller set. -/
theorem agrees_iff (hk : ∅ ∈ K) : Agrees H K ↔ IsElemSubmodel H K := by
  have up {s} (h : K ⊆ H) (hs : s ∈ finSeqs K) : s ∈ finSeqs H := by
    obtain ⟨n, hn, hf, hu⟩ := mem_finSeqs.mp hs
    refine mem_finSeqs.mpr ⟨n, hn, fun z hz ↦ ?_, hu⟩
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, h hy⟩
  constructor
  · rintro ⟨h, he⟩
    refine ⟨h, fun φ ρ hρ ↦ ?_⟩
    let l := List.ofFn (fun i : Fin φ.freeBound ↦ ρ i.val)
    obtain ⟨s, hs, hv⟩ := exists_finSeq_of_list (A := K) l (by
      intro a ha
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp ha
      exact hρ _)
    have eq (i : ℕ) (hi : i < φ.freeBound) : envOfFinSeq s i = ρ i := by
      rw [hv]
      simp [l, List.getD, hi]
    refine (realize_congr eq).symm.trans ((pair_mem_satRel hs).symm.trans
      ((he _ (codeFormula_mem_codedFormulas φ) s hs).trans ?_))
    exact (pair_mem_satRel (up h hs)).trans (realize_congr eq)
  rintro ⟨h, he⟩
  refine ⟨h, fun c hc s hs ↦ ?_⟩
  obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
  rw [pair_mem_satRel hs, pair_mem_satRel (up h hs)]
  apply he
  obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hs
  intro i
  unfold envOfFinSeq
  split
  next h => exact apply_mem_codomain hf ((dom_eq_of_isFunc hf) ▸ h)
  exact hk

end TopologyByExample.Forcing.TightIteration
