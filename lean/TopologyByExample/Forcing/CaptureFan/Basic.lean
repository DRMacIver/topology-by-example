/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Narrow
public import TopologyByExample.Forcing.CreatureQSet.Poset
public import TopologyByExample.Forcing.Proper.LaverDecision
public import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Laver trees with successors in an ultrafilter

A system assigns a nonprincipal ultrafilter to each finite sequence in the ground model.
We order by inclusion the Laver trees whose successor sets above the stem are large in
the corresponding ultrafilters. The intersection of two trees with the same stem is again
a condition, with the same stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel
open CreatureQSet (lab lab_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t v U A B S T : ZFSet.{u}}

/-- A definable assignment of a nonprincipal ultrafilter to each finite sequence. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The filter prescribing the allowed sets of successors. -/
  fan : ZFSet.{u} → ZFSet.{u}
  mem : ∀ t ∈ V, fan t ∈ V
  defn : Definable2 V fun A t ↦ A = fan t
  ultra : ∀ t ∈ finSeqs ZFSet.omega.{u}, Narrow.IsUltra V (fan t)

/-- The same ultrafilter at every node. -/
def const (hu : U ∈ V) (h : Narrow.IsUltra V U) : System V :=
  ⟨fun _ ↦ U, fun _ _ ↦ hu, by zfdef, fun _ _ ↦ h⟩

/-- An internal superset of a large set is large. -/
theorem upward (h : Narrow.IsUltra V U) (ha : A ∈ U) (hb : B ∈ V) (hbω : B ⊆ ZFSet.omega)
    (hab : A ⊆ B) : B ∈ U := by
  rcases h.ultra _ ((mem_powersetIn omega_mem).mpr ⟨hb, hbω⟩) with hB | hB
  · exact hB
  obtain ⟨k, -, -, hk⟩ := h.unbounded _ (h.inter _ ha _ hB) _ (zfNat_mem_omega 0)
  obtain ⟨hka, hkb⟩ := ZFSet.mem_inter.mp hk
  exact ((ZFSet.mem_sdiff.mp hkb).2 (hab hka)).elim

namespace System

variable (F : System V)

/-- A stem with large successor sets at every node extending it. -/
def Stem (T s : ZFSet.{u}) : Prop :=
  s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧ ∀ t ∈ T, s ⊆ t → lab T t ∈ F.fan t

/-- Stems are definable in the model. -/
theorem definable_stem : Definable2 V F.Stem := by
  unfold Stem
  zfdef [F.defn, F.mem, DefTerm.lab (.var 1) (.var 0)]

/-- The trees meeting the successor requirements. -/
def trees : ZFSet.{u} := ZFSet.sep (fun T ↦ ∃ s ∈ T, F.Stem T s) (laverP V)

/-- Characterisation of the trees in the forcing. -/
theorem mem_trees : T ∈ F.trees ↔ IsLaverTree V T ∧ ∃ s, F.Stem T s := by
  rw [trees, ZFSet.mem_sep, mem_laverP]
  exact and_congr_right fun _ ↦ ⟨fun ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, fun ⟨s, hs⟩ ↦ ⟨s, hs.1, hs⟩⟩

/-- The collection of trees belongs to the model. -/
theorem trees_mem : F.trees ∈ V :=
  sep_mem_of_definable (by zfdef [F.definable_stem]) laverP_mem

/-- The full tree has stem the empty sequence. -/
theorem stem_full : F.Stem (finSeqs ZFSet.omega) ∅ := by
  refine ⟨empty_mem_finSeqs_omega, fun _ _ ↦ Or.inr (fun _ h ↦ (ZFSet.notMem_empty _ h).elim),
    fun t ht _ ↦ ?_⟩
  have he : lab (finSeqs ZFSet.omega) t = ZFSet.omega :=
    ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans ⟨And.left, fun hk ↦ ⟨hk, snoc_mem_finSeqs ht hk⟩⟩
  rw [he]
  exact (F.ultra t ht).top

/-- Ultrafilter Laver forcing, ordered by inclusion. -/
def poset : ForcingPoset V where
  P := F.trees
  le := ZFSet.pairSep (fun S T ↦ S ⊆ T) F.trees F.trees
  one := finSeqs ZFSet.omega
  P_mem := F.trees_mem
  le_mem := pairSep_mem (by zfdef) F.trees_mem F.trees_mem
  one_mem := finSeqs_mem_of_mem omega_mem
  one_mem_P := F.mem_trees.mpr ⟨finSeqs_omega_isLaverTree, _, F.stem_full⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun _ h ↦ Filling.pair_mem_pairSep.mpr ⟨h, h, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, h₁⟩ := Filling.pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := Filling.pair_mem_pairSep.mp k
    exact Filling.pair_mem_pairSep.mpr ⟨hp, hr, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ h ↦ Filling.pair_mem_pairSep.mpr ⟨h,
    F.mem_trees.mpr ⟨finSeqs_omega_isLaverTree, _, F.stem_full⟩, (F.mem_trees.mp h).1.2.1⟩

/-- Conditions are Laver trees with a stem satisfying the successor requirements. -/
theorem mem_poset : T ∈ F.poset.P ↔ IsLaverTree V T ∧ ∃ s, F.Stem T s := F.mem_trees

