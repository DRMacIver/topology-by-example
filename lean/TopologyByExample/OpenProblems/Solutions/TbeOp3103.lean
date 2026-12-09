/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# TBE-OP-3103: the class of hypotopologies is not simple

A convergence `ξ : Filter X → X → Prop` is a *hypotopology* if it is centred, isotone, and
determined by the adherences of its countably complete filters
(`SpmAndArxivSurveys.IsHypotopology`). The class of hypotopologies is *simple* if it contains a
member `(Z, η)` that is initially dense: every hypotopology `ξ` is the initial convergence of the
family of all continuous maps from `ξ` to `η`. We prove that no such `(Z, η)` exists (`proved`).

This answers Problem 3 of J. Wojciechowski, *Three problems in convergence theory*,
arXiv:2110.03538, which asks whether it can be proved in ZFC that the class of hypotopologies is
not simple (only the statement of the problem and the relevant definitions were read). The
answer is due to F. Mynard and J. Wojciechowski, *When is a category of adherence-determined
convergences simple?*, arXiv:2112.11954v1 (2021, preprint), Corollary 15 (read in full). They
derive it from a characterisation of the classes of filters whose adherence-determined
convergences form a simple class (their Theorem 8), together with a lemma on the closed
unbounded filter on a regular cardinal (their Lemma 12); their Remark 14 sketches a direct proof
from that lemma, valid against any convergence `η`. Nothing here is claimed as new.

The argument below follows the direct route of their Remark 14, with the prime convergence used
in the proof of their Theorem 8 (a single non-isolated point `none`, to which exactly the
filters not meshing a fixed filter `C` converge). The following simplification is the agents'
own: in place of the closed unbounded filter we use the filter `coSmall` of sets whose
complement has cardinality at most `c` on a set of cardinality `2 ^ c`, for which the filter
required by their Lemma 12 can be taken principal (`exists_disjoint_map_eq`). As in their
Remark 14, no property of `η` is used.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3103

/-! ### The co-small filter -/

section CoSmall

variable {S : Type} {c : Cardinal}

