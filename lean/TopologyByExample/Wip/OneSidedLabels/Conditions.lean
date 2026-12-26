/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Trees
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.FilterMiller.Coding

/-!
# Trees of labels which code a set on one side

The conditions are trees of finite sequences of labels with big sets of labels at the levels in a
set `T`, as in `CreatureQSet`. The requirements on the functions of the family are not symmetric.
For an index `l` in `Y`, at all late nodes some label is right for `l`, which means that its set
contains the value of the function. For an index `l` outside `Y`, there is only a right label at
infinitely many nodes of each branch: for every `k` there is `k'` such that each node of length `k'`
has an initial segment of length at least `k` with a right label.

Hence the generic sets contain almost all values of the functions with index in `Y`, and omit
infinitely many values of the others. As only the first kind of requirement has to be met at almost
all nodes, finitely many such requirements never contradict each other.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set contains arbitrarily large natural numbers. -/
def Unbounded (T : ZFSet.{u}) : Prop := ∀ k : ℕ, ∃ j ≥ k, zfNat j ∈ T

namespace Params

/-- Each node of length `k'` has an initial segment of length at least `k`, at a level in `T`, at
which some label is right for the index `l`. -/
def Meets (D : Params M) (T Y p l : ZFSet.{u}) (k k' : ℕ) : Prop :=
  ∀ t ∈ p, lh t = k' → ∃ s ∈ p, s ⊆ t ∧ k ≤ lh s ∧ lh s < k' ∧ zfNat (lh s) ∈ T ∧
    ∃ d : ℕ, snoc s (zfNat d) ∈ p ∧ D.Right Y l (lh s) d

/-- The trees used as conditions. -/
structure OneSided (D : Params M) (T Y p : ZFSet.{u}) : Prop where
  sub : p ⊆ D.full
  ne : ∅ ∈ p
  down : ∀ t ∈ p, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ p
  next : ∀ t ∈ p, ∃ d : ℕ, snoc t (zfNat d) ∈ p
  big : ∀ n : ℕ, ∃ k : ℕ, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n (nums (lab p t))
  inside : ∀ l ∈ aleph1In M, l ∈ Y → ∃ k : ℕ, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
    ∃ d : ℕ, snoc t (zfNat d) ∈ p ∧ D.Right Y l (lh t) d
  outside : Unbounded T → ∀ l ∈ aleph1In M, l ∉ Y → ∀ k : ℕ, ∃ k' : ℕ, D.Meets T Y p l k k'

/-- The family of functions avoids slaloms of the width `κ` in the model `V`, which has the same
first uncountable ordinal. Here `κ` exceeds the numbers of nodes. -/
structure OneValid (D : Params M) (κ : ℕ → ℕ) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  aleph1 : aleph1In V = aleph1In M
  le : ∀ j, (j + 1) * D.W j ≤ κ j
  avoiding : Avoiding V κ D.x

/-- Validity for the width in the library. -/
theorem Valid.oneValid {D : Params M} {V : Set ZFSet.{u}} [TransitiveModel V] (h : D.Valid V) :
    D.OneValid Num.s' V := ⟨h.aleph1, D.mul_W_le, h.avoiding⟩

/-! ### The formula -/

/-- The definition of conditions in the language of set theory. -/
def OneSidedOn (V : Set ZFSet.{u}) (F z E I w β T : ZFSet.{u}) (y : ZFSet.{u} → Prop)
    (p : ZFSet.{u}) : Prop :=
  p ⊆ F ∧ z ∈ p ∧ (∀ t ∈ p, ∀ s ∈ F, s ⊆ t → s ∈ p) ∧ (∀ t ∈ p, ∃ d ∈ w, snoc t d ∈ p) ∧
  (∀ n ∈ w, ∃ k ∈ w, ∀ t ∈ p, ∀ j ∈ w, k ⊆ j → DomOn w t j → j ∈ T → ∃ O ∈ V, ∃ q ∈ V,
    q = ZFSet.pair n O ∧ ZFSet.pair j q ∈ β ∧ O ⊆ w ∧ ∀ d ∈ w, d ∈ O ↔ snoc t d ∈ p) ∧
  (∀ l ∈ I, y l → ∃ k ∈ w, ∀ t ∈ p, ∀ j ∈ w, k ⊆ j → DomOn w t j → j ∈ T → ∃ d ∈ w, snoc t d ∈ p ∧
    ∃ q ∈ V, q = ZFSet.pair l j ∧ (ZFSet.pair q d ∈ E ↔ y l)) ∧
  ((∀ k ∈ w, ∃ j ∈ T, j ∈ w ∧ k ⊆ j) → ∀ l ∈ I, ¬y l → ∀ k ∈ w, ∃ k' ∈ w, ∀ t ∈ p, DomOn w t k' →
    ∃ s ∈ p, s ⊆ t ∧ ∃ j ∈ w, k ⊆ j ∧ DomOn w s j ∧ j ∈ k' ∧ j ∈ T ∧ ∃ d ∈ w, snoc s d ∈ p ∧
      ∃ q ∈ V, q = ZFSet.pair l j ∧ (ZFSet.pair q d ∈ E ↔ y l))

/-- Unboundedness in terms of the elements of `ω`. -/
theorem unbounded_iff {T : ZFSet.{u}} :
    (∀ k ∈ ZFSet.omega.{u}, ∃ j ∈ T, j ∈ ZFSet.omega ∧ k ⊆ j) ↔ Unbounded T := by
  constructor
  · intro h k
    obtain ⟨j, hj, hjω, hkj⟩ := h _ (zfNat_mem_omega k)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hjω
    exact ⟨j, zfNat_subset_iff.mp hkj, hj⟩
  · intro h k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, hkj, hj⟩ := h k
    exact ⟨_, hj, zfNat_mem_omega j, zfNat_subset_iff.mpr hkj⟩

section Basic

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y p t : ZFSet.{u}}
  {κ : ℕ → ℕ}

