/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiTwinsCompact
public import TopologyByExample.Theorems.DomainQuasiCount
public import TopologyByExample.Theorems.QuasiStrategy

/-!
# The compact zero level prevents a convergent strategy

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.QuasiTwins

variable {A : Set Label}

private def zeroLevel (A : Set Label) : Set (Space A) := {x | x.t ≤ 0}

private theorem zero_gdelta : IsGδ (zeroLevel A) := by
  have he : zeroLevel A = ⋂ n : ℕ, {x : Space A | x.t < 1 / (n + 1 : ℝ)} := by
    ext x
    rw [zeroLevel, mem_ofPred]
    refine ⟨fun hx ↦ mem_iInter.mpr fun n ↦ lt_of_le_of_lt (show x.t ≤ 0 from hx)
      (by positivity), fun hx ↦ le_of_not_gt fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt h
    exact hn.not_ge (le_of_lt (mem_iInter.mp hx n))
  rw [he]
  exact IsGδ.iInter fun _ ↦ IsOpen.isGδ (isOpen_lt _)

/-- At each distinguished label, the two possible singleton tags
give two points in the zero level. -/
private def twin (a : A) (b : Bool) : zeroLevel A :=
  ⟨⟨0, fun i ↦ {a.val i}, {(a,b)}, le_rfl, zero_lt_one,
    fun _ ↦ Finset.singleton_nonempty _, fun _ ↦ by simp [cap],
    fun p hp i ↦ by rw [mem_singleton_iff.mp hp]; exact Finset.mem_singleton_self _,
    b, fun p hp ↦ by rw [mem_singleton_iff.mp hp]⟩, (le_refl (0 : ℝ))⟩

private theorem minimal (a : A) (b : Bool) (y : zeroLevel A) (h : twin a b ⤳ y) :
    y = twin a b := by
  obtain ⟨_, hT, hR⟩ := spec.mp
    (specLE_iff_specializes.mpr (h.map continuous_subtypeVal))
  have hy : y.val.t = 0 := le_antisymm y.property y.val.low
  have he (i) : y.val.T i = {a.val i} := by
    have hc := y.val.bound i
    rw [hy] at hc
    have hcard : (y.val.T i).card ≤ 1 := by simpa [cap] using hc
    have ha := hT i (Finset.mem_singleton_self (a.val i))
    exact Finset.eq_singleton_iff_unique_mem.mpr
      ⟨ha, fun j hj ↦ Finset.card_le_one.mp hcard _ hj _ ha⟩
  refine Subtype.ext (Space.ext hy (funext he) (subset_antisymm ?_ hR))
  obtain ⟨c, hc⟩ := y.val.mono
  intro p hp
  refine mem_singleton_iff.mpr (Prod.ext (Subtype.ext (funext fun i ↦ ?_)) ?_)
  · have hm := y.val.fits _ hp i
    rw [he i] at hm
    exact Finset.mem_singleton.mp hm
  · exact (hc p hp).trans (hc _ (hR (mem_singleton _))).symm

private def split (U : Set (zeroLevel A)) : Set A :=
  {a | twin a true ∈ U ∧ twin a false ∉ U}

private def part (U : Set (zeroLevel A)) (n : ℕ) (w : (i : Fin n) → Alphabet i) : Set A :=
  {a ∈ split U | ∀ i : Fin n, a.val i.val = w i}

/-- Each distinguished pair separated by an open set is one of finitely many
such pairs in a cylinder. There are only countably many cylinders. -/
private theorem countable_split (U : Set (zeroLevel A)) (ho : IsOpen U) :
    (split U).Countable := by
  classical
  let W (n : ℕ) := {w : (i : Fin n) → Alphabet i // (part U n w).Finite}
  have he : split U ⊆ ⋃ n, ⋃ w : W n, part U n w.val := by
    intro a ha
    let x := twin a true
    obtain ⟨V, hv, hu⟩ := isOpen_induced_iff.mp ho
    have hx : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V from hu.symm ▸ ha.1
    obtain ⟨r, n, F, hr, -, hs⟩ := hv _ hx
    let w (i : Fin n) := a.val i.val
    have hw : (part U n w).Finite := by
      apply (F.finite_toSet.image Prod.fst).subset
      intro b hb
      by_contra hn
      apply hb.1.2
      rw [← hu]
      refine hs ⟨hr, fun i hi ↦ ?_, fun p hp he ↦ ?_⟩
      · change ({b.val i} : Finset (Alphabet i)) ⊆ {a.val i}
        rw [show b.val i = a.val i from hb.2 ⟨i, hi⟩]
      · exact hn ⟨p, hp, congrArg Prod.fst (show p = (b, false) from he)⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨w, hw⟩, ha, fun _ ↦ rfl⟩⟩
  exact (countable_iUnion fun n ↦ countable_iUnion fun w : W n ↦
    w.property.countable).mono he

/-- A countable family supplying a base at each minimal point of the
compact zero level would separate all the distinguished pairs. -/
theorem not_convergentlyStronglyChoquet (h : ¬A.Countable) :
    ¬ConvergentlyStronglyChoquetSpace (Space A) := by
  intro hc
  have hK : IsCompact (zeroLevel A) := compact_level zero_lt_one
  have : CompactSpace (zeroLevel A) := isCompact_iff_compactSpace.mp hK
  obtain ⟨B, hb, ho, hs⟩ :=
    (hc.isGδ zero_gdelta).basisOnCompact_of_minimal isCompact_univ
  have hcov : (univ : Set A) ⊆ ⋃ U ∈ B, split U := by
    intro a _
    let V := {x : zeroLevel A | (a, false) ∉ x.val.R}
    have hv : IsOpen V := (isOpen_omit (a, false)).preimage continuous_subtypeVal
    have hm : twin a true ∈ V := by
      change (a, false) ∉ ({(a, true)} : Set (A × Bool))
      simp
    obtain ⟨U, hu, hx, hsub⟩ := hs _ (mem_univ _) (minimal a true) V (hv.mem_nhds hm)
    exact mem_iUnion₂.mpr ⟨U, hu, hx, fun h' ↦ hsub h' (mem_singleton _)⟩
  exact h (countable_coe_iff.mp (countable_univ_iff.mp
    ((hb.biUnion fun U hu ↦ countable_split U (ho U hu)).mono hcov)))

end TopologyByExample.QuasiTwins
