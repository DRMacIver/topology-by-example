/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Poset
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Internal.Selector

/-!
# Ranks and pure decisions for trees guided by an ultrafilter

Let `B` be a set of finite sequences in the model. Close `B` under the rule that a sequence is
added if the ultrafilter contains a set of values which lead to sequences added earlier. The
closure `R` is the union of an increasing sequence of length `ω₁` of the model, so properties of
the members of `R` can be proved by induction, also outside the model. A sequence outside `R` is
the stem of a condition whose tree is disjoint from `R`.

This has two applications. First, let `A` be a predense set of the poset. Every stem has a rank for
the set of the stems of conditions below members of `A`. If the ultrafilter is extended to one of a
larger model, then every condition of the new poset can descend along these ranks. So `A` is
predense in the new poset. Secondly, if a dense set of conditions decides which of finitely many
cases holds, then each stem has a condition which decides it, and all conditions with this stem give
the same answer. The answer at a stem is the limit of the answers at its immediate successors.

The arguments follow notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A B R U W i m s t k p q φ ψ χ : ZFSet.{u}}

/-! ### The closure -/

/-- The set `R` arises from `B` by adding sequences with a large set of successors in `R`. -/
structure IsClosure (N : Set ZFSet.{u}) (U B R : ZFSet.{u}) : Prop where
  mem : R ∈ N
  sub : R ⊆ FS.{u}
  base : B ⊆ R
  step : ∀ s ∈ FS.{u}, ∀ D ∈ U, (∀ k ∈ D, snoc s k ∈ R) → s ∈ R
  induction : ∀ P : ZFSet.{u} → Prop, (∀ s ∈ B, P s) →
    (∀ s ∈ FS.{u}, ∀ D ∈ U, (∀ k ∈ D, snoc s k ∈ R ∧ P (snoc s k)) → P s) → ∀ s ∈ R, P s

