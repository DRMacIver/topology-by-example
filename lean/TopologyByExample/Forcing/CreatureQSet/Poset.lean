/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.PartitionForcing.Different.Nodes
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.Internal.Naturals

/-!
# The poset of trees with big sets of labels

The conditions are finitely branching trees of finite sequences without maximal nodes. At the
levels in a set `T` the sets of labels of the immediate successors of the nodes are big, with
exponents tending to infinity. Moreover the condition may decide only the right value of the `l`-th
function of the family: for each `l`, at all late nodes at levels in `T`, some label is right, which
means that its set contains the value of the function if and only if `l ∈ Y`.

The poset is trivial if the family of functions does not avoid small slaloms in the model, or if
the first uncountable ordinal has changed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The labels of the immediate successors of the node `t` in `p`. -/
def lab (p t : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun d ↦ snoc t d ∈ p) ZFSet.omega

/-- Extensions of sequences are definable. -/
theorem definable_snoc {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable3 V fun y t d ↦ y = snoc t d :=
  (PureDelta0.isSnoc 1 2 0).toDefinablePred

/-- Extensions of sequences belong to the model. -/
theorem snoc_mem_model {V : Set ZFSet.{u}} [TransitiveModel V] :
    ∀ t ∈ V, ∀ d ∈ V, snoc t d ∈ V := fun _ ht _ hd ↦
  (DefTerm.snoc (N := V) (.const ht) (.const hd)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem V

/-- The set of labels is a definable term. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.lab {V : Set ZFSet.{u}} [TransitiveModel V]
    {p t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hp : DefTerm V p) (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ CreatureQSet.lab (p ρ) (t ρ) := by
  have h (a) (ha : a ∈ V) (b) (hb : b ∈ V) : CreatureQSet.lab a b ∈ V := by
    refine sep_mem_of_definable ?_ omega_mem
    zfdef [definable_snoc]
    exact snoc_mem_model
  refine .app2 (F := CreatureQSet.lab) ?_ h hp ht
  have h' : Definable3 V fun y a b ↦ ∀ d ∈ V, d ∈ y ↔ d ∈ ZFSet.omega ∧ snoc b d ∈ a := by
    zfdef [definable_snoc]
    exact snoc_mem_model
  refine h'.of_iff fun ρ hρ ↦ ?_
  change (∀ d ∈ V, d ∈ ρ 0 ↔ d ∈ ZFSet.omega ∧ snoc (ρ 2) d ∈ ρ 1) ↔
    ρ 0 = CreatureQSet.lab (ρ 1) (ρ 2)
  constructor
  · exact fun h ↦ ZFSet.ext fun d ↦
      ⟨fun hd ↦ ZFSet.mem_sep.mpr ((h d (trans (hρ 0) hd)).mp hd),
      fun hd ↦ (h d (trans omega_mem (ZFSet.mem_sep.mp hd).1)).mpr (ZFSet.mem_sep.mp hd)⟩
  · exact fun h d _ ↦ h ▸ ZFSet.mem_sep

/-- The set of labels belongs to the model. -/
theorem lab_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p t : ZFSet.{u}} (hp : p ∈ V)
    (ht : t ∈ V) : lab p t ∈ V :=
  (DefTerm.lab (V := V) (.const hp) (.const ht)).mem (fun _ ↦ ∅) fun _ ↦ empty_mem V

/-- Membership in the set of labels. -/
theorem mem_nums_lab {p t : ZFSet.{u}} {d : ℕ} : d ∈ nums (lab p t) ↔ snoc t (zfNat d) ∈ p :=
  ZFSet.mem_sep.trans (and_iff_right (zfNat_mem_omega d))

namespace Params

variable (D : Params M)

/-- All finite sequences of labels. -/
def full : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ s →
    ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ D.ν ∧ v ∈ b) Seqs.{u}

/-- The set of labels is big at the place `j`, with the exponent `n`. -/
def BigAt (j n : ℕ) (O : Set ℕ) : Prop := D.sys.Big j n O

variable {D} in
/-- Big sets of labels are nonempty. -/
theorem BigAt.nonempty {j n : ℕ} {O : Set ℕ} (h : D.BigAt j n O) : O.Nonempty := D.sys.nonempty h

variable {D} in
/-- The exponent may be decreased. -/
theorem BigAt.mono {j n n' : ℕ} {O : Set ℕ} (h : D.BigAt j n O) (hn : n' ≤ n) : D.BigAt j n' O :=
  D.sys.mono h hn

variable {D} in
/-- Big sets of labels have few fixed points. -/
theorem BigAt.card_fixed {j n : ℕ} {O : Set ℕ} (h : D.BigAt j n O) :
    (fixed (Num.P j) (D.r j) O).card ≤ D.sys.fix j := D.sys.card_fixed h

variable {D} in
/-- If a big set of labels is covered by few sets, then one of them contains a big set. -/
theorem BigAt.colour {j n : ℕ} {O : Set ℕ} (h : D.BigAt j (n + 1) O) (K : ℕ → Set ℕ)
    (hK : ∀ d ∈ O, ∃ i < Num.C j, d ∈ K i) : ∃ i < Num.C j, ∃ O' ⊆ O ∩ K i, D.BigAt j n O' :=
  D.sys.colour h K hK

variable {D} in
/-- A label can be removed from a big set of labels. -/
theorem BigAt.remove {j n : ℕ} {O A : Set ℕ} (h : D.BigAt j (n + 1) O) (hA : A.Subsingleton) :
    ∃ O' ⊆ O, D.BigAt j n O' ∧ ∀ d ∈ O', d ∉ A := by
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨O, subset_rfl, h.mono (Nat.le_succ n), fun _ _ h ↦ h⟩
  · obtain ⟨O', hO', haO, h'⟩ := D.sys.remove h a
    exact ⟨O', hO', h', fun d hd hdA ↦ haO (hA hdA ha ▸ hd)⟩

/-- The label `d` is right for the index `l` at the place `j`. -/
def Right (Y l : ZFSet.{u}) (j d : ℕ) : Prop :=
  ZFSet.pair (ZFSet.pair l (zfNat j)) (zfNat d) ∈ D.E ↔ l ∈ Y

/-- The trees used as conditions. -/
structure IsCond (T Y p : ZFSet.{u}) : Prop where
  sub : p ⊆ D.full
  ne : ∅ ∈ p
  down : ∀ t ∈ p, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ p
  next : ∀ t ∈ p, ∃ d : ℕ, snoc t (zfNat d) ∈ p
  big : ∀ n : ℕ, ∃ k : ℕ, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (lab p t))
  right : ∀ l ∈ aleph1In M, ∃ k : ℕ, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
    ∃ d : ℕ, snoc t (zfNat d) ∈ p ∧ D.Right Y l (lh t) d

