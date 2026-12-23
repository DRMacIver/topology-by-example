/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Poset
public import TopologyByExample.Forcing.PartitionForcing.Different.Copy
public import TopologyByExample.Forcing.ProperModels.Bounded
import all TopologyByExample.Forcing.PartitionForcing.Different.Poset

/-!
# Codes for wide trees

Fix an injection `J` from the nodes into the natural numbers. We code a wide tree by the set of
the numbers of the nodes which do not belong to it. So the largest tree has the code `∅`, and
smaller trees have larger codes. The set of codes and their order are given by bounded formulas,
hence the forcing with wide trees can be used in countable support iterations. The poset of codes
is a copy of the forcing with wide trees in every model which contains `J`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel ProperIteration

variable {J T U k s t w x y f : ZFSet.{u}} {n : ℕ}

/-- The node `s` belongs to the tree with the code `x`. -/
def Keeps (J x s : ZFSet.{u}) : Prop := ∀ i ∈ x, ¬ ZFSet.pair s i ∈ J

/-- The tree with the code `x`. -/
def treeOf (J x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Keeps J x) full.{u}

/-- The code of the tree `T`. -/
def codeOf (J T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ s ∈ full.{u}, s ∉ T ∧ ZFSet.pair s i ∈ J) ZFSet.omega

/-- The function `f` lists different immediate successors of `t` in the tree with the code `x`. -/
def ListsAt (B J x k w t f : ZFSet.{u}) : Prop :=
  (∀ i ∈ k, ∃ v ∈ B, Keeps J x v ∧ ZFSet.pair i v ∈ f ∧ t ⊆ v ∧
    ∃ d ∈ w, ∃ d' ∈ w, d' = insert d d ∧ dom t = d ∧ dom v = d') ∧
  ∀ i ∈ k, ∀ j ∈ k, ∀ v ∈ B, Keeps J x v → ZFSet.pair i v ∈ f → ZFSet.pair j v ∈ f → i = j

/-- The set `x` codes a wide tree, as a bounded relation. -/
def IsCode (x B J F w : ZFSet.{u}) : Prop :=
  (∀ i ∈ x, ∃ s ∈ B, ZFSet.pair s i ∈ J) ∧ (∃ s ∈ B, Keeps J x s) ∧
  (∀ t ∈ B, Keeps J x t → ∀ s ∈ B, s ⊆ t → Keeps J x s) ∧
  (∀ s ∈ B, Keeps J x s → ∃ t ∈ B, Keeps J x t ∧ s ⊆ t ∧ s ≠ t) ∧
  ∀ k ∈ w, ∃ m ∈ w, ∀ s ∈ B, Keeps J x s → (∀ i ∈ m, i ∈ dom s) → ∃ f ∈ F, ListsAt B J x k w s f

private theorem pureDelta0_keeps (J x s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Keeps (ρ J) (ρ x) (ρ s)) :=
  (PureDelta0.ball x (PureDelta0.pair_mem (s + 1) 0 (J + 1)).not).of_iff fun _ ↦ Iff.rfl

private theorem pureDelta0_listsAt (B J x k w t f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ListsAt (ρ B) (ρ J) (ρ x) (ρ k) (ρ w) (ρ t) (ρ f)) :=
  ((PureDelta0.ball k (PureDelta0.bex (B + 1) ((pureDelta0_keeps (J + 2) (x + 2) 0).and
    ((PureDelta0.pair_mem 1 0 (f + 2)).and ((PureDelta0.subset (t + 2) 0).and
      (PureDelta0.bex (w + 2) (PureDelta0.bex (w + 3) ((PureDelta0.isSucc 1 0).and
        ((pureDelta0_dom_eq (t + 4) 1).and (pureDelta0_dom_eq 2 0)))))))))).and
    (PureDelta0.ball k (PureDelta0.ball (k + 1) (PureDelta0.ball (B + 2)
      ((pureDelta0_keeps (J + 3) (x + 3) 0).imp ((PureDelta0.pair_mem 2 0 (f + 3)).imp
        ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1)))))))).of_iff fun _ ↦ Iff.rfl

