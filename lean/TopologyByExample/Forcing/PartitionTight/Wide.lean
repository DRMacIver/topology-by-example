/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionTight.Fusion
public import TopologyByExample.Forcing.PartitionTight.WideOrder
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Wide trees preserve lines

The forcing with wide trees has orders `≤ₙ` which allow fusion, and below a condition obtained by
fusion each dense set is met by finitely many cones of a tree. So the general theorem on such
forcings applies, and the iterands with wide trees have the one-step preservation property for
lines. The iterands consist of codes for wide trees by sets of natural numbers, and the injection
which gives these codes has to belong to the submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different
open ProperIteration (BoundedPoset Supplies)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J d f p q s t v x y D N θ : ZFSet.{u}} {m n : ℕ}

/-! ### Lengths and immediate successors -/

/-- The pairs of a number and a longer node. -/
def lenSet : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ full.{u},
  z = ZFSet.pair i t ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair i v ∈ t) (ZFSet.prod ZFSet.omega full)

/-- The pairs of a node and an immediate successor. -/
def sucSet : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ t ∈ full.{u}, ∃ v ∈ full.{u},
  z = ZFSet.pair t v ∧ (∀ a ∈ t, a ∈ v) ∧ ∃ i ∈ ZFSet.omega.{u}, ¬ ZFSet.pair i t ∈ lenSet.{u} ∧
    ZFSet.pair i v ∈ lenSet.{u} ∧ ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair j v ∈ lenSet.{u} →
      ZFSet.pair j t ∈ lenSet.{u} ∨ j = i) (ZFSet.prod full full)

/-- The first set compares numbers with lengths. -/
theorem mem_lenSet (ht : t ∈ full.{u}) : ZFSet.pair (zfNat n) t ∈ lenSet.{u} ↔ n < lh t := by
  have hs := full_sub ht
  have h1 : n < lh t ↔ zfNat.{u} n ∈ dom t := by rw [dom_eq hs, zfNat_mem_iff]
  rw [h1, lenSet, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ht⟩)]
  constructor
  · rintro ⟨i, -, t', -, he, v, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_dom.mpr ⟨v, h⟩
  · intro h
    obtain ⟨v, hv⟩ := mem_dom.mp h
    obtain ⟨_, -, hF⟩ := mem_finSeqs.mp hs
    exact ⟨_, zfNat_mem_omega n, t, ht, rfl, v, (ZFSet.pair_mem_prod.mp (hF.1 hv)).2, hv⟩

/-- The second set gives the immediate successors. -/
theorem mem_sucSet (ht : t ∈ full.{u}) (hv : v ∈ full.{u}) :
    ZFSet.pair t v ∈ sucSet.{u} ↔ t ⊆ v ∧ lh v = lh t + 1 := by
  rw [sucSet, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨ht, hv⟩)]
  constructor
  · rintro ⟨t', -, v', -, he, h1, i, hi, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    rw [mem_lenSet ht] at h2
    rw [mem_lenSet hv] at h3
    have h5 (j : ℕ) (hj : j < lh v) : j < lh t ∨ j = i := by
      rcases h4 _ (zfNat_mem_omega j) ((mem_lenSet hv).mpr hj) with h | h
      · exact .inl ((mem_lenSet ht).mp h)
      · exact .inr (zfNat_injective h)
    have h6 := h5 (lh t)
    have h7 := h5 (lh t + 1)
    exact ⟨h1, by omega⟩
  · rintro ⟨h1, h2⟩
    refine ⟨t, ht, v, hv, rfl, fun _ h ↦ h1 h, _, zfNat_mem_omega (lh t), ?_, ?_, fun j hj h ↦ ?_⟩
    · rw [mem_lenSet ht]; omega
    · rw [mem_lenSet hv]; omega
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      rw [mem_lenSet hv] at h
      by_cases h3 : j < lh t
      · exact .inl ((mem_lenSet ht).mpr h3)
      · exact .inr (by rw [show j = lh t by omega])

