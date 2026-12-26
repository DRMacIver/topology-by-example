/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Sections

/-!
# Reading ordinary internal Baire functions

The reading of a function on the internal natural numbers is unique.
It determines the graph, and it relates the existing domination predicate
on graphs to eventual domination of ordinary Baire reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

/-- A Baire real is the reading of g on the natural numbers of the model. -/
def ReadsReal (g : ZFSet.{u}) (x : ℕ → ℕ) : Prop :=
  ∀ n k, pair (zfNat n) (zfNat k) ∈ g ↔ x n = k

variable {f g T i : ZFSet.{u}} {x y : ℕ → ℕ}

theorem Reads.toReal (h : Reads T i x) : ReadsReal (sectionGraph T i) x :=
  fun n k => (sectionGraph_iff _ _ _ _).trans (h n k)

theorem ReadsReal.unique (h : ReadsReal f x) (k : ReadsReal f y) : x = y :=
  funext fun n => (h n (y n)).mp ((k n (y n)).mpr rfl)

theorem readsReal_of_func (h : IsFunc omega omega g) : ∃ x, ReadsReal g x := by
  choose x hx using fun n => mem_omega_iff.mp (apply_mem_codomain h (zfNat_mem_omega n))
  refine ⟨x, fun n k => ?_⟩
  have hm := pair_apply_mem (isFunction_of_isFunc h)
    ((dom_eq_of_isFunc h).symm ▸ zfNat_mem_omega n)
  rw [hx] at hm
  refine ⟨fun he => zfNat_injective ((h.2 _ (zfNat_mem_omega n)).unique hm he), ?_⟩
  rintro rfl
  exact hm

theorem ReadsReal.apply_eq (h : ReadsReal g x) (hg : IsFunc omega omega g) (n : ℕ) :
    apply g (zfNat n) = zfNat (x n) :=
  apply_eq_of_mem (isFunction_of_isFunc hg) ((h n _).mpr rfl)

theorem ReadsReal.subset (h : ReadsReal f x) (k : ReadsReal g x) (hf : IsFunc omega omega f) :
    f ⊆ g := by
  intro a ha
  obtain ⟨n, hn, m, hm, rfl⟩ := mem_prod.mp (hf.1 ha)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  exact (k n m).mpr ((h n m).mp ha)

theorem ReadsReal.eq (h : ReadsReal f x) (k : ReadsReal g x)
    (hf : IsFunc omega omega f) (hg : IsFunc omega omega g) : f = g :=
  ZFSet.ext fun _ => ⟨fun ha => h.subset k hf ha, fun ha => k.subset h hg ha⟩

theorem ReadsReal.eventuallyLe (h : ReadsReal f x) (k : ReadsReal g y)
    (hf : IsFunc omega omega f) (hg : IsFunc omega omega g) :
    EventuallyLe f g ↔ ∃ N, ∀ n ≥ N, x n ≤ y n := by
  constructor
  · rintro ⟨N, hN, he⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    refine ⟨N, fun n hn => ?_⟩
    have hle := he _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    rw [h.apply_eq hf, k.apply_eq hg, zfNat_subset_iff] at hle
    exact hle
  · rintro ⟨N, he⟩
    refine ⟨_, zfNat_mem_omega N, fun m hm hle => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    rw [h.apply_eq hf, k.apply_eq hg, zfNat_subset_iff]
    exact he n (zfNat_subset_iff.mp hle)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem readsReal_inside (hg : g ∈ omegaFunsIn N) : ∃ x, Inside N x ∧ ReadsReal g x := by
  obtain ⟨x, hx⟩ := readsReal_of_func (mem_omegaFunsIn.mp hg).2
  exact ⟨x, inside_iff.mpr ⟨g, hg, hx⟩, hx⟩

theorem id_mem_omegaFunsIn : idFunc omega ∈ omegaFunsIn N :=
  mem_omegaFunsIn.mpr ⟨idFunc_mem TransitiveModel.omega_mem, (isBijection_idFunc omega).1.1⟩

end TopologyByExample.Forcing.Reflection
