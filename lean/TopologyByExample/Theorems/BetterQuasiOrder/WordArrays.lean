/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.WordRules

/-!
# Better quasi ordering of generated countable words

Minimize a bad array with respect to letter-preserving embeddings of
smaller rank. The resulting relative better quasi order on immediate
blocks rules out each possible operation at the top of the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

variable {Q : Type*} {r : Q → Q → Prop} {P : Ellentuck → Set Q}

/-- Split an array according to the value of a predicate on the current label. -/
theorem Good.split {V : Ellentuck → Q → Prop} {p q : Q → Prop}
    (h : Good r (fun X ↦ {a | p a ∧ V X a}))
    (g : Good r (fun X ↦ {a | q a ∧ V X a})) :
    Good r (fun X ↦ {a | (p a ∨ q a) ∧ V X a}) := by
  intro A f hf hp
  obtain ⟨B, hb, hg | hg⟩ := homogeneous A (hf.test p)
  · obtain ⟨X, hx, he⟩ := h B f hf fun X hx ↦ ⟨hg X hx, (hp X (hx.trans hb)).2⟩
    exact ⟨X, hx.trans hb, he⟩
  · obtain ⟨X, hx, he⟩ := g B f hf fun X hx ↦
      ⟨(hp X (hx.trans hb)).1.resolve_left (hg X hx), (hp X (hx.trans hb)).2⟩
    exact ⟨X, hx.trans hb, he⟩

namespace Word

private theorem good_short (h : Good r P) :
    Good (Below r) (fun X ↦ {a | Subsingleton a.carrier ∧ Uses (P X) a}) := by
  intro A f hf hp
  obtain ⟨X, hx, hg⟩ := h.powerset A _ (hf.map fun a ↦ range a.label) (by
    rintro X hx _ ⟨i, rfl⟩
    exact (hp X hx).2 i)
  have hs : Subsingleton (f X).carrier := (hp X hx).1
  have match_label (i : (f X).carrier) :
      ∃ j, r ((f X).label i) ((f (shift X)).label j) := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hg _ (mem_range_self i)
    exact ⟨j, hj⟩
  choose e he using match_label
  exact ⟨X, hx, e, fun _ _ hlt ↦ (hlt.ne (hs.elim _ _)).elim, he⟩

variable {T : Ellentuck → Set (Word Q)}

private theorem good_along (h : Good (Below r) T) (C : Word Q → Set (Word Q))
    {I : Type} [LinearOrder I] (e : ℕ ≃ I)
    (he : ∀ u : ℕ → ℕ, StrictMono u → StrictMono (e ∘ u ∘ e.symm)) :
    Good (Below r) (fun X ↦ {a | Along I a (C a) ∧ C a ⊆ T X}) := by
  intro A f hf hp
  have : Nonempty (Word Q) := ⟨f A⟩
  choose! F hF hd using fun (a : Word Q) (ha : Along I a (C a)) ↦ ha
  let seq (a : Word Q) : NatWord (Word Q) := ⟨univ, F a ∘ e⟩
  obtain ⟨X, hx, u, hu, -, hl⟩ := h.seq A _ (hf.map seq) (by
    intro X hx i _
    apply (hp X hx).2
    rw [hF _ (hp X hx).1]
    exact mem_range_self (e i))
  obtain ⟨d⟩ := hd _ (hp X hx).1
  obtain ⟨d'⟩ := hd _ (hp _ ((shift_le X).trans hx)).1
  refine ⟨X, hx, d.below d' (he u (strictMonoOn_univ.mp hu)) fun i ↦ ?_⟩
  simpa only [seq, comp_apply, e.apply_symm_apply] using hl (e.symm i) (mem_univ _)

private theorem good_rule (ht : ∀ ⦃x y z⦄, r x y → r y z → r x z)
    (h : Good r P) (g : Good (Below r) T) (C : Word Q → Set (Word Q)) :
    Good (Below r) (fun X ↦ {a | Rule r a (C a) ∧ Uses (P X) a ∧ C a ⊆ T X}) := by
  unfold Rule
  apply Good.split
  · exact (good_short h).subset fun _ _ ha ↦ ⟨ha.1.1, ha.2.1⟩
  apply Good.split
  · exact (good_along g C (Equiv.refl ℕ) fun _ h ↦ h).subset fun _ _ ha ↦
      ⟨ha.1, ha.2.2⟩
  apply Good.split
  · exact (good_along g C OrderDual.toDual fun _ h _ _ hij ↦ h hij).subset
      fun _ _ ha ↦ ⟨ha.1, ha.2.2⟩
  intro A f hf hp
  obtain ⟨X, hx, he⟩ := g.powerset A _ (hf.map C) fun X hx ↦ (hp X hx).2.2
  exact ⟨X, hx, Shuffle.below ht (hp X hx).1 (hp _ ((shift_le X).trans hx)).1 he⟩

end Word

open Word

/-- The relative better quasi order property for generated words. -/
theorem Good.generated (h : Good r P) (ht : ∀ ⦃x y z⦄, r x y → r y z → r x z) :
    Good (Word.Below r) (fun X ↦ {a | Generated r a ∧ Uses (P X) a}) := by
  apply good_iff.mpr
  intro a ha
  obtain ⟨b, hb, hg⟩ := a.minimal_good
    (Built.descent (s := Word.Below Eq) (r := Word.Below r) (Rule r)
      (fun _ _ _ h g ↦ Below.extend h g)
      (fun _ _ _ h g ↦ Below.extend h g))
  have hlegal (X) (hx : X ≤ b.root) : Generated r (b.lab X) ∧ Uses (P X) (b.lab X) := by
    have hh : Generated r (a.lab X) ∧ Uses (P X) (a.lab X) := ha X (hx.trans hb.1)
    rcases hb.2 X hx with he | hs
    · rwa [he]
    · exact ⟨hs.1, hh.2.of_below hs.2.2⟩
  choose! C hc hlow using fun (x : Word Q) (h : Generated r x) ↦ h.pieces
  obtain ⟨X, hx, he⟩ := Word.good_rule ht h hg C b.root _ b.arr (by
    intro X hx
    have h₀ := (hlegal X hx).1
    refine ⟨hc _ h₀, (hlegal X hx).2, fun y hy ↦ ?_⟩
    exact ⟨hx, (hlow _ h₀ y hy).1, (hlow _ h₀ y hy).2, (hc _ h₀).below hy⟩)
  exact b.bad X hx he

end TopologyByExample.BetterQuasiOrder
