/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBridgeLevels
import TopologyByExample.Crosswalk.AssertDecl

/-!
# High-splitting families in the ambient universe

A tuple of branches on a finite index set can be represented by a graph
on a finite ordinal, using the ordinal indices of the branches. A family
with no pair exhibiting simultaneous high splits then gives a family of
the same size with that property in the other representation. This gives
the equivalence of the internal and external existence statements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular

namespace Bridge

/-- Identify a finite type of positions with the members of its finite ordinal. -/
def positions (n : ℕ) : Fin n ≃ zfNat.{0} n :=
  Equiv.ofBijective (fun i ↦ ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt⟩) (by
    refine ⟨fun _ _ h ↦ Fin.ext (zfNat_injective (congrArg Subtype.val h)), ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩)

variable {B : Set Branch} {R C : ZFSet.{0}} {c : I → ℕ}

theorem Rows.of_rich (r : Rows B R)
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    (h : Rich Set.univ A H R C) {J : Type} [Finite J] (E : Set (J → B))
    (he : aleph 1 < #E) (N : ℕ) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c N (x j).val (y j).val := by
  let k := Nat.card J
  let e := (Finite.equivFin J).trans (positions k)
  let g (x : E) := funGraph (zfNat k) (fun i ↦ (r.index (x.val (e.symm i))).val)
  have hval (x : E) (j : J) : apply (g x) (e j).val = (r.index (x.val j)).val := by
    dsimp only [g]
    rw [apply_funGraph _ (e j).property, Subtype.coe_eta, Equiv.symm_apply_apply]
  have hinj : Injective g := by
    intro x y heq
    refine Subtype.ext (funext fun j ↦ r.index.injective (Subtype.ext ?_))
    rw [← hval x j, ← hval y j, heq]
  by_contra hb
  have hs : HasInjectionIn Set.univ (ZFSet.range g) H := by
    apply h _ (zfNat_mem_omega k) _ (zfNat_mem_omega N) _ (Set.mem_univ _)
    · intro x hx
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
      exact isFunc_funGraph fun i ↦ (r.index (a.val (e.symm i))).property
    intro x hx y hy hm
    obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
    obtain ⟨b, rfl⟩ := ZFSet.mem_range.mp hy
    by_contra hn
    refine hb ⟨a.val, a.property, b.val, b.property,
      fun h ↦ hn (congrArg g (Subtype.ext h)), fun j ↦ r.of_high hc ?_⟩
    rw [← hval a j, ← hval b j]
    exact hm _ (e j).property
  exact he.not_ge ((mk_le_card_range hinj).trans
    ((hasInjectionIn_univ_iff.mp hs).trans_eq card_aleph1In_univ))

theorem Rows.to_rich (r : Rows B R)
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    (h : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
      ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c n (x j).val (y j).val) :
    Rich Set.univ A H R C := by
  intro n hn N hN S _ hS hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
  let e := positions k
  let g (x : S) (j : Fin k) := r.index.symm
    ⟨_, apply_mem_codomain (hS _ x.property) (e j).property⟩
  have hval (x : S) (j : Fin k) : (r.index (g x j)).val = apply x.val (e j).val := by
    dsimp only [g]
    rw [Equiv.apply_symm_apply]
  have heq (x y : S)
      (hp : ∀ j, SingularTests.High c m (g x j).val (g y j).val) : x = y := by
    refine Subtype.ext (hm _ x.property _ y.property (fun i hi ↦ ?_))
    obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
    have hji : (e j).val = i := congrArg Subtype.val hj
    rw [← hji, ← hval, ← hval]
    exact r.to_high hc (hp j)
  have hinj : Injective g := by
    intro x y he
    apply heq
    rw [he]
    exact fun _ _ _ h ↦ (h rfl).elim
  have hb : #(Set.range g) ≤ aleph 1 := by
    by_contra! hlt
    obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, hp⟩ := h _ hlt m
    exact hne (congrArg g (heq x y hp))
  have hi : S.card ≤ #(Set.range g) :=
    card_le_mk (g := fun x : S ↦ ⟨g x, Set.mem_range_self x⟩)
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact hasInjectionIn_univ_iff.mpr ((hi.trans hb).trans_eq card_aleph1In_univ.symm)

end Bridge

open Bridge

/-- The internal predicate in the universe expresses exactly the external
existence of a family of ℵ_ω branches. -/
theorem existsFamilyIn_univ_iff :
    ExistsFamilyIn (Set.univ : Set ZFSet.{0}) ↔
      Nonempty (SingularTests.Family (aleph.{0} Ordinal.omega0)) := by
  constructor
  · rintro ⟨R, _, C, _, hc, hs, hp, hr⟩
    obtain ⟨B, hb, ⟨r⟩⟩ := of_separated hs
    obtain ⟨c, h⟩ := of_boundedColors hc
    exact ⟨⟨c, B, hb, r.prefixes hp, r.of_rich h hr⟩⟩
  · rintro ⟨f⟩
    obtain ⟨R, ⟨r⟩⟩ := to_rows f.mk_B
    obtain ⟨C, hc, h⟩ := to_boundedColors f.color
    exact ⟨R, Set.mem_univ _, C, Set.mem_univ _, hc, r.separated,
      r.smallLevels f.prefixes, r.to_rich h f.rich⟩

assert_standard_axioms existsFamilyIn_univ_iff

end TopologyByExample.Forcing.Singular
