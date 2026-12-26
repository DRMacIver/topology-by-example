/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Wip.GoodnessModels3.Maximal
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Consistent requirements in a transitive model

A requirement is a set of finite sets of natural numbers. It is met by a set `A` of natural numbers
if it has members which are subsets of `A` without small elements. Requirements in a set `R` are
consistent with a family `B` in a transitive model if for finitely many of them, and for each finite
cover in the model of the intersection of finitely many members of `B`, one set of the cover meets
them all.

* `ConIn.exists_ultrafilter`: consistent requirements are met by the members of an ultrafilter in
  the model;
* `ConIn.exists_maximal`: a maximal set of indices whose requirements can be added.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting

/-- The set `A` has subsets in `S` without small elements. -/
def MeetsIn (S A : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∃ s ∈ S, ∀ n ∈ s, n ∈ A ∧ n ∉ k

/-- In each finite cover in the model of the intersection of `b` some set meets all members
of `r`. -/
def FinConIn (N : Set ZFSet.{u}) [TransitiveModel N] (b r : ZFSet.{u}) : Prop :=
  ∀ T ∈ fins (powersetIn N ZFSet.omega), (∀ n ∈ ZFSet.omega.{u}, (∀ A ∈ b, n ∈ A) →
    ∃ t ∈ T, n ∈ t) → ∃ t ∈ T, ∀ S ∈ r, MeetsIn S t

/-- The requirements in `R` are consistent with the family `B` in the model. -/
def ConIn (N : Set ZFSet.{u}) [TransitiveModel N] (B R : ZFSet.{u}) : Prop :=
  ∀ b ∈ fins (powersetIn N ZFSet.omega), b ⊆ B →
    ∀ r ∈ fins (powersetIn N (fins ZFSet.omega)), r ⊆ R → FinConIn N b r

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A B B' C F Q R R' X : ZFSet.{u}}

theorem ConIn.mono (h : ConIn N B R) (hB : B' ⊆ B) (hR : R' ⊆ R) : ConIn N B' R' :=
  fun b hb hbB r hr hrR ↦ h b hb (fun _ hx ↦ hB (hbB hx)) r hr fun _ hx ↦ hR (hrR hx)

theorem sets_mem : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem

theorem finSets_mem : fins (powersetIn N ZFSet.omega) ∈ N := fins_mem sets_mem

theorem requirements_mem : powersetIn N (fins ZFSet.omega) ∈ N :=
  powersetIn_mem (fins_mem omega_mem)

theorem finRequirements_mem : fins (powersetIn N (fins ZFSet.omega)) ∈ N :=
  fins_mem requirements_mem

