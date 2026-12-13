/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Ideal
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Ideals from linked compact conditions

We use sequences of refinements meeting countably many cofinal sets. Compactness
gives a common point. A countable coloring by linked families makes decisions dense
for every Borel set and bounds the size of antichains in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- The Cantor group. -/
abbrev X := ℕ → Bool

/-- A system of compact conditions, with stronger conditions higher in the order. -/
structure System (P : Type*) [Preorder P] where
  /-- The represented subset of the Cantor group. -/
  body : P → Set X
  /-- The bodies are nonempty. -/
  ne : ∀ p, (body p).Nonempty
  /-- Each body is closed. -/
  closed : ∀ p, IsClosed (body p)
  /-- Refinement shrinks the represented set. -/
  anti : Antitone body
  /-- The link class of a condition. -/
  color : P → ℕ
  /-- Conditions of the same color have a common refinement. -/
  link : ∀ p q, color p = color q → ∃ r, p ≤ r ∧ q ≤ r
  /-- A point in the intersection with an open set allows refinement into that set. -/
  refine_open : ∀ p U, IsOpen U → (body p ∩ U).Nonempty → ∃ q, p ≤ q ∧ body q ⊆ U
  /-- No single point is unavoidable. -/
  escape : ∀ p x, ∃ q, p ≤ q ∧ x ∉ body q

namespace System

variable {P : Type*} [Preorder P] (S : System P)

/-- A sequence meeting countably many requirements has all its limit points in the set. -/
def Forces (p : P) (A : Set X) : Prop :=
  ∃ D : Set (Order.Cofinal P), D.Countable ∧ ∀ f : ℕ → P, Monotone f →
    (∃ i, p ≤ f i) → (∀ d ∈ D, ∃ q ∈ d, ∃ i, q ≤ f i) →
    ∀ x, (∀ i, x ∈ S.body (f i)) → x ∈ A

variable {S} {p q : P} {A B : Set X}

/-- Membership in the body alone is sufficient. -/
theorem forces_of_subset (h : S.body p ⊆ A) : S.Forces p A := by
  refine ⟨∅, countable_empty, ?_⟩
  rintro f - ⟨i, hi⟩ - x hx
  exact h (S.anti hi (hx i))

/-- Forcing is monotone in both arguments. -/
theorem Forces.mono (h : S.Forces p A) (hpq : p ≤ q) (hab : A ⊆ B) : S.Forces q B := by
  obtain ⟨D, hd, h⟩ := h
  refine ⟨D, hd, ?_⟩
  rintro f hf ⟨i, hi⟩ hm x hx
  exact hab (h f hf ⟨i, hpq.trans hi⟩ hm x hx)

/-- The Rasiowa–Sikorski sequence realizes the requirements. -/
theorem Forces.nonempty (h : S.Forces p A) : A.Nonempty := by
  obtain ⟨D, hd, h⟩ := h
  let := hd.toEncodable
  let f := Order.sequenceOfCofinals p (fun d : D ↦ d.val)
  have hf : Monotone f := Order.sequenceOfCofinals.monotone p _
  have hm : ∀ d ∈ D, ∃ q ∈ d, ∃ i, q ≤ f i :=
    fun d hD ↦ ⟨_, Order.sequenceOfCofinals.encode_mem p (fun d : D ↦ d.val) ⟨d, hD⟩,
      _, le_rfl⟩
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun i ↦ S.body (f i)) (fun i ↦ S.anti (hf (Nat.le_succ i)))
      (fun i ↦ S.ne _) (S.closed _).isCompact (fun i ↦ S.closed _)
  exact ⟨x, h f hf ⟨0, le_rfl⟩ hm x (mem_iInter.1 hx)⟩

/-- Simultaneously meet two lists of requirements. -/
theorem Forces.inter (h : S.Forces p A) (k : S.Forces p B) : S.Forces p (A ∩ B) := by
  obtain ⟨D, hd, h⟩ := h
  obtain ⟨E, he, k⟩ := k
  refine ⟨D ∪ E, hd.union he, ?_⟩
  intro f hf hp hm x hx
  exact ⟨h f hf hp (fun d i ↦ hm d (Or.inl i)) x hx,
    k f hf hp (fun d i ↦ hm d (Or.inr i)) x hx⟩

/-- Countably many lists combine into one. -/
theorem forces_compl_iUnion {b : ℕ → Set X} (h : ∀ n, S.Forces p (b n)ᶜ) :
    S.Forces p (⋃ n, b n)ᶜ := by
  choose D hd hD using h
  refine ⟨⋃ n, D n, countable_iUnion hd, ?_⟩
  intro f hf hp hm x hx hxB
  obtain ⟨n, hn⟩ := mem_iUnion.1 hxB
  exact hD n f hf hp (fun d i ↦ hm d (mem_iUnion.2 ⟨n, i⟩)) x hx hn