/-- Conditions are trees. -/
theorem OneSided.tree (h : D.OneSided T Y p) : D.IsTree p := ⟨h.sub, h.ne, h.down, h.next⟩

/-- The set of all nodes is a condition. -/
theorem oneSided_full : D.OneSided T Y D.full := by
  have hr {l t : ZFSet.{u}} (hl : l ∈ aleph1In M) (ht : t ∈ D.full) :
      ∃ d : ℕ, snoc t (zfNat d) ∈ D.full ∧ D.Right Y l (lh t) d := by
    obtain ⟨d, hd, h⟩ := exists_right (Y := Y) (O := nums (lab D.full t)) (j := lh t)
      (fun d hd ↦ lt_of_lab (fun _ h ↦ h) ht hd) hl (fun hf ↦ by
        rw [nums_lab_full ht, D.fixed_all] at hf
        exact Finset.notMem_empty _ hf)
    exact ⟨d, mem_nums_lab.mp hd, h⟩
  refine ⟨fun _ h ↦ h, empty_mem_full, fun _ ht _ ↦ full_down ht,
    fun t ht ↦ ⟨0, (snoc_mem_full ht).mpr (D.N_pos _)⟩,
    fun n ↦ ⟨n, fun t ht hn _ ↦ nums_lab_full ht ▸ bigAt_all hn⟩,
    fun l hl _ ↦ ⟨0, fun t ht _ _ ↦ hr hl ht⟩, fun hT l hl _ k ↦ ?_⟩
  obtain ⟨j, hj, hjT⟩ := hT k
  refine ⟨j + 1, fun t ht htl ↦ ?_⟩
  obtain ⟨s, hs, hst, hsl⟩ := exists_cut (n := j) (full_sub ht) (by omega)
  have hsp := full_down ht hs hst
  exact ⟨s, hsp, hst, by omega, by omega, hsl ▸ hjT, hr hl hsp⟩

