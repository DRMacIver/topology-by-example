/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Decide
public import TopologyByExample.Forcing.FiniteNorm.Iterand

/-!
# The generic real of the forcing with good families

The union of the stems of the conditions in the generic filter is an infinite set of natural
numbers. No set in the ground model splits it, since the good set and the nodes of a condition
can be restricted to a set or to its complement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem

/-- The members of a good set which are contained in a given set or disjoint from it, for one of
the two alternatives, form a good set. -/
theorem Good.side {Z : Set (Finset ℕ)} (h : Good Z) (A : Set ℕ) :
    Good {z ∈ Z | ∀ a ∈ z, a ∈ A} ∨ Good {z ∈ Z | ∀ a ∈ z, a ∈ Aᶜ} := by
  classical
  refine Good.or fun m b₀ ↦ ?_
  obtain ⟨b, hb, N, hN, hN', hn⟩ := h (m + 1) (b₀ + 1)
  have h1 : 1 < base m b := (Nat.succ_le_of_lt (Nat.lt_of_lt_of_le (Nat.succ_pos b₀) hb)).trans_lt
    (lt_base m b)
  obtain ⟨N', hs, hn', ⟨a, ha⟩, -⟩ := hn (fun x ↦ if x ∈ A then 1 else 0) (fun _ ↦ 0)
    (fun _ _ ↦ 0) (fun x ↦ by split <;> omega) (fun _ ↦ by omega)
    fun j _ ↦ (CreatureQSet.Num.k_pos j).trans_le (CreatureQSet.le_tower m _)
  refine ⟨b, by omega, N', fun z hz ↦ ?_, fun z hz ↦ hN' z (hs hz), hn'⟩
  by_cases h0 : a = 1
  · refine .inl ⟨hN z (hs hz), fun x hx ↦ by_contra fun hA ↦ ?_⟩
    have := ha z hz x hx
    rw [ite_eq_right hA] at this
    omega
  · refine .inr ⟨hN z (hs hz), fun x hx hA ↦ h0 ?_⟩
    have := ha z hz x hx
    rw [ite_eq_left hA] at this
    omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {o s t : Finset ℕ}

/-- The union of the stems of the conditions in a filter. -/
def realSet (G : Set ZFSet.{u}) : Set ℕ := {a | ∃ p o, cd p ∈ G ∧ FCond p o ∧ a ∈ o}

section Generic

variable {G : Set ZFSet.{u}} (hG : IsGeneric (fkPoset V) G)

include hG

/-- A condition in the filter whose nodes stay inside a set or its complement beyond the stem. -/
theorem exists_side_mem {A : Set ℕ} (hA : FilterMiller.Real V A) : ∃ p o, cd p ∈ G ∧ FCond p o ∧
    ((∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∈ A) ∨ ∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∉ A) := by
  let Q (p : Pre) : Prop := ∃ o, FCond p o ∧
    ((∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∈ A) ∨ ∀ s ∈ p.S, ∀ a ∈ s, a ∉ o → a ∉ A)
  have hQ : DefP V Q := by unfold DefP Q; pdef [PTerm.fcond]
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := fun x ↦ Q (dp x))
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      have key {B : Set ℕ} (hB : FilterMiller.Real V B) (hBZ : Good {z ∈ p.Z | ∀ a ∈ z, a ∈ B}) :
          ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧ ∀ s ∈ q.S, ∀ a ∈ s, a ∉ o → a ∈ B := by
        let q : Pre := ⟨{z ∈ p.Z | ∀ a ∈ z, a ∈ B}, {s ∈ p.S | ∀ a ∈ s, a ∉ o → a ∈ B}⟩
        refine ⟨q, ?_, ⟨hBZ, ⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩,
          fun s hs ↦ hpo.ext s hs.1, fun s hs ↦ (hpo.step s hs.1).imp fun b hb z hz hge ↦ ?_⟩,
          ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, fun _ h ↦ h.1⟩, fun s hs ↦ hs.2⟩
        · refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
          have := hp.S
          have := hp.Z
          pdef
        · obtain ⟨x, hx, h0, hsx, hS⟩ := hb z hz.1 hge
          refine ⟨x, hx, h0, hsx, hS, fun a ha hao ↦ ?_⟩
          exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
      rcases hpo.good.side A with h | h
      · obtain ⟨q, hq, hqo, hqp, h⟩ := key hA h
        exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, by rw [dp_cd]; exact ⟨o, hqo, .inl h⟩⟩
      · obtain ⟨q, hq, hqo, hqp, h⟩ := key (STerm.real (.compl (.const hA))) h
        exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo hqp, by rw [dp_cd]; exact ⟨o, hqo, .inr h⟩⟩
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, h⟩ := h
  exact ⟨p, o, hx, hpo, h⟩

