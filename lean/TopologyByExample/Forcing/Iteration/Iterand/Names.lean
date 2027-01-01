/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Sets of names for the conditions of an iterand

A countable support iteration over a model `M` needs for each stage `P` a set of `P`-names which
contains a name for each condition of the iterand. We define the operations by which such sets are
built.

* `checkN X` is the set of canonical names of the elements of `X`.
* `powN M P C` is the set of all names in `M` whose elements are named by elements of `C`, and
  `niceN M C P le` is the set of nice names among them, which are given by antichains.
* `pairN C D` is the set of names for pairs of elements named by elements of `C` and `D`.

Each of these sets belongs to `M` and is definable from `P`. If the names in `C` cover a set `X` of
an extension, then `powN M P C` covers the subsets of `X` in the extension (`Covers.pow`). Every
name for a subset of `X` is equivalent to a nice name (`exists_niceN`).

A bookkeeping function `b` gives the set `entry b β` for the stage `β`, and this set is definable
from `β`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel

section Names

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The names whose elements are named by elements of `C`. -/
def powN (P C : ZFSet.{u}) : ZFSet.{u} := powersetIn M (ZFSet.prod C P)

/-- The canonical names for pairs of elements named by elements of `C` and `D`. -/
def pairN (C D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : C × D ↦ opairName ∅ p.1.val p.2.val

/-- The canonical names of the elements of `X`. -/
def checkN (X : ZFSet.{u}) : ZFSet.{u} := dom (check ∅ X)

variable {M} {P le C D X x y z σ τ : ZFSet.{u}}

/-- The defining property of `powN`. -/
theorem mem_powN (hP : P ∈ M) (hC : C ∈ M) : x ∈ powN M P C ↔ x ∈ M ∧ x ⊆ ZFSet.prod C P :=
  mem_powersetIn (prod_mem hC hP)

/-- `powN` is in the model. -/
theorem powN_mem (hP : P ∈ M) (hC : C ∈ M) : powN M P C ∈ M := powersetIn_mem (prod_mem hC hP)

/-- The defining property of `pairN`. -/
theorem mem_pairN : x ∈ pairN C D ↔ ∃ σ ∈ C, ∃ τ ∈ D, x = opairName ∅ σ τ := by
  rw [pairN, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨σ, τ⟩, rfl⟩
    exact ⟨σ, σ.property, τ, τ.property, rfl⟩
  · rintro ⟨σ, hσ, τ, hτ, rfl⟩
    exact ⟨⟨⟨σ, hσ⟩, τ, hτ⟩, rfl⟩

/-- `pairN` is in the model. -/
theorem pairN_mem (hC : C ∈ M) (hD : D ∈ M) : pairN C D ∈ M := by
  have h0 := empty_mem M
  have hR : Definable2 M (fun p y ↦ ∃ σ ∈ C, ∃ τ ∈ D, p = ZFSet.pair σ τ ∧
      y = opairName ∅ σ τ) :=
    (DefinablePred.bex_const trans hC (DefinablePred.bex_const trans hD
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and ((definable3_opairName h0).reindex
        (fun | 0 => 1 | 1 => 0 | _ => 3))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨b, hb, h⟩ := replacement_of_definable hR (prod_mem hC hD) fun p hp ↦ by
    obtain ⟨σ, hσ, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp hp
    refine ⟨_, ⟨opairName_mem h0 (trans hC hσ) (trans hD hτ), σ, hσ, τ, hτ, rfl, rfl⟩, ?_⟩
    rintro _ ⟨-, σ', -, τ', -, he, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  refine (show b = pairN C D from ZFSet.ext fun y ↦ ?_) ▸ hb
  rw [h, mem_pairN]
  constructor
  · rintro ⟨-, _, -, σ, hσ, τ, hτ, -, rfl⟩
    exact ⟨σ, hσ, τ, hτ, rfl⟩
  · rintro ⟨σ, hσ, τ, hτ, rfl⟩
    exact ⟨opairName_mem h0 (trans hC hσ) (trans hD hτ), _,
      ZFSet.pair_mem_prod.mpr ⟨hσ, hτ⟩, σ, hσ, τ, hτ, rfl, rfl⟩

/-- The defining property of `checkN`. -/
theorem mem_checkN : x ∈ checkN X ↔ ∃ y ∈ X, x = check ∅ y := by
  rw [checkN, mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨y, hy, he⟩ := mem_check.mp hb
    exact ⟨y, hy, (ZFSet.pair_inj.mp he).1⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨∅, mem_check.mpr ⟨y, hy, rfl⟩⟩

/-- `checkN` is in the model. -/
theorem checkN_mem (hX : X ∈ M) : checkN X ∈ M := dom_mem (check_mem (empty_mem M) hX)

/-- A binary operation is definable if membership in its values is. -/
private theorem definable3_value {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ a ∈ M, ∀ b ∈ M, F a b ∈ M) (h : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2))) :
    Definable3 M (fun y a b ↦ y = F a b) := by
  have h' : Definable3 M (fun a b y ↦ y = F a b) :=
    (DefinablePred.eq_value_of_mem (fun ha hb ↦ hm _ ha _ hb) h).of_iff fun _ _ ↦ Iff.rfl
  exact (h'.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

theorem defTerm_powN {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm M s)
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ powN M (s ρ) (t ρ)) := by
  refine .app2 (F := powN M) (definable3_value (fun a ha b hb ↦ powN_mem ha hb) ?_)
    (fun a ha b hb ↦ powN_mem ha hb) hs ht
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∃ c ∈ ρ 2, ∃ p ∈ ρ 1,
      z = ZFSet.pair c p) := .ball 0 (.bex 3 (.bex 3 (PureDelta0.isPair 1 0 2)))
  refine hR.toDefinablePred.of_iff fun ρ hρ ↦ ?_
  rw [mem_powN (hρ 1) (hρ 2)]
  exact ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
    fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩

theorem defTerm_pairN {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm M s)
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ pairN (s ρ) (t ρ)) := by
  refine .app2 (F := pairN) (definable3_value (fun a ha b hb ↦ pairN_mem ha hb) ?_)
    (fun a ha b hb ↦ pairN_mem ha hb) hs ht
  refine (DefinablePred.bex trans 1 (DefinablePred.bex trans 3
    ((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)))).of_iff
      fun ρ _ ↦ ?_
  rw [mem_pairN]
  exact Iff.rfl

/-- If `C` consists of names, so does `powN M P C`. -/
theorem isName_powN (hP : P ∈ M) (hC : C ∈ M) (h : ∀ τ ∈ C, IsName P τ) (hτ : τ ∈ powN M P C) :
    IsName P τ := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hσ, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_powN hP hC).mp hτ).2 hz)
  exact ⟨σ, p, rfl, hp, h σ hσ⟩

