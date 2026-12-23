/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Proper

/-!
# The generic real of the forcing with big families

The union of the stems of the conditions in the generic filter is an infinite set of natural
numbers. No set in the ground model splits it, since the big family and the nodes of a condition
can be restricted to a set or to its complement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {o s t : Finset ℕ}

/-- The union of the stems of the conditions in a filter. -/
def realSet (G : Set ZFSet.{u}) : Set ℕ := {a | ∃ p o, cd p ∈ G ∧ Cond p o ∧ a ∈ o}

variable {G : Set ZFSet.{u}} (hG : IsGeneric (fmPoset V) G)

include hG

/-- A condition in the filter whose nodes stay inside a set or its complement beyond the stem. -/
theorem exists_side_mem {A : Set ℕ} (hA : Real V A) : ∃ p o, cd p ∈ G ∧ Cond p o ∧
    ((∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∈ A) ∨ ∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∉ A) := by
  let Q (p : Pre) : Prop := ∃ o, Cond p o ∧
    ((∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∈ A) ∨ ∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∉ A)
  have hQ : DefP V Q := by unfold DefP Q; pdef
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := fun x ↦ Q (dp x))
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨U, hU⟩ := exists_ultrafilter (Z := fun _ ↦ p.Z) (fun _ ↦ hpo.big)
        (fun _ ↦ .refl _) fun _ ↦ hpo.nonempty
      have key {B : Set ℕ} (hB : Real V B) (hBU : B ∈ U) : ∃ q, RealP V q ∧ Cond q o ∧
          Below' q p ∧ ∀ s ∈ q.S, ∀ a ∈ s, a ∉ o → a ∈ B := by
        let q : Pre := ⟨{z ∈ p.Z | ∀ a ∈ z, a ∈ B}, {s ∈ p.S | ∀ a ∈ s, a ∉ o → a ∈ B}⟩
        refine ⟨q, ?_, ⟨hU B hBU 0, ⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩,
          fun s hs ↦ hpo.ext s hs.1, fun s hs z hz hsz ↦ ?_⟩,
          ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩, fun s hs ↦ hs.2⟩
        · refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
          have := hp.S
          have := hp.Z
          pdef
        · obtain ⟨x, hx, h0, hS⟩ := hpo.step s hs.1 z hz.1 hsz
          refine ⟨x, hx, h0, hS, fun a ha hao ↦ ?_⟩
          exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
      by_cases hAU : A ∈ U
      · obtain ⟨q, hq, hqo, hqp, h⟩ := key hA hAU
        exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, by rw [dp_cd]; exact ⟨o, hqo, .inl h⟩⟩
      · obtain ⟨q, hq, hqo, hqp, h⟩ := key (B := Aᶜ) (STerm.real (.compl (.const hA)))
          (Ultrafilter.compl_mem_iff_notMem.mpr hAU)
        exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, by rw [dp_cd]; exact ⟨o, hqo, .inr h⟩⟩
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, h⟩ := h
  exact ⟨p, o, hx, hpo, h⟩

/-- Every element of the generic real belongs to the stem of a condition or to one of its
nodes, for each condition in the filter. -/
theorem realSet_sub (hp : cd p ∈ G) {a : ℕ} (ha : a ∈ realSet G) : ∃ s ∈ p.S, a ∈ s := by
  obtain ⟨q, o, hq, hqo, hao⟩ := ha
  obtain ⟨x, hx, h1, h2⟩ := hG.directed hp hq
  obtain ⟨r, u, -, hr, -, hru, -, rfl, hrp⟩ := le_cd_iff.mp h1
  obtain ⟨r', u', -, hr', -, hru', -, he, hrq⟩ := le_cd_iff.mp h2
  obtain rfl := cd_injective he
  exact ⟨u, hrp.sub hru.stem, (hqo.ext u (hrq.sub hru.stem)).1 hao⟩

/-- A set in the ground model almost contains the generic real or almost misses it. -/
theorem realSet_unsplit {A : Set ℕ} (hA : Real V A) :
    ∃ m, (∀ a ∈ realSet G, m ≤ a → a ∈ A) ∨ ∀ a ∈ realSet G, m ≤ a → a ∉ A := by
  obtain ⟨p, o, hp, hpo, h⟩ := exists_side_mem hG hA
  obtain ⟨m, hm⟩ := exists_bound o
  refine ⟨m, h.imp (fun h a ha hma ↦ ?_) fun h a ha hma ↦ ?_⟩ <;>
  · obtain ⟨s, hs, has⟩ := realSet_sub hG hp ha
    exact h s hs a has fun hao ↦ absurd (hm a hao) (not_lt.mpr hma)

/-- The generic real is infinite. -/
theorem realSet_infinite (m : ℕ) : ∃ a ∈ realSet G, m ≤ a := by
  let Q (p : Pre) : Prop := ∃ o, Cond p o ∧ ∃ a ∈ o, m ≤ a
  have hQ : DefP V Q := by unfold DefP Q; pdef
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := fun x ↦ Q (dp x))
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨t, ht, a, hat, hma, -⟩ := hpo.exists_longer m
      exact ⟨_, cd_mem_P (hp.above t) (hpo.above ht), cd_le (hp.above t) hp (hpo.above ht) hpo
        (above_le t p), by rw [dp_cd]; exact ⟨t, hpo.above ht, a, hat, hma⟩⟩
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, a, hao, hma⟩ := h
  exact ⟨a, ⟨p, o, hx, hpo, hao⟩, hma⟩

omit hG [TransitiveModel V] V

/-- The generic real belongs to the generic extension. -/
theorem realSet_mem {M : CTM.{u}} (hG : IsGeneric (fmPoset M.carrier) G) :
    st (realSet G) ∈ (M.extend _ hG).carrier := by
  have hGs : genericSet (fmPoset M.carrier) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension (fmPoset M.carrier) hG.toIsFilter
  refine STerm.real (N := (M.extend _ hG).carrier) ?_
  have h1 : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ o, Cond (dp (ρ 0)) o ∧
      de ℕ (ρ 1) ∈ o) := by pdef
  have h : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ x ∈ genericSet (fmPoset M.carrier) G,
      ∃ o, Cond (dp x) o ∧ de ℕ (ρ 0) ∈ o) := .bex' (.const hGs) h1
  refine h.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨x, hx, o, ho, ha⟩
    have hx := (mem_genericSet hG.subset).mp hx
    obtain ⟨p, -, -, -, rfl⟩ := mem_P_iff.mp (hG.subset hx)
    rw [dp_cd] at ho
    exact ⟨p, o, hx, ho, ha⟩
  · rintro ⟨p, o, hp, ho, ha⟩
    exact ⟨_, (mem_genericSet hG.subset).mpr hp, o, by rwa [dp_cd], ha⟩

end TopologyByExample.Forcing.FilterMiller
