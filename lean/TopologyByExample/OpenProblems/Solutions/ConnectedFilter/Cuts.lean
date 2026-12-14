/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Zorn
import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.OpenProblems.Solutions.TbeOp0375.Independent

/-!
# Independent coordinates for Cvid's connected-set filter problem

Following G. Gruenhage, *Spaces in which the nondegenerate connected sets are the
cofinite sets*, Proc. Amer. Math. Soc. 122 (1994), Lemma 1.1, use pairs of disjoint
opens with a third label for their omitted boundary. Here we choose a maximal filter
preserving independence before defining the cuts. Failure to belong to this filter
is witnessed by a finite pattern, so each cut can use a coordinate of higher level
than all those needed to witness the failure.

The independent family and filter lemmas come from Lucas Wiman's solution of
TBE-OP-0375. This file was written by Codex (OpenAI GPT-6) under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Cardinal Function

namespace TopologyByExample.FilterCuts

open OpenProblems.Solutions.TbeOp0375

private abbrev X := ℕ × ℕ
private abbrev Request := Set X × X × X
private abbrev Index := ℕ × Request
private abbrev Family := Index → ℕ → Option Bool

private theorem independent : ∃ h : Family, FunIndependent h := by
  classical
  have hcard : #Index = #(Set ℕ) := by
    simp only [Index, Request, X, mk_prod, lift_id, mk_set, mk_nat, aleph0_mul_aleph0,
      two_power_aleph0, continuum_mul_aleph0, aleph0_mul_continuum]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard.le
  obtain ⟨g, hg⟩ := exists_funIndependent (M := ℕ) (V := Option Bool)
    (by rw [mk_nat]; exact mk_le_aleph0)
  refine ⟨fun i ↦ g (e i), fun E v ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg (E.image e) (v ∘ invFun e)
  refine ⟨n, fun i hi ↦ ?_⟩
  simpa only [comp_apply, leftInverse_invFun e.injective i] using
    hn (e i) (Finset.mem_image_of_mem e hi)

private abbrev Admissible (h : Family) (F : Filter X) :=
  Ind h Prod.snd F univ

private theorem maximal {h : Family} (hh : FunIndependent h) :
    ∃ F : Filter X, F ≤ cofinite ∧ Minimal (Admissible h) F := by
  obtain ⟨F, hF, hm⟩ := zorn_ge_nonempty₀ {G : Filter X | Admissible h G} (by
    intro C hC hc G hG
    have : Nonempty C := ⟨⟨G, hG⟩⟩
    refine ⟨⨅ i : C, i.val, Ind.iInf (fun i ↦ hC i.property) hc.directedOn.directed_val,
      fun H hH ↦ iInf_le _ (⟨H, hH⟩ : C)⟩) _ (ind_comap_fst hh (cofinite : Filter ℕ))
  refine ⟨F, hF.trans ?_, hm⟩
  rw [le_cofinite_iff_compl_singleton_mem]
  intro z
  refine mem_comap.mpr ⟨_, (finite_singleton z.1).compl_mem_cofinite, ?_⟩
  exact fun x hx he ↦ hx (congrArg Prod.fst (show x = z from he))

private structure Block (h : Family) (F : Filter X) (A : Set X) where
  support : Finset Index
  value : Index → Option Bool
  large : Set X
  mem : large ∈ F
  avoid : ∀ z ∈ large, z ∈ pattern h Prod.snd support value → z ∉ A

private theorem has_block {h : Family} {F : Filter X} (hm : Minimal (Admissible h) F)
    (A : Set X) (hA : A ∉ F) : Nonempty (Block h F A) := by
  have hf : ¬Ind h Prod.snd (F ⊓ 𝓟 A) univ := fun he ↦
    hA (hm.2 he inf_le_left (mem_inf_of_right (mem_principal_self A)))
  simp only [Ind, not_forall] at hf
  obtain ⟨E, -, v, U, hU, hmiss⟩ := hf
  rw [mem_inf_principal] at hU
  exact ⟨⟨E, v, _, hU, fun z hz hp ha ↦ hmiss ⟨z, hz ha, hp⟩⟩⟩

private structure Data where
  h : Family
  F : Filter X
  free : F ≤ cofinite
  ind : Admissible h F
  block : ∀ A ∉ F, Block h F A

private theorem has_data : Nonempty Data := by
  obtain ⟨h, hh⟩ := independent
  obtain ⟨F, hf, hm⟩ := maximal hh
  exact ⟨⟨h, F, hf, hm.1, fun A hA ↦ Classical.choice (has_block hm A hA)⟩⟩

namespace Data

variable (d : Data)

