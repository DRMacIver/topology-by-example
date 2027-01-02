/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
public import TopologyByExample.Forcing.Poset.Product
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductCopy
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductUltra
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitOpens
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitOpens
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The iterand of the open splitting iteration

The iterand is the product of the Mathias–Prikry forcing of an ultrafilter with the forcing which
adds a splitting list of open sets. It is copied to a fixed set of labels. A label consists of a
stem, which belongs to the ground model, and an index. Two labels with the same stem have a common
lower bound.

The rule of a stage says that the relation on the labels is such a copy, for an ultrafilter which
contains the Mathias reals of the earlier stages if there is one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U W β g r l p q : ZFSet.{u}}

/-- A list of open sets read from a generic filter splits the old convergent sequences. -/
theorem splitsOld_of_generic {G : Set ZFSet.{u}} (hG : IsGeneric (OpenPoset V) G) {O : ZFSet.{u}}
    (hO : ∀ z, z ∈ O ↔ ∃ a E, ZFSet.pair a E ∈ G ∧ z ∈ a) : SplitsOld V O := by
  intro f hf hi x hx hc
  obtain ⟨i, hi', a, E, hp, hix⟩ := start hG hx
  refine ⟨i, hi', fun m hm ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨n, hn, hmn, b, D, hb, s, hs, hbs, hsf⟩ := hit hG hi' hf hi hm
    exact ⟨n, hn, hmn, s, hs, (hO _).2 ⟨b, D, hb, hbs⟩, hsf⟩
  · obtain ⟨n, hn, hmn, hmiss⟩ := miss hG hi' hf hi hp hix hc hm
    refine ⟨n, hn, hmn, ?_⟩
    rintro ⟨s, hs, hbs, hsf⟩
    obtain ⟨b, D, hb, hbs'⟩ := (hO _).1 hbs
    exact hmiss b D hb ⟨s, hs, hbs', hsf⟩

/-- The conditions of the iterand. -/
def cond (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (finSubsetsIn V ZFSet.omega) (finSubsetsIn V U))
    (sepP V (cantorRealsIn V))

/-- The order of the iterand. -/
def MixLe (p q : ZFSet.{u}) : Prop :=
  pairFst (pairFst q) ⊆ pairFst (pairFst p) ∧ pairSnd (pairFst q) ⊆ pairSnd (pairFst p) ∧
  (∀ n ∈ pairFst (pairFst p), n ∉ pairFst (pairFst q) → ∀ X ∈ pairSnd (pairFst q), n ∈ X) ∧
  pairFst (pairSnd q) ⊆ pairFst (pairSnd p) ∧ pairSnd (pairSnd q) ⊆ pairSnd (pairSnd p)

/-- The iterand. -/
def mix (hU : U ∈ V) : ForcingPoset V :=
  prodPoset (mathiasPrikryPoset V U hU) (OpenPoset V)

theorem mix_P (hU : U ∈ V) : (mix hU).P = cond V U := rfl

theorem exists_of_mem_cond (hp : p ∈ cond V U) : ∃ s ∈ finSubsetsIn V ZFSet.omega,
    ∃ F ∈ finSubsetsIn V U, ∃ a ∈ sepA V, ∃ E ∈ sepB V (cantorRealsIn V), NoConflict a E ∧
      p = ZFSet.pair (ZFSet.pair s F) (ZFSet.pair a E) := by
  obtain ⟨p, hm, q, hq, rfl⟩ := ZFSet.mem_prod.1 hp
  obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.1 hm
  obtain ⟨a, ha, E, hE, rfl, hn⟩ := exists_of_mem_sepP hq
  exact ⟨s, hs, F, hF, a, ha, E, hE, hn, rfl⟩

theorem mix_le (hU : U ∈ V) (hp : p ∈ cond V U) (hq : q ∈ cond V U) :
    (mix hU).Le p q ↔ MixLe p q := by
  obtain ⟨s, hs, F, hF, a, ha, E, hE, hn, rfl⟩ := exists_of_mem_cond hp
  obtain ⟨t, ht, D, hD, b, hb, B, hB, hn', rfl⟩ := exists_of_mem_cond hq
  have h1 := mem_sepP.2 ⟨ha, hE, hn⟩
  have h2 := mem_sepP.2 ⟨hb, hB, hn'⟩
  refine prodPoset_le_iff.trans ((and_congr (mathiasPrikryPoset_le_iff hU _ _ _ _)
    (sepLe_iff (N := V) (Y := cantorRealsIn V))).trans ?_)
  simp only [MixLe, pairFst_pair, pairSnd_pair, hs, hF, ht, hD, h1, h2, true_and, and_assoc]

