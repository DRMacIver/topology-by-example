/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.NoetherianSpace

/-!
# Cover selections in Noetherian spaces

Keep all finite intersections of the complements of earlier moves. At every
inning meet each nonempty intersection. For any point, a minimal
remaining closed set containing it cannot be shrunk again.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace Set Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [NoetherianSpace X]

omit [NoetherianSpace X] in
private theorem shrink {U : Set X} (ho : IsOpen U) (C : Closeds X)
    (hit : ∃ x ∈ C, x ∈ U) : C ⊓ Closeds.closure Uᶜ < C := by
  obtain ⟨x, hx, hu⟩ := hit
  refine lt_of_le_not_ge inf_le_left fun h ↦ ?_
  have ht : x ∈ closure Uᶜ := (h hx).2
  rw [ho.isClosed_compl.closure_eq] at ht
  exact ht hu

/-- Meet the remaining closed set until it is empty. -/
theorem noetherian_strategic : Wins .point .one .history X := by
  classical
  have choice (V : Set (Set X)) (C : Closeds X) (h : Legal .point V) :
      ∃ u ∈ V, ((C : Set X).Nonempty → ∃ x ∈ C, x ∈ u) := by
    by_cases he : (C : Set X).Nonempty
    · obtain ⟨x, hx⟩ := he
      obtain ⟨u, hu, hsub⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, fun _ ↦ ⟨x, hx, hsub rfl⟩⟩
    · obtain ⟨u, hu⟩ := h.1
      exact ⟨u, hu, fun hn ↦ (he hn).elim⟩
  choose! g hg hh using choice
  let T (U : ℕ → Set (Set X)) : ℕ → Closeds X :=
    Nat.rec ⊤ fun n C ↦ C ⊓ Closeds.closure (g (U n) C)ᶜ
  refine ⟨fun U n ↦ {g (U n) (T U n)}, ?_, ?_⟩
  · intro U V n he
    have aux (k : ℕ) (hk : k ≤ n) : T U k = T V k := by
      induction k with
      | zero => rfl
      | succ k ih =>
        change T U k ⊓ Closeds.closure (g (U k) (T U k))ᶜ =
          T V k ⊓ Closeds.closure (g (V k) (T V k))ᶜ
        rw [ih (Nat.le_of_succ_le hk), he k (Nat.le_of_succ_le hk)]
    dsimp only
    rw [aux n le_rfl, he n le_rfl]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg _ _ (h n)), _, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    suffices ∃ n, x ∈ g (U n) (T U n) by
      obtain ⟨n, hn⟩ := this
      exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
    by_contra! hmiss
    have hm (n : ℕ) : x ∈ T U n := by
      induction n with
      | zero => trivial
      | succ n ih => exact ⟨ih, subset_closure (hmiss n)⟩
    obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range (T U)) (range_nonempty _)
    exact hmin (T U (n+1)) (mem_range_self (n+1)) (shrink ((h n).2.1 _ (hg _ _ (h n))) _
      (hh _ _ (h n) ⟨x, hm n⟩))

private theorem noetherian_selection (U : ℕ → Set (Set X)) (h : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ f n := by
  classical
  have choice (n : ℕ) (S : Finset (Closeds X)) :
      ∃ u ∈ U n, ∀ C ∈ S, (C : Set X).Nonempty → ∃ x ∈ C, x ∈ u := by
    let A : Set (Closeds X) := {C : Closeds X | C ∈ S ∧ (C : Set X).Nonempty}
    let pick (C : A) := C.property.2.choose
    have hfin : A.Finite := S.finite_toSet.subset fun _ he ↦ he.1
    let := hfin.fintype
    obtain ⟨u, hu, hsub⟩ := (h n).2.2.2 _ (finite_range pick)
    refine ⟨u, hu, fun C hC he ↦ ?_⟩
    let c : A := ⟨C, hC, he⟩
    exact ⟨pick c, c.property.2.choose_spec, hsub (mem_range_self c)⟩
  choose g hg hh using choice
  let T : ℕ → Finset (Closeds X) :=
    Nat.rec {⊤} fun n S ↦ S ∪ S.image (fun C ↦ C ⊓ Closeds.closure (g n S)ᶜ)
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  refine ⟨fun n ↦ g n (T n), fun n ↦ hg n _, fun x ↦ ?_⟩
  let A := {C : Closeds X | x ∈ C ∧ ∃ n, C ∈ T n}
  have ha : A.Nonempty := ⟨⊤, trivial, 0, Finset.mem_singleton_self _⟩
  obtain ⟨C, ⟨hx, n, hn⟩, hmin⟩ := wellFounded_lt.has_min A ha
  filter_upwards [eventually_ge_atTop n] with k hk
  by_contra hmiss
  have hc : C ∈ T k := hm hk hn
  refine hmin (C ⊓ Closeds.closure (g k (T k))ᶜ) ⟨⟨hx, subset_closure hmiss⟩, k+1,
    Finset.mem_union_right _ (Finset.mem_image_of_mem _ hc)⟩ ?_
  exact shrink ((h k).2.1 _ (hg k _)) _ (hh k _ _ hc ⟨x, hx⟩)

/-- Each point can be covered in all but finitely many innings. -/
theorem noetherian_omega : Wins .omega .one .sequence X := by
  classical
  choose! f hf he using noetherian_selection (X := X)
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n h
    rw [show U = V from funext fun i ↦ h i trivial]
  · intro U h
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U h n), _, rfl⟩, fun s hs ↦ ?_⟩
    change s.Finite at hs
    have hc : ∀ᶠ n in atTop, ∀ x ∈ s, x ∈ f U n := hs.eventually_all.mpr fun x _ ↦ he U h x
    obtain ⟨n, hn⟩ := hc.exists
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, fun x hx ↦ hn x hx⟩

end TopologyByExample.CoverGames
