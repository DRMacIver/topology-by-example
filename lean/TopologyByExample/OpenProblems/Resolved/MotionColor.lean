/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Motion
public import TopologyByExample.OpenProblems.Resolved.ContactColor
import Mathlib.Order.Filter.Cofinite
import Mathlib.Algebra.Module.Torsion.Free
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Choose

/-!
# Colouring an uncountable family of affine transformations

A finite family of distinct affine maps separates at a common input over an
infinite field. Every sufficiently late even basis vector shifts that input
and all the outputs in parallel. Thus the countably many patterns on finite
sets of vectors suffice for the uncountably many transformations.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {K : Type} [Field K]

private theorem inj_shift (x : X K) : Function.Injective (fun n ↦ x + basis K (2 * n)) := by
  intro m n e
  have he : basis K (2 * m) = basis K (2 * n) := add_left_cancel e
  by_contra hn
  have h := congrArg (fun v : X K ↦ v (2 * m)) he
  simp [basis, show 2 * n ≠ 2 * m by omega] at h

/-- Arbitrary finite patterns occur on translates by arbitrarily late even directions. -/
@[expose] public def Patterns (c : X K → Color) : Prop :=
  ∀ (t : Finset (X K)) (f : X K → Color), ∃ᶠ n in atTop,
    ∀ x ∈ t, c (x + basis K (2 * n)) = f x

