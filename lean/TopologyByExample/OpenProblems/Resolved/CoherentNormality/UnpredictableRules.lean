/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.TreeNormality.Unpredictable
import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Consequences of the unpredictability principle

The unpredictability principle fails if there is an uncountable `Q`-set, and if there is a ladder
system on a stationary set which can be uniformised.

* Let `x e` be distinct points of a `Q`-set for `e < ω₁`, and let `A` be a set of countable
  ordinals. The points `x e` with `e` in `A` and those with `e` outside `A` are the traces of two
  countable unions of closed sets. A function on finite binary sequences compares these closed
  sets, and its value at almost all initial segments of `x e` says whether `e` belongs to `A`.
* A uniformisation of constant functions on the ladders predicts `A` in the same way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics (exists_bound_of_countable)
open ConeSpaces (LadderIndex)

/-- If a function predicts each set of countable ordinals along almost all of the points
`c e m < e`, for all `e` in a stationary set, then the unpredictability principle fails. -/
theorem not_unpredictabilityPrinciple_of_predicts {E : Set LadderIndex}
    (hE : ∀ h : LadderIndex → LadderIndex, ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e)
    (c : LadderIndex → ℕ → LadderIndex) (hc : ∀ e ∈ E, ∀ m, c e m < e)
    (hp : ∀ A : Set LadderIndex, ∃ r : LadderIndex → Prop, ∀ e ∈ E, ∀ᶠ m in atTop,
      r (c e m) ↔ e ∈ A) : ¬UnpredictabilityPrinciple := by
  classical
  intro hU
  obtain ⟨z, w, hzw⟩ := exists_pair_ne LadderIndex
  obtain ⟨A, hA⟩ := hU E (fun e m a v ↦ a = c e m ∧ v = w) hE
  obtain ⟨r, hr⟩ := hp A
  obtain ⟨e, he, -, -, h⟩ := hA (fun a ↦ if r a then w else z) id
  have hiff (m : ℕ) : (∃ a < e, a = c e m ∧ (if r a then w else z) = w) ↔ r (c e m) := by
    constructor
    · rintro ⟨a, -, rfl, h⟩
      by_contra hn
      exact hzw (by simpa [hn] using h)
    · exact fun h ↦ ⟨_, hc e he m, rfl, by simp [h]⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hr e he)
  rcases h with ⟨heA, h⟩ | ⟨heA, h⟩ <;> obtain ⟨m, hm, h⟩ := h n
  · exact h ((hiff m).mpr ((hn m hm.le).mpr heA))
  · exact heA ((hn m hm.le).mp ((hiff m).mp h))

/-- A stationary set has nonzero members closed under any given function. -/
theorem exists_closed_mem_of_isStationary {E : Set LadderIndex} (hE : IsStationary E)
    (h : LadderIndex → LadderIndex) : ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e := by
  have hcf : Order.cof LadderIndex ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : LadderIndex | ∀ b < a, h b < a} := IsClub.diag hcf fun b ↦ isClub_Ioi (h b)
  obtain ⟨z⟩ : Nonempty LadderIndex := inferInstance
  obtain ⟨e, he, hCe, hz⟩ := hE (hC.inter hcf (isClub_Ioi z))
  exact ⟨e, he, ⟨z, hz⟩, hCe⟩

/-- **Ladder uniformisation refutes the unpredictability principle.** -/
theorem not_unpredictabilityPrinciple_of_ladderUniformisation
    (h : ConeSpaces.LadderUniformisation) : ¬UnpredictabilityPrinciple := by
  classical
  obtain ⟨E, l, hE, hl, hu⟩ := h
  refine not_unpredictabilityPrinciple_of_predicts (exists_closed_mem_of_isStationary hE) l
    (fun e he ↦ (hl e he).2.1) fun A ↦ ?_
  obtain ⟨u, hu⟩ := hu fun e _ ↦ if e ∈ A then 1 else 0
  refine ⟨fun a ↦ u a = 1, fun e he ↦ (hu e he).mono fun m hm ↦ ?_⟩
  by_cases heA : e ∈ A <;> simp [hm, heA]

