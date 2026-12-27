/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Split

/-!
# Combining recursive comparisons of countable orders

A request to embed one point x needs at most code(x) + 1 iterations
of the splitting rule, since each recursive call raises the least code.
Comparisons of pairs are proved allowing different bounds for the two points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

variable {T : Type} [PartialOrder T] {R : Set T → Set T → Prop} {code : T → ℕ}

namespace Split

private abbrev Approx (R : Set T → Set T → Prop) :=
  ∀ A B : Set T, R A B → ∀ x ∈ A, T

open Classical in
private def advance (g : Approx R) {A B} (d : Split R code A B)
    (i : d.Idx) (x : T) (hx : x ∈ d.src i) : T :=
  if h : Embeds (d.src i) (d.dst i) then Exists.choose h x
  else g _ _ ((d.step i).resolve_left h).1 x hx

variable (D : ∀ A B, R A B → Split R code A B)

private def run : ℕ → Approx R
  | 0 => fun _ _ _ x _ ↦ x
  | n + 1 => fun A B h x hx ↦
    advance (run n) (D A B h) _ x ((D A B h).mem ⟨x, hx⟩)

private theorem advance_mem (n : ℕ) {A B} (d : Split R code A B) (i : d.Idx)
    (x) (hx : x ∈ d.src i) (k : ℕ) (hk : ∀ y ∈ A, k ≤ code y)
    (hn : code x < n + 1 + k)
    (ih : ∀ A B (h : R A B) (x) (hx : x ∈ A) (k : ℕ),
      (∀ y ∈ A, k ≤ code y) → code x < n + k → run D n A B h x hx ∈ B) :
    advance (run D n) d i x hx ∈ d.dst i := by
  unfold advance
  split
  · next h => exact (Exists.choose_spec h).1 hx
  · next h =>
      refine ih _ _ _ _ _ (k+1) ?_ (by omega)
      intro z hz
      obtain ⟨y, hy, hyz⟩ := ((d.step i).resolve_left h).2 z hz
      exact (hk y hy).trans_lt hyz

private theorem run_mem (n : ℕ) :
    ∀ A B (h : R A B) (x) (hx : x ∈ A) (k : ℕ),
      (∀ y ∈ A, k ≤ code y) → code x < n + k → run D n A B h x hx ∈ B := by
  induction n with
  | zero =>
    intro A B h x hx k hk hn
    exact ((hk _ hx).not_gt (by simpa using hn)).elim
  | succ n ih =>
    intro A B h x hx k hk hn
    let d := D A B h
    exact d.sub _ (advance_mem D n d _ _ (d.mem ⟨x, hx⟩) k hk hn ih)

private theorem run_compare (n : ℕ) :
    ∀ m A B (h : R A B) x (hx : x ∈ A) y (hy : y ∈ A) k,
      (∀ z ∈ A, k ≤ code z) → code x < n + k → code y < m + k →
      (x ≤ y ↔ run D n A B h x hx ≤ run D m A B h y hy) := by
  induction n with
  | zero =>
    intro m A B h x hx y hy k hk hn
    exact ((hk _ hx).not_gt (by simpa using hn)).elim
  | succ n ih =>
    rintro (_ | m) A B h x hx y hy k hk hn hm
    · exact ((hk _ hy).not_gt (by simpa using hm)).elim
    let d := D A B h
    suffices ∀ (i : d.Idx) (hxi : x ∈ d.src i) (j : d.Idx) (hyj : y ∈ d.src j),
        x ≤ y ↔ advance (run D n) d i x hxi ≤ advance (run D m) d j y hyj from
      this _ (d.mem ⟨x, hx⟩) _ (d.mem ⟨y, hy⟩)
    intro i hxi j hyj
    by_cases hij : i = j
    · subst j
      unfold advance
      split
      · next h => exact (Exists.choose_spec h).2 _ hxi _ hyj
      · next h =>
          refine ih m _ _ _ _ hxi _ hyj (k+1) ?_ (by omega) (by omega)
          intro z hz
          obtain ⟨t, ht, htz⟩ := ((d.step i).resolve_left h).2 z hz
          exact (hk _ ht).trans_lt htz
    · exact d.cross hij _ hxi _ hyj _
        (advance_mem D n d i x hxi k hk hn (run_mem D n)) _
        (advance_mem D m d j y hyj k hk hm (run_mem D m))

/-- A recursive matching procedure terminating by increasing the minimum
source code embeds each related pair of sets. -/
theorem embeds (D : ∀ A B, R A B → Split R code A B) {A B} (h : R A B) :
    Embeds A B := by
  classical
  let f (x) := if hx : x ∈ A then run D (code x + 1) A B h x hx else x
  refine ⟨f, ?_, ?_⟩
  · intro x hx
    simp only [f, hx, ↓reduceDIte]
    exact run_mem D _ _ _ _ _ _ 0 (fun _ _ ↦ Nat.zero_le _) (by omega)
  · intro x hx y hy
    simp only [f, hx, hy, ↓reduceDIte]
    exact run_compare D _ _ _ _ _ _ _ _ _ 0 (fun _ _ ↦ Nat.zero_le _) (by omega) (by omega)

end Split

/-- A countable comparison principle. At every pair with a nonempty source
it suffices to split off the least point in any prescribed enumeration. -/
theorem Embeds.of_split [Countable T] (R : Set T → Set T → Prop)
    (hf : ∀ A B, R A B → ∀ code : T → ℕ, Injective code →
      ∀ a ∈ A, (∀ x ∈ A, code a ≤ code x) → Nonempty (Split R code A B))
    {A B} (h : R A B) : Embeds A B := by
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat T
  have hall (S U) (hs : R S U) : Nonempty (Split R c S U) := by
    rcases S.eq_empty_or_nonempty with he | hn
    · exact ⟨Split.done _ _ (.of_subset (he ▸ empty_subset _))⟩
    obtain ⟨a, ha, he⟩ := Nat.sInf_mem (hn.image c)
    exact hf S U hs c hc a ha fun x hx ↦ he ▸ Nat.sInf_le (mem_image_of_mem _ hx)
  exact Split.embeds (fun S U hs ↦ Classical.choice (hall S U hs)) h

end TopologyByExample.TreeEmbedding
