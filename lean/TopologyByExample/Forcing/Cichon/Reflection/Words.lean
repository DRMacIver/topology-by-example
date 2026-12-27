/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Words
public import TopologyByExample.Forcing.Cichon.Reflection.FiniteCharts
public import TopologyByExample.Forcing.Model.Elements

/-!
# Finite Baire words as graphs

Finite internal functions are exactly the graphs of words of the same
length. Extension of words and membership in a cylinder both become
inclusion of graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet BooleanCategory

/-- A finite sequence of natural numbers. -/
def isWord (s : ZFSet.{u}) : Prop := ∃ n ∈ omega, IsFunc n omega s

theorem isWord_syntax (s : ℕ) : Expresses.{u} (fun _ ρ => isWord (ρ s)) := by
  have h : Expresses.{u} (fun N ρ => ∃ w ∈ N, w = omega ∧ ∃ n ∈ w, IsFunc n w (ρ s)) :=
    (Expresses.of_delta ((PureDelta0.isOmega 0).and
      (PureDelta0.bex 0 (PureDelta0.isFunc 0 1 (s + 2))))).exists_set
  refine h.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, hv⟩
    exact hv
  · exact fun hv => ⟨_, TransitiveModel.omega_mem, rfl, hv⟩

namespace Cylinder

/-- A word as a graph with domain a finite ordinal. -/
def graph (s : Word) : ZFSet.{u} :=
  range fun i : Fin s.length => pair (zfNat i.val) (zfNat s[i.val])

theorem fixed (s : Word) : Fixed (graph.{u} s) :=
  Fixed.range fun _ => (Fixed.nat _).pair (Fixed.nat _)

theorem graph_mem {N : Set ZFSet.{u}} [TransitiveModel N] (s : Word) : graph s ∈ N :=
  TransitiveModel.finite_range_mem
    fun _ => TransitiveModel.pair_mem (TransitiveModel.zfNat_mem _) (TransitiveModel.zfNat_mem _)

theorem entry (s : Word) {i : ℕ} (hi : i < s.length) :
    pair (zfNat i) (zfNat s[i]) ∈ graph.{u} s :=
  mem_range.mpr ⟨⟨i, hi⟩, rfl⟩

theorem entry_iff (s : Word) (i : ℕ) (y : ZFSet.{u}) :
    pair (zfNat i) y ∈ graph s ↔ ∃ hi : i < s.length, y = zfNat s[i] := by
  constructor
  · intro he
    obtain ⟨j, hj⟩ := mem_range.mp he
    obtain ⟨ha, hb⟩ := pair_inj.mp hj
    obtain rfl := zfNat_injective ha
    exact ⟨j.isLt, hb.symm⟩
  · rintro ⟨hi, rfl⟩
    exact entry s hi

theorem word (s : Word) : isWord (graph.{u} s) := by
  refine ⟨_, zfNat_mem_omega s.length, ?_, ?_⟩
  · intro z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, zfNat_mem_omega _⟩
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hz
    refine ⟨_, entry s hi, fun y hy => ?_⟩
    exact ((entry_iff _ _ _).mp hy).choose_spec

theorem onto {z : ZFSet.{u}} (h : isWord z) : ∃ s, graph s = z := by
  obtain ⟨m, hm, hf⟩ := h
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  choose x hx using fun i : Fin m =>
    mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_iff.mpr i.isLt))
  let s := List.ofFn x
  have hs : s.length = m := List.length_ofFn
  have he (i : ℕ) (hi : i < s.length) :
      pair (zfNat i) (zfNat s[i]) ∈ z := by
    let j : Fin m := ⟨i, hs ▸ hi⟩
    have hv := pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_iff.mpr j.isLt)
    rw [hx j] at hv
    simpa only [s, List.getElem_ofFn] using hv
  refine ⟨s, ZFSet.ext fun a => ⟨?_, ?_⟩⟩
  · intro ha
    obtain ⟨i, rfl⟩ := mem_range.mp ha
    exact he _ i.isLt
  · intro ha
    obtain ⟨i, hi, y, _, rfl⟩ := mem_prod.mp (hf.1 ha)
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    have hk : i < s.length := by rwa [hs]
    exact (entry_iff _ _ _).mpr ⟨hk, (hf.2 _ hi).unique ha (he i hk)⟩

theorem prefix_iff (s t : Word) : graph.{u} s ⊆ graph t ↔ s <+: t := by
  constructor
  · intro h
    refine List.prefix_iff_getElem?.mpr fun i hi => ?_
    obtain ⟨hv, he⟩ := (entry_iff _ _ _).mp (h (entry _ hi))
    rw [List.getElem?_eq_getElem hv, zfNat_injective he]
  · intro h z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    rw [h.getElem i.isLt]
    exact entry _ (i.isLt.trans_le h.length_le)

theorem graph_injective : Function.Injective graph.{u} := by
  intro s t h
  have h₁ := (prefix_iff.{u} s t).mp (h ▸ fun _ h => h)
  have h₂ := (prefix_iff.{u} t s).mp (h ▸ fun _ h => h)
  exact List.ext_getElem (le_antisymm h₁.length_le h₂.length_le) fun _ hi _ => h₁.getElem hi

theorem begins_iff {f : ZFSet.{u}} {x : ℕ → ℕ} (hx : ReadsReal f x) (s : Word) :
    graph s ⊆ f ↔ Begins x s := by
  constructor
  · exact fun h i hi => (hx _ _).mp (h (entry s hi))
  · intro h z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact (hx _ _).mpr (h _ i.isLt)

end Cylinder

end TopologyByExample.Forcing.Reflection