/-- The stem of a condition. -/
def stem (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (pairFst (pairFst p)) (pairFst (pairSnd p))

/-- Conditions with the same stem are compatible. -/
theorem mix_compat (hU : U ∈ V) (hp : p ∈ cond V U) (hq : q ∈ cond V U) (h : stem p = stem q) :
    (mix hU).Compat p q := by
  obtain ⟨s, hs, F, hF, a, ha, E, hE, hn, rfl⟩ := exists_of_mem_cond hp
  obtain ⟨t, ht, D, hD, b, hb, B, hB, hn', rfl⟩ := exists_of_mem_cond hq
  simp only [stem, pairFst_pair, pairSnd_pair] at h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
  have h1 := mem_sepP.2 ⟨ha, hE, hn⟩
  have h2 := mem_sepP.2 ⟨ha, hB, hn'⟩
  refine (prodPoset_compat_iff (ZFSet.pair_mem_prod.2 ⟨hs, hF⟩) h1
    (ZFSet.pair_mem_prod.2 ⟨hs, hD⟩) h2).2 ⟨mathias_compat hU hs hF hD, ?_⟩
  have h3 : ZFSet.pair a (E ∪ B) ∈ sepP V (cantorRealsIn V) := mem_sepP.2 ⟨ha,
    union_mem_finSubsetsIn (prod_mem omega_mem cantorRealsIn_mem) hE hB,
    fun i hi s hs his x hx ↦ (ZFSet.mem_union.1 hx).elim (hn i hi s hs his x) (hn' i hi s hs his x)⟩
  exact ⟨_, h3, sepLe_iff.2 ⟨h3, h1, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.2 (.inl h)⟩,
    sepLe_iff.2 ⟨h3, h2, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.2 (.inr h)⟩⟩

/-- The Mathias real of the stage `ξ`, read from the generic set `g`. -/
def row (W g ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ p ∈ g, ∃ w ∈ W, ZFSet.pair ξ w ∈ p ∧ k ∈ pairFst (pairFst w)) ZFSet.omega

/-- The list of open sets of the stage `ξ`, read from the generic set `g`. -/
def opens (W g ξ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ p ∈ g, ∃ w ∈ W, ZFSet.pair ξ w ∈ p ∧ k ∈ pairSnd (pairFst w))
    (ZFSet.prod ZFSet.omega rndBinSeqs)

/-- The labels: the pairs of a stem and an index in `R`, and the empty set. -/
def labels (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : ZFSet.{u} :=
  insert ∅ (ZFSet.prod (ZFSet.prod (finSubsetsIn V ZFSet.omega) (sepA V)) R)

/-- The rule for the relation `r` of the stage `β` over the generic set `g` of the earlier stages.
The set `W` consists of the labels. -/
def Rule (V : Set ZFSet.{u}) [TransitiveModel V] (W β g r : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, ∃ d ∈ V, Ultra V U ∧
    ((∃ U' ∈ V, Ultra V U' ∧ ∀ ξ ∈ β, row W g ξ ∈ U') → ∀ ξ ∈ β, row W g ξ ∈ U) ∧
    ZFSet.IsFunc W (cond V U) d ∧ (∀ p ∈ cond V U, ∃ w ∈ W, apply d w = p) ∧
    apply d ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅) ∧
    (∀ w ∈ W, pairFst (pairFst (apply d w)) = pairFst (pairFst w) ∧
      pairFst (pairSnd (apply d w)) = pairSnd (pairFst w)) ∧
    ∀ w ∈ W, ∀ w' ∈ W, ZFSet.pair w w' ∈ r ↔ MixLe (apply d w) (apply d w')

private theorem term_first : Term.{u} fun _ _ ρ ↦ pairFst (ρ 0) := by
  unfold pairFst
  uform_auto

private theorem term_second : Term.{u} fun _ _ ρ ↦ pairSnd (ρ 0) := by
  unfold pairSnd
  uform_auto

private theorem term_cantor : Term.{u} fun V _ _ ↦ cantorRealsIn V := by
  unfold cantorRealsIn
  uform_auto

theorem cond_mem (hU : U ∈ V) : cond V U ∈ V := (mix hU).P_mem

theorem pairFst_mem (hp : p ∈ V) : pairFst p ∈ V := sUnion_mem (dom_mem (singleton_mem hp))

theorem pairSnd_mem (hp : p ∈ V) : pairSnd p ∈ V := sUnion_mem (ran_mem (singleton_mem hp))

private theorem term_cond : Term.{u} fun V _ ρ ↦ cond V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ cond_mem (h 0)) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ∃ s ∈ finSubsetsIn V ZFSet.omega, ∃ F ∈ finSubsetsIn V (ρ 1),
      ∃ a ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega rndBinSeqs),
      ∃ E ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega (cantorRealsIn V)),
        (∀ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs, ZFSet.pair n s ∈ a → ∀ x ∈ cantorRealsIn V,
          ZFSet.pair n x ∈ E → ¬ s ⊆ x) ∧
        ρ 0 = ZFSet.pair (ZFSet.pair s F) (ZFSet.pair a E) := by
    uform_auto [term_cantor]
  refine h.of_iff fun V _ ρ hρ ↦ ⟨?_, fun hp ↦ ?_⟩
  · rintro ⟨s, hs, F, hF, a, ha, E, hE, hn, he⟩
    rw [he]
    refine ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hs, hF⟩, mem_sepP.2 ⟨ha, hE,
      fun n hn' t ht hnt x hx ↦ hn n hn' t ht hnt x ?_ hx⟩⟩
    exact (ZFSet.pair_mem_prod.1
      (subset_of_mem_finSubsetsIn (prod_mem omega_mem cantorRealsIn_mem) hE hx)).2
  · obtain ⟨s, hs, F, hF, a, ha, E, hE, hn, he⟩ := exists_of_mem_cond hp
    exact ⟨s, hs, F, hF, a, ha, E, hE, fun n hn' t ht hnt x _ hx ↦ hn n hn' t ht hnt x hx, he⟩

theorem row_mem {ξ : ZFSet.{u}} (hW : W ∈ V) (hg : g ∈ V) (hξ : ξ ∈ V) : row W g ξ ∈ V := by
  unfold row pairFst
  exact sep_mem_of_definable (by zfdef) omega_mem

private theorem term_row : Term.{u} fun _ _ ρ ↦ row (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ row_mem (h 0) (h 1) (h 2)) ?_
  simp only [row, ZFSet.mem_sep]
  uform_auto [term_first]

private theorem uniform_ultra : Uniform.{u} fun V _ ρ ↦ Ultra V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ powersetIn V ZFSet.omega ∧
      (∀ A ∈ ρ 0, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ A) ∧
      (∀ A ∈ ρ 0, ∀ B ∈ ρ 0, A ∩ B ∈ ρ 0) ∧
      ∀ A ∈ powersetIn V ZFSet.omega, A ∈ ρ 0 ∨ ZFSet.omega \ A ∈ ρ 0 := by uform_auto
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩,
    fun h ↦ ⟨h.sub, h.often, h.inter, h.ultra⟩⟩

/-- The rule is given by one formula in all models. The variables are the relation, the relation of
the listed name, the generic set, the stage and the set of labels. -/
theorem uniform_rule : Uniform.{u} fun V _ ρ ↦ Rule V (ρ 4) (ρ 3) (ρ 2) (ρ 0) := by
  unfold Rule MixLe
  uform_auto [term_first, term_second, term_cond, term_row, uniform_ultra]

theorem pair_ne_empty (x y : ZFSet.{u}) : ZFSet.pair x y ≠ ∅ := fun h ↦ by
  have hx : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_insert _ _
  exact ZFSet.notMem_empty _ (h ▸ hx)

theorem pairFst_empty : pairFst (∅ : ZFSet.{u}) = ∅ := by
  refine (ZFSet.eq_empty _).2 fun z hz ↦ ?_
  obtain ⟨y, hy, -⟩ := ZFSet.mem_sUnion.1 hz
  obtain ⟨x, hx⟩ := mem_dom.1 hy
  exact pair_ne_empty _ _ (ZFSet.mem_singleton.1 hx)

theorem pairSnd_empty : pairSnd (∅ : ZFSet.{u}) = ∅ := by
  refine (ZFSet.eq_empty _).2 fun z hz ↦ ?_
  obtain ⟨y, hy, -⟩ := ZFSet.mem_sUnion.1 hz
  obtain ⟨x, hx⟩ := mem_ran.1 hy
  exact pair_ne_empty _ _ (ZFSet.mem_singleton.1 hx)

/-- The weakest condition with a given stem. -/
theorem stem_mem_cond (hU : U ∈ V) {s a : ZFSet.{u}} (hs : s ∈ finSubsetsIn V ZFSet.omega)
    (ha : a ∈ sepA V) : ZFSet.pair (ZFSet.pair s ∅) (ZFSet.pair a ∅) ∈ cond V U :=
  ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hs, empty_mem_finSubsetsIn hU⟩,
    mem_sepP.2 ⟨ha, empty_mem_finSubsetsIn (prod_mem omega_mem cantorRealsIn_mem),
      fun _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

theorem labels_mem {R : ZFSet.{u}} (hR : R ∈ V) : labels V R ∈ V :=
  insert_mem (empty_mem V) (prod_mem (prod_mem (finSubsetsIn_mem omega_mem) sepA_mem) hR)

/-- **The rule can be followed at every stage.** -/
theorem exists_rule {R : ZFSet.{u}} (hR : R ∈ V)
    (hi : ∀ U ∈ V, Ultra V U → HasInjectionIn V (cond V U) R) :
    ∃ r ∈ V, r ⊆ ZFSet.prod (labels V R) (labels V R) ∧ Rule V (labels V R) β g r := by
  have hW := labels_mem hR
  obtain ⟨U, hU, hu, hrow⟩ : ∃ U ∈ V, Ultra V U ∧
      ((∃ U' ∈ V, Ultra V U' ∧ ∀ ξ ∈ β, row (labels V R) g ξ ∈ U') →
        ∀ ξ ∈ β, row (labels V R) g ξ ∈ U) := by
    by_cases h : ∃ U' ∈ V, Ultra V U' ∧ ∀ ξ ∈ β, row (labels V R) g ξ ∈ U'
    · obtain ⟨U, hU, hu, h'⟩ := h
      exact ⟨U, hU, hu, fun _ ↦ h'⟩
    · obtain ⟨U, hU, hu, -⟩ := exists_ultra (V := V) (I := ∅) (empty_mem V) (P := fun i n ↦ i = n)
        (by zfdef) fun F hF k hk ↦ ⟨_, ZFSet.omega_succ hk, ZFSet.mem_insert _ _,
          fun i hi ↦ (ZFSet.notMem_empty i (subset_of_mem_finSubsetsIn (empty_mem V) hF hi)).elim⟩
      exact ⟨U, hU, hu, fun h' ↦ (h h').elim⟩
  obtain ⟨f, hf, hfi⟩ := hi U hU hu
  have hP := cond_mem hU
  have h1 : ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅) ∈ cond V U :=
    stem_mem_cond hU (empty_mem_finSubsetsIn omega_mem)
      (empty_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem))
  have h0 := empty_mem V
  -- a label codes the condition with this stem and this index, or the weakest one with this stem
  let St (w p : ZFSet.{u}) : Prop := pairFst (pairFst p) = pairFst (pairFst w) ∧
    pairFst (pairSnd p) = pairSnd (pairFst w)
  let D (w p : ZFSet.{u}) : Prop :=
    (w = ∅ ∧ p = ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅)) ∨
      (w ≠ ∅ ∧ St w p ∧ ∀ q ∈ cond V U, St w q → apply f q = pairSnd w → p = q)
  have hD : Definable2 V D := by
    unfold D St pairFst pairSnd
    zfdef
  obtain ⟨d, hd, hdf, hdD⟩ := exists_selector_of_definable hW hP hD fun w hw ↦ by
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    · exact ⟨_, h1, .inl ⟨rfl, rfl⟩⟩
    obtain ⟨σ, hσ, ρ, hρ, rfl⟩ := ZFSet.mem_prod.1 hw
    obtain ⟨s, hs, a, ha, rfl⟩ := ZFSet.mem_prod.1 hσ
    by_cases h : ∃ q ∈ cond V U, St (ZFSet.pair (ZFSet.pair s a) ρ) q ∧ apply f q = ρ
    · obtain ⟨q, hq, hs, rfl⟩ := h
      refine ⟨q, hq, .inr ⟨pair_ne_empty _ _, hs, fun q' hq' _ he ↦ ?_⟩⟩
      rw [pairSnd_pair] at he
      exact hfi.apply_inj hq hq' he.symm
    · refine ⟨_, stem_mem_cond hU hs ha, .inr ⟨pair_ne_empty _ _, ?_, fun q hq hs' he ↦
        (h ⟨q, hq, hs', ?_⟩).elim⟩⟩
      · simp only [St, pairFst_pair, pairSnd_pair, and_self]
      · rwa [pairSnd_pair] at he
  have hsurj (p) (hp : p ∈ cond V U) : ∃ w ∈ labels V R, apply d w = p := by
    have hw : ZFSet.pair (stem p) (apply f p) ∈ labels V R := by
      obtain ⟨s, hs, F, hF, a, ha, E, hE, hn, he⟩ := exists_of_mem_cond hp
      refine ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.2 ⟨?_, apply_mem_codomain hfi.1 hp⟩)
      rw [he]
      simp only [stem, pairFst_pair, pairSnd_pair]
      exact ZFSet.pair_mem_prod.2 ⟨hs, ha⟩
    refine ⟨_, hw, ?_⟩
    rcases hdD _ hw with ⟨h, -⟩ | ⟨-, -, h⟩
    · exact (pair_ne_empty _ _ h).elim
    · refine h p hp ⟨?_, ?_⟩ ?_ <;> simp only [stem, pairFst_pair, pairSnd_pair]
  obtain ⟨r, hr, hrs, hc⟩ := exists_copy (mix hU) hd hW hdf hsurj
  refine ⟨r, hr, hrs, U, hU, d, hd, hu, hrow, hdf, hsurj, ?_, fun w hw ↦ ?_, fun w hw w' hw' ↦
    (hc.rel w hw w' hw').trans (mix_le hU (hc.value hw) (hc.value hw'))⟩
  · rcases hdD _ (ZFSet.mem_insert _ _) with ⟨-, h⟩ | ⟨h, -⟩
    · exact h
    · exact (h rfl).elim
  · rcases hdD w hw with ⟨rfl, h⟩ | ⟨-, h, -⟩
    · rw [h]
      simp only [pairFst_pair, pairSnd_pair, pairFst_empty, pairSnd_empty, and_self]
    · exact h

/-- The iterand given by the rule. -/
theorem Rule.copy (h : Rule V W β g r) : ∃ U, ∃ hU : U ∈ V, ∃ d, Ultra V U ∧
    ((∃ U' ∈ V, Ultra V U' ∧ ∀ ξ ∈ β, row W g ξ ∈ U') → ∀ ξ ∈ β, row W g ξ ∈ U) ∧
    apply d ∅ = (mix hU).one ∧
    (∀ w ∈ W, pairFst (pairFst (apply d w)) = pairFst (pairFst w) ∧
      pairFst (pairSnd (apply d w)) = pairSnd (pairFst w)) ∧ Copy (mix hU) d W r := by
  obtain ⟨U, hU, d, hd, hu, hrow, hf, hs, h1, hst, hr⟩ := h
  exact ⟨U, hU, d, hu, hrow, h1, hst, hd, hf, hs, fun w hw w' hw' ↦ (hr w hw w' hw').trans
    (mix_le hU (apply_mem_codomain hf hw) (apply_mem_codomain hf hw')).symm⟩

/-- Labels with the same stem have a common lower bound. -/
theorem Rule.linked (h : Rule V W β g r) {w w' : ZFSet.{u}} (hw : w ∈ W) (hw' : w' ∈ W)
    (he : pairFst w = pairFst w') : ∃ v ∈ W, ZFSet.pair v w ∈ r ∧ ZFSet.pair v w' ∈ r := by
  obtain ⟨U, hU, d, -, -, -, hs, hc⟩ := h.copy
  refine hc.compat hw hw' (mix_compat hU (hc.value hw) (hc.value hw') ?_)
  rw [stem, stem, (hs w hw).1, (hs w hw).2, (hs w' hw').1, (hs w' hw').2, he]

/-- **The new reals of a stage.** Let `H` be a filter of labels which meets the dense sets of the
model. The union of the first parts of the stems is infinite, decides the sets of natural numbers
of the model and is almost contained in the earlier rows, if these belong to an ultrafilter. The
union of the second parts splits the convergent sequences of the model. -/
theorem Rule.reals (h : Rule V W β g r) (hW : W ∈ V) {H : ZFSet.{u}} (hH : H ⊆ W)
    (hup : ∀ w ∈ H, ∀ w' ∈ W, ZFSet.pair w w' ∈ r → w' ∈ H)
    (hd : ∀ w ∈ H, ∀ w' ∈ H, ∃ v ∈ H, ZFSet.pair v w ∈ r ∧ ZFSet.pair v w' ∈ r)
    (hm : ∀ D ∈ V, (∀ w ∈ W, ∃ v ∈ D, v ∈ W ∧ ZFSet.pair v w ∈ r) → ∃ v ∈ H, v ∈ D)
    {Y O : ZFSet.{u}} (hY : ∀ n, n ∈ Y ↔ ∃ w ∈ H, n ∈ pairFst (pairFst w))
    (hO : ∀ z, z ∈ O ↔ ∃ w ∈ H, z ∈ pairSnd (pairFst w)) :
    IsInfiniteSubOmega Y ∧
    (∀ A ∈ V, A ⊆ ZFSet.omega → AlmostSubset Y A ∨ AlmostSubset Y (ZFSet.omega \ A)) ∧
    ((∃ U' ∈ V, Ultra V U' ∧ ∀ ξ ∈ β, row W g ξ ∈ U') → ∀ ξ ∈ β, AlmostSubset Y (row W g ξ)) ∧
    SplitsOld V O := by
  obtain ⟨U, hU, d, hu, hrow, -, hs, hc⟩ := h.copy
  have hG := hc.generic hW hH hup hd hm
  have hG1 := (prodPoset_fst_generic hG).1
  obtain ⟨-, hG2, hsp⟩ := prod_generic_split hG
  obtain ⟨h1, h2⟩ := mathias_real hu hU hG1 (Y := Y) fun n ↦ by
    rw [hY]
    constructor
    · rintro ⟨w, hw, hn⟩
      obtain ⟨s, -, F, -, a, ha, E, hE, hN, he⟩ := exists_of_mem_cond (hc.value (hH hw))
      refine ⟨s, F, ⟨_, mem_sepP.2 ⟨ha, hE, hN⟩, w, hw, he⟩, ?_⟩
      rw [← (hs w (hH hw)).1, he] at hn
      simpa only [pairFst_pair] using hn
    · rintro ⟨s, F, ⟨q, -, w, hw, he⟩, hn⟩
      refine ⟨w, hw, ?_⟩
      rw [← (hs w (hH hw)).1, he]
      simpa only [pairFst_pair] using hn
  have hsnd {e : ZFSet.{u}} (he : e ∈ (prodInr (mathiasPrikryPoset V U hU) (OpenPoset V)).preimage
      {p | ∃ w ∈ H, apply d w = p}) : ∃ q, ∃ w ∈ H, apply d w = ZFSet.pair q e :=
    ⟨_, (hsp _ _).2 ⟨(prod_generic_split hG).1.one_mem, he⟩⟩
  refine ⟨h1, fun A hA hAw ↦ ?_, fun h ξ hξ ↦ h2 _ (hrow h ξ hξ),
    splitsOld_of_generic hG2 fun z ↦ ?_⟩
  · exact (hu.ultra A ((mem_powersetIn omega_mem).2 ⟨hA, hAw⟩)).imp (h2 _) (h2 _)
  · rw [hO]
    constructor
    · rintro ⟨w, hw, hn⟩
      obtain ⟨s, -, F, -, a, -, E, -, -, he⟩ := exists_of_mem_cond (hc.value (hH hw))
      refine ⟨a, E, ((hsp _ _).1 ⟨w, hw, he⟩).2, ?_⟩
      rw [← (hs w (hH hw)).2, he] at hn
      simpa only [pairFst_pair, pairSnd_pair] using hn
    · rintro ⟨a, E, hq, hn⟩
      obtain ⟨q, w, hw, he⟩ := hsnd hq
      refine ⟨w, hw, ?_⟩
      rw [← (hs w (hH hw)).2, he]
      simpa only [pairFst_pair, pairSnd_pair] using hn

end TopologyByExample.Forcing.ProductModel
