/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Stage
public import TopologyByExample.Forcing.PartitionTight.Quotient
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Definability of the stages

The stages of the fusion and the transitions between them are definable over the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N C Ω B A e Y P D T l p p' U U' g H H' O : ZFSet.{u}}
  {w w' : Node} {F F' : List ℕ} {ℓ : Line.{u}}

/-- An arithmetical relation between three nodes is definable. -/
theorem exists_rel₃ {E : Node → Node → Node → Prop}
    (hE : Ar (reals V) fun p : Node × Node × Node ↦ E p.1 p.2.1 p.2.2) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V R ∧
      ∀ a b c, R (nd a) (nd b) (nd c) ↔ E a b c := by
  have hV := arithClosed_reals (V := V)
  let f (q : Node) : Node × Node := Denumerable.ofNat (Node × Node) (encode q)
  have hf : Primrec f := (Primrec.ofNat _).comp .encode
  have h1 : nodeRel.{u} (fun q a ↦ (f q).1 = a) ∈ V :=
    nodeRel_mem (.eq hV (Primrec.fst.comp (hf.comp .fst)) .snd)
  have h2 : nodeRel.{u} (fun q a ↦ (f q).2 = a) ∈ V :=
    nodeRel_mem (.eq hV (Primrec.snd.comp (hf.comp .fst)) .snd)
  have h3 : nodeRel.{u} (fun q c ↦ E (f q).1 (f q).2 c) ∈ V :=
    nodeRel_mem (hE.comp hV (f := fun p : Node × Node ↦ ((f p.1).1, (f p.1).2, p.2))
      (Primrec.pair (Primrec.fst.comp (hf.comp .fst))
        (Primrec.pair (Primrec.snd.comp (hf.comp .fst)) .snd)))
  refine ⟨fun a b c ↦ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair q a ∈ nodeRel (fun q a ↦ (f q).1 = a) ∧
    ZFSet.pair q b ∈ nodeRel (fun q a ↦ (f q).2 = a) ∧
      ZFSet.pair q c ∈ nodeRel (fun q c ↦ E (f q).1 (f q).2 c), by zfdef, fun a b c ↦ ?_⟩
  simp only [PartitionTight.exists_node, mem_nodeRel]
  constructor
  · rintro ⟨q, rfl, rfl, h⟩
    exact h
  · intro h
    obtain ⟨q, hq⟩ := exists_encode (encode (a, b))
    have : f q = (a, b) := by
      change Denumerable.ofNat (Node × Node) (encode q) = _
      rw [hq, Denumerable.ofNat_encode]
    exact ⟨q, by rw [this], by rw [this], by rwa [this]⟩

/-- The set for a family of nodes with states. -/
def famSet (G : Set (Node × St)) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u s, z = ZFSet.pair (nd u) (ZFSet.pair (zfNat s.1) (nd s.2)) ∧ (u, s) ∈ G)
    (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The family of nodes with states which is given by a set. -/
def famOf (H : ZFSet.{u}) : Set (Node × St) :=
  {q | ZFSet.pair (nd q.1) (ZFSet.pair (zfNat q.2.1) (nd q.2.2)) ∈ H}

/-- Membership in the family given by a set. -/
theorem mem_famOf {u : Node} {a : ℕ} : (u, (a, F)) ∈ famOf H ↔
    ZFSet.pair (nd u) (ZFSet.pair (zfNat a) (nd F)) ∈ H := Iff.rfl

/-- The set of a family gives the family. -/
theorem famOf_famSet (G : Set (Node × St)) : famOf (famSet.{u} G) = G := by
  ext ⟨u, a, F⟩
  rw [mem_famOf, famSet, ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨nd_mem_omega u,
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, nd_mem_omega F⟩⟩)]
  constructor
  · rintro ⟨u', ⟨a', F'⟩, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    rwa [nd_injective h1, zfNat_injective h2, nd_injective h3]
  · exact fun h ↦ ⟨u, (a, F), rfl, h⟩

