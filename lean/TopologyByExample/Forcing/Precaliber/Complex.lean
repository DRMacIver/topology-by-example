/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer021
public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Examples.BucketDGCH
import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Homogeneous sets for complexes of finite sets in a transitive model

Let `M` be a transitive model satisfying the small precaliber principle, and let `E ∈ M` be
uncountable and of size at most `ℵ₁` in `M`. Consider a definable property of the finite subsets
of `E` which passes to subsets, holds for singletons, and is such that every uncountable family
of good sets contains two different sets whose union is XX

The good sets containing a suitable good set `F₀` form a ccc poset. The set `F₀` is chosen
such that every good set above it can be extended by uncountably many single points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The poset of the good finite subsets of `E` containing `F₀`, larger sets being stronger. -/
noncomputable def goodPoset {E F₀ : ZFSet.{u}} {Good : ZFSet.{u} → Prop} (hE : E ∈ M)
    (hG : Definable1 M Good) (hF₀ : F₀ ∈ b3FinSubsetsIn M E) (h₀ : Good F₀) : ForcingPoset M where
  P := ZFSet.sep (fun F ↦ Good F ∧ F₀ ⊆ F) (b3FinSubsetsIn M E)
  le := ZFSet.pairSep (fun G F ↦ F ⊆ G) (ZFSet.sep (fun F ↦ Good F ∧ F₀ ⊆ F) (b3FinSubsetsIn M E))
    (ZFSet.sep (fun F ↦ Good F ∧ F₀ ⊆ F) (b3FinSubsetsIn M E))
  one := F₀
  P_mem := by
    have h := trans (b3FinSubsetsIn_mem hE) hF₀
    exact sep_mem_of_definable (by tvdef [hG]) (b3FinSubsetsIn_mem hE)
  le_mem := by
    have h := trans (b3FinSubsetsIn_mem hE) hF₀
    have hP := sep_mem_of_definable (P := fun F ↦ Good F ∧ F₀ ⊆ F) (by tvdef [hG])
      (b3FinSubsetsIn_mem hE)
    exact pairSep_mem (by tvdef) hP hP
  one_mem := trans (b3FinSubsetsIn_mem hE) hF₀
  one_mem_P := ZFSet.mem_sep.mpr ⟨hF₀, h₀, fun _ h ↦ h⟩
  le_subset z hz := by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl p hp := ZFSet.mem_pairSep.mpr ⟨p, hp, p, hp, rfl, fun _ h ↦ h⟩
  le_trans p q r h1 h2 := by
    obtain ⟨p', hp, q', -, he, h1⟩ := ZFSet.mem_pairSep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q', -, r', hr, he, h2⟩ := ZFSet.mem_pairSep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hr, rfl, fun _ h ↦ h1 (h2 h)⟩
  le_one p hp := ZFSet.mem_pairSep.mpr ⟨p, hp, F₀, ZFSet.mem_sep.mpr ⟨hF₀, h₀, fun _ h ↦ h⟩, rfl,
    (ZFSet.mem_sep.mp hp).2.2⟩

section

variable {E F₀ : ZFSet.{u}} {Good : ZFSet.{u} → Prop} {hE : E ∈ M}
    {hG : Definable1 M Good} {hF₀ : F₀ ∈ b3FinSubsetsIn M E} {h₀ : Good F₀}

theorem mem_goodPoset {F : ZFSet.{u}} : F ∈ (goodPoset hE hG hF₀ h₀).P ↔
    F ∈ b3FinSubsetsIn M E ∧ Good F ∧ F₀ ⊆ F := by
  simp only [goodPoset, ZFSet.mem_sep]

theorem goodPoset_le {F G : ZFSet.{u}} : (goodPoset hE hG hF₀ h₀).Le G F ↔
    G ∈ (goodPoset hE hG hF₀ h₀).P ∧ F ∈ (goodPoset hE hG hF₀ h₀).P ∧ F ⊆ G := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦ ⟨_, h1, _, h2, rfl, h3⟩⟩
  rintro ⟨_, h1, _, h2, he, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h1, h2, h3⟩

