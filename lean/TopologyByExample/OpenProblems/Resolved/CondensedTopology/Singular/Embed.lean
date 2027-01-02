/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Complete suborders

A suborder of a poset of a transitive model is complete if it has the induced order, two of its
conditions which are compatible in the large poset are compatible in the small one, and its dense
sets in the model are predense in the large poset. Equivalently, the generic filters of the large
poset restrict to generic filters of the small one. A complete suborder of a poset which is
contained in another complete suborder is a complete suborder of that one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed

open Forcing Forcing.TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The poset `P₀` is a complete suborder of `P`. -/
structure Full (P₀ P : ForcingPoset M) : Prop where
  sub : P₀.P ⊆ P.P
  one : P₀.one = P.one
  le_iff : ∀ x ∈ P₀.P, ∀ y ∈ P₀.P, P.Le x y ↔ P₀.Le x y
  compat : ∀ x ∈ P₀.P, ∀ y ∈ P₀.P, P.Compat x y → P₀.Compat x y
  predense : ∀ D ∈ M, P₀.IsDense D → ∀ p ∈ P.P, ∃ d ∈ D, d ∈ P₀.P ∧ P.Compat d p

/-- The part of a filter in a suborder. -/
def part (P₀ : ForcingPoset M) (G : Set ZFSet.{u}) : Set ZFSet.{u} := {p | p ∈ G ∧ p ∈ P₀.P}

namespace Full

variable {P₀ P₁ P : ForcingPoset M} {G : Set ZFSet.{u}}

theorem refl (P : ForcingPoset M) : Full P P where
  sub _ h := h
  one := rfl
  le_iff _ _ _ _ := Iff.rfl
  compat _ _ _ _ h := h
  predense _ _ hd p hp := by
    obtain ⟨d, h, hdp⟩ := hd p hp
    exact ⟨d, h, hdp.mem_left, .of_le hdp⟩

theorem compat_iff (h : Full P₀ P) {x y : ZFSet.{u}} (hx : x ∈ P₀.P) (hy : y ∈ P₀.P) :
    P.Compat x y ↔ P₀.Compat x y :=
  ⟨h.compat x hx y hy, fun ⟨r, hr, h1, h2⟩ ↦
    ⟨r, h.sub hr, (h.le_iff r hr x hx).2 h1, (h.le_iff r hr y hy).2 h2⟩⟩

/-- Predense sets of the small poset are predense in the large one. -/
theorem predense' (h : Full P₀ P) {B : ZFSet.{u}} (hB : B ∈ M) (hBP : B ⊆ P₀.P)
    (hb : ∀ y ∈ P₀.P, ∃ b ∈ B, P₀.Compat b y) : ∀ p ∈ P.P, ∃ b ∈ B, P.Compat b p := by
  intro p hp
  have hl := P₀.le_mem
  have hD : ZFSet.sep (fun d ↦ ∃ b ∈ B, ZFSet.pair d b ∈ P₀.le) P₀.P ∈ M :=
    sep_mem_of_definable (by zfdef) P₀.P_mem
  obtain ⟨d, hd, hdP, r, hr, h1, h2⟩ := h.predense _ hD (fun y hy ↦ by
    obtain ⟨b, hb, r, hr, h1, h2⟩ := hb y hy
    exact ⟨r, ZFSet.mem_sep.2 ⟨hr, b, hb, h1⟩, h2⟩) p hp
  obtain ⟨-, b, hb, hdb⟩ := ZFSet.mem_sep.1 hd
  exact ⟨b, hb, r, hr, h1.trans ((h.le_iff d hdP b (hBP hb)).2 hdb), h2⟩

/-- Every condition has a reduction to the small poset. -/
theorem reduction (h : Full P₀ P) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    ∃ q ∈ P₀.P, ∀ q' ∈ P₀.P, P₀.Le q' q → P.Compat q' p := by
  by_contra hn
  push Not at hn
  have hl := P.le_mem
  have hP := P.P_mem
  have hpM := trans P.P_mem hp
  have hD : ZFSet.sep (fun d ↦ ¬ ∃ r ∈ P.P, ZFSet.pair r d ∈ P.le ∧
      ZFSet.pair r p ∈ P.le) P₀.P ∈ M :=
    sep_mem_of_definable (by zfdef) P₀.P_mem
  obtain ⟨d, hd, -, hdp⟩ := h.predense _ hD (fun y hy ↦ by
    obtain ⟨q, hq, hqy, hqp⟩ := hn y hy
    exact ⟨q, ZFSet.mem_sep.2 ⟨hq, hqp⟩, hqy⟩) p hp
  exact (ZFSet.mem_sep.1 hd).2 hdp

