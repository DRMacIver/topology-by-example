/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphInstall
public import TopologyByExample.Spaces.JonesGraphDistinct

/-!
# Relocating one solution on fresh orbits

A small move of the exits gives a cycle on fresh orbits. Keep
its first input in a prescribed neighbourhood and avoid a finite
set reserved for other cycles.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Room

variable {a : Frame} {r s : Room a} {n : ℕ} {p : Pattern a.maps n}
    {u : Coords n} {O : Set ℝ}

/-- A fully marked cycle witnesses a root in this neighbourhood. -/
def Settled (p : Pattern a.maps n) (O : Set ℝ) (r : Room a) : Prop :=
  ∃ u, p.Solves r.d u ∧ u 0 ∈ O ∧ ∀ i, u i ∈ r.marks

theorem Settled.mono (h : Settled p O r) (hs : r ≤ s) : Settled p O s := by
  obtain ⟨v, hv, hx, hm⟩ := h
  exact ⟨v, hv.freeze hs.2.2 hm, hx, fun i ↦ hs.2.1 (hm i)⟩

theorem relocate (hu : p.Solves r.d u) (hi : Injective u)
    {P : Set ℝ} (hp : P.Finite) (hr : r.marks ⊆ P) (hn : ∀ i, u i ∉ P)
    (ho : O ∈ 𝓝 (u 0)) {U : Set Draft} (hU : U ∈ 𝓝 r.d) :
    ∃ s, r ≤ s ∧ s.d ∈ U ∧ Draft.Frozen P r.d s.d ∧
      (∀ t ∈ P, t ∈ s.marks → t ∈ r.marks) ∧ Settled p O s := by
  let z := (p.horiz r.d).exits u
  have hu' : (p.horiz r.d).Joined u := hu
  have he : p.arg z = u := hu'.input
  have hi' : Injective (p.arg z) := he.symm ▸ hi
  have hn' : ∀ i, p.arg z i ∉ P := he.symm ▸ hn
  have ho' : O ∈ 𝓝 (p.arg z 0) := by rw [he]; exact ho
  have hf := Pattern.fit_exits hp hi' hn' hu'.fits
    (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hU))
  have hw := inter_mem (Pattern.injective_near hi') (inter_mem
    ((p.continuous_arg 0).continuousAt.preimage_mem_nhds ho') hf)
  have hc : (domain r.graph ∪ P).Countable :=
    (r.countable.image Prod.fst).union hp.countable
  obtain ⟨v, ⟨hv, ho'', e, he', hfe, hh⟩, hs, ht⟩ := distinct_near a.closed a.countable hc hw
  have h₁ (i) : v i ∉ domain r.graph ∪ P := ht i _ ⟨_, a.closed.refl, rfl⟩
  have h₂ (i) : p.arg v i ∉ P := by
    unfold Pattern.arg
    cases p.sign i
    · exact fun h ↦ h₁ i (Or.inr h)
    exact fun h ↦ ht _ _ ⟨_, (p.g i).property, rfl⟩ (Or.inr h)
  obtain ⟨f, hf', he'', hh', y, hy⟩ := Pattern.close_heights hp hv (h₂ 0) hh
    (mem_interior_iff_mem_nhds.mp he')
  have hfr := hfe.trans he''
  obtain ⟨s, hrs, hd, hm⟩ := install (hfr.mono hr) hh' hy hs (fun i h ↦ h₁ i (Or.inl h))
  refine ⟨s, hrs, hd.symm ▸ hf', hd.symm ▸ hfr, ?_, p.arg v, ?_, ho'', ?_⟩
  · rw [hm]
    rintro _ ht' (hj | ⟨i, rfl⟩)
    · exact hj
    exact (h₂ _ ht').elim
  · rw [hd]
    exact hh'.joined
  rw [hm]
  exact fun i ↦ Or.inr (mem_range_self _)

end Room

end TopologyByExample.JonesGraph
