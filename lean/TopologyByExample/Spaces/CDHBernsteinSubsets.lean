/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen

/-!
# Two operations preserving the Bernstein condition

Take inverse images under continuous injections from Polish spaces, or
delete fewer than continuum many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal BernsteinRecursion

variable {V : Type} [TopologicalSpace V] [PolishSpace V] {X : Set V}

/-- Restriction along a continuous injection preserves both hitting conditions,
since an uncountable closed set contains a compact copy of Cantor space. -/
theorem Bernstein.preimage (h : Bernstein X) {Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    {e : Z → V} (he : Continuous e) (hi : Injective e) :
    Bernstein (e ⁻¹' X) := by
  intro F hc hu
  obtain ⟨f, hr, hf, hj⟩ := hc.exists_nat_bool_injection_of_not_countable hu
  have hm : ¬(range (e ∘ f)).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_range_eq _ (hi.comp hj), card_bits]
    exact aleph0_lt_continuum.not_ge
  obtain ⟨⟨_, ⟨a, rfl⟩, ha⟩, ⟨_, ⟨b, rfl⟩, hb⟩⟩ :=
    h _ (isCompact_range (he.comp hf)).isClosed hm
  exact ⟨⟨f a, hr (mem_range_self a), ha⟩, ⟨f b, hr (mem_range_self b), hb⟩⟩

/-- Fewer than continuum many deletions leave a Bernstein space. -/
theorem Bernstein.delete (h : Bernstein X) {D : Set V} (hd : #D < 𝔠) :
    Bernstein (X \ D) := by
  intro F hc hu
  obtain ⟨x, ⟨hx, hm⟩, he⟩ := exists_outside (h.trace hc hu) hd
  obtain ⟨y, hy, hn⟩ := (h _ hc hu).2
  exact ⟨⟨x, hx, hm, he⟩, ⟨y, hy, fun h ↦ hn h.1⟩⟩

/-- The image of the complementary subspace after a deletion. -/
theorem Bernstein.remaining (h : Bernstein X) {D : Set X} (hd : #D < 𝔠) :
    Bernstein (Subtype.val '' Dᶜ : Set V) := by
  have he : Subtype.val '' Dᶜ = X \ (Subtype.val '' D : Set V) := by
    simp
  rw [he]
  exact h.delete (mk_image_le.trans_lt hd)

end TopologyByExample.CDHBernstein