/-- One representative per color suffices to turn dense local decisions into
a single countable list of requirements. -/
theorem forces_of_dense (h : ∀ q, p ≤ q → ∃ r, q ≤ r ∧ S.Forces r A) : S.Forces p A := by
  classical
  let I := {n : ℕ // ∃ r, S.color r = n ∧ S.Forces r A}
  choose t ht htA using fun n : I ↦ n.property
  choose D hd hD using htA
  let U := {q | (¬ ∃ r, p ≤ r ∧ q ≤ r) ∨ ∃ n, t n ≤ q}
  have hu : IsCofinal U := by
    intro q
    by_cases hc : ∃ r, p ≤ r ∧ q ≤ r
    · obtain ⟨r, hr, hqr⟩ := hc
      obtain ⟨s, hrs, hs⟩ := h r hr
      let n : I := ⟨S.color s, s, rfl, hs⟩
      obtain ⟨v, htv, hsv⟩ := S.link (t n) s (ht n)
      exact ⟨v, Or.inr ⟨n, htv⟩, hqr.trans (hrs.trans hsv)⟩
    · exact ⟨q, Or.inl hc, le_rfl⟩
  let u : Order.Cofinal P := ⟨U, hu⟩
  refine ⟨insert u (⋃ n, D n), (countable_iUnion hd).insert _, ?_⟩
  rintro f hf ⟨i, hi⟩ hm
  obtain ⟨v, hv, j, hj⟩ := hm u (mem_insert _ _)
  rcases (show v ∈ U from hv) with hbad | ⟨n, hn⟩
  · exact (hbad ⟨f (max i j), hi.trans (hf (le_max_left _ _)),
      hj.trans (hf (le_max_right _ _))⟩).elim
  · exact hD n f hf ⟨j, hn.trans hj⟩ fun d k ↦ hm d (mem_insert_of_mem u (mem_iUnion.2 ⟨n, k⟩))

/-- Dense decisions are preserved under the operations generating the Borel sets. -/
theorem decides (S : System P) (hb : IsBorelSet A) :
    ∀ p, ∃ q, p ≤ q ∧ (S.Forces q A ∨ S.Forces q Aᶜ) := by
  apply hb {B | ∀ p, ∃ q, p ≤ q ∧ (S.Forces q B ∨ S.Forces q Bᶜ)}
  · intro U hu p
    by_cases h : (S.body p ∩ U).Nonempty
    · obtain ⟨q, hpq, hq⟩ := S.refine_open p U hu h
      exact ⟨q, hpq, Or.inl (forces_of_subset hq)⟩
    · exact ⟨p, le_rfl, Or.inr (forces_of_subset fun x hx hU ↦ h ⟨x, hx, hU⟩)⟩
  · intro B h p
    obtain ⟨q, hpq, hq⟩ := h p
    exact ⟨q, hpq, by simpa only [compl_compl] using hq.symm⟩
  · intro b h p
    by_cases hpos : ∃ n q, p ≤ q ∧ S.Forces q (b n)
    · obtain ⟨n, q, hpq, hq⟩ := hpos
      exact ⟨q, hpq, Or.inl (hq.mono le_rfl (subset_iUnion _ n))⟩
    · refine ⟨p, le_rfl, Or.inr (forces_compl_iUnion fun n ↦ forces_of_dense ?_)⟩
      intro q hpq
      obtain ⟨r, hqr, hr | hr⟩ := h n q
      · exact (hpos ⟨n, r, hpq.trans hqr, hr⟩).elim
      · exact ⟨r, hqr, hr⟩

/-- The ideal has Borel witnesses and tests every initial condition. -/
def small (S : System P) : Set (Set X) :=
  {A | ∃ B, IsBorelSet B ∧ A ⊆ B ∧ ∀ p, S.Forces p Bᶜ}

/-- Each condition is positive. -/
theorem body_positive (S : System P) (p : P) : S.body p ∉ S.small := by
  rintro ⟨B, -, hb, hf⟩
  obtain ⟨x, hx, hx'⟩ := ((forces_of_subset hb).inter (hf p)).nonempty
  exact hx' hx

/-- The empty set is small. -/
theorem empty_small (S : System P) : ∅ ∈ S.small :=
  ⟨∅, fun _ h _ _ ↦ h _ isOpen_empty, subset_rfl,
    fun _ ↦ forces_of_subset fun _ _ h ↦ h⟩

/-- The Cantor group is positive. -/
theorem univ_positive [Nonempty P] (S : System P) : univ ∉ S.small := by
  obtain ⟨p⟩ := ‹Nonempty P›
  rintro ⟨B, hb, hs, hf⟩
  exact S.body_positive p ⟨B, hb, (subset_univ _).trans hs, hf⟩

/-- Smallness is hereditary. -/
theorem small_mono (S : System P) (A B : Set X) (hab : A ⊆ B) (h : B ∈ S.small) :
    A ∈ S.small := by
  obtain ⟨C, hc, hbc, hf⟩ := h
  exact ⟨C, hc, hab.trans hbc, hf⟩

/-- A closed set is Borel in the inductive presentation of the problem. -/
theorem borel_closed (h : IsClosed A) : IsBorelSet A := by
  intro D ho hc _
  simpa only [compl_compl] using hc _ (ho _ h.isOpen_compl)

/-- Every singleton is small. -/
theorem singleton_small (S : System P) (x : X) : {x} ∈ S.small := by
  refine ⟨{x}, borel_closed isClosed_singleton, subset_rfl, fun _ ↦ forces_of_dense ?_⟩
  intro q _
  obtain ⟨r, hqr, hr⟩ := S.escape q x
  refine ⟨r, hqr, forces_of_subset ?_⟩
  rintro y hy (rfl : y = x)
  exact hr hy

/-- Countable unions are small. -/
theorem small_iUnion (S : System P) (b : ℕ → Set X) (h : ∀ n, b n ∈ S.small) :
    (⋃ n, b n) ∈ S.small := by
  choose B hb hsub hf using h
  exact ⟨⋃ n, B n, fun D ho hc hu ↦ hu B fun n ↦ hb n D ho hc hu,
    iUnion_mono hsub, fun p ↦ forces_compl_iUnion fun n ↦ hf n p⟩

/-- The Borel basis is built into the definition. -/
theorem small_hull (S : System P) (A : Set X) (h : A ∈ S.small) :
    ∃ B ∈ S.small, IsBorelSet B ∧ A ⊆ B := by
  obtain ⟨B, hb, hs, hf⟩ := h
  exact ⟨B, ⟨B, hb, subset_rfl, hf⟩, hb, hs⟩

/-- Each positive Borel set is forced by a condition. -/
theorem force_positive (hb : IsBorelSet A) (hp : A ∉ S.small) : ∃ p, S.Forces p A := by
  by_contra h
  refine hp ⟨A, hb, subset_rfl, fun _ ↦ forces_of_dense ?_⟩
  intro q _
  obtain ⟨r, hqr, hr | hr⟩ := S.decides hb q
  · exact (h ⟨r, hr⟩).elim
  · exact ⟨r, hqr, hr⟩

/-- The quotient on Borel sets satisfies the countable chain condition. -/
theorem quotient_ccc (S : System P) (F : Set (Set X))
    (h : ∀ A ∈ F, IsBorelSet A ∧ A ∉ S.small)
    (hk : ∀ A ∈ F, ∀ B ∈ F, A ≠ B → A ∩ B ∈ S.small) : F.Countable := by
  choose f hf using fun A : F ↦ force_positive (h _ A.property).1 (h _ A.property).2
  refine Set.countable_iff_exists_injective.2 ⟨fun i ↦ S.color (f i), ?_⟩
  intro i j he
  by_contra hn
  obtain ⟨r, hi, hj⟩ := S.link (f i) (f j) he
  obtain ⟨B, -, hb, hfB⟩ := hk _ i.property _ j.property (mt Subtype.ext hn)
  have hr := (((hf i).mono hi subset_rfl).inter ((hf j).mono hj subset_rfl)).mono le_rfl hb
  obtain ⟨x, hx, hx'⟩ := (hr.inter (hfB r)).nonempty
  exact hx' hx

/-- A symmetry of the conditions induces a symmetry of the ideal. It suffices to
lift refinements, so conditions may admit multiple descriptions. -/
theorem small_preimage (S : System P) {g : X → X} (hg : Continuous g)
    (u : P → P) (hu : Monotone u)
    (lift : ∀ p q, u p ≤ q → ∃ r, p ≤ r ∧ q ≤ u r)
    (map : ∀ p, MapsTo g (S.body p) (S.body (u p)))
    (h : A ∈ S.small) : g ⁻¹' A ∈ S.small := by
  obtain ⟨B, hb, hs, hf⟩ := h
  have hb' : IsBorelSet (g ⁻¹' B) := by
    intro D ho hc hi
    apply hb {T | g ⁻¹' T ∈ D}
    · exact fun T hT ↦ ho _ (hT.preimage hg)
    · exact fun T hT ↦ hc _ hT
    · intro b h
      change g ⁻¹' (⋃ n, b n) ∈ D
      rw [preimage_iUnion]
      exact hi _ h
  refine ⟨_, hb', preimage_mono hs, ?_⟩
  intro p
  obtain ⟨D, hd, hD⟩ := hf (u p)
  -- The direct image need only be cofinal in the given requirement.
  let pull (d : Order.Cofinal P) : Order.Cofinal P :=
    ⟨{r | ∃ q ∈ d, q ≤ u r}, by
      intro a
      obtain ⟨q, hq, ha⟩ := d.isCofinal (u a)
      obtain ⟨r, har, hqr⟩ := lift a q ha
      exact ⟨r, ⟨q, hq, hqr⟩, har⟩⟩
  refine ⟨pull '' D, hd.image _, ?_⟩
  rintro f hm ⟨i, hi⟩ hmeet x hx
  exact hD (u ∘ f) (hu.comp hm) ⟨i, hu hi⟩ (by
    intro d h
    obtain ⟨r, ⟨q, hq, hqr⟩, n, hn⟩ := hmeet _ (mem_image_of_mem pull h)
    exact ⟨q, hq, n, hqr.trans (hu hn)⟩) (g x) fun n ↦ map (f n) (hx n)

end System

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
