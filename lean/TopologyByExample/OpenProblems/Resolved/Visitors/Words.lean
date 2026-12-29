/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Extension
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Compact sets of words

Each finite word stage has a compact parametrization inside a countable
power of the alphabet. Allowing a quotient of two earlier words at each
step ensures the union of the stages is a subgroup.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


/-- A compact parametrization by a subspace of a countable power of A. -/
def Model (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ ∃ (I : Type) (_ : Countable I) (g : X → I → A), IsEmbedding g

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

theorem Model.frechet (h : Model X) : FrechetUrysohnSpace X := by
  obtain ⟨_, I, _, g, hg⟩ := h
  have := letters_frechet I
  exact hg.isInducing.frechetUrysohnSpace

theorem Model.product (h : Model X) (k : Model Y) : Model (X × Y) := by
  obtain ⟨_, I, _, g, hg⟩ := h
  obtain ⟨_, J, _, f, hf⟩ := k
  exact ⟨inferInstance, I ⊕ J, inferInstance, _,
    Homeomorph.sumArrowHomeomorphProdArrow.symm.isEmbedding.comp (hg.prodMap hf)⟩

private theorem model_bool : Model Bool := by
  let d : D := Classical.arbitrary _
  let e (b : Bool) : Unit → A := fun _ ↦ if b then ↑d else ∞
  refine ⟨inferInstance, Unit, inferInstance, e,
    (Continuous.isClosedEmbedding continuous_of_discreteTopology ?_).isEmbedding⟩
  intro b c h
  have he := congrFun h ()
  cases b <;> cases c <;> simp_all [e]

/-- A compact set with such a parametrization. -/
def Param (S : Set Z) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Z), Model X ∧ Continuous f ∧ range f = S

theorem Param.compact {S : Set Z} (h : Param S) : IsCompact S := by
  obtain ⟨X, _, f, ⟨_, -⟩, hf, rfl⟩ := h
  exact isCompact_range hf

theorem Param.union {S T : Set Z} (h : Param S) (h' : Param T)
    (hs : S.Nonempty) (ht : T.Nonempty) : Param (S ∪ T) := by
  obtain ⟨X, _, f, hm, hf, rfl⟩ := h
  obtain ⟨Y, _, e, hm', he, rfl⟩ := h'
  obtain ⟨_, x, rfl⟩ := hs
  obtain ⟨_, y, rfl⟩ := ht
  let g (p : (X × Y) × Bool) := if p.2 then f p.1.1 else e p.1.2
  refine ⟨_, _, g, (hm.product hm').product model_bool, ?_, ?_⟩
  · apply continuous_iff_continuousAt.mpr
    rintro ⟨u, b⟩
    have hc : Continuous (fun v : (X × Y) × Bool ↦ if b then f v.1.1 else e v.1.2) := by
      cases b
      · exact he.comp continuous_fst.snd
      exact hf.comp continuous_fst.fst
    apply hc.continuousAt.congr
    have hq : ∀ᶠ p : (X × Y) × Bool in 𝓝 (u, b), p.2 = b :=
      continuous_snd.continuousAt.eventually_mem (s := {b}) (by simp)
    filter_upwards [hq] with p hp
    simp [g, hp]
  · ext z
    constructor
    · rintro ⟨⟨u, b⟩, rfl⟩
      cases b
      · exact .inr (mem_range_self _)
      exact .inl (mem_range_self _)
    rintro (⟨v, rfl⟩ | ⟨w, rfl⟩)
    · exact ⟨((v, y), true), rfl⟩
    exact ⟨((x, w), false), rfl⟩

theorem Param.insert {S : Set Z} (h : Param S) (hs : S.Nonempty) (a : Z) :
    Param (insert a S) := by
  have ha : Param ({a} : Set Z) :=
    ⟨_, _, fun _ : Bool ↦ a, model_bool, continuous_const, range_const⟩
  rw [← singleton_union]
  exact ha.union h (singleton_nonempty _) hs

variable [Group Z]

/-- Enlarge the word set by taking pairwise quotients. -/
def grow (S : Set Z) : Set Z :=
  {z | ∃ a ∈ S, ∃ b ∈ S, a / b = z}

private theorem Param.grow [IsTopologicalGroup Z] {S : Set Z} (h : Param S) :
    Param (grow S) := by
  obtain ⟨X, _, f, hm, hf, rfl⟩ := h
  refine ⟨_, _, fun p : X × X ↦ f p.1 / f p.2, hm.product hm,
    (hf.comp continuous_fst).div' (hf.comp continuous_snd), ?_⟩
  ext z
  constructor
  · rintro ⟨p, rfl⟩
    exact ⟨_, mem_range_self _, _, mem_range_self _, rfl⟩
  rintro ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, rfl⟩
  exact ⟨(x, y), rfl⟩

/-- Increasing envelope of the generators. -/
def span (f : W → Z) : ℕ → Set Z
  | 0 => insert 1 (closure (f '' level 0))
  | n + 1 => grow (span f n) ∪ insert 1 (closure (f '' level (n + 1)))

theorem span_one (f : W → Z) (n : ℕ) : 1 ∈ span f n := by
  cases n with
  | zero => exact .inl rfl
  | succ n => exact .inr (.inl rfl)

theorem span_contains (f : W → Z) (n : ℕ) : f '' level n ⊆ span f n := by
  cases n with
  | zero => exact fun _ h ↦ .inr (subset_closure h)
  | succ n => exact fun _ h ↦ .inr (.inr (subset_closure h))

theorem span_div (f : W → Z) {n : ℕ} {x y : Z} (hx : x ∈ span f n) (hy : y ∈ span f n) :
    x / y ∈ span f (n + 1) :=
  .inl ⟨x, hx, y, hy, rfl⟩

theorem span_mono (f : W → Z) : Monotone (span f) :=
  monotone_nat_of_le_succ fun n _ hx ↦ by simpa using span_div f hx (span_one f n)

theorem represented {G : Type} [UniformSpace G] [Group G] [IsTopologicalGroup G]
    [CompleteSpace G] [T2Space G] {f : W → G} (hf : ∀ n, ContinuousOn f (level n)) (n : ℕ) :
    Param (span f n) := by
  have base (m : ℕ) : Param (insert 1 (closure (f '' level m))) := by
    have hc : IsCompact (closure (level m)) := isClosed_closure.isCompact
    have hne : (level m).Nonempty :=
      ⟨_, level_mono (Nat.zero_le m) (mem_range_self (Classical.arbitrary D))⟩
    refine Param.insert ?_ (closure_nonempty_iff.mpr (hne.image f)) _
    obtain ⟨g, hg, he⟩ := extend_stage hf m
    refine ⟨_, _, (closure (level m)).domRestrict g,
      ⟨isCompact_iff_compactSpace.mp hc, ℕ, inferInstance, _, IsEmbedding.subtypeVal⟩,
      hg.domRestrict, ?_⟩
    rw [range_domRestrict, ← he.image_eq]
    exact hg.image_closure.antisymm (closure_minimal (image_mono subset_closure)
      (hc.image_of_continuousOn hg).isClosed)
  induction n with
  | zero => exact base _
  | succ n ih =>
    exact ih.grow.union (base _)
      ⟨_, 1, span_one _ _, 1, span_one _ _, rfl⟩ ⟨_, .inl rfl⟩

end

end TopologyByExample.OpenProblems.Resolved.Visitors
