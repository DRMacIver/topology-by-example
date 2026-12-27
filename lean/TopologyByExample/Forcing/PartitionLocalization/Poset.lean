/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionLocalization.Decide
public import TopologyByExample.Forcing.PartitionLocalization.Order
public import TopologyByExample.Forcing.PartitionTight.Fusion
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.OpenColouring.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The poset of fat trees allows fusion

The conditions are the fat trees, ordered by inclusion. This forcing has orders `≤ₙ` with fusion,
and below a condition obtained by fusion each dense set is met by finitely many cones of a tree. So
the general theorem on such forcings applies, and the poset has the one-step preservation property
for lines.

The definitions of the conditions and of the orders are expressed through five sets in the ground
model: the nodes, the pairs of a number and a longer node, the pairs of a node and an immediate
successor, the sets of nodes, and the triples of an exponent, a node and a big set of immediate
successors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different CreatureQSet
open CreatureQSet.Params PartitionTight

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {𝒟 A f p q s t v x y S T U X θ N : ZFSet.{u}} {h j k m n : ℕ}

/-! ### The parameters -/

/-- The pairs of a number and a longer node. -/
def lenSet (D : Params M) : ZFSet.{u} :=
  ZFSet.pairSep (fun i t ↦ i ∈ dom t) ZFSet.omega D.full

/-- The pairs of a node and an immediate successor. -/
def sucSet (D : Params M) : ZFSet.{u} :=
  ZFSet.pairSep (fun t v ↦ ∃ d ∈ ZFSet.omega.{u}, v = snoc t d) D.full D.full

/-- The sets of nodes in the ground model. -/
def famSet (D : Params M) : ZFSet.{u} := powersetIn M D.full

/-- The triples of an exponent `n`, a node `t` and a set of immediate successors of `t` whose
labels are big with the exponent `n`. -/
def bigSet (D : Params M) : ZFSet.{u} :=
  ZFSet.pairSep (fun n y ↦ ∃ t ∈ D.full, ∃ A ∈ famSet D, y = ZFSet.pair t A ∧ ∃ O ∈ M,
    ZFSet.pair (dom t) (ZFSet.pair n O) ∈ D.β ∧ (∀ d ∈ O, snoc t d ∈ A) ∧
      ∀ v ∈ A, ∃ d ∈ O, v = snoc t d) ZFSet.omega (ZFSet.prod D.full (famSet D))