/-- Stronger conditions are smaller trees. -/
theorem le_iff : F.poset.Le S T ↔ S ∈ F.poset.P ∧ T ∈ F.poset.P ∧ S ⊆ T :=
  Filling.pair_mem_pairSep

variable {F}

/-- A stem is an ordinary Laver stem. -/
theorem Stem.laver (hs : F.Stem T s) (ht : T ⊆ finSeqs ZFSet.omega) : IsLaverStem T s := by
  refine ⟨hs.1, hs.2.1, fun t htT hst n hn ↦ ?_⟩
  obtain ⟨k, hk, hnk, hkt⟩ := (F.ultra _ (ht htT)).unbounded _ (hs.2.2 t htT hst) n hn
  exact ⟨k, hk, hnk, (ZFSet.mem_sep.mp hkt).2⟩

/-- The stem is unique. -/
theorem Stem.unique (hs : F.Stem T s) (hT : T ∈ F.poset.P) (ht : F.Stem T t) : s = t := by
  have h := (F.mem_poset.mp hT).1.2.1
  exact (hs.laver h).unique h (ht.laver h)

/-- Stronger conditions extend the stem. -/
theorem Stem.mono (ht : F.Stem S t) (hle : F.poset.Le S T) (hs : F.Stem T s) : s ⊆ t := by
  obtain ⟨hS, hT, hST⟩ := F.le_iff.mp hle
  have h := (F.mem_poset.mp hT).1.2.1
  exact (ht.laver (F.mem_poset.mp hS).1.2.1).subset_of_tree_subset h hST (hs.laver h)

/-- Every node extending the stem gives a stronger condition with that node as stem. -/
theorem Stem.cone (hs : F.Stem T s) (hT : T ∈ F.poset.P) (ht : t ∈ T) (hst : s ⊆ t) :
    F.poset.Le (laverSubtree T t) T ∧ F.Stem (laverSubtree T t) t := by
  have h := (F.mem_poset.mp hT).1
  obtain ⟨hC, hct⟩ := isLaverTree_laverSubtree h (hs.laver h.2.1) ht hst
  have hstem : F.Stem (laverSubtree T t) t := by
    refine ⟨hct.1, hct.2.1, fun v hv htv ↦ ?_⟩
    have he : lab (laverSubtree T t) v = lab T v := by
      refine ZFSet.ext fun k ↦ ?_
      simp only [lab, laverSubtree, ZFSet.mem_sep]
      exact ⟨fun ⟨hk, hvk, _⟩ ↦ ⟨hk, hvk⟩, fun ⟨hk, hvk⟩ ↦
        ⟨hk, hvk, Or.inr fun _ h ↦ subset_snoc v k (htv h)⟩⟩
    rw [he]
    exact hs.2.2 v (laverSubtree_subset _ _ hv) (fun _ h ↦ htv (hst h))
  exact ⟨F.le_iff.mpr ⟨F.mem_poset.mpr ⟨hC, _, hstem⟩, hT, laverSubtree_subset _ _⟩, hstem⟩

/-- Intersections give common extensions of conditions with equal stem. -/
theorem Stem.inter (hs : F.Stem S s) (hS : S ∈ F.poset.P) (ht : F.Stem T s)
    (hT : T ∈ F.poset.P) : S ∩ T ∈ F.poset.P ∧ F.Stem (S ∩ T) s := by
  have h₁ := (F.mem_poset.mp hS).1
  have h₂ := (F.mem_poset.mp hT).1
  have hsub : S ∩ T ⊆ finSeqs ZFSet.omega := fun _ h ↦ h₁.2.1 (ZFSet.mem_inter.mp h).1
  have hstem : F.Stem (S ∩ T) s := by
    refine ⟨ZFSet.mem_inter.mpr ⟨hs.1, ht.1⟩, fun _ h ↦ hs.2.1 _ (ZFSet.mem_inter.mp h).1,
      fun t h hst ↦ ?_⟩
    obtain ⟨htS, htT⟩ := ZFSet.mem_inter.mp h
    have he : lab (S ∩ T) t = lab S t ∩ lab T t := by
      ext k
      simp only [lab, ZFSet.mem_sep, ZFSet.mem_inter]
      tauto
    rw [he]
    exact (F.ultra _ (hsub h)).inter _ (hs.2.2 _ htS hst) _ (ht.2.2 _ htT hst)
  refine ⟨F.mem_poset.mpr ⟨⟨inter_mem h₁.1 h₂.1, hsub, ?_, _, hstem.laver hsub⟩, _, hstem⟩,
    hstem⟩
  intro t h m hm
  obtain ⟨htS, htT⟩ := ZFSet.mem_inter.mp h
  exact ZFSet.mem_inter.mpr ⟨h₁.2.2.1 t htS m hm, h₂.2.2.1 t htT m hm⟩

end System

/-- Laver forcing using the fixed ultrafilter `U`. -/
def poset (hu : U ∈ V) (h : Narrow.IsUltra V U) : ForcingPoset V := (const hu h).poset

end TopologyByExample.Forcing.CaptureFan