/-- Every set of finite sequences in the model has a closure. -/
theorem exists_closure (hU : IsUltrafilterIn N U) (hB : B ∈ N) (hBs : B ⊆ FS.{u}) :
    ∃ R, IsClosure N U B R := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : FS.{u} ∈ N := FS_mem
  have h1 := aleph1In_mem (M := N)
  have hUN := hU.mem
  have hsn := definable_snoc (N := N)
  have hsub {D : ZFSet.{u}} (hD : D ∈ U) : ∃ E ∈ U, E ⊆ D ∧ E ⊆ ZFSet.omega := by
    have hDN := trans hUN hD
    exact ⟨_, sep_mem_ultrafilter hU (P := fun k ↦ k ∈ D) (by zfdef) hD fun k hk _ ↦ hk,
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2, ZFSet.sep_subset⟩
  -- the members of stage `α`, given the function `r` on the earlier stages
  let Q (α r s : ZFSet.{u}) : Prop := s ∈ B ∨ ∃ D ∈ U, ∀ k ∈ D, ∃ β ∈ α, ∃ z ∈ powersetIn N FS.{u},
    ZFSet.pair β z ∈ r ∧ snoc s k ∈ z
  have hP := powersetIn_mem hF
  obtain ⟨f, hf, hst⟩ := exists_ord_seq_of_step (M := N) h1 isOrdinal_aleph1In hP
    ((mem_powersetIn hF).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩)
    (Step := fun α r y ↦ ∀ s ∈ FS.{u}, s ∈ y ↔ Q α r s)
    (by zfdef [hsn]; exact fun a ha b hb ↦ snoc_mem ha hb) fun α hα r hr _ _ ↦ by
      have hαN := trans h1 hα
      refine ⟨ZFSet.sep (Q α r) FS, (mem_powersetIn hF).mpr ⟨sep_mem_of_definable ?_ hF,
        ZFSet.sep_subset⟩, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
      zfdef [hsn]
      exact fun a ha b hb ↦ snoc_mem ha hb
  obtain ⟨hf, hff⟩ := (mem_funsIn h1 hP).mp hf
  have hpair {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) : ZFSet.pair β (apply f β) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hβ)
  have hval {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) := apply_mem_codomain hff hβ
  have hstage {α s : ZFSet.{u}} (hα : α ∈ aleph1In N) (hs : s ∈ FS.{u}) : s ∈ apply f α ↔
      s ∈ B ∨ ∃ D ∈ U, ∀ k ∈ D, ∃ β ∈ α, snoc s k ∈ apply f β := by
    refine (hst α hα s hs).trans (or_congr Iff.rfl (exists_congr fun D ↦ and_congr_right fun _ ↦
      forall₂_congr fun k _ ↦ exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_))
    have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
    constructor
    · rintro ⟨z, -, hz, h⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_restrict.mp hz).1]
    · exact fun h ↦ ⟨_, hval hβ1, pair_mem_restrict.mpr ⟨hpair hβ1, hβ⟩, h⟩
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let R := ZFSet.sep (fun s ↦ ∃ α ∈ aleph1In N, ∃ z ∈ powersetIn N FS.{u},
    ZFSet.pair α z ∈ f ∧ s ∈ z) FS
  have hR {s : ZFSet.{u}} : s ∈ R ↔ s ∈ FS.{u} ∧ ∃ α ∈ aleph1In N, s ∈ apply f α := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun α ↦
      and_congr_right fun hα ↦ ⟨?_, fun h ↦ ⟨_, hval hα, hpair hα, h⟩⟩)
    rintro ⟨z, -, hz, h⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hz]
  refine ⟨R, sep_mem_of_definable (by zfdef) hF, ZFSet.sep_subset, fun s hs ↦ hR.mpr ⟨hBs hs, ∅, h0,
    (hstage h0 (hBs hs)).mpr (.inl hs)⟩, fun s hs D hD h ↦ ?_, fun P hPB hPs s hs ↦ ?_⟩
  · obtain ⟨E, hE, hED, hEw⟩ := hsub hD
    have hEN := trans hUN hE
    have hsN := trans hF hs
    obtain ⟨α, hα, hb⟩ := exists_countable_bound hEN (isCountableIn_of_subset hEN hw hEw
      isCountableIn_omega) (R := fun k α ↦ ∃ z ∈ powersetIn N FS.{u}, ZFSet.pair α z ∈ f ∧
        snoc s k ∈ z) (by zfdef [hsn]; exact fun a ha b hb ↦ snoc_mem ha hb) fun k hk ↦
          let ⟨_, α, hα, h⟩ := hR.mp (h k (hED hk)); ⟨α, hα, _, hval hα, hpair hα, h⟩
    refine hR.mpr ⟨hs, α, hα, (hstage hα hs).mpr (.inr ⟨E, hE, fun k hk ↦ ?_⟩)⟩
    obtain ⟨β, hβ, z, -, hz, h⟩ := hb k hk
    exact ⟨β, hβ, by rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hz]⟩
  · obtain ⟨hs, α, hα, h⟩ := hR.mp hs
    induction α using ZFSet.inductionOn generalizing s with
    | h α ih =>
      rcases (hstage hα hs).mp h with h | ⟨D, hD, h⟩
      · exact hPB s h
      · obtain ⟨E, hE, hED, hEw⟩ := hsub hD
        refine hPs s hs E hE fun k hk ↦ ?_
        obtain ⟨β, hβ, h⟩ := h k (hED hk)
        have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
        have hsk := snoc_mem_finSeqs hs (hEw hk)
        have hskR := hR.mpr ⟨hsk, β, hβ1, h⟩
        exact ⟨hskR, ih β hβ _ hskR hsk hβ1 h⟩