/-- Generic filters restrict to generic filters. -/
theorem generic (h : Full P₀ P) (hG : IsGeneric P G) : IsGeneric P₀ (part P₀ G) where
  subset _ hp := hp.2
  one_mem := ⟨h.one ▸ hG.one_mem, P₀.one_mem_P⟩
  upward p q hp hq hle := ⟨hG.upward hp.1 (h.sub hq) ((h.le_iff p hp.2 q hq).2 hle), hq⟩
  directed p q hp hq := by
    have hl := P₀.le_mem
    have hP := P₀.P_mem
    have hpM := trans P₀.P_mem hp.2
    have hqM := trans P₀.P_mem hq.2
    have hD : ZFSet.sep (fun d ↦ (ZFSet.pair d p ∈ P₀.le ∧ ZFSet.pair d q ∈ P₀.le) ∨
        (¬ ∃ r ∈ P₀.P, ZFSet.pair r d ∈ P₀.le ∧ ZFSet.pair r p ∈ P₀.le) ∨
        ¬ ∃ r ∈ P₀.P, ZFSet.pair r d ∈ P₀.le ∧ ZFSet.pair r q ∈ P₀.le) P₀.P ∈ M :=
      sep_mem_of_definable (by zfdef) P₀.P_mem
    obtain ⟨g, hg, d, hd, hgd⟩ := hG.exists_le_of_predense hG.one_mem hD fun r hr _ ↦ by
      obtain ⟨d, hd, -, hdr⟩ := h.predense _ hD (fun y hy ↦ by
        by_cases h1 : P₀.Compat y p
        · obtain ⟨y', hy', hy1, hy2⟩ := h1
          by_cases h2 : P₀.Compat y' q
          · obtain ⟨z, hz, hz1, hz2⟩ := h2
            exact ⟨z, ZFSet.mem_sep.2 ⟨hz, .inl ⟨hz1.trans hy2, hz2⟩⟩, hz1.trans hy1⟩
          · exact ⟨y', ZFSet.mem_sep.2 ⟨hy', .inr (.inr h2)⟩, hy1⟩
        · exact ⟨y, ZFSet.mem_sep.2 ⟨hy, .inr (.inl h1)⟩, .refl hy⟩) r hr
      exact ⟨d, hd, hdr.symm⟩
    obtain ⟨hdP, h1⟩ := ZFSet.mem_sep.1 hd
    have hdG := hG.upward hg (h.sub hdP) hgd
    rcases h1 with h1 | h1 | h1
    · exact ⟨d, ⟨hdG, hdP⟩, h1⟩
    · exact (h1 (h.compat d hdP p hp.2 (hG.compat hdG hp.1))).elim
    · exact (h1 (h.compat d hdP q hq.2 (hG.compat hdG hq.1))).elim
  meets_dense D hD hd := by
    obtain ⟨g, hg, d, hd, hgd⟩ := hG.exists_le_of_predense (A := ZFSet.sep (· ∈ P₀.P) D)
      hG.one_mem (by have := P₀.P_mem; exact sep_mem_of_definable (by zfdef) hD) fun r hr _ ↦ by
      obtain ⟨d, h1, h2, h3⟩ := h.predense D hD hd r hr
      exact ⟨d, ZFSet.mem_sep.2 ⟨h1, h2⟩, h3.symm⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.1 hd
    exact ⟨d, ⟨hG.upward hg (h.sub h2) hgd, h2⟩, h1⟩

/-- The inclusion as a complete embedding. -/
theorem exists_embedding (h : Full P₀ P) :
    ∃ i : CompleteEmbedding P₀ P, ∀ p ∈ P₀.P, apply i.fn p = p := by
  have hP := P₀.P_mem
  have hm : ZFSet.pairSep (fun x y ↦ x = y) P₀.P P₀.P ∈ M := pairSep_mem (by zfdef) hP hP
  have hf : ZFSet.IsFunc P₀.P P.P (ZFSet.pairSep (fun x y ↦ x = y) P₀.P P₀.P) := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨x, ?_, fun y hy ↦ ?_⟩⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
      exact ZFSet.pair_mem_prod.2 ⟨hx, h.sub hy⟩
    · exact ZFSet.mem_pairSep.2 ⟨x, hx, x, hx, rfl, rfl⟩
    · obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.1 hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      exact h.symm
  have ha (p : ZFSet.{u}) (hp : p ∈ P₀.P) :
      apply (ZFSet.pairSep (fun x y ↦ x = y) P₀.P P₀.P) p = p :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.mem_pairSep.2 ⟨p, hp, p, hp, rfl, rfl⟩)
  refine ⟨⟨_, hm, hf, ?_, fun x hx y hy hl ↦ ?_, fun x hx y hy hi hc ↦ ?_, fun p hp ↦ ?_⟩, ha⟩
  · rw [ha _ P₀.one_mem_P, h.one]
  · rw [ha x hx, ha y hy]
    exact (h.le_iff x hx y hy).2 hl
  · rw [ha x hx, ha y hy] at hc
    exact hi (h.compat x hx y hy hc)
  · obtain ⟨q, hq, hr⟩ := h.reduction hp
    exact ⟨q, hq, fun q' hq' hl ↦ by rw [ha q' hq']; exact hr q' hq' hl⟩

