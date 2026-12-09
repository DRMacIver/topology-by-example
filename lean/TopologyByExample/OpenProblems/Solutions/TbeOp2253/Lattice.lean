/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Bounds.OrderIso
public import Mathlib.Order.Directed
public import Mathlib.Order.Interval.Set.OrderIso
public import Mathlib.Data.Set.Finite.Basic

/-!
# Join-prime and compact elements of a partial order

These order-theoretic notions are used to transport information through an order isomorphism of
lattices of Scott-closed sets. In a partial order `L`:

* `IsJP a`: `a` is not a least element and lies below one of `b`, `c` whenever it lies below a
  least upper bound of `b` and `c` (for Scott-closed sets: nonempty irreducible sets);
* `IsSClosedFam 𝓕`: `𝓕` consists of join-prime elements, is downward closed among join-prime
  elements and contains every least upper bound of a nonempty directed subfamily (for
  Scott-closed sets: a Scott-closed set of the order sobrification);
* `IsCompactEl t`: `t` belongs to every such family whose least upper bound lies above `t`.

All three notions, and finiteness of principal lower sets, are invariant under order isomorphisms.
The notion of compactness is a variant, without the irreducibility of the family, of the
relation `≺` of Ho, Goubault-Larrecq, Jung and Xi, as quoted by Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Section 4.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

variable {L M : Type*} [PartialOrder L] [PartialOrder M]

/-- A join-prime element: not least, and below `b` or `c` whenever below a least upper bound
of `b` and `c`. -/
def IsJP (a : L) : Prop :=
  (∃ b, ¬ a ≤ b) ∧ ∀ b c s, IsLUB ({b, c} : Set L) s → a ≤ s → a ≤ b ∨ a ≤ c

/-- A family of join-prime elements, downward closed among join-prime elements and closed under
least upper bounds of nonempty directed subfamilies. -/
structure IsSClosedFam (𝓕 : Set L) : Prop where
  jp : ∀ a ∈ 𝓕, IsJP a
  lower : ∀ a ∈ 𝓕, ∀ b, IsJP b → b ≤ a → b ∈ 𝓕
  dir : ∀ 𝒟 ⊆ 𝓕, 𝒟.Nonempty → DirectedOn (· ≤ ·) 𝒟 → ∀ s, IsLUB 𝒟 s → s ∈ 𝓕

/-- A compact element: it belongs to every `IsSClosedFam` family whose least upper bound lies
above it. -/
def IsCompactEl (t : L) : Prop :=
  ∀ 𝓕 : Set L, IsSClosedFam 𝓕 → ∀ s, IsLUB 𝓕 s → t ≤ s → t ∈ 𝓕

/-- Join-primeness is preserved by order isomorphisms. -/
theorem IsJP.map (f : L ≃o M) {a : L} (h : IsJP a) : IsJP (f a) := by
  obtain ⟨⟨b, hb⟩, h2⟩ := h
  refine ⟨⟨f b, fun hle ↦ hb (f.le_iff_le.1 hle)⟩, fun b' c' s' hs hle ↦ ?_⟩
  have hs' : IsLUB ({f.symm b', f.symm c'} : Set L) (f.symm s') := by
    rw [← image_pair, f.symm.isLUB_image, OrderIso.symm_symm, f.apply_symm_apply]; exact hs
  have hle' : a ≤ f.symm s' := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hle
  rcases h2 _ _ _ hs' hle' with h | h
  · left; rw [← f.apply_symm_apply b']; exact f.le_iff_le.2 h
  · right; rw [← f.apply_symm_apply c']; exact f.le_iff_le.2 h

/-- Join-primeness is reflected by order isomorphisms. -/
theorem isJP_map_iff (f : L ≃o M) {a : L} : IsJP (f a) ↔ IsJP a :=
  ⟨fun h ↦ by simpa using h.map f.symm, fun h ↦ h.map f⟩

/-- The preimage of an `IsSClosedFam` family under an order isomorphism is one. -/
theorem IsSClosedFam.comap (f : L ≃o M) {𝓕 : Set M} (h : IsSClosedFam 𝓕) :
    IsSClosedFam (f ⁻¹' 𝓕) where
  jp a ha := (isJP_map_iff f).1 (h.jp _ ha)
  lower a ha b hb hba := h.lower _ ha _ (hb.map f) (f.le_iff_le.2 hba)
  dir 𝒟 h𝒟 hne hdir s hs := by
    refine h.dir (f '' 𝒟) (image_subset_iff.2 h𝒟) (hne.image f) ?_ (f s)
      ((f.isLUB_image').2 hs)
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨f z, mem_image_of_mem f hz, f.le_iff_le.2 hxz, f.le_iff_le.2 hyz⟩

/-- Compactness is preserved by order isomorphisms. -/
theorem IsCompactEl.map (f : L ≃o M) {t : L} (h : IsCompactEl t) : IsCompactEl (f t) := by
  intro 𝓕 h𝓕 s hs hts
  have hs' : IsLUB (f ⁻¹' 𝓕) (f.symm s) := by
    rw [f.isLUB_preimage, f.apply_symm_apply]; exact hs
  have hle : t ≤ f.symm s := by rw [← f.le_iff_le, f.apply_symm_apply]; exact hts
  exact h _ (h𝓕.comap f) _ hs' hle

/-- Finiteness of the principal lower set is preserved by order isomorphisms. -/
theorem finite_Iic_map (f : L ≃o M) {a : L} (h : (Iic a).Finite) : (Iic (f a)).Finite := by
  rw [← f.image_Iic]; exact h.image f

/-- A least upper bound of a nonempty directed family of join-prime elements is join-prime. -/
theorem isJP_of_directed {𝒟 : Set L} (hne : 𝒟.Nonempty) (hdir : DirectedOn (· ≤ ·) 𝒟)
    (hjp : ∀ d ∈ 𝒟, IsJP d) {s : L} (hs : IsLUB 𝒟 s) : IsJP s := by
  obtain ⟨d₀, hd₀⟩ := hne
  refine ⟨?_, fun b c t hbc hst ↦ ?_⟩
  · obtain ⟨b, hb⟩ := (hjp d₀ hd₀).1
    exact ⟨b, fun h ↦ hb ((hs.1 hd₀).trans h)⟩
  have hd : ∀ d ∈ 𝒟, d ≤ b ∨ d ≤ c := fun d hd ↦
    (hjp d hd).2 b c t hbc ((hs.1 hd).trans hst)
  by_cases hb : ∀ d ∈ 𝒟, d ≤ b
  · exact Or.inl (hs.2 hb)
  · right
    refine hs.2 fun d hd' ↦ ?_
    push Not at hb
    obtain ⟨d₁, hd₁, hd₁b⟩ := hb
    obtain ⟨d₂, hd₂, h₁, h₂⟩ := hdir d₁ hd₁ d hd'
    rcases hd d₂ hd₂ with h | h
    · exact absurd (h₁.trans h) hd₁b
    · exact h₂.trans h

end TopologyByExample.OpenProblems.Solutions.TbeOp2253
