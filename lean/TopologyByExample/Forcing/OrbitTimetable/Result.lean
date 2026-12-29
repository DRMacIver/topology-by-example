/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Plan
public import TopologyByExample.Forcing.OrbitReserve.Copies
import TopologyByExample.Forcing.OrbitDow.Schedule
import TopologyByExample.Forcing.OrbitProduct.Values

/-!
# Revisiting fixed orders within a product schedule

The first four stage types recur with every pair of names. A separate
type repeats each member of a prescribed family of ground preorders.
A surjection invariant under shifts lets us use copies of the ground
preorders while retaining the same action on all labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTimetable

open TransitiveModel

variable {M : CTM.{u}} {R D π N z j X : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

private theorem enumeration (hg : GCHIn M.carrier) (hX : X ∈ M.carrier) (hn : ∅ ≠ X)
    (hp : ∀ S ∈ X, Hechler.IsPre W S) : HasSurjectionIn M.carrier κ X := by
  have hw := aleph1In_mem (M := M.carrier)
  have hκ := aleph2In_mem (M := M.carrier)
  have hww := prod_mem hw hw
  have hi : X ⊆ powersetIn M.carrier (ZFSet.prod W W) :=
    fun S hs ↦ (mem_powersetIn hww).mpr ⟨trans hX hs, (hp S hs).sub⟩
  obtain ⟨S, hs⟩ : ∃ S, S ∈ X := by
    by_contra hh
    exact hn ((ZFSet.eq_empty _).mpr fun s h ↦ hh ⟨s, h⟩).symm
  refine hasSurjectionIn_of_hasInjectionIn hX hκ hs
    (hasInjectionIn_trans hX (powersetIn_mem hww) hκ (hasInjectionIn_of_subset hX hi) ?_)
  exact hasInjectionIn_trans (powersetIn_mem hww) (powersetIn_mem hw) hκ
    (hasInjectionIn_powersetIn_of_hasInjectionIn hww hw
      (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In))
    (hg _ hw isCardinalIn_aleph1In omega_subset_aleph1In)

private theorem schedule (hg : GCHIn M.carrier) (hX : X ∈ M.carrier) (hn : ∅ ≠ X)
    (hp : ∀ S ∈ X, Hechler.IsPre W S) :
    ∃ F U k c, OrbitList.Lists M F U k c ∧
      ∃ d ∈ M.carrier, (∀ α ∈ κ, apply d α ∈ X) ∧
        ∀ S ∈ X, ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply k β ∉ zfNat 4 ∧ apply d β = S := by
  have hκ := aleph2In_mem (M := M.carrier)
  obtain ⟨m, r, raw, s⟩ := OrbitDow.exists_slots hg
  have hm := s.tag_mem
  have hr := s.index_mem
  let A := ZFSet.sep (fun i ↦ apply m i = ∅) κ
  have hA : A ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
  obtain ⟨F, U, k, c, hl, ht⟩ := s.lists hg hA fun _ hi _ h ↦ ZFSet.mem_sep.mpr ⟨hi, h⟩
  obtain ⟨f, hf, hff, hfs⟩ := enumeration hg hX hn hp
  obtain ⟨d, hd, hdf, he⟩ := exists_selector_of_definable hκ hX
    (P := fun i S ↦ S = apply f (apply r i)) (by zfdef) fun _ hi ↦
      ⟨_, apply_mem_codomain hff (apply_mem_codomain s.index hi), rfl⟩
  refine ⟨F, U, k, c, hl, d, hd, fun _ hi ↦ apply_mem_codomain hdf hi, ?_⟩
  intro S hs α hα
  obtain ⟨ξ, hξ, h⟩ := hfs S hs
  obtain ⟨β, hβ, hαβ, -, hb, hm', -⟩ := s.late _ (empty_mem M.carrier)
    (ZFSet.empty_subset _) ξ hξ _ (omega_subset_alephNatIn 2 (zfNat_mem_omega 1)) α hα
  refine ⟨β, hβ, hαβ, fun hk ↦ zfNat_one_ne_empty
    (hm'.symm.trans (ZFSet.mem_sep.mp ((ht β hβ).mpr hk)).2), ?_⟩
  rw [he β hβ, hb]
  exact apply_eq_of_mem (isFunction_of_isFunc hff) h

/-- Fix the tree and the family of ground orders before choosing the book. -/
theorem exists_plan (h : OrbitTree.Start M.carrier R D π N z j) (hg : GCHIn M.carrier)
    (hX : X ∈ M.carrier) (hn : ∅ ≠ X) (hp : ∀ S ∈ X, Hechler.IsPre W S) :
    ∃ p : Orbit.Plan M, p.R = R ∧ p.D = D ∧ p.N = N ∧ p.z = z ∧ p.Y = ∅ ∧
      ∃ w ∈ M.carrier, OrbitReserve.Labels W w ∧
        (∀ g ∈ Γ, ∀ i ∈ W, apply w (apply (OrbitProduct.shift W Γ p.e g) i) = apply w i) ∧
        ∃ d ∈ M.carrier, (∀ α ∈ κ, apply d α ∈ X) ∧
          ∀ S ∈ X, ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply p.k β ∉ zfNat 4 ∧ apply d β = S := by
  obtain ⟨F, U, k, c, hl, hd⟩ := schedule hg hX hn hp
  obtain ⟨e, he⟩ := OrbitProduct.exists_codes M.carrier
  obtain ⟨w, hw, hfw, hw0, honto, hshift⟩ := he.exists_array_values
  obtain ⟨L, hL⟩ := OrbitSelection.exists_list M.carrier
  obtain ⟨C, hc, -, hfix⟩ := OrbitHulls.exists_sets hl h
  have l : Orbit.Layout M.carrier R D π N z j e C ∅ := ⟨h, he, hc, .empty⟩
  obtain ⟨A, ha⟩ := l.table
  exact ⟨⟨R, D, π, N, z, j, e, C, ∅, A, F, U, k, c, L, hg, l, ha, hl, hfix l ha, hL⟩,
    rfl, rfl, rfl, rfl, rfl, w, hw, ⟨hfw, hw0, honto⟩, hshift, hd⟩

end TopologyByExample.Forcing.OrbitTimetable
