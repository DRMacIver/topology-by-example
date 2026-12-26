/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection
public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin

/-!
# Disjoint representatives of an antichain

A hypothetical uncountable antichain of positive Borel sets can be
disjointized along ω₁. At each step the points removed belong to a
countable union of thin sets, so positivity is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The points which first occur in the set indexed by `α`. -/
def First (f α t : ZFSet.{u}) : Prop :=
  t ∈ apply f α ∧ ∀ β ∈ α, t ∉ apply f β

/-- The least-index test is first-order. -/
theorem def_first (hf : f ∈ V) : Definable2 V (First f) := by
  unfold First
  zfdef [def_app, app_mem]

/-- There cannot be two least indices. -/
theorem first_unique (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V)
    (h : First f α t) (h' : First f β t) : α = β := by
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)
    with hlt | he | hgt
  · exact (h'.2 _ hlt h.1).elim
  · exact he
  · exact (h.2 _ hgt h'.1).elim

/-- Each first occurrence test is Borel if the original sets are. -/
theorem first_test (hx : X ∈ V) (hm : m ∈ V) (hf : f ∈ V)
    (hb : ∀ α ∈ aleph1In V, apply f α ∈ borel V X m) (hα : α ∈ aleph1In V) :
    Test V X m (First f α) := by
  have hd : Definable2 V fun β t ↦ t ∉ apply f β := by zfdef [def_app, app_mem]
  exact (Test.of_borel hx hm (hb _ hα)).and (Test.all hx hm (trans aleph1In_mem hα)
    (isCountableIn_of_mem_aleph1In hα) hd fun _ hβ ↦
    (Test.of_borel hx hm (hb _ (smaller hα hβ))).not hx hm) hx hm

/-- Subtracting the earlier sets preserves positivity. -/
theorem first_positive (hx : X ∈ V) (hm : m ∈ V) (hf : f ∈ V) (hα : α ∈ aleph1In V)
    (hp : Positive V X m (apply f α))
    (hd : ∀ β ∈ α, ¬ Positive V X m (apply f α ∩ apply f β)) :
    Positive V X m (ZFSet.sep (First f α) (tuples V X m)) := by
  have hv := trans aleph1In_mem hα
  have hr : Definable2 V fun β t ↦ t ∈ apply f α ∧ t ∈ apply f β := by
    zfdef [def_app, app_mem]
  obtain ⟨Y, hy, hs, hc, hh⟩ := CaptureRank.thin_union hx hm hv
      (isCountableIn_of_mem_aleph1In hα) hr fun β hβ ↦ by
    refine CaptureRank.thin_iff.mpr fun he ↦ hd _ hβ (positive_mono he ?_)
    exact fun _ ht ↦ ZFSet.mem_inter.mpr (ZFSet.mem_sep.mp ht).2
  intro B hb hbx hcnt
  have hsub : B ∪ Y ⊆ X := fun _ he ↦
    (ZFSet.mem_union.mp he).elim (fun h ↦ hbx h) (fun h ↦ hs h)
  obtain ⟨t, ht, he, ha, hh'⟩ := hp _ (union_mem hb hy) hsub (isCountableIn_union hb hy hcnt hc)
  have hay := ha.mono (show Y ⊆ B ∪ Y from fun _ he ↦ ZFSet.mem_union.mpr (.inr he))
  exact ⟨_, ht, he, ha.mono (fun _ he ↦ ZFSet.mem_union.mpr (.inl he)),
    ZFSet.mem_sep.mpr ⟨ht, hh', fun _ hβ h ↦ hh _ ht he hay ⟨_, hβ, hh', h⟩⟩⟩

/-- A disjoint sequence of positive tests at a fixed arity. -/
structure Separated (V : Set ZFSet.{u}) [TransitiveModel V] (X m f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  test : ∀ α ∈ aleph1In V, apply f α ∈ borel V X m
  positive : ∀ α ∈ aleph1In V, Positive V X m (apply f α)
  disjoint : ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, ∀ t, t ∈ apply f α → t ∈ apply f β → α = β

/-- Failure of the chain condition gives a sequence of pairwise disjoint positive tests. -/
theorem separate (hx : X ∈ V) (hc : ¬ TraceCCC V X) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ f, Separated V X m f := by
  unfold TraceCCC at hc
  push Not at hc
  obtain ⟨m, hm, C, hc, hs, hp, hd, hu⟩ := hc
  have hv := trans (omega_mem (M := V)) hm
  obtain ⟨g, hg, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hc hu
  have he (α) (hα : α ∈ aleph1In V) := apply_mem_codomain hi.1 hα
  obtain ⟨f, hf, -, hh⟩ := collect_sets aleph1In_mem (tuples_mem _ hx _ hv) (def_first hg)
  have eq (α) (hα : α ∈ aleph1In V) :
      apply f α = ZFSet.sep (First g α) (tuples V X m) :=
    ZFSet.ext fun _ ↦ (hh _ hα _).trans ZFSet.mem_sep.symm
  refine ⟨_, hm, _, hf, fun α hα ↦ ?_, fun α hα ↦ ?_, fun α hα β hβ t ht hu ↦ ?_⟩
  · rw [eq _ hα]
    exact first_test hx hv hg (fun _ h ↦ hs (he _ h)) hα
  · rw [eq _ hα]
    refine first_positive hx hv hg hα (hp _ (he _ hα)) fun β hβ ↦
      hd _ (he _ hα) _ (he _ (smaller hα hβ)) fun h ↦ ?_
    have eq := hi.apply_inj hα (smaller hα hβ) h
    exact ZFSet.mem_irrefl _ (eq ▸ hβ)
  exact first_unique hα hβ ((hh _ hα _).mp ht).2 ((hh _ hβ _).mp hu).2

end TopologyByExample.Forcing.CaptureTransport