/-- The set of an arithmetical family belongs to the submodel. -/
theorem famSet_mem (h : ArithModel V θ N) {G : Set (Node × St)} (hG : Ar (reals N) (· ∈ G)) :
    famSet G ∈ N := by
  have hne := h.nonempty
  have hω := h.omega
  obtain ⟨R, hR, hRd⟩ := h.exists_rel (E := fun u a F _ _ ↦ (u, (encode a, F)) ∈ G)
    (hG.comp h.arithClosed (f := fun p : Node5 ↦ (p.1, (encode p.2.1, p.2.2.1)))
      (Primrec.pair .fst (Primrec.pair (Primrec.encode.comp (Primrec.fst.comp .snd))
        (Primrec.fst.comp (Primrec.snd.comp .snd)))))
  have h1 := prod_mem_submodel h.model hω hω
  have := sep_mem_model h.model (prod_mem_submodel h.model hω h1) (R := fun z ↦
    ∃ u ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega ZFSet.omega, z = ZFSet.pair u y ∧
      ∃ a ∈ ZFSet.omega.{u}, ∃ F ∈ ZFSet.omega.{u}, y = ZFSet.pair a F ∧ R u a F F F)
    (by bdef hne [hRd _ _ _ _ _ (.var hne 3) (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0)])
  convert this using 1
  ext z
  rw [famSet, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  simp only [PartitionTight.exists_node, hR]
  constructor
  · rintro ⟨u, ⟨a, F⟩, rfl, h⟩
    obtain ⟨a, rfl⟩ := exists_encode a
    exact ⟨u, _, (ZFSet.pair_mem_prod.mp hz).2, rfl, a, F, rfl, h⟩
  · rintro ⟨u, _, -, rfl, a, F, rfl, h⟩
    exact ⟨u, (encode a, F), rfl, h⟩

/-- The family given by a set in the submodel is arithmetical. -/
theorem ar_famOf (h : ArithModel V θ N) (hH : H ∈ N) : Ar (reals N) (· ∈ famOf H) := by
  have hne := h.nonempty
  exact Ar.of_iff (ar_four h (R := fun u a F _ ↦ ZFSet.pair u (ZFSet.pair a F) ∈ H)
    (fun i j k _ ↦ by bdef hne) (f₁ := fun q : Node × St ↦ encode q.1) (f₂ := fun q ↦ q.2.1)
    (f₃ := fun q ↦ encode q.2.2) (f₄ := fun _ ↦ 0) (Primrec.encode.comp .fst)
    (Primrec.fst.comp .snd) (Primrec.encode.comp (Primrec.snd.comp .snd)) (.const _))
    fun _ ↦ Iff.rfl

/-! ### Formulas -/

/-- Membership of numbers in lists. -/
def memRel : ZFSet.{u} := nodeRel fun k F ↦ encode k ∈ F

/-- Inclusion of lists. -/
def subRel : ZFSet.{u} := nodeRel fun F F' ↦ F ⊆ F'

/-- The relation belongs to the model. -/
theorem memRel_mem : memRel ∈ V := by
  have hV := arithClosed_reals (V := V)
  exact nodeRel_mem (.listMem hV (Primrec.encode.comp .fst) .snd)

/-- The relation belongs to the model. -/
theorem subRel_mem : subRel ∈ V := by
  have hV := arithClosed_reals (V := V)
  refine nodeRel_mem (Ar.of_iff (R := fun p : Node × Node ↦ ∀ k : ℕ, k ∈ p.1 → k ∈ p.2)
    (.all hV (.imp hV (.listMem hV .snd (Primrec.fst.comp .fst))
      (.listMem hV .snd (Primrec.snd.comp .fst)))) fun _ ↦ Iff.rfl)

/-- The formula for `Off`. -/
def OffF (e r F : ZFSet.{u}) : Prop := ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k F ∈ memRel → Free e r k

/-- The formula for `Dcd`. -/
def DcdF (P e U r F u : ZFSet.{u}) : Prop := ∀ s ∈ P, s ⊆ r →
  (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k F ∈ memRel → ¬ Free e s k) → ZFSet.pair s u ∈ U

private theorem forall_mem_list {Q : ZFSet.{u} → Prop} :
    (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (nd F) ∈ memRel → Q k) ↔ ∀ k ∈ F, Q (zfNat k) := by
  simp only [forall_node, memRel, mem_nodeRel]
  refine ⟨fun h k hk ↦ ?_, fun h k hk ↦ h _ hk⟩
  obtain ⟨k, rfl⟩ := exists_encode k
  exact h k hk

/-- The formula describes `Off`. -/
theorem offF_iff {r : ZFSet.{u}} : OffF e r (nd F) ↔ Off e r F := forall_mem_list

/-- The formula describes `Dcd`. -/
theorem dcdF_iff {r : ZFSet.{u}} {u : Node} : DcdF P e U r (nd F) (nd u) ↔ Dcd e P U r F u := by
  unfold DcdF Dcd Full
  simp only [forall_mem_list]

/-- The formula is definable. -/
theorem definable_off (he : e ∈ V) : Definable2 V (OffF e) := by
  have h1 := definable_free he
  have h2 : memRel ∈ V := memRel_mem
  unfold OffF
  zfdef [h1]

/-- The formula is definable. -/
theorem definable_dcd (he : e ∈ V) (hP : P ∈ V) :
    DefinablePred V fun ρ ↦ DcdF P e (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h1 := definable_free he
  have h2 : memRel ∈ V := memRel_mem
  unfold DcdF
  zfdef [h1]

/-- The tables are definable. -/
theorem exists_tab (hP : P ∈ V) (hs : stepSet C Ω ∈ V) (hΩ : Ω ∈ V) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V R ∧
      ∀ U (w : Node) p, R U (nd w) p ↔ Tab C Ω P U w.length p := by
  have hV := arithClosed_reals (V := V)
  obtain ⟨E, hE, hEi⟩ := exists_rel₃ (V := V) (E := fun w u v : Node ↦ Under w.length u v ∧
    u.take w.length = v.take w.length) (by
      have hw : Primrec fun p : Node × Node × Node ↦ p.1.length := Primrec.list_length.comp .fst
      have hu : Primrec fun p : Node × Node × Node ↦ p.2.1 := Primrec.fst.comp .snd
      have hv : Primrec fun p : Node × Node × Node ↦ p.2.2 := Primrec.snd.comp .snd
      refine (ar_under hV hw hu hv).and hV (ar_take hV (R := fun p t ↦ t = p.2.2.take p.1.length)
        hw hu (ar_take hV (α := (Node × Node × Node) × Node) (n := fun q ↦ q.1.1.length)
          (v := fun q ↦ q.1.2.2) (R := fun q t ↦ q.2 = t) (hw.comp .fst) (hv.comp .fst)
            (.eq hV (Primrec.snd.comp .fst) .snd))))
  have hl : longRel ∈ V := longRel_mem
  have hZ : ZFSet.prod Ω ZFSet.omega ∈ V := prod_mem hΩ omega_mem
  refine ⟨fun U w p ↦ (∀ s ∈ P, s ⊆ p → ∀ s' ∈ P, s' ⊆ s → ∀ u ∈ ZFSet.omega.{u},
    ZFSet.pair s u ∈ U → ZFSet.pair s' u ∈ U) ∧ (∀ s ∈ P, ∀ u ∈ ZFSet.omega.{u},
      ∀ v ∈ ZFSet.omega.{u}, E w u v → ZFSet.pair s u ∈ U → ZFSet.pair s v ∈ U) ∧
    ∀ s ∈ P, s ⊆ p → ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair w u ∈ longRel → ZFSet.pair s u ∈ U →
      ∀ z ∈ ZFSet.prod Ω ZFSet.omega, ∃ s' ∈ P, s' ⊆ s ∧ ∃ u' ∈ ZFSet.omega.{u},
        ZFSet.pair z (ZFSet.pair u u') ∈ stepSet C Ω ∧ ZFSet.pair s' u' ∈ U,
    by zfdef [hE], fun U w p ↦ ?_⟩
  simp only [forall_node, PartitionTight.exists_node, hEi, longRel, mem_nodeRel]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, fun s hs u v h4 h5 ↦ h2 s hs u v ⟨h4, h5⟩, fun s hs hsp u hu h b hb m ↦ ?_⟩
    obtain ⟨s', hs', h4, u', h5, h6⟩ := h3 s hs hsp u hu h _
      (ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega m⟩)
    obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h5
    exact ⟨s', hs', h4, x, hx, h6⟩
  · intro h
    refine ⟨h.down, fun s hs u v h4 ↦ h.mono s hs u v h4.1 h4.2, fun s hs hsp u hu h1 z hz ↦ ?_⟩
    obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨s', hs', h4, x, hx, h5⟩ := h.ext s hs hsp u hu h1 b hb m
    exact ⟨s', hs', h4, _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h5⟩

/-- The formula for the conditions about the family of a stage. -/
def FamF (C Ω P e O p w U g H : ZFSet.{u}) : Prop :=
  (∀ u ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ F ∈ ZFSet.omega.{u},
    ZFSet.pair u (ZFSet.pair a F) ∈ H → ZFSet.pair w u ∈ initial →
      (∃ r ∈ P, IsCond g a r ∧ r ⊆ p ∧ OffF e r F ∧ DcdF P e U r F u) ∧
      ∀ z ∈ ZFSet.prod Ω ZFSet.omega, ∃ u' ∈ ZFSet.omega.{u},
        ZFSet.pair z (ZFSet.pair u u') ∈ stepSet C Ω ∧
          ∃ a' ∈ ZFSet.omega.{u}, ∃ F' ∈ ZFSet.omega.{u}, ZFSet.pair u' (ZFSet.pair a' F') ∈ H) ∧
  (∀ u ∈ ZFSet.omega.{u}, ∀ u' ∈ ZFSet.omega.{u}, ZFSet.pair u u' ∈ oneStep →
    ∀ a ∈ ZFSet.omega.{u}, ∀ F ∈ ZFSet.omega.{u}, ZFSet.pair u' (ZFSet.pair a F) ∈ H →
      ZFSet.pair w u ∈ initial → ∃ a' ∈ ZFSet.omega.{u}, ∃ F' ∈ ZFSet.omega.{u},
        ZFSet.pair u (ZFSet.pair a' F') ∈ H) ∧
  ∀ n ∈ ZFSet.omega.{u}, ∃ u ∈ ZFSet.omega.{u}, (∃ a ∈ ZFSet.omega.{u}, ∃ F ∈ ZFSet.omega.{u},
    ZFSet.pair u (ZFSet.pair a F) ∈ H) ∧ ZFSet.pair n u ∈ longRel ∧ ZFSet.pair w u ∈ O

/-- Quantification over the numbers of the model. -/
theorem forall_num {Q : ZFSet.{u} → Prop} :
    (∀ k ∈ ZFSet.omega.{u}, Q k) ↔ ∀ k : ℕ, Q (zfNat k) :=
  ⟨fun h k ↦ h _ (zfNat_mem_omega k), fun h k hk ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact h k⟩

/-- Quantification over the numbers of the model. -/
theorem exists_num {Q : ZFSet.{u} → Prop} :
    (∃ k ∈ ZFSet.omega.{u}, Q k) ↔ ∃ k : ℕ, Q (zfNat k) :=
  ⟨fun ⟨k, hk, h⟩ ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, h⟩, fun ⟨k, h⟩ ↦ ⟨_, zfNat_mem_omega k, h⟩⟩

/-- The formula is definable. -/
theorem definable_fam (hP : P ∈ V) (he : e ∈ V) (hs : stepSet C Ω ∈ V) (hΩ : Ω ∈ V) (hO : O ∈ V) :
    DefinablePred V fun ρ ↦ FamF C Ω P e O (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hV := arithClosed_reals (V := V)
  have h1 := definable_off he
  have h2 := definable_free he
  have h3 : memRel ∈ V := memRel_mem
  have h4 : longRel ∈ V := longRel_mem
  have h5 : oneStep ∈ V := nodeRel_mem (by arith hV)
  have h6 : initial ∈ V := nodeRel_mem (by arith hV)
  have hZ : ZFSet.prod Ω ZFSet.omega ∈ V := prod_mem hΩ omega_mem
  have hr := rndBinSeqs_mem (M := V)
  unfold FamF DcdF IsCond
  zfdef [h1, h2]

/-- The formula describes the conditions about the family of a stage. -/
theorem famF_iff (hP : ∀ r ∈ P, r ⊆ rndBinSeqs) (hg : ∀ a, cond g a ∈ P) :
    FamF C Ω P e (lineRel C ℓ) p (nd w) U g H ↔
      (∀ u s, (u, s) ∈ famOf H → w <+: u → cond g s.1 ⊆ p ∧ Off e (cond g s.1) s.2 ∧
        Dcd e P U (cond g s.1) s.2 u) ∧
      (∀ u s, (u, s) ∈ famOf H → w <+: u → ∀ b ∈ Ω, ∀ m, ∃ x, Good C b m x ∧
        ∃ s', (u ++ [x], s') ∈ famOf H) ∧
      (∀ u x s, (u ++ [x], s) ∈ famOf H → w <+: u → ∃ s', (u, s') ∈ famOf H) ∧
      Meets C ℓ {u | ∃ s, (u, s) ∈ famOf H} w := by
  have hc (a : ℕ) (Q : ZFSet.{u} → Prop) :
      (∃ r ∈ P, IsCond g (zfNat a) r ∧ Q r) ↔ Q (cond g a) := by
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      rwa [← (isCond_iff (hP r hr)).mp h1]
    · exact fun h ↦ ⟨_, hg a, (isCond_iff (hP _ (hg a))).mpr rfl, h⟩
  have hs (u : Node) : (∃ a ∈ ZFSet.omega.{u}, ∃ F ∈ ZFSet.omega.{u},
      ZFSet.pair (nd u) (ZFSet.pair a F) ∈ H) ↔ ∃ s, (u, s) ∈ famOf H := by
    rw [exists_num]
    simp only [PartitionTight.exists_node]
    exact ⟨fun ⟨a, F, h⟩ ↦ ⟨(a, F), h⟩, fun ⟨⟨a, F⟩, h⟩ ↦ ⟨a, F, h⟩⟩
  constructor
  · rintro ⟨h1, h2, h3⟩
    have h1' (u : Node) (s : St) (hu : (u, s) ∈ famOf H) (hw : w <+: u) :=
      h1 _ (nd_mem_omega u) _ (zfNat_mem_omega s.1) _ (nd_mem_omega s.2) hu (mem_nodeRel.mpr hw)
    refine ⟨fun u s hu hw ↦ ?_, fun u s hu hw b hb m ↦ ?_, fun u x s hu hw ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨h4, h5, h6⟩ := (hc _ _).mp (h1' u s hu hw).1
      exact ⟨h4, offF_iff.mp h5, dcdF_iff.mp h6⟩
    · obtain ⟨u', hu', h4, h5⟩ := (h1' u s hu hw).2 _
        (ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega m⟩)
      obtain ⟨u', rfl⟩ := PartitionTight.exists_node.mp ⟨u', hu', rfl⟩
      obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h4
      exact ⟨x, hx, (hs _).mp h5⟩
    · exact (hs u).mp (h2 _ (nd_mem_omega u) _ (nd_mem_omega (u ++ [x])) (mem_nodeRel.mpr ⟨x, rfl⟩)
        _ (zfNat_mem_omega s.1) _ (nd_mem_omega s.2) hu (mem_nodeRel.mpr hw))
    · obtain ⟨u, hu, h4, h5, h6⟩ := h3 _ (nd_mem_omega (List.replicate n 0))
      obtain ⟨u, rfl⟩ := PartitionTight.exists_node.mp ⟨u, hu, rfl⟩
      obtain ⟨h6, h7⟩ := mem_nodeRel.mp h6
      exact ⟨u, (hs u).mp h4, h6, by simpa using mem_nodeRel.mp h5, h7⟩
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨forall_node.mpr fun u ↦ forall_num.mpr fun a ↦ forall_node.mpr fun F hu hw ↦ ?_,
      forall_node.mpr fun u ↦ forall_node.mpr fun u' hu' ↦ forall_num.mpr fun a ↦
        forall_node.mpr fun F hu hw ↦ ?_, forall_node.mpr fun n ↦ ?_⟩
    · have hw := mem_nodeRel.mp hw
      obtain ⟨h5, h6, h7⟩ := h1 u (a, F) hu hw
      refine ⟨(hc _ _).mpr ⟨h5, offF_iff.mpr h6, dcdF_iff.mpr h7⟩, fun z hz ↦ ?_⟩
      obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨x, hx, h8⟩ := h2 u (a, F) hu hw b hb m
      exact ⟨_, nd_mem_omega (u ++ [x]), mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, (hs _).mpr h8⟩
    · obtain ⟨x, rfl⟩ := mem_nodeRel.mp hu'
      exact (hs u).mpr (h3 u x (a, F) hu (mem_nodeRel.mp hw))
    · obtain ⟨u, hu, h5, h6, h7⟩ := h4 n.length
      exact ⟨_, nd_mem_omega u, (hs u).mpr hu, mem_nodeRel.mpr h6, mem_nodeRel.mpr ⟨h5, h7⟩⟩

end TopologyByExample.Forcing.PartitionQSet
