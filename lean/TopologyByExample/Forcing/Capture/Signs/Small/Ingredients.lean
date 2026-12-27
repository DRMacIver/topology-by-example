/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arity
public import TopologyByExample.Forcing.Capture.Signs.Small.LettersFilter
public import TopologyByExample.Forcing.Capture.Signs.Small.Relations

/-!
# Countable sets of constants for variable names

A measurable partial function of configurations can only introduce
countably many new vertices over its arguments. Otherwise substitution
would yield two different values at one input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

omit [TransitiveModel V]

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

variable {D : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The configuration uses only the specified constants and the input vertices. -/
def Supported (F : Frame V S X B) (D x y : ZFSet.{u}) :=
  ∀ z ∈ F.supp y, z ∈ D ∨ z ∈ F.supp x

/-- A functional test has countable support over its arguments. -/
theorem supported (F : Frame V S X B) (hd : Constants V X B D)
    (ht : Binary S B G) (hu : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, G x y → G x z → y = z) :
    ∃ C, Constants V X B C ∧ D ⊆ C ∧ ∀ x ∈ S, ∀ y ∈ S, G x y → Supported F C x y := by
  have a := F.alg
  have h : Unary S B fun v ↦ G (unpack v).1 (unpack v).2 := by trace_def a [ht]
  obtain ⟨C, hc, he, hp⟩ := F.substitute D hd _ h
  refine ⟨C, hc, he, fun x hx y hy hg z hz ↦ ?_⟩
  by_contra! hno
  have hzx := F.atom hy hz
  obtain ⟨d, hdc, hd, hh⟩ := hp _ (a.pair hx hy) z hzx hno.1 (by simpa using hg)
  have hdx := hc.sub hdc
  rw [F.pair hx hy] at hd
  rw [F.swap_pair hzx hdx hx hy, F.fixed hzx hdx hx hno.2 (fun e ↦ hd (.inl e)),
    unpack_pair] at hh
  have hye := hu _ hx _ hy _ (F.moved (F.vertex hzx) (F.vertex hdx) hy) hg hh
  rcases F.replace hzx hdx hy (fun e ↦ hd (.inr e)) (show z ∈ F.supp (F.swap z d y)
    from hye ▸ hz) with h | h
  · exact hno.1 ((show z = d from h).symm ▸ hdc)
  exact h.2 rfl

/-- Countably many constants suffice for an array at all natural letters. -/
theorem Array.support (hg : Array S B g) (F : Frame V S X B) (hd : Constants V X B D) :
    ∃ C, Constants V X B C ∧ D ⊆ C ∧ ∀ x ∈ S, ∀ l ∈ ZFSet.omega,
      Supported F C x (atLetter g x l) := by
  obtain ⟨C, hc, he, hs⟩ := supported F hd (binary_row F.alg hg.mem)
    (fun _ _ _ _ _ _ p q ↦ (isFunction_of_isFunc hg.func).2 _ _ _ p q)
  refine ⟨C, hc, he, fun x hx l hl ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  have h := hs _ (F.alg.pair hx (F.alg.nat hl)) _
    (hg.name hx hl) ((hg.at_iff hx hl).mpr rfl)
  rwa [Supported, F.pair hx (F.alg.nat hl), F.supp_nat, Set.union_empty] at h

/-- Finitely many arrays admit a common countable supply of constants. -/
theorem supports (F : Frame V S X B) (hd : Constants V X B D)
    {T : Set ZFSet.{u}} (ht : T.Finite) (ha : ∀ f ∈ T, Array S B f) :
    ∃ C, Constants V X B C ∧ D ⊆ C ∧ ∀ f ∈ T, ∀ x ∈ S, ∀ l ∈ ZFSet.omega,
      Supported F C x (atLetter f x l) := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact ⟨D, hd, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert f T _ _ ih =>
    obtain ⟨C, hc, he, hs⟩ := ih (fun g hg ↦ ha g (Set.mem_insert_of_mem _ hg))
    obtain ⟨C', hc', he', hs'⟩ := (ha _ (Set.mem_insert _ _)).support F hc
    refine ⟨C', hc', fun _ h ↦ he' (he h), fun g hg ↦ ?_⟩
    rcases hg with rfl | hg
    · exact hs'
    exact fun x hx l hl z hz ↦ (hs g hg x hx l hl z hz).imp (fun h ↦ he' h) id

end Germ

end TopologyByExample.Forcing.CaptureSmall
