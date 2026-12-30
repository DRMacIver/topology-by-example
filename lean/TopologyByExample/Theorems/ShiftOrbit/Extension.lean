/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Step
public import TopologyByExample.Theorems.ShiftOrbit.Glue

/-!
# Extending correspondences between closed discrete subsets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

namespace Patches

variable {X I : Type*} [TopologicalSpace X] {p q : I → X}

theorem partner (hc : ¬ HasIsolatedPoint X) (hp : Marked p) (hq : Marked q) {x : X}
    (U : Set X) (ho : IsOpen U) (hn : U.Nonempty) (hi : ∀ i, x = p i → q i ∈ U) :
    ∃ y ∈ U, Related p q x y := by
  by_cases h : x ∈ range p
  · obtain ⟨i, rfl⟩ := h
    exact ⟨q i, hi i rfl, fun _ ↦ hp.inj.eq_iff.trans hq.inj.eq_iff.symm⟩
  obtain ⟨y, hy, hey⟩ := hq.spare hc ho hn
  exact ⟨y, hy, fun i ↦ ⟨fun he ↦ (h ⟨i, he.symm⟩).elim, fun he ↦ (hey ⟨i, he.symm⟩).elim⟩⟩

variable [T1Space X] [ZeroDimensionalSpace X] [HomogeneousSpace X]

/-- Two nonempty countable open subsets of the same crowded
zero-dimensional homogeneous T₁ space are homeomorphic, even with a
prescribed correspondence on closed discrete sets. -/
theorem Rest.matching (r : Rest p q) (hc : ¬ HasIsolatedPoint X)
    (hp : Marked p) (hq : Marked q) (hu : r.u.Countable) (hv : r.v.Countable) :
    ∃ e : r.u ≃ₜ r.v, ∀ z, Related p q z.val (e z).val := by
  let A := {t ∈ r.u ×ˢ r.v | Related p q t.1 t.2}
  have hl (x : X) (hx : x ∈ r.u) : ∃ y, (x, y) ∈ A := by
    obtain ⟨y, hy, h⟩ := partner hc hp hq _ r.hv r.nv fun i he ↦ (r.sync i).mp (he ▸ hx)
    exact ⟨y, ⟨hx, hy⟩, h⟩
  have hr (y : X) (hy : y ∈ r.v) : ∃ x, (x, y) ∈ A := by
    obtain ⟨x, hx, h⟩ := partner hc hq hp _ r.hu r.nu fun i he ↦ (r.sync i).mpr (he ▸ hy)
    exact ⟨x, ⟨hx, hy⟩, h.symm⟩
  have hn : A.Nonempty := by
    obtain ⟨x, hx⟩ := r.nu
    obtain ⟨y, hy⟩ := hl x hx
    exact ⟨(x, y), hy⟩
  have ha : A.Countable := (hu.prod hv).mono fun _ h ↦ h.1
  obtain ⟨d, hd⟩ := ha.exists_eq_range hn
  have next (n : ℕ) (t : Rest p q) : ∃ s, Step t s (d n).1 (d n).2 :=
    t.step hc hp hq (show d n ∈ A from hd.symm ▸ mem_range_self _).2
  choose f hf using next
  let t : ℕ → Rest p q := Nat.rec (motive := fun _ ↦ Rest p q) r f
  have ht (n : ℕ) : Step (t n) (t (n + 1)) (d n).1 (d n).2 := hf n (t n)
  refine glue (fun n ↦ (t n).u) (fun n ↦ (t n).v) (Related p q)
    (fun n ↦ (ht n).su) (fun n ↦ (ht n).sv) (fun n ↦ (ht n).ou) (fun n ↦ (ht n).ov)
    ?_ ?_ (fun n ↦ (ht n).matched)
  · intro x hx
    obtain ⟨y, hy⟩ := hl x hx
    obtain ⟨n, he⟩ := (show (x, y) ∈ range d from hd ▸ hy)
    exact ⟨n + 1, by simpa only [he] using (ht n).nx⟩
  intro y hy
  obtain ⟨x, hx⟩ := hr y hy
  obtain ⟨n, he⟩ := (show (x, y) ∈ range d from hd ▸ hx)
  exact ⟨n + 1, by simpa only [he] using (ht n).ny⟩