/-- The family of functions avoids small slaloms in the model `V`, which has the same first
uncountable ordinal. -/
structure Valid (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  aleph1 : aleph1In V = aleph1In M
  avoiding : Avoiding V Num.s' D.x

/-! ### The formula -/

/-- The number `j` is the domain of the finite sequence `t`. -/
def DomOn (w t j : ZFSet.{u}) : Prop :=
  (∀ i ∈ j, ∃ v ∈ w, ZFSet.pair i v ∈ t) ∧ ∀ v ∈ w, ZFSet.pair j v ∉ t

/-- The definition of conditions in the language of set theory. -/
def CondOn (V : Set ZFSet.{u}) (F z E I w β T : ZFSet.{u}) (y : ZFSet.{u} → Prop)
    (p : ZFSet.{u}) : Prop :=
  p ⊆ F ∧ z ∈ p ∧ (∀ t ∈ p, ∀ s ∈ F, s ⊆ t → s ∈ p) ∧ (∀ t ∈ p, ∃ d ∈ w, snoc t d ∈ p) ∧
  (∀ n ∈ w, ∃ k ∈ w, ∀ t ∈ p, ∀ j ∈ w, k ⊆ j → DomOn w t j → j ∈ T → ∃ O ∈ V, ∃ q ∈ V,
    q = ZFSet.pair n O ∧ ZFSet.pair j q ∈ β ∧ O ⊆ w ∧ ∀ d ∈ w, d ∈ O ↔ snoc t d ∈ p) ∧
  ∀ l ∈ I, ∃ k ∈ w, ∀ t ∈ p, ∀ j ∈ w, k ⊆ j → DomOn w t j → j ∈ T → ∃ d ∈ w, snoc t d ∈ p ∧
    ∃ q ∈ V, q = ZFSet.pair l j ∧ (ZFSet.pair q d ∈ E ↔ y l)

/-- Validity of the parameters in the language of set theory. -/
def ValidOn (V : Set ZFSet.{u}) (x I w σ : ZFSet.{u}) : Prop :=
  (¬∃ f ∈ V, IsInjection I w f) ∧ ∀ S ∈ V, (∀ q ∈ S, ∃ n ∈ w, ∃ a ∈ w, q = ZFSet.pair n a) →
    (∀ n ∈ w, ∀ c ∈ w, ZFSet.pair n c ∈ σ → ∃ y ∈ V, (∀ a ∈ y, a ∈ w) ∧
      (∀ a ∈ w, a ∈ y ↔ ZFSet.pair n a ∈ S) ∧ ∃ f ∈ V, IsInjection y c f) →
    ∃ ξ ∈ I, ∀ l ∈ I, ξ ⊆ l → ∃ k ∈ w, ∀ j ∈ w, k ⊆ j → ∀ a ∈ w,
      ZFSet.pair l (ZFSet.pair j a) ∈ x → ZFSet.pair j a ∉ S

section Basic

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D} {T Y p t : ZFSet.{u}}

