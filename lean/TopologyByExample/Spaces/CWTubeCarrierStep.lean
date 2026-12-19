/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeCarrierBase

/-!
# Extending a carried map one cardinality at a time

The equation dF = B + σFd describes a chain map when B = 0 and σ = 1,
and a chain homotopy when σ = −1 and B is the difference of two chain maps.
Once F is defined on all proper faces of a simplex, the prescribed boundary
of its image is a cycle. The carrier supplies a filling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual.Carrier

variable {V I J : Type} {K : Complex V}
    [LinearOrder I] [LinearOrder J] {M : Model K I} {N : Model K J}
    {B : C I →ₗ[ℤ] C J} {σ : ℤ}

private def Stage (M : Model K I) (N : Model K J) (B : C I →ₗ[ℤ] C J) (σ : ℤ)
    (n : ℕ) (F : C I →ₗ[ℤ] C J) : Prop :=
  ∀ s : Finset I, M.valid s → s.card ≤ n →
    F (e s) ∈ supported (over N (M.shape s)) ∧
      d (F (e s)) = B (e s) + σ • F (d (e s))

private theorem boundary {s : Finset I} {n : ℕ} (h : s.card ≤ n + 1) :
    d (e s) ∈ supported (fun t ↦ t ⊆ s ∧ t.card ≤ n) := by
  rw [d_e]
  refine (supported _).sum_mem fun i hi ↦ (supported _).smul_mem _ (e_mem ?_)
  exact ⟨Finset.erase_subset i s, by rw [Finset.card_erase_of_mem hi]; omega⟩

private theorem extend_one (hB : Carried M N B)
    (hb : ∀ s, M.valid s → d (B (e s)) + σ • B (d (e s)) = 0)
    {n : ℕ} {F : C I →ₗ[ℤ] C J} (hF : Stage M N B σ n F)
    {s : Finset I} (hs : M.valid s) (hn : s.card ≤ n + 1) (hne : s.Nonempty) :
    ∃ y, y ∈ supported (over N (M.shape s)) ∧ d y = B (e s) + σ • F (d (e s)) := by
  have hsub := boundary hn
  have hm : F (d (e s)) ∈ supported (over N (M.shape s)) :=
    supported_map F (fun t ht ↦ over_mono N (M.mono ht.1)
      (hF t (M.lower ht.1 hs) ht.2).1) hsub
  have hf : d (F (d (e s))) = B (d (e s)) + σ • F (d (d (e s))) :=
    supported_ext (f := d.comp F) (g := B + σ • F.comp d)
      (fun t ht ↦ (hF t (M.lower ht.1 hs) ht.2).2) hsub
  apply fill N (M.shape s) (M.face s hs) (M.nonempty s hne)
  · exact (supported _).add_mem (hB s hs) ((supported _).smul_mem _ hm)
  · rw [map_add, map_smul, hf, d_d, map_zero, smul_zero, add_zero, hb s hs]

private theorem advance (hB : Carried M N B)
    (hb : ∀ s, M.valid s → d (B (e s)) + σ • B (d (e s)) = 0)
    {n : ℕ} {F : C I →ₗ[ℤ] C J} (hF : Stage M N B σ n F) :
    ∃ G, Stage M N B σ (n + 1) G ∧ G (e ∅) = F (e ∅) := by
  classical
  have h (s : Finset I) : ∃ y : C J, (s.card ≤ n → y = F (e s)) ∧
      (M.valid s → s.card ≤ n + 1 →
        y ∈ supported (over N (M.shape s)) ∧ d y = B (e s) + σ • F (d (e s))) := by
    by_cases hn : s.card ≤ n
    · exact ⟨F (e s), fun _ ↦ rfl, fun hs _ ↦ hF s hs hn⟩
    by_cases hs : M.valid s ∧ s.card ≤ n + 1
    · obtain ⟨y, hy⟩ := extend_one hB hb hF hs.1 hs.2
        (Finset.card_pos.mp (by omega))
      exact ⟨y, fun h ↦ (hn h).elim, fun _ _ ↦ hy⟩
    · exact ⟨0, fun h ↦ (hn h).elim, fun h k ↦ (hs ⟨h, k⟩).elim⟩
  choose y hy using h
  let G := Finsupp.linearCombination ℤ y
  have hg (s : Finset I) : G (e s) = y s := by
    simp only [G, e, Finsupp.linearCombination_single, one_smul]
  have prev (s : Finset I) (hs : s.card ≤ n) : G (e s) = F (e s) :=
    (hg s).trans ((hy s).1 hs)
  refine ⟨G, ?_, prev ∅ (Nat.zero_le n)⟩
  intro s hs hn
  have eq : G (d (e s)) = F (d (e s)) :=
    supported_ext (fun t ht ↦ prev t ht.2) (boundary hn)
  rw [eq, hg]
  exact (hy s).2 hs hn

/-- Extend a prescribed value on the empty simplex to a carried map satisfying
the differential equation on all supported chains. -/
theorem extend [Finite I] (hB : Carried M N B)
    (hb : ∀ s, M.valid s → d (B (e s)) + σ • B (d (e s)) = 0)
    (z : C J) (hz : z ∈ supported (over N (M.shape ∅))) (hd : d z = B (e ∅)) :
    ∃ F : C I →ₗ[ℤ] C J, Carried M N F ∧ F (e ∅) = z ∧
      ∀ x, x ∈ supported M.valid → d (F x) = B x + σ • F (d x) := by
  let := Fintype.ofFinite I
  have build (n : ℕ) : ∃ F, Stage M N B σ n F ∧ F (e ∅) = z := by
    induction n with
    | zero =>
      let F := Finsupp.linearCombination ℤ (fun _ : Finset I ↦ z)
      have hf : F (e ∅) = z := by
        simp only [F, e, Finsupp.linearCombination_single, one_smul]
      refine ⟨F, ?_, hf⟩
      intro s _ hs
      rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs), hf, d_empty, map_zero, smul_zero,
        add_zero, hd]
      exact ⟨hz, rfl⟩
    | succ n ih =>
      obtain ⟨F, hF, he⟩ := ih
      obtain ⟨G, hG, he'⟩ := advance hB hb hF
      exact ⟨G, hG, he'.trans he⟩
  obtain ⟨F, hF, he⟩ := build (Fintype.card I)
  refine ⟨F, fun s hs ↦ (hF s hs (Finset.card_le_univ _)).1, he, fun x hx ↦ ?_⟩
  exact supported_ext (f := d.comp F) (g := B + σ • F.comp d)
    (fun s hs ↦ (hF s hs (Finset.card_le_univ _)).2) hx

end TopologyByExample.CWTube.Dual.Carrier