private abbrev Cut := {t : Request // t.1 ∉ d.F ∧ t.2.1 ≠ t.2.2}

private def witness (i : d.Cut) := d.block i.val.1 i.property.1

private def level (i : d.Cut) := (d.witness i).support.sup Prod.fst + 1

private def key (i : d.Cut) : Index := (d.level i, i.val)

private theorem key_injective : Injective d.key :=
  fun _ _ h ↦ Subtype.ext (congrArg Prod.snd h)

private theorem fresh {i t : d.Cut} (ht : d.level i ≤ d.level t) :
    d.key t ∉ (d.witness i).support := by
  intro h
  have hle : d.level t ≤ (d.witness i).support.sup Prod.fst :=
    Finset.le_sup (f := Prod.fst) h
  exact Nat.not_succ_le_self _ (ht.trans hle)

open scoped Classical in
private def label (i : d.Cut) (z : X) : Option Bool :=
  if z = i.val.2.1 then some false
  else if z = i.val.2.2 then some true
  else if z ∈ i.val.1 then some ((d.h (d.key i) z.2).getD false)
  else d.h (d.key i) z.2

private def Raw (i : d.Cut) (z : X) (b : Option Bool) : Prop :=
  z ≠ i.val.2.1 ∧ z ≠ i.val.2.2 ∧ d.h (d.key i) z.2 = b

private theorem bit {i : d.Cut} {z : X} {b : Bool} (h : d.Raw i z (some b)) :
    d.label i z = some b := by
  obtain ⟨hx, hy, hc⟩ := h
  simp [label, hx, hy, hc]

private theorem boundary {i : d.Cut} {z : X} (hz : z ∉ i.val.1) (h : d.Raw i z none) :
    d.label i z = none := by
  obtain ⟨hx, hy, hc⟩ := h
  simp [label, hx, hy, hz, hc]

private theorem realize {S : Set X} (hS : S ∈ d.F) (E : Finset Index) (v : Index → Option Bool)
    (K : Finset d.Cut) (w : d.Cut → Option Bool) (hk : ∀ t ∈ K, d.key t ∉ E) :
    ∃ z ∈ S, z ∈ pattern d.h Prod.snd E v ∧ ∀ t ∈ K, d.Raw t z (w t) := by
  classical
  let bad := ((fun t : d.Cut ↦ t.val.2.1) '' (K : Set d.Cut)) ∪
    ((fun t : d.Cut ↦ t.val.2.2) '' (K : Set d.Cut))
  have hb : bad.Finite := (K.finite_toSet.image _).union (K.finite_toSet.image _)
  obtain ⟨z, ⟨hz, hn⟩, hp⟩ := d.ind (E ∪ K.image d.key) (subset_univ _)
    (fun j ↦ if j ∈ E then v j else Function.extend d.key w (fun _ ↦ none) j)
    _ (inter_mem hS (d.free hb.compl_mem_cofinite))
  refine ⟨z, hz, fun j hj ↦ ?_, fun t ht ↦ ⟨?_, ?_, ?_⟩⟩
  · simpa only [ite_eq_left hj] using hp j (Finset.mem_union_left _ hj)
  · exact fun e ↦ hn (Or.inl ⟨t, ht, e.symm⟩)
  · exact fun e ↦ hn (Or.inr ⟨t, ht, e.symm⟩)
  · simpa only [ite_eq_right (hk t ht), d.key_injective.extend_apply] using
      hp (d.key t) (Finset.mem_union_right _ (Finset.mem_image_of_mem d.key ht))

end Data

/-- A filter on a countable set and graded cuts separating every pair on every
set outside the filter. Filter members realize all finite bit patterns and may
also meet a prescribed boundary at or below the levels of those bits. -/
public theorem exists_cuts :
    ∃ (I : Type) (c : I → ℕ × ℕ → Option Bool) (r : I → ℕ) (F : Filter (ℕ × ℕ)),
      (∀ S ∈ F, Set.Nontrivial S) ∧
      (∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
        ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∉ F, ∀ x y, x ≠ y → ∃ i, c i x = some false ∧ c i y = some true ∧
        ∀ z ∈ S, (c i z).isSome) := by
  classical
  obtain ⟨d⟩ := has_data
  refine ⟨d.Cut, d.label, d.level, d.F, ?_, ?_, ?_, ?_⟩
  · intro S hS
    have : d.F.NeBot := d.ind.neBot
    obtain ⟨x, hx⟩ := d.F.nonempty_of_mem hS
    obtain ⟨y, hy, hn⟩ :=
      d.F.nonempty_of_mem (inter_mem hS (d.free (finite_singleton x).compl_mem_cofinite))
    exact ⟨y, hy, x, hx, hn⟩
  · intro S hS K v
    obtain ⟨z, hz, -, h⟩ := d.realize hS ∅ (fun _ ↦ none) K (fun t ↦ some (v t)) (by simp)
    exact ⟨z, hz, fun t ht ↦ d.bit (h t ht)⟩
  · intro S hS i K v hi hr
    let b := d.witness i
    have hk : ∀ t ∈ insert i K, d.key t ∉ b.support := by
      intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact d.fresh le_rfl
      · exact d.fresh (hr t ht)
    obtain ⟨z, ⟨hz, hb⟩, hp, h⟩ := d.realize (inter_mem hS b.mem) b.support b.value
      (insert i K) (fun t ↦ if t = i then none else some (v t)) hk
    refine ⟨z, hz, d.boundary (b.avoid z hb hp) ?_, fun t ht ↦ d.bit ?_⟩
    · simpa only [ite_true, eq_self] using h i (Finset.mem_insert_self _ _)
    · have hn : t ≠ i := fun he ↦ hi (he ▸ ht)
      simpa only [ite_eq_right hn] using h t (Finset.mem_insert_of_mem ht)
  · intro S hS x y hxy
    let i : d.Cut := ⟨(S, x, y), hS, hxy⟩
    refine ⟨i, ?_, ?_, fun z hz ↦ ?_⟩
    · simp [Data.label, i]
    · simp [Data.label, i, hxy.symm]
    · simp [Data.label, i, hz]
      split_ifs <;> rfl

end TopologyByExample.FilterCuts
