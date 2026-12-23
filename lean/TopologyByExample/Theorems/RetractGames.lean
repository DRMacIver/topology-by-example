/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Topological games on retracts

A space with a continuous section into another space inherits winning strategies for the cover
games and for the strong Choquet game.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CoverGames

variable {k : Kind} {r : Size} {m : Memory}

/-- Cover games transfer from `Y` to `X` when every legal move on `X` can be simulated by a legal
move on `Y`, the translation of the targets being independent of the move. -/
theorem Wins.simulate (h : Wins k r m Y) (T : Set X → Set Y)
    (hT : ∀ s, k.target s → k.target (T s))
    (sim : ∀ U : Set (Set X), Legal k U → ∃ V : Set (Set Y), Legal k V ∧
      ∃ ρ : Set Y → Set X, MapsTo ρ V U ∧ ∀ s, k.target s → ∀ v ∈ V, T s ⊆ v → s ⊆ ρ v) :
    Wins k r m X := by
  choose! V hV ρ hρ hs using sim
  obtain ⟨F, hF, hw⟩ := h.out
  refine ⟨fun U n ↦ ρ (U n) '' F (V ∘ U) n, fun U U' n hU ↦ ?_, fun U hU ↦ ?_⟩
  · have hn : U n = U' n := hU n (by cases m <;> simp [Memory.sees])
    simp only [hn]
    rw [hF (V ∘ U) (V ∘ U') n fun i hi ↦ congrArg V (hU i hi)]
  · obtain ⟨hsel, hcov⟩ := hw (V ∘ U) fun n ↦ hV _ (hU n)
    refine ⟨fun n ↦ ⟨image_subset_iff.mpr fun v hv ↦ hρ _ (hU n) ((hsel n).1 hv), ?_⟩,
      fun s hst ↦ ?_⟩
    · have ha := (hsel n).2
      cases r with
      | one =>
        obtain ⟨a, ha⟩ := ha
        exact ⟨ρ (U n) a, (congrArg (image (ρ (U n))) ha).trans image_singleton⟩
      | fin => exact Set.Finite.image _ ha
    · obtain ⟨v, hv, hsv⟩ := hcov _ (hT s hst)
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact ⟨_, mem_iUnion.mpr ⟨n, v, hn, rfl⟩, hs _ (hU n) s hst v ((hsel n).1 hn) hsv⟩

/-- Countable subcovers transfer under the same simulation. -/
theorem CountableSubcover.simulate (h : CountableSubcover k Y) (T : Set X → Set Y)
    (hT : ∀ s, k.target s → k.target (T s))
    (sim : ∀ U : Set (Set X), Legal k U → ∃ V : Set (Set Y), Legal k V ∧
      ∃ ρ : Set Y → Set X, MapsTo ρ V U ∧ ∀ s, k.target s → ∀ v ∈ V, T s ⊆ v → s ⊆ ρ v) :
    CountableSubcover k X := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨V, hV, ρ, hρ, hs⟩ := sim U hU
  obtain ⟨W, hW, hc, hcov⟩ := h.out V hV
  refine ⟨ρ '' W, image_subset_iff.mpr fun v hv ↦ hρ (hW hv), hc.image ρ, fun s hst ↦ ?_⟩
  obtain ⟨v, hv, hsv⟩ := hcov _ (hT s hst)
  exact ⟨_, mem_image_of_mem ρ hv, hs s hst v (hW hv) hsv⟩

/-- Continuous maps preserve the targets of each game. -/
theorem Kind.target_image {f : X → Y} (hf : Continuous f) {s : Set X} (hs : k.target s) :
    k.target (f '' s) := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := hs
    exact ⟨f x, image_singleton⟩
  | omega => exact Set.Finite.image f hs
  | compact => exact IsCompact.image hs hf

/-- Pulling a cover back along a retraction simulates it. -/
private theorem retract_sim {i : X → Y} {p : Y → X} (hp : Continuous p)
    (hpi : Function.LeftInverse p i) (U : Set (Set X)) (hU : Legal k U) :
    ∃ V : Set (Set Y), Legal k V ∧ ∃ ρ : Set Y → Set X, MapsTo ρ V U ∧
      ∀ s, k.target s → ∀ v ∈ V, i '' s ⊆ v → s ⊆ ρ v := by
  have hr (u : Set X) : i ⁻¹' (p ⁻¹' u) = u := by
    rw [← preimage_comp, hpi.comp_eq_id, preimage_id]
  refine ⟨preimage p '' U, ⟨hU.1.image _, ?_, fun hk ⟨u, hu, he⟩ ↦ hU.2.2.1 hk ?_, ?_⟩,
    preimage i, ?_, fun s _ v _ ↦ image_subset_iff.mp⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.2.1 u hu).preimage hp
  · rwa [← preimage_univ (f := i), ← he, hr]
  · intro t ht
    obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (Kind.target_image hp ht)
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hs⟩
  · rintro _ ⟨u, hu, rfl⟩
    rwa [hr]

/-- A retract inherits a winning strategy for each cover game. -/
theorem Wins.of_retract (h : Wins k r m Y) {i : X → Y} {p : Y → X} (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i) : Wins k r m X :=
  h.simulate (image i) (fun _ ↦ Kind.target_image hi) (retract_sim hp hpi)