/-- If `C` and `D` consist of names, so does `pairN C D`. -/
theorem isName_pairN (h0 : ∅ ∈ P) (hC : ∀ τ ∈ C, IsName P τ) (hD : ∀ τ ∈ D, IsName P τ)
    (hτ : τ ∈ pairN C D) : IsName P τ := by
  obtain ⟨σ, hσ, ρ, hρ, rfl⟩ := mem_pairN.mp hτ
  exact isName_opairName h0 (hC σ hσ) (hD ρ hρ)

/-- The elements of `checkN X` are names. -/
theorem isName_checkN (h0 : ∅ ∈ P) (hτ : τ ∈ checkN X) : IsName P τ := by
  obtain ⟨y, -, rfl⟩ := mem_checkN.mp hτ
  exact isName_check h0 y

/-- The nice names with elements from `C`: for each `c ∈ C` the conditions which are paired with
`c` form an antichain. -/
def niceN (M : Set ZFSet.{u}) [TransitiveModel M] (C P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun τ ↦ ∀ c ∈ C, ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair c p ∈ τ → ZFSet.pair c q ∈ τ → p ≠ q →
    ¬ ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) (powN M P C)

/-- The set of nice names belongs to the model. -/
theorem niceN_mem (hC : C ∈ M) (hP : P ∈ M) (hl : le ∈ M) : niceN M C P le ∈ M :=
  sep_mem_of_definable (by zfdef) (powN_mem hP hC)

/-- If `C` consists of names, so does the set of nice names. -/
theorem isName_niceN (hC : C ∈ M) (hP : P ∈ M) (h : ∀ τ ∈ C, IsName P τ)
    (hτ : τ ∈ niceN M C P le) : IsName P τ := isName_powN hP hC h (ZFSet.mem_sep.mp hτ).1

