/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaPseudoradial
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoherentDispersion

/-!
# Pseudoradiality with coherence and countable dispersion under PFA

Refine a compact test to avoid the dispersion set and decide the two
specialisation relations with each exceptional point. The remaining
image then satisfies the relative closedness criterion for compact
subsets of a totally disconnected subspace. This gives enough separation
to apply the countable tightness argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

universe u v

namespace TopologyByExample.PfaPseudoradial

open SetTheory

variable {K : Type u} [TopologicalSpace K] {X : Type u} [TopologicalSpace X] {g : K → X}

namespace Conditions

variable (C : Conditions.{u, v} g)

/-- A point is omitted, and its upper and lower sets meet the image
only in ways that persist under further refinement. -/
private def Decided (d : X) (p : C.P) : Prop :=
  d ∉ g '' C.st p ∧
  ((∃ y ∈ g '' C.st p, d ⤳ y) → ∀ y ∈ g '' C.st p, d ⤳ y) ∧
  ((∃ y ∈ g '' C.st p, y ⤳ d) → ∀ q ≤ p, ∃ y ∈ g '' C.st q, y ⤳ d)

private theorem decided_mono {p q : C.P} {d : X} (hq : q ≤ p) (h : C.Decided d p) :
    C.Decided d q := by
  have hs := image_mono (f := g) (C.anti hq)
  refine ⟨fun hc ↦ h.1 (hs hc), ?_, ?_⟩
  · rintro ⟨x, hx, hd⟩ y hy
    exact h.2.1 ⟨x, hs hx, hd⟩ y (hs hy)
  · rintro ⟨x, hx, hd⟩ r hr
    exact h.2.2 ⟨x, hs hx, hd⟩ r (hr.trans hq)

