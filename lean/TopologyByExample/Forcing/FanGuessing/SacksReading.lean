/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.SacksRead
public import TopologyByExample.Forcing.DiamondModels.SacksSwap
public import TopologyByExample.Forcing.FanGuessing.BlockReading
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A function read from a generic filter of perfect trees

A generic filter of perfect trees gives a binary sequence which does not belong to the smaller
model. So it differs from each sequence of the smaller model at infinitely many places, and in
particular it has infinitely many ones. We read a function from it by means of the blocks of
`BlockReading`, and show that this function is read from the filter in the sense of
`DiamondModels.Reads`, also after an exchange of the two bits at some levels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel Runs DiamondModels

/-! ### The relation as a set -/

/-- The set for a bit. -/
@[expose] noncomputable def bitSet (b : Bool) : ZFSet.{u} := if b then zfNat 1 else ∅

/-- The bits of a set of pairs. -/
@[expose] def Bits (t : ZFSet.{u}) (j : ℕ) (b : Bool) : Prop := ZFSet.pair (zfNat j) (bitSet b) ∈ t

theorem bitSet_mem (b : Bool) : bitSet.{u} b ∈ zfNat 2 := by
  cases b
  exacts [empty_mem_zfNat_two, one_mem_zfNat_two]

theorem bitSet_inj {b b' : Bool} : bitSet.{u} b = bitSet b' ↔ b = b' := by
  have h := empty_ne_zfNat_one.{u}
  cases b <;> cases b' <;> simp [bitSet, h, h.symm]

theorem exists_bitSet {b : ZFSet.{u}} (hb : b ∈ zfNat 2) : ∃ c, b = bitSet c := by
  rcases mem_zfNat_two_iff.mp hb with rfl | rfl
  exacts [⟨false, rfl⟩, ⟨true, rfl⟩]

/-- The sets `C`, `E` and `A` are the graphs of the functions which describe the blocks. -/
structure IsBlockTable (V : Set ZFSet.{u}) (C E A : ZFSet.{u}) : Prop where
  /-- The first graph belongs to the model. -/
  cube_mem : C ∈ V
  /-- The second graph belongs to the model. -/
  start_mem : E ∈ V
  /-- The third graph belongs to the model. -/
  add_mem : A ∈ V
  /-- The first function is the cube of the sum. -/
  cube : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ C ↔
    c = (a + b) ^ 3
  /-- The second function gives the beginning of the places for a number. -/
  start : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ E ↔
    c = a ^ 3 + 1 + b * a
  /-- The third function is the sum. -/
  add : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ A ↔ c = a + b

theorem IsBlockTable.mono {V W : Set ZFSet.{u}} {C E A : ZFSet.{u}} (h : IsBlockTable V C E A)
    (hVW : V ⊆ W) : IsBlockTable W C E A :=
  ⟨hVW h.cube_mem, hVW h.start_mem, hVW h.add_mem, h.cube, h.start, h.add⟩

theorem exists_blockTable (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ C E A, IsBlockTable V C E A := by
  have hp : Primrec fun a : ℕ ↦ a ^ 3 :=
    (Primrec.nat_mul.comp (Primrec.nat_mul.comp .id .id) .id).of_eq fun a ↦ by
      simp only [id_eq]
      ring
  obtain ⟨C, hC, h1⟩ := CreatureQSet.exists_graph_of_primrec (V := V)
    (f := fun a b ↦ (a + b) ^ 3) (hp.comp (Primrec.nat_add.comp .fst .snd))
  obtain ⟨E, hE, h2⟩ := CreatureQSet.exists_graph_of_primrec (V := V)
    (f := fun a b ↦ a ^ 3 + 1 + b * a) (Primrec.nat_add.comp (Primrec.succ.comp (hp.comp .fst))
      (Primrec.nat_mul.comp .snd .fst))
  obtain ⟨A, hA, h3⟩ := CreatureQSet.exists_graph_of_primrec (V := V) Primrec.nat_add
  exact ⟨C, E, A, hC, hE, hA, h1, h2, h3⟩

/-- The relation `BlockShows` for sets. The number one is the parameter `o`. -/
@[expose] def ShowsAt (w C E A o t n k : ZFSet.{u}) : Prop :=
  ∃ i ∈ w, n ⊆ i ∧
    (∀ a ∈ w, ZFSet.pair (ZFSet.pair n ∅) a ∈ C → ∀ b ∈ w, ZFSet.pair (ZFSet.pair i ∅) b ∈ C →
      ∀ j ∈ b, a ⊆ j → ZFSet.pair j ∅ ∈ t) ∧
    (∃ a ∈ w, ZFSet.pair (ZFSet.pair i ∅) a ∈ C ∧ ∃ b ∈ w, ZFSet.pair (ZFSet.pair i o) b ∈ C ∧
      ∃ j ∈ b, a ⊆ j ∧ ZFSet.pair j o ∈ t) ∧
    (∀ l ∈ k, ∀ s ∈ w, ZFSet.pair (ZFSet.pair i n) s ∈ E → ∀ q ∈ w,
      ZFSet.pair (ZFSet.pair s l) q ∈ A → ZFSet.pair q ∅ ∈ t) ∧
    (k = i ∨ k ∈ i ∧ ∃ s ∈ w, ZFSet.pair (ZFSet.pair i n) s ∈ E ∧ ∃ q ∈ w,
      ZFSet.pair (ZFSet.pair s k) q ∈ A ∧ ZFSet.pair q o ∈ t)

variable {V : Set ZFSet.{u}} {C E A t T c : ZFSet.{u}}

theorem showsAt_iff (h : IsBlockTable V C E A) (n k : ℕ) :
    ShowsAt ZFSet.omega C E A (zfNat 1) t (zfNat n) (zfNat k) ↔ BlockShows (Bits t) n k := by
  have hC0 (a c : ℕ) : ZFSet.pair (ZFSet.pair (zfNat a) ∅) (zfNat.{u} c) ∈ C ↔ c = a ^ 3 :=
    h.cube a 0 c
  constructor
  · rintro ⟨i, hi, h1, h2, ⟨a, ha, h3, b, hb, h4, j, hj, haj, h5⟩, h6, h7⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨j, hjb, rfl⟩ := mem_zfNat_nat_iff.mp hj
    obtain rfl := (hC0 _ _).mp h3
    obtain rfl := (h.cube _ _ _).mp h4
    refine ⟨i, zfNat_subset_iff.mp h1, fun j hj hj' ↦ h2 _ (zfNat_mem_omega _) ((hC0 _ _).mpr rfl) _
      (zfNat_mem_omega _) ((hC0 _ _).mpr rfl) _ (zfNat_mem_iff.mpr hj') (zfNat_subset_iff.mpr hj),
      ⟨j, zfNat_subset_iff.mp haj, hjb, h5⟩, fun l hl ↦ h6 _ (zfNat_mem_iff.mpr hl) _
        (zfNat_mem_omega _) ((h.start _ _ _).mpr rfl) _ (zfNat_mem_omega _)
          ((h.add _ _ _).mpr rfl), ?_⟩
    refine h7.imp (fun h ↦ zfNat_injective h) ?_
    rintro ⟨hki, s, hs, h8, q, hq, h9, h10⟩
    obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain rfl := (h.start _ _ _).mp h8
    obtain rfl := (h.add _ _ _).mp h9
    exact ⟨zfNat_mem_iff.mp hki, h10⟩
  · rintro ⟨i, h1, h2, ⟨j, h3, h4, h5⟩, h6, h7⟩
    refine ⟨_, zfNat_mem_omega i, zfNat_subset_iff.mpr h1, fun a ha h8 b hb h9 j hj haj ↦ ?_,
      ⟨_, zfNat_mem_omega _, (hC0 _ _).mpr rfl, _, zfNat_mem_omega _, (h.cube _ _ _).mpr rfl, _,
        zfNat_mem_iff.mpr h4, zfNat_subset_iff.mpr h3, h5⟩, fun l hl s hs h8 q hq h9 ↦ ?_,
      h7.imp (congrArg _) fun h' ↦ ⟨zfNat_mem_iff.mpr h'.1, _, zfNat_mem_omega _,
        (h.start _ _ _).mpr rfl, _, zfNat_mem_omega _, (h.add _ _ _).mpr rfl, h'.2⟩⟩
    · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨j, hjb, rfl⟩ := mem_zfNat_nat_iff.mp hj
      obtain rfl := (hC0 _ _).mp h8
      obtain rfl := (hC0 _ _).mp h9
      exact h2 j (zfNat_subset_iff.mp haj) hjb
    · obtain ⟨l, hlk, rfl⟩ := mem_zfNat_nat_iff.mp hl
      obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
      obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
      obtain rfl := (h.start _ _ _).mp h8
      obtain rfl := (h.add _ _ _).mp h9
      exact h6 l hlk

/-- The relation which says that a finite binary sequence shows a number. -/
noncomputable def showsBlocks (C E A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ rndBinSeqs, ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair t (ZFSet.pair n k) ∧ ShowsAt ZFSet.omega C E A (zfNat 1) t n k)
    (ZFSet.prod rndBinSeqs (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem showsBlocks_mem [TransitiveModel V] (h : IsBlockTable V C E A) : showsBlocks C E A ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h2 := h.cube_mem
  have h3 := h.start_mem
  have h4 := h.add_mem
  have h5 := empty_mem V
  unfold showsBlocks ShowsAt
  generalize zfNat.{u} 1 = o at *
  exact sep_mem_of_definable (by zfdef) (prod_mem hB (prod_mem hw hw))

theorem tr_showsBlocks (h : IsBlockTable V C E A) (ht : t ∈ rndBinSeqs) (n k : ℕ) :
    Tr (showsBlocks C E A) t (zfNat n) (zfNat k) ↔ BlockShows (Bits t) n k := by
  rw [← showsAt_iff h, Tr, showsBlocks, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', -, n', -, k', -, he, h'⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h'
  · exact fun h' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n,
      zfNat_mem_omega k⟩⟩, t, ht, _, zfNat_mem_omega n, _, zfNat_mem_omega k, rfl, h'⟩

/-! ### The generic sequence -/

theorem bits_unique (ht : t ∈ rndBinSeqs) {j : ℕ} {b b' : Bool} (h : Bits t j b)
    (h' : Bits t j b') : b = b' :=
  bitSet_inj.mp ((finSeqs_isFunction (rndBinSeqs_subset_finSeqs ht)).2 _ _ _ h h')

theorem exists_bit (ht : t ∈ rndBinSeqs) {j : ℕ} (hj : zfNat j ∈ dom t) : ∃ b, Bits t j b := by
  obtain ⟨b, hb⟩ := mem_dom.mp hj
  obtain ⟨_, -, hF⟩ := mem_finSeqs.mp ht
  obtain ⟨b, rfl⟩ := exists_bitSet (ZFSet.pair_mem_prod.mp (hF.1 hb)).2
  exact ⟨b, hb⟩

/-- The trees in `H` decide the bits of the sequence `x`. -/
@[expose] def Decides (H : Set ZFSet.{u}) (x : ℕ → Bool) : Prop :=
  ∀ N, ∃ T ∈ H, ∀ t ∈ T, ∀ j < N, ∀ b, Bits t j b → b = x j

section Generic

variable [TransitiveModel V] {H : Set ZFSet.{u}} (hH : IsGeneric (sacksPoset V) H)
  {x y : ℕ → Bool}

include hH

/-- **The generic sequence.** -/
theorem exists_decides : ∃ x, Decides H x := by
  have hbit : ∀ j : ℕ, ∃ b, Reads showsValue H (zfNat j) (bitSet b) := by
    intro j
    obtain ⟨b, hb, ⟨T, hT, hTb⟩, -⟩ := reads_sacks isReading_showsValue showsValue_mem hH
      (zfNat_mem_omega j)
    have hTs := mem_sacksP.mp (hH.subset hT)
    obtain ⟨t, ht, -, hjt⟩ := exists_long_sacks hTs hTs.2.2.1 j
    obtain ⟨c, hc⟩ := exists_bit (hTs.2.1 ht) hjt
    have hcw := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (bitSet_mem.{u} c)
    have := hTb t ht _ hcw ((tr_showsValue (hTs.subset_finSeqs ht) (zfNat_mem_omega j) hcw).mpr hc)
    exact ⟨c, this ▸ ⟨T, hT, hTb⟩⟩
  choose x hx using hbit
  refine ⟨x, fun N ↦ ?_⟩
  induction N with
  | zero => exact ⟨_, hH.one_mem, fun _ _ j hj ↦ (Nat.not_lt_zero j hj).elim⟩
  | succ N ih =>
    obtain ⟨T, hT, hTx⟩ := ih
    obtain ⟨T', hT', h'⟩ := hx N
    obtain ⟨R, hR, h3, h4⟩ := hH.directed hT hT'
    refine ⟨R, hR, fun t ht j hj b hb ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact hTx t ((sacksPoset_le_iff.mp h3).2.2 ht) j hj b hb
    · have htF := (mem_sacksP.mp (hH.subset hR)).subset_finSeqs ht
      have hbw := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (bitSet_mem.{u} b)
      exact bitSet_inj.mp (h' t ((sacksPoset_le_iff.mp h4).2.2 ht) _ hbw
        ((tr_showsValue htF (zfNat_mem_omega _) hbw).mpr hb))

/-- **The generic sequence is new:** it differs from each sequence of the model at arbitrarily late
places. -/
theorem Decides.new (hx : Decides H x) (hc : c ∈ V) (N : ℕ) :
    ∃ j ≥ N, (x j = true ↔ ¬ ZFSet.pair (zfNat j) (zfNat 1) ∈ c) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hw (zfNat_mem_omega 1)
  have h0 := empty_mem V
  have hNw := zfNat_mem_omega.{u} N
  have hN := trans hw hNw
  have hP := (sacksPoset V).P_mem
  let D := ZFSet.sep (fun T ↦ ∃ j ∈ ZFSet.omega, zfNat N ⊆ j ∧ ∀ t ∈ T,
    (ZFSet.pair j (zfNat 1) ∈ c → ¬ ZFSet.pair j (zfNat 1) ∈ t) ∧
      (¬ ZFSet.pair j (zfNat 1) ∈ c → ¬ ZFSet.pair j ∅ ∈ t)) (sacksPoset V).P
  have hD : D ∈ V := by
    unfold D
    generalize zfNat.{u} 1 = o at *
    generalize zfNat.{u} N = N' at *
    exact sep_mem_of_definable (by zfdef) hP
  obtain ⟨T, hT, hTD⟩ := hH.meets_dense D hD fun T hT ↦ by
    have hT := mem_sacksP.mp hT
    obtain ⟨t, ht, -, hNt⟩ := exists_long_sacks hT hT.2.2.1 N
    obtain ⟨u, hu, htu, hs0, hs1⟩ := hT.exists_split ht
    have huF := hT.subset_finSeqs hu
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega huF)
    have hNm : N < m := zfNat_mem_iff.mp (hm ▸ finSeqs_subset_dom_of_subset htu hNt)
    have key {b b' : ZFSet.{u}} (hb : snoc u b ∈ T) (hne : b ≠ b') :
        ∀ s ∈ sacksSubtree T (snoc u b), ZFSet.pair (zfNat m) b' ∉ s := by
      intro s hs hsb
      have hbu : ZFSet.pair (zfNat m) b ∈ snoc u b := mem_snoc.mpr (.inl (hm ▸ rfl))
      obtain ⟨hsT, h | h⟩ := ZFSet.mem_sep.mp hs
      · exact hne ((finSeqs_isFunction (hT.subset_finSeqs hb)).2 _ _ _ hbu (h hsb))
      · exact hne ((finSeqs_isFunction (hT.subset_finSeqs hsT)).2 _ _ _ (h hbu) hsb)
    by_cases hmc : ZFSet.pair (zfNat m) (zfNat 1) ∈ c
    · exact ⟨_, ZFSet.mem_sep.mpr ⟨(sacksSubtree_le hT hs0).mem_left, _, zfNat_mem_omega m,
        zfNat_subset_iff.mpr hNm.le, fun s hs ↦ ⟨fun _ ↦ key hs0 empty_ne_zfNat_one s hs,
          fun h ↦ (h hmc).elim⟩⟩, sacksSubtree_le hT hs0⟩
    · exact ⟨_, ZFSet.mem_sep.mpr ⟨(sacksSubtree_le hT hs1).mem_left, _, zfNat_mem_omega m,
        zfNat_subset_iff.mpr hNm.le, fun s hs ↦ ⟨fun h ↦ (hmc h).elim,
          fun _ ↦ key hs1 empty_ne_zfNat_one.symm s hs⟩⟩, sacksSubtree_le hT hs1⟩
  obtain ⟨-, j, hj, hNj, h⟩ := ZFSet.mem_sep.mp hTD
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  refine ⟨j, zfNat_subset_iff.mp hNj, ?_⟩
  obtain ⟨T', hT', h'⟩ := hx (j + 1)
  obtain ⟨R, hR, h3, h4⟩ := hH.directed hT hT'
  have hRt := mem_sacksP.mp (hH.subset hR)
  obtain ⟨t, ht, -, hjt⟩ := exists_long_sacks hRt hRt.2.2.1 j
  obtain ⟨b, hb⟩ := exists_bit (hRt.2.1 ht) hjt
  have hbx := h' t ((sacksPoset_le_iff.mp h4).2.2 ht) j (Nat.lt_succ_self j) b hb
  obtain ⟨h5, h6⟩ := h t ((sacksPoset_le_iff.mp h3).2.2 ht)
  subst hbx
  unfold Bits at hb
  cases hxj : x j
  · rw [hxj] at hb
    exact iff_of_false Bool.false_ne_true (not_not_intro (by_contra fun hc ↦ h6 hc hb))
  · rw [hxj] at hb
    exact iff_of_true rfl fun hc ↦ h5 hc hb

/-- **A function is read from the filter.** -/
theorem reads_blocks (h : IsBlockTable V C E A) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, Reads (showsBlocks C E A) H n l ∧
      ∀ l' ∈ ZFSet.omega, Reads (showsBlocks C E A) H n l' → l' = l := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨x, hx⟩ := exists_decides hH
  obtain ⟨l, hl⟩ := exists_blockShows (x := x) (fun N ↦ by
    obtain ⟨j, hj, h⟩ := hx.new hH (empty_mem V) N
    exact ⟨j, hj, h.mpr (ZFSet.notMem_empty _)⟩) n
  obtain ⟨N, hN⟩ := hl.finite
  obtain ⟨T, hT, hTx⟩ := hx N
  -- Long members of a smaller tree show `l`.
  have key {R : ZFSet.{u}} (hR : IsSacksTree V R) (hRT : R ⊆ T) {t : ZFSet.{u}} (ht : t ∈ R) :
      ∃ s ∈ R, t ⊆ s ∧ BlockShows (Bits s) n l := by
    obtain ⟨s, hs, hts, hNs⟩ := exists_long_sacks hR ht N
    refine ⟨s, hs, hts, hN _ fun j hj ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hR.subset_finSeqs hs))
    obtain ⟨b, hb⟩ := exists_bit (j := j) (hR.2.1 hs) (by
      rw [hm] at hNs ⊢
      exact zfNat_mem_iff.mpr (hj.trans (zfNat_mem_iff.mp hNs)))
    exact hTx s (hRT hs) j hj b hb ▸ hb
  have hTs := mem_sacksP.mp (hH.subset hT)
  refine ⟨_, zfNat_mem_omega l, ⟨T, hT, fun t ht k hk hs ↦ ?_⟩, fun l' hl' ⟨T', hT', h'⟩ ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨s, hs', hts, hsl⟩ := key hTs (fun _ h ↦ h) ht
    exact congrArg _ ((((tr_showsBlocks h (hTs.2.1 ht) n k).mp hs).mono fun j b hb ↦ hts hb).unique
      (fun j h1 h2 ↦ Bool.false_ne_true (bits_unique (hTs.2.1 hs') h2 h1)) hsl)
  · obtain ⟨R, hR, h1, h2⟩ := hH.directed hT hT'
    have hRt := mem_sacksP.mp (hH.subset hR)
    obtain ⟨s, hs, -, hsl⟩ := key hRt (sacksPoset_le_iff.mp h1).2.2 hRt.2.2.1
    exact (h' s ((sacksPoset_le_iff.mp h2).2.2 hs) _ (zfNat_mem_omega l)
      ((tr_showsBlocks h (hRt.2.1 hs) n l).mpr hsl)).symm

/-- **The function read after an exchange of bits.** If the sequence `y` arises from the generic
sequence by the exchange given by `c`, then the images of the trees read what is read from `y`. -/
theorem Decides.reads_image (hx : Decides H x) (h : IsBlockTable V C E A)
    (hy : ∀ j, y j = x j ↔ ¬ ZFSet.pair (zfNat j) (zfNat 1) ∈ c) {n l : ℕ}
    (hl : BlockShows (fun j b ↦ y j = b) n l) :
    ∃ T ∈ H, ∀ t ∈ img rndBinSeqs (turns (zfNat 2) (exchange c)) T, ∀ k ∈ ZFSet.omega,
      Tr (showsBlocks C E A) t (zfNat n) k → k = zfNat l := by
  have hr := exchange_levelwise (c := c)
  obtain ⟨N, hN⟩ := hl.finite
  obtain ⟨T, hT, hTx⟩ := hx N
  have hTs := mem_sacksP.mp (hH.subset hT)
  refine ⟨T, hT, fun t ht k hk hs ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨htB, htT⟩ := (mem_img_turns hr).mp ht
  obtain ⟨s, hsT, hts, hNs⟩ := exists_long_sacks hTs htT N
  have hsB := hTs.2.1 hsT
  have hts' := turn_mono hr (turn_mem hr htB) hsB hts
  rw [turn_turn hr htB] at hts'
  have hs'B := turn_mem hr hsB
  have hsl : BlockShows (Bits (turn (zfNat 2) (exchange c) s)) n l := hN _ fun j hj ↦ by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (hTs.subset_finSeqs hsT))
    obtain ⟨b, hb⟩ := exists_bit (j := j) hsB (by
      rw [hm] at hNs ⊢
      exact zfNat_mem_iff.mpr (hj.trans (zfNat_mem_iff.mp hNs)))
    obtain rfl := hTx s hsT j hj b hb
    refine (mem_turn hr hsB).mpr ⟨_, hb, tr_exchange.mpr ⟨zfNat_mem_omega j, bitSet_mem _,
      bitSet_mem _, ?_⟩⟩
    by_cases hc : ZFSet.pair (zfNat j) (zfNat 1) ∈ c
    · exact .inl ⟨hc, fun he ↦ (hy j).mp (bitSet_inj.mp he).symm hc⟩
    · exact .inr ⟨hc, congrArg _ ((hy j).mpr hc).symm⟩
  exact congrArg _ ((((tr_showsBlocks h htB n k).mp hs).mono fun j b hb ↦ hts' hb).unique
    (fun j h1 h2 ↦ Bool.false_ne_true (bits_unique hs'B h2 h1)) hsl)

end Generic

end TopologyByExample.Forcing.Capturing