/-- Being a code is a bounded relation. -/
theorem pureDelta0_isCode : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsCode (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 4))).and
    ((PureDelta0.bex 1 (pureDelta0_keeps 3 1 0)).and
    ((PureDelta0.ball 1 ((pureDelta0_keeps 3 1 0).imp (PureDelta0.ball 2
      ((PureDelta0.subset 0 1).imp (pureDelta0_keeps 4 2 0))))).and
    ((PureDelta0.ball 1 ((pureDelta0_keeps 3 1 0).imp (PureDelta0.bex 2
      ((pureDelta0_keeps 4 2 0).and ((PureDelta0.subset 1 0).and (PureDelta0.eq 1 0).not))))).and
    (PureDelta0.ball 4 (PureDelta0.bex 5 (PureDelta0.ball 3 ((pureDelta0_keeps 5 3 0).imp
      ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp (PureDelta0.bex 6
        (pureDelta0_listsAt 5 6 4 3 8 1 0))))))))))).of_iff fun _ ↦ Iff.rfl

/-- The nodes of a coded tree. -/
theorem mem_treeOf : s ∈ treeOf J x ↔ s ∈ full.{u} ∧ Keeps J x s := ZFSet.mem_sep

/-- Smaller codes give larger trees. -/
theorem treeOf_mono (h : y ⊆ x) : treeOf J x ⊆ treeOf J y := fun _ hs ↦
  mem_treeOf.mpr ⟨(mem_treeOf.mp hs).1, fun i hi ↦ (mem_treeOf.mp hs).2 i (h hi)⟩

/-- The empty set codes the largest tree. -/
theorem treeOf_empty : treeOf J ∅ = full.{u} := ZFSet.ext fun _ ↦
  mem_treeOf.trans ⟨And.left, fun h ↦ ⟨h, fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩⟩

private theorem listsAt_iff : ListsAt full.{u} J x k w t f ↔ Lists (treeOf J x) k w t f := by
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun i hi ↦ ?_, fun i hi j hj v hv ↦ h₂ i hi j hj v (mem_treeOf.mp hv).1
      (mem_treeOf.mp hv).2⟩
    obtain ⟨v, hv, hk, h⟩ := h₁ i hi
    exact ⟨v, mem_treeOf.mpr ⟨hv, hk⟩, h⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun i hi ↦ ?_, fun i hi j hj v hv hk ↦ h₂ i hi j hj v (mem_treeOf.mpr ⟨hv, hk⟩)⟩
    obtain ⟨v, hv, h⟩ := h₁ i hi
    exact ⟨v, (mem_treeOf.mp hv).1, (mem_treeOf.mp hv).2, h⟩

private theorem splits_of_lists {V : Set ZFSet.{u}} [TransitiveModel V] (hTV : T ∈ V)
    (hT : T ⊆ full.{u}) (ht : t ∈ T) (hf : f ∈ finSeqs Seqs.{u})
    (h : Lists T (zfNat n) ZFSet.omega t f) : Splits n T t := by
  obtain ⟨h₁, h₂⟩ := h
  have hkV : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have htV := trans hTV ht
  have hs := succs_mem hTV htV
  have hfV : f ∈ V := trans (finSeqs_mem_of_mem (finSeqs_mem_of_mem omega_mem)) hf
  let g := ZFSet.pairSep (fun i v ↦ ZFSet.pair i v ∈ f) (zfNat n) (succs T t)
  have hg : g ∈ V := pairSep_mem (by zfdef) hkV hs
  have hgi {i v} : ZFSet.pair i v ∈ g ↔ i ∈ zfNat n ∧ v ∈ succs T t ∧ ZFSet.pair i v ∈ f := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  refine (splits_iff hTV htV hT (hT ht)).mpr ⟨g, hg, ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩,
    fun i hi j hj v hv hiv hjv ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨v, hv, hiv, htv, d, -, d', -, rfl, hd₁, hd₂⟩ := h₁ i hi
    refine ⟨v, hgi.mpr ⟨hi, ZFSet.mem_sep.mpr ⟨hv, htv, by rw [hd₂, hd₁]⟩, hiv⟩, fun y hy ↦ ?_⟩
    obtain ⟨_, -, hfF⟩ := mem_finSeqs.mp hf
    exact (isFunction_of_isFunc hfF).2 _ _ _ (hgi.mp hy).2.2 hiv
  · exact h₂ i hi j hj v (ZFSet.mem_sep.mp hv).1 (hgi.mp hiv).2.2 (hgi.mp hjv).2.2

section Injection

variable (hJ : IsInjection full.{u} ZFSet.omega J)
include hJ

private theorem exists_number (hs : s ∈ full.{u}) : ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair s i ∈ J := by
  obtain ⟨i, hi, -⟩ := hJ.1.2 s hs
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hJ.1.1 hi)).2, hi⟩