/-- A complete suborder in a larger complete suborder. -/
theorem between (h₀ : Full P₀ P) (h₁ : Full P₁ P) (hs : P₀.P ⊆ P₁.P) : Full P₀ P₁ where
  sub := hs
  one := h₀.one.trans h₁.one.symm
  le_iff x hx y hy := (h₁.le_iff x (hs hx) y (hs hy)).symm.trans (h₀.le_iff x hx y hy)
  compat x hx y hy h := h₀.compat x hx y hy ((h₁.compat_iff (hs hx) (hs hy)).2 h)
  predense D hD hd p hp := by
    obtain ⟨d, h1, h2, h3⟩ := h₀.predense D hD hd p (h₁.sub hp)
    exact ⟨d, h1, h2, h₁.compat d (hs h2) p hp h3⟩

theorem trans (h₀ : Full P₀ P₁) (h₁ : Full P₁ P) : Full P₀ P where
  sub := fun _ h ↦ h₁.sub (h₀.sub h)
  one := h₀.one.trans h₁.one
  le_iff x hx y hy := (h₁.le_iff x (h₀.sub hx) y (h₀.sub hy)).trans (h₀.le_iff x hx y hy)
  compat x hx y hy h := h₀.compat x hx y hy (h₁.compat x (h₀.sub hx) y (h₀.sub hy) h)
  predense D hD hd p hp := by
    have hP := P₀.P_mem
    obtain ⟨d, h1, h2⟩ := h₁.predense' (B := ZFSet.sep (· ∈ P₀.P) D)
      (sep_mem_of_definable (by zfdef) hD) (fun d hd ↦ h₀.sub (ZFSet.mem_sep.1 hd).2)
      (fun y hy ↦ by
        obtain ⟨d, h1, h2, h3⟩ := h₀.predense D hD hd y hy
        exact ⟨d, ZFSet.mem_sep.2 ⟨h1, h2⟩, h3⟩) p hp
    exact ⟨d, (ZFSet.mem_sep.1 h1).1, (ZFSet.mem_sep.1 h1).2, h2⟩

end Full

end

/-- Over a countable model, a suborder with the induced order is complete if the generic filters
restrict to generic filters. -/
theorem Full.of_generic {M : CTM.{u}} {P₀ P : ForcingPoset M.carrier} (hs : P₀.P ⊆ P.P)
    (ho : P₀.one = P.one) (hl : ∀ x ∈ P₀.P, ∀ y ∈ P₀.P, P.Le x y ↔ P₀.Le x y)
    (hg : ∀ G, IsGeneric P G → IsGeneric P₀ (part P₀ G)) : Full P₀ P where
  sub := hs
  one := ho
  le_iff := hl
  compat x hx y hy := fun ⟨r, hr, h1, h2⟩ ↦ by
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
    exact (hg G hG).compat ⟨hG.upward hrG (hs hx) h1, hx⟩ ⟨hG.upward hrG (hs hy) h2, hy⟩
  predense D hD hd p hp := by
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    obtain ⟨d, h1, h2⟩ := (hg G hG).meets_dense D hD hd
    exact ⟨d, h2, h1.2, hG.compat h1.1 hpG⟩

/-- The extension by the restricted filter is contained in the extension. -/
theorem Full.extension_subset {M : CTM.{u}} {P₀ P : ForcingPoset M.carrier} (h : Full P₀ P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    (M.extend _ (h.generic hG)).carrier ⊆ (M.extend _ hG).carrier := by
  have hg : genericSet P G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hP : P₀.P ∈ (M.extend _ hG).carrier :=
    subset_genericExtension (M := M.carrier) _ hG.one_mem P₀.P_mem
  have he : genericSet P₀ (part P₀ G) = genericSet P G ∩ P₀.P := by
    ext q
    rw [mem_genericSet (h.generic hG).subset, ZFSet.mem_inter, mem_genericSet hG.subset]
    rfl
  exact genericExtension_subset_of_mem (N := (M.extend _ hG).carrier) _ (h.generic hG).subset
    (subset_genericExtension (M := M.carrier) _ hG.one_mem) (he ▸ inter_mem hg hP)

assert_standard_axioms Full.exists_embedding
assert_standard_axioms Full.between
assert_standard_axioms Full.of_generic

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed
