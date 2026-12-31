/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Combinatorics.Hindman
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Variable words in one colour

Concatenate two variable words. The resulting line, and each of the
parallel lines obtained by fixing just one of the variables, can all
be made the same colour. We use a minimal idempotent on constant words
and an idempotent on variable words below it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

private theorem minimal {M : Type} [Semigroup M] [TopologicalSpace M] [CompactSpace M] [T2Space M]
    (hc : ∀ r : M, Continuous (· * r)) {C : Set M} (hC : IsClosed C) (hn : C.Nonempty)
    (hm : ∀ a ∈ C, ∀ b ∈ C, a * b ∈ C) :
    ∃ e ∈ C, e * e = e ∧ ∀ f ∈ C, e * f = f → f * e = f → f * f = f → f = e := by
  let S := {N : Set M | IsClosed N ∧ N.Nonempty ∧ N ⊆ C ∧ ∀ a ∈ C, ∀ b ∈ N, a * b ∈ N}
  have hCS : C ∈ S := ⟨hC, hn, Subset.rfl, hm⟩
  have hex : ∃ N, Minimal (· ∈ S) N := by
    apply zorn_superset
    intro c hs hc'
    rcases c.eq_empty_or_nonempty with rfl | hn'
    · exact ⟨C, hCS, by simp⟩
    obtain ⟨s, hs'⟩ := id hn'
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun t ht ↦ (hs ht).1, ?_,
      (sInter_subset_of_mem hs').trans (hs hs').2.2.1, ?_⟩, fun _ ht ↦ sInter_subset_of_mem ht⟩
    · rw [sInter_eq_iInter]
      exact @IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ _ _
        (show Nonempty c from ⟨⟨s, hs'⟩⟩) ((↑) : c → Set M)
        (DirectedOn.directed_val (IsChain.directedOn (show IsChain (· ≤ ·) c from hc').symm))
        (fun i ↦ (hs i.prop).2.1) (fun i ↦ (hs i.prop).1.isCompact) (fun i ↦ (hs i.prop).1)
    · exact fun a ha b hb ↦ mem_sInter.mpr fun _ ht ↦
        (hs ht).2.2.2 _ ha _ (mem_sInter.mp hb _ ht)
  obtain ⟨N, hN⟩ := hex
  obtain ⟨hcl, hne, hsub, hl⟩ := hN.prop
  obtain ⟨e, he, hie⟩ := exists_idempotent_in_compact_subsemigroup hc N hne hcl.isCompact
    (fun _ ha ↦ hl _ (hsub ha))
  refine ⟨e, hsub he, hie, fun f hf hef hfe hff ↦ ?_⟩
  have hfN : f ∈ N := hfe ▸ hl _ hf _ he
  have hEq : (· * f) '' N = N := by
    apply hN.eq_of_subset
    · refine ⟨(hc f).isClosedMap _ hcl, hne.image _, ?_, ?_⟩
      · rintro _ ⟨x, hx, rfl⟩
        exact hm _ (hsub hx) _ hf
      · rintro a ha _ ⟨x, hx, rfl⟩
        exact ⟨a * x, hl _ ha _ hx, mul_assoc ..⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact hl _ (hsub hx) _ hfN
  obtain ⟨x, _, hx⟩ := (show e ∈ (· * f) '' N by rw [hEq]; exact he)
  exact hef.symm.trans (by rw [← hx, mul_assoc, hff])

/-- Words over an alphabet with a distinguished variable symbol. -/
abbrev Letters (α : Type) := List (Option α)

/-- Substitute one letter for every occurrence of the variable. -/
def plug {α : Type} (x : α) (w : Letters α) : Letters α :=
  w.map fun t ↦ some (t.getD x)

section

variable {α : Type}

/-- The product of words is concatenation. -/
local instance : Semigroup (Letters α) where
  mul := (· ++ ·)
  mul_assoc := List.append_assoc

attribute [local instance] Ultrafilter.semigroup

private theorem lower :
    ∃ p : Ultrafilter (Letters α), (∀ᶠ w : Letters α in p, none ∈ w) ∧ p * p = p ∧
      ∀ x : α, p * p.map (plug x) = p ∧ p.map (plug x) * p = p := by
  let C := {u : Ultrafilter (Letters α) | ∀ᶠ w : Letters α in u, none ∉ w}
  let V := {u : Ultrafilter (Letters α) | ∀ᶠ w : Letters α in u, none ∈ w}
  obtain ⟨e, he, hee, hm⟩ := minimal (M := Ultrafilter (Letters α))
    Ultrafilter.continuous_mul_left (C := C) (ultrafilter_isClosed_basic _)
    ⟨pure [], by change none ∉ ([] : Letters α); simp⟩ (by
      intro a ha b hb
      change ∀ᶠ w : Letters α in a, ∀ᶠ z : Letters α in b, none ∉ w ++ z
      filter_upwards [ha] with w hw
      filter_upwards [hb] with z hz
      simpa only [List.mem_append, not_or] using And.intro hw hz)
  have mul : ∀ (a b : Ultrafilter (Letters α)), a ∈ V ∨ b ∈ V → a * b ∈ V := by
    intro a b h
    change ∀ᶠ w : Letters α in a, ∀ᶠ z : Letters α in b, none ∈ w ++ z
    rcases h with h | h
    · exact Eventually.mono h fun _ hw ↦ Eventually.of_forall fun _ ↦ List.mem_append_left _ hw
    · exact Eventually.of_forall fun _ ↦ Eventually.mono h fun _ hz ↦ List.mem_append_right _ hz
  obtain ⟨q, ⟨hq, hqe⟩, hqq⟩ := exists_idempotent_in_compact_subsemigroup
    Ultrafilter.continuous_mul_left (V ∩ {q | q * e = q})
    ⟨pure [none] * e, mul _ _ (.inl (by change none ∈ [none]; simp)),
      by change _ * _ * e = _; rw [mul_assoc, hee]⟩
    ((show IsClosed V from ultrafilter_isClosed_basic _).inter
      (isClosed_eq (Ultrafilter.continuous_mul_left _) continuous_id)).isCompact
    (fun a ha b hb ↦ ⟨mul _ _ (.inl ha.1), (mul_assoc a b e).trans (congrArg (a * ·) hb.2)⟩)
  let p := e * q
  have hp := mul e q (.inr hq)
  change q * e = q at hqe
  have hpe : p * e = p := by simp only [p, mul_assoc, hqe]
  have hep : e * p = p := by simp only [p, ← mul_assoc, hee]
  have hpp : p * p = p := by
    rw [show p * p = p * (e * q) from rfl, ← mul_assoc, hpe]
    simp only [p, mul_assoc, hqq]
  refine ⟨p, hp, hpp, fun x ↦ ?_⟩
  have hom (a b : Ultrafilter (Letters α)) :
      (a * b).map (plug x) = a.map (plug x) * b.map (plug x) := by
    apply Ultrafilter.coe_inj.mp
    refine Filter.ext' fun P ↦ ?_
    change (∀ᶠ w : Letters α in a, ∀ᶠ z : Letters α in b, P (plug x (w ++ z))) ↔
      ∀ᶠ w : Letters α in a, ∀ᶠ z : Letters α in b, P (plug x w ++ plug x z)
    simp only [plug, List.map_append]
  have hek : e.map (plug x) = e := by
    apply Ultrafilter.coe_inj.mp
    change Filter.map _ _ = _
    refine (Filter.map_congr ?_).trans Filter.map_id
    filter_upwards [he] with w hw
    change List.map _ w = w
    refine (List.map_congr_left (g := id) ?_).trans (List.map_id _)
    rintro (_ | a) ha
    · exact (hw ha).elim
    · rfl
  have hpk : p.map (plug x) = e := by
    apply hm
    · change ∀ᶠ w : Letters α in p, none ∉ plug x w
      exact Eventually.of_forall fun w ↦ by simp [plug]
    · rw [← hek, ← hom, hep]
    · rw [← hek, ← hom, hpe]
    · rw [← hom, hpp]
  exact hpk.symm ▸ And.intro hpe hep

variable {α κ : Type} [Finite α] [Finite κ]

/-- The pointwise limit of finite colourings along an ultrafilter. -/
theorem eventual_colour {X : Type} (u : Ultrafilter X) (c : X → κ) :
    ∃ v, ∀ᶠ x : X in u, c x = v :=
  Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)

private theorem square (c : Letters α → κ) :
    ∃ w z : Letters α, none ∈ w ∧ none ∈ z ∧
      ∀ x, c (w ++ z) = c (w ++ plug x z) ∧ c (w ++ z) = c (plug x w ++ z) := by
  obtain ⟨p, hp, hpp, hs⟩ := lower (α := α)
  obtain ⟨v, hv⟩ := eventual_colour p c
  have h (a b : Ultrafilter (Letters α)) (he : a * b = p) :
      ∀ᶠ w : Letters α in a, ∀ᶠ z : Letters α in b, c (w ++ z) = v := by
    change ∀ᶠ w : Letters α in (a * b : Ultrafilter (Letters α)), c w = v
    rwa [he]
  have h₁ : ∀ᶠ w : Letters α in p, ∀ x : α, ∀ᶠ z : Letters α in p, c (w ++ plug x z) = v :=
    eventually_all.mpr fun x ↦ h _ _ (hs x).1
  have h₂ : ∀ᶠ w : Letters α in p, ∀ x : α, ∀ᶠ z : Letters α in p, c (plug x w ++ z) = v :=
    eventually_all.mpr fun x ↦ h _ _ (hs x).2
  obtain ⟨w, hw, hwv, hw₁, hw₂⟩ := (hp.and ((h p p hpp).and (h₁.and h₂))).exists
  obtain ⟨z, hz, hvz, h₁z, h₂z⟩ := (hp.and
    (hwv.and ((eventually_all.mpr hw₁).and (eventually_all.mpr hw₂)))).exists
  exact ⟨w, z, hw, hz, fun x ↦ ⟨hvz.trans (h₁z x).symm, hvz.trans (h₂z x).symm⟩⟩

end

/-- The length bound depends only on the alphabet and palette. -/
theorem finite_square (α κ : Type) [Finite α] [Finite κ] :
    ∃ n, ∀ c : Letters α → κ, ∃ w z : Letters α, none ∈ w ∧ none ∈ z ∧
      w.length + z.length ≤ n ∧
      ∀ x, c (w ++ z) = c (w ++ plug x z) ∧ c (w ++ z) = c (plug x w ++ z) := by
  by_contra! h
  choose c hc using h
  obtain ⟨u, hu⟩ := (atTop : Filter ℕ).exists_ultrafilter_le
  choose b hb using fun w ↦ eventual_colour u (fun i ↦ c i w)
  obtain ⟨w, z, hw, hz, hs⟩ := square b
  obtain ⟨i, hi, hv, h₁, h₂⟩ := ((eventually_ge_atTop (w.length + z.length) |>.filter_mono hu).and
    ((hb (w ++ z)).and ((eventually_all.mpr fun x ↦ hb (w ++ plug x z)).and
      (eventually_all.mpr fun x ↦ hb (plug x w ++ z))))).exists
  exact hc i w z hw hz hi |>.elim fun x hx ↦ hx
    (hv.trans ((hs x).1.trans (h₁ x).symm)) (hv.trans ((hs x).2.trans (h₂ x).symm))

end TopologyByExample.OpenProblems.Resolved.Waerden