private theorem number_inj {i : ZFSet.{u}} (hs : ZFSet.pair s i ∈ J) (ht : ZFSet.pair t i ∈ J) :
    s = t :=
  have h := ZFSet.pair_mem_prod.mp (hJ.1.1 hs)
  hJ.2 s h.1 t (ZFSet.pair_mem_prod.mp (hJ.1.1 ht)).1 i h.2 hs ht

/-- A tree is determined by its code. -/
theorem treeOf_codeOf (hT : T ⊆ full.{u}) : treeOf J (codeOf J T) = T := by
  ext s
  rw [mem_treeOf]
  constructor
  · rintro ⟨hs, h⟩
    by_contra hsT
    obtain ⟨i, hi, hsi⟩ := exists_number hJ hs
    exact h i (ZFSet.mem_sep.mpr ⟨hi, s, hs, hsT, hsi⟩) hsi
  · refine fun hs ↦ ⟨hT hs, fun i hi hsi ↦ ?_⟩
    obtain ⟨-, t, -, ht, hti⟩ := ZFSet.mem_sep.mp hi
    exact ht (number_inj hJ hsi hti ▸ hs)

/-- The code of a coded tree. -/
theorem codeOf_treeOf (hx : ∀ i ∈ x, ∃ s ∈ full.{u}, ZFSet.pair s i ∈ J) :
    codeOf J (treeOf J x) = x := by
  ext i
  constructor
  · intro hi
    obtain ⟨-, s, hs, hsT, hsi⟩ := ZFSet.mem_sep.mp hi
    by_contra hix
    exact hsT (mem_treeOf.mpr ⟨hs, fun j hj hsj ↦
      hix ((isFunction_of_isFunc hJ.1).2 _ _ _ hsi hsj ▸ hj)⟩)
  · intro hi
    obtain ⟨s, hs, hsi⟩ := hx i hi
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hJ.1.1 hsi)).2, s, hs,
      fun h ↦ (mem_treeOf.mp h).2 i hi hsi, hsi⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] (hJV : J ∈ V)
include hJV

omit hJ in
/-- The tree of a code belongs to the model. -/
theorem treeOf_mem (hx : x ∈ V) : treeOf J x ∈ V :=
  have hf := full_mem (V := V)
  sep_mem_of_definable (by unfold Keeps; zfdef) hf

omit hJ in
/-- The code of a tree belongs to the model. -/
theorem codeOf_mem (hT : T ∈ V) : codeOf J T ∈ V :=
  have hf := full_mem (V := V)
  sep_mem_of_definable (by zfdef) omega_mem