/-- Longer nodes also have initial segments with right labels. -/
theorem Meets.mono {l : ZFSet.{u}} {k k' m : ℕ} (hp : D.IsTree p) (h : D.Meets T Y p l k k')
    (hm : k' ≤ m) : D.Meets T Y p l k m := by
  intro t ht htl
  obtain ⟨v, hv, hvt, hvl⟩ := exists_cut (n := k') (hp.seq ht) (by omega)
  obtain ⟨s, hs, hsv, h1, h2, h3⟩ := h v (hp.down t ht v hv hvt) hvl
  exact ⟨s, hs, fun _ hx ↦ hvt (hsv hx), h1, by omega, h3⟩

/-- The formula describes the conditions. -/
theorem oneSidedOn_iff (hMV : M ⊆ V) (hp : p ∈ V) {y : ZFSet.{u} → Prop}
    (hy : ∀ l ∈ aleph1In M, y l ↔ l ∈ Y) :
    OneSidedOn V D.full ∅ D.E (aleph1In M) ZFSet.omega D.β T y p ↔ D.OneSided T Y p := by
  have hsub {k t : ZFSet.{u}} {Q : ZFSet.{u} → Prop} (ht : t ∈ Seqs.{u}) :
      (∀ j ∈ ZFSet.omega.{u}, k ⊆ j → DomOn ZFSet.omega t j → j ∈ T → Q j) ↔
        (k ⊆ zfNat (lh t) → zfNat (lh t) ∈ T → Q (zfNat (lh t))) := by
    constructor
    · exact fun h hk ↦ h _ (zfNat_mem_omega _) hk ((domOn_iff ht).mpr rfl)
    · intro h j hj hkj hd
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (domOn_iff ht).mp hd
      exact h hkj
  have hrt {l s : ZFSet.{u}} {j : ℕ} (hl : l ∈ aleph1In M) :
      (∃ d ∈ ZFSet.omega.{u}, snoc s d ∈ p ∧ ∃ q ∈ V, q = ZFSet.pair l (zfNat j) ∧
        (ZFSet.pair q d ∈ D.E ↔ y l)) ↔ ∃ d : ℕ, snoc s (zfNat d) ∈ p ∧ D.Right Y l j d := by
    rw [exists_nat]
    refine exists_congr fun d ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, pair_mem
      (hMV (trans aleph1In_mem hl)) (nat_mem _), rfl, h.trans (hy l hl).symm⟩⟩
    rintro ⟨_, -, rfl, h⟩
    exact h.trans (hy l hl)
  have hout {l : ZFSet.{u}} {k k' : ℕ} (hl : l ∈ aleph1In M) (hs : ∀ t ∈ p, t ∈ Seqs.{u}) :
      (∀ t ∈ p, DomOn ZFSet.omega t (zfNat k') → ∃ s ∈ p, s ⊆ t ∧ ∃ j ∈ ZFSet.omega.{u},
        zfNat k ⊆ j ∧ DomOn ZFSet.omega s j ∧ j ∈ zfNat k' ∧ j ∈ T ∧ ∃ d ∈ ZFSet.omega.{u},
          snoc s d ∈ p ∧ ∃ q ∈ V, q = ZFSet.pair l j ∧ (ZFSet.pair q d ∈ D.E ↔ y l)) ↔
        D.Meets T Y p l k k' := by
    refine forall₂_congr fun t ht ↦ ?_
    rw [domOn_iff (hs t ht), eq_comm]
    refine imp_congr_right fun _ ↦ exists_congr fun s ↦ and_congr_right fun hsp ↦
      and_congr_right fun _ ↦ ?_
    rw [exists_nat]
    constructor
    · rintro ⟨j, h1, h2, h3, h4, h5⟩
      obtain rfl := (domOn_iff (hs s hsp)).mp h2
      exact ⟨zfNat_subset_iff.mp h1, zfNat_mem_iff.mp h3, h4, (hrt hl).mp h5⟩
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨_, zfNat_subset_iff.mpr h1, (domOn_iff (hs s hsp)).mpr rfl, zfNat_mem_iff.mpr h2, h3,
        (hrt hl).mpr h4⟩
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    have hs {t} (ht : t ∈ p) := full_sub (h1 ht)
    refine ⟨h1, h2, fun t ht s hs' hst ↦ h3 t ht s (full_down (h1 ht) hs' hst) hst,
      fun t ht ↦ exists_nat.mp (h4 t ht), fun n ↦ ?_, fun l hl hlY ↦ ?_, fun hT l hl hlY k ↦ ?_⟩
    · obtain ⟨k, h⟩ := exists_nat.mp (h5 _ (zfNat_mem_omega n))
      refine ⟨k, fun t ht hkt hT ↦ ?_⟩
      obtain ⟨O, -, _, -, rfl, hO, hOω, hOi⟩ := (hsub (hs ht)).mp (h t ht)
        (zfNat_subset_iff.mpr hkt) hT
      have he : nums (lab p t) = nums O :=
        Set.ext fun d ↦ mem_nums_lab.trans (hOi _ (zfNat_mem_omega d)).symm
      exact he ▸ ((D.mem_β _ _ _).mp hO).2
    · obtain ⟨k, h⟩ := exists_nat.mp (h6 l hl ((hy l hl).mpr hlY))
      exact ⟨k, fun t ht hkt hT ↦
        (hrt hl).mp ((hsub (hs ht)).mp (h t ht) (zfNat_subset_iff.mpr hkt) hT)⟩
    · obtain ⟨k', h⟩ := exists_nat.mp (h7 (unbounded_iff.mpr hT) l hl
        (fun h ↦ hlY ((hy l hl).mp h)) _ (zfNat_mem_omega k))
      exact ⟨k', (hout hl fun _ ↦ hs).mp h⟩
  · intro h
    have hs {t} (ht : t ∈ p) := full_sub (h.sub ht)
    refine ⟨h.sub, h.ne, fun t ht s hs hst ↦ h.down t ht s (full_sub hs) hst,
      fun t ht ↦ exists_nat.mpr (h.next t ht), fun n hn ↦ ?_, fun l hl hyl ↦ ?_,
      fun hT l hl hyl k hk ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hk⟩ := h.big n
      refine ⟨_, zfNat_mem_omega k, fun t ht ↦ (hsub (hs ht)).mpr fun hkt hT ↦ ?_⟩
      have hO : lab p t ∈ V := lab_mem hp (trans hp ht)
      refine ⟨lab p t, hO, _, pair_mem (nat_mem n) hO, rfl, (D.mem_β _ _ _).mpr ⟨fun z hz ↦ ?_,
        hk t ht (zfNat_subset_iff.mp hkt) hT⟩, ZFSet.sep_subset,
        fun d hd ↦ ZFSet.mem_sep.trans (and_iff_right hd)⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hz).1
      exact zfNat_mem_iff.mpr (lt_of_lab h.sub ht hz)
    · obtain ⟨k, hk⟩ := h.inside l hl ((hy l hl).mp hyl)
      exact ⟨_, zfNat_mem_omega k, fun t ht ↦ (hsub (hs ht)).mpr fun hkt hT ↦
        (hrt hl).mpr (hk t ht (zfNat_subset_iff.mp hkt) hT)⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨k', hk'⟩ := h.outside (unbounded_iff.mp hT) l hl (fun h ↦ hyl ((hy l hl).mpr h)) k
      exact ⟨_, zfNat_mem_omega k', (hout hl fun _ ↦ hs).mpr hk'⟩

/-! ### The poset -/

variable (D) in
/-- The conditions of the poset. -/
def oneConds (κ : ℕ → ℕ) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ p = D.full ∨ D.OneValid κ V ∧ D.OneSided T Y p) (powersetIn V D.full)

