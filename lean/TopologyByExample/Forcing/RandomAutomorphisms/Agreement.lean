/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.CodedAction
public import TopologyByExample.Forcing.RandomAutomorphisms.BitMaps

/-!
# Rigidity gives the change under translation

On a positive set where the action on an independent block is read by a single clopen
name, the change in that name under a translation of a tail of the block is almost equal
to the value of the automorphism at the translating set, padded by zeros at the start.
Rigidity is used to compare the automorphisms at two points with the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns Set Filter
open scoped symmDiff

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)

/-- The extension is rigid over the ground model for every generic filter. -/
def RandomRigid : Prop :=
  ∀ G (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G),
    RigidOver M.carrier (M.extend _ hG).carrier

/-- A name, its support on the old reals, and its action on one independent block.
We require agreement modulo finite sets when the support and extension are unchanged. -/
structure OnCone (X : Set (ZFSet.{u} → Bool)) (S τ c : ZFSet.{u}) (e a : ℕ → ZFSet.{u}) : Prop where
  /-- The block is a ground-model injection. -/
  coord : Coord M.carrier κ a
  /-- The block misses the support. -/
  fresh : ∀ i, a i ∉ S
  /-- The name gives a lift of a noninduced automorphism. -/
  lift : ∀ x (hx : Gen hκ hω x), x ∈ X →
    BadLift (model M hκ hω hx).carrier (val (pointFilter M hκ hω x) τ)
  /-- The clopen name for the image of the block. -/
  read : ∀ x, Gen hκ hω x → x ∈ X →
    mapOf (val (pointFilter M hκ hω x) τ) {i | x (a i) = true} = valueAt c e x
  /-- In the same extension the automorphism depends only on the support. -/
  agree : ∀ x y (hx : Gen hκ hω x) (hy : Gen hκ hω y), x ∈ X → y ∈ X →
    (model M hκ hω hy).carrier = (model M hκ hω hx).carrier → (∀ ξ ∈ S, x ξ = y ξ) →
    ∀ A ∈ realsIn (model M hκ hω hx).carrier,
      mapOf (val (pointFilter M hκ hω x) τ) A =ᶠ[atTop] mapOf (val (pointFilter M hκ hω y) τ) A

variable {hκ hω} {a e : ℕ → ZFSet.{u}} {S τ c : ZFSet.{u}} {X : Set (ZFSet.{u} → Bool)}

private theorem BadLift.transfer {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {F : ZFSet.{u}} (h : BadLift V F) (hw : V = W) : BadLift W F := by
  subst W
  exact h

/-- Starting with a failure of the inducing-relation property, choose a condition and
an independent block on which the image can be read uniformly. -/
theorem exists_onCone (hr : RandomRigid hκ hω) {μ : ZFSet.{u}} (hκc : IsCardinalIn M.carrier κ)
    (hμ : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ) (hlt : μ ∈ κ)
    (hs : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (h : ¬ AutomorphismsInducedIn (M.extend _ hG).carrier) :
    ∃ p ∈ G, ∃ S, Small M.carrier μ S ∧ ∃ τ, ∃ c ∈ M.carrier, IsLevelCode c ∧
      ∃ e, Coord M.carrier κ e ∧ ∃ a, OnCone hκ hω (randomSet p) S τ c e a := by
  obtain ⟨p, hp, τ, hτ, hn, S, hsS, hb, hS⟩ := exists_badLift_supported hκ hω hμ hc hw hs hG h
  obtain ⟨a, ha, hf⟩ := exists_coord_notMem hμ hc hw hκ hκc hlt hsS
  obtain ⟨q, hq, hqp, e, he, c, hcM, hcl, hread⟩ :=
    exists_coded_action hκ hω hG hp hτ hn hb ha
  have hl (x) (hx : Gen hκ hω x) (hxp : x ∈ randomSet q) :=
    hb _ hx ⟨hG.subset hp, hqp hxp⟩
  refine ⟨q, hq, S, hsS, τ, c, hcM, hcl, e, he, a, ha, hf, hl, hread,
    fun x y hx hy hxp hyp heq hxy A hA ↦ ?_⟩
  have hxF := hl _ hx hxp
  have hyF := hl _ hy hyp
  have hyF' := hyF.transfer heq
  exact (hr _ hx).agree (subset_model hκ hω hx) hxF.mem hyF'.mem hxF.func hyF'.func
    hxF.modLift hyF'.modLift (fun B hB ↦ by
      rw [hS _ _ hx hy (hqp hxp) (hqp hyp) hxy B hB]) hA

private theorem tosses_addAt_tail (ha : a.Injective) (k : ℕ) (C : Set ℕ) (x : ZFSet.{u} → Bool) :
    {i | addAt (fun m ↦ a (k + m)) C x (a i) = true} =
      {i | x (a i) = true} ∆ pad k C := by
  ext i
  have hm : (∃ m ∈ C, a (k + m) = a i) ↔ i ∈ pad k C := by
    simp only [pad, mem_ofPred_eq, ha.eq_iff]
    exact exists_congr fun _ ↦ and_comm.trans (and_congr_left' eq_comm)
  rw [mem_symmDiff, mem_ofPred_eq, mem_ofPred_eq, addAt]
  by_cases hi : i ∈ pad k C <;> cases h : x (a i) <;> simp [hm, hi]

/-- Changing a tail of the independent block misses the support. -/
theorem OnCone.off_support (h : OnCone hκ hω X S τ c e a) (k : ℕ) (C : Set ℕ)
    (x : ZFSet.{u} → Bool) : ∀ ξ ∈ S, x ξ = addAt (fun i ↦ a (k + i)) C x ξ := by
  intro ξ hξ
  refine (addAt_of_notMem ?_).symm
  rintro ⟨i, rfl⟩
  exact h.fresh _ hξ

/-- The change under any translation of the tail equals the value at the translating
set modulo finite sets. -/
theorem OnCone.additive (h : OnCone hκ hω X S τ c e a) (k : ℕ) :
    Additive hκ hω c e (fun i ↦ a (k + i)) X fun x C ↦
      mapOf (val (pointFilter M hκ hω x) τ) (pad k C) := by
  constructor
  · intro x hx C hC hy heq hxX hyX
    let y := addAt (fun i ↦ a (k + i)) C x
    let A := {i | x (a i) = true}
    have hA : A ∈ realsIn (model M hκ hω hx).carrier := real_tosses hκ hω hx h.coord
    have hB : {i | y (a i) = true} ∈ realsIn (model M hκ hω hx).carrier :=
      heq ▸ real_tosses hκ hω hy h.coord
    have h1 := (h.lift _ hx hxX).modLift.symmDiff hA (real_pad hC k)
    have h2 := h.agree _ _ hx hy hxX hyX heq (h.off_support k C x) _ hB
    rw [show {i | y (a i) = true} = A ∆ pad k C from tosses_addAt_tail h.coord.injective k C x]
      at h2
    filter_upwards [eventuallyEqSet_iff.mp (h2.symm.trans h1)] with n hn
    rw [change_eq_true, ← h.read _ hx hxX, ← h.read _ hy hyX,
      tosses_addAt_tail h.coord.injective, hn, mem_symmDiff]
    tauto
  · intro x hx E hy heq hxX hyX C hC
    exact eventuallyEqSet_iff.mp
      (h.agree _ _ hx hy hxX hyX heq (h.off_support k E x) _ (real_pad hC k))

end TopologyByExample.RandomAutomorphisms