private theorem decide_point (hg : Continuous g) (d : X) (p : C.P) :
    ∃ q ≤ p, C.Decided d q := by
  obtain ⟨r, hr, hd⟩ : ∃ r ≤ p, d ∉ g '' C.st r := by
    by_cases h : d ∈ g '' C.st p
    · obtain ⟨x, hx, rfl⟩ := h
      obtain ⟨_, -, hu, r, hr, hm⟩ := C.escape p x hx
      refine ⟨r, hr, ?_⟩
      rintro ⟨y, hy, he⟩
      exact hm y hy (he.symm ▸ hu)
    exact ⟨p, le_rfl, h⟩
  obtain ⟨s, hs, hd'⟩ : ∃ s ≤ r, (∀ y ∈ g '' C.st s, d ⤳ y) ∨
      ¬∃ y ∈ g '' C.st s, d ⤳ y := by
    by_cases h : ∀ y ∈ g '' C.st r, d ⤳ y
    · exact ⟨r, le_rfl, Or.inl h⟩
    push Not at h
    obtain ⟨_, ⟨x, hx, rfl⟩, hdx⟩ := h
    obtain ⟨s, hs, ht⟩ := C.restrict r (g ⁻¹' (closure {d})ᶜ)
      (isClosed_closure.isOpen_compl.preimage hg)
      ⟨x, hx, fun h ↦ hdx (specializes_iff_mem_closure.mpr h)⟩
    refine ⟨s, hs, Or.inr ?_⟩
    rintro ⟨_, ⟨y, hy, rfl⟩, hdy⟩
    exact ht hy (specializes_iff_mem_closure.mp hdy)
  obtain ⟨q, hq, hq'⟩ : ∃ q ≤ s, (∃ y ∈ g '' C.st q, y ⤳ d) →
      ∀ t ≤ q, ∃ y ∈ g '' C.st t, y ⤳ d := by
    by_cases h : ∀ t ≤ s, ∃ y ∈ g '' C.st t, y ⤳ d
    · exact ⟨s, le_rfl, fun _ ↦ h⟩
    obtain ⟨q, hq, hn⟩ := not_forall.mp h |>.imp fun q hq ↦ not_imp.mp hq
    exact ⟨q, hq, fun h ↦ (hn h).elim⟩
  refine ⟨q, (hq.trans hs).trans hr, fun h ↦ hd (image_mono (C.anti (hq.trans hs)) h), ?_, hq'⟩
  rintro ⟨x, hx, hdx⟩ y hy
  exact hd'.elim (fun h ↦ h y (image_mono (C.anti hq) hy))
    fun h ↦ (h ⟨x, image_mono (C.anti hq) hx, hdx⟩).elim

private theorem decide_set [Nonempty C.P] (hg : Continuous g) {D : Set X}
    (hd : D.Countable) : ∃ p, ∀ d ∈ D, C.Decided d p := by
  rcases D.eq_empty_or_nonempty with rfl | h
  · exact ⟨Classical.arbitrary _, fun _ h ↦ (notMem_empty _ h).elim⟩
  obtain ⟨d, rfl⟩ := hd.exists_eq_range h
  choose next hle hdec using fun n p ↦ C.decide_point hg (d n) p
  let f (n : ℕ) : C.P := Nat.rec (Classical.arbitrary C.P) (fun n p ↦ next n p) n
  have hf : Antitone f := antitone_nat_of_succ_le fun n ↦ hle n _
  obtain ⟨p, hp⟩ := C.lower (J := ℕ) (by simp) f
    (directed_of_isDirected_le fun _ _ hab ↦ hf hab)
  refine ⟨p, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact C.decided_mono (hp (n + 1)) (hdec n (f n))

private theorem distinct (p : C.P) :
    ∃ a ∈ C.st p, ∃ b ∈ C.st p, g a ≠ g b := by
  obtain ⟨a, ha⟩ := C.nonempty p
  obtain ⟨_, -, ha', q, hq, h⟩ := C.escape p a ha
  obtain ⟨b, hb⟩ := C.nonempty q
  exact ⟨a, ha, b, C.anti hq hb, fun he ↦ h b hb (he ▸ ha')⟩

private theorem equal_of_specializes {D : Set X} (ht : IsTotallyDisconnected Dᶜ)
    {x y : X} (hx : x ∈ Dᶜ) (hy : y ∈ Dᶜ) (h : x ⤳ y) : x = y := by
  have hU {U : Set X} (hu : IsOpen U) (hm : ({x, y} ∩ U).Nonempty) : x ∈ U := by
    obtain ⟨z, hz, hzU⟩ := hm
    rcases hz with rfl | rfl
    · exact hzU
    exact h.mem_open hu hzU
  exact ht {x, y} (insert_subset hx (singleton_subset_iff.mpr hy))
    (fun _ _ hu hv _ hm hn ↦ ⟨x, by simp, hU hu hm, hU hv hn⟩)
    (by simp) (by simp)

/-- In a coherent compactly generated space with a countable dispersion
set, some condition has an image which is Hausdorff in its subspace topology. -/
theorem separated_of_dispersion [Nonempty C.P] [CompactSpace K] [T2Space K]
    [CompactlyGeneratedSpace X] [CoherentSpace X] [HasCountableDispersionSet X]
    (hg : Continuous g) : ∃ p, C.Separated (g '' C.st p) p := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨p, hp⟩ := C.decide_set hg hd
  let Y := g '' C.st p
  have hY : Y ⊆ Dᶜ := fun d hy hd ↦ (hp d hd).1 hy
  have hy : IsTotallyDisconnected Y := fun A ha ↦ ht A (ha.trans hY)
  obtain ⟨a, ha, b, hb, hne⟩ := C.distinct p
  have hdis : ¬ IsPreconnected Y := fun h ↦
    hne (hy Y Subset.rfl h (mem_image_of_mem g ha) (mem_image_of_mem g hb))
  unfold IsPreconnected at hdis
  push Not at hdis
  obtain ⟨U, V, hu, hv, hcov, hU, hV, hsep⟩ := hdis
  have hnone : ∀ x ∈ Y, x ∈ U → x ∉ V := by
    intro x hx hux hvx
    exact (show (Y ∩ (U ∩ V)).Nonempty from ⟨x, hx, hux, hvx⟩).ne_empty hsep
  -- Common upper bounds cannot adhere to the image.
  have hup : ∀ x ∈ Y, ∀ z ∈ closure Y, z ⤳ x → z = x := by
    intro x hx z hz hzx
    by_cases hd : z ∈ D
    · have h := (hp z hd).2.1 ⟨x, hx, hzx⟩
      obtain ⟨u, hyu, huu⟩ := hU
      obtain ⟨v, hyv, hvv⟩ := hV
      obtain ⟨w, ⟨huw, hvw⟩, hyw⟩ := mem_closure_iff.mp hz (U ∩ V) (hu.inter hv)
        ⟨(h u hyu).mem_open hu huu, (h v hyv).mem_open hv hvv⟩
      exact (hnone w hyw huw hvw).elim
    exact equal_of_specializes ht hd (hY hx) hzx
  let E := {d ∈ D | ∃ x ∈ Y, x ⤳ d}
  -- The generalisations of each point of E are dense in Y.
  have hits (d : X) (hd : d ∈ E) (W : Set X) (hw : IsOpen W) (hne : (Y ∩ W).Nonempty) :
      ∃ z ∈ Y, z ∈ W ∧ z ⤳ d := by
    obtain ⟨_, ⟨a, ha, rfl⟩, hw'⟩ := hne
    obtain ⟨q, hq, hm⟩ := C.restrict p (g ⁻¹' W) (hw.preimage hg) ⟨a, ha, hw'⟩
    obtain ⟨_, ⟨b, hb, rfl⟩, hbd⟩ := (hp d hd.1).2.2 hd.2 q hq
    exact ⟨g b, mem_image_of_mem _ (C.anti hq hb), hm hb, hbd⟩
  have hav : Disjoint Y (closure E) := by
    refine disjoint_left.mpr fun y hy he ↦ ?_
    rcases hcov hy with h | h
    · obtain ⟨d, hud, hd⟩ := mem_closure_iff.mp he U hu h
      obtain ⟨z, hz, hvz, hzd⟩ := hits d hd V hv hV
      exact hnone z hz (hzd.mem_open hu hud) hvz
    obtain ⟨d, hvd, hd⟩ := mem_closure_iff.mp he V hv h
    obtain ⟨z, hz, huz, hzd⟩ := hits d hd U hu hU
    exact hnone z hz huz (hzd.mem_open hv hvd)
  have hdown : ∀ x ∈ Y, ∀ z, x ⤳ z → z = x ∨ z ∈ closure E := by
    intro x hx z hxz
    by_cases hd : z ∈ D
    · exact Or.inr (subset_closure ⟨hd, x, hx, hxz⟩)
    exact Or.inl (equal_of_specializes ht (hY hx) hd hxz).symm
  refine ⟨p, fun q hq ↦ ?_⟩
  obtain ⟨a, ha, b, hb, hne⟩ := C.distinct q
  have hx : g a ∈ Y := mem_image_of_mem _ (C.anti hq ha)
  have hz : g b ∈ Y := mem_image_of_mem _ (C.anti hq hb)
  exact ⟨a, ha, b, hb, hx, hz, CoherentDispersion.separate hg (C.isClosed p) rfl hy hup
    isClosed_closure hav hdown hx hz hne⟩

end Conditions

/-- Under PFA and `𝔠 = ℵ₂`, a countably tight coherent compactly generated
space with a countable dispersion set is pseudoradial. -/
theorem coherent_dispersion [CompactlyGeneratedSpace X] [CountablyTightSpace X]
    [CoherentSpace X] [HasCountableDispersionSet X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : RadialMore.Pseudo X := by
  refine ⟨fun B hB ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_⟩
  by_contra hnc
  obtain ⟨C, hC⟩ := exists_conditions hPFA hg hB hnc
  obtain ⟨_, hp⟩ := C.separated_of_dispersion hg
  exact C.false_of_separated hPFA hc hg hp

end TopologyByExample.PfaPseudoradial