/-- The members of the set of conditions. -/
theorem mem_oneConds (hMV : M ⊆ V) :
    p ∈ D.oneConds κ V T Y ↔ p ∈ V ∧ (p = D.full ∨ D.OneValid κ V ∧ D.OneSided T Y p) := by
  rw [oneConds, ZFSet.mem_sep, mem_powersetIn (hMV full_mem), and_assoc]
  refine and_congr_right fun _ ↦ and_iff_right_of_imp ?_
  rintro (rfl | h)
  exacts [fun _ h ↦ h, h.2.sub]

/-- The set of conditions belongs to the model. -/
theorem oneConds_mem (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) : D.oneConds κ V T Y ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := hMV D.full_mem
  have hβ := hMV D.β_mem
  have hE := hMV D.E_mem
  have h1 := hMV (aleph1In_mem (M := M))
  have h : Definable1 V fun p ↦ p = D.full ∨ D.OneValid κ V ∧
      OneSidedOn V D.full ∅ D.E (aleph1In M) ZFSet.omega D.β T (· ∈ Y) p := by
    unfold OneSidedOn DomOn
    zfdef [definable_snoc]
    all_goals exact snoc_mem_model
  refine sep_mem_of_definable (h.of_iff fun ρ hρ ↦ ?_) (powersetIn_mem hF)
  exact or_congr_right (and_congr_right fun _ ↦ oneSidedOn_iff hMV (hρ 0) fun _ _ ↦ Iff.rfl)

