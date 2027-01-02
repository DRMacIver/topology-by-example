/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Branches
public import TopologyByExample.Theorems.CoherentLocalScottCompact
public import Mathlib.Order.Antichain
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Small carriers and compatibility

Take the minimal elements of the closed domain of the Cantor map.
They are minimal even in the original carrier. They still map onto
Cantor space and form a compact antichain. The compactness argument
is the one in TopologyByExample.Theorems.ScottCompactAntichains.

In particular a piece generated from below by fewer than continuum
many of its own points has a singleton refinement. This gives the
compatibility and preparation conclusions directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.FirstCountableScott.Piece

variable {X : Type*} [TopologicalSpace X] [T0Space X] [ScottTopologySpace X]
  {W V : Window X} {p : Piece W}

/-- In the splitting case even the minimal strong anchors include a
compact antichain mapping onto Cantor space. -/
theorem antichain_of_no_singleton (h : ¬p.HasSingleton)
    (V : Window X) (D : ℕ → Set X) (ho : ∀ n, IsOpen (D n)) (hp : ∀ n, p.Persists (D n)) :
    ∃ M ⊆ p.carrier, IsCompact M ∧ IsAntichain SpecLE M ∧
      (∀ x ∈ M, ∀ y ∈ p.carrier, SpecLE y x → y = x) ∧
      (∀ x ∈ M, p.Strong V x ∧ ∀ n, x ∈ D n) ∧
      ∃ f : M → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  obtain ⟨F, hr, hg, f, hf, hs⟩ := cantor_of_no_singleton h V D ho hp
  obtain ⟨C, hc, he⟩ := hr
  have hk : IsCompact F := he ▸ p.compact.inter_right hc
  let M := {x ∈ F | ∀ y ∈ p.carrier, SpecLE y x → y = x}
  have sub : M ⊆ F := fun _ hx ↦ hx.1
  have sf : F ⊆ p.carrier := he ▸ inter_subset_left
  have sat : F ⊆ saturation M := by
    intro x hx
    obtain ⟨m, hm, hmx, hmin⟩ := CoherentScott.exists_minimal_below p.compact (sf hx)
    have hmc : m ∈ C := closure_minimal
      (singleton_subset_iff.mpr (show x ∈ p.carrier ∩ C from he ▸ hx).2) hc hmx
    exact mem_saturation_iff.mpr ⟨m, ⟨he ▸ ⟨hm, hmc⟩,
      fun y hy hle ↦ hle.antisymm (hmin _ hy hle)⟩, hmx⟩
  refine ⟨M, sub.trans sf, ?_, ?_, fun _ hx ↦ hx.2, fun _ hx ↦ hg _ hx.1,
    f ∘ inclusion sub, hf.comp (continuous_inclusion sub), ?_⟩
  · apply isCompact_of_finite_subcover
    intro ι U hU hm
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover U hU
      (fun _ h ↦ sat h _ ⟨isOpen_iUnion hU, hm⟩)
    exact ⟨t, sub.trans ht⟩
  · exact fun x hx y hy hne hxy ↦ hne (hy.2 _ (sf hx.1) hxy)
  intro a
  obtain ⟨x, rfl⟩ := hs a
  obtain ⟨m, hm, hmx⟩ := mem_saturation_iff.mp (sat x.property)
  let z : M := ⟨m, hm⟩
  have he : x ⤳ inclusion sub z :=
    IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hmx)
  exact ⟨z, (he.map hf).eq.symm⟩