/-- Two nonempty countable open sets are homeomorphic by a map extending any given bijection
between closed discrete subsets of them. -/
theorem matching_subsets (hc : ¬ HasIsolatedPoint X) {U V A B : Set X}
    (hu : IsOpen U) (nu : U.Nonempty) (cu : U.Countable)
    (hv : IsOpen V) (nv : V.Nonempty) (cv : V.Countable)
    (ha : IsClosed A) (da : IsDiscrete A) (hb : IsClosed B) (db : IsDiscrete B)
    (au : A ⊆ U) (bv : B ⊆ V) (f : A ≃ B) :
    ∃ e : U ≃ₜ V, ∀ x : A, (e ⟨x.val, au x.property⟩).val = (f x).val := by
  let p : A → X := Subtype.val
  let q : A → X := Subtype.val ∘ f
  have rp : range p = A := Subtype.range_val
  have rq : range q = B := by
    rw [show q = Subtype.val ∘ f from rfl, f.surjective.range_comp]
    exact Subtype.range_val
  have hp : Marked p := ⟨Subtype.val_injective, rp.symm ▸ ha, rp.symm ▸ da⟩
  have hq : Marked q := ⟨Subtype.val_injective.comp f.injective, rq.symm ▸ hb, rq.symm ▸ db⟩
  let r : Rest p q := ⟨U, V, hu, hv, nu, nv,
    fun i ↦ ⟨fun _ ↦ bv (f i).property, fun _ ↦ au i.property⟩⟩
  obtain ⟨e, he⟩ := r.matching hc hp hq cu cv
  exact ⟨e, fun x ↦ (he ⟨x.val, au x.property⟩ x).mp rfl⟩

/-- Without marks there is no constraint on a pair of open sets. -/
theorem open_homeomorphic (hc : ¬ HasIsolatedPoint X)
    {U V : Set X} (hu : IsOpen U) (nu : U.Nonempty) (cu : U.Countable)
    (hv : IsOpen V) (nv : V.Nonempty) (cv : V.Countable) : Nonempty (U ≃ₜ V) := by
  let p : Empty → X := Empty.elim
  have he : range p = ∅ := eq_empty_of_forall_notMem (by rintro _ ⟨i, _⟩; exact i.elim)
  have hp : Marked p := ⟨fun i ↦ i.elim, he.symm ▸ isClosed_empty,
    he.symm ▸ (subsingleton_empty (α := X)).isDiscrete⟩
  let r : Rest p p := ⟨U, V, hu, hv, nu, nv, fun i ↦ i.elim⟩
  obtain ⟨e, _⟩ := r.matching hc hp hp cu cv
  exact ⟨e⟩

/-- Every bijection between two closed discrete subsets extends to
a self-homeomorphism. -/
theorem extend_marked [Countable X] [Nonempty X] (hc : ¬ HasIsolatedPoint X)
    {A B : Set X} (ha : IsClosed A) (da : IsDiscrete A)
    (hb : IsClosed B) (db : IsDiscrete B) (f : A ≃ B) :
    ∃ e : X ≃ₜ X, ∀ x : A, e x = (f x).val := by
  let p : A → X := Subtype.val
  let q : A → X := Subtype.val ∘ f
  have rp : range p = A := Subtype.range_val
  have rq : range q = B := by
    rw [show q = Subtype.val ∘ f from rfl, f.surjective.range_comp]
    exact Subtype.range_val
  have hp : Marked p := ⟨Subtype.val_injective, rp.symm ▸ ha, rp.symm ▸ da⟩
  have hq : Marked q := ⟨Subtype.val_injective.comp f.injective, rq.symm ▸ hb, rq.symm ▸ db⟩
  let r : Rest p q := ⟨univ, univ, isOpen_univ, isOpen_univ, univ_nonempty, univ_nonempty,
    fun _ ↦ Iff.rfl⟩
  obtain ⟨e, he⟩ := r.matching hc hp hq countable_univ countable_univ
  let u := Homeomorph.Set.univ X
  exact ⟨u.symm.trans (e.trans u), fun x ↦ (he (u.symm x) x).mp rfl⟩

end Patches

end TopologyByExample.ShiftOrbit