omit hJ in
/-- The bounded relation describes the codes of wide trees. -/
theorem isCode_iff (hx : x ∈ V) : IsCode x full.{u} J (finSeqs Seqs.{u}) ZFSet.omega ↔
    (∀ i ∈ x, ∃ s ∈ full.{u}, ZFSet.pair s i ∈ J) ∧ IsWide V (treeOf J x) := by
  refine and_congr_right fun _ ↦ ⟨fun ⟨⟨s, hs, hk⟩, h₂, h₃, h₄⟩ ↦ ?_, fun h ↦ ?_⟩
  · have hdown : ∀ t ∈ treeOf J x, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ treeOf J x := by
      intro t ht s hs hst
      obtain ⟨ht, hk⟩ := mem_treeOf.mp ht
      have hs := full_down ht hs hst
      exact mem_treeOf.mpr ⟨hs, h₂ t ht hk s hs hst⟩
    have hnext : ∀ s ∈ treeOf J x, ∃ t, t ∈ succs (treeOf J x) s := by
      intro s hs
      obtain ⟨hs', hk⟩ := mem_treeOf.mp hs
      obtain ⟨t, ht, hkt, hst, hne⟩ := h₃ s hs' hk
      have hsq := full_sub hs'
      have htq := full_sub ht
      have hl : lh s < lh t := by
        by_contra h
        exact hne (eq_of_lh hsq htq hst (by omega))
      obtain ⟨v, hv, hsv, hvt, hlv⟩ := exists_between hsq htq hst hl
      exact ⟨v, (mem_succs (fun _ h ↦ (mem_treeOf.mp h).1) hsq).mpr
        ⟨hdown t (mem_treeOf.mpr ⟨ht, hkt⟩) v hv hvt, hsv, hlv⟩⟩
    refine ⟨treeOf_mem hJV hx, fun _ h ↦ (mem_treeOf.mp h).1, ⟨s, mem_treeOf.mpr ⟨hs, hk⟩⟩,
      hdown, hnext, fun k ↦ ?_⟩
    obtain ⟨m, hm, h⟩ := h₄ _ (zfNat_mem_omega k)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun s hs hl ↦ ?_⟩
    obtain ⟨hs', hk⟩ := mem_treeOf.mp hs
    obtain ⟨f, hf, hl⟩ := h s hs' hk ((le_lh (full_sub hs')).mpr hl)
    exact splits_of_lists (treeOf_mem hJV hx) (fun _ h ↦ (mem_treeOf.mp h).1) hs hf
      (listsAt_iff.mp hl)
  · refine ⟨?_, fun t ht hk s hs hst ↦ (mem_treeOf.mp (h.down t (mem_treeOf.mpr ⟨ht, hk⟩) s
      (full_sub hs) hst)).2, fun s hs hk ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨s, hs⟩ := h.ne
      exact ⟨s, (mem_treeOf.mp hs).1, (mem_treeOf.mp hs).2⟩
    · have hs' := mem_treeOf.mpr ⟨hs, hk⟩
      obtain ⟨t, ht⟩ := h.next s hs'
      obtain ⟨ht, hst, hl⟩ := (h.mem_succs hs').mp ht
      exact ⟨t, (mem_treeOf.mp ht).1, (mem_treeOf.mp ht).2, hst, fun he ↦ by
        rw [he] at hl; omega⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, hm⟩ := h.wide k
      refine ⟨_, zfNat_mem_omega m, fun s hs hk hl ↦ ?_⟩
      have hs' := mem_treeOf.mpr ⟨hs, hk⟩
      obtain ⟨f, hf, hl⟩ := (lists_iff h hs').mpr (hm s hs' ((le_lh (full_sub hs)).mp hl))
      exact ⟨f, hf, listsAt_iff.mpr hl⟩

end Injection

/-! ### The poset of codes -/

variable {M : CTM.{u}}

/-- The bounded formulas for the codes of wide trees. -/
def wideBounded (M : CTM.{u}) {J : ZFSet.{u}} (hJM : J ∈ M.carrier) : BoundedPoset M where
  env := fun | 0 => full | 1 => J | 2 => finSeqs Seqs | _ => ZFSet.omega
  env_mem := by
    rintro (_ | _ | _ | i)
    exacts [full_mem, hJM, finSeqs_mem_of_mem (finSeqs_mem_of_mem omega_mem), omega_mem]
  C := fun ρ ↦ IsCode (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  C_def := pureDelta0_isCode
  L := fun ρ ↦ ρ 1 ⊆ ρ 0
  L_def := .subset 1 0
  refl := fun _ _ _ _ h ↦ h
  trans := fun _ _ _ _ _ _ _ _ _ h h' _ hz ↦ h (h' hz)
  empty := (isCode_iff hJM (empty_mem _)).mpr
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, treeOf_empty ▸ isWide_full⟩
  le_empty := fun _ _ _ ↦ ZFSet.empty_subset _

section Poset

variable (hJ : IsInjection full.{u} ZFSet.omega J) (hJM : J ∈ M.carrier) {V : Set ZFSet.{u}}
  [TransitiveModel V] (hV : M.carrier ⊆ V)
include hJ

/-- The conditions of the poset of codes. -/
theorem mem_code_iff : x ∈ ((wideBounded M hJM).poset hV).P ↔
    x ∈ V ∧ (∀ i ∈ x, ∃ s ∈ full.{u}, ZFSet.pair s i ∈ J) ∧ IsWide V (treeOf J x) := by
  rw [BoundedPoset.mem_poset]
  refine and_congr_right fun hx ↦ ⟨fun h ↦ (isCode_iff (hV hJM) hx).mp h.2, fun h ↦
    ⟨fun i hi ↦ ?_, (isCode_iff (hV hJM) hx).mpr h⟩⟩
  obtain ⟨s, -, hs⟩ := h.1 i hi
  exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mp (hJ.1.1 hs)).2)