/-- In the absence of a singleton refinement every set of generators
inside the carrier has at least continuum many points. -/
theorem large_generators (h : ¬p.HasSingleton) {A : Set X} (ha : A ⊆ p.carrier)
    (hs : p.carrier ⊆ saturation A) : 𝔠 ≤ #A := by
  obtain ⟨M, hm, _, _, hmin, _, f, _, hf⟩ :=
    antichain_of_no_singleton h W (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
      (fun _ r _ ↦ by simpa using r.nonempty)
  have sub : M ⊆ A := by
    intro x hx
    obtain ⟨y, hy, hle⟩ := mem_saturation_iff.mp (hs (hm hx))
    exact hmin _ hx y (ha hy) hle ▸ hy
  have hc : 𝔠 ≤ #M := by
    simpa [mk_arrow] using lift_mk_le_lift_mk_of_surjective hf
  exact hc.trans (mk_le_mk_of_subset sub)

/-- Countably many generators suffice in ZFC. -/
theorem singleton_of_generated (h : ScottGame.Batches.Generated p.carrier) :
    p.HasSingleton := by
  obtain ⟨A, ha, hc, hs⟩ := h
  have := hc.to_subtype
  exact by_contra fun hn ↦
    (mk_le_aleph0 (α := A)).not_gt (aleph0_lt_continuum.trans_le (large_generators hn ha hs))

omit [T0Space X] [ScottTopologySpace X] in
/-- The singleton gives one mark working for every window and every
persistent request at once. -/
theorem HasSingleton.universal (h : p.HasSingleton) :
    ∃ x, (∀ V : Window X, p.Strong V x) ∧ ∀ D, p.Persists D → x ∈ D := by
  obtain ⟨q, hq, x, he⟩ := h
  exact ⟨x, strong_of_singleton hq he, fun _ ↦ of_singleton hq he⟩

/-- Generators are needed only for the initial carrier. Their restrictions
still generate each refinement. One may prepare on a singleton. -/
theorem prepare_small {a : X} (h : p.Strong V a)
    {A D U : Set X} (ha : A ⊆ p.carrier) (hs : p.carrier ⊆ saturation A)
    (hc : #A < 𝔠) (hd : Request V a D) (hu : IsOpen U) (hm : a ∈ U) :
    ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U ∧
      ∀ r : Piece W, r.Refines q → ∃ y ∈ D, r.Strong V y := by
  have step : ∃ q : Piece W, q.Refines p ∧ q.carrier ⊆ U ∧ q.Persists D := by
    rcases hd with rfl | ⟨d, hd, hda, rfl⟩
    · obtain ⟨q, hq, he⟩ := h.1.2 U hu hm
      exact ⟨q, hq, he, fun r _ ↦ by simpa using r.nonempty⟩
    obtain ⟨i, hi⟩ := V.exhausts d hd
    obtain ⟨q, hq, he, ht⟩ := h.2 i d hi hda U hu hm
    refine ⟨q, hq, he, fun r hr ↦ ?_⟩
    obtain ⟨x, hx, c, hcm, hcd, hcx⟩ := ht r hr
    exact ⟨x, hx, c, V.sub _ hcm, hcd, hcx⟩
  obtain ⟨q, hq, he, ht⟩ := step
  have hq' : q.HasSingleton := by
    obtain ⟨C, hC, hqC⟩ := hq.closed
    have sub : A ∩ C ⊆ q.carrier := hqC ▸ inter_subset_inter ha Subset.rfl
    have hsat : q.carrier ⊆ saturation (A ∩ C) := by
      intro x hx
      obtain ⟨y, hy, hyx⟩ := mem_saturation_iff.mp (hs (hq.subset hx))
      have hxc : x ∈ C := (show x ∈ p.carrier ∩ C from hqC ▸ hx).2
      exact mem_saturation_iff.mpr ⟨y, ⟨hy,
        closure_minimal (singleton_subset_iff.mpr hxc) hC hyx⟩, hyx⟩
    exact by_contra fun hn ↦ hc.not_ge
      ((large_generators hn sub hsat).trans (mk_le_mk_of_subset inter_subset_left))
  obtain ⟨t, htq, y, hty⟩ := hq'
  refine ⟨t, htq.trans hq, htq.subset.trans he, fun r hr ↦ ?_⟩
  obtain ⟨z, hz⟩ := r.strong_without_tests V
  exact ⟨z, (mem_singleton_iff.mp (hty ▸ hr.subset hz.1.1 : z ∈ ({y} : Set X))).symm ▸
    of_singleton htq hty ht, hz⟩

end TopologyByExample.FirstCountableScott.Piece