public theorem patterns_exists (K : Type) [Field K] [Countable K] :
    ∃ c : X K → Color, Patterns c ∧ c 0 = (0, 0) := by
  classical
  let P := (Σ t : Finset (X K), ↥t → Color) × ℕ
  let : Nonempty P := ⟨⟨⟨∅, fun _ ↦ (0, 0)⟩, 0⟩⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat P
  let t (n : ℕ) := (a n).1.1
  have step (n : ℕ) (u : ∀ m : ℕ, m < n → ℕ) :
      ∃ j ≥ (a n).2, (∀ x : t n, x.val + basis K (2 * j) ≠ 0) ∧
        ∀ (m : ℕ) (hm : m < n) (x : t n) (y : t m),
          x.val + basis K (2 * j) ≠ y.val + basis K (2 * u m hm) := by
    let d (m : Fin n) :=
      range fun y : t m.val ↦ y.val + basis K (2 * u m.val m.isLt)
    have hd (m : Fin n) : (d m).Finite := finite_range _
    let D := insert 0 (⋃ m, d m)
    have hf : D.Finite := (finite_iUnion hd).insert _
    have bad (x : t n) : ((fun j ↦ x.val + basis K (2 * j)) ⁻¹' D).Finite :=
      hf.preimage (inj_shift _).injOn
    obtain ⟨j, hj⟩ := ((finite_Iio (a n).2).union (finite_iUnion bad)).exists_notMem
    have good (x : t n) : x.val + basis K (2 * j) ∉ D :=
      fun h ↦ hj (.inr (mem_iUnion.mpr ⟨x, h⟩))
    refine ⟨j, le_of_not_gt fun h ↦ hj (.inl h), fun x h ↦ good x (.inl h),
      fun m hm x y e ↦ ?_⟩
    exact good x (.inr (mem_iUnion.mpr ⟨⟨m, hm⟩, y, e.symm⟩))
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ ℕ) pick
  have h (n : ℕ) : (a n).2 ≤ p n ∧ (∀ x : t n, x.val + basis K (2 * p n) ≠ 0) ∧
      ∀ m < n, ∀ (x : t n) (y : t m), x.val + basis K (2 * p n) ≠
        y.val + basis K (2 * p m) := by
    rw [show p n = pick n (fun m _ ↦ p m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ p m)
  let z (i : Σ n, ↥(t n)) := i.2.val + basis K (2 * p i.1)
  have hz : Function.Injective z := by
    rintro ⟨n, x⟩ ⟨m, y⟩ e
    rcases lt_trichotomy n m with l | rfl | l
    · exact ((h m).2.2 n l y x e.symm).elim
    · exact congrArg (Sigma.mk n) (Subtype.ext (add_right_cancel e))
    · exact ((h n).2.2 m l x y e).elim
  let w (i : Σ n, ↥(t n)) := (a i.1).1.2 i.2
  let c := Function.extend z w (fun _ ↦ (0, 0))
  have realizes (q : P) : ∃ j ≥ q.2, ∀ x : q.1.1, c (x.val + basis K (2 * j)) = q.1.2 x := by
    obtain ⟨n, rfl⟩ := ha q
    exact ⟨p n, (h n).1, fun x ↦ hz.extend_apply w (fun _ ↦ (0, 0)) ⟨n, x⟩⟩
  refine ⟨c, fun u f ↦ frequently_atTop.mpr fun m ↦ ?_, ?_⟩
  · obtain ⟨n, hn, he⟩ := realizes ⟨⟨u, fun x ↦ f x.val⟩, m⟩
    exact ⟨n, hn, fun x hx ↦ he ⟨x, hx⟩⟩
  · have hn : ¬∃ i, z i = 0 := by
      rintro ⟨⟨n, x⟩, e⟩
      exact (h n).2.1 x e
    exact Function.extend_apply' _ _ _ hn

variable {I : Type} {l : Filter I}

private theorem collision (g h : actionOn l K) (x y : V I K)
    (he : ∃ s : K, g • (s • y + x) ≠ h • (s • y + x)) :
    {s : K | g • (s • y + x) = h • (s • y + x)}.Finite := by
  have calc' (a : actionOn l K) (s : K) : a • (s • y + x) = s • a.val.linear y + a • x :=
    (a.val.map_vadd x (s • y)).trans (congrArg (· + a.val x) (map_smul a.val.linear s y))
  apply Set.Subsingleton.finite
  intro s hs t ht
  by_contra hn
  have hs' := (calc' g s).symm.trans (Eq.trans hs (calc' h s))
  have ht' := (calc' g t).symm.trans (Eq.trans ht (calc' h t))
  have e : (s - t) • g.val.linear y = (s - t) • h.val.linear y := by
    rw [sub_smul, sub_smul]
    simpa only [add_sub_add_right_eq_sub] using congrArg₂ (· - ·) hs' ht'
  have e' := (smul_right_injective _ (sub_ne_zero.mpr hn)) e
  rw [e'] at hs'
  have e0 := add_left_cancel hs'
  obtain ⟨a, ha⟩ := he
  exact ha (by rw [calc', calc', e', e0])

public theorem avoid [Infinite K] (t : Finset (actionOn l K × actionOn l K)) :
    ∃ x : V I K, ∀ p ∈ t, p.1 ≠ p.2 → p.1 • x ≠ p.2 • x := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert p t _ ih =>
    obtain ⟨x, hx⟩ := ih
    by_cases he : p.1 = p.2
    · exact ⟨x, fun q hq hn ↦ (Finset.mem_insert.mp hq).elim
        (fun h ↦ (hn (h ▸ he)).elim) fun h ↦ hx q h hn⟩
    obtain ⟨z, hz⟩ : ∃ z : V I K, p.1 • z ≠ p.2 • z := by
      by_contra! h
      exact he (faithful h)
    let y := z - x
    let bad (q : actionOn l K × actionOn l K) :=
      {s : K | q.1 ≠ q.2 ∧ q.1 • (s • y + x) = q.2 • (s • y + x)}
    have hb (q) (hq : q ∈ (↑(insert p t) : Set _)) : (bad q).Finite := by
      by_cases e : q.1 = q.2
      · simp [bad, e]
      refine (collision q.1 q.2 x y ?_).subset (fun _ h ↦ h.2)
      rcases Finset.mem_insert.mp hq with rfl | hq
      · exact ⟨1, by simpa [y] using hz⟩
      exact ⟨0, by simpa using hx q hq e⟩
    obtain ⟨s, hs⟩ := ((insert p t).finite_toSet.biUnion hb).exists_notMem
    exact ⟨s • y + x, fun q hq hn e ↦ hs (mem_biUnion hq ⟨hn, e⟩)⟩

public theorem rich [Infinite K] {c : X K → Color} (hc : Patterns c) :
    Rich (action K) c univ := by
  classical
  intro t f s hs
  obtain ⟨x, hx⟩ := avoid (t ×ˢ t)
  let e (g : t) := g.val • x
  have he : Function.Injective e := fun a b hab ↦ Subtype.ext (by_contra fun hn ↦
    hx (a.val, b.val) (Finset.mem_product.mpr ⟨a.property, b.property⟩) hn hab)
  have h1 := hc (t.image fun g ↦ g • x) (Function.extend e (fun g ↦ f g.val) (fun _ ↦ (0, 0)))
  have h2 := (eventually_all_finset t).mpr fun g _ ↦ even g
  have h3 : ∀ᶠ n in atTop, x + basis K (2 * n) ∉ s :=
    Nat.cofinite_eq_atTop ▸ (hs.preimage (inj_shift x).injOn).compl_mem_cofinite
  obtain ⟨n, hn, hm, hs'⟩ := (h1.and_eventually (h2.and h3)).exists
  refine ⟨_, mem_univ _, hs', fun g hg ↦ ?_⟩
  rw [hm g hg, hn _ (Finset.mem_image_of_mem _ hg)]
  exact he.extend_apply _ _ ⟨g, hg⟩

end TopologyByExample.OpenProblems.Resolved.Motion
