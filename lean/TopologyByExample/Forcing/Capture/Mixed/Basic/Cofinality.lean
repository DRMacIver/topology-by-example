/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Basic.Context
public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed
public import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Countable cofinality along the horizontal forcing

The cofinality test for the vertical limit order is already decided
in the ground model. At a short limit every relevant elementary
submodel has cofinal intersection with the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ κ : ZFSet.{u}}

open PPointLimit

variable {θ σ : ZFSet.{u}}

/-- The cofinality test is absolute under ccc extensions. -/
theorem short_iff {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P)
    (hg : IsGeneric P G) (hi : i ∈ M.carrier) (ho : i.IsOrdinal) :
    Short (M.extend P hg).carrier i ↔ Short M.carrier i := by
  constructor
  · rintro ⟨X, hx, hs, hcnt, he⟩
    obtain ⟨Y, hy, hyi, hh, hxy⟩ := CaptureEvents.cover hc hg hi hx hs hcnt
    refine ⟨_, hy, hyi, hh, ZFSet.ext fun j ↦ ?_⟩
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hj
      rw [he] at hj
      obtain ⟨_, hx', h⟩ := ZFSet.mem_sUnion.mp hj
      exact ⟨_, hxy hx', h⟩
    rintro ⟨_, h, hv⟩
    exact ho.mem_trans hv (hyi h)
  rintro ⟨X, hx, hs, hc', he⟩
  have hw := subset_genericExtension P hg.one_mem
  exact ⟨_, hw hx, hs, HasInjectionIn.in_larger_model hc' hw, he⟩

/-- A bounded statement with parameters in a submodel may be witnessed there. -/
theorem find_in (hk : Model V θ K) {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ K) {S : ZFSet.{u} → Prop}
    (he : ∀ x ∈ heredCardLtIn V θ, R (envCons x ρ) ↔ S x)
    (hx : ∃ x ∈ heredCardLtIn V θ, S x) : ∃ x ∈ K, S x := by
  obtain ⟨φ, -, hφ⟩ := hr
  have ht := heredCardLtIn_isTransitive hk.mem hk.regular.1
  have hh (x) (hx : x ∈ heredCardLtIn V θ) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x ρ) ↔ S x :=
    (hφ _ (fun _ _ hu hv ↦ ht _ hu hv) _ fun
      | 0 => hx
      | n + 1 => hk.hered (hρ n)).trans (he x hx)
  obtain ⟨x, hx, hs⟩ := hx
  obtain ⟨y, hy, hv⟩ := elemSubmodel_witness hk.elem.2.2 hρ ⟨_, hx, (hh _ hx).mpr hs⟩
  exact ⟨_, hy, (hh _ (hk.hered hy)).mp hv⟩

/-- The shortness witness can be taken in the model. -/
theorem short_in (hk : Model V θ K) (hi : i ∈ K) (hh : Short V i) :
    ∃ X ∈ K, X ⊆ i ∧ IsCountableIn V X ∧ i = ZFSet.sUnion X := by
  obtain ⟨X, hx, hs, ⟨f, hf, hfn⟩, he⟩ := hh
  have hX := subset_mem_heredCardLtIn_of_mem hk.mem hk.regular.1 hx (hk.hered hi) hs
  have hw := hk.omega_mem hi
  have hf' := subset_mem_heredCardLtIn_of_mem hk.mem hk.regular.1 hf
    (prod_mem_heredCardLtIn hk.mem hk.regular hk.omega hX (hk.hered hw)) hfn.1.1
  let S (x : ZFSet.{u}) := ∃ A g, x = ZFSet.pair A g ∧
    (∀ z ∈ A, z ∈ i) ∧ IsInjection A ZFSet.omega g ∧ i = ZFSet.sUnion A
  obtain ⟨_, hy, A, g, rfl, hs', hinj, hu⟩ := find_in hk
    (PureDelta0.bex_pair 0 ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
      ((PureDelta0.isInjection 1 4 0).and (PureDelta0.isSUnion 1 3))))
    (ρ := fun | 0 => i | _ => ZFSet.omega) (by rintro (_ | _) <;> assumption)
    (S := S) (fun _ _ ↦ Iff.rfl)
    ⟨_, pair_mem_heredCardLtIn hk.mem hk.regular hk.omega hX hf', _, _, rfl,
      fun _ hz ↦ hs hz, hfn, he⟩
  exact ⟨_, (hk.unpair hy).1, fun _ h ↦ hs' _ h, ⟨_, hk.trans (hk.unpair hy).2, hinj⟩, hu⟩

/-- The supremum of the model cuts at a short limit is the full limit. -/
theorem short_sup (hk : Model V θ K) (hi : i ∈ K) (ho : i.IsOrdinal) (hh : Short V i) :
    ZFSet.sUnion (K ∩ i) = i := by
  obtain ⟨X, hx, hs, hc, he⟩ := short_in hk hi hh
  ext j
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨_, h, hj⟩
    exact ho.mem_trans hj (ZFSet.mem_inter.mp h).2
  intro hj
  rw [he] at hj
  obtain ⟨_, hz, h⟩ := ZFSet.mem_sUnion.mp hj
  exact ⟨_, ZFSet.mem_inter.mpr ⟨hk.countable_subset hx hc hz, hs hz⟩, h⟩

end TopologyByExample.Forcing.CaptureMixed
