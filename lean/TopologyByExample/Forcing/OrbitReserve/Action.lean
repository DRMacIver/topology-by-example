/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Schedule
public import TopologyByExample.Forcing.OrbitReserve.Transport
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Equivariance of the reserved iteration

A shift transfers the product test back along an isomorphism. The extra
stages themselves use labels invariant under the same permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open Orbit.Plan OrbitProduct

namespace Scheme

variable {p : Orbit.Plan M} {q : Scheme p} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

open Orbit

private theorem reflect_allowed {V : Set ZFSet.{u}} [TransitiveModel V]
    {R S : ZFSet.{u}} (q : Scheme p)
    (hv : M.carrier ⊆ V) (hg : g ∈ Γ) (h : Allowed V W q.t q.X S)
    (he : ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair (apply (shift W Γ p.e g) i)
      (apply (shift W Γ p.e g) j) ∈ S ↔ ZFSet.pair i j ∈ R) :
    Allowed V W q.t q.X R := by
  have hc := p.layout.codes
  have ht := hv (shift_mem aleph1In_mem (finSubsetsIn_mem aleph1In_mem) hc.mem
    (mem_of_mem_finSubsetsIn aleph1In_mem hg))
  refine ⟨h.1, fun T hT ↦ (h.2 _ hT).pull (hv aleph1In_mem)
    (D := fun i j ↦ j = apply (shift W Γ p.e g) i) (by zfdef)
    (fun _ hi ↦ ⟨_, apply_mem_codomain (hc.func hg) hi, rfl⟩) ?_⟩
  rintro i hi j hj _ _ _ _ rfl rfl ⟨k, hk, h₁, h₂⟩
  have hs := apply_mem_codomain (hc.func hg) hk
  refine ⟨_, hs, (he _ hs _ hi).mp ?_, (he _ hs _ hj).mp ?_⟩ <;>
    rwa [hc.mul hg hg hk, add_self, hc.id hk]

theorem Runs.anchor (s : q.Runs B) : First B p.R :=
  (s.first (omega_subset_alephNatIn 2 ZFSet.omega_zero) (.inl rfl)).first

theorem Runs.equivariant (s : q.Runs B) (a : Action P W p.A) :
    Equivariant B p.π p.e p.C p.Y p.A hα := by
  by_cases h₀ : α = ∅ ∨ apply p.k α ∈ zfNat 3
  · exact (s.first hα h₀).equivariant s.anchor a (Orbit.Plan.plain q.plain _)
  have hn : α ≠ ∅ := fun h ↦ h₀ (.inl h)
  intro G hG g hg i hi j hj h
  have hc := p.layout.codes
  have hs := off_mem hg (apply p.C α)
  have hi' := apply_mem_codomain (hc.func hs) hi
  have hj' := apply_mem_codomain (hc.func hs) hj
  rw [labels_later hn (Orbit.Plan.plain q.plain _)]
  by_cases hk : apply p.k α ∈ zfNat 4
  swap
  · rw [s.reserved hn hk (a.generic hg hG), pair_copy, q.stable _ hs _ hi, q.stable _ hs _ hj]
    rw [s.reserved hn hk hG] at h
    exact ⟨hi', hj', (pair_copy.mp h).2.2⟩
  have h₃ := (ZFSet.mem_insert_iff.mp hk).resolve_right (fun h ↦ h₀ (.inr h))
  have ht := s.free (hα := hα) hn h₃ (a.generic hg hG)
  simp only [a.extension_eq hg hG] at ht
  rcases ht with ⟨ha, ht⟩ | ⟨-, ht⟩
  swap
  · rw [ht]
    exact ZFSet.pair_mem_prod.mpr ⟨hi', hj'⟩
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext _ hG
  have hpos := empty_mem_of_isOrdinal (isOrdinal_aleph2In.mem hα) hn
  have he (x) (hx : x ∈ W) (y) (hy : y ∈ W) := hc.order_iff hs hx hy
    (orders_move (V := (M.extend _ hG).carrier) s.anchor a hpos hv (B.aleph1_stage _ hG)
      hg hG (genericSet_mem_genericExtension _ hG.toIsFilter))
  rw [ht]
  rcases s.free (hα := hα) hn h₃ hG with ⟨-, eq⟩ | ⟨hh, -⟩
  · rw [eq] at h
    exact (he i hi j hj).mpr h
  exact (hh (reflect_allowed q hv hs ha he)).elim

theorem Runs.action (s : q.Runs B) {β} (hb : B.Index β) :
    Action (B.poset hb) W p.A := by
  induction β using ZFSet.inductionOn with
  | h β ih =>
    exact p.table.action p.layout hb fun δ hd hδ ↦
      s.equivariant (ih _ hd (B.index_lt hδ))

end Scheme

end TopologyByExample.Forcing.OrbitReserve