theorem subset_fins {A F F' : ZFSet.{u}} (h : F ∈ fins A) (h' : F' ⊆ F) : F' ∈ fins A :=
  mem_fins.mpr ⟨fun _ hx ↦ (mem_fins.mp h).1 (h' hx),
    (mem_fins.mp h).2.subset fun _ hx ↦ h' hx⟩

/-- Consistency is definable in the model. -/
theorem definable2_conIn : Definable2 N (ConIn N) := by
  have h1 := sets_mem (N := N)
  have h2 := finSets_mem (N := N)
  have h3 := finRequirements_mem (N := N)
  unfold ConIn FinConIn MeetsIn
  tvdef

/-- **Consistent requirements are given by an ultrafilter in the model.** -/
theorem ConIn.exists_ultrafilter (hB : B ∈ N) (hBs : B ⊆ powersetIn N ZFSet.omega) (hR : R ∈ N)
    (hRs : R ⊆ powersetIn N (fins ZFSet.omega))
    (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B) (h : ConIn N B R) :
    ∃ D, IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega ∧ B ⊆ D ∧
      ∀ S ∈ R, ∀ A ∈ D, MeetsIn S A := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := sets_mem (N := N)
  have hFP := finSets_mem (N := N)
  have hFS := finRequirements_mem (N := N)
  let Fam := ZFSet.sep (fun k ↦ ConIn N (k ∪ B) R) (fins (powersetIn N ZFSet.omega))
  have hFam : Fam ∈ N := sep_mem_of_definable (by tvdef [definable2_conIn (N := N)]) hFP
  obtain ⟨D, hD, hDs, hBD, hDF, hmax⟩ := exists_maximal_finite hP hFam hB hBs fun k hk hkB ↦
    ZFSet.mem_sep.mpr ⟨hk, h.mono (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hkB ·) id)
      fun _ h ↦ h⟩
  have hcon : ConIn N D R := fun b hb hbD ↦ (ZFSet.mem_sep.mp (hDF b hb hbD)).2 b hb
    fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)
  -- a set outside the family is excluded by finitely many members
  have hout {A : ZFSet.{u}} (hA : A ∈ powersetIn N ZFSet.omega) (hAD : A ∉ D) :
      ∃ b ∈ fins (powersetIn N ZFSet.omega), b ⊆ D ∧ ∃ r ∈ fins (powersetIn N (fins ZFSet.omega)),
        r ⊆ R ∧ ∃ T ∈ fins (powersetIn N ZFSet.omega), (∀ n ∈ ZFSet.omega.{u},
          n ∈ A → (∀ A' ∈ b, n ∈ A') → ∃ t ∈ T, n ∈ t) ∧ ∀ t ∈ T, ∃ S ∈ r, ¬ MeetsIn S t := by
    obtain ⟨k, hk, hkF, hkD⟩ := hmax A hA hAD
    have h1 : ¬ ConIn N (k ∪ B) R := fun h1 ↦ hkF (ZFSet.mem_sep.mpr ⟨hk, h1⟩)
    simp only [ConIn, FinConIn] at h1
    push Not at h1
    obtain ⟨b, hb, hbk, r, hr, hrR, T, hT, h2, h3⟩ := h1
    refine ⟨ZFSet.sep (· ∈ D) b, subset_fins hb ZFSet.sep_subset, fun x hx ↦
      (ZFSet.mem_sep.mp hx).2, r, hr, hrR, T, hT, fun n hn hnA hnb ↦ h2 n hn fun A' hA' ↦ ?_, h3⟩
    rcases ZFSet.mem_union.mp (hbk hA') with h4 | h4
    · rcases hkD A' h4 with h5 | rfl
      · exact hnb A' (ZFSet.mem_sep.mpr ⟨hA', h5⟩)
      · exact hnA
    · exact hnb A' (ZFSet.mem_sep.mpr ⟨hA', hBD h4⟩)
  have hclosed {A b₀ : ZFSet.{u}} (hA : A ∈ powersetIn N ZFSet.omega)
      (hb₀ : b₀ ∈ fins (powersetIn N ZFSet.omega)) (hb₀D : b₀ ⊆ D)
      (hbA : ∀ n ∈ ZFSet.omega.{u}, (∀ A' ∈ b₀, n ∈ A') → n ∈ A) : A ∈ D := by
    by_contra hAD
    obtain ⟨b, hb, hbD, r, hr, hrR, T, hT, h2, h3⟩ := hout hA hAD
    obtain ⟨t, ht, h4⟩ := hcon (b₀ ∪ b) (union_mem_fins hb₀ hb)
      (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hb₀D ·) (hbD ·)) r hr hrR T hT fun n hn h ↦
        h2 n hn (hbA n hn fun A' h' ↦ h A' (ZFSet.mem_union.mpr (.inl h'))) fun A' h' ↦
          h A' (ZFSet.mem_union.mpr (.inr h'))
    obtain ⟨S, hS, h5⟩ := h3 t ht
    exact h5 (h4 S hS)
  have hmemP {A : ZFSet.{u}} : A ∈ powersetIn N ZFSet.omega ↔ A ∈ N ∧ A ⊆ ZFSet.omega :=
    mem_powersetIn hω
  refine ⟨D, ⟨hD, fun A hA m hm ↦ ?_, fun A hA A' hA' ↦ ?_, fun A hA A' hA' hs hAA ↦ ?_,
    fun A hA hs ↦ ?_⟩, hDs, hBD, fun S hS A hA ↦ ?_⟩
  · -- the members are infinite
    by_contra! hno
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨t, ht, -⟩ := hcon ({A} ∪ {ZFSet.omega \ zfNat (n + 1)})
      (union_mem_fins (singleton_mem_fins (hDs hA)) (singleton_mem_fins
        (hBs (hcof _ (zfNat_mem_omega _))))) (fun x hx ↦ by
          rcases ZFSet.mem_union.mp hx with h | h
          · exact ZFSet.mem_singleton.mp h ▸ hA
          · exact ZFSet.mem_singleton.mp h ▸ hBD (hcof _ (zfNat_mem_omega _)))
      ∅ empty_mem_fins (ZFSet.empty_subset _) ∅ empty_mem_fins fun j hj h ↦ by
        have h1 := h A (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl)))
        have h2 := (ZFSet.mem_sdiff.mp (h _ (ZFSet.mem_union.mpr
          (.inr (ZFSet.mem_singleton.mpr rfl))))).2
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        refine (hno _ hj (zfNat_mem_iff.mpr ?_) h1).elim
        by_contra h3
        exact h2 (zfNat_mem_iff.mpr (by omega))
    exact (ZFSet.notMem_empty _ ht).elim
  · refine hclosed (b₀ := {A} ∪ {A'}) (hmemP.mpr ⟨inter_mem (trans hD hA) (trans hD hA'),
      fun x hx ↦ (hmemP.mp (hDs hA)).2 (ZFSet.mem_inter.mp hx).1⟩) (union_mem_fins
        (singleton_mem_fins (hDs hA)) (singleton_mem_fins (hDs hA'))) (fun x hx ↦ ?_) fun n _ h ↦ ?_
    · rcases ZFSet.mem_union.mp hx with h | h
      · exact ZFSet.mem_singleton.mp h ▸ hA
      · exact ZFSet.mem_singleton.mp h ▸ hA'
    · exact ZFSet.mem_inter.mpr ⟨h _ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))),
        h _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact hclosed (hmemP.mpr ⟨hA', hs⟩) (singleton_mem_fins (hDs hA))
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hA)
      fun n _ h ↦ hAA (h _ (ZFSet.mem_singleton.mpr rfl))
  · by_contra! hno
    obtain ⟨b, hb, hbD, r, hr, hrR, T, hT, h2, h3⟩ := hout (hmemP.mpr ⟨hA, hs⟩) hno.1
    obtain ⟨b', hb', hbD', r', hr', hrR', T', hT', h2', h3'⟩ := hout (hmemP.mpr
      ⟨sdiff_mem hω hA, fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩) hno.2
    obtain ⟨t, ht, h4⟩ := hcon (b ∪ b') (union_mem_fins hb hb')
      (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hbD ·) (hbD' ·)) (r ∪ r') (union_mem_fins hr hr')
      (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hrR ·) (hrR' ·)) (T ∪ T') (union_mem_fins hT hT')
      fun n hn h ↦ by
        by_cases hnA : n ∈ A
        · obtain ⟨t, ht, hnt⟩ := h2 n hn hnA fun A' h' ↦ h A' (ZFSet.mem_union.mpr (.inl h'))
          exact ⟨t, ZFSet.mem_union.mpr (.inl ht), hnt⟩
        · obtain ⟨t, ht, hnt⟩ := h2' n hn (ZFSet.mem_sdiff.mpr ⟨hn, hnA⟩) fun A' h' ↦
            h A' (ZFSet.mem_union.mpr (.inr h'))
          exact ⟨t, ZFSet.mem_union.mpr (.inr ht), hnt⟩
    rcases ZFSet.mem_union.mp ht with ht | ht
    · obtain ⟨S, hS, h5⟩ := h3 t ht
      exact h5 (h4 S (ZFSet.mem_union.mpr (.inl hS)))
    · obtain ⟨S, hS, h5⟩ := h3' t ht
      exact h5 (h4 S (ZFSet.mem_union.mpr (.inr hS)))
  · obtain ⟨t, ht, h1⟩ := hcon {A} (singleton_mem_fins (hDs hA))
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hA) {S} (singleton_mem_fins (hRs hS))
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hS) {A} (singleton_mem_fins (hDs hA))
      fun n _ h ↦ ⟨A, ZFSet.mem_singleton.mpr rfl, h A (ZFSet.mem_singleton.mpr rfl)⟩
    exact ZFSet.mem_singleton.mp ht ▸ h1 S (ZFSet.mem_singleton.mpr rfl)

