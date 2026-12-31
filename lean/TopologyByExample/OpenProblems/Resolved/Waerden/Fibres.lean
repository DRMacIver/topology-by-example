/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Blocks
public import Mathlib.Data.Nat.Pairing

/-!
# Extending a van der Waerden ideal ultrafilter

Take the sets in the plane that have rich vertical sections over a set
in the given ultrafilter. A map can be made constant on each of these
sections, or it can be thinned using separated finite blocks. The first
case reduces to the preceding ultrafilter. The second case uses a fixed
bound on progression lengths depending only on the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal

/-- The first coordinate of a coded pair. -/
def pred (x : ℕ) := x.unpair.1

/-- The second coordinate of a coded pair. -/
def digit (x : ℕ) := x.unpair.2

/-- The section of a set of coded pairs at first coordinate `x`. -/
def fibre (x : ℕ) (A : Set ℕ) := (Nat.pair x) ⁻¹' A

/-- Images of large sets under `p` belong to the preceding ultrafilter. -/
def Projects (p : ℕ → ℕ) (v u : Ultrafilter ℕ) : Prop :=
  ∀ A ∈ (v : Filter ℕ), p '' A ∈ (u : Filter ℕ)

/-- A single map gives a progression of length k + 1 in the image of every large set. -/
def Length (k : ℕ) (u : Ultrafilter ℕ) : Prop :=
  ∃ g : ℕ → ℕ, ∀ A ∈ (u : Filter ℕ),
    ∃ a d : ℕ, 0 < d ∧ ∀ i : Fin (k + 1), a + i.val * d ∈ g '' A

variable {k : ℕ} {h : ℕ → ℕ} {u : Ultrafilter ℕ} {A : Set ℕ}

private theorem rich_split (x) (ha : Rich k (fibre x A)) (B : Set ℕ) :
    Rich k (fibre x (A ∩ B)) ∨ Rich k (fibre x (A ∩ Bᶜ)) := by
  classical
  obtain ⟨b, hb⟩ := ha.monoColour (fun y ↦ decide (Nat.pair x y ∈ B))
  cases b with
  | false =>
    exact Or.inr (hb.mono fun y hy ↦ ⟨hy.1, by simpa using hy.2⟩)
  | true =>
    exact Or.inl (hb.mono fun y hy ↦ ⟨hy.1, by simpa using hy.2⟩)

private theorem high (f : ℕ → ℕ)
    (hu : ∀ᶠ x in u, ∀ M, Rich k {y ∈ fibre x A | M < f (Nat.pair x y)}) :
    ∃ B ⊆ A, (∀ᶠ x in u, Rich k (fibre x B)) ∧ Sparse (f '' B) := by
  let T := {x | ∀ M, Rich k {y ∈ fibre x A | M < f (Nat.pair x y)}}
  have ht : T ∈ (u : Filter ℕ) := hu
  have : Nonempty T := (Filter.nonempty_of_mem ht).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (T × ℕ)
  obtain ⟨S, hS, hs⟩ := collect k f (fun n B ↦
    B ⊆ A ∧ HasGrid k (e n).2 (fibre (e n).1 B)) (by
    intro n M
    let x := (e n).1
    obtain ⟨D, hD, hf, hg, hd⟩ := (x.prop M).thin (f ∘ Nat.pair x.val) (e n).2
    refine ⟨Nat.pair x.val '' D, ⟨?_, hg.mono (subset_preimage_image ..)⟩,
      hf.image _, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact (hD hy).1
    · rwa [image_image]
    · rintro _ ⟨y, hy, rfl⟩
      exact (hD hy).2)
  refine ⟨_, iUnion_subset fun n ↦ (hS n).1, ?_, hs⟩
  filter_upwards [ht] with x hx
  intro m
  obtain ⟨n, hn⟩ := he (⟨x, hx⟩, m)
  have hg := (hS n).2
  rw [hn] at hg
  exact hg.mono (preimage_mono (subset_iUnion S n))

