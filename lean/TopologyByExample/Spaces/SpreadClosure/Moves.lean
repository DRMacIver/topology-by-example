/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Mates
public import TopologyByExample.Theorems.SpreadClosure.Base

/-!
# Simultaneous choices for accumulation and rigidity

A point chosen for a prescribed label must survive the final
selection. For each nonidentity self-homeomorphism we also choose
a moved point, and permanently forbid its image. A countable
dense sequence bounds the number of self-homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open LayerBases

namespace Moves

/-- A nonidentity self-homeomorphism. -/
abbrev Motion (K : Type) [TopologicalSpace K] :=
  {g : K ≃ₜ K // g ≠ Homeomorph.refl K}

/-- Requests for labelled accumulation points and for moved points. -/
abbrev Task (K : Type) [TopologicalSpace K] := ((ℕ ↪ K) × Mark) ⊕ Motion K

variable {K : Type} [TopologicalSpace K]

/-- The label of the accumulation request is recorded in its index. -/
def target : Task K → Set K :=
  Sum.elim (fun a ↦ {x | AccPt x (𝓟 (range a.1))}) (fun g ↦ {x | g.val x ≠ x})

/-- Forbid the image of the selected point at each motion request. -/
def action : Task K → Equiv.Perm K :=
  Sum.elim (fun _ ↦ Equiv.refl _) (fun g ↦ g.val.toEquiv)

/-- The self-homeomorphism is determined by its values on a dense sequence. -/
theorem traces [T2Space K] {d : ℕ → K} (hd : DenseRange d) :
    Injective (fun g : Motion K ↦ g.val ∘ d) := by
  intro g h he
  exact Subtype.ext (Homeomorph.ext (congrFun
    (hd.equalizer g.val.continuous h.val.continuous he)))

variable [Ground K]

/-- There are at most as many requests as points. -/
theorem small {d : ℕ → K} (hd : DenseRange d) : #(Task K) ≤ #K := by
  have hk := LayerBases.card_eq (K := K) Ground.weight
  have he : #(ℕ → K) = #K := by
    rw [mk_arrow,hk,mk_nat,lift_id,lift_id,← power_mul,continuum_mul_aleph0]
  have hm : #(ℕ ↪ K) ≤ #K :=
    (mk_le_of_injective (f := fun s : ℕ ↪ K ↦ (s : ℕ → K))
      (fun _ _ h ↦ Embedding.ext (congrFun h))).trans_eq he
  have hp : #Mark ≤ #K := card_mark.trans_le ((cantor _).le.trans_eq hk.symm)
  rw [Task,mk_sum,lift_id,lift_id,mk_prod,lift_id,lift_id]
  exact add_le_of_le (aleph0_le_mk K)
    ((mul_le_mul' hm hp).trans_eq (mul_eq_self (aleph0_le_mk K)))
    ((mk_le_of_injective (traces hd)).trans_eq he)

/-- Every target has the largest possible cardinality. -/
theorem full (a : Task K) : #K ≤ #(target a) := by
  rw [LayerBases.card_eq (K := K) Ground.weight]
  rcases a with a | g
  · exact LayerSelection.two_pow_le_accPt (infinite_range_of_injective a.1.injective)
  apply LayerBases.two_pow_le_of_isOpen
  · exact (isClosed_eq g.val.continuous continuous_id).isOpen_compl
  by_contra hn
  exact g.property (Homeomorph.ext fun x ↦ by_contra fun h ↦ hn ⟨x,h⟩)

/-- Choose distinct representatives while reserving one omitted
image for every nontrivial self-homeomorphism. -/
theorem select {d : ℕ → K} (hd : DenseRange d) {S : Set K} (hs : #S ≤ 𝔠) :
    ∃ e : Task K ↪ K, (∀ a, e a ∈ target a) ∧
      ∀ g : Motion K, g.val (e (Sum.inr g)) ∉ S ∪ range e := by
  have hk := LayerBases.card_eq (K := K) Ground.weight
  obtain ⟨z,hz,hi,he⟩ := paired_representatives (small hd) target full action
    (hs.trans_lt ((cantor 𝔠).trans_eq hk.symm))
  refine ⟨⟨z,hi⟩,fun a ↦ (hz a).1,fun g h ↦ ?_⟩
  rcases h with h | ⟨a,h⟩
  · exact (hz (Sum.inr g)).2 h
  obtain rfl := he a (Sum.inr g) h
  exact (show g.val (z (Sum.inr g)) ≠ z (Sum.inr g) from (hz (Sum.inr g)).1) h.symm

end Moves

end TopologyByExample.SpreadClosure