variable (D κ) in
/-- The poset of trees with big sets of labels at the levels in `T`, which codes the set `Y` on one
side. -/
def onePoset (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) : ForcingPoset V where
  P := D.oneConds κ V T Y
  le := ZFSet.pairSep (fun p q ↦ p ⊆ q) (D.oneConds κ V T Y) (D.oneConds κ V T Y)
  one := D.full
  P_mem := oneConds_mem hMV hT hY
  le_mem := pairSep_mem (by zfdef) (oneConds_mem hMV hT hY) (oneConds_mem hMV hT hY)
  one_mem := hMV D.full_mem
  one_mem_P := (mem_oneConds hMV).mpr ⟨hMV D.full_mem, .inl rfl⟩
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
    (mem_oneConds hMV).mpr ⟨hMV D.full_mem, .inl rfl⟩, rfl,
    (mem_powersetIn (hMV full_mem)).mp (ZFSet.mem_sep.mp h).1 |>.2⟩

/-- The order of the poset is inclusion. -/
theorem onePoset_le (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) {q : ZFSet.{u}} :
    (D.onePoset κ hMV hT hY).Le p q ↔ p ∈ D.oneConds κ V T Y ∧ q ∈ D.oneConds κ V T Y ∧ p ⊆ q := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hp, hq, h⟩ ↦ ⟨p, hp, q, hq, rfl, h⟩⟩
  rintro ⟨_, hp, _, hq, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, hq, h⟩

/-- If the parameters are valid, then the conditions are the trees. -/
theorem mem_oneConds_of_valid (hMV : M ⊆ V) (hv : D.OneValid κ V) :
    p ∈ D.oneConds κ V T Y ↔ p ∈ V ∧ D.OneSided T Y p := by
  rw [mem_oneConds hMV]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ .inr ⟨hv, h⟩⟩
  rintro (rfl | h)
  exacts [oneSided_full, h.2]

/-! ### Cones -/

/-- The nodes of a condition comparable with one of its nodes form a condition. -/
theorem OneSided.oneSided_cone {s : ZFSet.{u}} (h : D.OneSided T Y p) (hs : s ∈ p) :
    D.OneSided T Y (cone p s) := by
  have ht := h.tree.isTree_cone hs
  have hsn {t : ZFSet.{u}} {d : ℕ} (hst : s ⊆ t) (hd : snoc t (zfNat d) ∈ p) :
      snoc t (zfNat d) ∈ cone p s := by
    refine mem_nums_lab.mp ?_
    rw [lab_cone hst]
    exact mem_nums_lab.mpr hd
  refine ⟨ht.sub, ht.ne, ht.down, ht.next, fun n ↦ ?_, fun l hl hlY ↦ ?_, fun hT l hl hlY k ↦ ?_⟩
  · obtain ⟨k, hk⟩ := h.big n
    refine ⟨max k (lh s), fun t ht hkt hT ↦ ?_⟩
    rw [lab_cone (h.tree.sub_of_cone hs ht (by omega))]
    exact hk t (cone_sub ht) (by omega) hT
  · obtain ⟨k, hk⟩ := h.inside l hl hlY
    refine ⟨max k (lh s), fun t ht hkt hT ↦ ?_⟩
    obtain ⟨d, hd, hr⟩ := hk t (cone_sub ht) (by omega) hT
    exact ⟨d, hsn (h.tree.sub_of_cone hs ht (by omega)) hd, hr⟩
  · obtain ⟨k', hk'⟩ := h.outside hT l hl hlY (max k (lh s))
    refine ⟨k', fun t htc htl ↦ ?_⟩
    obtain ⟨v, hv, hvt, h1, h2, h3, d, hd, hr⟩ := hk' t (cone_sub htc) htl
    have hvc := ht.down t htc v (h.tree.seq hv) hvt
    exact ⟨v, hvc, hvt, by omega, h2, h3, d,
      hsn (h.tree.sub_of_cone hs hvc (by omega)) hd, hr⟩

end Basic

end Params

end TopologyByExample.Forcing.CreatureQSet