private theorem fibre_system (su : Stage h u) (k : ℕ) :
    System (h ∘ pred) (fun A ↦ ∀ᶠ x in u, Rich k (fibre x A)) where
  full := Eventually.of_forall fun _ ↦ rich_univ
  nonempty := by
    intro A hA
    obtain ⟨x, hx⟩ := hA.exists
    obtain ⟨y, hy⟩ := hx.nonempty
    exact ⟨_, hy⟩
  mono := by
    rintro A B hA ⟨n, hn⟩
    filter_upwards [hA, su.tends n] with x hx ht
    exact hx.mono fun y hy ↦ hn (Nat.pair x y) hy (by simpa [pred] using ht)
  split := fun ha B ↦ Ultrafilter.eventually_or.mp (ha.mono fun x hx ↦ rich_split x hx B)
  diagonal := by
    intro a ha hp
    obtain ⟨D, hD, hlo⟩ := diagonal_projections (h ∘ pred) (fun _ ↦ u)
      (fun _ ↦ h) (fun _ ↦ su) (fun _ A ↦ {x | Rich k (fibre x A)})
      (fun _ _ _ x hx hf ↦ Rich.mono hx fun y hy ↦
        hf (Nat.pair x y) hy (by simp [pred])) a ha (fun n _ ↦ hp n)
    exact ⟨D, hD 0, hlo⟩
  thin := by
    intro A ha f
    rcases Ultrafilter.eventually_or.mp
        (ha.mono fun x hx ↦ hx.split (f ∘ Nat.pair x)) with hb | hb
    · let T := {x | ∃ z, Rich k {y ∈ fibre x A | f (Nat.pair x y) = z}}
      have ht : T ∈ (u : Filter ℕ) := hb
      choose! g hg using (show ∀ x ∈ T, ∃ z, Rich k {y ∈ fibre x A |
        f (Nat.pair x y) = z} from fun _ hx ↦ hx)
      obtain ⟨D, hd, hsp⟩ := su.thin g
      refine ⟨{n ∈ A | pred n ∈ D ∧ f n = g (pred n)}, fun _ hx ↦ hx.1, ?_, hsp.mono ?_⟩
      · filter_upwards [ht, hd] with x hx hxd
        apply (hg x hx).mono
        rintro y ⟨hy, he⟩
        exact ⟨hy, by simpa [pred] using And.intro hxd he⟩
      · rintro _ ⟨n, hn, rfl⟩
        exact ⟨_, hn.2.1, hn.2.2.symm⟩
    · exact high f hb

/-- Functions with bounded sections reduce to the preceding coordinate. -/
def ConstantOnFibres (v : Ultrafilter ℕ) : Prop :=
  ∀ f : ℕ → ℕ, (∀ x, ∃ m, ∀ y, f (Nat.pair x y) ≤ m) →
    ∃ g : ℕ → ℕ, ∀ᶠ n in v, f n = g (pred n)

private def reduce (f : ℕ → ℕ) (A : Set ℕ) : Prop :=
  (∀ x, ∃ m, ∀ y, f (Nat.pair x y) ≤ m) → ∃ g : ℕ → ℕ, ∀ n ∈ A, f n = g (pred n)

private theorem reduce_thin (hA : ∀ᶠ x in u, Rich k (fibre x A)) (f : ℕ → ℕ) :
    ∃ B ⊆ A, (∀ᶠ x in u, Rich k (fibre x B)) ∧ reduce f B := by
  by_cases h : ∀ x, ∃ m, ∀ y, f (Nat.pair x y) ≤ m
  · have hr (x : ℕ) (hx : Rich k (fibre x A)) :
        ∃ z, Rich k {y ∈ fibre x A | f (Nat.pair x y) = z} := by
      obtain ⟨m, hm⟩ := h x
      obtain ⟨v, hv⟩ := hx.monoColour (fun y ↦
        (⟨f (Nat.pair x y), Nat.lt_succ_of_le (hm y)⟩ : Fin (m + 1)))
      exact ⟨v.val, hv.mono fun _ hy ↦ ⟨hy.1, congrArg Fin.val hy.2⟩⟩
    choose! g hg using hr
    refine ⟨{n ∈ A | f n = g (pred n)}, fun _ hx ↦ hx.1, ?_, fun _ ↦
      ⟨g, fun _ hn ↦ hn.2⟩⟩
    filter_upwards [hA] with x hx
    exact (hg x hx).mono fun y hy ↦ ⟨hy.1, by simpa [pred] using hy.2⟩
  · exact ⟨A, Subset.rfl, hA, fun he ↦ (h he).elim⟩

theorem Stage.extend (su : Stage h u) (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (k : ℕ) :
    ∃ v, Stage (h ∘ pred) v ∧ Projects pred v u ∧ Length k v ∧ ConstantOnFibres v := by
  obtain ⟨v, hv, hp, hr⟩ := (fibre_system su k).build_extra ch reduce reduce_thin
  refine ⟨v, hv, ?_, ⟨digit, ?_⟩, ?_⟩
  · intro A ha
    filter_upwards [hp A ha] with x hx
    obtain ⟨y, hy⟩ := hx.nonempty
    exact ⟨Nat.pair x y, hy, by simp [pred]⟩
  · intro A ha
    obtain ⟨x, hx⟩ := (hp A ha).exists
    obtain ⟨a, d, hd, he⟩ := hx.progression
    exact ⟨a, d, hd, fun i ↦ ⟨Nat.pair x _, he i, by simp [digit]⟩⟩
  · intro f hf
    obtain ⟨B, hb, hB⟩ := hr f
    obtain ⟨g, hg⟩ := hB hf
    exact ⟨g, Filter.mem_of_superset hb hg⟩

end TopologyByExample.OpenProblems.Resolved.Waerden
