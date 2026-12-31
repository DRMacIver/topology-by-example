/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Bounds
public import TopologyByExample.Forcing.RandomFree.Approximations
public import TopologyByExample.Forcing.RandomFree.Preservation
import TopologyByExample.Forcing.RandomSampling.Dominated

/-!
# Dense sets of conditions reaching high points

Fix a uniform ultrafilter and take the limit of the columns. Beyond the
support of the limit every finite set has an assignment avoiding this
limit, hence avoiding almost all columns. High columns therefore give
points that can be added to a given condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ s F β : ZFSet.{u}}

/-- A fresh point can be added when the old points have a suitable assignment
for its column and the point misses the supports of all earlier promises. -/
theorem Condition.add (h : Condition V T θ s F) (ht : Sparse V T) (hb : β ∈ W) (hθ : θ ∈ β)
    (hc : Fits s (column V T β) ∅ ∅ ZFSet.omega)
    (hfree : ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ F →
      ∀ n ∈ ZFSet.omega, ZFSet.pair β n ∉ d) :
    Condition V T θ (s ∪ {β}) (insert (ZFSet.pair (column V T β) (ZFSet.pair ∅ ∅)) F) := by
  have hw := aleph1In_mem (M := V)
  have hs := finite_of_mem_finSubsetsIn hw h.points
  have hβ := singleton_mem_finSubsetsIn hw hb
  have hf := finite_of_mem_finSubsetsIn hw hβ
  refine ⟨union_mem_finSubsetsIn hw h.points hβ, ?_,
    insert_mem_finSubsetsIn (promises_mem ht.mem) (mem_promises.mpr
      ⟨approximated_column ht.mem hb, empty_mem_finSubsetsIn hw, ZFSet.omega_zero⟩) h.tasks,
    ?_, ?_⟩
  · intro x hx
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact h.above x hx
    · rwa [ZFSet.mem_singleton.mp hx]
  · intro x hx
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact ZFSet.mem_insert_of_mem _ (h.columns x hx)
    · rw [ZFSet.mem_singleton.mp hx]
      exact ZFSet.mem_insert _ _
  · intro d t k hp
    rcases ZFSet.mem_insert_iff.mp hp with he | hz
    · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      refine hc.extend hs hf ZFSet.omega_zero fun x hx _ n hn hh ↦ ?_
      obtain rfl := ZFSet.mem_singleton.mp hx
      exact ZFSet.mem_irrefl _ (ht.lt _ hb _ hb n hn (mem_sectionIn.mp hh).2)
    · refine (h.fits d t k hz).extend hs hf (h.task ht.mem hz).2.2 fun x hx _ ↦ ?_
      rw [ZFSet.mem_singleton.mp hx]
      exact hfree d t k hz

/-- Conditions with a point above any given ordinal are dense. -/
@[expose] def Reaches (ht : T ∈ V) (hθ : θ ∈ W) : Prop :=
  ∀ p ∈ (order ht hθ).P, ∀ γ ∈ W, ∃ q, (order ht hθ).Le q p ∧ ∃ β ∈ fst q, γ ∈ β

/-- An ultrafilter extending a uniform ultrafilter of the model concentrates on every tail. -/
theorem eventually_above {U : ZFSet.{u}} {𝒰 : Ultrafilter ZFSet.{u}}
    (hu : IsUniformUltrafilterIn V U) (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X)
    {γ : ZFSet.{u}} (hγ : γ ∈ W) : ∀ᶠ ξ : ZFSet.{u} in 𝒰, γ ∈ ξ :=
  (he _ (tail hu hγ)).mono fun _ h ↦ (ZFSet.mem_sep.mp h).2

/-- The support of the ultrafilter limit is a sufficient initial exclusion. -/
theorem Sparse.reaches (ht : Sparse V T) : ∃ θ, ∃ hθ : θ ∈ W, Reaches ht.mem hθ := by
  have hw := aleph1In_mem (M := V)
  obtain ⟨U, hu, hwu⟩ := exists_isUniformUltrafilterIn isCofinalAleph1In_aleph1In hw
    (fun _ h ↦ h)
  obtain ⟨𝒰, he⟩ := hu.exists_ultrafilter
  have htv := ht.mem
  have hp : Definable2 V (fun ξ z ↦ ZFSet.pair ξ z ∈ T) := by zfdef
  obtain ⟨d, hd, hlim⟩ := exists_limit hu he hwu hp fun ξ hξ ↦
    ⟨_, approximated_column ht.mem hξ, fun _ hz hx ↦ mem_sectionIn.mpr ⟨hz, hx⟩⟩
  obtain ⟨θ, hθ, hb⟩ := ht.bound d hd
  refine ⟨θ, hθ, fun p hp γ hγ ↦ ?_⟩
  have h := (decode hp).1
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hw).mp h.points
  obtain ⟨f, hfl, hfi⟩ := slots hf ZFSet.omega_zero
  have hc : Fits (fst p) d ∅ ∅ ZFSet.omega := by
    refine ⟨f, fun x hx _ ↦ ⟨hfl x hx, zfNat_mem_omega _, fun hh ↦ ?_,
      fun _ hy _ he ↦ hfi hx hy he⟩⟩
    exact ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem (hs hx)).isTransitive _ (h.above x hx)
      (hb x (hs hx) _ (zfNat_mem_omega _) hh))
  obtain ⟨α, hα, ha⟩ := h.support ht
  have high := (eventually_above hu he hθ).and (eventually_above hu he hα)
  obtain ⟨β, ⟨hβ, hγβ, hθβ, hαβ⟩, hh⟩ := (((he _ hwu).and
    ((eventually_above hu he hγ).and high)).and (hc.eventually h.points hlim)).exists
  have hnew := h.add ht hβ hθβ
    (hh (column V T β) (fun _ h ↦ (mem_sectionIn.mp h).2))
    (fun d t k hz ↦ ha d t k hz β hβ hαβ)
  refine ⟨_, le_iff.mpr ⟨mem_conditions.mpr hnew, hp, ?_⟩, β, ?_, hγβ⟩
  · rw [fst_pair, snd_pair]
    exact ⟨fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx), fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx⟩
  · rw [fst_pair]
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))

end TopologyByExample.Forcing.RandomFree
