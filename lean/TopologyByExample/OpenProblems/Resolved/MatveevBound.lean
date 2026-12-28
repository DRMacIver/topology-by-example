/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MatveevCounting
import Mathlib.Tactic.Choose

/-!
# Matveev's cardinal inequality, TBE-OP-3392

Following Levy and Matveev, *Weak extent in normal spaces*, Proposition 3,
count the subsets of a closed discrete set by the small families of
basic neighbourhoods which code them.

Write θ = χ(X)^St-l(X), with both cardinals rounded up to be infinite.
If |D| ≤ θ, the union of the local bases on D has size at most θ.
Hence the number of codes is at most θ. A larger D would have a subset
of cardinality θ to which the same bound applies, contradicting Cantor.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Resolved.WeakExtent

variable {X : Type} [TopologicalSpace X]

private theorem bases (x : X) :
    ∃ B : Set (Set X), (∀ V ∈ B, IsOpen V ∧ x ∈ V) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ V ∈ B, V ⊆ U) ∧ #B ≤ topCharacter X := by
  let S := {κ : Cardinal.{0} | ∃ B : Set (Set X), (∀ V ∈ B, IsOpen V ∧ x ∈ V) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ V ∈ B, V ⊆ U) ∧ #B = κ}
  have hs : S.Nonempty := by
    refine ⟨_, {V | IsOpen V ∧ x ∈ V}, fun _ h ↦ h, ?_, rfl⟩
    exact fun U ho hx ↦ ⟨U, ⟨ho, hx⟩, Subset.rfl⟩
  obtain ⟨B, ho, hb, hc⟩ := csInf_mem hs
  have h : topCharacterAt X x ≤ topCharacter X := le_ciSup bddAbove_of_small x
  exact ⟨B, ho, hb, hc.trans_le h⟩

private theorem enlarge {A : Type} {B : Set A} {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (h : #B ≤ κ) (a : A) : #(insert a B : Set A) ≤ κ :=
  mk_insert_le.trans ((add_le_add h (one_le_aleph0.trans hκ)).trans_eq (add_eq_self hκ))

omit [TopologicalSpace X] in
private theorem list_sets {B M : Set (Set X)} (hm : M ⊆ B) {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (h : #M ≤ κ) :
    ∃ f : κ.out → ↥(insert ∅ B : Set (Set X)), (⋃ i, (f i).val) = ⋃₀ M := by
  classical
  let T := insert ∅ M
  have ht : #T ≤ #κ.out := by rw [mk_out]; exact enlarge hκ h ∅
  let : Nonempty T := ⟨⟨∅, mem_insert _ _⟩⟩
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr ht)
  let g := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  refine ⟨fun i ↦ ⟨(g i).val, insert_subset_insert hm (g i).property⟩, ?_⟩
  change (⋃ i, (g i).val) = ⋃₀ M
  refine Subset.antisymm ?_ ?_
  · refine iUnion_subset fun i ↦ ?_
    rcases (g i).property with h | h
    · rw [h]
      exact empty_subset _
    exact subset_sUnion_of_mem h
  · intro x hx
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := hg ⟨V, mem_insert_of_mem _ hv⟩
    exact mem_iUnion.mpr ⟨i, by rw [hi]; exact hxv⟩

private theorem count [NormalSpace X] {κ θ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (ht : ℵ₀ ≤ θ) (hp : θ ^ κ = θ) (hχ : topCharacter X ≤ θ)
    (hs : starLindelofNumber X ≤ κ) {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (hD : #D ≤ θ) : (2 : Cardinal.{0}) ^ #D ≤ θ := by
  choose L ho hb hl using fun x : D ↦ bases x.val
  let B := ⋃ x : D, L x
  have hbθ : #B ≤ θ :=
    (mk_iUnion_le L).trans ((mul_le_mul' hD
      (ciSup_le' fun x ↦ (hl x).trans hχ)).trans_eq (mul_eq_self ht))
  have hbo : ∀ V ∈ B, IsOpen V := by
    intro V h
    obtain ⟨x, hx⟩ := mem_iUnion.mp h
    exact (ho x V hx).1
  have hbn (x) (hx : x ∈ D) (O) (hO : IsOpen O) (ho' : x ∈ O) :
      ∃ V ∈ B, x ∈ V ∧ V ⊆ O := by
    let y : D := ⟨x, hx⟩
    obtain ⟨V, hv, hv'⟩ := hb y O hO ho'
    exact ⟨V, mem_iUnion.mpr ⟨y, hv⟩, (ho y V hv).2, hv'⟩
  let read (f : κ.out → ↥(insert ∅ B : Set (Set X))) := D ∩ closure (⋃ i, (f i).val)
  have h : 𝒫 D ⊆ range read := by
    intro A ha
    obtain ⟨M, hm, hm', he⟩ := code hc hd B hbo hbn (show A ⊆ D from ha)
    obtain ⟨f, hf⟩ := list_sets hm hk (hm'.trans hs)
    exact ⟨f, (congrArg (fun S ↦ D ∩ closure S) hf).trans he⟩
  calc
    (2 : Cardinal.{0}) ^ #D = #(𝒫 D) := (mk_powerset D).symm
    _ ≤ #(range read) := mk_le_mk_of_subset h
    _ ≤ #(κ.out → ↥(insert ∅ B : Set (Set X))) := mk_range_le
    _ = #(insert ∅ B : Set (Set X)) ^ κ := by rw [mk_arrow, lift_id, lift_id, mk_out]
    _ ≤ θ ^ κ := power_le_power_right (enlarge ht hbθ ∅)
    _ = θ := hp

/-- TBE-OP-3392. The cardinality of the power set of any closed discrete
subspace is bounded by character to the power of the star-Lindelöf number. -/
public theorem op3392 : OxfordMatveev7NormalClosedDiscreteStarLindelofBound := by
  intro X _ hn _ D hc hd
  let κ := max ℵ₀ (starLindelofNumber X)
  let χ := max ℵ₀ (topCharacter X)
  let θ := χ ^ κ
  have hk : ℵ₀ ≤ κ := le_max_left _ _
  have hχ : χ ≤ θ := self_le_power _ (one_le_aleph0.trans hk)
  have ht : ℵ₀ ≤ θ := (le_max_left _ _).trans hχ
  have hp : θ ^ κ = θ := by rw [show θ = χ ^ κ from rfl, ← power_mul, mul_eq_self hk]
  have bound := fun {E : Set X} ↦ count hk ht hp
    (show topCharacter X ≤ θ from (le_max_right _ _).trans hχ)
    (show starLindelofNumber X ≤ κ from le_max_right _ _) (D := E)
  refine bound hc hd ?_
  by_contra! h
  obtain ⟨E, he, he'⟩ := le_mk_iff_exists_subset.mp h.le
  have hbad := bound (isClosed_of_subset_discrete_closed he hd hc) (hd.mono he) he'.le
  rw [he'] at hbad
  exact (cantor θ).not_ge hbad

end TopologyByExample.OpenProblems.Resolved.WeakExtent