/-- A sequence outside the closure is the stem of a condition whose tree avoids the closure. -/
theorem IsClosure.exists_avoid (h : IsClosure N U B R) (hU : IsUltrafilterIn N U) :
    ∃ φ ∈ dual N U, ∀ s ∈ FS.{u}, s ∉ R → ∀ t ∈ FS.{u}, ALe t φ s φ → t ∉ R := by
  have hR := h.mem
  have hsn := definable_snoc (N := N)
  have hP : Definable2 N fun u k ↦ u ∉ R ∧ snoc u k ∈ R := by
    zfdef [hsn]
    exact fun a ha b hb ↦ snoc_mem ha hb
  refine ⟨ZFSet.pairSep (fun u k ↦ u ∉ R ∧ snoc u k ∈ R) FS ZFSet.omega,
    pairSep_mem_dual hP fun u hu ↦ ?_, fun s hs hsR t ht hts ↦ ?_⟩
  · have huN : u ∈ N := trans FS_mem hu
    by_cases huR : u ∈ R
    · exact (exists_mem_ultrafilter hU).imp fun D hD ↦ ⟨hD, fun _ _ h ↦ h.1 huR⟩
    · rcases sep_mem_or hU (P := fun k ↦ snoc u k ∈ R)
        (by zfdef [hsn]; exact fun a ha b hb ↦ snoc_mem ha hb) with h' | h'
      · exact (huR (h.step u hu _ h' fun k hk ↦ (ZFSet.mem_sep.mp hk).2)).elim
      · exact ⟨_, h', fun k hk h ↦ (ZFSet.mem_sep.mp hk).2 h.2⟩
  · exact ale_induction (P := (· ∉ R)) hs hsR (fun r hr _ k hk hrk hrR h ↦
      hrk (pair_mem_pairSep.mpr ⟨hr, hk, hrR, h⟩)) ht hts

/-- If every condition has an extension with stem in `B` then the closure is everything. -/
theorem IsClosure.eq_of_dense (h : IsClosure N U B R) (hU : IsUltrafilterIn N U)
    (hd : ∀ p ∈ (treePoset N hU).P, ∃ t ∈ B, ∃ χ, (treePoset N hU).Le (ZFSet.pair t χ) p)
    (hs : s ∈ FS.{u}) : s ∈ R := by
  by_contra hsR
  obtain ⟨φ, hφ, hav⟩ := h.exists_avoid hU
  obtain ⟨t, ht, χ, hle⟩ := hd _ (pair_mem_treePoset.mpr ⟨hs, hφ⟩)
  obtain ⟨⟨htF, -⟩, -, hle⟩ := treePoset_le_iff.mp hle
  exact hav s hs hsR t htF (ale_self hle) (h.base ht)

/-! ### Predense sets in larger models -/

section Larger

variable {N' : Set ZFSet.{u}} [TransitiveModel N'] {U' : ZFSet.{u}}

/-- The assignments for an ultrafilter are assignments for every larger one. -/
theorem dual_mono (hN : N ⊆ N') (h : U ⊆ U') : dual N U ⊆ dual N' U' := fun φ hφ ↦ by
  obtain ⟨h1, h2, h3⟩ := mem_dual.mp hφ
  exact mem_dual.mpr ⟨hN h1, h2, fun u hu ↦ let ⟨D, hD, h'⟩ := h3 u hu; ⟨D, h hD, h'⟩⟩

variable {hU : IsUltrafilterIn N U} {hU' : IsUltrafilterIn N' U'}

/-- The order for an ultrafilter is the restriction of the order for a larger one. -/
theorem treePoset_le_mono (hN : N ⊆ N') (h : U ⊆ U') (hpq : (treePoset N hU).Le p q) :
    (treePoset N' hU').Le p q := by
  obtain ⟨t, ht, ψ, hψ, rfl⟩ := exists_of_mem_treePoset hpq.mem_right
  obtain ⟨s, hs, φ, hφ, rfl, hle⟩ := exists_of_le hpq
  exact treePoset_le_iff.mpr ⟨⟨hs, dual_mono hN h hφ⟩, ⟨ht, dual_mono hN h hψ⟩, hle⟩

/-- **Predense sets stay predense if the ultrafilter is extended in a larger model.** -/
theorem predense_of_larger (hN : N ⊆ N') (h : U ⊆ U') (hA : A ∈ N)
    (hpre : ∀ p ∈ (treePoset N hU).P, ∃ a ∈ A, ∃ q, (treePoset N hU).Le q p ∧
      (treePoset N hU).Le q a) :
    ∀ p ∈ (treePoset N' hU').P, ∃ a ∈ A, ∃ q, (treePoset N' hU').Le q p ∧
      (treePoset N' hU').Le q a := by
  have hF : FS.{u} ∈ N := FS_mem
  have hd := dual_mem (N := N) hU.mem
  have hle := definable_le (treePoset N hU)
  let B := ZFSet.sep (fun s ↦ ∃ φ ∈ dual N U, ∃ a ∈ A, (treePoset N hU).Le (ZFSet.pair s φ) a) FS
  obtain ⟨R, hR⟩ := exists_closure (B := B) hU (sep_mem_of_definable (by zfdef [hle]) hF)
    ZFSet.sep_subset
  intro p hp
  obtain ⟨s, hs, φ, hφ, rfl⟩ := exists_of_mem_treePoset hp
  have hsR : s ∈ R := hR.eq_of_dense hU (fun p hp ↦ by
    obtain ⟨a, ha, q, hqp, hqa⟩ := hpre p hp
    obtain ⟨t, ht, χ, hχ, rfl⟩ := exists_of_mem_treePoset hqp.mem_left
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, χ, hχ, a, ha, hqa⟩, χ, hqp⟩) hs
  refine hR.induction (fun s ↦ ∃ a ∈ A, ∃ q, (treePoset N' hU').Le q (ZFSet.pair s φ) ∧
    (treePoset N' hU').Le q a) (fun s hs ↦ ?_) (fun s hs D hD ih ↦ ?_) s hsR
  · obtain ⟨hs, ψ, hψ, a, ha, hle⟩ := ZFSet.mem_sep.mp hs
    have hψ' := dual_mono hN h hψ
    exact ⟨a, ha, _, union_le_left hs hφ hψ', (union_le_right hs hφ hψ').trans
      (treePoset_le_mono hN h hle)⟩
  · obtain ⟨E, hE, hEφ⟩ := (mem_dual.mp hφ).2.2 s hs
    obtain ⟨k, hk, -, hkD⟩ := hU'.often _ (hU'.inter D (h hD) E hE) ∅ ZFSet.omega_zero
    obtain ⟨hkD, hkE⟩ := ZFSet.mem_inter.mp hkD
    obtain ⟨-, a, ha, q, hq, hqa⟩ := ih k hkD
    exact ⟨a, ha, q, hq.trans (snoc_le hs hφ hk (hEφ k hkE)), hqa⟩

end Larger

/-! ### Pure decisions -/

/-- If finitely many definable sets cover a member of the ultrafilter then one of them belongs to
the ultrafilter. -/
theorem exists_large (hU : IsUltrafilterIn N U) {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Definable2 N Q) (hm : m ∈ ZFSet.omega.{u}) {D : ZFSet.{u}} (hD : D ∈ U)
    (h : ∀ k ∈ D, ∃ i ∈ m, Q k i) : ∃ i ∈ m, ZFSet.sep (fun k ↦ Q k i) ZFSet.omega ∈ U := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction m generalizing D with
  | zero =>
    obtain ⟨k, -, -, hk⟩ := hU.often D hD ∅ ZFSet.omega_zero
    obtain ⟨i, hi, -⟩ := h k hk
    exact (ZFSet.notMem_empty i hi).elim
  | succ m ih =>
    have hmN : zfNat.{u} m ∈ N := trans omega_mem (zfNat_mem_omega m)
    rcases sep_mem_or hU (P := fun k ↦ Q k (zfNat m)) (by zfdef [hQ]) with h' | h'
    · exact ⟨_, ZFSet.mem_insert _ _, h'⟩
    · obtain ⟨i, hi, h''⟩ := ih (hU.inter _ hD _ h') fun k hk ↦ by
        obtain ⟨hkD, hk⟩ := ZFSet.mem_inter.mp hk
        obtain ⟨i, hi, hki⟩ := h k hkD
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · exact ((ZFSet.mem_sep.mp hk).2 hki).elim
        · exact ⟨i, hi, hki⟩
      exact ⟨i, ZFSet.mem_insert_of_mem _ hi, h''⟩

/-- The condition `p` forces the case `i`: the conditions related to `i` by `W` are dense below
`p`. -/
@[expose] def Decides (P : ForcingPoset N) (W i p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ q, P.Le q p → ∃ r, P.Le r q ∧ ZFSet.pair i r ∈ W

/-- Stronger conditions force the same cases. -/
theorem Decides.mono {P : ForcingPoset N} (h : Decides P W i p) (hq : P.Le q p) :
    Decides P W i q := ⟨hq.mem_left, fun r hr ↦ h.2 r (hr.trans hq)⟩

/-- To force a case is definable. -/
theorem definable_decides (P : ForcingPoset N) (hW : W ∈ N) : Definable2 N (Decides P W) := by
  have hle := definable_le P
  have hP := P.P_mem
  have hd : Definable2 N fun i p ↦ p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
      ZFSet.pair i r ∈ W := by zfdef [hle]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ⟨fun h q hq ↦ ?_, fun h q _ hq ↦ ?_⟩
  · obtain ⟨r, -, h⟩ := h q hq.mem_left hq
    exact ⟨r, h⟩
  · obtain ⟨r, hr, h⟩ := h q hq
    exact ⟨r, hr.mem_left, hr, h⟩

/-- Different conditions related to different cases are incompatible, and the relation is inherited
by stronger conditions. -/
structure IsCases (P : ForcingPoset N) (W : ZFSet.{u}) : Prop where
  mem : W ∈ N
  mono : ∀ i p q, ZFSet.pair i p ∈ W → P.Le q p → ZFSet.pair i q ∈ W
  unique : ∀ i j p, ZFSet.pair i p ∈ W → ZFSet.pair j p ∈ W → i = j

/-- A condition related to a case forces it. -/
theorem IsCases.decides {P : ForcingPoset N} (h : IsCases P W) (hp : p ∈ P.P)
    (hip : ZFSet.pair i p ∈ W) : Decides P W i p :=
  ⟨hp, fun q hq ↦ ⟨q, .refl hq.mem_left, h.mono _ _ _ hip hq⟩⟩

variable {hU : IsUltrafilterIn N U}

/-- Conditions with the same stem force the same case. -/
theorem IsCases.eq_of_stem {j : ZFSet.{u}} (h : IsCases (treePoset N hU) W)
    (h1 : Decides (treePoset N hU) W i (ZFSet.pair s φ))
    (h2 : Decides (treePoset N hU) W j (ZFSet.pair s ψ)) : i = j := by
  obtain ⟨hs, hφ⟩ := pair_mem_treePoset.mp h1.1
  obtain ⟨-, hψ⟩ := pair_mem_treePoset.mp h2.1
  obtain ⟨r, hr, hir⟩ := h1.2 _ (union_le_left hs hφ hψ)
  obtain ⟨r', hr', hjr⟩ := h2.2 r (hr.trans (union_le_right hs hφ hψ))
  exact h.unique i j r' (h.mono _ _ _ hir hr') hjr

/-- Conditions at a large set of immediate successors can be united. -/
theorem decides_of_successors (hU : IsUltrafilterIn N U) (hW : W ∈ N) (hi : i ∈ N)
    (hs : s ∈ FS.{u}) {D : ZFSet.{u}} (hD : D ∈ U)
    (h : ∀ k ∈ D, k ∈ ZFSet.omega.{u} → ∃ φ ∈ dual N U,
      Decides (treePoset N hU) W i (ZFSet.pair (snoc s k) φ)) :
    ∃ φ ∈ dual N U, Decides (treePoset N hU) W i (ZFSet.pair s φ) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hsN := trans hF hs
  have hsn := definable_snoc (N := N)
  have hdc := definable_decides (treePoset N hU) hW
  have hd := dual_mem (N := N) hU.mem
  have hDN := trans hU.mem hD
  have hsm : ∀ a ∈ N, ∀ b ∈ N, snoc a b ∈ N := fun a ha b hb ↦ snoc_mem ha hb
  let E := ZFSet.sep (fun k ↦ k ∈ D) ZFSet.omega.{u}
  have hE : E ∈ U := sep_mem_ultrafilter hU (by zfdef) hD fun k hk _ ↦ hk
  have hEN := trans hU.mem hE
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hEN hd
    (P := fun k φ ↦ Decides (treePoset N hU) W i (ZFSet.pair (snoc s k) φ))
    (by zfdef [hdc, hsn]; exact hsm) fun k hk ↦
      let ⟨hk, hkD⟩ := ZFSet.mem_sep.mp hk; h k hkD hk
  have hval {k φ : ZFSet.{u}} (h : ZFSet.pair k φ ∈ f) := apply_eq_of_mem
    (isFunction_of_isFunc hff) h
  have hpair {k : ZFSet.{u}} (hk : k ∈ E) : ZFSet.pair k (apply f k) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hk)
  -- values outside `E` are forbidden at `s`, and the chosen assignments are used above `s ⌢ k`
  let Q (u j : ZFSet.{u}) : Prop := (u = s ∧ j ∉ E) ∨
    ∃ k ∈ E, snoc s k ⊆ u ∧ ∃ φ ∈ dual N U, ZFSet.pair k φ ∈ f ∧ ZFSet.pair u j ∈ φ
  have hQ : Definable2 N Q := by
    zfdef [hsn]
    exact hsm
  let χ := ZFSet.pairSep Q FS ZFSet.omega
  have hχ : χ ∈ dual N U := by
    refine pairSep_mem_dual hQ fun u hu ↦ ?_
    by_cases hus : u = s
    · refine ⟨E, hE, fun j hj hQ ↦ hQ.elim (fun h ↦ h.2 hj) fun ⟨k, hk, hku, _⟩ ↦ ?_⟩
      have : ZFSet.pair (dom s) k ∈ u := hku (mem_snoc.mpr (.inl rfl))
      exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, hus ▸ this⟩)
    · by_cases hk : ∃ k ∈ E, snoc s k ⊆ u
      · obtain ⟨k, hk, hku⟩ := hk
        obtain ⟨D', hD', h'⟩ := (mem_dual.mp (apply_mem_codomain hff hk)).2.2 u hu
        refine ⟨D', hD', fun j hj hQ ↦ ?_⟩
        rcases hQ with h | ⟨l, hl, hlu, φ, -, hφ, hp⟩
        · exact hus h.1
        have hkw := (ZFSet.mem_sep.mp hk).1
        have hlw := (ZFSet.mem_sep.mp hl).1
        have hkl : k = l := (finSeqs_isFunction hu).2 _ _ _ (hku (mem_snoc.mpr (.inl rfl)))
          (hlu (mem_snoc.mpr (.inl rfl)))
        subst hkl
        exact h' j hj (hval hφ ▸ hp)
      · exact (exists_mem_ultrafilter hU).imp fun D hD ↦ ⟨hD, fun j _ hQ ↦
          hQ.elim (fun h ↦ hus h.1) fun ⟨k, h1, h2, _⟩ ↦ hk ⟨k, h1, h2⟩⟩
  have key {k t ψ : ZFSet.{u}} (hk : k ∈ E) (ht : t ∈ FS.{u}) (hψ : ψ ∈ dual N U)
      (hle : ALe t ψ (snoc s k) χ) : ∃ r, (treePoset N hU).Le r (ZFSet.pair t ψ) ∧
        ZFSet.pair i r ∈ W := by
    have hφ := apply_mem_codomain hff hk
    have hsk := snoc_mem_finSeqs hs (ZFSet.mem_sep.mp hk).1
    have h1 : ALe t (ψ ∪ apply f k) (snoc s k) (apply f k) :=
      ⟨hle.1, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun u hu j hj h1 h2 h3 ↦
        hle.2.2 u hu j hj h1 h2 (pair_mem_pairSep.mpr ⟨hu, hj, .inr ⟨k, hk, h1, _, hφ, hpair hk,
          h3⟩⟩)⟩
    obtain ⟨r, hr, hir⟩ := (hfs k hk).2 _ (treePoset_le_iff.mpr ⟨⟨ht, union_mem_dual hU hψ hφ⟩,
      ⟨hsk, hφ⟩, h1⟩)
    exact ⟨r, hr.trans (union_le_left ht hψ hφ), hir⟩
  refine ⟨χ, hχ, pair_mem_treePoset.mpr ⟨hs, hχ⟩, fun q hq ↦ ?_⟩
  obtain ⟨t, ht, ψ, hψ, rfl, hle⟩ := exists_of_le hq
  by_cases hst : s = t
  · subst hst
    obtain ⟨D', hD', h'⟩ := (mem_dual.mp hψ).2.2 s hs
    obtain ⟨k, hk, -, hkE⟩ := hU.often _ (hU.inter E hE D' hD') ∅ ZFSet.omega_zero
    obtain ⟨hkE, hkD⟩ := ZFSet.mem_inter.mp hkE
    obtain ⟨r, hr, hir⟩ := key hkE (snoc_mem_finSeqs hs hk) hψ
      ⟨fun _ h ↦ h, hle.2.1, (ALe.of_subset hle.2.1).2.2⟩
    exact ⟨r, hr.trans (snoc_le hs hψ hk (h' k hkD)), hir⟩
  · obtain ⟨k, hk, hkχ, hle'⟩ := exists_ale_snoc hs ht hle hst
    refine key ?_ ht hψ hle'
    by_contra hkE
    exact hkχ (pair_mem_pairSep.mpr ⟨hs, hk, .inl ⟨rfl, hkE⟩⟩)

/-- **Pure decisions.** If a dense set of conditions decides which of finitely many cases holds,
then every finite sequence is the stem of a condition which decides it. -/
theorem exists_pure_decision (h : IsCases (treePoset N hU) W) (hm : m ∈ ZFSet.omega.{u})
    (hd : ∀ p ∈ (treePoset N hU).P, ∃ q, (treePoset N hU).Le q p ∧ ∃ i ∈ m, ZFSet.pair i q ∈ W)
    (hs : s ∈ FS.{u}) :
    ∃ i ∈ m, ∃ φ ∈ dual N U, Decides (treePoset N hU) W i (ZFSet.pair s φ) := by
  have hF : FS.{u} ∈ N := FS_mem
  have hW := h.mem
  have hdu := dual_mem (N := N) hU.mem
  have hmN : m ∈ N := trans omega_mem hm
  have hsn := definable_snoc (N := N)
  have hdc := definable_decides (treePoset N hU) hW
  let B := ZFSet.sep (fun s ↦ ∃ i ∈ m, ∃ φ ∈ dual N U, ZFSet.pair i (ZFSet.pair s φ) ∈ W) FS
  obtain ⟨R, hR⟩ := exists_closure (B := B) hU (sep_mem_of_definable (by zfdef) hF)
    ZFSet.sep_subset
  have hsR : s ∈ R := hR.eq_of_dense hU (fun p hp ↦ by
    obtain ⟨q, hq, i, hi, hiq⟩ := hd p hp
    obtain ⟨t, ht, χ, hχ, rfl⟩ := exists_of_mem_treePoset hq.mem_left
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, i, hi, χ, hχ, hiq⟩, χ, hq⟩) hs
  refine hR.induction (fun s ↦ ∃ i ∈ m, ∃ φ ∈ dual N U, Decides (treePoset N hU) W i
    (ZFSet.pair s φ)) (fun s hs ↦ ?_) (fun s hs D hD ih ↦ ?_) s hsR
  · obtain ⟨hs, i, hi, φ, hφ, h'⟩ := ZFSet.mem_sep.mp hs
    exact ⟨i, hi, φ, hφ, h.decides (pair_mem_treePoset.mpr ⟨hs, hφ⟩) h'⟩
  · have hsN := trans hF hs
    obtain ⟨i, hi, hE⟩ := exists_large hU (Q := fun k i ↦ ∃ φ ∈ dual N U,
      Decides (treePoset N hU) W i (ZFSet.pair (snoc s k) φ))
      (by zfdef [hdc, hsn]; exact fun a ha b hb ↦ snoc_mem ha hb) hm hD fun k hk ↦ (ih k hk).2
    exact ⟨i, hi, decides_of_successors hU hW (trans hmN hi) hs hE fun k hk _ ↦
      (ZFSet.mem_sep.mp hk).2⟩

/-- **The answer at a stem is the limit of the answers at its immediate successors.** -/
theorem successors_mem (hs : s ∈ FS.{u}) (hφ : Decides (treePoset N hU) W i (ZFSet.pair s φ)) :
    ∃ D ∈ U, D ⊆ ZFSet.omega.{u} ∧ ∀ k ∈ D, Decides (treePoset N hU) W i (ZFSet.pair (snoc s k) φ)
      := by
  have hφ' := (pair_mem_treePoset.mp hφ.1).2
  refine ⟨_, allowed_mem hU hφ' hs, ZFSet.sep_subset, fun k hk ↦ ?_⟩
  obtain ⟨hk, h⟩ := ZFSet.mem_sep.mp hk
  exact hφ.mono (snoc_le hs hφ' hk h)

/-- **Pure decisions for a set of conditions.** For every set `A` of conditions in the model, each
finite sequence is the stem of a condition such that either `A` is predense below it or no
condition below it is below a member of `A`. -/
theorem exists_pure_dichotomy (hU : IsUltrafilterIn N U) (hA : A ∈ N) (hs : s ∈ FS.{u}) :
    ∃ φ ∈ dual N U, (∀ q, (treePoset N hU).Le q (ZFSet.pair s φ) → ∃ r, (treePoset N hU).Le r q ∧
        ∃ a ∈ A, (treePoset N hU).Le r a) ∨
      ∀ q, (treePoset N hU).Le q (ZFSet.pair s φ) → ∀ a ∈ A, ¬ (treePoset N hU).Le q a := by
  set P := treePoset N hU
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := P.P_mem
  have hle := definable_le P
  have h0 : zfNat.{u} 0 ∈ N := trans hw (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ N := trans hw (zfNat_mem_omega 1)
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ absurd (zfNat_injective h) (by decide)
  let Q (i p : ZFSet.{u}) : Prop := (i = zfNat 0 ∧ ∃ a ∈ A, P.Le p a) ∨
    (i = zfNat 1 ∧ ∀ q ∈ P.P, P.Le q p → ∀ a ∈ A, ¬ P.Le q a)
  let W := ZFSet.pairSep Q ZFSet.omega P.P
  have hW {i p : ZFSet.{u}} : ZFSet.pair i p ∈ W ↔ i ∈ ZFSet.omega ∧ p ∈ P.P ∧ Q i p :=
    pair_mem_pairSep
  have hc : IsCases P W := by
    refine ⟨pairSep_mem (by zfdef [hle]) hw hP, fun i p q h hqp ↦ ?_, fun i j p h h' ↦ ?_⟩
    · obtain ⟨hi, -, ⟨h, a, ha, hpa⟩ | ⟨h, hn⟩⟩ := hW.mp h
      · exact hW.mpr ⟨hi, hqp.mem_left, .inl ⟨h, a, ha, hqp.trans hpa⟩⟩
      · exact hW.mpr ⟨hi, hqp.mem_left, .inr ⟨h, fun r hr hrq ↦ hn r hr (hrq.trans hqp)⟩⟩
    · obtain ⟨-, hp, ⟨h, a, ha, hpa⟩ | ⟨h, hn⟩⟩ := hW.mp h <;>
        obtain ⟨-, -, ⟨h', b, hb, hpb⟩ | ⟨h', hn'⟩⟩ := hW.mp h'
      · exact h.trans h'.symm
      · exact (hn' p hp (.refl hp) a ha hpa).elim
      · exact (hn p hp (.refl hp) b hb hpb).elim
      · exact h.trans h'.symm
  obtain ⟨i, -, φ, hφ, hd⟩ := exists_pure_decision hc (zfNat_mem_omega 2) (fun p hp ↦ by
    by_cases h : ∃ q, P.Le q p ∧ ∃ a ∈ A, P.Le q a
    · obtain ⟨q, hq, h⟩ := h
      exact ⟨q, hq, _, zfNat_mem_iff.mpr (by decide : 0 < 2),
        hW.mpr ⟨zfNat_mem_omega 0, hq.mem_left, .inl ⟨rfl, h⟩⟩⟩
    · exact ⟨p, .refl hp, _, zfNat_mem_iff.mpr (by decide : 1 < 2),
        hW.mpr ⟨zfNat_mem_omega 1, hp, .inr ⟨rfl, fun q _ hq a ha h' ↦ h ⟨q, hq, a, ha, h'⟩⟩⟩⟩) hs
  refine ⟨φ, hφ, ?_⟩
  by_cases hi : i = zfNat 0
  · refine .inl fun q hq ↦ ?_
    obtain ⟨r, hr, h⟩ := hd.2 q hq
    obtain ⟨-, -, ⟨-, h⟩ | ⟨h, -⟩⟩ := hW.mp h
    · exact ⟨r, hr, h⟩
    · exact (h01 (hi.symm.trans h)).elim
  · refine .inr fun q hq a ha hqa ↦ ?_
    obtain ⟨r, hr, h⟩ := hd.2 q hq
    obtain ⟨-, -, ⟨h, -⟩ | ⟨-, h⟩⟩ := hW.mp h
    · exact hi h
    · exact h r hr.mem_left (.refl hr.mem_left) a ha (hr.trans hqa)

end TopologyByExample.EightModels.Trees