/-- Every element of the generic real belongs to one of the nodes of each condition in the
filter. -/
theorem realSet_sub (hp : cd p ∈ G) {a : ℕ} (ha : a ∈ realSet G) : ∃ s ∈ p.S, a ∈ s := by
  obtain ⟨q, o, hq, hqo, hao⟩ := ha
  obtain ⟨x, hx, h1, h2⟩ := hG.directed hp hq
  obtain ⟨r, u, -, hr, -, hru, -, rfl, hrp⟩ := le_cd_iff.mp h1
  obtain ⟨r', u', -, hr', -, hru', -, he, hrq⟩ := le_cd_iff.mp h2
  obtain rfl := cd_injective he
  exact ⟨u, hrp.sub hru.stem, (hqo.ext u (hrq.sub hru.stem)).1 hao⟩

/-- The generic real is infinite. -/
theorem realSet_infinite (m : ℕ) : ∃ a ∈ realSet G, m < a := by
  let Q (p : Pre) : Prop := ∃ o, FCond p o ∧ ∃ a ∈ o, m < a
  have hQ : DefP V Q := by unfold DefP Q; pdef [PTerm.fcond]
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := fun x ↦ Q (dp x))
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨t, ht, -, a, hat, hma⟩ := hpo.exists_longer hpo.stem (m + 1)
      exact ⟨_, cd_mem_P (hp.above t) (hpo.above ht), cd_le (hp.above t) hp (hpo.above ht) hpo
        (above_fle t p), by rw [dp_cd]; exact ⟨t, hpo.above ht, a, hat, hma⟩⟩
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, a, hao, hma⟩ := h
  exact ⟨a, ⟨p, o, hx, hpo, hao⟩, hma⟩

end Generic

/-- The generic real belongs to the generic extension. -/
theorem realSet_mem {M : CTM.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric (fkPoset M.carrier) G) :
    st (realSet G) ∈ (M.extend _ hG).carrier := by
  have hGs : genericSet (fkPoset M.carrier) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension (fkPoset M.carrier) hG.toIsFilter
  refine STerm.real (N := (M.extend _ hG).carrier) ?_
  have h1 : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ o, FCond (dp (ρ 0)) o ∧
      de ℕ (ρ 1) ∈ o) := by pdef [PTerm.fcond]
  have h : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ x ∈ genericSet (fkPoset M.carrier) G,
      ∃ o, FCond (dp x) o ∧ de ℕ (ρ 0) ∈ o) := .bex' (.const hGs) h1
  refine h.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨x, hx, o, ho, ha⟩
    have hx := (mem_genericSet hG.subset).mp hx
    obtain ⟨p, -, -, -, rfl⟩ := mem_P_iff.mp (hG.subset hx)
    rw [dp_cd] at ho
    exact ⟨p, o, hx, ho, ha⟩
  · rintro ⟨p, o, hp, ho, ha⟩
    exact ⟨_, (mem_genericSet hG.subset).mpr hp, o, by rwa [dp_cd], ha⟩

/-- The forcing with good families adds an unsplit real. -/
theorem fkPoset_addsUnsplit (N : CTM.{u}) : AddsUnsplit N (fkPoset N.carrier) := fun H hH ↦ by
  refine ⟨st (realSet H), realSet_mem hH, ⟨st_subset _, fun m hm ↦ ?_⟩, fun A hA ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := realSet_infinite hH m
    exact ⟨en a, en_mem_st.mpr ha, (zfNat_mem_zfNat_iff _ _).mpr hma⟩
  · have hAr : FilterMiller.Real N.carrier (rd ℕ A) := by
      refine STerm.real (N := N.carrier) (T := rd ℕ A) ?_
      have h1 : DefTerm N.carrier (fun ρ ↦ en (de ℕ (ρ 0))) := .en (.ofDef (.var 0))
      change DefinablePred N.carrier (fun ρ ↦ en (de ℕ (ρ 0)) ∈ A)
      zfdef [h1]
    obtain ⟨p, o, hp, hpo, h⟩ := exists_side_mem hH hAr
    obtain ⟨m, hm⟩ := exists_bound o
    refine h.imp (fun h ↦ ⟨zfNat m, zfNat_mem_omega m, fun x hx hmx ↦ ?_⟩) fun h ↦
      ⟨zfNat m, zfNat_mem_omega m, fun x hx hmx ↦ ?_⟩ <;>
    · obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
      obtain ⟨s, hs, has⟩ := realSet_sub hH hp ha
      exact h s hs a has fun hao ↦
        absurd (hm a hao) (not_lt.mpr ((zfNat_mem_zfNat_iff _ _).mp hmx).le)

end TopologyByExample.Forcing.FiniteNorm