/-- Selection principles for covers by finite sets pass to continuous images. -/
theorem Wins.omega_image (h : Wins .omega r m Y) {p : Y → X} (hp : Continuous p)
    (hs : Function.Surjective p) : Wins .omega r m X :=
  h.simulate (image (Function.surjInv hs)) (fun _ (hf : Set.Finite _) ↦ hf.image _)
    (retract_sim hp (Function.rightInverse_surjInv hs))

/-- A retract inherits the countable subcover property of each kind. -/
theorem CountableSubcover.of_retract (h : CountableSubcover k Y) {i : X → Y} {p : Y → X}
    (hi : Continuous i) (hp : Continuous p) (hpi : Function.LeftInverse p i) :
    CountableSubcover k X :=
  h.simulate (image i) (fun _ ↦ Kind.target_image hi) (retract_sim hp hpi)

end CoverGames

namespace StronglyChoquetSpace

section Simulation

variable (i : X → Y) (p : Y → X) (V : (n : ℕ) → (Fin n → Y × Set Y) → Y × Set Y → Set Y)

/-- The last reply in a partial play on the larger space. -/
private def reply : (n : ℕ) → (Fin n → Y × Set Y) → Set Y
  | 0, _ => univ
  | n + 1, s => V n (s ∘ Fin.castSucc) (s (Fin.last n))

/-- Lift a move, keeping it inside the last reply. -/
private def lift (n : ℕ) (s : Fin n → Y × Set Y) (q : X × Set X) : Y × Set Y :=
  (i q.1, p ⁻¹' q.2 ∩ reply V n s)

/-- Lift a partial play. -/
private def lifts : (n : ℕ) → (Fin n → X × Set X) → Fin n → Y × Set Y
  | 0, _ => Fin.elim0
  | n + 1, t => Fin.snoc (α := fun _ ↦ Y × Set Y) (lifts n (t ∘ Fin.castSucc))
      (lift i p V n (lifts n (t ∘ Fin.castSucc)) (t (Fin.last n)))

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem lifts_past (q : ℕ → X × Set X) (n : ℕ) : lifts i p V n (past q n) =
    past (fun j ↦ lift i p V j (lifts i p V j (past q j)) (q j)) n := by
  induction n with
  | zero => exact funext fun j ↦ j.elim0
  | succ n ih =>
    have hc : past q (n + 1) ∘ Fin.castSucc = past q n := rfl
    funext j
    refine Fin.lastCases ?_ (fun j ↦ ?_) j
    · simp only [lifts, Fin.snoc_last, hc]
      rfl
    · simp only [lifts, Fin.snoc_castSucc, hc]
      rw [ih]
      rfl

end Simulation

/-- A retract of a strongly Choquet space is strongly Choquet. -/
theorem of_retract [h : StronglyChoquetSpace Y] {i : X → Y} {p : Y → X} (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i) : StronglyChoquetSpace X := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let R (n : ℕ) (t : Fin n → X × Set X) (q : X × Set X) : Set X :=
    i ⁻¹' interior (V n (lifts i p V n t) (lift i p V n (lifts i p V n t) q))
  have hl (n) (t : Fin n → X × Set X) (q : X × Set X) (hq : q.2 ∈ 𝓝 q.1)
      (hr : reply V n (lifts i p V n t) ∈ 𝓝 (i q.1)) :
      (lift i p V n (lifts i p V n t) q).2 ∈ 𝓝 (i q.1) :=
    inter_mem (hp.continuousAt.preimage_mem_nhds (by rwa [hpi q.1])) hr
  refine ⟨fun n t q ↦ if reply V n (lifts i p V n t) ∈ 𝓝 (i q.1) then R n t q else q.2,
    fun n t q hq ↦ ?_, fun q hq hs ↦ ?_⟩
  · beta_reduce
    split_ifs with hr
    · obtain ⟨h1, h2⟩ := hv n (lifts i p V n t) (lift i p V n (lifts i p V n t) q)
        (hl n t q hq hr)
      refine ⟨hi.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr h1), fun x hx ↦ ?_⟩
      have : p (i x) ∈ q.2 := (h2 (interior_subset hx)).1
      rwa [hpi x] at this
    · exact ⟨hq, Subset.rfl⟩
  · let P (j : ℕ) := lift i p V j (lifts i p V j (past q j)) (q j)
    have hP (n) : lifts i p V n (past q n) = past P n := lifts_past i p V q n
    have hr (n) : reply V n (lifts i p V n (past q n)) ∈ 𝓝 (i (q n).1) := by
      induction n with
      | zero => exact univ_mem
      | succ n ih =>
        have hx := hs n (mem_of_mem_nhds (hq (n + 1)))
        beta_reduce at hx
        rw [ite_eq_left ih] at hx
        have hx : i (q (n + 1)).1 ∈ interior (V n (lifts i p V n (past q n)) (P n)) := hx
        rw [hP] at hx ⊢
        exact mem_interior_iff_mem_nhds.mp hx
    obtain ⟨z, hz⟩ := hw P (fun n ↦ hl n _ _ (hq n) (hr n)) fun n y hy ↦ by
      have : y ∈ reply V (n + 1) (lifts i p V (n + 1) (past q (n + 1))) := hy.2
      rw [hP] at this
      exact this
    exact ⟨p z, fun n ↦ (hz n).1⟩

end StronglyChoquetSpace

end TopologyByExample
