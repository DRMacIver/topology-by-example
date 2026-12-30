/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Translations
import all TopologyByExample.Spaces.LeafBundle002

/-!
# A Rudin atlas preserving vertical distances

At a centre selected for an upper requirement only upper strips are
needed. For every lower requirement glue in translated copies of
the earlier charts. Around every lower point these copies agree up
to translation with the chart centred at its own abscissa.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel RudinManifold.Req

private theorem upper_step (r : Req) (h : r.kind = false) :
    ∃ c : Chart r.tag, Hits c.p r ∧ ∀ x ∈ supp c.p, x = r.tag := by
  obtain ⟨w⟩ := witness_exists r
  have hu (n) : (w.d n).2.val < bound (n + 1) := by
    simpa only [place, h, Bool.false_eq_true, ↓reduceIte] using w.height n
  choose p hp he hh using fun n ↦ upper_panel _ n (hu n)
  let z (n : ℕ) := (w.d n).1
  let s : Strips r.tag := ⟨p, z, z, hp, fun _ ↦ le_rfl, fun n ↦ w.inc (Nat.lt_succ_self n),
    w.lt, w.lim, fun _ ↦ (he _ _).1, fun _ ↦ (he _ _).1, fun n x _ ↦ hh n x⟩
  refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, fun x hx ↦ ?_⟩
  · have hz : s.assemble (w.d n).1 = p n (w.d n).1 :=
      s.assemble_strip (n := n) ⟨le_rfl, le_rfl⟩
    simp only [hz, h]
    exact he _ _
  by_contra hn
  obtain ⟨n, hn, -⟩ := s.lower hx hn
  exact Bool.false_ne_true ((he n x).1.symm.trans hn)

/-- One stage of the recursion, with the stronger overlap condition. -/
theorem step (a : I) (old : ∀ b, Prior b a → Chart b) :
    ∃ c : Chart a, (∀ r : Req, r.tag = a → Hits c.p r) ∧
      ∀ x ∈ supp c.p, x ≠ a → ∃ b, ∃ h : Prior b a, Agrees c.p (old b h).p x := by
  by_cases h : ∃ r, tag r = a
  · obtain ⟨r, rfl⟩ := h
    cases hk : r.kind with
    | false =>
      obtain ⟨c, hc, he⟩ := upper_step r hk
      exact ⟨c, fun s hs ↦ (tag_inj hs).symm ▸ hc, fun x hx hn ↦ (hn (he x hx)).elim⟩
    | true =>
      obtain ⟨w⟩ := witness_exists r
      let c (n) := old _ (w.prior n)
      obtain ⟨s, hs⟩ := translated_strips w c
      have hit : Hits s.assemble r := by
        refine ⟨w, fun n ↦ ?_⟩
        rw [s.assemble_strip (hs n).1, (hs n).2]
        simp only [reparam, (c n).anchor, CompTriple.comp_eq, hk, shift_mid, and_self]
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, fun t ht ↦ (tag_inj ht).symm ▸ hit, ?_⟩
      intro x hx hn
      obtain ⟨n, -, he⟩ := s.lower hx hn
      rw [(hs n).2] at he
      refine ⟨_, w.prior n, _, fun y z ↦ ?_, he⟩
      rw [height_shift, height_shift, add_sub_add_right_eq_sub]
  · refine ⟨⟨basic a, basic_good a, basic_at a⟩, fun r hr ↦ (h ⟨r, hr⟩).elim, ?_⟩
    intro x hx hn
    change x ∈ supp (basic a) at hx
    simp only [supp, basic, mem_ofPred_eq, hn, ↓reduceDIte, Bool.false_eq_true] at hx

/-- The recursively chosen charts of the translation version of Rudin's manifold. -/
def panel : ∀ a, Chart a :=
  prior_wf.fix fun a old ↦ (step a old).choose

private theorem spec (a : I) :
    (∀ r : Req, r.tag = a → Hits (panel a).p r) ∧
    ∀ x ∈ supp (panel a).p, x ≠ a →
      ∃ b, ∃ _ : Prior b a, Agrees (panel a).p (panel b).p x := by
  have he : panel a = (step a fun b _ ↦ panel b).choose := by
    rw [panel, WellFounded.fix_eq]
  rw [he]
  exact (step a fun b _ ↦ panel b).choose_spec

/-- Every required sequence of hits occurs in the new atlas. -/
theorem realizes (r : Req) : Hits (panel r.tag).p r := (spec _).1 _ rfl

/-- Inherited changes between any two levels are translations. -/
theorem agrees (a x : I) (h : x ∈ supp (panel a).p) :
    Agrees (panel a).p (panel x).p x := by
  induction a using prior_wf.induction with
  | h a ih =>
    by_cases he : x = a
    · subst x
      exact ⟨OrderIso.refl _, fun _ _ ↦ rfl, EventuallyEq.rfl⟩
    obtain ⟨b, hb, e⟩ := (spec a).2 x h he
    apply e.trans
    apply ih b hb
    obtain ⟨f, _, hf⟩ := e
    change ((panel a).p x).1 = true at h
    rw [hf.eq_of_nhds] at h
    exact h

end TopologyByExample.RudinDiagonal
