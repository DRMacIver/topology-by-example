/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSplitting
public import TopologyByExample.Spaces.CDHBernsteinCantor

/-!
# A compact witness to an uncountable continuous image

Separate successive images down a binary tree of closed pieces.
Diameter control in the source gives a continuous map from Cantor
space, with injective composite into the target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open CantorScheme PiNat Metric CDHBernstein

variable {X Y : Type*} [MetricSpace X] [CompleteSpace X] [SecondCountableTopology X]
  [TopologicalSpace Y] [T2Space Y] {g : X → Y}

theorem cantor_map (hg : Continuous g) (hu : ¬(range g).Countable) :
    ∃ f : Bits → X, Continuous f ∧ Injective (g ∘ f) := by
  classical
  obtain ⟨r, -, hr, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  let root : Piece g := ⟨univ, isClosed_univ, by rwa [image_univ]⟩
  choose child hs hd he using fun (K : Piece g) n ↦ K.split hg (hr n)
  let node : List Bool → Piece g := List.rec root fun i l k ↦ child k (l.length + 1) i
  let D (l : List Bool) := (node l).carrier
  have ha : ClosureAntitone D := by
    refine CantorScheme.Antitone.closureAntitone ?_ fun l ↦ (node l).closed
    exact fun l i ↦ hs (node l) (l.length + 1) i
  have hv : VanishingDiam D := by
    intro a
    have ht' : Tendsto (fun n ↦ ENNReal.ofReal (r n)) atTop (𝓝 0) := by
      simpa [Function.comp_def] using (ENNReal.continuous_ofReal.tendsto 0).comp ht
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht'
    · exact Eventually.of_forall fun _ ↦ bot_le
    refine eventually_atTop.mpr ⟨1, ?_⟩
    intro n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.one_le_iff_ne_zero.mp hn)
    rw [res_succ]
    have hd' := hd (node (res a k)) ((res a k).length + 1) (a k)
    conv_rhs at hd' => rw [res_length]
    exact hd'
  have hn (l : List Bool) : (D l).Nonempty := by
    by_contra h
    apply (node l).large
    rw [show (node l).carrier = ∅ from not_nonempty_iff_eq_empty.mp h, image_empty]
    exact countable_empty
  have hall (a : Bits) : a ∈ (inducedMap D).1 := by
    rw [ha.map_of_vanishingDiam hv hn]
    exact mem_univ _
  let f (a : Bits) := (inducedMap D).2 ⟨a, hall a⟩
  refine ⟨f, hv.map_continuous.comp (continuous_id.subtype_mk hall), ?_⟩
  have hm (a : Bits) (n : ℕ) : g (f a) ∈ g '' D (res a n) :=
    mem_image_of_mem _ (map_mem ⟨a, hall a⟩ n)
  intro a b hab
  apply res_injective
  funext n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [res_succ, res_succ, ih]
    have h₁ := hm a (n + 1)
    have h₂ := hm b (n + 1)
    change g (f a) = g (f b) at hab
    rw [res_succ, ih, hab] at h₁
    rw [res_succ] at h₂
    have hx : Disjoint (g '' D (false :: res b n)) (g '' D (true :: res b n)) :=
      he (node (res b n)) ((res b n).length + 1)
    cases h : a n <;> cases h' : b n
    · rfl
    · rw [h] at h₁
      rw [h'] at h₂
      exact (disjoint_left.mp hx h₁ h₂).elim
    · rw [h] at h₁
      rw [h'] at h₂
      exact (disjoint_left.mp hx h₂ h₁).elim
    rfl

end TopologyByExample.JonesGraph