/-- Two disjoint sets which are countable unions of closed sets of a given set of points are
separated by the values of a function at almost all initial segments. -/
private theorem exists_decide {K L : ℕ → Set (ℕ → Bool)} (hK : ∀ m, IsClosed (K m))
    (hL : ∀ m, IsClosed (L m)) : ∃ r : List Bool → Prop, ∀ x, (∃ m, x ∈ K m) ∨ (∃ m, x ∈ L m) →
      ¬((∃ m, x ∈ K m) ∧ ∃ m, x ∈ L m) →
        ∀ᶠ n in atTop, r (List.ofFn fun i : Fin n ↦ x i) ↔ ∃ m, x ∈ K m := by
  classical
  -- the string `s` meets the closed set `C`
  let Meets (C : Set (ℕ → Bool)) (s : List Bool) : Prop :=
    ∃ y ∈ C, ∃ n, List.ofFn (fun i : Fin n ↦ y i) = s
  have hself {C : Set (ℕ → Bool)} {x} (hx : x ∈ C) (n : ℕ) :
      Meets C (List.ofFn fun i : Fin n ↦ x i) := ⟨x, hx, n, rfl⟩
  have hoff {C : Set (ℕ → Bool)} (hC : IsClosed C) {x} (hx : x ∉ C) :
      ∀ᶠ n in atTop, ¬Meets C (List.ofFn fun i : Fin n ↦ x i) := by
    obtain ⟨k, hk⟩ := PiNat.exists_disjoint_cylinder hC hx
    refine eventually_atTop.mpr ⟨k, fun n hn ⟨y, hy, j, he⟩ ↦ ?_⟩
    obtain rfl : j = n := by simpa using congrArg List.length he
    refine disjoint_left.mp hk hy (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)
    exact congrFun (List.ofFn_injective he) ⟨i, hi.trans_le hn⟩
  refine ⟨fun s ↦ ∃ m, Meets (K m) s ∧ ∀ j < m, ¬Meets (L j) s, fun x hx hn ↦ ?_⟩
  by_cases hxK : ∃ m, x ∈ K m
  · have hxL : ∀ m, x ∉ L m := fun m h ↦ hn ⟨hxK, m, h⟩
    obtain ⟨m, hm⟩ := hxK
    refine ((eventually_all_finite (finite_Iio m)).mpr fun j _ ↦ hoff (hL j) (hxL j)).mono
      fun n h ↦ ⟨fun _ ↦ ⟨m, hm⟩, fun _ ↦ ⟨m, hself hm n, fun j hj ↦ h j hj⟩⟩
  · obtain ⟨m, hm⟩ := hx.resolve_left hxK
    have hxK' : ∀ j, x ∉ K j := fun j h ↦ hxK ⟨j, h⟩
    refine ((eventually_all_finite (finite_Iic m)).mpr fun j _ ↦ hoff (hK j) (hxK' j)).mono
      fun n h ↦ ⟨fun ⟨j, hj, hl⟩ ↦ ?_, fun h ↦ (hxK h).elim⟩
    rcases le_or_gt j m with hjm | hjm
    exacts [(h j hjm hj).elim, (hl m hjm (hself hm n)).elim]

/-- **An uncountable `Q`-set refutes the unpredictability principle.** -/
theorem not_unpredictabilityPrinciple_of_isQSubset {X : Set (ℕ → Bool)} (hX : ¬X.Countable)
    (hQ : IsQSubset X) : ¬UnpredictabilityPrinciple := by
  classical
  obtain ⟨x⟩ : Nonempty (LadderIndex ↪ X) := by
    rw [← Cardinal.le_def, ConeSpaces.mk_ladderIndex, ← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.mp fun h ↦ hX (le_aleph0_iff_set_countable.mp h))
  obtain ⟨φ⟩ : Nonempty (List Bool ↪ LadderIndex) := by
    rw [← Cardinal.le_def, ConeSpaces.mk_ladderIndex]
    exact (mk_le_aleph0 (α := List Bool)).trans aleph0_lt_aleph_one.le
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range φ)
  have hE : IsStationary (Ioi b) := fun C hC ↦ by
    obtain ⟨c, hc, hbc⟩ := (hC.inter (by
      simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
        Cardinal.aleph0_lt_aleph_one.ne' : Order.cof LadderIndex ≠ ℵ₀) (isClub_Ioi b)).nonempty
    exact ⟨c, hbc, hc⟩
  refine not_unpredictabilityPrinciple_of_predicts (exists_closed_mem_of_isStationary hE)
    (fun e m ↦ φ (List.ofFn fun i : Fin m ↦ (x e).val i))
    (fun e he m ↦ (show _ < b from hb (mem_range_self _)).trans he) fun A ↦ ?_
  have hsub (B : Set LadderIndex) : (fun e ↦ (x e).val) '' B ⊆ X := by
    rintro _ ⟨e, -, rfl⟩
    exact (x e).property
  obtain ⟨K, hK, hKA⟩ := hQ _ (hsub A)
  obtain ⟨L, hL, hLA⟩ := hQ _ (hsub Aᶜ)
  obtain ⟨r, hr⟩ := exists_decide hK hL
  have hm {B : Set LadderIndex} {F : ℕ → Set (ℕ → Bool)}
      (h : (fun e ↦ (x e).val) '' B = ⋃ n, F n ∩ X) (e : LadderIndex) :
      (∃ m, (x e).val ∈ F m) ↔ e ∈ B := by
    have hi : Function.Injective fun e ↦ (x e).val :=
      Subtype.val_injective.comp x.injective
    rw [← hi.mem_set_image, h, mem_iUnion]
    exact exists_congr fun m ↦ (and_iff_left (x e).property).symm
  refine ⟨fun a ↦ ∃ s, φ s = a ∧ r s, fun e _ ↦ ?_⟩
  refine (hr (x e).val ?_ ?_).mono fun n h ↦ ?_
  · rw [hm hKA, hm hLA]
    exact em _
  · rw [hm hKA, hm hLA]
    exact fun h ↦ h.2 h.1
  · rw [← hm hKA, ← h]
    exact ⟨fun ⟨s, hs, h⟩ ↦ φ.injective hs ▸ h, fun h ↦ ⟨_, rfl, h⟩⟩

/-- **The unpredictability principle implies `E`**: small separable first countable locally compact
normal spaces have countable extent. -/
theorem UnpredictabilityPrinciple.e (h : UnpredictabilityPrinciple) : UniverseProperty.E :=
  smallNormalExtent_iff.mpr fun ⟨_, hX, hQ⟩ ↦ not_unpredictabilityPrinciple_of_isQSubset hX hQ h

end TopologyByExample.CoherentNormality
