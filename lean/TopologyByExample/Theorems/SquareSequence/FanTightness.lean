/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions.SumProd
public import TopologyByExample.Theorems.CardinalInvariantDefinitions
public import TopologyByExample.Theorems.SquareSequence.Unbounded

/-!
# The square of the sequential fan with `ℵ₂` spines has tightness above `ℵ₁`

`fanTopology I` is the topology on `Option (I × ℕ)` of the sequential fan with spines indexed by
`I`: the point `none` is the vertex, the point `some (i, n)` is the `n`-th point of the `i`-th
spine, the points `some (i, n)` are isolated, and a neighbourhood of the vertex contains all but
finitely many points of each spine.

Assuming `SquareOmegaOne` (the closure-free variant of `□_{ω₁}` of `Walk.lean`), every such fan with
`ℵ₂` spines has a square of tightness strictly greater than `ℵ₁`
(`aleph_one_lt_topTightness_fan_sq`). The vertex of the square is in the closure of the set
`{(some (α, d(α, β)), some (β, d(α, β))) : α < β}` of pairs on the "diagonal" of the step count
distance `d` (Todorčević's argument), but not in the closure of any subset of this set of size at
most `ℵ₁`.

## References

* S. Todorčević, *Walks on ordinals and their characteristics*, Birkhäuser (2007), Lemma 7.1.19 and
  Theorem 7.1.15.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order TopologyByExample.DowkerAlephTwo TopologyByExample.OpenProblems

namespace TopologyByExample.SquareSequence

/-- The topology of the sequential fan with spines indexed by `I` on `Option (I × ℕ)`: a set is
open when it contains all but finitely many points of each spine as soon as it contains the vertex
`none`. -/
@[instance_reducible]
def fanTopology (I : Type) : TopologicalSpace (Option (I × ℕ)) :=
  { IsOpen := fun U => none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite
    isOpen_univ := fun _ _ => by simp
    isOpen_inter := fun U V hU hV h => fun i => by
      have h1 := hU h.1 i
      have h2 := hV h.2 i
      refine (h1.union h2).subset (fun n hn => ?_)
      by_contra hnot
      exact hn ⟨by_contra fun hu => hnot (Or.inl hu), by_contra fun hv => hnot (Or.inr hv)⟩
    isOpen_sUnion := fun 𝒮 h𝒮 ⟨U, hU𝒮, hU⟩ i =>
      (h𝒮 U hU𝒮 hU i).subset (fun n hn hmem => hn ⟨U, hU𝒮, hmem⟩) }

theorem fan_isOpen_iff (I : Type) (U : Set (Option (I × ℕ))) :
    @IsOpen _ (fanTopology I) U ↔ (none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite) :=
  Iff.rfl

theorem aleph_two_eq_succ_aleph_one : (Cardinal.aleph 2 : Cardinal.{0}) = succ ℵ₁ := by
  rw [show (2 : Ordinal) = 1 + 1 from one_add_one_eq_two.symm, ← succ_aleph]

variable {C : Omega2 → Set Omega2}

section Core

/-- The points `(some (α, d(α, β)), some (β, d(α, β)))` of the square of the fan. -/
def wPt {C : Omega2 → Set Omega2} {I : Type} (hC : IsSquareSeq C) (e : I ≃ Omega2) (α β : Omega2) :
    Option (I × ℕ) × Option (I × ℕ) :=
  (some (e.symm α, d C hC α β), some (e.symm β, d C hC α β))

/-- The set of all the points `wPt α β`, `α < β`. -/
def wSet {C : Omega2 → Set Omega2} {I : Type} (hC : IsSquareSeq C) (e : I ≃ Omega2) :
    Set (Option (I × ℕ) × Option (I × ℕ)) :=
  {p | ∃ α β, α < β ∧ p = wPt hC e α β}

/-- The vertex of the square of the fan is in the closure of `wSet`. -/
theorem vertex_mem_closure_wSet (hC : IsSquareSeq C) (I : Type) (e : I ≃ Omega2) :
    letI := fanTopology I
    ((none, none) : Option (I × ℕ) × Option (I × ℕ)) ∈ closure (wSet hC e) := by
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨u, v, hu, hv, hxu, hxv, huvo⟩ := isOpen_prod_iff.mp ho none none hxo
  have hf : ∀ i : I, ∃ m : ℕ, ∀ n, m ≤ n → some (i, n) ∈ u ∧ some (i, n) ∈ v := by
    intro i
    obtain ⟨M1, hM1⟩ := Set.Finite.bddAbove ((fan_isOpen_iff I u).1 hu hxu i)
    obtain ⟨M2, hM2⟩ := Set.Finite.bddAbove ((fan_isOpen_iff I v).1 hv hxv i)
    refine ⟨M1 + M2 + 1, fun n hn ↦ ⟨?_, ?_⟩⟩
    · by_contra hnot
      have := hM1 (show n ∈ {n : ℕ | some (i, n) ∉ u} from hnot)
      omega
    · by_contra hnot
      have := hM2 (show n ∈ {n : ℕ | some (i, n) ∉ v} from hnot)
      omega
  choose f hf using hf
  obtain ⟨k, hk⟩ := exists_unbounded_fiber (fun α ↦ f (e.symm α))
  obtain ⟨α, hα, β, hβ, hαβ, hkd⟩ := exists_d_ge hC (Γ := {α | f (e.symm α) = k}) hk k
  refine ⟨wPt hC e α β, huvo ⟨?_, ?_⟩, α, β, hαβ, rfl⟩
  · exact (hf (e.symm α) _ (by rw [show f (e.symm α) = k from hα]; exact hkd)).1
  · exact (hf (e.symm β) _ (by rw [show f (e.symm β) = k from hβ]; exact hkd)).2

/-- The vertex of the square of the fan is not in the closure of a subset of `wSet` of size at
most `ℵ₁`. -/
theorem vertex_notMem_closure_of_mk_le (hC : IsSquareSeq C) (I : Type) (e : I ≃ Omega2)
    {B : Set (Option (I × ℕ) × Option (I × ℕ))}
    (hB : B ⊆ wSet hC e) (hcard : #B ≤ ℵ₁) :
    letI := fanTopology I
    ((none, none) : Option (I × ℕ) × Option (I × ℕ)) ∉ closure B := by
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  have hBW : ∀ p, p ∈ B → ∃ α β, α < β ∧ p = wPt hC e α β := fun p hp ↦ hB hp
  choose! α β hαβ hp using hBW
  obtain ⟨γ, hγ⟩ := exists_gt_of_mk_le_aleph1
    ((Cardinal.mk_image_le (f := β) (s := B)).trans hcard)
  let g : I → ℕ := fun i ↦ 2 * d C hC (e i) γ + 1
  let U : Set (Option (I × ℕ)) := {x | ∀ i n, x = some (i, n) → g i ≤ n}
  have hU : IsOpen U := by
    refine (fan_isOpen_iff I U).2 fun _ i ↦ ?_
    refine (Set.finite_lt_nat (g i)).subset fun n hn ↦ ?_
    by_contra hlt
    exact hn fun i' n' h ↦ by
      obtain ⟨rfl, rfl⟩ := Option.some.inj h |> Prod.mk.inj
      exact not_lt.mp hlt
  rw [mem_closure_iff]
  intro hmem
  have := hmem (U ×ˢ U) (hU.prod hU)
    ⟨fun i n h ↦ absurd h (by simp), fun i n h ↦ absurd h (by simp)⟩
  obtain ⟨p, ⟨hp1, hp2⟩, hpB⟩ := this
  have hpe := hp p hpB
  have hlt := hαβ p hpB
  have hγp : β p < γ := hγ _ ⟨p, hpB, rfl⟩
  rw [hpe] at hp1 hp2
  have h1 : g (e.symm (α p)) ≤ d C hC (α p) (β p) := hp1 _ _ rfl
  have h2 : g (e.symm (β p)) ≤ d C hC (α p) (β p) := hp2 _ _ rfl
  simp only [g, Equiv.apply_symm_apply] at h1 h2
  have h3 := d_subadd hC hlt.le hγp.le
  omega

end Core

/-- **Todorčević.** If `SquareOmegaOne` holds then the square of the sequential fan with `ℵ₂`
spines has tightness greater than `ℵ₁`. -/
theorem aleph_one_lt_topTightness_fan_sq (hS : SquareOmegaOne) (I : Type)
    (hI : #I = (Cardinal.aleph 2 : Cardinal.{0})) :
    ℵ₁ < @topTightness (Option (I × ℕ) × Option (I × ℕ))
      (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) := by
  obtain ⟨C, hC⟩ := hS
  obtain ⟨e⟩ : Nonempty (I ≃ Omega2) :=
    Cardinal.eq.1 (hI.trans (aleph_two_eq_succ_aleph_one.trans mk_omega2.symm))
  let _ : TopologicalSpace (Option (I × ℕ)) := fanTopology I
  change ℵ₁ < topTightness (Option (I × ℕ) × Option (I × ℕ))
  let T : Set Cardinal.{0} := {κ | ∀ (A : Set (Option (I × ℕ) × Option (I × ℕ)))
    (x : Option (I × ℕ) × Option (I × ℕ)), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}
  have hTne : T.Nonempty :=
    ⟨#(Option (I × ℕ) × Option (I × ℕ)), fun A x hx ↦ ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  have hmem : sInf T ∈ T := csInf_mem hTne
  change ℵ₁ < sInf T
  by_contra hle
  push Not at hle
  obtain ⟨B, hBW, hBc, hxB⟩ :=
    hmem _ _ (vertex_mem_closure_wSet hC I e)
  exact vertex_notMem_closure_of_mk_le hC I e hBW (hBc.trans hle) hxB

/-- Under `SquareOmegaOne`, not every fan with `ℵ₂` spines has a square of tightness `ℵ₁`. -/
theorem not_forall_topTightness_fan_sq_eq_aleph_one (hS : SquareOmegaOne) :
    ¬ ∀ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) →
      @topTightness (Option (I × ℕ) × Option (I × ℕ))
        (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) = ℵ₁ :=
  fun h ↦ by
    obtain ⟨C, hC⟩ := hS
    have hexists : ∃ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) :=
      ⟨Omega2, mk_omega2.trans aleph_two_eq_succ_aleph_one.symm⟩
    obtain ⟨I, hI⟩ := hexists
    exact (aleph_one_lt_topTightness_fan_sq ⟨C, hC⟩ I hI).ne' (h I hI)

/-- Under `SquareOmegaOne`, no fan with `ℵ₂` spines has a square of tightness below `ℵ₂`. -/
theorem not_exists_topTightness_fan_sq_lt_aleph_two (hS : SquareOmegaOne) :
    ¬ ∃ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) ∧
      @topTightness (Option (I × ℕ) × Option (I × ℕ))
        (@instTopologicalSpaceProd _ _ (fanTopology I) (fanTopology I)) <
          (Cardinal.aleph 2 : Cardinal.{0}) := by
  rintro ⟨I, hI, hlt⟩
  have h := aleph_one_lt_topTightness_fan_sq hS I hI
  rw [aleph_two_eq_succ_aleph_one] at hlt
  exact (Order.succ_le_of_lt h).not_gt hlt

end TopologyByExample.SquareSequence
