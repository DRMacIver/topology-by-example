/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.PPoint.LimitReflect

/-!
# Slaloms over a transitive model

An extension `W` of a transitive model `V` has the slalom property when every function in `W` from
the natural numbers to a set of `V` is captured by a slalom of `V`, a sequence of finite sets whose
sizes are bounded by a width tending to infinity given in advance. We express the property in terms
of the decisions made by the conditions of a forcing poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] {A B X S D f p : ZFSet.{u}}

/-- Every finite list of members of the model lies in a countable elementary submodel. -/
theorem exists_model {xs : List ZFSet.{u}} (h : ∀ x ∈ xs, x ∈ V) :
    ∃ θ N, Model V θ N ∧ ∀ x ∈ xs, x ∈ N := by
  have key : ∃ z ∈ V, ∀ θ N, Model V θ N → z ∈ N → ∀ x ∈ xs, x ∈ N := by
    induction xs with
    | nil => exact ⟨∅, empty_mem V, fun _ _ _ _ x hx ↦ (List.not_mem_nil hx).elim⟩
    | cons y ys ih =>
      obtain ⟨z, hz, hk⟩ := ih fun x hx ↦ h x (.tail _ hx)
      refine ⟨ZFSet.pair y z, pair_mem (h y (.head _)) hz, fun θ N hm hN x hx ↦ ?_⟩
      obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
      cases hx with
      | head => exact h₁
      | tail _ hx => exact hk θ N hm h₂ x hx
  obtain ⟨z, hz, hk⟩ := key
  obtain ⟨θ, hθ, hr, h1, hzθ⟩ := exists_regular_uncountable_cardinal_with hz
  obtain ⟨N, -, hzN, hN⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ)
    (singleton_mem hz) (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hzθ) (isCountableIn_singleton hz)
  exact ⟨θ, N, ⟨hθ, hr, h1, hN⟩, hk θ N ⟨hθ, hr, h1, hN⟩ (hzN (ZFSet.mem_singleton.mpr rfl))⟩

/-- A finite union of sets of size at most `d` has at most `d` times as many elements as sets. -/
theorem encard_biUnion_le {ι α : Type*} (K : Finset ι) (f : ι → Set α) {d : ℕ∞}
    (h : ∀ i ∈ K, (f i).encard ≤ d) : (⋃ i ∈ K, f i).encard ≤ K.card * d := by
  classical
  induction K using Finset.induction_on with
  | empty => simp
  | insert y K hy ih =>
    rw [Finset.set_biUnion_insert, Finset.card_insert_of_notMem hy]
    refine (Set.encard_union_le _ _).trans ?_
    have h₁ := h y (Finset.mem_insert_self _ _)
    have h₂ := ih fun z hz ↦ h z (Finset.mem_insert_of_mem hz)
    push_cast
    rw [add_mul, one_mul, add_comm]
    exact add_le_add h₂ h₁

/-- The section of a set of pairs at a natural number. -/
def slice (S : ZFSet.{u}) (n : ℕ) : Set ZFSet.{u} := {x | ZFSet.pair (zfNat n) x ∈ S}

/-- Sections are monotone. -/
theorem slice_mono (h : A ⊆ B) (n : ℕ) : slice A n ⊆ slice B n := fun _ hx ↦ h hx

/-- The set `S` is a slalom on `X` of width `c` in the model. -/
structure Slim (V : Set ZFSet.{u}) (X : ZFSet.{u}) (c : ℕ → ℕ) (S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  sub : S ⊆ ZFSet.prod ZFSet.omega X
  bound : ∀ n, (slice S n).encard ≤ c n

omit [TransitiveModel V] in
/-- A slalom of some width is a slalom of every larger width. -/
theorem Slim.mono {c d : ℕ → ℕ} (h : Slim V X c S) (hcd : ∀ n, c n ≤ d n) : Slim V X d S :=
  ⟨h.mem, h.sub, fun n ↦ (h.bound n).trans (Nat.cast_le.mpr (hcd n))⟩

/-- A section of a set of pairs is the set of elements paired with the given number. -/
theorem slice_eq_sep (hS : S ⊆ ZFSet.prod ZFSet.omega X) (n : ℕ) :
    slice S n = {x | x ∈ ZFSet.sep (fun x ↦ ZFSet.pair (zfNat n) x ∈ S) X} := by
  ext x
  exact ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hS h)).2, h⟩,
    fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- The sections of a set of pairs in the model belong to the model. -/
theorem slice_sep_mem (hS : S ∈ V) (hX : X ∈ V) {n : ZFSet.{u}} (hn : n ∈ V) :
    ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ S) X ∈ V :=
  sep_mem_of_definable (by zfdef) hX

/-- Being a slalom of a given width is definable. -/
theorem definable_slim {c : ℕ → ℕ} {γ : ZFSet.{u}} (hc : Width V c γ) (hX : X ∈ V) :
    Definable1 V (Slim V X c) := by
  have hγ := hc.mem
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  have hd : Definable1 V fun S ↦ (∀ z ∈ S, ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair n x) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ γ ∧
      ∃ y ∈ V, (∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ S) ∧ y ⊆ X ∧ HasInjectionIn V y a := by
    zfdef [hi]
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  refine hd.of_iff fun ρ hρ ↦ ?_
  have hS := hρ 0
  constructor
  · rintro ⟨h₁, h₂⟩
    have hs : ρ 0 ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ ZFSet.mem_prod.mpr (h₁ z hz)
    refine ⟨hS, hs, fun n ↦ ?_⟩
    obtain ⟨a, -, ha, y, -, hy, hyX, hinj⟩ := h₂ _ (zfNat_mem_omega n)
    obtain rfl := hc.eq ha
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans
      ((size_le_of_injection hinj).trans_eq (size_zfNat _))
    exact (hy x (ZFSet.pair_mem_prod.mp (hs hx)).2).mpr hx
  · intro h
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mp (h.sub hz), fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hm := slice_sep_mem hS hX (hV n)
    refine ⟨_, zfNat_mem_omega _, hc.val n, _, hm, fun x hx ↦
      ZFSet.mem_sep.trans (and_iff_right hx), ZFSet.sep_subset, ?_⟩
    rw [hasInjectionIn_iff_size hm (hV _) (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat,
      size, ← slice_eq_sep h.sub]
    exact h.bound n

/-- Every function in `W` from the natural numbers to a set of `V` is captured by a slalom of `V`
of any given width tending to infinity. -/
def Slalom (V W : Set ZFSet.{u}) : Prop :=
  ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width V c γ → Grows c → (∀ n, 1 ≤ c n) →
    ∀ X ∈ V, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → ∃ S, Slim V X c S ∧ f ⊆ S

omit [TransitiveModel V] in
/-- A width in the model is a width in every larger model. -/
theorem Width.mono (hVW : V ⊆ W) {c : ℕ → ℕ} {γ : ZFSet.{u}} (h : Width V c γ) : Width W c γ :=
  ⟨hVW h.mem, h.func, h.val⟩

omit [TransitiveModel V] in
/-- A model has the slalom property over itself. -/
theorem Slalom.refl : Slalom V V := by
  intro c γ _ _ h1 X _ f hf hfun
  refine ⟨f, ⟨hf, hfun.1, fun n ↦ ?_⟩, fun _ h ↦ h⟩
  have : slice f n ⊆ {apply f (zfNat n)} := fun x hx ↦
    (apply_eq_of_mem (isFunction_of_isFunc hfun) hx).symm
  refine (Set.encard_le_encard this).trans ?_
  rw [Set.encard_singleton]
  exact_mod_cast h1 n

end TopologyByExample.Forcing.PartitionForcing
