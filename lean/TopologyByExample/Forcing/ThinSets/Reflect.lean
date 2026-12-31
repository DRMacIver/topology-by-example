/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Hereditary
public import TopologyByExample.Forcing.ThinSets.Index
public import TopologyByExample.Forcing.ThinSets.Rows
import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Reflecting the thin set hypotheses

In the larger model choose a thin set simultaneously bounding a countable
family modulo finite and meeting a given countable set in an infinite set
whenever the latter has no finite row cover. Record all choices on real
codes of the inputs. In a smaller model containing the trace of this
record, the choices for old inputs are available. The third hypothesis
descends by bounding each countable witness using an old enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel CountableCodes
open FarRelationRows (fst snd fst_pair snd_pair definable_fst definable_snd fst_mem snd_mem)
open PartitionForcing (not_isCountableIn_of_aleph1_eq)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X R A c D f F z : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X
local notation "ℐ" => ideal V X R
local notation "HC" => heredCardLtIn V (aleph1In V)

/-- Inputs to the simultaneous choice, a countable family and a countable set. -/
private def requests (V : Set ZFSet.{u}) [TransitiveModel V] (X R : ZFSet.{u}) :=
  ZFSet.prod (cntSubsetsIn V (ideal V X R)) (cntSubsetsIn V X)

/-- An answer is an upper bound meeting the given set infinitely often if required. -/
private def Answers (T R z d : ZFSet.{u}) :=
  (∀ a ∈ fst z, Almost T a d) ∧
    (¬ Covered T R (snd z) → ∀ t ∈ T, ∃ x ∈ snd z, x ∈ d ∧ x ∉ t)

private theorem requests_mem (hX : X ∈ V) (hR : R ∈ V) : requests V X R ∈ V :=
  prod_mem (cntSubsetsIn_mem (ideal_mem hX hR)) (cntSubsetsIn_mem hX)

private theorem exists_answer (hX : X ∈ V) (hR : R ∈ V) (h : Admits V X R)
    (hz : z ∈ requests V X R) : ∃ d ∈ ℐ, Answers 𝒯 R z d := by
  obtain ⟨A, hA, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨d, hd, hb⟩ := h.upper _ hA
  simp only [Answers, fst_pair, snd_pair]
  by_cases hh : Covered 𝒯 R c
  · exact ⟨_, hd, hb, fun hn ↦ (hn hh).elim⟩
  obtain ⟨e, he, hs, hinf⟩ := h.thin _ hc hh
  refine ⟨_, (isPIdeal hX hR h.upper).add hd he, fun a ha ↦ ?_, fun _ t ht ↦ ?_⟩
  · obtain ⟨s, hs, hf⟩ := hb _ ha
    exact ⟨_, hs, fun x hx hn ↦ ZFSet.mem_union.mpr (.inl (hf x hx hn))⟩
  · by_contra! hn
    exact hinf (mem_finSubsetsIn_of_subset hX ht fun x hx ↦
      hn x (hs hx) (ZFSet.mem_union.mpr (.inr hx)))

private theorem exists_selector (hX : X ∈ V) (hR : R ∈ V) (h : Admits V X R) :
    ∃ f ∈ V, ZFSet.IsFunc (requests V X R) ℐ f ∧
      ∀ z ∈ requests V X R, Answers 𝒯 R z (apply f z) := by
  have ht := finSubsetsIn_mem hX
  refine exists_selector_of_definable (requests_mem hX hR) (ideal_mem hX hR)
    (P := Answers 𝒯 R) ?_ fun _ ↦ exists_answer hX hR h
  unfold Answers Almost Covered
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

private theorem requests_hc (hX : X ∈ V) (hR : R ∈ V) (hs : X ⊆ HC) :
    requests V X R ⊆ HC := by
  have hu {a b : ZFSet.{u}} (hb : b ∈ V) (h : b ⊆ HC) (ha : a ∈ cntSubsetsIn V b) : a ∈ HC := by
    obtain ⟨ha, hs, hc⟩ := (mem_cntSubsetsIn hb).mp ha
    exact mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In
      omega_mem_aleph1In ha (hs.trans h) ⟨_, omega_mem_aleph1In, hc⟩
  intro z hz
  obtain ⟨A, hA, c, hc, rfl⟩ := ZFSet.mem_prod.mp hz
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (hu (ideal_mem hX hR) (fun _ ha ↦ hu hX hs (ZFSet.mem_sep.mp ha).1) hA) (hu hX hs hc)

private theorem requests_mono (hVW : V ⊆ W) (hX : X ∈ V) (hR : R ∈ V) :
    requests V X R ⊆ requests W X R := by
  have hu {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ W) (hs : a ⊆ b) :
      cntSubsetsIn V a ⊆ cntSubsetsIn W b := by
    intro y hy
    obtain ⟨hy, hs', e, he, hi⟩ := (mem_cntSubsetsIn ha).mp hy
    exact (mem_cntSubsetsIn hb).mpr ⟨hVW hy, hs'.trans hs, e, hVW he, hi⟩
  have hc := hu hX (hVW hX) (fun _ h ↦ h)
  have hi : ℐ ⊆ ideal W X R := by
    intro a ha
    obtain ⟨ha, ht⟩ := ZFSet.mem_sep.mp ha
    exact ZFSet.mem_sep.mpr ⟨hc ha, by rw [finSubsetsIn_eq_of_subset hVW hX]; exact ht⟩
  intro z hz
  obtain ⟨A, hA, c, h, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hu (ideal_mem hX hR) (ideal_mem (hVW hX) (hVW hR)) hi hA, hc h⟩

