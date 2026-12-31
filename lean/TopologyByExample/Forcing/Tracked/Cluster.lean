/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Guesses
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cluster points among the terminal paths

Compactness gives a common point of the closures of the tails of any
sequence of ends. Saturation bounds the projection heights needed to lie
in these countably many closed sets. Any terminal path with the right
projection at their common bound is then a cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H f n p : ZFSet.{u}}

/-- Adherence to the strict tail after index `n`. -/
private def Hits (T : Space.{u}) (f n p : ZFSet.{u}) : Prop :=
  ∀ b ∈ T.B, p ∈ b → ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b

/-- Every sequence in the compactification has a cluster point. -/
theorem Space.cluster_of_compact {T : Space.{u}} (hK : T.K ∈ V) (hB : T.B ∈ V)
    (hc : ∀ F ∈ V, (∀ D ∈ F, T.Closed D) →
      (∀ J ∈ V, J ⊆ F → IsFiniteIn V J → ∃ x ∈ T.K, ∀ D ∈ J, x ∈ D) →
      ∃ x ∈ T.K, ∀ D ∈ F, x ∈ D)
    (hf : f ∈ V) (hfn : ZFSet.IsFunc ZFSet.omega T.K f) :
    ∃ p ∈ T.K, ∀ n ∈ ZFSet.omega, ∀ b ∈ T.B, p ∈ b →
      ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b := by
  have hω := omega_mem (M := V)
  let F := ZFSet.sep (fun D ↦ ∃ n ∈ ZFSet.omega, ∀ p ∈ T.K, p ∈ D ↔ Hits T f n p)
    (powersetIn V T.K)
  have hF : F ∈ V := sep_mem_of_definable (by unfold Hits; zfdef) (powersetIn_mem hK)
  have closed (D) (hD : D ∈ F) : T.Closed D := by
    obtain ⟨hd, n, -, he⟩ := ZFSet.mem_sep.mp hD
    refine ⟨((mem_powersetIn hK).mp hd).2, fun p hp ha ↦ (he p hp).mpr ?_⟩
    intro b hb hpb
    obtain ⟨y, hy, hyb⟩ := ha b hb hpb
    exact (he y (((mem_powersetIn hK).mp hd).2 hy)).mp hy b hb hyb
  have centred (J) (_ : J ∈ V) (hj : J ⊆ F) (hfin : IsFiniteIn V J) :
      ∃ x ∈ T.K, ∀ D ∈ J, x ∈ D := by
    obtain ⟨m, hm, hm'⟩ := bound_finite_family isLimitOrdinal_omega hfin.finite
      (P := fun D n ↦ ∀ p ∈ T.K, p ∈ D ↔ Hits T f n p)
      fun _ hd ↦ (ZFSet.mem_sep.mp (hj hd)).2
    have hx := apply_mem_codomain hfn hm
    refine ⟨_, hx, fun D hd ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := hm' D hd
    exact (he _ hx).mpr fun _ _ hb ↦ ⟨m, hm, hn, hb⟩
  obtain ⟨p, hp, hp'⟩ := hc F hF closed centred
  refine ⟨p, hp, fun n hn ↦ ?_⟩
  have hm := trans hω hn
  let D := ZFSet.sep (Hits T f n) T.K
  have hd : D ∈ V := sep_mem_of_definable (by unfold Hits; zfdef) hK
  have hD : D ∈ F := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr
    ⟨hd, fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩, n, hn, fun x hx ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩⟩
  exact (ZFSet.mem_sep.mp (hp' D hD)).2

private theorem hits_height (hs : Saturated V H) (h : Splits V H (aleph1In V))
    (hf : f ∈ V) (hfn : ZFSet.IsFunc ZFSet.omega (ends V) f) (hn : n ∈ ZFSet.omega)
    (hp : p ∈ paths V) (hh : Hits (space V H) f n p) :
    ∃ a ∈ aleph1In V, ∀ x ∈ paths V,
      restrict x a = restrict p a → Hits (space V H) f n x := by
  have hω := omega_mem (M := V)
  have hm := trans hω hn
  let D := ZFSet.sep (fun x ↦ ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m = x) (ran f)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) (ran_mem hf)
  have hd : D ⊆ ran f := fun _ hx ↦ (ZFSet.mem_sep.mp hx).1
  obtain ⟨a, ha, he⟩ := hs D hD (fun _ hx ↦ ran_subset_of_isFunc hfn (hd hx))
    (isCountableIn_of_subset hD (ran_mem hf) hd (isCountableIn_ran_of_isFunc_omega hf hfn))
  have ho := isOrdinal_aleph1In (M := V)
  have hm' := trans aleph1In_mem ha
  have hsub := ho.isTransitive _ ha
  refine ⟨a, ha, fun x hx e b hb hxb ↦ ?_⟩
  have hnear : Near V H a D x := by
    intro B hB hxB
    have hpB := (h.sub hsub).agree hm' (ho.mem ha) hx hp e hB hxB
    obtain ⟨m, hm, hnm, hfB⟩ := hh B (base_mono h.mem hm' aleph1In_mem hsub hB) hpB
    exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_ran_of_isFunc hfn hm, m, hm, hnm, rfl⟩, hfB⟩
  obtain ⟨y, hy, hyb⟩ := he x hx hnear b hb hxb
  obtain ⟨m, hm, hnm, rfl⟩ := (ZFSet.mem_sep.mp hy).2
  exact ⟨m, hm, hnm, hyb⟩

/-- Compactness and saturation give countable compactness on the ends. -/
theorem Saturated.cluster (hs : Saturated V H) (h : Splits V H (aleph1In V))
    (hc : ∀ F ∈ V, (∀ D ∈ F, (space V H).Closed D) →
      (∀ J ∈ V, J ⊆ F → IsFiniteIn V J → ∃ x ∈ (space V H).K, ∀ D ∈ J, x ∈ D) →
      ∃ x ∈ (space V H).K, ∀ D ∈ F, x ∈ D)
    (hn : ∀ p ∈ branches V, ∀ a ∈ aleph1In V, ∃ x ∈ ends V, restrict x a = restrict p a) :
    ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (space V H).X f → ∃ x ∈ (space V H).X,
      ∀ b ∈ (space V H).B, x ∈ b → ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b := by
  intro f hf hfn
  have hB : (space V H).B ∈ V := base_mem h.mem aleph1In_mem
  have hK := paths_mem (V := V)
  have hX : ends V ⊆ paths V := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  obtain ⟨p, hp, hh⟩ :=
    Space.cluster_of_compact (T := space V H) hK hB hc hf (isFunc_mono_right hfn hX)
  by_cases hr : p ∈ branches V
  · have hm := trans branches_mem hr
    have hω := omega_mem (M := V)
    have hd : Definable2 V fun n a ↦ ∀ x ∈ paths V,
        restrict x a = restrict p a → Hits (space V H) f n x := by unfold Hits; zfdef
    obtain ⟨a, ha, he⟩ := exists_countable_bound hω isCountableIn_omega hd
      fun n hn ↦ hits_height hs h hf hfn hn hp (hh n hn)
    obtain ⟨x, hx, e⟩ := hn p hr a ha
    refine ⟨x, hx, fun b hb hxb n hn ↦ ?_⟩
    obtain ⟨t, ht, ht'⟩ := he n hn
    exact ht' x (hX hx) (restrict_congr e ((isOrdinal_aleph1In.mem ha).isTransitive _ ht)) b hb hxb
  exact ⟨p, ZFSet.mem_sdiff.mpr ⟨hp, hr⟩, fun b hb hpb n hn ↦ hh n hn b hb hpb⟩

end TopologyByExample.Forcing.Tracked