/-- The first set belongs to the model. -/
theorem lenSet_mem : lenSet.{u} ∈ V := by
  have h := full_mem (V := V)
  have hω := omega_mem (M := V)
  exact sep_mem_of_definable (by zfdef) (prod_mem hω h)

/-- The second set belongs to the model. -/
theorem sucSet_mem : sucSet.{u} ∈ V := by
  have h := full_mem (V := V)
  have hω := omega_mem (M := V)
  have hl := lenSet_mem (V := V)
  exact sep_mem_of_definable (by zfdef) (prod_mem h h)

/-! ### Formulas for the orders -/

/-- The tree with the code `x` has at least `k` immediate successors at `s`. -/
def SplitF (J x k s : ZFSet.{u}) : Prop := ∃ f ∈ finSeqs natSeqs.{u},
  (∀ i ∈ k, ∃ v ∈ full.{u}, Keeps J x v ∧ ZFSet.pair i v ∈ f ∧ ZFSet.pair s v ∈ sucSet.{u}) ∧
    ∀ i ∈ k, ∀ j ∈ k, ∀ v ∈ full.{u}, Keeps J x v → ZFSet.pair i v ∈ f → ZFSet.pair j v ∈ f → i = j

/-- The number `m` is at least `n`, and at longer nodes there are `k` immediate successors. -/
def BoundF (J x n k m : ZFSet.{u}) : Prop := (n ∈ m ∨ n = m) ∧
  ∀ t ∈ full.{u}, Keeps J x t → (∀ i ∈ m, ZFSet.pair i t ∈ lenSet.{u}) → SplitF J x k t

/-- The formula for the orders. The numbers `c` and `d` are programs. -/
def OrderF (J c d n y x : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair c (ZFSet.pair n k) ∈ primSet.{u} ∧
  ∃ l ∈ ZFSet.omega.{u}, ZFSet.pair d (ZFSet.pair n l) ∈ primSet.{u} ∧
  ∃ m ∈ ZFSet.omega.{u}, BoundF J x n k m ∧ (∀ j ∈ m, ¬ BoundF J x n k j) ∧
    (∀ t ∈ full.{u}, Keeps J x t → ¬ ZFSet.pair m t ∈ lenSet.{u} → Keeps J y t) ∧
    ∀ t ∈ full.{u}, Keeps J y t → (∀ i ∈ m, ZFSet.pair i t ∈ lenSet.{u}) → SplitF J y l t

/-- The tree with the code `d` is a cone of the tree with the code `q`. -/
def ConeF (J t d q : ZFSet.{u}) : Prop :=
  ∀ s ∈ full.{u}, (Keeps J d s → Keeps J q s ∧ ((∀ a ∈ s, a ∈ t) ∨ ∀ a ∈ t, a ∈ s)) ∧
    (Keeps J q s ∧ ((∀ a ∈ s, a ∈ t) ∨ ∀ a ∈ t, a ∈ s) → Keeps J d s)

/-- The orders as a set of triples. -/
def orderSet (P le J c d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ e ∈ le, ∃ y ∈ P, ∃ x ∈ P, z = ZFSet.pair n e ∧
    e = ZFSet.pair y x ∧ OrderF J c d n y x) (ZFSet.prod ZFSet.omega le)

/-- The cones as a set of triples. -/
def coneSet (P le J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ full.{u}, ∃ e ∈ le, ∃ d ∈ P, ∃ q ∈ P, z = ZFSet.pair t e ∧
    e = ZFSet.pair d q ∧ ConeF J t d q) (ZFSet.prod full.{u} le)

private theorem splitF_iff (hw : IsWide V (treeOf J x)) (hs : s ∈ treeOf J x) :
    SplitF J x (zfNat n) s ↔ Splits n (treeOf J x) s := by
  have hsf := hw.sub hs
  rw [← lists_iff hw hs]
  refine exists_congr fun f ↦ and_congr_right fun _ ↦ ?_
  refine Iff.trans (and_congr_left' (forall₂_congr fun i _ ↦ exists_congr fun v ↦
    and_congr_right fun hv ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)) listsAt_iff
  rw [mem_sucSet hsf hv, dom_eq (full_sub hsf), dom_eq (full_sub hv)]
  refine and_congr_right fun _ ↦ ⟨fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega (lh s + 1),
    rfl, rfl, by rw [h]⟩, ?_⟩
  rintro ⟨_, -, _, -, h1, rfl, h2⟩
  exact zfNat_injective (h2.trans h1)