/-- The poset of codes is a copy of the forcing with wide trees. -/
theorem exists_copy : ∃ e, Copy (widePoset V) ((wideBounded M hJM).poset hV) e := by
  let Q' := (wideBounded M hJM).poset hV
  have hJV := hV hJM
  have hf := full_mem (V := V)
  have hP := (widePoset V).P_mem
  have hP' := Q'.P_mem
  let e := ZFSet.pairSep (fun T x ↦ ∀ s ∈ full.{u}, s ∈ T ↔ Keeps J x s) (widePoset V).P Q'.P
  have he : e ∈ V := pairSep_mem (by unfold Keeps; zfdef) hP hP'
  have hi {T x} : ZFSet.pair T x ∈ e ↔ x ∈ Q'.P ∧ T = treeOf J x := by
    constructor
    · intro h
      obtain ⟨_, hT, _, hx, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx, ZFSet.ext fun s ↦ ⟨fun hs ↦ have hs' := (widePoset_mem.mp hT).sub hs
        mem_treeOf.mpr ⟨hs', (h s hs').mp hs⟩, fun hs ↦ (h s (mem_treeOf.mp hs).1).mpr
          (mem_treeOf.mp hs).2⟩⟩
    · rintro ⟨hx, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, widePoset_mem.mpr ((mem_code_iff hJ hJM hV).mp hx).2.2, _,
        hx, rfl, fun s hs ↦ ⟨fun h ↦ (mem_treeOf.mp h).2, fun h ↦ mem_treeOf.mpr ⟨hs, h⟩⟩⟩
  have hc {x} (hx : x ∈ Q'.P) : codeOf J (treeOf J x) = x :=
    codeOf_treeOf hJ ((mem_code_iff hJ hJM hV).mp hx).2.1
  have hinj {x y} (hx : x ∈ Q'.P) (hy : y ∈ Q'.P) (h : treeOf J x = treeOf J y) : x = y := by
    rw [← hc hx, h, hc hy]
  refine ⟨e, he, ⟨fun z hz ↦ ?_, fun T hT ↦ ?_⟩, fun x hx ↦ ⟨_, hi.mpr ⟨hx, rfl⟩⟩,
    fun _ _ _ h h' ↦ (hi.mp h).2.trans (hi.mp h').2.symm, hi.mpr ⟨Q'.one_mem_P, treeOf_empty.symm⟩,
    fun T U x y h h' ↦ ?_⟩
  · obtain ⟨T, hT, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hT, hx⟩
  · have hT := widePoset_mem.mp hT
    have ht := treeOf_codeOf hJ hT.sub
    have hx : codeOf J T ∈ Q'.P := (mem_code_iff hJ hJM hV).mpr ⟨codeOf_mem hJV hT.mem,
      fun i hi ↦ by
        obtain ⟨-, s, hs, -, h⟩ := ZFSet.mem_sep.mp hi
        exact ⟨s, hs, h⟩, ht.symm ▸ hT⟩
    refine ⟨_, hi.mpr ⟨hx, ht.symm⟩, fun y hy ↦ ?_⟩
    obtain ⟨hy, h⟩ := hi.mp hy
    exact hinj hy hx (h.symm.trans ht.symm)
  · obtain ⟨hx, rfl⟩ := hi.mp h
    obtain ⟨hy, rfl⟩ := hi.mp h'
    have hx' := (BoundedPoset.mem_poset hV).mp hx
    have hy' := (BoundedPoset.mem_poset hV).mp hy
    rw [widePoset_le, BoundedPoset.poset_le]
    constructor
    · rintro ⟨-, -, hs⟩
      refine ⟨hx'.1, hy'.1, hx'.2, hy'.2, fun i hiy ↦ ?_⟩
      change i ∈ x
      rw [← hc hx]
      change i ∈ y at hiy
      rw [← hc hy] at hiy
      obtain ⟨hiw, s, hsf, hsy, hsi⟩ := ZFSet.mem_sep.mp hiy
      exact ZFSet.mem_sep.mpr ⟨hiw, s, hsf, fun h ↦ hsy (hs h), hsi⟩
    · rintro ⟨-, -, -, -, hs⟩
      exact ⟨((mem_code_iff hJ hJM hV).mp hx).2.2, ((mem_code_iff hJ hJM hV).mp hy).2.2,
        treeOf_mono hs⟩

/-- The poset of codes is proper. -/
theorem isProperIn_code : IsProperIn V ((wideBounded M hJM).poset hV) :=
  (exists_copy hJ hJM hV).choose_spec.isProperIn (widePoset_isProper V)

/-- The poset of codes satisfies the isomorphism condition. -/
theorem isPicIn_code : IsPicIn V ((wideBounded M hJM).poset hV) :=
  BoundedPoset.isPicIn_poset hV (isProperIn_code hJ hJM hV)

end Poset

end TopologyByExample.Forcing.PartitionForcing.Different