/-- The canonical name of a subset of `X` is nice. -/
theorem check_mem_niceN (hX : X ∈ M) (hP : P ∈ M) (h0 : ∅ ∈ P) (hx : x ∈ M) (h : x ⊆ X) :
    check ∅ x ∈ niceN M (checkN X) P le := by
  refine ZFSet.mem_sep.mpr ⟨(mem_powN hP (checkN_mem hX)).mpr
    ⟨check_mem (empty_mem M) hx, fun z hz ↦ ?_⟩, fun _ _ _ _ _ _ h₁ h₂ hne ↦ ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨s, h hs, rfl⟩, h0⟩
  · obtain ⟨_, _, h₁⟩ := mem_check.mp h₁
    obtain ⟨_, _, h₂⟩ := mem_check.mp h₂
    exact (hne ((ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm)).elim

/-- The set of nice names is definable from the forcing. -/
theorem definable_niceN (hC : C ∈ M) :
    DefinablePred M fun ρ ↦ ρ 2 = niceN M C (ρ 0) (ρ 1) := by
  apply DefinablePred.eq_value_of_mem (fun hP hl ↦ niceN_mem hC hP hl)
  have h : DefinablePred M fun ρ ↦ (∀ z ∈ ρ 0, ∃ c ∈ C, ∃ p ∈ ρ 1, z = ZFSet.pair c p) ∧
      ∀ c ∈ C, ∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ZFSet.pair c p ∈ ρ 0 → ZFSet.pair c q ∈ ρ 0 → p ≠ q →
        ¬ ∃ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 ∧ ZFSet.pair r q ∈ ρ 2 := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  rw [niceN, ZFSet.mem_sep, mem_powN (hρ 1) hC]
  exact and_congr_left fun _ ↦ ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
    fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩

/-- The canonical name of the generic filter is definable from the set of conditions. -/
theorem definable_gDot : Definable2 M fun y P ↦ y = gDot P ∅ := by
  have hck : Definable2 M fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M) (empty_mem M)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M, check ∅ x ∈ M := fun _ ↦ check_mem (empty_mem M)
  have h : Definable2 M fun y P ↦ (∀ z ∈ y, ∃ p ∈ P, z = ZFSet.pair (check ∅ p) p) ∧
      ∀ p ∈ P, ZFSet.pair (check ∅ p) p ∈ y := by zfdef [hck, hcm]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_gDot]
    exact ⟨h₁ z, fun ⟨p, hp, h⟩ ↦ h ▸ h₂ p hp⟩
  · rw [h]
    exact ⟨fun z hz ↦ mem_gDot.mp hz, fun p hp ↦ mem_gDot.mpr ⟨p, hp, rfl⟩⟩

/-- The canonical name of the generic filter for a set of conditions of the model. -/
theorem gDot_mem_of_mem (hP : P ∈ M) : gDot P ∅ ∈ M := by
  have hck : Definable2 M fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M) (empty_mem M)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M, check ∅ x ∈ M := fun _ ↦ check_mem (empty_mem M)
  have h : gDot P ∅ = ZFSet.pairSep (fun c p ↦ c = check ∅ p) (checkN P) P := by
    ext z
    rw [mem_gDot, ZFSet.mem_pairSep]
    exact ⟨fun ⟨p, hp, h⟩ ↦ ⟨_, mem_checkN.mpr ⟨p, hp, rfl⟩, p, hp, h, rfl⟩,
      fun ⟨_, _, p, hp, h, hc⟩ ↦ ⟨p, hp, hc ▸ h⟩⟩
  exact h ▸ pairSep_mem hck (checkN_mem hP) hP

end Names

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {C σ : ZFSet.{u}}