private theorem forall_len (ht : t ∈ full.{u}) :
    (∀ i ∈ zfNat.{u} m, ZFSet.pair i t ∈ lenSet.{u}) ↔ m ≤ lh t := by
  constructor
  · intro h
    by_contra hc
    exact lt_irrefl _ ((mem_lenSet ht).mp (h _ (zfNat_mem_iff.mpr (not_le.mp hc))))
  · intro h i hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hi)
    exact (mem_lenSet ht).mpr ((zfNat_mem_iff.mp hi).trans_le h)

private theorem boundF_iff (hw : IsWide V (treeOf J x)) :
    BoundF J x (zfNat n) (zfNat (2 * (n + 1))) (zfNat m) ↔ IsBound n (treeOf J x) m := by
  refine and_congr ?_ ?_
  · rw [zfNat_mem_iff, zfNat_injective.eq_iff]; omega
  · constructor
    · intro h t ht hl
      obtain ⟨h1, h2⟩ := mem_treeOf.mp ht
      exact (splitF_iff hw ht).mp (h t h1 h2 ((forall_len h1).mpr hl))
    · exact fun h t h1 h2 hl ↦ (splitF_iff hw (mem_treeOf.mpr ⟨h1, h2⟩)).mpr
        (h t (mem_treeOf.mpr ⟨h1, h2⟩) ((forall_len h1).mp hl))

/-! ### The poset of codes -/

