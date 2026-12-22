/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Miller.Stage
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# The tree poset as an iterand

For a forcing `P` in `M` we define names for the tree poset of `M[G]`, uniformly in `P`. A name
for a subset of a set whose elements have names in `C` can be taken to be a subset of `C × P`.
Starting from the canonical names for the elements of `ω₁ × 2`, a few steps of this kind give a
set of names for all conditions.

The names for ordinals suffice if `P` preserves `ω₁`. If it does not, the iterand is the poset
with one condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

/-! ### Sets of names -/

section Pool

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The names whose elements are named by elements of `C`. -/
def powN (P C : ZFSet.{u}) : ZFSet.{u} := powersetIn M (ZFSet.prod C P)

/-- The canonical names for pairs of elements named by elements of `C` and `D`. -/
def pairN (C D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : C × D ↦ opairName ∅ p.1.val p.2.val

/-- The canonical names of the elements of `X`. -/
def checkN (X : ZFSet.{u}) : ZFSet.{u} := dom (check ∅ X)

/-- Names for all nodes. -/
def nodeN (P : ZFSet.{u}) : ZFSet.{u} :=
  let C := powN M P (checkN (ZFSet.prod (aleph1In M) (zfNat 2)))
  pairN (powN M P C) C

/-- Names for all elements of promises. -/
def promN (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (checkN (aleph1In M)) (powN M P (nodeN M P))

/-- Names for all conditions. -/
def pool (P : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (nodeN M P)) (powN M P (powN M P (promN M P)))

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

/-- The product `ω₁ × 2` is in the model. -/
theorem square_mem : ZFSet.prod (aleph1In M) (zfNat 2) ∈ M := prod_mem aleph1In_mem (zfNat_mem 2)

/-- The set of names for nodes is in the model. -/
theorem nodeN_mem (hP : P ∈ M) : nodeN M P ∈ M :=
  have h := powN_mem hP (checkN_mem square_mem)
  pairN_mem (powN_mem hP h) h

/-- The set of names for elements of promises is in the model. -/
theorem promN_mem (hP : P ∈ M) : promN M P ∈ M :=
  pairN_mem (checkN_mem aleph1In_mem) (powN_mem hP (nodeN_mem hP))

/-- The set of names for conditions is in the model. -/
theorem pool_mem (hP : P ∈ M) : pool M P ∈ M :=
  pairN_mem (powN_mem hP (nodeN_mem hP)) (powN_mem hP (powN_mem hP (promN_mem hP)))

/-- A binary operation is definable if membership in its values is. -/
private theorem definable3_value {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ a ∈ M, ∀ b ∈ M, F a b ∈ M) (h : DefinablePred M (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2))) :
    Definable3 M (fun y a b ↦ y = F a b) := by
  have h' : Definable3 M (fun a b y ↦ y = F a b) :=
    (DefinablePred.eq_value_of_mem (fun ha hb ↦ hm _ ha _ hb) h).of_iff fun _ _ ↦ Iff.rfl
  exact (h'.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

private theorem defTerm_powN {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm M s)
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ powN M (s ρ) (t ρ)) := by
  refine .app2 (F := powN M) (definable3_value (fun a ha b hb ↦ powN_mem ha hb) ?_)
    (fun a ha b hb ↦ powN_mem ha hb) hs ht
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∃ c ∈ ρ 2, ∃ p ∈ ρ 1,
      z = ZFSet.pair c p) := .ball 0 (.bex 3 (.bex 3 (PureDelta0.isPair 1 0 2)))
  refine hR.toDefinablePred.of_iff fun ρ hρ ↦ ?_
  rw [mem_powN (hρ 1) (hρ 2)]
  exact ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
    fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩

private theorem defTerm_pairN {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm M s)
    (ht : DefTerm M t) : DefTerm M (fun ρ ↦ pairN (s ρ) (t ρ)) := by
  refine .app2 (F := pairN) (definable3_value (fun a ha b hb ↦ pairN_mem ha hb) ?_)
    (fun a ha b hb ↦ pairN_mem ha hb) hs ht
  refine (DefinablePred.bex trans 1 (DefinablePred.bex trans 3
    ((definable3_opairName (empty_mem M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)))).of_iff
      fun ρ _ ↦ ?_
  rw [mem_pairN]
  exact Iff.rfl

/-- The set of names is uniformly definable from the forcing. -/
theorem definable_pool : Definable2 M (fun P y ↦ y = pool M P) := by
  have hP : DefTerm M (fun ρ ↦ ρ 0) := .var 0
  have h1 := defTerm_powN hP (.const (checkN_mem (M := M) square_mem))
  have hn := defTerm_powN hP (defTerm_pairN (defTerm_powN hP h1) h1)
  have h := defTerm_pairN hn (defTerm_powN hP (defTerm_powN hP
    (defTerm_pairN (.const (checkN_mem (M := M) aleph1In_mem)) hn)))
  exact (h.graph.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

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

/-- The elements of `nodeN M P` are names. -/
theorem isName_nodeN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ nodeN M P) : IsName P τ := by
  have h1 := checkN_mem (M := M) square_mem
  have h := fun τ hτ ↦ isName_powN (τ := τ) hP h1 (fun _ h ↦ isName_checkN h0 h) hτ
  exact isName_pairN h0 (fun _ ↦ isName_powN hP (powN_mem hP h1) h) h hτ

/-- The elements of `promN M P` are names. -/
theorem isName_promN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ promN M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_checkN h0)
    (fun _ ↦ isName_powN hP (nodeN_mem hP) fun _ ↦ isName_nodeN hP h0) hτ

/-- The elements of the pool are names. -/
theorem isName_pool (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ pool M P) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (nodeN_mem hP) fun _ ↦ isName_nodeN hP h0)
    (fun _ ↦ isName_powN hP (powN_mem hP (promN_mem hP)) fun _ ↦
      isName_powN hP (promN_mem hP) fun _ ↦ isName_promN hP h0) hτ

end Pool

/-! ### Evaluation of the names -/

section Eval

variable (M : CTM.{u}) (P : ForcingPoset M.carrier)
variable {C σ : ZFSet.{u}}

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
    obtain ⟨hρ, -, h⟩ := pair_mem_sep.mp hp
    exact ⟨ρ, hρ, rfl, (ht ρ hρ).mpr ⟨p, hpG, h⟩⟩
  · rintro ⟨ρ, hρ, rfl, h⟩
    obtain ⟨p, hpG, h⟩ := (ht ρ hρ).mp h
    exact ⟨ρ, p, pair_mem_sep.mpr ⟨hρ, hG.subset hpG, h⟩, hpG, rfl⟩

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

variable (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)

include h1

/-- All nodes of the extension have names in `nodeN` if `ω₁` is preserved. -/
theorem covers_nodeN : Covers G (nodeN M.carrier P.P) (nodes (M.extend P hG).carrier) := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have h0P := hG.subset h0
  have hC := checkN_mem (M := M.carrier) square_mem
  have hc := fun τ hτ ↦ isName_powN (τ := τ) P.P_mem hC (fun _ h ↦ isName_checkN h0P h) hτ
  have hb : Covers G (powN M.carrier P.P (checkN (ZFSet.prod (aleph1In M.carrier) (zfNat 2))))
      (binPairs (M.extend P hG).carrier) :=
    (covers_checkN M ho hG _).pow M hG hC (fun _ ↦ isName_checkN h0P) fun y hy ↦ by
      have := (mem_powersetIn (square_mem (M := (M.extend P hG).carrier))).mp hy
      rwa [h1] at this
  refine Covers.pair h0 (hb.pow M hG (powN_mem P.P_mem hC) hc 
    (Y := trees (M.extend P hG).carrier) fun y hy ↦ ?_)
    hb fun z hz ↦ ?_
  · exact (mem_powersetIn binPairs_mem).mp (ZFSet.sep_subset hy)
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- All promises of the extension have names in the pool if `ω₁` is preserved. -/
theorem covers_proms : Covers G (powN M.carrier P.P (promN M.carrier P.P))
    (proms (M.extend P hG).carrier) := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have h0P := hG.subset h0
  have hf : Covers G (powN M.carrier P.P (nodeN M.carrier P.P))
      (fins (M.extend P hG).carrier) :=
    (covers_nodeN M ho hG h1).pow M hG (nodeN_mem P.P_mem) (fun _ ↦ isName_nodeN P.P_mem h0P)
      fun y hy ↦ ⟨trans fins_mem hy, (mem_fins.mp hy).1⟩
  refine (Covers.pair h0 (covers_checkN M ho hG _) hf fun _ h ↦ h).pow M hG
    (promN_mem P.P_mem) (fun _ ↦ isName_promN P.P_mem h0P) fun y hy ↦ ?_
  obtain ⟨hy, hs, -⟩ := mem_proms.mp hy
  exact ⟨hy, h1 ▸ hs⟩

end Eval

end TopologyByExample.Forcing.TreePoset