/-- The elements of `val G σ` satisfying a formula and named by elements of `C` form a set with a
name in `powN`. -/
theorem exists_powN {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (hC : C ∈ M.carrier)
    (hCn : ∀ τ ∈ C, IsName P.P τ) (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) :
    ∃ τ ∈ powN M.carrier P.P C, ∀ G, IsGeneric P G → ∀ x, x ∈ val G τ ↔
      ∃ ρ ∈ C, val G ρ = x ∧ R (envCons x fun _ ↦ val G σ) := by
  obtain ⟨φ, -, hφ⟩ := hR
  have hdef := definable_forces_cons M P φ (ν := fun _ ↦ σ) fun _ ↦ hσ
  let τ := ZFSet.pairSep (fun ρ q ↦ Forces P φ q (envCons ρ fun _ ↦ σ)) C P.P
  have hτ : τ ∈ M.carrier := pairSep_mem
    ((hdef.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl) hC P.P_mem
  refine ⟨τ, (mem_powN P.P_mem hC).mpr ⟨hτ, fun z hz ↦ ?_⟩, fun G hG x ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have ht (ρ) (hρ : ρ ∈ C) : R (envCons (val G ρ) fun _ ↦ val G σ) ↔
      ∃ p ∈ G, Forces P φ p (envCons ρ fun _ ↦ σ) := by
    have hm (i) : envCons ρ (fun _ ↦ σ) i ∈ M.carrier := by
      rcases i with _ | i
      exacts [trans hC hρ, hσ]
    have hn (i) : IsName P.P (envCons ρ (fun _ ↦ σ) i) := by
      rcases i with _ | i
      exacts [hCn ρ hρ, hσn]
    rw [← truth_lemma hG φ hm hn]
    have he : val G ∘ envCons ρ (fun _ ↦ σ) = envCons (val G ρ) fun _ ↦ val G σ := by
      funext i
      cases i <;> rfl
    rw [← he]
    exact (hφ (M.extend P hG).carrier trans _ fun i ↦ ⟨_, hm i, hn i, rfl⟩).symm
  rw [mem_val]
  constructor
  · rintro ⟨ρ, p, hp, hpG, rfl⟩
    obtain ⟨ρ', hρ, q, -, he, h⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ρ, hρ, rfl, (ht ρ hρ).mpr ⟨p, hpG, h⟩⟩
  · rintro ⟨ρ, hρ, rfl, h⟩
    obtain ⟨p, hpG, h⟩ := (ht ρ hρ).mp h
    exact ⟨ρ, p, ZFSet.mem_pairSep.mpr ⟨ρ, hρ, p, hG.subset hpG, rfl, h⟩, hpG, rfl⟩

/-- Every element of `X` is the value of a name in `C`. -/
def Covers (G : Set ZFSet.{u}) (C X : ZFSet.{u}) : Prop := ∀ x ∈ X, ∃ τ ∈ C, val G τ = x

variable {P} (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {D X Y y : ZFSet.{u}}

include hG

/-- If `C` covers `X`, then `powN` covers the subsets of `X` in the extension. -/
theorem Covers.pow (h : Covers G C X) (hC : C ∈ M.carrier) (hCn : ∀ τ ∈ C, IsName P.P τ)
    (hY : ∀ y ∈ Y, y ∈ (M.extend P hG).carrier ∧ y ⊆ X) :
    Covers G (powN M.carrier P.P C) Y := fun y hy ↦ by
  obtain ⟨⟨σ, hσ, hσn, rfl⟩, hyX⟩ := hY y hy
  obtain ⟨τ, hτ, hv⟩ := exists_powN M P (PureDelta0.mem 0 1) hC hCn hσ hσn
  refine ⟨τ, hτ, ZFSet.ext fun x ↦ (hv G hG x).trans ⟨fun ⟨_, _, _, h⟩ ↦ h, fun hx ↦ ?_⟩⟩
  obtain ⟨ρ, hρ, he⟩ := h x (hyX hx)
  exact ⟨ρ, hρ, he, hx⟩

omit hG in
/-- If `C` covers `X` and `D` covers `Y`, then `pairN C D` covers `X × Y`. -/
theorem Covers.pair (h0 : ∅ ∈ G) (h : Covers G C X) (h' : Covers G D Y)
    {Z : ZFSet.{u}} (hZ : Z ⊆ ZFSet.prod X Y) : Covers G (pairN C D) Z := fun z hz ↦ by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hZ hz)
  obtain ⟨σ, hσ, rfl⟩ := h x hx
  obtain ⟨τ, hτ, rfl⟩ := h' y hy
  exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, val_opairName h0⟩

include ho

/-- The canonical names cover `X`. -/
theorem covers_checkN (X : ZFSet.{u}) : Covers G (checkN X) X := fun x hx ↦
  ⟨_, mem_checkN.mpr ⟨x, hx, rfl⟩, val_check (ho ▸ hG.one_mem) x⟩

omit hG in
/-- A name for a pair of a set covered by `C` and a set covered by `D` is equivalent to a name in
`pairN (powN M P C) (powN M P D)`. -/
theorem exists_pairN {σ : ZFSet.{u}} (hC : C ∈ M.carrier) (hCn : ∀ τ ∈ C, IsName P.P τ)
    (hD : D ∈ M.carrier) (hDn : ∀ τ ∈ D, IsName P.P τ) (hσ : σ ∈ M.carrier)
    (hσn : IsName P.P σ) :
    ∃ τ ∈ pairN (powN M.carrier P.P C) (powN M.carrier P.P D), ∀ G, IsGeneric P G → ∀ a b,
      val G σ = ZFSet.pair a b → Covers G C a → Covers G D b → val G τ = val G σ := by
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_powN M P (.bex_pair 1 (PureDelta0.mem 2 1)) hC hCn hσ hσn
  obtain ⟨τ₂, hτ₂, hv₂⟩ := exists_powN M P (.bex_pair 1 (PureDelta0.mem 2 0)) hD hDn hσ hσn
  refine ⟨_, mem_pairN.mpr ⟨τ₁, hτ₁, τ₂, hτ₂, rfl⟩, fun G hG a b he ha hb ↦ ?_⟩
  rw [val_opairName (ho ▸ hG.one_mem), he]
  congr 1 <;> ext x
  · refine (hv₁ G hG x).trans ⟨fun ⟨_, _, _, _, _, h, hx⟩ ↦ ?_, fun hx ↦ ?_⟩
    · exact (ZFSet.pair_inj.mp (he.symm.trans h)).1 ▸ hx
    · obtain ⟨ρ, hρ, h⟩ := ha x hx
      exact ⟨ρ, hρ, h, a, b, he, hx⟩
  · refine (hv₂ G hG x).trans ⟨fun ⟨_, _, _, _, _, h, hx⟩ ↦ ?_, fun hx ↦ ?_⟩
    · exact (ZFSet.pair_inj.mp (he.symm.trans h)).2 ▸ hx
    · obtain ⟨ρ, hρ, h⟩ := hb x hx
      exact ⟨ρ, hρ, h, a, b, he, hx⟩

end Eval

/-- A name for a subset of `X` is equivalent to a nice name. -/
theorem exists_niceN (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    {X σ : ZFSet.{u}} (hX : X ∈ M.carrier) (hσ : σ ∈ M.carrier) (hn : IsName P.P σ) :
    ∃ τ ∈ niceN M.carrier (checkN X) P.P P.le, ∀ G, IsGeneric P G → val G σ ⊆ X →
      val G τ = val G σ := by
  obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M P hX hσ hn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hP := P.P_mem
  have hC := checkN_mem hX
  have hr := ran_mem hFM
  have hck : Definable2 M.carrier fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M.carrier) (empty_mem _)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  let τ := ZFSet.pairSep (fun c q ↦ ∃ x ∈ X, c = check ∅ x ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧
    q ∈ A) (checkN X) P.P
  have hτ : τ ∈ M.carrier := pairSep_mem (by zfdef [hck]) hC hP
  have hτi {x q} (hx : x ∈ X) : ZFSet.pair (check ∅ x) q ∈ τ ↔ q ∈ P.P ∧ q ∈ apply F x := by
    constructor
    · intro h
      obtain ⟨_, -, _, hq, he, y, hy, hc, A, -, hA, hqA⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have : x = y := by
        have h := congrArg (val {(∅ : ZFSet.{u})}) hc
        rwa [val_check rfl, val_check rfl] at h
      subst this
      exact ⟨hq, (apply_eq_of_mem hFn hA).symm ▸ hqA⟩
    · rintro ⟨hq, h⟩
      have hp := pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hx)
      exact ZFSet.mem_pairSep.mpr ⟨_, mem_checkN.mpr ⟨x, hx, rfl⟩, _, hq, rfl, x, hx, rfl, _,
        mem_ran.mpr ⟨x, hp⟩, hp, h⟩
  refine ⟨τ, ZFSet.mem_sep.mpr ⟨(mem_powN hP hC).mpr ⟨hτ, fun z hz ↦ ?_⟩,
    fun c hc p hp q hq h h' hne ↦ ?_⟩, fun G hG hs ↦ ZFSet.ext fun y ↦ ?_⟩
  · obtain ⟨c, hc, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hc, hq⟩
  · obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
    exact ((mem_antichainsIn P).mp (apply_mem_codomain hFf hx)).2.2 p ((hτi hx).mp h).2 q
      ((hτi hx).mp h').2 hne
  · have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [mem_val]
    constructor
    · rintro ⟨c, q, hz, hq, rfl⟩
      obtain ⟨_, hc, _, -, he, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
      rw [val_check h0]
      exact (hv x hx G hG).mpr ⟨q, ((hτi hx).mp hz).2, hq⟩
    · intro hy
      obtain ⟨q, hqF, hq⟩ := (hv y (hs hy) G hG).mp hy
      exact ⟨_, q, (hτi (hs hy)).mpr ⟨hG.subset hq, hqF⟩, hq, val_check h0 y⟩

/-- An operation on three sets is definable if membership in its values is. -/
theorem eq_value {M : Set ZFSet.{u}} [TransitiveModel M]
    {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ {β P le}, β ∈ M → P ∈ M → le ∈ M → F β P le ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M (fun ρ ↦ ρ 3 = F (ρ 0) (ρ 1) (ρ 2)) := by
  refine (DefinablePred.all ((DefinablePred.mem nonempty 0 4).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M, x ∈ ρ 3 ↔ x ∈ F (ρ 0) (ρ 1) (ρ 2)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 3) hx)).mp hx, fun hx ↦
      (h x (trans (hm (hρ 0) (hρ 1) (hρ 2)) hx)).mpr hx⟩
  · intro h x _
    rw [h]

end TopologyByExample.Forcing.Iterand

namespace TopologyByExample.Forcing.PartitionForcing

/-! ### Bookkeeping functions -/

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The value of the bookkeeping function `b` at `β`. -/
def entry (b β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ z ∈ y) (ZFSet.sUnion (ran b))

/-- The values of a bookkeeping function of the model belong to the model. -/
theorem entry_mem {b β : ZFSet.{u}} (hb : b ∈ M) (hβ : β ∈ M) : entry b β ∈ M := by
  have hr := ran_mem hb
  exact sep_mem_of_definable (by zfdef) (sUnion_mem hr)

/-- Membership in the value of the bookkeeping function at `β`. -/
theorem mem_entry {b β z : ZFSet.{u}} : z ∈ entry b β ↔ ∃ y, ZFSet.pair β y ∈ b ∧ z ∈ y := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, _, h⟩ ↦ ⟨y, h⟩, fun ⟨y, h, hz⟩ ↦ ?_⟩
  have hy := mem_ran.mpr ⟨β, h⟩
  exact ⟨ZFSet.mem_sUnion.mpr ⟨y, hy, hz⟩, y, hy, h, hz⟩

/-- The entry at `β` is the value of the bookkeeping function there. -/
theorem entry_eq {b β y : ZFSet.{u}} (hb : IsFunction b) (h : ZFSet.pair β y ∈ b) :
    entry b β = y :=
  ZFSet.ext fun _ ↦ mem_entry.trans ⟨fun ⟨_, h', hz⟩ ↦ hb.2 _ _ _ h' h ▸ hz, fun hz ↦ ⟨y, h, hz⟩⟩

/-- The value of a bookkeeping function is definable from the index. -/
theorem definable_entry {b : ZFSet.{u}} (hb : b ∈ M) : Definable2 M fun y β ↦ y = entry b β := by
  have hr := ran_mem hb
  have h : Definable2 M fun y β ↦ ∀ z ∈ M, z ∈ y ↔ ∃ x ∈ ran b, ZFSet.pair β x ∈ b ∧ z ∈ x := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z _ ↦ ?_⟩
  · rw [mem_entry]
    constructor
    · intro hz
      obtain ⟨x, -, hx⟩ := (h z (trans (hρ 0) hz)).mp hz
      exact ⟨x, hx⟩
    · rintro ⟨x, hx, hz⟩
      have hx' := mem_ran.mpr ⟨_, hx⟩
      exact (h z (trans (trans hr hx') hz)).mpr ⟨x, hx', hx, hz⟩
  · rw [h, mem_entry]
    exact ⟨fun ⟨x, hx, hz⟩ ↦ ⟨x, mem_ran.mpr ⟨_, hx⟩, hx, hz⟩, fun ⟨x, _, hx⟩ ↦ ⟨x, hx⟩⟩

end TopologyByExample.Forcing.PartitionForcing
