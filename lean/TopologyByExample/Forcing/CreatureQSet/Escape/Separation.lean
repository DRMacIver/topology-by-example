/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Escape.Escape
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice

/-!
# Separating the points by countably many tests

Suppose that every finite set of indices can be distinguished at all
late levels by a fixed finite list of tests. A typical example is when
the points at level j begin with the first j bits of pairwise distinct
reals. In any further model and for any set of indices to code, the
finite unions of tests then provide a countable cover by classes of
promises with mutually compatible signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing TrivialInPowerRows

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {P Y a : ZFSet.{u}}

/-- On every finite set, each index is distinguished from all the others
by one test of the point at all sufficiently late levels. -/
def Separated (D : Params M) (P : ZFSet.{u}) : Prop :=
  ∀ a : ZFSet.{u}, a ⊆ aleph1In M → {x | x ∈ a}.Finite →
    ∀ α ∈ a, ∃ n ∈ ZFSet.omega, ∃ k : ℕ, ∀ j ≥ k, ∀ β ∈ a,
      ZFSet.pair n (ZFSet.pair (zfNat j) (zfNat (D.pt β j))) ∈ P ↔ α = β

private theorem exists_signs (h : D.Separated P) (ha : a ⊆ aleph1In M)
    (haf : {x | x ∈ a}.Finite) (Y : ZFSet.{u}) :
    ∃ F ∈ finSubsetsIn V ZFSet.omega, ∃ k : ℕ, ∀ j ≥ k, ∀ β ∈ a,
      (∃ n ∈ F, ZFSet.pair n (ZFSet.pair (zfNat j) (zfNat (D.pt β j))) ∈ P) ↔ β ∈ Y := by
  classical
  choose! n hn k hk using h _ ha haf
  have hf := (haf.subset (show {α | α ∈ a ∧ α ∈ Y} ⊆ {α | α ∈ a} from fun _ h ↦ h.1)).image n
  obtain ⟨F, _, hfm⟩ := finite_mem (V := V) hf (by
    rintro _ ⟨α, hα, rfl⟩
    exact trans omega_mem (hn α hα.1))
  have hF : F ∈ finSubsetsIn V ZFSet.omega := mem_finSubsetsIn_of_finite omega_mem
    (hf.subset fun _ hx ↦ (hfm _).mp hx) (fun _ hx ↦ by
      obtain ⟨α, hα, rfl⟩ := (hfm _).mp hx
      exact hn _ hα.1)
  refine ⟨F, hF, haf.toFinset.sup k, fun j hj β hβ ↦ ?_⟩
  have hv (α) (hα : α ∈ a) := hk α hα j
    ((Finset.le_sup (f := k) (haf.mem_toFinset.mpr hα)).trans hj) β hβ
  refine ⟨fun ⟨x, hx, h⟩ ↦ ?_, fun hy ↦
    ⟨n β, (hfm _).mpr ⟨β, ⟨hβ, hy⟩, rfl⟩, (hv β hβ).mpr rfl⟩⟩
  obtain ⟨α, hα, rfl⟩ := (hfm _).mp hx
  exact (hv α hα.1).mp h ▸ hα.2

private theorem exists_sections {I A : ZFSet.{u}} (hI : I ∈ V) (hc : IsCountableIn V I)
    (hA : A ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R) :
    ∃ Z ∈ V, IsCountableIn V Z ∧ ∀ i ∈ I, ∃ B ∈ Z, ∀ a, a ∈ B ↔ a ∈ A ∧ R i a := by
  obtain ⟨f, hf, hfn, he⟩ := exists_selector_of_definable hI (powersetIn_mem hA)
    (P := fun i B ↦ ∀ a ∈ A, a ∈ B ↔ R i a) (by zfdef [hr]) (fun i hi ↦ by
      have hiV := trans hI hi
      exact ⟨ZFSet.sep (R i) A, (mem_powersetIn hA).mpr
        ⟨sep_mem_of_definable (by zfdef [hr]) hA, ZFSet.sep_subset⟩, fun _ h ↦
          ZFSet.mem_sep.trans (and_iff_right h)⟩)
  refine ⟨_, ran_mem hf, isCountableIn_ran hI hc hf hfn, fun i hi ↦
    ⟨_, mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hfn)
      ((dom_eq_of_isFunc hfn).symm ▸ hi)⟩, fun a ↦ ?_⟩⟩
  have hs := ((mem_powersetIn hA).mp (apply_mem_codomain hfn hi)).2
  exact ⟨fun h ↦ ⟨hs h, (he i hi a (hs h)).mp h⟩, fun ⟨ha, h⟩ ↦ (he i hi a ha).mpr h⟩

omit [TransitiveModel V] in
private theorem small {b : ZFSet.{u}} {k : ℕ} (h : HasInjectionIn V b (zfNat k)) :
    ∃ F : Finset ZFSet.{u}, (∀ α, α ∈ F ↔ α ∈ b) ∧ F.card ≤ k := by
  have hs := size_le_of_injection h
  rw [size_zfNat] at hs
  have hf := Set.encard_ne_top_iff.mp (size_ne_top_of_le hs)
  refine ⟨hf.toFinset, fun α ↦ hf.mem_toFinset, ?_⟩
  rw [size, hf.encard_eq_coe_toFinset_card] at hs
  exact_mod_cast hs