/-- The conditions of the poset are the codes of wide trees with respect to `J`, and the order is
inclusion of the trees. -/
structure IsCoded (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (J : ZFSet.{u}) :
    Prop where
  /-- The set belongs to the model. -/
  mem : J ∈ V
  /-- Conditions code wide trees. -/
  wide : ∀ x ∈ Q.P, IsWide V (treeOf J x)
  /-- The code of a wide tree is a condition. -/
  code : ∀ T, IsWide V T → codeOf J T ∈ Q.P ∧ treeOf J (codeOf J T) = T
  /-- Different conditions code different trees. -/
  inj : ∀ x ∈ Q.P, ∀ y ∈ Q.P, treeOf J x = treeOf J y → x = y
  /-- The order is inclusion of the trees. -/
  le : ∀ x ∈ Q.P, ∀ y ∈ Q.P, Q.Le x y ↔ treeOf J x ⊆ treeOf J y

/-- The iterands consist of codes of wide trees. -/
theorem isCoded {M : CTM.{u}} (hJ : IsInjection full.{u} ZFSet.omega J) (hJM : J ∈ M.carrier)
    (hV : M.carrier ⊆ V) : IsCoded V ((wideBounded M hJM).poset hV) J := by
  have hc {x} (hx : x ∈ ((wideBounded M hJM).poset hV).P) : codeOf J (treeOf J x) = x :=
    codeOf_treeOf hJ ((mem_code_iff hJ hJM hV).mp hx).2.1
  refine ⟨hV hJM, fun x hx ↦ ((mem_code_iff hJ hJM hV).mp hx).2.2, fun T hT ↦ ?_,
    fun x hx y hy h ↦ by rw [← hc hx, h, hc hy], fun x hx y hy ↦ ?_⟩
  · have ht := treeOf_codeOf hJ hT.sub
    refine ⟨(mem_code_iff hJ hJM hV).mpr ⟨codeOf_mem (hV hJM) hT.mem, fun i hi ↦ ?_,
      ht.symm ▸ hT⟩, ht⟩
    obtain ⟨-, s, hs, -, h⟩ := ZFSet.mem_sep.mp hi
    exact ⟨s, hs, h⟩
  · have hx' := (BoundedPoset.mem_poset hV).mp hx
    have hy' := (BoundedPoset.mem_poset hV).mp hy
    rw [BoundedPoset.poset_le]
    refine ⟨fun ⟨_, _, _, _, hs⟩ ↦ treeOf_mono hs, fun hs ↦
      ⟨hx'.1, hy'.1, hx'.2, hy'.2, fun i hiy ↦ ?_⟩⟩
    change i ∈ x
    change i ∈ y at hiy
    rw [← hc hy] at hiy
    rw [← hc hx]
    obtain ⟨hiw, s, hsf, hsy, hsi⟩ := ZFSet.mem_sep.mp hiy
    exact ZFSet.mem_sep.mpr ⟨hiw, s, hsf, fun h ↦ hsy (hs h), hsi⟩

variable {Q : ForcingPoset V} {a b : ℕ}

/-- The two numbers are programs for the functions `2 (n + 1)` and `n + 1`. -/
def IsPrograms (a b : ℕ) : Prop := ∀ n m : ℕ,
  (ZFSet.pair (zfNat.{u} a) (ZFSet.pair (zfNat n) (zfNat m)) ∈ primSet.{u} ↔ m = 2 * (n + 1)) ∧
  (ZFSet.pair (zfNat.{u} b) (ZFSet.pair (zfNat n) (zfNat m)) ∈ primSet.{u} ↔ m = n + 1)

/-- There are such programs. -/
theorem exists_programs : ∃ a b, IsPrograms.{u} a b := by
  obtain ⟨a, ha⟩ := exists_program.{u} (f := fun n ↦ 2 * (n + 1)) (Primrec.nat_iff.mp
    (Primrec.nat_mul.comp (Primrec.const 2) Primrec.succ))
  obtain ⟨b, hb⟩ := exists_program.{u} Nat.Primrec.succ
  exact ⟨a, b, fun n m ↦ ⟨ha n m, hb n m⟩⟩

private theorem orderF_iff (h : IsCoded V Q J) (hab : IsPrograms.{u} a b) (hy : y ∈ Q.P)
    (hx : x ∈ Q.P) (hle : Q.Le y x) :
    OrderF J (zfNat a) (zfNat b) (zfNat n) y x ↔ Fuses n (treeOf J y) (treeOf J x) := by
  have hwx := h.wide x hx
  have hwy := h.wide y hy
  constructor
  · rintro ⟨k, hk, h1, l, hl, h2, m, hm, h3, h4, h5, h6⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := (hab n k).1.mp h1
    obtain rfl := (hab n l).2.mp h2
    have he : level n (treeOf J x) = m := level_eq ((boundF_iff hwx).mp h3) fun j hj hb ↦
      h4 _ (zfNat_mem_iff.mpr hj) ((boundF_iff hwx).mpr hb)
    refine ⟨(h.le y hy x hx).mp hle, fun t ht hl ↦ ?_, fun t ht hl ↦ ?_⟩
    · obtain ⟨h7, h8⟩ := mem_treeOf.mp ht
      refine mem_treeOf.mpr ⟨h7, h5 t h7 h8 ?_⟩
      rw [mem_lenSet h7]; omega
    · obtain ⟨h7, h8⟩ := mem_treeOf.mp ht
      exact (splitF_iff hwy ht).mp (h6 t h7 h8 ((forall_len h7).mpr (he ▸ hl)))
  · intro hF
    refine ⟨_, zfNat_mem_omega (2 * (n + 1)), (hab n _).1.mpr rfl, _, zfNat_mem_omega (n + 1),
      (hab n _).2.mpr rfl, _, zfNat_mem_omega (level n (treeOf J x)),
      (boundF_iff hwx).mpr (isBound_level hwx n), fun j hj hb ↦ ?_, fun t h7 h8 hl ↦ ?_,
      fun t h7 h8 hl ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hj)
      exact (zfNat_mem_iff.mp hj).not_ge (level_le ((boundF_iff hwx).mp hb))
    · rw [mem_lenSet h7] at hl
      exact (mem_treeOf.mp (hF.low t (mem_treeOf.mpr ⟨h7, h8⟩) (not_lt.mp hl))).2
    · have ht := mem_treeOf.mpr ⟨h7, h8⟩
      exact (splitF_iff hwy ht).mpr (hF.thick t ht ((forall_len h7).mp hl))