theorem union_mem_fin (hE : E ∈ M) {F G : ZFSet.{u}} (hF : F ∈ b3FinSubsetsIn M E)
    (hG : G ∈ b3FinSubsetsIn M E) : F ∪ G ∈ b3FinSubsetsIn M E := by
  obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hE).mp hF
  obtain ⟨h4, h5, h6⟩ := (mem_b3FinSubsetsIn hE).mp hG
  exact (mem_b3FinSubsetsIn hE).mpr ⟨union_mem h1 h4, fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ h2 h) (fun h ↦ h5 h), isFiniteIn_union h1 h4 h3 h6⟩

theorem insert_mem_fin (hE : E ∈ M) {x F : ZFSet.{u}} (hx : x ∈ E)
    (hF : F ∈ b3FinSubsetsIn M E) : insert x F ∈ b3FinSubsetsIn M E := by
  obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hE).mp hF
  refine (mem_b3FinSubsetsIn hE).mpr ⟨insert_mem (trans hE hx) h1, fun z hz ↦ ?_,
    isFiniteIn_insert (trans hE hx) h1 h3⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [hx, h2 hz]

theorem empty_mem_fin (hE : E ∈ M) : ∅ ∈ b3FinSubsetsIn M E :=
  (mem_b3FinSubsetsIn hE).mpr ⟨empty_mem M, ZFSet.empty_subset E, isFiniteIn_empty⟩

