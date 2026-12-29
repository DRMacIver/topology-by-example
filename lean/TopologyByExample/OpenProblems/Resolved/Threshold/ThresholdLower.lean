/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdSpace

/-!
# Defeating ONE below the threshold

Ask for a reply obeying the same finite set of exclusions at all coordinates.
Record the lower points played at nonisolated target coordinates. Since there
are fewer coordinates than colours, some colour is never recorded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}

open Point MovingLadders

variable {n : ℕ} {c : Ω → Ω → Fin q}

/-- The ordinals used at coordinates whose target is a given tip. -/
def record (p z : Fin n → Point c) (i : Fin q) : Set Ω :=
  {x | ∃ j, p j = tip i ∧ z j = low i x}

theorem record_finite (p z : Fin n → Point c) (i : Fin q) : (record p z i).Finite := by
  let f (j : Fin n) := {x | p j = tip i ∧ z j = low i x}
  have h (j : Fin n) : (f j).Finite := by
    apply Set.Subsingleton.finite
    intro x hx y hy
    exact (low.inj (hx.2.symm.trans hy.2)).2
  exact (finite_iUnion h).subset fun _ ⟨j, hj⟩ ↦ mem_iUnion.mpr ⟨j, hj⟩

theorem missing (p : Fin n → Point c) (h : n < q) : ∃ i, ∀ z, record p z i = ∅ := by
  let g : Point c → Fin q
    | .tip i | .low i _ => i
  have hns : ¬ Surjective (g ∘ p) := by
    intro hs
    have := Fintype.card_le_of_surjective _ hs
    simp only [Fintype.card_fin] at this
    exact h.not_ge this
  obtain ⟨i, hi⟩ := not_forall.mp hns
  refine ⟨i, fun z ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨j, hj, _⟩ := hx
  exact hi ⟨j, by rw [comp_apply, hj]⟩

theorem record_allowed {p z : Fin n → Point c} {F : Finset Ω}
    (hz : ∀ j, z j ∈ around (p j) F) (i : Fin q) (x : Ω) (hx : x ∈ record p z i) :
    ∀ b ∈ F, Allowed c i b x := by
  obtain ⟨j, hp, he⟩ := hx
  have h := hz j
  rw [hp, he] at h
  exact h.2

theorem record_tendsto (p : Fin n → Point c) (z : ℕ → Fin n → Point c)
    (hz : ∀ m, ∃ F, ∀ j, z m j ∈ around (p j) F)
    (ha : ∀ i b, ∀ᶠ m in atTop, ∀ x ∈ record p (z m) i, Allowed c i b x) :
    Tendsto z atTop (𝓝 p) := by
  intro U hu
  obtain ⟨F, hf⟩ := pi_contains hu
  have he : ∀ᶠ m in atTop, ∀ i, ∀ b ∈ F, ∀ x ∈ record p (z m) i, Allowed c i b x :=
    eventually_all.mpr fun i ↦ F.eventually_all.mpr fun b _ ↦ ha i b
  refine he.mono fun m hm ↦ hf _ fun j ↦ ?_
  obtain ⟨G, hg⟩ := hz m
  have h := hg j
  cases hp : p j with
  | low i x =>
    rw [hp] at h
    exact h
  | tip i =>
    rw [hp] at h
    cases hs : z m j with
    | tip =>
      rw [hs] at h
      exact h
    | low k x =>
      rw [hs] at h
      obtain rfl : k = i := h.1
      exact ⟨rfl, fun b hb ↦ hm k b hb x ⟨j, hp, hs⟩⟩

theorem not_one (h : n < q) (hc : Escapes c) (p : Fin n → Point c) :
    ¬ OneWinsG1 (pointClusterFamilies p) (pointConvergeFamilies p) := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  have hh (m : ℕ) (v : Fin m → Fin n → Point c) (F : Finset Ω) :
      ∃ y ∈ σ m v, ∀ j, y j ∈ around (p j) F := by
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp (hσ m v).1 _ (pi_nhds p F)
    exact ⟨y, hy', hy⟩
  choose step hs ht using hh
  let H : Report q := fun m v ↦ record p (play step (complete ∅ v) m)
  obtain ⟨i, hi⟩ := missing p h
  have hreq (m) (v : Fin (m+1) → Finset Ω) (j) (x) (hx : x ∈ H m v j) :
      ∀ b ∈ v (Fin.last m), Allowed c j b x := by
    apply record_allowed (p := p) (z := play step (complete ∅ v) m) _ j x hx
    rw [play_eq]
    have he : complete ∅ v m = v (Fin.last m) := dite_eq_left (Nat.lt_succ_self _)
    rw [he]
    exact ht _ _ _
  obtain ⟨u, hu⟩ := hc H (fun _ _ ↦ record_finite _ _) ⟨i, fun _ _ ↦ hi _⟩ hreq
  have hrec (m : ℕ) : readAt H u m = record p (play step u m) :=
    congrArg (record p) (congrFun (complete_prefix ∅ step u (m+1)) (Fin.last m))
  simp only [hrec] at hu
  have hconv := record_tendsto p (play step u) (fun m ↦ ⟨u m, by rw [play_eq]; exact ht _ _ _⟩) hu
  apply hwin (play step u) (fun m ↦ by rw [play_eq]; exact hs _ _ _)
  intro U hU hp
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hconv (hU.mem_nhds hp))
  refine ((finite_lt_nat N).image (play step u)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, lt_of_not_ge fun he ↦ hm (hN m he), rfl⟩

end TopologyByExample.OpenProblems.Resolved.Threshold