omit [TransitiveModel V] in
/-- Comparison of numbers with lengths. -/
theorem mem_lenSet (ht : t ∈ D.full) : ZFSet.pair (zfNat n) t ∈ lenSet D ↔ n < lh t := by
  have h1 : zfNat.{u} n ∈ dom t ↔ n < lh t := by rw [dom_eq (full_sub ht), zfNat_mem_iff]
  rw [← h1, lenSet, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, zfNat_mem_omega n, t, ht, rfl, h⟩

/-- The pairs of a node and an immediate successor. -/
theorem mem_sucSet (ht : t ∈ D.full) (hv : v ∈ D.full) :
    ZFSet.pair t v ∈ sucSet D ↔ ∃ d : ℕ, v = snoc t (zfNat d) := by
  refine Iff.trans ?_ (exists_mem_omega (P := fun d ↦ v = snoc t d))
  rw [sucSet, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨t, ht, v, hv, rfl, h⟩

theorem lenSet_mem (D : Params M) : lenSet D ∈ M :=
  pairSep_mem (by zfdef) omega_mem D.full_mem

theorem famSet_mem (D : Params M) : famSet D ∈ M := powersetIn_mem D.full_mem

theorem sucSet_mem (D : Params M) : sucSet D ∈ M := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  exact pairSep_mem (by zfdef [definable_snoc]) D.full_mem D.full_mem

theorem bigSet_mem (D : Params M) : bigSet D ∈ M := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hF := D.full_mem
  have hβ := D.β_mem
  have hA := famSet_mem D
  refine pairSep_mem ?_ hω (prod_mem hF hA)
  zfdef [definable_snoc]
  exact fun a ha b hb ↦ snoc_mem_model a ha b hb

/-- The formula for big sets of immediate successors. -/
def SplF (W A n T t : ZFSet.{u}) : Prop :=
  ∃ B ∈ A, ZFSet.pair n (ZFSet.pair t B) ∈ W ∧ ∀ v ∈ B, v ∈ T

/-- The formula for fat trees. -/
def FatF (F Λ R A W T : ZFSet.{u}) : Prop := (∀ t ∈ T, t ∈ F) ∧ (∃ t ∈ T, t = t) ∧
  (∀ t ∈ T, ∀ s ∈ F, (∀ a ∈ s, a ∈ t) → s ∈ T) ∧ (∀ t ∈ T, ∃ v ∈ T, ZFSet.pair t v ∈ R) ∧
    ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∀ t ∈ T, (∀ i ∈ k, ZFSet.pair i t ∈ Λ) →
      SplF W A n T t

/-- The formula for big sets of immediate successors expresses splitting. -/
theorem splF_iff (hT : T ⊆ D.full) (ht : t ∈ T) :
    SplF (bigSet D) (famSet D) (zfNat n) T t ↔ Spl D n T t := by
  have htF := hT ht
  have hts := full_sub htF
  constructor
  · rintro ⟨B, -, h, hB⟩
    obtain ⟨n', -, z, -, he, t', -, B', -, hz, O, -, h1, h2, -⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hz)
    rw [dom_eq hts] at h1
    exact ⟨nums O, fun d hd ↦ mem_nums_lab.mpr (hB _ (h2 _ hd)), ((D.mem_β _ _ _).mp h1).2⟩
  · rintro ⟨O', hO', hb⟩
    let O : ZFSet.{u} := ZFSet.sep (fun d ↦ ∃ i ∈ O', d = zfNat i) (zfNat (D.N (lh t)))
    have hO : nums O = O' := Set.ext fun d ↦ by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, i, hi, he⟩ ↦ zfNat_injective he ▸ hi, fun hd ↦
        ⟨zfNat_mem_iff.mpr (lt_of_lab hT ht (hO' hd)), d, hd, rfl⟩⟩
    have h : ZFSet.pair (dom t) (ZFSet.pair (zfNat n) O) ∈ D.β := by
      rw [dom_eq hts]
      exact (D.mem_β _ _ _).mpr ⟨ZFSet.sep_subset, by rw [hO]; exact hb⟩
    have hOm : O ∈ M := oca_snd_mem_of_pair_mem (oca_snd_mem_of_pair_mem (trans D.β_mem h))
    have hOi {d : ZFSet.{u}} (hd : d ∈ O) : snoc t d ∈ T := by
      obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hd
      exact mem_nums_lab.mp (hO' hi)
    have htM := trans D.full_mem htF
    let B := ZFSet.sep (fun v ↦ ∃ d ∈ O, v = snoc t d) D.full
    have hB : B ∈ M := sep_mem_of_definable (by zfdef [definable_snoc]) D.full_mem
    have hBF : B ∈ famSet D := (mem_powersetIn D.full_mem).mpr ⟨hB, ZFSet.sep_subset⟩
    refine ⟨B, hBF, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
      ZFSet.pair_mem_prod.mpr ⟨htF, hBF⟩, rfl, t, htF, B, hBF, rfl, O, hOm, h, fun d hd ↦
        ZFSet.mem_sep.mpr ⟨hT (hOi hd), d, hd, rfl⟩, fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩,
      fun v hv ↦ ?_⟩
    obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hv
    exact hOi hd

/-- The formula for lengths. -/
theorem forall_len (ht : t ∈ D.full) :
    (∀ i ∈ zfNat.{u} m, ZFSet.pair i t ∈ lenSet D) ↔ m ≤ lh t := by
  constructor
  · intro h
    by_contra hc
    exact lt_irrefl _ ((mem_lenSet ht).mp (h _ (zfNat_mem_iff.mpr (not_le.mp hc))))
  · intro h i hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hi)
    exact (mem_lenSet ht).mpr ((zfNat_mem_iff.mp hi).trans_le h)

omit [TransitiveModel V] in
/-- The formula describes the fat trees. -/
theorem fatF_iff (hT : T ∈ V) :
    FatF D.full (lenSet D) (sucSet D) (famSet D) (bigSet D) T ↔ IsFat D V T := by
  constructor
  · rintro ⟨h1, ⟨t₀, ht₀, -⟩, h3, h4, h5⟩
    have h3' : ∀ t ∈ T, ∀ s ∈ natSeqs.{u}, s ⊆ t → s ∈ T := fun t ht s hs hst ↦
      h3 t ht s (full_down (h1 t ht) hs hst) fun _ h ↦ hst h
    refine ⟨hT, ⟨fun t ht ↦ h1 t ht, h3 t₀ ht₀ ∅ empty_mem_full fun _ h ↦
      absurd h (ZFSet.notMem_empty _), h3', fun t ht ↦ ?_⟩, fun n ↦ ?_⟩
    · obtain ⟨v, hv, h⟩ := h4 t ht
      obtain ⟨d, rfl⟩ := (mem_sucSet (h1 t ht) (h1 v hv)).mp h
      exact ⟨d, hv⟩
    · obtain ⟨k, hk, h⟩ := h5 _ (zfNat_mem_omega n)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, fun t ht hl ↦ (splF_iff (fun _ h ↦ h1 _ h) ht).mp
        (h t ht ((forall_len (h1 t ht)).mpr hl))⟩
  · intro h
    refine ⟨fun t ht ↦ h.tree.sub ht, ⟨∅, h.tree.ne, rfl⟩, fun t ht s hs hst ↦
      h.tree.down t ht s (full_sub hs) hst, fun t ht ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨d, hd⟩ := h.tree.next t ht
      exact ⟨_, hd, (mem_sucSet (h.tree.sub ht) (h.tree.sub hd)).mpr ⟨d, rfl⟩⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hk⟩ := h.big n
      exact ⟨_, zfNat_mem_omega k, fun t ht hl ↦ (splF_iff h.tree.sub ht).mpr
        (hk t ht ((forall_len (h.tree.sub ht)).mp hl))⟩

/-! ### The poset -/

variable (D) in
/-- The set of all fat trees in the model. -/
def fats (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (IsFat D V) (powersetIn V D.full)

omit [TransitiveModel V] in
/-- The members of the set of fat trees. -/
theorem mem_fats [TransitiveModel V] (hMV : M ⊆ V) : p ∈ fats D V ↔ IsFat D V p := by
  rw [fats, ZFSet.mem_sep, mem_powersetIn (hMV D.full_mem)]
  exact ⟨And.right, fun h ↦ ⟨⟨h.mem, h.tree.sub⟩, h⟩⟩

/-- The set of fat trees belongs to the model. -/
theorem fats_mem (hMV : M ⊆ V) : fats D V ∈ V :=
  sep_mem_of_definable (definable_isFat hMV) (powersetIn_mem (hMV D.full_mem))

variable (D) in
/-- The poset of fat trees. -/
def fatPoset (hMV : M ⊆ V) : ForcingPoset V where
  P := fats D V
  le := ZFSet.pairSep (fun p q ↦ p ⊆ q) (fats D V) (fats D V)
  one := D.full
  P_mem := fats_mem hMV
  le_mem := pairSep_mem (by zfdef) (fats_mem hMV) (fats_mem hMV)
  one_mem := hMV D.full_mem
  one_mem_P := (mem_fats hMV).mpr (isFat_full hMV)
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
    (mem_fats hMV).mpr (isFat_full hMV), rfl, ((mem_fats hMV).mp h).tree.sub⟩

/-- The order of the poset is inclusion. -/
theorem fatPoset_le (hMV : M ⊆ V) :
    (fatPoset D hMV).Le p q ↔ IsFat D V p ∧ IsFat D V q ∧ p ⊆ q := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hp, hq, h⟩ ↦
    ⟨p, (mem_fats hMV).mpr hp, q, (mem_fats hMV).mpr hq, rfl, h⟩⟩
  rintro ⟨_, hp, _, hq, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨(mem_fats hMV).mp hp, (mem_fats hMV).mp hq, h⟩

/-- The conditions of the poset are the fat trees. -/
theorem mem_fatPoset (hMV : M ⊆ V) : p ∈ (fatPoset D hMV).P ↔ IsFat D V p := mem_fats hMV

/-! ### Formulas for the orders -/

/-- The formula for bounds. -/
def BoundF (Λ A W T n m : ZFSet.{u}) : Prop := (n ∈ m ∨ n = m) ∧
  ∀ t ∈ T, (∀ i ∈ m, ZFSet.pair i t ∈ Λ) →
    ∃ k ∈ ZFSet.omega.{u}, n ∈ k ∧ (∀ j ∈ k, j ∈ n ∨ j = n) ∧ SplF W A k T t

/-- The formula for the orders. -/
def OrderF (Λ A W n y x : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, BoundF Λ A W x n m ∧
  (∀ j ∈ m, ¬ BoundF Λ A W x n j) ∧ (∀ t ∈ x, ¬ ZFSet.pair m t ∈ Λ → t ∈ y) ∧
    ∀ t ∈ y, (∀ i ∈ m, ZFSet.pair i t ∈ Λ) → SplF W A n y t

/-- The formula for cones. -/
def ConeF (F t d q : ZFSet.{u}) : Prop :=
  ∀ s ∈ F, (s ∈ d → s ∈ q ∧ ((∀ a ∈ s, a ∈ t) ∨ ∀ a ∈ t, a ∈ s)) ∧
    (s ∈ q ∧ ((∀ a ∈ s, a ∈ t) ∨ ∀ a ∈ t, a ∈ s) → s ∈ d)

/-- The orders as a set of triples. -/
def orderSet (P le Λ A W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ e ∈ le, ∃ y ∈ P, ∃ x ∈ P, z = ZFSet.pair n e ∧
    e = ZFSet.pair y x ∧ OrderF Λ A W n y x) (ZFSet.prod ZFSet.omega le)

/-- The cones as a set of triples. -/
def coneSet (P le F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ F, ∃ e ∈ le, ∃ d ∈ P, ∃ q ∈ P, z = ZFSet.pair t e ∧
    e = ZFSet.pair d q ∧ ConeF F t d q) (ZFSet.prod F le)

omit [TransitiveModel V] in
private theorem boundF_iff (hx : IsFat D V x) :
    BoundF (lenSet D) (famSet D) (bigSet D) x (zfNat n) (zfNat m) ↔ IsBound D n x m := by
  refine and_congr ?_ (forall₂_congr fun t ht ↦ ?_)
  · rw [zfNat_mem_iff, zfNat_injective.eq_iff]; omega
  rw [forall_len (hx.tree.sub ht)]
  refine imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨k, hk, h1, h2, h3⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have h4 : k = n + 1 := by
      have h1 := zfNat_mem_iff.mp h1
      by_contra hc
      rcases h2 _ (zfNat_mem_iff.mpr (show n + 1 < k by omega)) with h | h
      · exact absurd (zfNat_mem_iff.mp h) (by omega)
      · exact absurd (zfNat_injective h) (by omega)
    exact (splF_iff hx.tree.sub ht).mp (h4 ▸ h3)
  · intro h
    refine ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (by omega), fun j hj ↦ ?_,
      (splF_iff hx.tree.sub ht).mpr h⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hj)
    rw [zfNat_mem_iff, zfNat_injective.eq_iff]
    have := zfNat_mem_iff.mp hj
    omega

omit [TransitiveModel V] in
private theorem orderF_iff (hy : IsFat D V y) (hx : IsFat D V x) (hyx : y ⊆ x) :
    OrderF (lenSet D) (famSet D) (bigSet D) (zfNat n) y x ↔ Fuses D n y x := by
  constructor
  · rintro ⟨m, hm, h3, h4, h5, h6⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have he : level D n x = m := level_eq ((boundF_iff hx).mp h3) fun j hj hb ↦
      h4 _ (zfNat_mem_iff.mpr hj) ((boundF_iff hx).mpr hb)
    refine ⟨hyx, fun t ht hl ↦ h5 t ht ?_, fun t ht hl ↦ (splF_iff hy.tree.sub ht).mp
      (h6 t ht ((forall_len (hy.tree.sub ht)).mpr (he ▸ hl)))⟩
    rw [mem_lenSet (hx.tree.sub ht)]; omega
  · intro hF
    refine ⟨_, zfNat_mem_omega (level D n x), (boundF_iff hx).mpr (isBound_level hx n),
      fun j hj hb ↦ ?_, fun t ht hl ↦ ?_, fun t ht hl ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp (mem_omega_of_mem_zfNat hj)
      exact (zfNat_mem_iff.mp hj).not_ge (level_le ((boundF_iff hx).mp hb))
    · rw [mem_lenSet (hx.tree.sub ht)] at hl
      exact hF.low t ht (not_lt.mp hl)
    · exact (splF_iff hy.tree.sub ht).mpr
        (hF.thick t ht ((forall_len (hy.tree.sub ht)).mp hl))

variable (D) in
/-- The set of orders of the poset of fat trees. -/
abbrev orders (hMV : M ⊆ V) : ZFSet.{u} :=
  orderSet (fatPoset D hMV).P (fatPoset D hMV).le (lenSet D) (famSet D) (bigSet D)

variable (D) in
/-- The set of cones of the poset of fat trees. -/
abbrev cones (hMV : M ⊆ V) : ZFSet.{u} :=
  coneSet (fatPoset D hMV).P (fatPoset D hMV).le D.full

/-- The triples in the set of orders. -/
theorem mem_orders (hMV : M ⊆ V) : ZFSet.pair (zfNat n) (ZFSet.pair y x) ∈ orders D hMV ↔
    IsFat D V y ∧ IsFat D V x ∧ Fuses D n y x := by
  rw [orders, orderSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n', -, e, he, y', hy, x', hx, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    have h4 := (fatPoset_le hMV).mp he
    exact ⟨h4.1, h4.2.1, (orderF_iff h4.1 h4.2.1 h4.2.2).mp h3⟩
  · rintro ⟨hy, hx, h3⟩
    have he : (fatPoset D hMV).Le y x := (fatPoset_le hMV).mpr ⟨hy, hx, h3.sub⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, he⟩, _, zfNat_mem_omega n, _, he, y,
      (mem_fats hMV).mpr hy, x, (mem_fats hMV).mpr hx, rfl, rfl, (orderF_iff hy hx h3.sub).mpr h3⟩

/-- The triples in the set of cones. -/
theorem mem_cones (hMV : M ⊆ V) : ZFSet.pair t (ZFSet.pair x q) ∈ cones D hMV ↔
    t ∈ D.full ∧ IsFat D V x ∧ IsFat D V q ∧ x = subtreeAt q t := by
  have key (hx : IsFat D V x) (hq : IsFat D V q) : ConeF D.full t x q ↔ x = subtreeAt q t := by
    rw [ZFSet.ext_iff]
    simp only [mem_subtreeAt]
    constructor
    · exact fun h s ↦ ⟨fun hs ↦ (h s (hx.tree.sub hs)).1 hs, fun hs ↦
        (h s (hq.tree.sub hs.1)).2 hs⟩
    · exact fun h s _ ↦ ⟨(h s).mp, (h s).mpr⟩
  rw [cones, coneSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', ht, e, he, d', hd, q', hq, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    have h4 := (fatPoset_le hMV).mp he
    exact ⟨ht, h4.1, h4.2.1, (key h4.1 h4.2.1).mp h3⟩
  · rintro ⟨ht, hd, hq, h3⟩
    have he : (fatPoset D hMV).Le x q :=
      (fatPoset_le hMV).mpr ⟨hd, hq, h3 ▸ fun _ h ↦ subtreeAt_subset h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, he⟩, t, ht, _, he, x, (mem_fats hMV).mpr hd, q,
      (mem_fats hMV).mpr hq, rfl, rfl, (key hd hq).mpr h3⟩

/-- The set of orders belongs to the model. -/
theorem orders_mem (hMV : M ⊆ V) : orders D hMV ∈ V := by
  have hP := (fatPoset D hMV).P_mem
  have hl := (fatPoset D hMV).le_mem
  have h1 := hMV (lenSet_mem D)
  have h2 := hMV (famSet_mem D)
  have h3 := hMV (bigSet_mem D)
  have hω := omega_mem (M := V)
  refine sep_mem_of_definable ?_ (prod_mem hω hl)
  unfold OrderF BoundF SplF
  zfdef

/-- The parameters belong to the set `N`. -/
structure HasParams (D : Params M) (N : ZFSet.{u}) : Prop where
  full : D.full ∈ N
  len : lenSet D ∈ N
  fam : famSet D ∈ N
  big : bigSet D ∈ N

/-- The sets of orders, cones and nodes belong to all submodels which contain the parameters. -/
theorem mem_submodel (hMV : M ⊆ V) (A : ArithModel V θ N) (hP : (fatPoset D hMV).P ∈ N)
    (hl : (fatPoset D hMV).le ∈ N) (h : HasParams D N) :
    orders D hMV ∈ N ∧ cones D hMV ∈ N ∧ D.full ∈ N ∧ ∀ t ∈ D.full, t ∈ N := by
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨sep_mem_model hm (Model.prod_mem hm hω hl) ?_,
    sep_mem_model hm (Model.prod_mem hm h1 hl) ?_, h1, fun t ht ↦
      elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 h1
        (isCountableIn_of_subset (hMV D.full_mem) (finSeqs_mem_of_mem omega_mem)
          (fun _ h ↦ full_sub h) isCountableIn_finSeqs_omega) ht⟩
  · unfold OrderF BoundF SplF
    bdef hne
  · unfold ConeF
    bdef hne

/-! ### Fusion -/

/-- Fusion of a sequence in the model. -/
theorem exists_fuse_model (hMV : M ⊆ V) (hf : f ∈ V)
    (hfF : ZFSet.IsFunc ZFSet.omega (fatPoset D hMV).P f)
    (hs : ∀ n : ℕ, Fuses D n (apply f (zfNat (n + 1))) (apply f (zfNat n))) :
    ∃ q, IsFat D V q ∧ ∀ n : ℕ, Fuses D n q (apply f (zfNat n)) := by
  have hP := (fatPoset D hMV).P_mem
  have hω := omega_mem (M := V)
  let T := ZFSet.sep (fun t ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ (fatPoset D hMV).P,
    ZFSet.pair i x ∈ f → t ∈ x) D.full
  have hT : T ∈ V := sep_mem_of_definable (by zfdef) (hMV D.full_mem)
  have hfm (i : ℕ) : apply f (zfNat i) ∈ (fatPoset D hMV).P :=
    apply_mem_codomain hfF (zfNat_mem_omega i)
  have hfm' (i : ℕ) : IsFat D V (apply f (zfNat i)) := (mem_fats hMV).mp (hfm i)
  refine ⟨T, exists_fuse hfm' hs hT fun t ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · exact fun ⟨_, h2⟩ i ↦ h2 _ (zfNat_mem_omega i) _ (hfm i)
      (pair_apply_mem (isFunction_of_isFunc hfF)
        ((dom_eq_of_isFunc hfF).symm ▸ zfNat_mem_omega i))
  · refine fun h1 ↦ ⟨(hfm' 0).tree.sub (h1 0), fun i hi x _ hx ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact apply_eq_of_mem (isFunction_of_isFunc hfF) hx ▸ h1 i

/-- **Finitely many cones.** A dense set is met by the cones of a condition below the given one in
the order with number `n`, at all long nodes. -/
theorem exists_cones (hMV : M ⊆ V) (h𝒟 : 𝒟 ∈ V) (hsub : 𝒟 ⊆ (fatPoset D hMV).P)
    (hdown : ∀ d ∈ 𝒟, ∀ r, (fatPoset D hMV).Le r d → r ∈ 𝒟) (hp : IsFat D V p)
    (hdense : ∀ r, (fatPoset D hMV).Le r p → ∃ d ∈ 𝒟, (fatPoset D hMV).Le d r) (n : ℕ) :
    ∃ q, IsFat D V q ∧ Fuses D n q p ∧ ∃ l : ℕ, ∀ t ∈ q, l ≤ lh t → subtreeAt q t ∈ 𝒟 := by
  have hopen : ∀ a ∈ 𝒟, ∀ b, IsFat D V b → b ⊆ a → b ∈ 𝒟 := fun a ha b hb hba ↦
    hdown a ha b ((fatPoset_le hMV).mpr ⟨hb, (mem_fats hMV).mp (hsub ha), hba⟩)
  obtain ⟨U, l, hU⟩ := exists_reduced_of_dense (𝒟 := 𝒟) (k := n) (m := level D n p) hMV h𝒟 hp
    (isBound_level hp n).2 hopen fun S hS hSp ↦ by
      obtain ⟨d, hd, h⟩ := hdense S ((fatPoset_le hMV).mpr ⟨hS, hp, hSp⟩)
      obtain ⟨h1, -, h2⟩ := (fatPoset_le hMV).mp h
      exact ⟨d, hd, h1, h2⟩
  exact ⟨U, hU.fat, ⟨hU.sub, hU.low, hU.thick⟩, l, hU.hit⟩

/-- The cones at the nodes of a level are predense. -/
theorem exists_common (hr : IsFat D V p) (hrq : p ⊆ q) (l : ℕ) :
    ∃ t ∈ q, lh t = l ∧ IsFat D V (subtreeAt p t) ∧ subtreeAt p t ⊆ p ∧ subtreeAt p t ⊆ subtreeAt q
    t := by
  obtain ⟨t, ht, -, hl⟩ := hr.tree.exists_above hr.tree.ne (n := l) (lh_empty ▸ Nat.zero_le _)
  exact ⟨t, hrq ht, hl, hr.cone ht, fun _ h ↦ subtreeAt_subset h, subtreeAt_mono hrq⟩

/-- **The forcing with fat trees allows fusion.** -/
theorem fusing (hMV : M ⊆ V) :
    Fusing V (fatPoset D hMV) (orders D hMV) (cones D hMV) D.full where
  mem := orders_mem hMV
  le n q p h1 := by
    obtain ⟨hq, hp, h1⟩ := (mem_orders hMV).mp h1
    exact (fatPoset_le hMV).mpr ⟨hq, hp, h1.sub⟩
  refl n p hp :=
    have hp := (mem_fats hMV).mp hp
    (mem_orders hMV).mpr ⟨hp, hp, .refl hp n⟩
  trans n r q p h1 h2 := by
    obtain ⟨hr, hq, h1⟩ := (mem_orders hMV).mp h1
    obtain ⟨-, hp, h2⟩ := (mem_orders hMV).mp h2
    exact (mem_orders hMV).mpr ⟨hr, hp, h1.trans h2 hq hp⟩
  fuse f hf hfF h1 := by
    obtain ⟨q, hq, h2⟩ := exists_fuse_model hMV hf hfF fun n ↦ ((mem_orders hMV).mp (h1 n)).2.2
    exact ⟨q, (mem_fats hMV).mpr hq, fun n ↦ (mem_orders hMV).mpr
      ⟨hq, ((mem_orders hMV).mp (h1 n)).2.1, h2 n⟩⟩
  fin E hE hEP hdown p hp hdense n := by
    have hp := (mem_fats hMV).mp hp
    obtain ⟨q, hq, h1, l, hl⟩ := exists_cones hMV hE hEP hdown hp hdense n
    refine ⟨q, (mem_orders hMV).mpr ⟨hq, hp, h1⟩, subtreeAt q '' {t | t ∈ q ∧ lh t = l},
      Set.Finite.image _ ((D.finite_level l).subset fun t ht ↦ ⟨hq.tree.sub ht.1, ht.2⟩), ?_,
      fun r hr ↦ ?_⟩
    · rintro _ ⟨t, ⟨ht, htl⟩, rfl⟩
      exact ⟨hl t ht htl.ge, t, hq.tree.sub ht, (mem_cones hMV).mpr
        ⟨hq.tree.sub ht, hq.cone ht, hq, rfl⟩⟩
    · obtain ⟨hr, -, hrq⟩ := (fatPoset_le hMV).mp hr
      obtain ⟨t, ht, htl, h2, h3, h4⟩ := exists_common hr hrq l
      exact ⟨_, ⟨t, ⟨ht, htl⟩, rfl⟩, _, (fatPoset_le hMV).mpr ⟨h2, hr, h3⟩,
        (fatPoset_le hMV).mpr ⟨h2, hq.cone ht, h4⟩⟩
  func t d d' q h1 h2 :=
    ((mem_cones hMV).mp h1).2.2.2.trans ((mem_cones hMV).mp h2).2.2.2.symm

/-- **Fat trees preserve lines** if the submodels with the parameter `X` contain the parameters of
the poset. -/
theorem preservesLines {M N : CTM.{u}} {D : Params M.carrier} (hMN : M.carrier ⊆ N.carrier)
    {C Ω B X : ZFSet.{u}} (hX : ∀ θ N', ArithModel N.carrier θ N' → X ∈ N' → HasParams D N') :
    PreservesLines N.carrier (fatPoset D hMN) C Ω B X :=
  preservesLines_of_fusing (fusing hMN) fun θ N' A hP hl hXN ↦
    mem_submodel hMN A hP hl (hX θ N' A hXN)

end TopologyByExample.Forcing.PartitionLocalization