/-- Two conditions are compatible if and only if their union is good. -/
theorem goodPoset_compat (mono : ∀ F ∈ b3FinSubsetsIn M E, ∀ G ∈ b3FinSubsetsIn M E, F ⊆ G →
      Good G → Good F) {F G : ZFSet.{u}} (hF : F ∈ (goodPoset hE hG hF₀ h₀).P)
    (hG' : G ∈ (goodPoset hE hG hF₀ h₀).P) :
    (goodPoset hE hG hF₀ h₀).Compat F G ↔ Good (F ∪ G) := by
  have hu := union_mem_fin hE (mem_goodPoset.mp hF).1 (mem_goodPoset.mp hG').1
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    refine mono _ hu r (mem_goodPoset.mp hr).1 (fun z hz ↦ ?_) (mem_goodPoset.mp hr).2.1
    exact (ZFSet.mem_union.mp hz).elim (fun h ↦ (goodPoset_le.mp h1).2.2 h)
      (fun h ↦ (goodPoset_le.mp h2).2.2 h)
  · intro h
    have hm : F ∪ G ∈ (goodPoset hE hG hF₀ h₀).P := mem_goodPoset.mpr ⟨hu, h,
      fun z hz ↦ ZFSet.mem_union.mpr (.inl ((mem_goodPoset.mp hF).2.2 hz))⟩
    exact ⟨_, hm, goodPoset_le.mpr ⟨hm, hF, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
      goodPoset_le.mpr ⟨hm, hG', fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩

end

/-- The small precaliber principle gives uncountable homogeneous sets for complexes of finite
sets. -/
theorem exists_homogeneous_of_smallPrecaliberIn (hM : SmallPrecaliberIn M) {E : ZFSet.{u}}
    (hE : E ∈ M) (hEu : ¬ IsCountableIn M E) (hEi : HasInjectionIn M E (aleph1In M))
    {Good : ZFSet.{u} → Prop} (hG : Definable1 M Good)
    (mono : ∀ F ∈ b3FinSubsetsIn M E, ∀ G ∈ b3FinSubsetsIn M E, F ⊆ G → Good G → Good F)
    (single : ∀ x ∈ E, Good {x})
    (ccc : ∀ 𝒜 ∈ M, 𝒜 ⊆ b3FinSubsetsIn M E → (∀ F ∈ 𝒜, Good F) → ¬ IsCountableIn M 𝒜 →
      ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧ Good (F ∪ G)) :
    ∃ X ∈ M, X ⊆ E ∧ ¬ IsCountableIn M X ∧ ∀ F ∈ b3FinSubsetsIn M E, F ⊆ X → Good F := by
  have hFin := b3FinSubsetsIn_mem hE
  obtain ⟨x₀, hx₀⟩ : ∃ x, x ∈ E := by
    by_contra! h
    exact hEu ((ZFSet.eq_empty E).mpr h ▸
      isCountableIn_of_isFiniteIn (empty_mem M) isFiniteIn_empty)
  have sing (x : ZFSet.{u}) (hx : x ∈ E) : ({x} : ZFSet.{u}) ∈ b3FinSubsetsIn M E := by
    have := insert_mem_fin hE hx (empty_mem_fin hE)
    have he : insert x (∅ : ZFSet.{u}) = {x} := ZFSet.ext fun z ↦ by simp
    rwa [he] at this
  have good₀ : Good ∅ := mono _ (empty_mem_fin hE) _ (sing x₀ hx₀) (ZFSet.empty_subset _)
    (single x₀ hx₀)
  -- all posets of good sets are ccc
  have hccc (F₀ : ZFSet.{u}) (hF₀ : F₀ ∈ b3FinSubsetsIn M E) (h₀ : Good F₀) :
      HasCCC M (goodPoset hE hG hF₀ h₀) := by
    intro A hA hanti
    by_contra hAu
    obtain ⟨F, hF, G, hG', hne, h⟩ := ccc A hA (fun F hF ↦ (mem_goodPoset.mp (hanti.1 hF)).1)
      (fun F hF ↦ (mem_goodPoset.mp (hanti.1 hF)).2.1) hAu
    exact hanti.2 F hF G hG' hne ((goodPoset_compat mono (hanti.1 hF) (hanti.1 hG')).mpr h)
  let Ext (p x : ZFSet.{u}) : Prop := Good (insert x p)
  have hExt : Definable2 M Ext := by tvdef [hG]
  -- the base
  obtain ⟨F₀, hF₀, h₀, hbase⟩ : ∃ F₀ ∈ b3FinSubsetsIn M E, Good F₀ ∧ ∀ p ∈ b3FinSubsetsIn M E,
      Good p → F₀ ⊆ p → ¬ IsCountableIn M (ZFSet.sep (Ext p) E) := by
    by_contra! hno
    let Q := goodPoset hE hG (empty_mem_fin hE) good₀
    let Few (p : ZFSet.{u}) : Prop := ∃ B ∈ M, IsCountableIn M B ∧ ∀ x ∈ E, Ext p x → x ∈ B
    have hFew : Definable1 M Few := by tvdef [hExt]
    let S := ZFSet.sep Few Q.P
    have hS : S ∈ M := sep_mem_of_definable hFew Q.P_mem
    obtain ⟨A, hA, hAS, hAa, hAm⟩ := exists_maximal_antichain_in_subset Q hS ZFSet.sep_subset
    have hAP : A ⊆ Q.P := fun p hp ↦ ZFSet.sep_subset (hAS hp)
    have hcov : IsCountableIn M (ZFSet.sep (fun x ↦ ∃ p ∈ A, Ext p x) E) := by
      refine isCountableIn_biUnion hA hE (hccc ∅ (empty_mem_fin hE) good₀ A hA hAa) hExt
        fun p hp ↦ ?_
      obtain ⟨B, hB, hBc, h⟩ := (ZFSet.mem_sep.mp (hAS hp)).2
      exact isCountableIn_of_subset (sep_mem₂ hExt hE (trans hA hp)) hB
        (fun x hx ↦ h x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2) hBc
    refine hEu ?_
    have he : ZFSet.sep (fun x ↦ ∃ p ∈ A, Ext p x) E = E := by
      ext x
      refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun hx ↦ ZFSet.mem_sep.mpr ⟨hx, ?_⟩⟩
      obtain ⟨p, hp, hpg, hxp, hpc⟩ := hno _ (sing x hx) (single x hx)
      have hpP : p ∈ Q.P := mem_goodPoset.mpr ⟨hp, hpg, ZFSet.empty_subset p⟩
      obtain ⟨q, hq, r, hr, hrp, hrq⟩ := hAm p (ZFSet.mem_sep.mpr ⟨hpP, _,
        sep_mem₂ hExt hE (trans hFin hp), hpc, fun x hx h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩)
      refine ⟨q, hq, mono _ (insert_mem_fin hE hx (mem_goodPoset.mp (hAP hq)).1) r
        (mem_goodPoset.mp hr).1 (fun z hz ↦ ?_) (mem_goodPoset.mp hr).2.1⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact (goodPoset_le.mp hrp).2.2 (hxp (ZFSet.mem_singleton.mpr rfl))
      · exact (goodPoset_le.mp hrq).2.2 hz
    exact he ▸ hcov
  have hF₀M := trans hFin hF₀
  let P := goodPoset hE hG hF₀ h₀
  have hinj : HasInjectionIn M P.P (aleph1In M) :=
    hasInjectionIn_trans P.P_mem hFin aleph1In_mem
      (hasInjectionIn_of_subset P.P_mem fun p hp ↦ (mem_goodPoset.mp hp).1)
      (b3_hasInjectionIn_finSubsetsIn hE aleph1In_mem isCardinalIn_aleph1In
        omega_subset_aleph1In hEi)
  let A := ZFSet.sep (fun a ↦ ∃ x ∈ E, a = insert x F₀) P.P
  have hA : A ∈ M := sep_mem_of_definable (by tvdef) P.P_mem
  have hone (x : ZFSet.{u}) (hx : x ∈ E) (p : ZFSet.{u}) (hp : p ∈ P.P) (h : Ext p x) :
      insert x F₀ ∈ A := by
    obtain ⟨hp1, hp2, hp3⟩ := mem_goodPoset.mp hp
    refine ZFSet.mem_sep.mpr ⟨mem_goodPoset.mpr ⟨insert_mem_fin hE hx hF₀, ?_,
      fun z hz ↦ ZFSet.mem_insert_iff.mpr (.inr hz)⟩, x, hx, rfl⟩
    refine mono _ (insert_mem_fin hE hx hF₀) _ (insert_mem_fin hE hx hp1) (fun z hz ↦ ?_) h
    exact ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp hz).imp id fun h ↦ hp3 h)
  obtain ⟨H, hH, hHP, -, -, hdir, Z, hZ, hZA, hZH, hZu⟩ := hM P (hccc F₀ hF₀ h₀) hinj (by
    intro p hp q hq hpq
    have h := (goodPoset_compat mono hp hq).mp hpq
    have hm : p ∪ q ∈ P.P := mem_goodPoset.mpr ⟨union_mem_fin hE (mem_goodPoset.mp hp).1
      (mem_goodPoset.mp hq).1, h, fun z hz ↦ ZFSet.mem_union.mpr
        (.inl ((mem_goodPoset.mp hp).2.2 hz))⟩
    refine ⟨_, hm, goodPoset_le.mpr ⟨hm, hp, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
      goodPoset_le.mpr ⟨hm, hq, fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩, fun s hs h1 h2 ↦
        goodPoset_le.mpr ⟨hs, hm, fun z hz ↦ ?_⟩⟩
    exact (ZFSet.mem_union.mp hz).elim (fun h ↦ (goodPoset_le.mp h1).2.2 h)
      fun h ↦ (goodPoset_le.mp h2).2.2 h) A hA ZFSet.sep_subset (by
    intro p hp Z hZ hZA hZc
    by_contra! hno
    obtain ⟨hp1, hp2, hp3⟩ := mem_goodPoset.mp hp
    refine hbase p hp1 hp2 hp3 ?_
    have hU : ZFSet.sUnion Z ∈ M := sUnion_mem hZ
    refine isCountableIn_of_subset (sep_mem₂ hExt hE (trans hFin hp1)) hU (fun x hx ↦ ?_)
      (isCountableIn_sUnion_of_isCountableIn hZ hZc fun a ha ↦ ?_)
    · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
      have ha := hone x hx p hp h
      refine ZFSet.mem_sUnion.mpr ⟨insert x F₀, ?_, ZFSet.mem_insert_iff.mpr (.inl rfl)⟩
      by_contra hZ'
      refine hno _ ha hZ' ((goodPoset_compat mono (ZFSet.mem_sep.mp ha).1 hp).mpr ?_)
      convert h using 1
      ext z
      simp only [ZFSet.mem_union, ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ h.elim (fun h ↦ h.imp id fun h ↦ hp3 h) .inr, fun h ↦ h.elim
        (fun h ↦ .inl (.inl h)) .inr⟩
    · obtain ⟨h1, -, h2⟩ := (mem_b3FinSubsetsIn hE).mp
        (mem_goodPoset.mp (ZFSet.mem_sep.mp (hZA ha)).1).1
      exact isCountableIn_of_isFiniteIn h1 h2)
  let X := ZFSet.sep (fun x ↦ insert x F₀ ∈ Z) E
  have hX : X ∈ M := sep_mem_of_definable (by tvdef) hE
  refine ⟨X, hX, ZFSet.sep_subset, fun hXc ↦ hZu ?_, fun F hF hFX ↦ ?_⟩
  · refine isCountableIn_of_cover (R := fun x a ↦ a = insert x F₀) hX hZ hXc (by tvdef)
      (fun x hx ↦ ?_) fun a ha ↦ ?_
    · have hxM := trans hX hx
      refine isCountableIn_of_finite (sep_mem₂ (R := fun x a ↦ a = insert x F₀) (by tvdef) hZ hxM)
        ((Set.finite_singleton (insert x F₀)).subset fun a ha ↦ (ZFSet.mem_sep.mp ha).2)
    · obtain ⟨-, x, hx, rfl⟩ := ZFSet.mem_sep.mp (hZA ha)
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, ha⟩, rfl⟩
  · have hFf := CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hE).mp hF).2.2
    have key : ∀ T : Finset ZFSet.{u}, (∀ x ∈ T, x ∈ X) → ∃ h ∈ H, ∀ x ∈ T, x ∈ h := by
      classical
      intro T
      induction T using Finset.induction_on with
      | empty =>
        intro _
        obtain ⟨a, ha⟩ : ∃ a, a ∈ Z := by
          by_contra! h
          exact hZu ((ZFSet.eq_empty Z).mpr h ▸
            isCountableIn_of_isFiniteIn (empty_mem M) isFiniteIn_empty)
        exact ⟨a, hZH ha, by simp⟩
      | insert x T _ ih =>
        intro hT
        obtain ⟨h, hh, hT'⟩ := ih fun y hy ↦ hT y (Finset.mem_insert_of_mem hy)
        obtain ⟨r, hr, h1, h2⟩ := hdir h hh _
          (hZH (ZFSet.mem_sep.mp (hT x (Finset.mem_insert_self x T))).2)
        refine ⟨r, hr, fun y hy ↦ ?_⟩
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact (goodPoset_le.mp h2).2.2 (ZFSet.mem_insert_iff.mpr (.inl rfl))
        · exact (goodPoset_le.mp h1).2.2 (hT' y hy)
    obtain ⟨h, hh, hT⟩ := key hFf.toFinset fun x hx ↦ hFX (hFf.mem_toFinset.mp hx)
    exact mono F hF h (mem_goodPoset.mp (hHP hh)).1 (fun x hx ↦ hT x (hFf.mem_toFinset.mpr hx))
      (mem_goodPoset.mp (hHP hh)).2.1

/-- In `M` there is a ccc complex: a family `𝒞` of finite subsets of an uncountable set `E`,
closed under subsets and containing the singletons, such that every uncountable part of `𝒞` has
two different members with union in `𝒞`, but every subset of `E` with all its finite subsets in
`𝒞` is countable. -/
def ExistsCccComplexIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ E ∈ M, ∃ 𝒞 ∈ M, ¬ IsCountableIn M E ∧ 𝒞 ⊆ b3FinSubsetsIn M E ∧
    (∀ F ∈ b3FinSubsetsIn M E, ∀ G ∈ 𝒞, F ⊆ G → F ∈ 𝒞) ∧ (∀ x ∈ E, {x} ∈ 𝒞) ∧
    (∀ 𝒜 ∈ M, 𝒜 ⊆ 𝒞 → ¬ IsCountableIn M 𝒜 → ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧ F ∪ G ∈ 𝒞) ∧
    ∀ X ∈ M, X ⊆ E → (∀ F ∈ b3FinSubsetsIn M E, F ⊆ X → F ∈ 𝒞) → IsCountableIn M X

/-- If `M` has no ccc complex, a definable property of finite sets with the properties of a
complex has an uncountable homogeneous set. -/
theorem exists_homogeneous (hM : ¬ ExistsCccComplexIn M) {E : ZFSet.{u}} (hE : E ∈ M)
    (hEu : ¬ IsCountableIn M E) {Good : ZFSet.{u} → Prop} (hG : Definable1 M Good)
    (mono : ∀ F ∈ b3FinSubsetsIn M E, ∀ G ∈ b3FinSubsetsIn M E, F ⊆ G → Good G → Good F)
    (single : ∀ x ∈ E, Good {x})
    (ccc : ∀ 𝒜 ∈ M, 𝒜 ⊆ b3FinSubsetsIn M E → (∀ F ∈ 𝒜, Good F) → ¬ IsCountableIn M 𝒜 →
      ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧ Good (F ∪ G)) :
    ∃ X ∈ M, X ⊆ E ∧ ¬ IsCountableIn M X ∧ ∀ F ∈ b3FinSubsetsIn M E, F ⊆ X → Good F := by
  by_contra! hno
  have hFin := b3FinSubsetsIn_mem hE
  refine hM ⟨E, hE, ZFSet.sep Good (b3FinSubsetsIn M E), sep_mem_of_definable hG hFin, hEu,
    ZFSet.sep_subset, fun F hF G hG hFG ↦ ?_, fun x hx ↦ ?_, fun 𝒜 h𝒜 h𝒜C h𝒜u ↦ ?_,
    fun X hX hXE h ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hG
    exact ZFSet.mem_sep.mpr ⟨hF, mono F hF G h1 hFG h2⟩
  · have := insert_mem_fin hE hx (empty_mem_fin hE)
    have he : insert x (∅ : ZFSet.{u}) = {x} := ZFSet.ext fun z ↦ by simp
    exact ZFSet.mem_sep.mpr ⟨he ▸ this, single x hx⟩
  · have h1 : 𝒜 ⊆ b3FinSubsetsIn M E := fun F hF ↦ (ZFSet.mem_sep.mp (h𝒜C hF)).1
    obtain ⟨F, hF, G, hG, hne, h⟩ := ccc 𝒜 h𝒜 h1 (fun F hF ↦ (ZFSet.mem_sep.mp (h𝒜C hF)).2) h𝒜u
    exact ⟨F, hF, G, hG, hne, ZFSet.mem_sep.mpr ⟨union_mem_fin hE (h1 hF) (h1 hG), h⟩⟩
  · by_contra hXu
    obtain ⟨F, hF, hFX, hFG⟩ := hno X hX hXE hXu
    exact hFG (ZFSet.mem_sep.mp (h F hF hFX)).2

/-- The small precaliber principle excludes ccc complexes. -/
theorem not_existsCccComplexIn_of_smallPrecaliberIn (hM : SmallPrecaliberIn M) :
    ¬ ExistsCccComplexIn M := by
  rintro ⟨E, hE, 𝒞, h𝒞, hEu, h𝒞E, mono, single, ccc, hom⟩
  obtain ⟨f, hf, hff, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hE hEu
  have hfn := isFunction_of_isFunc hff
  let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M, ZFSet.pair ξ x ∈ f) E
  have hD : D ∈ M := sep_mem_of_definable (by tvdef) hE
  have hDE : D ⊆ E := ZFSet.sep_subset
  have hfD : IsInjection (aleph1In M) D f := by
    refine ⟨⟨fun z hz ↦ ?_, hff.2⟩, fun x hx y hy z hz ↦ hi x hx y hy z (hDE hz)⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_sep.mpr ⟨hy, x, hx, hz⟩⟩
  have hDu : ¬ IsCountableIn M D := fun h ↦ not_isCountableIn_aleph1In
    (isCountableIn_of_hasInjectionIn aleph1In_mem hD ⟨f, hf, hfD⟩ h)
  have hDi : HasInjectionIn M D (aleph1In M) := hasInjectionIn_of_hasSurjectionIn hD aleph1In_mem
    ⟨f, hf, hfD.1, fun x hx ↦ (ZFSet.mem_sep.mp hx).2⟩
  have hfin {F : ZFSet.{u}} (hF : F ∈ b3FinSubsetsIn M D) : F ∈ b3FinSubsetsIn M E := by
    obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hD).mp hF
    exact (mem_b3FinSubsetsIn hE).mpr ⟨h1, fun x hx ↦ hDE (h2 hx), h3⟩
  obtain ⟨X, hX, hXD, hXu, h⟩ := exists_homogeneous_of_smallPrecaliberIn hM hD hDu hDi
    (Good := (· ∈ 𝒞)) (by tvdef) (fun F hF G _ hFG h ↦ mono F (hfin hF) G h hFG)
    (fun x hx ↦ single x (hDE hx)) fun 𝒜 h𝒜 _ h𝒜C h𝒜u ↦ ccc 𝒜 h𝒜 (fun F hF ↦ h𝒜C F hF) h𝒜u
  refine hXu (hom X hX (fun x hx ↦ hDE (hXD hx)) fun F hF hFX ↦ h F ?_ hFX)
  obtain ⟨h1, -, h3⟩ := (mem_b3FinSubsetsIn hE).mp hF
  exact (mem_b3FinSubsetsIn hD).mpr ⟨h1, fun x hx ↦ hXD (hFX hx), h3⟩

end TopologyByExample.CccPrecaliber
