/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin
public import TopologyByExample.Forcing.Capture.Frame.Events.Bound
public import TopologyByExample.Forcing.Preservation.CountableDecision

/-!
# Thin sets of possible changes

An event with thin interpretation in every generic extension of a ccc
order has a thin set of possible tuples already in the ground model.
First cover the exceptional vertices locally. Then use the chain
condition to take a countable union of the local covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m f t B D α β : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {E p q : ZFSet.{u}}

/-- The possible instances below a condition. -/
def Possible (P : ForcingPoset V) (E p t : ZFSet.{u}) : Prop :=
  ∃ q ∈ P.P, P.Le q p ∧ At E q t

/-- There is a single ground exception set for all witnesses below this condition. -/
def Covered (P : ForcingPoset V) (X m E p : ZFSet.{u}) : Prop :=
  Thin V X m (Possible P E p)

/-- No stronger condition has a ground exception set. -/
def Thick (P : ForcingPoset V) (X m E p : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ¬ Covered P X m E q

/-- The possible instances form a definable predicate. -/
theorem def_possible (P : ForcingPoset V) : Definable3 V (Possible P) := by
  have hp := P.P_mem
  unfold Possible
  zfdef [definable_le P, def_at]

/-- Having a local cover is first-order. -/
theorem def_covered (P : ForcingPoset V) (hx : X ∈ V) (hm : m ∈ V) :
    Definable2 V (Covered P X m) := by
  have hv := tuples_mem _ hx _ hm
  unfold Covered Thin
  zfdef [definable1_isCountableIn, definable_distinct, definable_avoids, def_possible P]

/-- Thickness is first-order. -/
theorem def_thick (P : ForcingPoset V) (hx : X ∈ V) (hm : m ∈ V) :
    Definable2 V (Thick P X m) := by
  have hp := P.P_mem
  unfold Thick
  zfdef [def_covered P hx hm, definable_le P]

/-- Local covers persist under strengthening. -/
theorem Covered.mono {Q : ForcingPoset V} (h : Covered Q X m E p) (hle : Q.Le q p) :
    Covered Q X m E q := by
  obtain ⟨D, hd, hs, hc, h⟩ := h
  exact ⟨D, hd, hs, hc, fun _ ht he ha ⟨_, hr, hrq, hw⟩ ↦
    h _ ht he ha ⟨_, hr, hrq.trans hle, hw⟩⟩

/-- A thin interpretation supplies a local cover in the filter. -/
theorem local_cover (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (he : E ∈ M.carrier)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ht : Thin (M.extend P hg).carrier X m (Happens E G)) :
    ∃ p ∈ G, Covered P X m E p := by
  obtain ⟨D, hd, hs, hcnt, hh⟩ := ht
  obtain ⟨B, hb, hbs, hbc, hsub⟩ := cover hc hg hx hd hs hcnt
  have hv := trans (omega_mem (M := M.carrier)) hm
  have hu := tuples_mem _ hx _ hv
  let R (p : ZFSet.{u}) := ∃ t ∈ tuples M.carrier X m, Distinct m t ∧ Avoids m t B ∧ At E p t
  have hr : Definable1 M.carrier R := by
    unfold R
    zfdef [definable_distinct, definable_avoids, def_at]
  have hdec : Definable1 M.carrier fun p ↦ R p ∨
      ∀ q ∈ P.P, P.Le q p → ¬ R q := by
    have hp := P.P_mem
    zfdef [hr, definable_le P]
  obtain ⟨p, hp, h, -⟩ := hg.meets_definable_denseBelow hg.one_mem hdec fun r hr _ ↦ by
    by_cases h : ∃ q ∈ P.P, P.Le q r ∧ R q
    · obtain ⟨q, hq, hqr, h⟩ := h
      exact ⟨_, hq, hqr, .inl h⟩
    exact ⟨_, hr, .refl hr, .inr (fun _ hq hqr he ↦ h ⟨_, hq, hqr, he⟩)⟩
  rcases h with ⟨t, ht, he, ha, hw⟩ | h
  · have hmw : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
    exact (hh t (by rw [tuples_ext hmw hx hm]; exact ht) he (ha.mono hsub) ⟨_, hp, hw⟩).elim
  exact ⟨_, hp, _, hb, hbs, hbc, fun t ht he ha ⟨u, hu, hup, hw⟩ ↦
    h u hu hup ⟨_, ht, he, ha, hw⟩⟩

/-- If no condition is thick then the entire set of possibilities is thin. -/
theorem thin_of_not_thick (hc : HasCCC M.carrier P) (he : Code P I E)
    (hx : X ∈ M.carrier) (hm : m ∈ M.carrier)
    (hn : ∀ p ∈ P.P, ¬ Thick P X m E p) :
    Thin M.carrier X m (fun t ↦ ∃ p ∈ P.P, At E p t) := by
  have hev := he.mem
  have hd : Definable1 M.carrier (Covered P X m E) := by zfdef [def_covered P hx hm]
  obtain ⟨D, hd, -, hcnt, hcov, h⟩ :=
    HasCCC.exists_countable_deciding hc hd (fun _ _ h hc ↦ hc.mono h) fun G hg ↦ by
    obtain ⟨p, hp, h, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd fun q hq _ ↦ by
      have h := hn _ hq
      unfold Thick at h
      push Not at h
      exact h
    exact ⟨_, hp, h⟩
  have hr : Definable2 M.carrier (Possible P E) := by zfdef [def_possible P]
  obtain ⟨B, hb, hs, hc, hh⟩ := thin_union hx hm hd hcnt hr hcov
  refine ⟨_, hb, hs, hc, fun t ht he' ha ↦ ?_⟩
  rintro ⟨p, hp, hpt⟩
  obtain ⟨G, hg, hp'⟩ := exists_generic M P hp
  obtain ⟨q, hq, hqg⟩ := h _ hg
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp' hqg
  exact hh _ ht he' ha ⟨_, hq, _, hg.subset hr, hrq, he.down hrp hpt⟩

/-- Eventual thinness in each extension gives eventual thinness of
the set of possible tuples, with one bound for the whole order. -/
theorem possible_eventually (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hf : f ∈ M.carrier) (he : ∀ α ∈ aleph1In M.carrier, Code P I (apply f α))
    (ht : ∀ G, ∀ hg : IsGeneric P G,
      EventuallyThin (M.extend P hg).carrier X m fun α ↦ Happens (apply f α) G) :
    EventuallyThin M.carrier X m fun α t ↦ ∃ p ∈ P.P, At (apply f α) p t := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have h1 := aleph1In_mem (M := M.carrier)
  have hd : Definable2 M.carrier fun p α ↦ Thick P X m (apply f α) p := by
    zfdef [def_thick P hx hv]
  have hcode := Code.of_pred (P := P) h1 hd
    (fun _ _ _ _ h _ _ hh _ hr he ↦ hh _ hr (he.trans h))
  obtain ⟨β, hβ, hb⟩ := bounded hc hcode fun G hg ↦ by
    have h := ht _ hg
    unfold EventuallyThin at h
    rw [ccc_aleph1In_eq M P hc hg] at h
    obtain ⟨β, hβ, h⟩ := h
    refine ⟨_, hβ, fun α hα hle ↦ ?_⟩
    rintro ⟨p, hp, hh⟩
    obtain ⟨q, hq, hcov⟩ := local_cover hc hg (he _ hα).mem hx hm (h α hα hle)
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    exact (pair_mem_pairSep.mp hh).2.2 r (hg.subset hr) hrp (hcov.mono hrq)
  exact ⟨_, hβ, fun _ hα hle ↦ thin_of_not_thick hc (he _ hα) hx hv fun _ hp hh ↦
    hb _ hα hle _ hp (pair_mem_pairSep.mpr ⟨hp, hα, hh⟩)⟩

end TopologyByExample.Forcing.CaptureRank