/-- The set of all nodes belongs to the model. -/
theorem full_mem : D.full ∈ M := by
  have := D.width_N.mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  exact sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem hω)

/-- Nodes are finite sequences. -/
theorem full_sub : D.full ⊆ Seqs.{u} := ZFSet.sep_subset

/-- Initial segments of nodes are nodes. -/
theorem full_down (ht : t ∈ D.full) {s : ZFSet.{u}} (hs : s ∈ Seqs.{u}) (h : s ⊆ t) :
    s ∈ D.full :=
  ZFSet.mem_sep.mpr ⟨hs, fun n hn v hv hp ↦ (ZFSet.mem_sep.mp ht).2 n hn v hv (h hp)⟩

/-- The empty sequence is a node. -/
theorem empty_mem_full : ∅ ∈ D.full :=
  ZFSet.mem_sep.mpr ⟨empty_mem_finSeqs_omega, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The immediate successors of a node are given by the labels. -/
theorem snoc_mem_full (ht : t ∈ D.full) {d : ℕ} : snoc t (zfNat d) ∈ D.full ↔ d < D.N (lh t) := by
  have ht' := full_sub ht
  constructor
  · intro h
    obtain ⟨b, -, hb, hd⟩ := (ZFSet.mem_sep.mp h).2 _ (finSeqs_dom_mem_omega ht') _
      (zfNat_mem_omega d) (mem_snoc.mpr (.inl rfl))
    rw [dom_eq ht'] at hb
    rw [D.width_N.eq hb] at hd
    exact zfNat_mem_iff.mp hd
  · intro hd
    refine ZFSet.mem_sep.mpr ⟨snoc_mem_finSeqs ht' (zfNat_mem_omega d), fun a ha v hv hp ↦ ?_⟩
    rcases mem_snoc.mp hp with he | hp
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [dom_eq ht']
      exact ⟨_, zfNat_mem_omega _, D.width_N.val _, zfNat_mem_iff.mpr hd⟩
    · exact (ZFSet.mem_sep.mp ht).2 a ha v hv hp

/-- The length of an immediate successor. -/
theorem lh_snoc (ht : t ∈ Seqs.{u}) (d : ℕ) : lh (snoc t (zfNat d)) = lh t + 1 :=
  lh_eq (snoc_mem_finSeqs ht (zfNat_mem_omega d))
    (by rw [dom_snoc ht (zfNat_mem_omega d), dom_eq ht]; rfl)

/-- The set of all labels is big. -/
theorem bigAt_all {j n : ℕ} (h : n ≤ j) : D.BigAt j n {d | d < D.N j} := D.sys.all h

/-- The value of the function with index `l` at the place `j`. -/
def pt (D : Params M) (l : ZFSet.{u}) (j : ℕ) : ℕ :=
  open Classical in if h : l ∈ aleph1In M then (D.family.val l h j).choose else 0

/-- The values of the functions are given by the family. -/
theorem pair_mem_x {l b : ZFSet.{u}} (hl : l ∈ aleph1In M) {j : ℕ} :
    ZFSet.pair l (ZFSet.pair (zfNat j) b) ∈ D.x ↔ b = zfNat (D.pt l j) := by
  rw [pt, dite_eq_left hl]
  exact (D.family.val l hl j).choose_spec.2 b

/-- The values of the functions are points. -/
theorem pt_lt {l : ZFSet.{u}} (hl : l ∈ aleph1In M) (j : ℕ) : D.pt l j < Num.P j := by
  rw [pt, dite_eq_left hl]
  exact (D.family.val l hl j).choose_spec.1

/-- Right labels, in terms of the sets of points. -/
theorem right_iff {l : ZFSet.{u}} (hl : l ∈ aleph1In M) {j d : ℕ} (hd : d < D.N j) :
    D.Right Y l j d ↔ (D.r j d (D.pt l j) ↔ l ∈ Y) := by
  rw [Right, D.mem_E]
  refine iff_congr ⟨?_, fun h ↦ ⟨_, (pair_mem_x hl).mpr rfl, hd, h⟩⟩ Iff.rfl
  rintro ⟨a, ha, -, h⟩
  exact zfNat_injective ((pair_mem_x hl).mp ha) ▸ h

/-- If the value of a function is not fixed in a set of labels, then some label is right. -/
theorem exists_right {O : Set ℕ} {j : ℕ} (hN : ∀ d ∈ O, d < D.N j)
    {l : ZFSet.{u}} (hl : l ∈ aleph1In M) (h : D.pt l j ∉ fixed (Num.P j) (D.r j) O) :
    ∃ d ∈ O, D.Right Y l j d := by
  rw [mem_fixed, and_iff_right (pt_lt hl j)] at h
  push Not at h
  obtain ⟨d, hd, d', hd', h⟩ := h
  by_cases hY : l ∈ Y
  · rcases h with h | h
    exacts [⟨d, hd, (right_iff hl (hN d hd)).mpr (iff_of_true h.1 hY)⟩,
      ⟨d', hd', (right_iff hl (hN d' hd')).mpr (iff_of_true h.2 hY)⟩]
  · rcases h with h | h
    exacts [⟨d', hd', (right_iff hl (hN d' hd')).mpr (iff_of_false h.2 hY)⟩,
      ⟨d, hd, (right_iff hl (hN d hd)).mpr (iff_of_false h.1 hY)⟩]

/-- The labels of the successors of a node. -/
theorem lt_of_lab (hp : p ⊆ D.full) (ht : t ∈ p) {d : ℕ} (hd : d ∈ nums (lab p t)) :
    d < D.N (lh t) := (snoc_mem_full (hp ht)).mp (hp (mem_nums_lab.mp hd))

/-- The labels of the successors in the set of all nodes. -/
theorem nums_lab_full (ht : t ∈ D.full) : nums (lab D.full t) = {d | d < D.N (lh t)} :=
  Set.ext fun _ ↦ mem_nums_lab.trans (snoc_mem_full ht)

/-- The set of all nodes is a condition. -/
theorem isCond_full : D.IsCond T Y D.full where
  sub := fun _ h ↦ h
  ne := empty_mem_full
  down := fun _ ht _ ↦ full_down ht
  next := fun t ht ↦ ⟨0, (snoc_mem_full ht).mpr (D.N_pos _)⟩
  big := fun n ↦ ⟨n, fun t ht hn _ ↦ nums_lab_full ht ▸ bigAt_all hn⟩
  right := fun l hl ↦ ⟨0, fun t ht _ _ ↦ by
    obtain ⟨d, hd, h⟩ := exists_right (Y := Y) (O := nums (lab D.full t)) (j := lh t)
      (fun d hd ↦ lt_of_lab (fun _ h ↦ h) ht hd) hl (fun hf ↦ by
        rw [nums_lab_full ht, D.fixed_all] at hf
        exact Finset.notMem_empty _ hf)
    exact ⟨d, mem_nums_lab.mp hd, h⟩⟩

/-- The formula for domains. -/
theorem domOn_iff (ht : t ∈ Seqs.{u}) {j : ℕ} :
    DomOn ZFSet.omega.{u} t (zfNat j) ↔ j = lh t := by
  have hf {i : ℕ} : (∃ v ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat i) v ∈ t) ↔ i < lh t := by
    rw [← zfNat_mem_iff, ← dom_eq ht]
    exact ⟨fun ⟨v, _, h⟩ ↦ mem_dom.mpr ⟨v, h⟩, fun h ↦ ⟨_, finSeqs_apply_mem_omega ht h,
      pair_apply_mem (finSeqs_isFunction ht) h⟩⟩
  constructor
  · rintro ⟨h1, h2⟩
    refine le_antisymm (not_lt.mp fun hl ↦ ?_) (not_lt.mp fun hl ↦ ?_)
    · exact lt_irrefl _ (hf.mp (h1 _ (zfNat_mem_iff.mpr hl)))
    · obtain ⟨v, hv, h⟩ := hf.mpr hl
      exact h2 v hv h
  · rintro rfl
    refine ⟨fun i hi ↦ ?_, fun v hv h ↦ lt_irrefl _ (hf.mp ⟨v, hv, h⟩)⟩
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact hf.mpr hi'

/-- The formula describes the conditions. -/
theorem condOn_iff (hMV : M ⊆ V) (hp : p ∈ V) {y : ZFSet.{u} → Prop}
    (hy : ∀ l ∈ aleph1In M, y l ↔ l ∈ Y) :
    CondOn V D.full ∅ D.E (aleph1In M) ZFSet.omega D.β T y p ↔ D.IsCond T Y p := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hsub {k t : ZFSet.{u}} {Q : ZFSet.{u} → Prop} (ht : t ∈ Seqs.{u}) (hk : k ∈ ZFSet.omega) :
      (∀ j ∈ ZFSet.omega.{u}, k ⊆ j → DomOn ZFSet.omega t j → j ∈ T → Q j) ↔
        (k ⊆ zfNat (lh t) → zfNat (lh t) ∈ T → Q (zfNat (lh t))) := by
    constructor
    · exact fun h hk ↦ h _ (zfNat_mem_omega _) hk ((domOn_iff ht).mpr rfl)
    · intro h j hj hkj hd
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (domOn_iff ht).mp hd
      exact h hkj
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    have hs {t} (ht : t ∈ p) := full_sub (h1 ht)
    refine ⟨h1, h2, fun t ht s hs' hst ↦ h3 t ht s (full_down (h1 ht) hs' hst) hst,
      fun t ht ↦ exists_mem_omega.mp (h4 t ht), fun n ↦ ?_, fun l hl ↦ ?_⟩
    · obtain ⟨k, hk, h⟩ := exists_mem_omega.mp (h5 _ (zfNat_mem_omega n)) |>.imp fun k h ↦
        And.intro trivial h
      refine ⟨k, fun t ht hkt hT ↦ ?_⟩
      obtain ⟨O, -, _, -, rfl, hO, hOω, hOi⟩ := (hsub (hs ht) (zfNat_mem_omega k)).mp (h t ht)
        (zfNat_subset_iff.mpr hkt) hT
      have he : nums (lab p t) = nums O :=
        Set.ext fun d ↦ mem_nums_lab.trans (hOi _ (zfNat_mem_omega d)).symm
      exact he ▸ ((D.mem_β _ _ _).mp hO).2
    · obtain ⟨k, h⟩ := exists_mem_omega.mp (h6 l hl)
      refine ⟨k, fun t ht hkt hT ↦ ?_⟩
      obtain ⟨d, hd, _, -, rfl, h⟩ := exists_mem_omega.mp
        ((hsub (hs ht) (zfNat_mem_omega k)).mp (h t ht) (zfNat_subset_iff.mpr hkt) hT)
      exact ⟨d, hd, h.trans (hy l hl)⟩
  · intro h
    have hs {t} (ht : t ∈ p) := full_sub (h.sub ht)
    refine ⟨h.sub, h.ne, fun t ht s hs hst ↦ h.down t ht s (full_sub hs) hst,
      fun t ht ↦ exists_mem_omega.mpr (h.next t ht), fun n hn ↦ ?_, fun l hl ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hk⟩ := h.big n
      refine ⟨_, zfNat_mem_omega k, fun t ht ↦
        (hsub (hs ht) (zfNat_mem_omega k)).mpr fun hkt hT ↦ ?_⟩
      have hO : lab p t ∈ V := lab_mem hp (trans hp ht)
      refine ⟨lab p t, hO, _, pair_mem (nat_mem n) hO, rfl, (D.mem_β _ _ _).mpr ⟨fun z hz ↦ ?_,
        hk t ht (zfNat_subset_iff.mp hkt) hT⟩, ZFSet.sep_subset,
        fun d hd ↦ ZFSet.mem_sep.trans (and_iff_right hd)⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hz).1
      exact zfNat_mem_iff.mpr (lt_of_lab h.sub ht hz)
    · obtain ⟨k, hk⟩ := h.right l hl
      refine ⟨_, zfNat_mem_omega k, fun t ht ↦
        (hsub (hs ht) (zfNat_mem_omega k)).mpr fun hkt hT ↦ ?_⟩
      obtain ⟨d, hd, h⟩ := hk t ht (zfNat_subset_iff.mp hkt) hT
      exact ⟨_, zfNat_mem_omega d, hd, _, pair_mem (hMV (trans aleph1In_mem hl)) (nat_mem _), rfl,
        h.trans (hy l hl).symm⟩

