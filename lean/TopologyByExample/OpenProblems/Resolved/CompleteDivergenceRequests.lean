/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceAmalgamate
public import TopologyByExample.Forcing.Square.Bound
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Finitely many decisions and sufficiently large hulls

For the reflection argument following A. Dow's *Compact C-closed spaces need not
be sequential*, combine finitely many requirements in either the full generic
or its intersection with an elementary hull. Ground parameters for different
families of requests can be collected before choosing the hull.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel Iteration

namespace Hull

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {N A x y : ZFSet.{u}}

/-- Closure of the hull under pairing. -/
theorem pair (h : Hull P N) (hx : x ∈ N) (hy : y ∈ N) : ZFSet.pair x y ∈ N := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  exact elemSubmodel_pair_mem ht hr (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In ho)
    he.2.2 hx hy

/-- Closure of the hull under projections. -/
theorem proj (h : Hull P N) (ha : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N := by
  obtain ⟨θ, ht, hr, -, he⟩ := h.model
  exact elemSubmodel_pair_proj_mem ht hr he.2.2 ha

/-- The hull contains every finite subset of itself. -/
theorem finite (h : Hull P N) (hf : Set.Finite {x | x ∈ A}) (hs : A ⊆ N) : A ∈ N := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In ho
  have aux (s : Set ZFSet.{u}) (hfin : s.Finite) (hs : ∀ x ∈ s, x ∈ N) :
      ∃ a ∈ N, ∀ x, x ∈ a ↔ x ∈ s := by
    induction s, hfin using Set.Finite.induction_on with
    | empty =>
      exact ⟨_, elemSubmodel_empty_mem ht hr hw he.2.2 ⟨_, h.domain⟩, fun _ ↦ by simp⟩
    | @insert x s _ _ ih =>
      obtain ⟨a, ha, heq⟩ := ih (fun y hy ↦ hs y (.inr hy))
      exact ⟨_, elemSubmodel_insert_mem ht hr hw he.2.2 (hs _ (.inl rfl)) ha,
        fun _ ↦ by rw [ZFSet.mem_insert_iff, heq, Set.mem_insert_iff]⟩
  obtain ⟨a, ha, hh⟩ := aux _ hf (fun _ hx ↦ hs hx)
  exact (show a = A from ZFSet.ext hh) ▸ ha

/-- All natural numbers are in the hull. -/
theorem nat (h : Hull P N) : ZFSet.omega ⊆ N := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  exact h.small (elemSubmodel_omega_mem ht hr
    (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In ho) he.2.2 ⟨_, h.domain⟩) isCountableIn_omega

end Hull

namespace Run

variable (W : Run.{u}) {N x p : ZFSet.{u}} {P Q : ZFSet.{u} → Prop}

/-- All elementary hulls containing some fixed countable set of ground parameters. -/
def Large (P : ZFSet.{u} → Prop) :=
  ∃ X ∈ W.M.carrier, IsCountableIn W.M.carrier X ∧ ∀ N, Hull W.Q N → X ⊆ N → P N

/-- Membership of a fixed parameter can always be arranged. -/
theorem large_mem (hx : x ∈ W.M.carrier) : W.Large fun N ↦ x ∈ N :=
  ⟨_, singleton_mem hx, isCountableIn_singleton hx, fun _ _ h ↦ h (ZFSet.mem_singleton.mpr rfl)⟩

variable {W}

/-- Collect the requirements on a single hull. -/
theorem Large.and (h : W.Large P) (k : W.Large Q) : W.Large fun N ↦ P N ∧ Q N := by
  obtain ⟨X, hx, hc, ht⟩ := h
  obtain ⟨Y, hy, hd, hs⟩ := k
  exact ⟨_, union_mem hx hy, isCountableIn_union hx hy hc hd, fun N hn hsub ↦
    ⟨ht N hn (fun _ hh ↦ hsub (ZFSet.mem_union.mpr (.inl hh))),
      hs N hn (fun _ hh ↦ hsub (ZFSet.mem_union.mpr (.inr hh)))⟩⟩

/-- Use elementarity inside the hull. -/
theorem Large.mono (h : W.Large P) (he : ∀ N, Hull W.Q N → P N → Q N) : W.Large Q := by
  obtain ⟨X, hx, hc, ht⟩ := h
  exact ⟨X, hx, hc, fun N hn hs ↦ he N hn (ht N hn hs)⟩

/-- Choose a hull satisfying the collected requirements. -/
theorem Large.get (h : W.Large P) : ∃ N, Hull W.Q N ∧ P N := by
  obtain ⟨X, hx, hc, ht⟩ := h
  obtain ⟨N, hn, hs⟩ := Hull.choose W.Q hx hc
  exact ⟨_, hn, ht _ hn hs⟩

variable (W) (S : Set ZFSet.{u})

/-- A condition from the specified part of G forcing a predicate of the changed run. -/
def Secures (R : Run.{u} → Prop) :=
  ∃ p ∈ W.G, p ∈ S ∧ ∀ H : W.Alternative, p ∈ H.val → R (W.change H)

/-- The selected conditions contain the top and are directed. -/
structure Directed : Prop where
  top : W.Q.one ∈ S
  pair : ∀ p ∈ W.G, p ∈ S → ∀ q ∈ W.G, q ∈ S →
    ∃ t ∈ W.G, t ∈ S ∧ W.Q.Le t p ∧ W.Q.Le t q

/-- We may always take the full filter. -/
theorem full : W.Directed Set.univ := by
  refine ⟨trivial, ?_⟩
  intro p hp _ q hq _
  obtain ⟨t, ht, h1, h2⟩ := W.generic.directed hp hq
  exact ⟨_, ht, trivial, h1, h2⟩

/-- We may also take just the conditions in the hull. -/
theorem inside (h : Hull W.Q N) : W.Directed N.toSet :=
  ⟨(in_hull h W.Q.one_mem_P).mpr (fun _ he ↦ (ZFSet.notMem_empty _ he).elim),
    fun _ hp hn _ hq hn' ↦ common h W.generic hp hn hq hn'⟩

variable {W S} {R T : Run.{u} → Prop}

/-- Force two requests at once. -/
theorem Directed.both (h : W.Directed S) (hr : W.Secures S R) (ht : W.Secures S T) :
    W.Secures S fun U ↦ R U ∧ T U := by
  obtain ⟨p, hp, hs, hh⟩ := hr
  obtain ⟨q, hq, hs', hh'⟩ := ht
  obtain ⟨t, hg, ht, h1, h2⟩ := h.pair _ hp hs _ hq hs'
  exact ⟨t, hg, ht, fun H hm ↦ ⟨hh H (H.property.upward hm (W.generic.subset hp) h1),
    hh' H (H.property.upward hm (W.generic.subset hq) h2)⟩⟩

/-- Change a request to a consequence, using the same condition. -/
theorem Secures.mono (h : W.Secures S R) (he : ∀ H : W.Alternative, R (W.change H) →
    T (W.change H)) : W.Secures S T := by
  obtain ⟨p, hp, hs, hf⟩ := h
  exact ⟨p, hp, hs, fun H hh ↦ he H (hf H hh)⟩

/-- Force a finite family of requests. -/
theorem Directed.all {ι : Type*} (h : W.Directed S) {F : Set ι} (hf : F.Finite)
    (A : ι → Run.{u} → Prop) (ha : ∀ x ∈ F, W.Secures S (A x)) :
    W.Secures S fun U ↦ ∀ x ∈ F, A x U := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, W.generic.one_mem, h.top, fun _ _ _ hx ↦ hx.elim⟩
  | @insert x F _ _ ih =>
    exact (h.both (ha _ (.inl rfl)) (ih fun y hy ↦ ha y (.inr hy))).mono
      fun _ hh y hy ↦ hy.elim (fun he ↦ he ▸ hh.1) (hh.2 y)

/-- A condition can be required to strengthen any previous condition in the same part. -/
theorem Secures.below (h : W.Secures S R) (hd : W.Directed S) (hp : p ∈ W.G) (hs : p ∈ S) :
    ∃ q ∈ W.G, q ∈ S ∧ W.Q.Le q p ∧ ∀ H : W.Alternative, q ∈ H.val → R (W.change H) := by
  obtain ⟨q, hq, hqs, ht⟩ := h
  obtain ⟨t, hg, hts, h1, h2⟩ := hd.pair _ hp hs _ hq hqs
  exact ⟨t, hg, hts, h1, fun H hm ↦ ht H (H.property.upward hm (W.generic.subset hq) h2)⟩

end Run

end TopologyByExample.OpenProblems.Resolved.Dow
