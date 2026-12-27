/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodePatterns
public import TopologyByExample.OpenProblems.Resolved.NormalCodeSafe

/-!
# Simultaneous neighbourhood lifting

A single countable prescription suffices for all reflected patterns. It leaves all
inputs within the countable model available for further choices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

namespace System

variable {c : Config} (s : System c)

/-- A free point on a specified part of the space may also use coordinates constant there. -/
def ClearOn (P : Set Pt) (C : Set Idx) (z : Pt) : Prop :=
  ∀ i ∈ C, s.clear i z ∨ ∀ y ∈ P, s.k i z = s.k i y

/-- Conditions on an assignment of safe neighbourhoods. -/
structure Ready (F : Family) (P : Set Pt) : Prop where
  /-- All assigned points lie in the designated part. -/
  sub : ∀ a, F.A a ⊆ P
  /-- Each assignment contains its centre. -/
  centre : ∀ a x, x ∈ cell s.k (F.g a x)
  /-- Each box contains all prerequisites. -/
  safe : ∀ a x, s.Safe (F.g a x)

/-- A countable prescription realizing all reflected patterns. -/
structure Scheme (F : Family) (P : Set Pt) where
  /-- Model. -/
  M : Set Idx
  /-- Enlarged set of coordinates. -/
  C : Set Idx
  /-- Petal prescription. -/
  v : Idx → Value
  /-- Countability. -/
  count : C.Countable
  /-- Inclusion. -/
  sub : M ⊆ C
  /-- Every pattern with a fresh label reflects. -/
  refl : F.Reflects M
  /-- All points realizing the prescription lift every applicable pattern. -/
  use : ∀ p ∈ F.types M, ∃ y : ℕ → Pt, Injective (F.label p.1 ∘ y) ∧
    ∀ n, y n ∈ F.A p.1 ∧ ∀ z, s.ClearOn P C z → (∀ i ∈ C, i ∉ M → free i z = v i) →
      (∀ i t, (i, t) ∈ p.2.val → Pass (s.k i z) t ∨
        (s.clear i z ∧ Pass (s.raw i (free i z)) t)) → z ∈ cell s.k (F.g p.1 (y n))

/-- Prescribe the inputs off a countable reflecting set for all its patterns at once. -/
theorem scheme (hn : ¬c.cuts) (F : Family) (P : Set Pt) (hr : s.Ready F P)
    (seed : Set Idx) (hseed : seed.Countable) :
    ∃ d : s.Scheme F P, seed ⊆ d.M := by
  obtain ⟨M, hm, hsub, h⟩ := F.model seed hseed
  choose input hi using fun a x => s.possible hn (F.fin a x) (hr.centre a x)
  obtain ⟨C, hc, hmc, v, hv⟩ := F.pack M hm input
  refine ⟨⟨M, C, v, hc, hmc, h, ?_⟩, hsub⟩
  intro p hp
  obtain ⟨y, hy, hg⟩ := hv p hp
  refine ⟨y, hy, fun n => ⟨(hg n).1.1, ?_⟩⟩
  intro z hz he hroot
  apply s.lift (hr.safe _ _) z
  intro i t ht
  by_cases hmem : i ∈ dom p.2.val
  · apply hroot i t
    exact (hg n).1.2 ▸ (show (i, t) ∈ restrictBox (F.g p.1 (y n)) (dom p.2.val)
      from ⟨ht, hmem⟩)
  obtain ⟨hC, hM, hval⟩ := (hg n).2 i (mem_dom ht) hmem
  rcases hz i hC with hcl | hconst
  · right
    refine ⟨hcl, ?_⟩
    rw [he i hC hM, hval]
    exact hi _ _ _ _ ht
  · left
    rw [hconst _ (hr.sub _ (hg n).1.1)]
    exact hr.centre _ _ i t ht

variable {s} {F : Family} {P : Set Pt}

/-- Being generic is independent of the inputs on M. -/
def Scheme.Generic (d : s.Scheme F P) (z : Pt) : Prop :=
  s.ClearOn P d.C z ∧ ∀ i ∈ d.C, i ∉ d.M → free i z = d.v i

/-- A generic point whose label is new belongs to infinitely many assigned neighbourhoods. -/
theorem Scheme.repeatAt (d : s.Scheme F P) (hr : s.Ready F P)
    {a : Idx} (ha : a ∈ d.M) {z : Pt} (hz : d.Generic z) (hx : z ∈ F.A a)
    (hl : b (F.label a z) ∉ d.M)
    (hd : ∀ i ∈ dom (F.g a z), i ∈ d.M → ∀ u, (s.k i z).2 = some u → b u ∈ d.M) :
    ∃ y : ℕ → Pt, Injective (F.label a ∘ y) ∧
      ∀ n, y n ∈ F.A a ∧ z ∈ cell s.k (F.g a (y n)) := by
  have hp := d.refl a ha z hx hl fun i t ht hi u hu =>
    hd i (mem_dom ht) hi u (((hr.centre a z) i t ht).2.trans hu)
  obtain ⟨y, hy, h⟩ := d.use _ hp
  exact ⟨y, hy, fun n => ⟨(h n).1,
    (h n).2 z hz.1 hz.2 fun i t ht => Or.inl (hr.centre a z i t ht.1)⟩⟩

end System

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