/-- The triples in the set of orders. -/
theorem mem_orderSet (h : IsCoded V Q J) (hab : IsPrograms.{u} a b) :
    ZFSet.pair (zfNat n) (ZFSet.pair y x) ∈ orderSet Q.P Q.le J (zfNat a) (zfNat b) ↔
      y ∈ Q.P ∧ x ∈ Q.P ∧ Fuses n (treeOf J y) (treeOf J x) := by
  rw [orderSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', -, e, he, y', hy, x', hx, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hy, hx, (orderF_iff h hab hy hx he).mp h3⟩
  · rintro ⟨hy, hx, h3⟩
    have he : Q.Le y x := (h.le y hy x hx).mpr h3.sub
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, he⟩, _, zfNat_mem_omega n, _, he, y, hy, x,
      hx, rfl, rfl, (orderF_iff h hab hy hx he).mpr h3⟩

/-- The triples in the set of cones. -/
theorem mem_coneSet (h : IsCoded V Q J) (ht : t ∈ full.{u}) :
    ZFSet.pair t (ZFSet.pair d q) ∈ coneSet Q.P Q.le J ↔
      d ∈ Q.P ∧ q ∈ Q.P ∧ treeOf J d = subtreeAt (treeOf J q) t := by
  have key : ConeF J t d q ↔ treeOf J d = subtreeAt (treeOf J q) t := by
    rw [ZFSet.ext_iff]
    simp only [mem_subtreeAt, mem_treeOf]
    refine forall_congr' fun s ↦ ?_
    change (_ → (_ → _ ∧ (s ⊆ t ∨ t ⊆ s)) ∧ (_ ∧ (s ⊆ t ∨ t ⊆ s) → _)) ↔ _
    tauto
  rw [coneSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', -, e, he, d', hd, q', hq, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hd, hq, key.mp h3⟩
  · rintro ⟨hd, hq, h3⟩
    have he : Q.Le d q := (h.le d hd q hq).mpr (h3 ▸ subtreeAt_subset)
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, he⟩, t, ht, _, he, d, hd, q, hq, rfl, rfl, key.mpr h3⟩

private theorem finSeqs_mem' : finSeqs natSeqs.{u} ∈ V :=
  finSeqs_mem_of_mem (finSeqs_mem_of_mem omega_mem)

/-- The set of orders belongs to the model. -/
theorem orderSet_mem (hJ : J ∈ V) : orderSet Q.P Q.le J (zfNat a) (zfNat b) ∈ V := by
  have hP := Q.P_mem
  have hl := Q.le_mem
  have h1 := full_mem (V := V)
  have h2 := lenSet_mem (V := V)
  have h3 := sucSet_mem (V := V)
  have h4 := primSet_mem (V := V)
  have h5 := finSeqs_mem' (V := V)
  have h6 : zfNat.{u} a ∈ V := zfNat_mem _
  have h7 : zfNat.{u} b ∈ V := zfNat_mem _
  have hω := omega_mem (M := V)
  refine sep_mem_of_definable ?_ (prod_mem hω hl)
  unfold OrderF BoundF SplitF Keeps
  zfdef

/-- The set of cones belongs to the model. -/
theorem coneSet_mem (hJ : J ∈ V) : coneSet Q.P Q.le J ∈ V := by
  have hP := Q.P_mem
  have hl := Q.le_mem
  have h1 := full_mem (V := V)
  refine sep_mem_of_definable ?_ (prod_mem h1 hl)
  unfold ConeF Keeps
  zfdef

/-- The sets of orders, cones and nodes belong to all submodels which contain the set `J`. -/
theorem wide_mem_submodel (A : ArithModel V θ N) (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hJ : J ∈ N) :
    orderSet Q.P Q.le J (zfNat a) (zfNat b) ∈ N ∧ coneSet Q.P Q.le J ∈ N ∧ full.{u} ∈ N ∧
      ∀ t ∈ full.{u}, t ∈ N := by
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  have hp := A.prim
  have h6 := A.nat a
  have h7 := A.nat b
  have hS : natSeqs.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hω hω
  have hF : finSeqs natSeqs.{u} ∈ N :=
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hS hω
  have h1 : full.{u} ∈ N := by
    refine sep_mem_model hm hS (R := fun s ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair n v ∈ s → ∀ a ∈ v, a ∈ n) (by bdef hne)
  have h2 : lenSet.{u} ∈ N := sep_mem_model hm (Model.prod_mem hm hω h1) (by bdef hne)
  have h3 : sucSet.{u} ∈ N := sep_mem_model hm (Model.prod_mem hm h1 h1) (by bdef hne)
  refine ⟨sep_mem_model hm (Model.prod_mem hm hω hl) ?_,
    sep_mem_model hm (Model.prod_mem hm h1 hl) ?_, h1, fun t ht ↦
      elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 h1
        (isCountableIn_of_subset full_mem (finSeqs_mem_of_mem omega_mem)
          (fun _ h ↦ full_sub h) isCountableIn_finSeqs_omega) ht⟩
  · unfold OrderF BoundF SplitF Keeps
    bdef hne
  · unfold ConeF Keeps
    bdef hne

/-! ### Fusion -/

private theorem fusing_fuse (h : IsCoded V Q J) (hf : f ∈ V)
    (hfF : ZFSet.IsFunc ZFSet.omega Q.P f) (hs : ∀ n : ℕ, Fuses n
      (treeOf J (apply f (zfNat (n + 1)))) (treeOf J (apply f (zfNat n)))) :
    ∃ q ∈ Q.P, ∀ n : ℕ, Fuses n (treeOf J q) (treeOf J (apply f (zfNat n))) := by
  have hJ := h.mem
  have hP := Q.P_mem
  have hω := omega_mem (M := V)
  let T := ZFSet.sep (fun t ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ Q.P, ZFSet.pair i x ∈ f →
    Keeps J x t) full.{u}
  have hT : T ∈ V := sep_mem_of_definable (by unfold Keeps; zfdef) full_mem
  have hfm (i : ℕ) : apply f (zfNat i) ∈ Q.P := apply_mem_codomain hfF (zfNat_mem_omega i)
  have hTi t : t ∈ T ↔ ∀ i : ℕ, t ∈ treeOf J (apply f (zfNat i)) := by
    rw [ZFSet.mem_sep]
    constructor
    · exact fun ⟨h1, h2⟩ i ↦ mem_treeOf.mpr ⟨h1, h2 _ (zfNat_mem_omega i) _ (hfm i)
        (pair_apply_mem (isFunction_of_isFunc hfF)
          ((dom_eq_of_isFunc hfF).symm ▸ zfNat_mem_omega i))⟩
    · refine fun h1 ↦ ⟨(mem_treeOf.mp (h1 0)).1, fun i hi x _ hx ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact apply_eq_of_mem (isFunction_of_isFunc hfF) hx ▸ (mem_treeOf.mp (h1 i)).2
  obtain ⟨hw, h1⟩ := exists_fuse (fun i ↦ h.wide _ (hfm i)) hs hT hTi
  obtain ⟨h2, h3⟩ := h.code T hw
  exact ⟨_, h2, fun n ↦ h3.symm ▸ h1 n⟩

private theorem fusing_fin (h : IsCoded V Q J) (hD : D ∈ V) (hDP : D ⊆ Q.P)
    (hdown : ∀ d ∈ D, ∀ r, Q.Le r d → r ∈ D) (hp : p ∈ Q.P)
    (hdense : ∀ r, Q.Le r p → ∃ d ∈ D, Q.Le d r) (n : ℕ) :
    ∃ q ∈ Q.P, Fuses n (treeOf J q) (treeOf J p) ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧
      (∀ d ∈ E, d ∈ D ∧ ∃ t ∈ full.{u}, treeOf J d = subtreeAt (treeOf J q) t) ∧
        ∀ r, Q.Le r q → ∃ d ∈ E, ∃ r', Q.Le r' r ∧ Q.Le r' d := by
  have hJ := h.mem
  have hwp := h.wide p hp
  -- The trees with codes in `D`.
  let D' := ZFSet.sep (fun T ↦ ∃ d ∈ D, ∀ s ∈ full.{u}, (s ∈ T → Keeps J d s) ∧
    (Keeps J d s → s ∈ T)) (wideP V)
  have hf := full_mem (V := V)
  have hD' : D' ∈ V := sep_mem_of_definable (by unfold Keeps; zfdef) wideP_mem
  have hDi {d} (hd : d ∈ Q.P) : treeOf J d ∈ D' ↔ d ∈ D := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, d', hd', h1⟩
      refine h.inj d hd d' (hDP hd') (ZFSet.ext fun s ↦ ?_) ▸ hd'
      rw [mem_treeOf, mem_treeOf]
      refine and_congr_right fun hs ↦ ⟨fun h2 ↦ (h1 s hs).1 (mem_treeOf.mpr ⟨hs, h2⟩),
        fun h2 ↦ (mem_treeOf.mp ((h1 s hs).2 h2)).2⟩
    · exact fun h1 ↦ ⟨mem_wideP.mpr (h.wide d hd), d, h1, fun s hs ↦
        ⟨fun h2 ↦ (mem_treeOf.mp h2).2, fun h2 ↦ mem_treeOf.mpr ⟨hs, h2⟩⟩⟩
  obtain ⟨U, l, hU⟩ := exists_reduced (k := n + 1) (m := level n (treeOf J p)) hD' hwp (by omega)
    (isBound_level hwp n).2 fun S hS hSp j ↦ by
      obtain ⟨hc, hcS⟩ := h.code S hS
      obtain ⟨d, hd, hdS⟩ := hdense _ ((h.le _ hc p hp).mpr (hcS.symm ▸ hSp))
      have h1 := (h.le d (hDP hd) _ hc).mp hdS
      rw [hcS] at h1
      obtain ⟨t, ht, h2, h3⟩ := good_of_mem (D := D') (T := treeOf J p) (h.wide d (hDP hd))
        (fun _ hx ↦ hSp (h1 hx)) (fun b hb hbd ↦ by
          obtain ⟨h4, h5⟩ := h.code b hb
          rw [← h5]
          exact (hDi h4).mpr (hdown d hd _ ((h.le _ h4 d (hDP hd)).mpr (h5.symm ▸ hbd))))
        (n + 1) j
      exact ⟨t, h1 ht, h2, h3⟩
  obtain ⟨hq, hqU⟩ := h.code U hU.wide
  refine ⟨codeOf J U, hq, hqU.symm ▸ ⟨hU.sub, hU.low, hU.thick⟩,
    (fun t ↦ codeOf J (subtreeAt U t)) '' {t | t ∈ U ∧ lh t = l},
    Set.Finite.image _ ((finite_level l).subset fun t ht ↦
      ⟨hU.wide.sub ht.1, ht.2⟩), ?_, fun r hr ↦ ?_⟩
  · rintro _ ⟨t, ⟨ht, hl⟩, rfl⟩
    obtain ⟨h1, h2⟩ := h.code _ (hU.wide.cone ht)
    exact ⟨(hDi h1).mp (h2.symm ▸ hU.hit t ht hl.ge), t, hU.wide.sub ht, by rw [h2, hqU]⟩
  · have hrP := hr.mem_left
    have hwr := h.wide r hrP
    have hrU := (h.le r hrP _ hq).mp hr
    rw [hqU] at hrU
    obtain ⟨t, ht, -, hl⟩ := hwr.exists_above hwr.empty_mem (n := l) (lh_empty ▸ Nat.zero_le _)
    obtain ⟨h1, h2⟩ := h.code _ (hU.wide.cone (hrU ht))
    obtain ⟨h3, h4⟩ := h.code _ (hwr.cone ht)
    exact ⟨_, ⟨t, ⟨hrU ht, hl⟩, rfl⟩, _, (h.le _ h3 r hrP).mpr (h4.symm ▸ subtreeAt_subset),
      (h.le _ h3 _ h1).mpr (by rw [h4, h2]; exact subtreeAt_mono hrU)⟩

/-- **The forcing with wide trees allows fusion.** -/
theorem IsCoded.fusing (h : IsCoded V Q J) (hab : IsPrograms.{u} a b) :
    Fusing V Q (orderSet Q.P Q.le J (zfNat a) (zfNat b)) (coneSet Q.P Q.le J) full.{u} where
  mem := orderSet_mem h.mem
  le n q p h1 := by
    obtain ⟨hq, hp, h1⟩ := (mem_orderSet h hab).mp h1
    exact (h.le q hq p hp).mpr h1.sub
  refl n p hp := (mem_orderSet h hab).mpr ⟨hp, hp, .refl (h.wide p hp) n⟩
  trans n r q p h1 h2 := by
    obtain ⟨hr, hq, h1⟩ := (mem_orderSet h hab).mp h1
    obtain ⟨-, hp, h2⟩ := (mem_orderSet h hab).mp h2
    exact (mem_orderSet h hab).mpr ⟨hr, hp, h1.trans h2 (h.wide q hq) (h.wide p hp)⟩
  fuse f hf hfF h1 := by
    obtain ⟨q, hq, h2⟩ := fusing_fuse h hf hfF fun n ↦ ((mem_orderSet h hab).mp (h1 n)).2.2
    exact ⟨q, hq, fun n ↦ (mem_orderSet h hab).mpr
      ⟨hq, apply_mem_codomain hfF (zfNat_mem_omega n), h2 n⟩⟩
  fin D hD hDP hdown p hp hdense n := by
    obtain ⟨q, hq, h1, E, hE, h2, h3⟩ := fusing_fin h hD hDP hdown hp hdense n
    refine ⟨q, (mem_orderSet h hab).mpr ⟨hq, hp, h1⟩, E, hE, fun d hd ↦ ?_, h3⟩
    obtain ⟨hdD, t, ht, h4⟩ := h2 d hd
    exact ⟨hdD, t, ht, (mem_coneSet h ht).mpr ⟨hDP hdD, hq, h4⟩⟩
  func t d d' q h1 h2 := by
    have ht : t ∈ full.{u} := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1).1
    obtain ⟨hd, -, h1⟩ := (mem_coneSet h ht).mp h1
    obtain ⟨hd', -, h2⟩ := (mem_coneSet h ht).mp h2
    exact h.inj d hd d' hd' (h1.trans h2.symm)

/-- **Wide trees preserve lines.** The iterands with wide trees have the one-step preservation
property for lines if the parameter `X` determines the code of the nodes. -/
theorem supplies_wide_preservesLines (M : CTM.{u}) {κ C Ω B X : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hX : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ θ N,
      ArithModel W θ N → X ∈ N → nodeCode M ∈ N) :
    Supplies (wideSpec M hκ ho) fun N Q ↦ PreservesLines N.carrier Q C Ω B X := by
  obtain ⟨a, b, hab⟩ := exists_programs.{u}
  refine BoundedPoset.supplies _ hκ ho fun N hN ↦ ?_
  have h := isCoded (isInjection_nodeCode M) (nodeCode_mem M) hN
  exact preservesLines_of_fusing (h.fusing hab) fun θ N' A hP hl hXN ↦
    wide_mem_submodel A hP hl (hX _ θ N' A hXN)

end TopologyByExample.Forcing.PartitionTight
