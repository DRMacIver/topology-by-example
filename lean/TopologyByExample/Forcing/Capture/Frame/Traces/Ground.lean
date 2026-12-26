/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Lists

/-!
# A set of reals with the three trace properties

Merge the countably many lists into one by admitting more lists as the
allowed width grows. The resulting set of reals has the countable chain
condition modulo small sets on distinct tuples, countable witnesses in
sections and localization on each finite power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

open PartitionForcing
open Filter (atTop)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {P F Y K ρ S L : ZFSet.{u}} {r w : ℕ → ℕ}

/-- Eventual coverage is first-order in the family of words and the slalom. -/
theorem def_tracks : Definable3 V Tracks := by
  have hd : Definable3 V fun P F L ↦ ∀ t ∈ P, ∃ i ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, i ⊆ j → ZFSet.pair j (apply (apply F t) j) ∈ L := by
    zfdef [def_app, app_mem]
  refine hd.of_iff fun _ _ ↦ ⟨fun h t ht ↦ ?_, fun h t ht ↦ ?_⟩
  · obtain ⟨i, hi, h⟩ := h t ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
    exact Filter.eventually_atTop.2 ⟨k, fun n hn ↦ h _ (zfNat_mem_omega n)
      (zfNat_subset_iff.mpr hn)⟩
  obtain ⟨k, h⟩ := Filter.eventually_atTop.1 (h t ht)
  refine ⟨_, zfNat_mem_omega k, fun j hj hle ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  exact h _ (zfNat_subset_iff.mp hle)

/-- Merge countably many slaloms by admitting at most the first `r n`
slaloms in the `n`th position. -/
theorem merge (hy : Y ∈ V) (hk : K ∈ V) (hc : IsCountableIn V K)
    (hs : K ⊆ slaloms V Y r) (hr : Width V r ρ) (hg : Grows r)
    (h₁ : ∀ n, 1 ≤ r n) (hw : ∀ n, r n ^ 4 ≤ w n) :
    ∃ L, Slim V Y w L ∧ ∀ S ∈ K, ∀ᶠ n in atTop, slice S n ⊆ slice L n := by
  obtain ⟨E, he, hi⟩ := hc
  have hv := hr.mem
  let R j y := ∃ S ∈ K, apply E S ∈ apply ρ j ∧ ZFSet.pair j y ∈ S
  have hd : Definable2 V R := by unfold R; zfdef [def_app, app_mem]
  let L := ZFSet.pairSep R ZFSet.omega Y
  have hv (n : ℕ) : apply ρ (zfNat n) = zfNat (r n) :=
    apply_eq_of_mem (isFunction_of_isFunc hr.func) (hr.val n)
  have hK {S} (he : S ∈ K) := (mem_slaloms hy).mp (hs he)
  refine ⟨L, ⟨pairSep_mem hd omega_mem hy, Filling.pairSep_subset, fun n ↦ ?_⟩, fun S he ↦ ?_⟩
  · let A (i : ℕ) := {y | ∃ S ∈ K, apply E S = zfNat i ∧ ZFSet.pair (zfNat n) y ∈ S}
    have ha (i : ℕ) : (A i).encard ≤ r n := by
      rcases (A i).eq_empty_or_nonempty with h | ⟨_, S, hS, hiS, -⟩
      · simp [h]
      refine (Set.encard_le_encard ?_).trans ((hK hS).bound n)
      rintro y ⟨T, hT, hiT, hy⟩
      obtain rfl := hi.apply_inj hT hS (hiT.trans hiS.symm)
      exact hy
    have hsub : slice L n ⊆ ⋃ i ∈ Finset.range (r n), A i := by
      intro y hy
      obtain ⟨-, -, S, hS, hi, he⟩ := Filling.pair_mem_pairSep.mp hy
      rw [hv n] at hi
      obtain ⟨i, hi, heq⟩ := mem_zfNat_nat_iff.mp hi
      exact Set.mem_biUnion (Finset.mem_range.mpr hi) ⟨_, hS, heq, he⟩
    refine (Set.encard_le_encard hsub).trans
      ((encard_biUnion_le (Finset.range (r n)) A fun i _ ↦ ha i).trans ?_)
    rw [Finset.card_range]
    norm_cast
    rw [← sq]
    exact (Nat.pow_le_pow_right (h₁ n) (show 2 ≤ 4 by decide)).trans (hw n)
  obtain ⟨i, e⟩ := mem_omega_iff.mp (apply_mem_codomain hi.1 he)
  obtain ⟨k, h⟩ := hg (i + 1)
  refine Filter.eventually_atTop.2 ⟨k, fun n hn y hys ↦ Filling.pair_mem_pairSep.mpr
    ⟨zfNat_mem_omega n, (ZFSet.pair_mem_prod.mp ((hK he).sub hys)).2, S, he, ?_, hys⟩⟩
  rw [hv n, e]
  exact zfNat_mem_iff.mpr (h n hn)

/-- Localization in the ground model on all finite powers. -/
theorem localizes (c : Construction V) : Localizes V V c.X := by
  intro m hm w hw Y H hH F hf
  obtain ⟨r, hr, hle⟩ := hw.root
  obtain ⟨ρ, hρ⟩ := hr.code
  obtain ⟨K, hk, hs, hc, h⟩ := all_lists c hm hH hρ hr.grows hr.one F hf
  obtain ⟨L, hl, h'⟩ := merge hH.values hk hc hs hρ hr.grows hr.one hle
  refine ⟨_, hl, fun t ht ↦ ?_⟩
  obtain ⟨S, hs, hS⟩ := h t ht
  exact (h' S hs).mono fun n hn ↦
    hn (hS (graph (hf.value hH.values ht) (zfNat_mem_omega n)))

/-- The enumeration of the constructed set is a bijection onto it. -/
theorem indexed (c : Construction V) : HasBijectionIn V (aleph1In V) c.X := by
  obtain ⟨u, hu, hi, he, -⟩ := c.indexed
  have hf : ZFSet.IsFunc (aleph1In V) c.X u := codomain hi.1 fun _ h ↦
    he ▸ mem_ran.mpr ⟨_, graph hi.1 h⟩
  refine ⟨_, hu, isInjection_of_apply_inj hf fun _ h₁ _ h₂ ↦ hi.apply_inj h₁ h₂,
    hf, fun x hx ↦ ?_⟩
  obtain ⟨a, h⟩ := mem_ran.mp (show x ∈ ran u from he.symm ▸ hx)
  exact ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 h)).1, h⟩

/-- Diamond gives a set of reals of size `ℵ₁` with the three trace properties. -/
theorem exists_vertices (h : DiamondIn V) :
    ∃ X ∈ V, X ⊆ omegaFunsIn V ∧ ¬ IsCountableIn V X ∧ HasBijectionIn V (aleph1In V) X ∧
      TraceCCC V X ∧ Sections V X ∧ Localizes V V X := by
  obtain ⟨c⟩ := exists_construction h
  exact ⟨_, c.mem_X, c.reals, c.uncountable, indexed c, traceCCC c, sections c, localizes c⟩

end TopologyByExample.Forcing.CaptureTraces
