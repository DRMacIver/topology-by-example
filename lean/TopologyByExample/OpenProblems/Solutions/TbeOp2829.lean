/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Refinement
public import TopologyByExample.OpenProblems.Solutions.Wallace.FullTopologyMain

/-!
# Free countably compact abelian groups

We answer both existence questions in W. W. Comfort, *Problems on Topological
Groups and Other Homogeneous Spaces*, in *Open Problems in Topology* (1990),
Question 1B.8, p. 325.

Take an infinite torsion-free countably compact Hausdorff abelian group H without
nontrivial convergent sequences. The formal construction of Fraga and Rodrigues
(arXiv:2608.17317) supplies H. We use the independent family in H from the
formalization of Tomita's construction (Topology Appl. 259 (2019), Theorem 10)
in `TbeOp0051.Refinement`. Its generators include many cluster points of every
injective sequence in their span. Thus the span remains countably compact after
deleting any one generator.

A constant map to a fixed generator extends into each of the subgroups retaining
that generator. Uniqueness in H forces the extension to take values in their
intersection, the cyclic subgroup on that generator. For a nonempty source the
image is infinite, contradicting the cardinal bound for infinite countably compact
subspaces of H.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2829

open Opit1GeneralContinuaAlgCp Tomita

section

variable {H : Type} [AddCommGroup H] [TopologicalSpace H] [IsTopologicalAddGroup H]
  [T2Space H] [CountablyCompactSpace H] [Infinite H]
  (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
  (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)

/-- Removing fewer than continuum many generators still leaves a countably compact span. -/
private theorem countablyCompact_span (I : Set Idx) (hI : #(Iᶜ : Set Idx) < 𝔠) :
    CountablyCompactSpace ((supported I).map (iota hconv htf).toAddMonoidHom) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr ?_
  intro B hB hinf
  let u := hinf.natEmbedding B
  have hpre (n : ℕ) : ∃ v : Free, v ∈ supported I ∧ iota hconv htf v = (u n).val :=
    AddSubgroup.mem_map.mp (hB (u n).property)
  choose v _ hv using hpre
  have hv' : Function.Injective v := fun i j e =>
    u.injective (Subtype.ext (by rw [← hv i, ← hv j, e]))
  obtain ⟨ρ, hρ, he⟩ := exists_task_eq ⟨v, hv'⟩
    ((Cardinal.mk_preimage_of_injective genIdx Iᶜ genIdx_injective).trans_lt hI)
  refine ⟨gen hconv htf (genIdx ρ), AddSubgroup.mem_map.mpr ?_, accPt_iff_nhds.mpr ?_⟩
  · refine ⟨Finsupp.single (genIdx ρ) 1, mem_supported.mpr ?_, ?_⟩
    · intro t ht
      rw [Finset.mem_singleton.mp (Finsupp.support_single_subset ht)]
      exact not_not.mp hρ
    · change iota hconv htf _ = _
      simp [iota]
  · intro U hU
    have hmem := mapClusterPt_iff_frequently.mp (mapClusterPt_task hconv htf he) U hU
    have hne := ((iota_injective hconv htf).comp hv').tendsto_cofinite.eventually
      (eventually_cofinite_ne (gen hconv htf (genIdx ρ)))
    rw [Nat.cofinite_eq_atTop] at hne
    obtain ⟨n, hn, hneq⟩ := (hmem.and_eventually hne).exists
    exact ⟨iota hconv htf (v n), ⟨hn, hv n ▸ (u n).property⟩, hneq⟩

/-- The only elements in every span retaining the chosen index are supported there. -/
private theorem mem_singleton_span (b : Idx) (y : H)
    (hy : ∀ I : Set Idx, #(Iᶜ : Set Idx) < 𝔠 → b ∈ I →
      y ∈ (supported I).map (iota hconv htf).toAddMonoidHom) :
    y ∈ (supported {b}).map (iota hconv htf).toAddMonoidHom := by
  obtain ⟨v, _, rfl⟩ := AddSubgroup.mem_map.mp
    (hy univ (by simp [Cardinal.continuum_pos]) (mem_univ _))
  refine AddSubgroup.mem_map.mpr ⟨v, mem_supported.mpr ?_, rfl⟩
  intro t ht
  by_contra htb
  have hsmall : #(({t}ᶜ)ᶜ : Set Idx) < 𝔠 := by
    rw [compl_compl, Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  obtain ⟨w, hw, he⟩ := AddSubgroup.mem_map.mp
    (hy {t}ᶜ hsmall (show b ≠ t from Ne.symm htb))
  have : w = v := iota_injective hconv htf he
  subst w
  exact mem_supported.mp hw ht rfl

include hconv htf in
/-- A free group over a nonempty space would map onto an infinite cyclic subgroup of H. -/
private theorem no_free (X : Type) [TopologicalSpace X] [Nonempty X]
    {G : Type} [CommGroup G] [TopologicalSpace G] (i : X → G) (hi : IsFreeCCAGOver X G i) :
    False := by
  obtain ⟨_, _, hG, _, hfree⟩ := hi
  let b : Idx := badIdx (0, 0)
  let a := gen hconv htf b
  obtain ⟨f, ⟨hf, hfi⟩, hu⟩ := hfree (Multiplicative H) inferInstance
    (inferInstanceAs (T2Space H))
    (inferInstanceAs (CountablyCompactSpace H)) (fun _ => Multiplicative.ofAdd a) continuous_const
  let R := range (Multiplicative.toAdd ∘ f)
  have hrange : R ⊆ (supported {b}).map (iota hconv htf).toAddMonoidHom := by
    rintro _ ⟨g, rfl⟩
    apply mem_singleton_span hconv htf
    intro I hI hb
    let S := (supported I).map (iota hconv htf).toAddMonoidHom
    have ha : a ∈ S := by
      refine AddSubgroup.mem_map.mpr ⟨Finsupp.single b 1, mem_supported.mpr ?_, ?_⟩
      · intro t ht
        rwa [Finset.mem_singleton.mp (Finsupp.support_single_subset ht)]
      · change iota hconv htf _ = a
        simp [iota, a]
    obtain ⟨ψ, ⟨hψ, hψi⟩, _⟩ := hfree (Multiplicative S) inferInstance
      (inferInstanceAs (T2Space S))
      (countablyCompact_span hconv htf I hI) (fun _ => Multiplicative.ofAdd ⟨a, ha⟩)
      continuous_const
    let j : Multiplicative S →* Multiplicative H :=
      AddMonoidHom.toMultiplicative S.subtype
    have hj : Continuous j := continuous_ofAdd.comp (continuous_subtypeVal.comp continuous_toAdd)
    have he : j.comp ψ = f := hu _ ⟨hj.comp hψ, fun x => by
      rw [MonoidHom.comp_apply, hψi]
      rfl⟩
    change (f g).toAdd ∈ S
    rw [← he]
    exact (ψ g).toAdd.property
  have hsmall : #R < 𝔠 := by
    refine (Cardinal.mk_le_mk_of_subset hrange).trans_lt ?_
    rw [AddSubgroup.coe_map]
    apply Cardinal.mk_image_le.trans_lt
    apply mk_supported_lt
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  have hcc : CountablyCompactSpace R := by
    apply isCountablyCompact_iff_countablyCompactSpace.mp
    rw [show R = (Multiplicative.toAdd ∘ f) '' univ from image_univ.symm]
    exact (isCountablyCompact_univ_iff.mpr hG).image (continuous_toAdd.comp hf)
  have hseq (s : ℕ → R) (x : R) (hs : Tendsto s atTop (𝓝 x)) :
      ∀ᶠ n in atTop, s n = x :=
    (hconv _ _ (tendsto_subtype_rng.mp hs)).mono fun _ h => Subtype.ext h
  obtain ⟨x⟩ := ‹Nonempty X›
  let u : ℕ → R := fun n => ⟨(f (i x ^ n)).toAdd, mem_range_self (f := Multiplicative.toAdd ∘ f) _⟩
  have hinj : Function.Injective u := by
    intro m n he
    have hval : (f (i x ^ m)).toAdd = (f (i x ^ n)).toAdd := congrArg Subtype.val he
    rw [map_pow f, map_pow f, hfi] at hval
    have hmul : (m : ℤ) • a = (n : ℤ) • a := by
      simpa only [natCast_zsmul] using (show m • a = n • a from hval)
    have hsing : (Finsupp.single b (m : ℤ) : Free) = Finsupp.single b (n : ℤ) := by
      apply iota_injective hconv htf
      simpa only [iota, Finsupp.linearCombination_single] using hmul
    simpa using congrArg (fun v : Free => v b) hsing
  exact (continuum_le_mk_clusterPts hseq hinj).not_gt
    ((Cardinal.mk_subtype_le _).trans_lt hsmall)

end

open Wallace.TriangularPreprocess in
/-- No nonempty Tychonoff space admits a free (CCAG, CCAG)-group (TBE-OP-2829). -/
theorem not_freeSomeSpace : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupSomeSpace := by
  rintro ⟨X, _, _, _, G, _, _, i, hi⟩
  obtain ⟨t, _, _, _, _, _, _, _, hconv⟩ :=
    Wallace.continuumFreeAbelianGroup_mainTheorem_explicit
  let _ : TopologicalSpace ContinuumFreeGroup := t
  have := continuumIndex_infinite
  refine no_free hconv ?_ X i hi
  intro n v w hn he
  ext j
  have h := congrArg (fun z : ContinuumFreeGroup => z j) he
  simp only [Finsupp.smul_apply, smul_eq_mul] at h
  exact mul_left_cancel₀ hn h

/-- The universal assertion also fails, already for a singleton (TBE-OP-3261). -/
theorem not_freeAllSpaces : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupAllSpaces := by
  intro h
  exact not_freeSomeSpace ⟨Unit, inferInstance, inferInstance, inferInstance,
    h Unit inferInstance inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2829
