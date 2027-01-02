/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformSpace
public import TopologyByExample.Theorems.AlphaArity.Diagonal

/-!
# Incompatible products have no convergent diagonal

Use the same untagged cell on every branch of an incompatible assignment.
No diagonal through strictly increasing rows can converge anywhere. A
nonzero coordinate limit forces eventual constancy. Zero limits everywhere
would give an infinite row-finite set meeting every support finitely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix Crossed

variable {J : Type} {M : Set Record} {S : J → Rule}

private theorem avoids {T : Rule} {b : Branch} {y : Point M T} {g : ℕ → D}
    (hi : Injective g)
    (ht : Tendsto (fun n ↦ pack b (g n)) atTop (@nhds (Point M T) _ y))
    {r : Record} (hr : r ∈ M) (hn : ¬T b r.answer) :
    (r.support ∩ range g).Finite := by
  have he : y = origin := by
    by_contra hy
    have hx := ht.eventually ((isolated hy).eventually_mem (mem_singleton _))
    obtain ⟨n, hm⟩ := eventually_atTop.mp hx
    have h : pack b (g n) = pack b (g (n + 1)) :=
      (mem_singleton_iff.mp (hm n le_rfl)).trans (mem_singleton_iff.mp (hm _ (Nat.le_succ n))).symm
    exact (Nat.lt_succ_self n).ne (hi (injective _ h))
  have h := (tendsto_iff.mp ht) _ (.inr ⟨r, hr, b, hn, rfl⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  refine (((finite_Iio N).image g).union (finite_singleton (0, 0))).subset ?_
  rintro _ ⟨hd, n, rfl⟩
  rcases lt_or_ge n N with hl | hl
  · exact .inl ⟨n, hl, rfl⟩
  have h0 : pack b (g n) = y :=
    (hN n hl).resolve_right fun hz ↦ hz.2 (mem_image_of_mem _ hd)
  exact .inr (injective b (h0.trans (he.trans (pack_zero b).symm)))

/-- Incompatible choices of branches supply rows with a common limit and
no convergent diagonal on any infinite set of rows. -/
theorem Complete.bad_rows (H : Complete M) (hc : ¬Compatible S) :
    ∃ (x : Product M S) (s : ℕ → ℕ → Product M S),
      (∀ n, Tendsto (s n) atTop (𝓝 x)) ∧
        ∀ y (r c : ℕ → ℕ), StrictMono r →
          ¬Tendsto (fun n ↦ s (r n) (c n)) atTop (𝓝 y) := by
  obtain ⟨f, hf⟩ := not_forall.mp hc
  let d (z : D) : Product M S := fun j ↦ pack (f j) z
  refine ⟨fun _ ↦ origin, fun n m ↦ d (n, m),
    fun n ↦ tendsto_pi_nhds.mpr fun j ↦ H.row (S j) (f j) n, ?_⟩
  intro y r c hr ht
  let g (n : ℕ) : D := (r n, c n)
  have hi : Injective g := fun _ _ h ↦ hr.injective (Prod.mk.inj h).1
  have hrow : RowFinite (range g) := by
    intro m
    refine Set.Subsingleton.finite ?_
    rintro _ ⟨hk, k, rfl⟩ _ ⟨hl, l, rfl⟩
    exact congrArg g (hr.injective ((show r k = m from hk).trans (Eq.symm hl)))
  refine infinite_range_of_injective hi (H.maximal _ hrow fun s hs ↦ ?_)
  obtain ⟨j, hj⟩ := not_forall.mp fun hh ↦ hf ⟨s.answer, hh⟩
  exact avoids hi ((tendsto_pi_nhds.mp ht) j) hs hj

/-- The bad rows refute α₄ and, given countable fan tightness, sequentiality. -/
theorem Complete.incompatible (H : Complete M) (hc : ¬Compatible S) :
    ¬Space .four (Product M S) ∧
      (FanTightness .fin (Product M S) → ¬SequentialSpace (Product M S)) := by
  obtain ⟨x, s, hs, hn⟩ := H.bad_rows hc
  constructor
  · intro h
    obtain ⟨r, c, hr, ht⟩ := sequence_diagonal hs
    exact hn x r c hr ht
  intro hfan hseq
  have hcl (n) : x ∈ closure (range (s n)) :=
    mem_closure_of_tendsto (hs n) (Eventually.of_forall fun _ ↦ mem_range_self _)
  obtain ⟨y, r, u, hr, hu, ht⟩ := hfan.diagonal_somewhere hcl
  choose c he using hu
  exact hn y r c hr (by rwa [show (fun n ↦ s (r n) (c n)) = u from funext he])

end TopologyByExample.Alpha.Arity.Uniform
