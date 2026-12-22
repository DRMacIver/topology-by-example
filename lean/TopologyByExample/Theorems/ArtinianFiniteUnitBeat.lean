/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnit
public import TopologyByExample.Slices.FiniteT0.BundlePart04
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions and dismantling

A finite poset with the topology of upper sets contracts fixing a given point
exactly when one can delete beat points successively until only that point
remains. Nonempty products reflect the existence of pointed contractions at
every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample

namespace FinitePoset

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- If every beat point lies in `A`, any map homotopic to the identity
relative to `A` is the identity. -/
theorem eq_id_of_homotopicRel [Finite α] {A : Set α}
    (hcore : ∀ x : α, IsBeatPoint x → x ∈ A) {f : C(α, α)}
    (h : HomotopicRel (ContinuousMap.id α) f A) : f = ContinuousMap.id α := by
  obtain ⟨K⟩ := h
  let H := K.toHomotopy
  have hfix (t : unitInterval) (x : α) (hx : x ∈ A) : H.curry t x = x := K.eq_fst t hx
  have hmono (t : unitInterval) : Monotone (H.curry t) :=
    Topology.IsUpperSet.monotone_iff_continuous.2 (H.curry t).continuous
  have hloc (t : unitInterval) : ∀ᶠ s in 𝓝 t, ∀ x, H.curry t x ≤ H.curry s x := by
    rw [Filter.eventually_all]
    intro x
    have hc : Continuous fun s : unitInterval ↦ H (s, x) :=
      H.continuous.comp (continuous_id.prodMk continuous_const)
    have := hc.tendsto t
    rw [Topology.IsUpperSet.nhds_eq_principal_Ici (H (t, x)), Filter.tendsto_principal] at this
    exact this
  let S : Set unitInterval := {t | ∀ x, H.curry t x = x}
  have hopen : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs
    intro x
    induction x using WellFoundedGT.induction with
    | _ x ih =>
      by_contra hne
      have hle : x ≤ H.curry s x := le_trans (ht x).symm.le (hs x)
      exact hne (hfix s x (hcore x (Or.inr
        ⟨H.curry s x, lt_of_le_of_ne hle (Ne.symm hne), fun z hz ↦ (ih z hz) ▸ hmono s hz.le⟩)))
  have hclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro t ht
    filter_upwards [hloc t] with s hs hS
    apply ht
    intro x
    induction x using WellFoundedLT.induction with
    | _ x ih =>
      by_contra hne
      have hle : H.curry t x ≤ x := le_trans (hs x) (hS x).le
      exact hne (hfix t x (hcore x (Or.inl
        ⟨H.curry t x, lt_of_le_of_ne hle hne, fun z hz ↦ (ih z hz) ▸ hmono t hz.le⟩)))
  have h0 : (0 : unitInterval) ∈ S := fun x ↦ H.apply_zero x
  have hS : S = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩
  have h1 : (1 : unitInterval) ∈ S := hS ▸ mem_univ _
  exact ContinuousMap.ext fun x ↦ (H.apply_one x).symm.trans (h1 x)

/-- If the only possible beat point is the chosen basepoint, a contraction
fixing that point forces the space to be a singleton. -/
theorem subsingleton_of_pointed_contraction [Finite α] (p : α)
    (hcore : ∀ x : α, IsBeatPoint x → x = p)
    (h : HomotopicRel (ContinuousMap.id α) (ContinuousMap.const α p) {p}) : Subsingleton α := by
  have he : ∀ x : α, p = x := DFunLike.congr_fun (eq_id_of_homotopicRel hcore h)
  exact ⟨fun x y ↦ (he x).symm.trans (he y)⟩

variable [DecidableEq α]

/-- A contraction of a finite subposet fixing `p` gives a dismantling onto `p`. -/
theorem dismantles_of_pointed_contraction (s : Finset α) (p : s)
    (h : HomotopicRel (ContinuousMap.id s) (ContinuousMap.const s p) {p}) :
    Dismantles s {(p : α)} := by
  induction s using Finset.strongInduction with
  | H s ih =>
    by_cases hc : ∀ x : s, IsBeatPoint x → x = p
    · have := subsingleton_of_pointed_contraction p hc h
      have he : s = {(p : α)} := Finset.eq_singleton_iff_unique_mem.2
        ⟨p.property, fun z hz ↦ congrArg Subtype.val (Subsingleton.elim (⟨z, hz⟩ : s) p)⟩
      exact he ▸ Dismantles.refl s
    simp only [not_forall] at hc
    obtain ⟨x, hx, hne⟩ := hc
    have hb : IsBeatPointIn s (x : α) := by
      simpa only [IsBeatPoint, IsBeatPointIn, isDownBeatPoint_subtype_iff,
        isUpBeatPoint_subtype_iff] using hx
    let p' : s.erase (x : α) :=
      ⟨p, Finset.mem_erase.2 ⟨fun e ↦ hne (Subtype.ext e.symm), p.property⟩⟩
    have hd : Dismantles s (s.erase (x : α)) := .erase hb (.refl _)
    obtain ⟨r, hr, -⟩ := hd.homotopicRel
    exact .erase hb (ih _ (Finset.erase_ssubset x.property) p'
      (PointedContractions.of_retract (finsetInclusion hd.subset) r hr p' h))

/-- A finite poset contracts fixing `p` exactly when it dismantles onto `p`. -/
theorem pointed_contraction_iff_dismantles [Fintype α] (p : α) :
    HomotopicRel (ContinuousMap.id α) (ContinuousMap.const α p) {p} ↔
      Dismantles Finset.univ {p} := by
  let i : (Finset.univ : Finset α) ≃ₜ α := univHomeomorph
  constructor
  · intro h
    exact dismantles_of_pointed_contraction Finset.univ (i.symm p)
      (PointedContractions.of_retract i.toContinuousMap i.symm.toContinuousMap
        i.symm_apply_apply (i.symm p) h)
  intro hd
  obtain ⟨_, he⟩ := hd.homotopicRel_const
  exact PointedContractions.of_retract i.symm.toContinuousMap i.toContinuousMap
    i.apply_symm_apply p he

end FinitePoset

namespace PointedContractions

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pointed contractions on both factors give pointed contractions of the product. -/
theorem prod
    (hX : ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x})
    (hY : ∀ y : Y, HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y) {y}) :
    ∀ p : X × Y, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ p) {p} := by
  rintro ⟨x, y⟩
  obtain ⟨H⟩ := hX x
  obtain ⟨K⟩ := hY y
  refine ⟨⟨H.toHomotopy.prodMap K.toHomotopy, ?_⟩⟩
  intro t p hp
  rw [mem_singleton_iff] at hp
  subst p
  exact Prod.ext (H.eq_fst t (mem_singleton x)) (K.eq_fst t (mem_singleton y))

/-- A nonempty product admits pointed contractions at every point precisely
when both factors do. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    (∀ p : X × Y, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ p) {p}) ↔
      (∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) ∧
      ∀ y : Y, HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y) {y} := by
  refine ⟨?_, fun h ↦ prod h.1 h.2⟩
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨all_of_retract ((ContinuousMap.id X).prodMk (ContinuousMap.const X y))
      ContinuousMap.fst (fun _ ↦ rfl) h,
    all_of_retract ((ContinuousMap.const Y x).prodMk (ContinuousMap.id Y))
      ContinuousMap.snd (fun _ ↦ rfl) h⟩

end PointedContractions

end TopologyByExample
