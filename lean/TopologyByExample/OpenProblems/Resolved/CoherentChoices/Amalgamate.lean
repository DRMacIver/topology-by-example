/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Poset

/-!
# Amalgamation over a countable label

We project an extension of a condition bearing a label to its data below that label.
A response recorded there can be combined with the extension as long as its new stem
keeps the promises tame. This last condition can be arranged by avoiding a single
tame family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

open TopologyByExample.SetTheory

variable {E : W → Set W}

/-- The information needed in a label for amalgamation with `p`. -/
def Stores (M : Label) (p : Cond E) : Prop :=
  p.promises ∈ range M ∧ (∀ x ∈ p.stem, pointCode x ∈ range M) ∧
    ∀ N ∈ p.labels, Under N M ∧ ∀ B ∈ range N, residual B (outside N p.stem) ∈ range M

theorem Stores.extend {p : Cond E} {M : Label} (h : Stores M p) :
    ∃ q : Cond E, p ≤ q ∧ M ∈ q.labels := by
  classical
  have hc : Chain (insert M p.labels) := by
    intro N hn₀ L hl₀
    rcases Finset.mem_insert.mp hn₀ with rfl | hN <;>
      rcases Finset.mem_insert.mp hl₀ with rfl | hL
    · exact .inr (.inl rfl)
    · exact .inr (.inr (h.2.2 L hL).1)
    · exact .inl (h.2.2 N hN).1
    · exact p.chain N hN L hL
  have hv : Preserves E p.stem (insert M p.labels) := by
    intro N hN
    rcases Finset.mem_insert.mp hN with rfl | hN
    · have he : outside N p.stem = ∅ := by
        ext x
        simp only [mem_outside, Finset.notMem_empty, iff_false, not_and]
        exact fun hx hn ↦ hn (h.2.1 x hx)
      intro B _ hB
      simpa only [he, residual_empty] using hB
    · exact p.valid N hN
  refine ⟨⟨p.stem, p.promises, insert M p.labels, p.tame, hc, hv⟩,
    ⟨Finset.Subset.refl _, Finset.subset_insert _ _, ?_⟩, Finset.mem_insert_self _ _⟩
  change residual p.promises (p.stem \ p.stem) ⊆ p.promises
  simp

/-- The part of the stem seen by the label. -/
def inside (M : Label) (s : Finset W) : Finset W := s \ outside M s

@[simp] theorem mem_inside {M : Label} {s : Finset W} {x : W} :
    x ∈ inside M s ↔ x ∈ s ∧ pointCode x ∈ range M := by
  simp only [inside, Finset.mem_sdiff, mem_outside]
  tauto

open Classical in
/-- All labels below `M` in the chain. -/
def earlier (M : Label) (C : Finset Label) : Finset Label := C.filter (Under · M)

@[simp] theorem mem_earlier {M N : Label} {C : Finset Label} :
    N ∈ earlier M C ↔ N ∈ C ∧ Under N M := by
  classical
  exact Finset.mem_filter

/-- The possible new stem parts of members of a given set of conditions. -/
def differences (D : Set (Cond E)) (F : Finset W) (C : Finset Label) : Family :=
  {a | ∃ s ∈ D, F ⊆ s.stem ∧ C ⊆ s.labels ∧ s.stem \ F = a}

/-- For a dense set there must be many possible stem parts over any restriction.
Otherwise the restriction can forbid all of them at once. -/
theorem Cond.not_tame_differences (r : Cond E) {D : Set (Cond E)}
    (hD : IsCofinal D) (M : Label) :
    ¬ Tame E (differences D (inside M r.stem) (earlier M r.labels)) := by
  intro h
  let F := inside M r.stem
  let C := earlier M r.labels
  have hc : Chain C := fun N hN L hL ↦
    r.chain N (mem_earlier.mp hN).1 L (mem_earlier.mp hL).1
  have hv : Preserves E F C := by
    intro N hN B hB ht
    exact (r.valid N (mem_earlier.mp hN).1 B hB ht).residual_of_subset
      (outside_mono _ Finset.sdiff_subset)
  let p : Cond E := ⟨F, differences D F C, C, h, hc, hv⟩
  obtain ⟨s, hs, hps⟩ := hD p
  have ha : s.stem \ p.stem ∈ p.promises := ⟨s, hs, hps.1, hps.2.1, rfl⟩
  exact s.tame.empty_notMem (hps.2.2 ⟨_, ha, Finset.sdiff_self _⟩)