/-- The requirements in `R` and those which `Q` relates to the members of `F`. -/
noncomputable def withReqs (N : Set ZFSet.{u}) [TransitiveModel N] (R Q F : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun S ↦ S ∈ R ∨ ∃ x ∈ F, ZFSet.pair x S ∈ Q) (powersetIn N (fins ZFSet.omega))

theorem mem_withReqs {S : ZFSet.{u}} : S ∈ withReqs N R Q F ↔
    S ∈ powersetIn N (fins ZFSet.omega) ∧ (S ∈ R ∨ ∃ x ∈ F, ZFSet.pair x S ∈ Q) := ZFSet.mem_sep

theorem withReqs_mem (hR : R ∈ N) (hQ : Q ∈ N) (hF : F ∈ N) : withReqs N R Q F ∈ N :=
  sep_mem_of_definable (by tvdef) requirements_mem

/-- There is a maximal set of members of `X` whose requirements can be added. -/
theorem ConIn.exists_maximal (hB : B ∈ N) (hR : R ∈ N) (hQ : Q ∈ N) (hX : X ∈ N)
    (h : ConIn N B R) : ∃ F ∈ N, F ⊆ X ∧ ConIn N B (withReqs N R Q F) ∧
      ∀ x ∈ X, x ∉ F → ¬ ConIn N B (withReqs N R Q (insert x F)) := by
  classical
  have hS := requirements_mem (N := N)
  have hPS := powersetIn_mem hS
  have hFX : fins X ∈ N := fins_mem hX
  let Fam := ZFSet.sep (fun k ↦ ∃ y ∈ powersetIn N (powersetIn N (fins ZFSet.omega)),
    (∀ S ∈ powersetIn N (fins ZFSet.omega), S ∈ y ↔ S ∈ R ∨ ∃ x ∈ k, ZFSet.pair x S ∈ Q) ∧
      ConIn N B y) (fins X)
  have hFam : Fam ∈ N := sep_mem_of_definable (by tvdef [definable2_conIn (N := N)]) hFX
  have hm {k : ZFSet.{u}} (hk : k ∈ fins X) : k ∈ Fam ↔ ConIn N B (withReqs N R Q k) := by
    rw [ZFSet.mem_sep, and_iff_right hk]
    constructor
    · rintro ⟨y, hy, h1, h2⟩
      refine h2.mono (fun _ h ↦ h) fun S hS ↦ ?_
      obtain ⟨h3, h4⟩ := mem_withReqs.mp hS
      exact (h1 S h3).mpr h4
    · intro h2
      refine ⟨_, (mem_powersetIn hS).mpr ⟨withReqs_mem hR hQ (trans hFX hk), ZFSet.sep_subset⟩,
        fun S h3 ↦ ?_, h2⟩
      rw [mem_withReqs, and_iff_right h3]
  obtain ⟨F, hF, hFs, -, h1, h2⟩ := exists_maximal_finite hX hFam (empty_mem N)
    (ZFSet.empty_subset X) fun k hk hk0 ↦ (hm hk).mpr (h.mono (fun _ h ↦ h) fun S hS ↦
      (mem_withReqs.mp hS).2.elim id fun ⟨x, hx, _⟩ ↦ (ZFSet.notMem_empty _ (hk0 hx)).elim)
  refine ⟨F, hF, hFs, fun b hb hbB r hr hrF ↦ ?_, fun x hx hxF hcon ↦ ?_⟩
  · -- finitely many requirements come from finitely many members
    have hex (S : ZFSet.{u}) : ∃ x, S ∈ r → S ∉ R → x ∈ F ∧ ZFSet.pair x S ∈ Q := by
      by_cases hS : S ∈ r ∧ S ∉ R
      · obtain ⟨x, hx⟩ := (mem_withReqs.mp (hrF hS.1)).2.resolve_left hS.2
        exact ⟨x, fun _ _ ↦ hx⟩
      · exact ⟨∅, fun h h' ↦ (hS ⟨h, h'⟩).elim⟩
    choose g hg using hex
    have hk : ZFSet.sep (fun x ↦ ∃ S ∈ r, S ∉ R ∧ x = g S) F ∈ fins X := by
      refine mem_fins.mpr ⟨fun x hx ↦ hFs (ZFSet.mem_sep.mp hx).1,
        ((mem_fins.mp hr).2.image g).subset fun x hx ↦ ?_⟩
      obtain ⟨-, S, hS, -, rfl⟩ := ZFSet.mem_sep.mp hx
      exact ⟨S, hS, rfl⟩
    refine (hm hk).mp (h1 _ hk ZFSet.sep_subset) b hb hbB r hr fun S hS ↦ ?_
    obtain ⟨h3, h4⟩ := mem_withReqs.mp (hrF hS)
    refine mem_withReqs.mpr ⟨h3, or_iff_not_imp_left.mpr fun h5 ↦ ?_⟩
    obtain ⟨h6, h7⟩ := hg S hS h5
    exact ⟨g S, ZFSet.mem_sep.mpr ⟨h6, S, hS, h5, rfl⟩, h7⟩
  · obtain ⟨k, hk, hkF, h3⟩ := h2 x hx hxF
    refine hkF ((hm hk).mpr (hcon.mono (fun _ h ↦ h) fun S hS ↦ ?_))
    obtain ⟨h4, h5⟩ := mem_withReqs.mp hS
    refine mem_withReqs.mpr ⟨h4, h5.imp_right fun ⟨y, hy, h6⟩ ↦ ⟨y, ?_, h6⟩⟩
    rcases h3 y hy with h7 | rfl
    · exact ZFSet.mem_insert_of_mem _ h7
    · exact ZFSet.mem_insert _ _

end TopologyByExample.GoodnessModels