/-- Separation by countably many ground tests gives the requisite classes
of promises for every set coded in any larger model. -/
theorem Separated.signCover (h : D.Separated P) (hP : P ∈ M) (hMV : M ⊆ V) (hY : Y ∈ V) :
    D.SignCover V Y := by
  classical
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hI := hMV (aleph1In_mem (M := M))
  have hF := finSubsetsIn_mem hω
  have hA := powersetIn_mem hI
  let R (i b : ZFSet.{u}) := ∃ F ∈ finSubsetsIn V ZFSet.omega, ∃ k ∈ ZFSet.omega,
    i = ZFSet.pair F k ∧ HasInjectionIn V b k ∧
      ∀ α ∈ b, ∀ j ∈ ZFSet.omega, k ⊆ j → ∀ x ∈ ZFSet.omega,
        ZFSet.pair α (ZFSet.pair j x) ∈ D.x →
          ((∃ n ∈ F, ZFSet.pair n (ZFSet.pair j x) ∈ P) ↔ α ∈ Y)
  have hR : Definable2 V R := by
    have hx := hMV D.family.mem
    have hP' := hMV hP
    have hi := definable_hasInjectionIn (V := V)
    unfold R
    zfdef [hi]
  obtain ⟨Z, hZ, hc, hsec⟩ := exists_sections (prod_mem hF hω)
    (isCountableIn_prod hF hω isCountableIn_finSubsetsIn_omega isCountableIn_omega) hA hR
  refine ⟨Z, hZ, hc, fun a haV ha haf ↦ ?_⟩
  obtain ⟨F, hF, l, hs⟩ := exists_signs (V := V) h ha haf Y
  let k := max l haf.toFinset.card
  obtain ⟨B, hB, he⟩ := hsec _ (ZFSet.pair_mem_prod.mpr ⟨hF, zfNat_mem_omega k⟩)
  refine ⟨B, hB, (he _).mpr ⟨(mem_powersetIn hI).mpr ⟨haV, ha⟩, _, hF, _, zfNat_mem_omega k,
    rfl, ?_, ?_⟩, 4*k, ?_⟩
  · apply (hasInjectionIn_iff_size haV (zfNat_mem k) (by rw [size_zfNat]; simp)).mpr
    rw [size, haf.encard_eq_coe_toFinset_card, size_zfNat]
    exact_mod_cast le_max_right l haf.toFinset.card
  · intro α hα j hj hkj x _ hx
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (D.pair_mem_x (ha hα)).mp hx
    exact hs j ((le_max_left _ _).trans (zfNat_subset_iff.mp hkj)) α hα
  have key (b) (hb : b ∈ B) : b ⊆ aleph1In M ∧ HasInjectionIn V b (zfNat k) ∧
      ∀ j ≥ k, ∀ α ∈ b,
        (∃ n ∈ F, ZFSet.pair n (ZFSet.pair (zfNat j) (zfNat (D.pt α j))) ∈ P) ↔ α ∈ Y := by
    obtain ⟨hb, _, _, _, _, e, hc, ht⟩ := (he b).mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    have hi := ((mem_powersetIn hI).mp hb).2
    exact ⟨hi, hc, fun j hj α hα ↦ ht _ hα _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj)
      _ (zfNat_mem_omega _) ((D.pair_mem_x (hi hα)).mpr rfl)⟩
  intro b hb c hc
  obtain ⟨hb, hb', hu⟩ := key b hb
  obtain ⟨hc, hc', hv⟩ := key c hc
  obtain ⟨A, hA, ha⟩ := small hb'
  obtain ⟨B, hB, hbc⟩ := small hc'
  refine ⟨fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hb h) (fun h ↦ hc h),
    ⟨A ∪ B, fun x ↦ by rw [Finset.mem_union, hA, hB, ZFSet.mem_union], ?_⟩, ?_⟩
  · have := Finset.card_union_le A B
    omega
  intro j hj α hα β hβ he
  have sign (α) (hα : α ∈ b ∪ c) := (ZFSet.mem_union.mp hα).elim
    (hu j (by omega) α) (hv j (by omega) α)
  rw [← sign α hα, ← sign β hβ, he]

/-- Coding along any set of levels for a separated family preserves escapes. -/
theorem Separated.keepsEscape_levels {T : ZFSet.{u}} (h : D.Separated P) (hP : P ∈ M)
    (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) : KeepsEscape V (D.poset hMV hT hY) :=
  poset_keepsEscape_levels hMV hT hY (h.signCover hP hMV hY)

/-- Full-level coding for a separated family preserves escapes. -/
theorem Separated.keepsEscape (h : D.Separated P) (hP : P ∈ M) (hMV : M ⊆ V) (hY : Y ∈ V) :
    KeepsEscape V (D.poset hMV omega_mem hY) :=
  h.keepsEscape_levels hP hMV omega_mem hY

end TopologyByExample.Forcing.CreatureQSet.Params