/-- The filter of subsets of `S` whose complement has cardinality at most `c`, for an infinite
cardinal `c`. -/
def coSmall (S : Type) (c : Cardinal.{0}) (hc : ℵ₀ ≤ c) : Filter S where
  sets := {B | #(Bᶜ : Set S) ≤ c}
  univ_sets := by simp
  sets_of_superset {B B'} hB hBB' := (mk_le_mk_of_subset (compl_subset_compl.2 hBB')).trans hB
  inter_sets {B B'} hB hB' := by
    change #((B ∩ B')ᶜ : Set S) ≤ c
    rw [compl_inter]
    exact (mk_union_le _ _).trans (add_le_of_le hc hB hB')

/-- Membership in the co-small filter. -/
theorem mem_coSmall {hc : ℵ₀ ≤ c} {B : Set S} : B ∈ coSmall S c hc ↔ #(Bᶜ : Set S) ≤ c :=
  Iff.rfl

/-- The co-small filter is closed under countable intersections. -/
theorem iInter_mem_coSmall (hc : ℵ₀ ≤ c) (B : ℕ → Set S) (hB : ∀ n, B n ∈ coSmall S c hc) :
    (⋂ n, B n) ∈ coSmall S c hc := by
  rw [mem_coSmall, compl_iInter]
  refine (mk_iUnion_le _).trans ?_
  rw [mk_nat]
  calc ℵ₀ * ⨆ n, #((B n)ᶜ : Set S) ≤ c * c :=
        mul_le_mul' hc (ciSup_le' fun n => hB n)
    _ = c := mul_eq_self hc

/-- The co-small filter is proper on a set of cardinality greater than `c`. -/
theorem coSmall_neBot (hc : ℵ₀ ≤ c) (hS : c < #S) : (coSmall S c hc).NeBot := by
  refine ⟨fun h => ?_⟩
  have h' : (∅ : Set S) ∈ coSmall S c hc := empty_mem_iff_bot.2 h
  rw [mem_coSmall, compl_empty, mk_univ] at h'
  exact (lt_irrefl _ (hS.trans_le h'))

/-- The key lemma (a variant of Lemma 12 of Mynard--Wojciechowski): for every map `g` from `S`
to a set of cardinality at most `c`, some filter disjoint from the co-small filter has the same
image under `g`. -/
theorem exists_disjoint_map_eq {Z : Type} (hc : ℵ₀ ≤ c) (hZ : #Z ≤ c) (g : S → Z) :
    ∃ P : Filter S, Disjoint P (coSmall S c hc) ∧ map g P = map g (coSmall S c hc) := by
  set Z' : Set Z := {z | c < #(g ⁻¹' {z} : Set S)} with hZ'
  have hne : ∀ z ∈ Z', (g ⁻¹' {z}).Nonempty := by
    intro z hz
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have hz' : c < #(g ⁻¹' {z} : Set S) := hz
    rw [h, mk_eq_zero_iff.2 (by simp)] at hz'
    exact not_lt_zero hz'
  let σ : Z' → S := fun z => (hne z z.property).some
  have hσ : ∀ z : Z', g (σ z) = z := fun z => (hne z z.property).some_mem
  have hmap : map g (coSmall S c hc) = 𝓟 Z' := by
    ext B
    rw [mem_map, mem_coSmall, mem_principal, ← preimage_compl]
    constructor
    · intro hB z hz
      by_contra hzB
      have hsub : g ⁻¹' {z} ⊆ g ⁻¹' Bᶜ := preimage_mono (singleton_subset_iff.2 hzB)
      exact lt_irrefl _ (hz.trans_le ((mk_le_mk_of_subset hsub).trans hB))
    · intro hB
      have heq : g ⁻¹' Bᶜ = ⋃ z ∈ Bᶜ, g ⁻¹' {z} := by
        rw [← preimage_iUnion₂, biUnion_of_singleton]
      rw [heq]
      refine (mk_biUnion_le _ _).trans ?_
      calc #(Bᶜ : Set Z) * ⨆ z : (Bᶜ : Set Z), #(g ⁻¹' {z.val} : Set S) ≤ c * c := by
            refine mul_le_mul' ((mk_set_le _).trans hZ) (ciSup_le' fun z => ?_)
            exact not_lt.1 fun h => z.property (hB h)
        _ = c := mul_eq_self hc
  refine ⟨𝓟 (range σ), ?_, ?_⟩
  · rw [disjoint_principal_left, mem_coSmall, compl_compl]
    exact mk_range_le.trans ((mk_subtype_le _).trans hZ)
  · rw [hmap, map_principal, ← range_comp]
    congr 1
    ext z
    simp only [mem_range, Function.comp_apply, hσ]
    exact ⟨fun ⟨w, hw⟩ => hw ▸ w.property, fun hz => ⟨⟨z, hz⟩, rfl⟩⟩

end CoSmall

/-! ### The witness convergence -/

section Witness

variable {S : Type}

/-- The convergence on `Option S` in which every point `some t` is isolated and a filter
converges to `none` exactly when it does not mesh the image of `C`. -/
def xi (C : Filter S) (F : Filter (Option S)) : Option S → Prop
  | some t => F ≤ pure (some t)
  | none => Disjoint F (map some C)

/-- The witness convergence is a hypotopology when `C` is closed under countable
intersections. -/
theorem xi_isHypotopology (C : Filter S)
    (hC : ∀ B : ℕ → Set S, (∀ n, B n ∈ C) → (⋂ n, B n) ∈ C) : IsHypotopology (xi C) := by
  refine ⟨fun x => ?_, fun ℱ 𝒢 x h₁ h₂ => ?_, fun ℱ x h => ?_⟩
  · cases x with
    | some t => exact le_rfl
    | none =>
      change Disjoint (pure none) (map some C)
      rw [← principal_singleton, disjoint_principal_left, mem_map]
      convert univ_mem (f := C)
      ext s
      simp
  · cases x with
    | some t => exact h₁.trans h₂
    | none => exact Disjoint.mono_left h₁ h₂
  · by_contra hn
    cases x with
    | some t =>
      have hcc : ∀ B : ℕ → Set (Option S), (∀ n, B n ∈ 𝓟 {some t}ᶜ) →
          (⋂ n, B n) ∈ 𝓟 {some t}ᶜ := fun B hB =>
        mem_principal.2 (subset_iInter fun n => mem_principal.1 (hB n))
      have hmesh : (𝓟 {some t}ᶜ ⊓ ℱ).NeBot := by
        rw [neBot_iff, inf_comm, Ne, inf_principal_eq_bot, compl_compl]
        exact fun h' => hn (le_pure_iff.2 h')
      obtain ⟨U, hU, hUt⟩ := h _ hcc hmesh
      have h1 : {some t}ᶜ ∈ (U : Filter (Option S)) := le_principal_iff.1 hU
      have h2 : {some t} ∈ (U : Filter (Option S)) := le_pure_iff.1 hUt
      have := (U : Filter (Option S)).inter_mem h1 h2
      rw [compl_inter_self] at this
      exact U.neBot.ne (empty_mem_iff_bot.1 this)
    | none =>
      have hcc : ∀ B : ℕ → Set (Option S), (∀ n, B n ∈ map some C) →
          (⋂ n, B n) ∈ map some C := fun B hB => by
        rw [mem_map, preimage_iInter]
        exact hC _ fun n => hB n
      have hmesh : (map some C ⊓ ℱ).NeBot := by
        rw [neBot_iff, inf_comm, Ne, ← disjoint_iff]
        exact hn
      obtain ⟨U, hU, hUn⟩ := h _ hcc hmesh
      have hUn' : Disjoint (U : Filter (Option S)) (map some C) := hUn
      exact U.neBot.ne (disjoint_self.1 (hUn'.mono_right hU))

/-- The image of a proper filter `C` does not converge to `none`. -/
theorem not_xi_map_some (C : Filter S) [C.NeBot] : ¬ xi C (map some C) none := by
  intro h
  have h' : Disjoint (map some C) (map some C) := h
  exact (map_neBot (f := C) (m := some)).ne (disjoint_self.1 h')

end Witness

/-- **TBE-OP-3103** (Mynard--Wojciechowski, arXiv:2112.11954, Corollary 15): the class of
hypotopologies is not simple; no hypotopology is initially dense in the class of all
hypotopologies. As in their Remark 14, the proof does not use that `η` is a hypotopology. -/
theorem proved : SpmAndArxivSurveys.WojciechowskiClassOfHypotopologiesNotSimpleZfc := by
  rintro ⟨Z, η, -, h⟩
  have hc : ℵ₀ ≤ #(Z ⊕ ℕ) := aleph0_le_mk _
  have hZ : #Z ≤ #(Z ⊕ ℕ) := mk_le_of_injective Sum.inl_injective
  have hS : #(Z ⊕ ℕ) < #(Set (Z ⊕ ℕ)) := by
    rw [mk_set]
    exact cantor _
  set C := coSmall (Set (Z ⊕ ℕ)) #(Z ⊕ ℕ) hc
  have : C.NeBot := coSmall_neBot hc hS
  refine not_xi_map_some C ((h _ (xi C) (xi_isHypotopology C (iInter_mem_coSmall hc))
    (map some C) none).2 fun f hf => ?_)
  obtain ⟨P, hPC, hPmap⟩ := exists_disjoint_map_eq hc hZ (f ∘ some)
  have hconv : xi C (map some P) none := (disjoint_map (Option.some_injective _)).2 hPC
  have := hf _ _ hconv
  rwa [map_map, hPmap, ← map_map] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp3103