/-- It suffices to reflect a single function on the requests. -/
private theorem admits_of_answers (hX : X ∈ V) (hR : R ∈ V)
    (h : ∀ z ∈ requests V X R, ∃ d ∈ ℐ, Answers 𝒯 R z d)
    (hs : ∀ i ∈ X, ZFSet.pair i i ∈ R)
    (hu : ∀ b ∈ powersetIn V X, ¬ IsCountableIn V b →
      ∃ c ∈ cntSubsetsIn V X, c ⊆ b ∧ ¬ Covered 𝒯 R c) : Admits V X R := by
  have h₀ {a} (ha : a ∈ V) : ∅ ∈ cntSubsetsIn V a :=
    (mem_cntSubsetsIn ha).mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
  refine ⟨hs, fun A hA ↦ ?_, fun c hc hn ↦ ?_, hu⟩
  · obtain ⟨d, hd, hb, -⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hA, h₀ hX⟩)
    rw [fst_pair] at hb
    exact ⟨d, hd, hb⟩
  · obtain ⟨d, hd, -, ht⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨h₀ (ideal_mem hX hR), hc⟩)
    rw [snd_pair] at ht
    obtain ⟨hd, hs, hdc, hdt⟩ := (mem_ideal hX).mp hd
    have hcd : d ∩ c ⊆ d := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
    have hm := inter_mem hd (trans (cntSubsetsIn_mem hX) hc)
    refine ⟨d ∩ c, (mem_ideal hX).mpr ⟨hm, hcd.trans hs, isCountableIn_of_subset hm hd hcd hdc,
      hdt.mono hcd⟩, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2, fun hf ↦ ?_⟩
    obtain ⟨x, hx, hy, hz⟩ := ht hn _ hf
    exact hz (ZFSet.mem_inter.mpr ⟨hy, hx⟩)

/-- **Reflect all the thin set hypotheses by one relation on reals.** The smaller
model must contain the rows and the original enumeration and must have the
same first uncountable ordinal. It only needs the trace of the auxiliary relation. -/
theorem Admits.exists_record (h : Admits W X R) (hX : X ∈ W) (hR : R ∈ W) :
    ∃ H ∈ W, ∀ (V : Set ZFSet.{u}) [TransitiveModel V], V ⊆ W →
      aleph1In W = aleph1In V → X ∈ V → R ∈ V →
      X ⊆ heredCardLtIn V (aleph1In V) → HasBijectionIn V (aleph1In V) X →
      ∀ F ∈ V, (∀ u ∈ realsIn V, ∀ y ∈ X, ZFSet.pair u y ∈ F ↔ ZFSet.pair u y ∈ H) →
      Admits V X R := by
  obtain ⟨f, hf, hfn, ha⟩ := exists_selector hX hR h
  refine ⟨_, graph_mem (requests_mem hX hR) hX hf, ?_⟩
  intro V _ hVW h1 hx hr hs hi F hF htrace
  have he := finSubsetsIn_eq_of_subset hVW hx
  refine admits_of_answers hx hr (fun z hz ↦ ?_) h.self fun b hb hu ↦ ?_
  · have hz' := requests_mono hVW hx hr hz
    obtain ⟨-, hsub, hc, ht⟩ := (mem_ideal hX).mp (apply_mem_codomain hfn hz')
    have hd := value_mem hVW hx hF htrace hz' (requests_hc hx hr hs hz) hsub
    have hb := ha z hz'
    rw [he] at ht hb
    exact ⟨_, (mem_ideal hx).mpr ⟨hd, hsub, by_contra fun hn ↦
      not_isCountableIn_of_aleph1_eq hVW h1 hd hn hc, ht⟩, hb⟩
  · obtain ⟨hb, hbs⟩ := (mem_powersetIn hx).mp hb
    obtain ⟨c, hc, hcs, hn⟩ := h.uncovered _ ((mem_powersetIn hX).mpr ⟨hVW hb, hbs⟩)
      (not_isCountableIn_of_aleph1_eq hVW h1 hb hu)
    obtain ⟨hc, -, hcc⟩ := (mem_cntSubsetsIn hX).mp hc
    obtain ⟨d, hd, hcd, hdb, hdc⟩ := exists_old_countable hVW h1 hi hb hbs hc hcs hcc
    rw [he] at hn
    refine ⟨_, (mem_cntSubsetsIn hx).mpr ⟨hd, hdb.trans hbs, hdc⟩, hdb, ?_⟩
    exact fun ⟨t, ht, h'⟩ ↦ hn ⟨_, ht, fun _ hy ↦ h' _ (hcd hy)⟩

/-- The two covering hypotheses imply that no uncountable set is orthogonal
to all countable thin sets. -/
theorem Admits.orthogonal (h : Admits V X R) (hX : X ∈ V) :
    CountableOrthogonal V X ℐ := by
  intro b hb hbs ho
  by_contra hn
  obtain ⟨c, hc, hs, hu⟩ := h.uncovered _ ((mem_powersetIn hX).mpr ⟨hb, hbs⟩) hn
  obtain ⟨d, hd, hds, hi⟩ := h.thin _ hc hu
  exact hi (mem_finSubsetsIn_of_subset hX (ho d hd) fun _ hx ↦
    ZFSet.mem_inter.mpr ⟨hx, hs (hds hx)⟩)

end TopologyByExample.Forcing.ThinSets
