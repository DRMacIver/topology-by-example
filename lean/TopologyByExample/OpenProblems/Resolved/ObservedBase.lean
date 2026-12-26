/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedSwap
public import TopologyByExample.OpenProblems.Resolved.ObservedScheme

/-!
# Colouring by sparse tables

Each table has finite support, and its label occurs strictly above level
zero. If a low coefficient is moved to a fresh real label at level zero,
all but finitely many resulting vectors have the default colour. Crucially,
this statement also holds for projective points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

variable {K : Type} [Field K]

public theorem unused (x : V I K) : ∀ᶠ a : Label in cofinite, x (0, a.val) = 0 := by
  have hi : Function.Injective (fun a : Label ↦ ((0 : ℕ), a.val)) :=
    fun _ _ h ↦ Subtype.ext (Prod.mk.inj h).2
  filter_upwards [hi.tendsto_cofinite.eventually
    x.support.finite_toSet.compl_mem_cofinite] with a ha
  exact Finsupp.notMem_support_iff.mp ha

public theorem off_axis {x : V I K} {i : I} (h : Low x i) (hi : i.2 ≠ 0) :
    ∀ n, ¬ top (x + basis K i) n := by
  intro n hn
  rcases le_or_gt n i.1 with e | e
  · have ne : i ≠ (n, 0) := fun eq ↦ hi (congrArg Prod.snd eq)
    exact (last_one h).trans_ne one_ne_zero (hn.2 i e ne)
  apply hn.1
  have hne : (n, (0 : ℝ)) ≠ i := fun eq ↦ hi (congrArg Prod.snd eq.symm)
  rw [Finsupp.add_apply, h _ e.le, basis, Finsupp.single_eq_of_ne hne, zero_add]

namespace View

variable {H Y : Type} [Group H] [MulAction H Y] {p : Y} (A : View K H Y p)

public theorem reads : Reads A.j := by
  intro x y hx hy e
  exact ⟨A.supp hx hy e, fun _ h k ↦ A.read (h.trans_ne one_ne_zero) (h.trans k.symm) e⟩

private theorem sparse_flip (x : V I K) (hx : x ≠ 0) (a : Label)
    (d : ℝ → (V I K →₀ Color)) (c : Y → Color)
    (hc : ∀ y, c y ≠ 0 → ∃ (i : I) (z : V I K), i.1 ≠ 0 ∧ Low z i ∧
      z ∈ (d i.2).support ∧ A.j (z + basis K i) = y) :
    ∃ k, ∀ᶠ b : Label in cofinite, c (A.j ((flip K a b).val • x)) = k := by
  by_cases hv : x (0, a.val) = 0
  · refine ⟨c (A.j x), ?_⟩
    filter_upwards [unused x] with b hb
    rw [flip_fixed a b hv hb]
  refine ⟨0, ?_⟩
  have fresh := (eventually_all_finset x.support).mpr fun i _ ↦
    (eventually_all_finset (d i.2).support).mpr fun z _ ↦ unused z
  filter_upwards [fresh] with b hb
  by_contra hn
  obtain ⟨i, z, hi, hl, hz, he⟩ := hc _ hn
  have hs := A.supp (shifted_ne hl) (Line.nonzero (flip K a b) hx) he
  have hia : i ≠ (0, a.val) := fun e ↦ hi (congrArg Prod.fst e)
  have hib : i ≠ (0, b.val) := fun e ↦ hi (congrArg Prod.fst e)
  have hix : i ∈ x.support := by
    have h : i ∈ ((flip K a b).val • x).support :=
      hs ▸ Finsupp.mem_support_iff.mpr ((last_one hl).trans_ne one_ne_zero)
    rw [Finsupp.mem_support_iff, flip_apply, Equiv.swap_apply_of_ne_of_ne hia hib] at h
    exact Finsupp.mem_support_iff.mpr h
  have hm : (0, b.val) ∈ ((flip K a b).val • x).support := by
    rw [Finsupp.mem_support_iff, flip_apply, Equiv.swap_apply_right]
    exact hv
  rw [← hs, Finsupp.mem_support_iff, Finsupp.add_apply, hb i hix z hz, basis,
    Finsupp.single_eq_of_ne hib.symm, zero_add] at hm
  exact hm rfl

/-- A colour table for every label above level zero. Swapping one low label
with another gives an eventually constant colour at every point. -/
public theorem sparse (d : ℝ → (V I K →₀ Color)) (hp : A.r p ≤ 1)
    (rep : ∀ y, y = p ∨ ∃ x : V I K, x ≠ 0 ∧ A.j x = y)
    (τ : Label → Label → H) (ht : ∀ a b, A.π (τ a b) = (flip K a b).val)
    (fix : ∀ a b, τ a b • p = p) :
    ∃ c : Y → Color, c p = 0 ∧
      (∀ u : Test K, u.val.1.1 ≠ 0 → c (obs A.j u) = d u.val.1.2 u.val.2) ∧
      ∀ y a, ∃ k, ∀ᶠ b : Label in cofinite, c (τ a b • y) = k := by
  classical
  let f (u : Test K) : Color := if u.val.1.1 = 0 then 0 else d u.val.1.2 u.val.2
  let c := Function.extend (obs A.j) f (fun _ ↦ 0)
  have hc (y : Y) (hy : c y ≠ 0) :
      ∃ (i : I) (z : V I K), i.1 ≠ 0 ∧ Low z i ∧
        z ∈ (d i.2).support ∧ A.j (z + basis K i) = y := by
    by_cases he : ∃ u, obs A.j u = y
    · obtain ⟨u, rfl⟩ := he
      unfold c at hy
      rw [(obs_injective A.reads).extend_apply] at hy
      unfold f at hy
      split at hy
      · exact (hy rfl).elim
      next h =>
        exact ⟨_, _, h, u.property, Finsupp.mem_support_iff.mpr hy, rfl⟩
    exact (hy (Function.extend_apply' _ _ _ he)).elim
  refine ⟨c, ?_, ?_, ?_⟩
  · by_contra hn
    obtain ⟨i, z, hi, hl, _, he⟩ := hc p hn
    have hump := (congrArg A.r he).trans_le hp
    rw [A.rank _ (shifted_ne hl)] at hump
    have h : i.1 + 1 ≤ 1 := (Finset.le_sup (f := fun j : I ↦ j.1 + 1)
      (Finsupp.mem_support_iff.mpr ((last_one hl).trans_ne one_ne_zero))).trans hump
    omega
  · intro u hu
    exact ((obs_injective A.reads).extend_apply f (fun _ ↦ 0) u).trans (ite_eq_right hu)
  intro y a
  rcases rep y with rfl | ⟨x, hx, rfl⟩
  · exact ⟨c _, Eventually.of_forall fun b ↦ congrArg c (fix a b)⟩
  obtain ⟨k, hk⟩ := A.sparse_flip x hx a d c hc
  refine ⟨k, ?_⟩
  filter_upwards [hk] with b hb
  rw [A.act _ _ hx, ht, hb]

end View

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
