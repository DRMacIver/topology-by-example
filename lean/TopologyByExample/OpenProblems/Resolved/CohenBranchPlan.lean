/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchRows

/-!
# Relations restricted by tests in the other factor

A branch observation records a node on the branch and a constraint on
its next value. For each test, certain observations suffice to pass it.
Pair an observation in one tree with a finite set of such observations
in the other tree. This permits a single trace to encode many restrictions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting (Code Rows numbers SplitsImage)

variable {X N T : Type}

/-- Finite sets contained in a set. -/
def parts {α : Type} (s : Set α) : Set (Finset α) := {F | (F : Set α) ⊆ s}

/-- Countably many finite subsets. -/
theorem count_parts {α : Type} {s : Set α} (h : s.Countable) : (parts s).Countable := by
  apply ((countable_ofPred_finite_subset h).preimage Finset.coe_injective).mono
  exact fun F hF ↦ ⟨F.finite_toSet, hF⟩

private theorem card_parts {α : Type} {s : Set α} (h : #s < 𝔠) : #(parts s) < 𝔠 := by
  classical
  let g (F : Finset s) : parts s :=
    ⟨F.image Subtype.val, by
      intro x hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
      exact y.property⟩
  have hg : Surjective g := by
    rintro ⟨F, hF⟩
    refine ⟨F.attach.image fun a ↦ (⟨a.val, hF a.property⟩ : s), Subtype.ext ?_⟩
    ext a; by_cases ha : a ∈ F
    · have hs : a ∈ s := hF ha
      simp [g, ha, hs]
    · simp [g, ha]
  apply (mk_le_of_surjective hg).trans_lt
  rcases finite_or_infinite s with hf | hi
  · exact mk_le_aleph0.trans_lt aleph0_lt_continuum
  rwa [mk_finset_of_infinite]

/-- Data used to choose labels in a pair of trees. -/
structure Plan (N T : Type) where
  /-- Which observations lead to a particular direction. -/
  dir : (N → Ink) → N → Set ((N × T) × ℕ)
  /-- Observations sufficient to pass a test. -/
  safe : (N → Ink) → N × T → Set (N × T)
  /-- Each node uses just countably many observations. -/
  small : ∀ f t, (dir f t).Countable
  /-- Each test uses just countably many observations. -/
  narrow : ∀ f q, (safe f q).Countable

/-- A direction only depends on earlier rows. A sufficient observation
may also depend on the rows at the test node itself. -/
structure Causal {path : X → OmegaOne → N} (s : Schedule path) (d : Plan N T) : Prop where
  /-- The input to a split does not use its own labels. -/
  dir : ∀ b t f g, (∀ u, s.time (b, u) < s.time (b, t) → f u = g u) → d.dir f t = d.dir g t
  /-- A test uses labels at most up to its own time. -/
  safe : ∀ b q f g, (∀ u, s.time (b, u) ≤ s.time (b, q.1) → f u = g u) →
    d.safe f q = d.safe g q

/-- One observation together with a finite list in the other tree. -/
abbrev Packet (N T : Type) := (N × T) × Finset (N × T)

/-- Coding of the joint observations. -/
abbrev Pack (N T : Type) := Packet N T ↪ Code

/-- One can code all these finite lists by reals. -/
theorem pack_exists [Countable T] (hn : #N ≤ 𝔠) : Nonempty (Pack N T) := by
  have h : #(N × T) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum hn (mk_le_aleph0.trans aleph0_le_continuum)
  apply (le_def _ _).mp
  rw [mk_set_nat, Packet, mk_prod, lift_id, lift_id]
  apply mul_le_of_le aleph0_le_continuum h
  rcases finite_or_infinite (N × T) with hf | hi
  · exact mk_le_aleph0.trans aleph0_le_continuum
  rwa [mk_finset_of_infinite]

namespace Plan

variable (d : Plan N T)

/-- Finite collections of sufficient observations covering all the tests. -/
def covers (g : N → Ink) (F : Finset (N × T)) : Set (Finset (N × T)) :=
  {w | (∀ q ∈ F, ∃ r ∈ w, r ∈ d.safe g q) ∧ (∀ r ∈ w, ∃ q ∈ F, r ∈ d.safe g q)}

private theorem covers_countable (g : N → Ink) (F : Finset (N × T)) :
    (d.covers g F).Countable := by
  apply (count_parts (F.countable_toSet.biUnion fun q _ ↦ d.narrow g q)).mono
  intro w hw r hr
  obtain ⟨q, hq, h⟩ := hw.2 r hr
  exact mem_iUnion₂.mpr ⟨q, hq, h⟩

/-- Use the first coordinate's direction if the second one is covered. -/
def joined (p : Pack N T) (f g : N → Ink) (t : N) (F : Finset (N × T)) : Rel :=
  {z | ∃ o w, (o, z.2) ∈ d.dir f t ∧ w ∈ d.covers g F ∧ p (o, w) = z.1}

private theorem small_joined (p : Pack N T) (f g : N → Ink) (t : N) (F : Finset (N × T)) :
    (d.joined p f g t F).Countable := by
  apply (((d.small f t).prod (d.covers_countable g F)).image
    (fun z ↦ (p (z.1.1, z.2), z.1.2))).mono
  rintro ⟨c, n⟩ ⟨o, w, ho, hw, hc⟩
  exact ⟨((o, n), w), ⟨ho, hw⟩, Prod.ext hc rfl⟩

variable {path : X → OmegaOne → N} (s : Schedule path)

/-- The allowable earlier tests on the other tree. -/
def earlier (b : Bool) (t : N) : Set (N × T) :=
  {q | s.time (!b, q.1) < s.time (b, t)}

private theorem small_earlier [Countable T] (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠)
    (b : Bool) (t : N) : #(earlier (T := T) s b t) < 𝔠 := by
  let f (q : earlier (T := T) s b t) : Iio (s.time (b, t)) × T :=
    (⟨_, q.property⟩, q.val.2)
  have hf : Injective f := by
    intro a c h
    exact Subtype.ext (Prod.ext (Prod.mk.inj (s.time.injective
      (congrArg Subtype.val (Prod.mk.inj h).1))).2 (Prod.mk.inj h).2)
  apply (mk_le_of_injective hf).trans_lt
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_le_continuum (small_time hc _)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Assign splitting rows for every earlier finite restriction. -/
theorem prepare [Countable T] (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hn : #N ≤ 𝔠)
    (hd : Causal s d) (p : Pack N T) (S : Rows) :
    ∃ a : ((Bool × N) × ℕ) ↪ Code, ∀ (L P : Set Code),
      (∀ R : Rel, R.Countable → ∀ i ∉ L, i ∉ S.bad R → SplitsImage (S.row i) R P) →
      let f := fun b t m ↦ S.row (a ((b, t), m))
      ∀ b t, (∀ m, a ((b, t), m) ∉ L) → ∀ F ∈ parts (earlier s b t),
        Paint (f b t) (d.joined p (f b) (f !b) t F) P := by
  let j (f : Bool × N → Ink) (z : Bool × N) :=
    d.joined p (fun u ↦ f (z.1, u)) (fun u ↦ f (!z.1, u)) z.2
  let U (f : Bool × N → Ink) (z : Bool × N) := j f z '' parts (earlier s z.1 z.2)
  have ht : #(Bool × N) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) hn
  have hu (f z) : #(U f z) < 𝔠 :=
    mk_image_le.trans_lt (card_parts (small_earlier s hc z.1 z.2))
  have hr : ∀ f z R, R ∈ U f z → R.Countable := by
    rintro f z _ ⟨F, _, rfl⟩
    exact d.small_joined _ _ _ _ _
  have he (f g z) (h : ∀ u, s.time u < s.time z → f u = g u) : U f z = U g z := by
    apply Set.image_congr
    intro F hF
    have hdir := hd.dir z.1 z.2 (fun u ↦ f (z.1, u)) (fun u ↦ g (z.1, u))
      (fun u hu ↦ h _ hu)
    have hs (q) (hq : q ∈ F) := hd.safe (!z.1) q (fun u ↦ f (!z.1, u))
      (fun u ↦ g (!z.1, u)) fun u hu ↦ h _ (hu.trans_lt (hF hq))
    have hcov : d.covers (fun u ↦ f (!z.1, u)) F = d.covers (fun u ↦ g (!z.1, u)) F := by
      ext w
      constructor
      · rintro ⟨ha, hb⟩
        refine ⟨fun q hq ↦ by rw [← hs q hq]; exact ha q hq, fun r hwr ↦ ?_⟩
        obtain ⟨q, hq, h⟩ := hb r hwr
        exact ⟨q, hq, by rwa [← hs q hq]⟩
      · rintro ⟨ha, hb⟩
        refine ⟨fun q hq ↦ by rw [hs q hq]; exact ha q hq, fun r hwr ↦ ?_⟩
        obtain ⟨q, hq, h⟩ := hb r hwr
        exact ⟨q, hq, by rwa [hs q hq]⟩
    simp only [j, joined, hdir, hcov]
  obtain ⟨a, ha⟩ := assign S s.time ht U hu hr he
  exact ⟨a, fun L P h b t ho F hF ↦ ha L P h (b, t) ho _ (mem_image_of_mem _ hF)⟩

end Plan

end TopologyByExample.OpenProblems.Resolved.CohenProducts