/-- The formula describes the validity of the parameters. -/
theorem validOn_iff {σ : ZFSet.{u}} (hMV : M ⊆ V) (hσ : Width M Num.s' σ) :
    ValidOn V D.x (aleph1In M) ZFSet.omega σ ↔ D.Valid V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : (¬∃ f ∈ V, IsInjection (aleph1In M) ZFSet.omega f) ↔ aleph1In V = aleph1In M := by
    constructor
    · intro h
      refine (eq_aleph1In_of_char (hMV aleph1In_mem) isOrdinal_aleph1In h fun a ha ↦ ?_).symm
      obtain ⟨f, hf, h⟩ := isCountableIn_of_mem_aleph1In ha
      exact ⟨f, hMV hf, h⟩
    · intro h hc
      exact not_isCountableIn_aleph1In (M := V) (h ▸ hc)
  have hslim {S : ZFSet.{u}} (hS : S ∈ V) : ((∀ q ∈ S, ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, q = ZFSet.pair n a) ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u},
      ZFSet.pair n c ∈ σ → ∃ y ∈ V, (∀ a ∈ y, a ∈ ZFSet.omega) ∧
        (∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair n a ∈ S) ∧ ∃ f ∈ V, IsInjection y c f) ↔
      Slim V ZFSet.omega Num.s' S := by
    have hsz {y : ZFSet.{u}} {n : ℕ} (hy : y ∈ V) (hyω : ∀ a ∈ y, a ∈ ZFSet.omega)
        (hyi : ∀ a ∈ ZFSet.omega.{u}, a ∈ y ↔ ZFSet.pair (zfNat n) a ∈ S)
        (hS : ∀ a, ZFSet.pair (zfNat n) a ∈ S → a ∈ ZFSet.omega) :
        (∃ f ∈ V, IsInjection y (zfNat (Num.s' n)) f) ↔ (slice S n).encard ≤ Num.s' n := by
      refine (hasInjectionIn_iff_size hy (nat_mem _)
        (size_zfNat (Num.s' n) ▸ ENat.natCast_ne_top _)).trans ?_
      rw [size_zfNat]
      refine iff_of_eq (congrArg (· ≤ _) (congrArg Set.encard (Set.ext fun a ↦ ?_)))
      exact ⟨fun h ↦ (hyi a (hyω a h)).mp h, fun h ↦ (hyi a (hS a h)).mpr h⟩
    constructor
    · rintro ⟨hs, h⟩
      have hs' : S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun q hq ↦ by
        obtain ⟨n, hn, a, ha, rfl⟩ := hs q hq
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
      refine ⟨hS, hs', fun n ↦ ?_⟩
      obtain ⟨y, hy, hyω, hyi, hf⟩ := h _ (zfNat_mem_omega n) _ (zfNat_mem_omega _) (hσ.val n)
      exact (hsz hy hyω hyi fun a ha ↦ (ZFSet.pair_mem_prod.mp (hs' ha)).2).mp hf
    · intro h
      refine ⟨fun q hq ↦ ZFSet.mem_prod.mp (h.sub hq), fun n hn c _ hc ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := hσ.eq hc
      have hn := nat_mem (V := V) n
      have hy : ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) ZFSet.omega ∈ V :=
        sep_mem_of_definable (by zfdef) hω
      have hyω : ∀ a ∈ ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) ZFSet.omega,
        a ∈ ZFSet.omega := fun a ha ↦ (ZFSet.mem_sep.mp ha).1
      have hyi : ∀ a ∈ ZFSet.omega.{u}, a ∈ ZFSet.sep (fun a ↦ ZFSet.pair (zfNat n) a ∈ S)
        ZFSet.omega ↔ ZFSet.pair (zfNat n) a ∈ S := fun a ha ↦
          ZFSet.mem_sep.trans (and_iff_right ha)
      exact ⟨_, hy, hyω, hyi, (hsz hy hyω hyi fun a ha ↦
        (ZFSet.pair_mem_prod.mp (h.sub ha)).2).mpr (h.bound n)⟩
  have hmiss {ξ S : ZFSet.{u}} : (∀ l ∈ aleph1In M, ξ ⊆ l → ∃ k ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, k ⊆ j → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair l (ZFSet.pair j a) ∈ D.x → ZFSet.pair j a ∉ S) ↔
      ∀ l ∈ aleph1In M, ξ ⊆ l → ∀ᶠ j : ℕ in Filter.atTop, Misses D.x l S (zfNat j) := by
    refine forall₃_congr fun l hl _ ↦ ?_
    rw [exists_mem_omega, Filter.eventually_atTop]
    refine exists_congr fun k ↦ ⟨fun h j hj a ha ↦ ?_, fun h j hj hkj a _ ha ↦ ?_⟩
    · exact h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) a
        (by rw [(pair_mem_x hl).mp ha]; exact zfNat_mem_omega _) ha
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact h j (zfNat_subset_iff.mp hkj) a ha
  constructor
  · rintro ⟨h, h'⟩
    have h := h1.mp h
    refine ⟨h, fun S hS ↦ ?_⟩
    obtain ⟨hS1, hS2⟩ := (hslim hS.mem).mpr hS
    obtain ⟨ξ, hξ, hx⟩ := h' S hS.mem hS1 hS2
    rw [h]
    exact ⟨ξ, hξ, hmiss.mp hx⟩
  · intro h
    refine ⟨h1.mpr h.aleph1, fun S hS hS1 hS2 ↦ ?_⟩
    obtain ⟨ξ, hξ, hx⟩ := h.avoiding S ((hslim hS).mp ⟨hS1, hS2⟩)
    rw [h.aleph1] at hξ hx
    exact ⟨ξ, hξ, hmiss.mpr hx⟩

/-! ### The poset -/

variable (D) in
/-- The conditions of the poset. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (T Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ p = D.full ∨ D.Valid V ∧ D.IsCond T Y p) (powersetIn V D.full)

/-- The members of the set of conditions. -/
theorem mem_conds (hMV : M ⊆ V) :
    p ∈ D.conds V T Y ↔ p ∈ V ∧ (p = D.full ∨ D.Valid V ∧ D.IsCond T Y p) := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn (hMV full_mem), and_assoc]
  refine and_congr_right fun _ ↦ and_iff_right_of_imp ?_
  rintro (rfl | h)
  exacts [fun _ h ↦ h, h.2.sub]

/-- The set of conditions belongs to the model. -/
theorem conds_mem (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) : D.conds V T Y ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := hMV D.full_mem
  have hβ := hMV D.β_mem
  have hE := hMV D.E_mem
  have h1 := hMV (aleph1In_mem (M := M))
  have h : Definable1 V fun p ↦ p = D.full ∨ D.Valid V ∧
      CondOn V D.full ∅ D.E (aleph1In M) ZFSet.omega D.β T (· ∈ Y) p := by
    unfold CondOn DomOn
    zfdef [definable_snoc]
    all_goals exact snoc_mem_model
  refine sep_mem_of_definable (h.of_iff fun ρ hρ ↦ ?_) (powersetIn_mem hF)
  exact or_congr_right (and_congr_right fun _ ↦ condOn_iff hMV (hρ 0) fun _ _ ↦ Iff.rfl)

variable (D) in
/-- The poset of trees with big sets of labels at the levels in `T`, which codes the set `Y`. -/
def poset (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) : ForcingPoset V where
  P := D.conds V T Y
  le := ZFSet.pairSep (fun p q ↦ p ⊆ q) (D.conds V T Y) (D.conds V T Y)
  one := D.full
  P_mem := conds_mem hMV hT hY
  le_mem := pairSep_mem (by zfdef) (conds_mem hMV hT hY) (conds_mem hMV hT hY)
  one_mem := hMV D.full_mem
  one_mem_P := (mem_conds hMV).mpr ⟨hMV D.full_mem, .inl rfl⟩
  le_subset := by
    intro z hz
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun p h ↦ ZFSet.mem_pairSep.mpr ⟨p, h, p, h, rfl, fun _ h ↦ h⟩
  le_trans := fun p q r h k ↦ by
    obtain ⟨_, hp, _, -, he, h₁⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hr, he, h₂⟩ := ZFSet.mem_pairSep.mp k
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hp, _, hr, rfl, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun p h ↦ ZFSet.mem_pairSep.mpr ⟨p, h, _,
    (mem_conds hMV).mpr ⟨hMV D.full_mem, .inl rfl⟩, rfl,
    (mem_powersetIn (hMV full_mem)).mp (ZFSet.mem_sep.mp h).1 |>.2⟩

/-- The order of the poset is inclusion. -/
theorem poset_le (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) {q : ZFSet.{u}} :
    (D.poset hMV hT hY).Le p q ↔ p ∈ D.conds V T Y ∧ q ∈ D.conds V T Y ∧ p ⊆ q := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hp, hq, h⟩ ↦ ⟨p, hp, q, hq, rfl, h⟩⟩
  rintro ⟨_, hp, _, hq, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, hq, h⟩

/-- If the parameters are valid, then the conditions are the trees. -/
theorem mem_conds_of_valid (hMV : M ⊆ V) (hv : D.Valid V) :
    p ∈ D.conds V T Y ↔ p ∈ V ∧ D.IsCond T Y p := by
  rw [mem_conds hMV]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ .inr ⟨hv, h⟩⟩
  rintro (rfl | h)
  exacts [isCond_full, h.2]

end Basic

end Params

end TopologyByExample.Forcing.CreatureQSet