private theorem chain_union {r s : Cond E} {M : Label}
    (hM : M ∈ r.labels) (hs : Stores M s) (hC : earlier M r.labels ⊆ s.labels) :
    ∀ N ∈ r.labels, ∀ L ∈ s.labels, Under N L ∨ N = L ∨ Under L N := by
  intro N hN L hL
  rcases r.chain N hN M hM with h | rfl | h
  · exact s.chain N (hC (mem_earlier.mpr ⟨hN, h⟩)) L hL
  · exact .inr (.inr (hs.2.2 L hL).1)
  · exact .inr (.inr ((hs.2.2 L hL).1.trans h))

private theorem valid_lower {r s : Cond E} {M : Label}
    (hM : M ∈ r.labels) (hs : Stores M s) (hF : inside M r.stem ⊆ s.stem)
    {N : Label} (hN : N ∈ s.labels) (B : Family) (hB : B ∈ range N) (ht : Tame E B) :
    Tame E (residual B (outside N (r.stem ∪ s.stem))) := by
  obtain ⟨hu, hr⟩ := hs.2.2 N hN
  have he : outside N (r.stem ∪ s.stem) = outside N s.stem ∪ outside M r.stem := by
    ext x
    simp only [mem_outside, Finset.mem_union]
    have h₁ : x ∈ r.stem ∧ pointCode x ∈ range M → x ∈ s.stem :=
      fun h ↦ hF (mem_inside.mpr h)
    have h₂ : pointCode x ∈ range N → pointCode x ∈ range M := fun h ↦ hu.2 h
    tauto
  rw [he, ← residual_residual]
  exact r.valid M hM _ (hr B hB) (s.valid N hN B hB ht)

/-- A recorded response above the restriction is compatible if its extra points are
outside the family of bad deletions of the extension's promises. -/
theorem Stores.compatible {r s : Cond E} {M : Label} (hs : Stores M s)
    (hM : M ∈ r.labels) (hF : inside M r.stem ⊆ s.stem) (hC : earlier M r.labels ⊆ s.labels)
    (hgood : s.stem \ inside M r.stem ∉ bad E r.promises) : Compatible r s := by
  classical
  have hc : Chain (r.labels ∪ s.labels) := by
    intro N hN L hL
    rcases Finset.mem_union.mp hN with hN | hN <;> rcases Finset.mem_union.mp hL with hL | hL
    · exact r.chain N hN L hL
    · exact chain_union hM hs hC N hN L hL
    · rcases chain_union hM hs hC L hL N hN with h | h | h
      · exact .inr (.inr h)
      · exact .inr (.inl h.symm)
      · exact .inl h
    · exact s.chain N hN L hL
  have hv : Preserves E (r.stem ∪ s.stem) (r.labels ∪ s.labels) := by
    intro N hN B hB ht
    rcases Finset.mem_union.mp hN with hN | hN
    · by_cases h : Under N M
      · exact valid_lower hM hs hF (hC (mem_earlier.mpr ⟨hN, h⟩)) B hB ht
      have hu : range M ⊆ range N := by
        rcases (r.chain N hN M hM).resolve_left h with rfl | h'
        · exact subset_rfl
        · exact h'.2
      have he : outside N (r.stem ∪ s.stem) = outside N r.stem := by
        ext x
        simp only [mem_outside, Finset.mem_union]
        have hh : x ∈ s.stem → pointCode x ∈ range N := fun hx ↦ hu (hs.2.1 x hx)
        tauto
      rw [he]
      exact r.valid N hN B hB ht
    · exact valid_lower hM hs hF hN B hB ht
  let t := r.stem ∪ s.stem
  have hr : Tame E (residual r.promises (t \ r.stem)) := by
    have h : Tame E (residual r.promises (s.stem \ inside M r.stem)) :=
      Classical.byContradiction hgood
    apply h.residual_of_subset
    intro x hx
    simp only [t, Finset.mem_sdiff, Finset.mem_union, mem_inside] at hx ⊢
    tauto
  have hs' : Tame E (residual s.promises (t \ s.stem)) := by
    apply (r.valid M hM _ hs.1 s.tame).residual_of_subset
    intro x hx
    simp only [t, Finset.mem_sdiff, Finset.mem_union, mem_outside] at hx ⊢
    have hh : x ∈ r.stem ∧ pointCode x ∈ range M → x ∈ s.stem :=
      fun h ↦ hF (mem_inside.mpr h)
    tauto
  exact ⟨⟨t, _, _, hr.union hs', hc, hv⟩,
    ⟨Finset.subset_union_left, Finset.subset_union_left, subset_union_left⟩,
    ⟨Finset.subset_union_right, Finset.subset_union_right, subset_union_right⟩⟩

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
