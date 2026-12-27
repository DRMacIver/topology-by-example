/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.GenericMeagre
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Different.Real
public import TopologyByExample.Forcing.PartitionLocalization.Poset
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Pruning fat trees, and the generic sequence of labels

If at all nodes from some level on we keep a set of labels which is big with an exponent smaller by
one, then the pruned tree is fat. As a big set of labels stays big after the removal of one label,
every fat tree contains one whose labels are almost never shown by a given real. So the reals of
the ground model become meagre in the extension by the poset of fat trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel CreatureQSet CreatureQSet.Params ProperIteration PartitionForcing
open PartitionForcing.Different hiding Shows Contains

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {G : Set ZFSet.{u}} {H J i p q s t z : ZFSet.{u}} {k l n : ℕ}

/-- **Pruning.** A set of allowed labels which contains all labels at levels less than `k`, and is
big at the later levels with exponents smaller by one, gives a fat tree. -/
theorem isFat_prune (hp : IsFat D V p) (hH : H ∈ V)
    (hlow : ∀ t ∈ p, lh t < k → ∀ d ∈ nums (lab p t), ZFSet.pair t (zfNat d) ∈ H)
    (hk : ∀ t ∈ p, k ≤ lh t → Spl D 1 p t)
    (hbig : ∀ t ∈ p, k ≤ lh t → ∀ n ≤ lh t, Spl D (n + 1) p t →
      D.HasBig (lh t) n {d | d ∈ nums (lab p t) ∧ ZFSet.pair t (zfNat d) ∈ H}) :
    IsFat D V (prune p H) ∧ (∀ t ∈ p, lh t ≤ k → t ∈ prune p H) ∧
      ∀ t ∈ prune p H, k ≤ lh t → ∀ n ≤ lh t, Spl D (n + 1) p t → Spl D n (prune p H) t := by
  have hpt := hp.tree
  have hspl : ∀ t ∈ prune p H, k ≤ lh t → ∀ n ≤ lh t, Spl D (n + 1) p t →
      Spl D n (prune p H) t := fun t ht hl n hn h ↦
    hasBig_mono (hbig t (prune_sub ht) hl n hn h) le_rfl fun d hd ↦ (mem_lab_prune hpt ht).mpr hd
  refine ⟨⟨prune_mem hp.mem hH, hpt.prune fun t ht ↦ ?_, fun n ↦ ?_⟩, fun t ht hl ↦ ?_, hspl⟩
  · by_cases hl : lh t < k
    · obtain ⟨d, hd⟩ := hpt.next t ht
      exact ⟨d, hd, hlow t ht hl d (mem_nums_lab.mpr hd)⟩
    · obtain ⟨d, hd, h⟩ := hasBig_nonempty (hbig t ht (not_lt.mp hl) 0 (Nat.zero_le _)
        (hk t ht (not_lt.mp hl)))
      exact ⟨d, mem_nums_lab.mp hd, h⟩
  · obtain ⟨m, hm⟩ := hp.big (n + 1)
    exact ⟨max m (max k n), fun t ht hl ↦ hspl t ht (by omega) n (by omega)
      (hm t (prune_sub ht) (by omega))⟩
  · refine ZFSet.mem_sep.mpr ⟨ht, fun s hs d hd hst ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    have hsn := snoc_mem_finSeqs (hpt.seq hs) (zfNat_mem_omega d)
    have h1 := lh_mono hsn (hpt.seq ht) hst
    rw [lh_snoc (hpt.seq hs)] at h1
    exact hlow s hs (by omega) d (mem_nums_lab.mpr (hpt.down t ht _ hsn hst))

/-- Every condition contains one in which almost no label is shown by a given real. -/
theorem IsFat.exists_differs (hp : IsFat D V p) (hMV : M ⊆ V)
    (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J) (hJV : J ∈ V)
    (hz : z ∈ V) : ∃ q, IsFat D V q ∧ q ⊆ p ∧ ∃ l : ℕ, ∀ t ∈ q, l ≤ lh t →
      ∀ d ∈ nums (lab q t), ¬ Shows J D.ν z (zfNat (lh t)) (zfNat d) := by
  have hν := hMV D.width_N.mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpV := hp.mem
  have h1V : zfNat.{u} 1 ∈ V := zfNat_mem 1
  obtain ⟨k, hk⟩ := hp.big 1
  have hkV : zfNat.{u} k ∈ V := zfNat_mem k
  let H := ZFSet.pairSep (fun t d ↦ dom t ∈ zfNat k ∨ ∀ n ∈ ZFSet.omega.{u}, n = dom t →
    ¬ Shows J D.ν z n d) p ZFSet.omega
  have hH : H ∈ V := pairSep_mem (by unfold Shows; zfdef) hpV hω
  have hHi {t : ZFSet.{u}} (ht : t ∈ p) {d : ℕ} : ZFSet.pair t (zfNat d) ∈ H ↔ lh t < k ∨
      ¬ Shows J D.ν z (zfNat (lh t)) (zfNat d) := by
    have hd := dom_eq (hp.seq ht)
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hd, zfNat_mem_iff] at h
      exact h.imp id fun h ↦ h _ (zfNat_mem_omega _) rfl
    · refine fun h ↦ ⟨t, ht, _, zfNat_mem_omega d, rfl, ?_⟩
      rw [hd, zfNat_mem_iff]
      exact h.imp id fun h n _ hn ↦ hn ▸ h
  obtain ⟨hq, -, -⟩ := isFat_prune (k := k) hp hH (fun t ht hl d _ ↦ (hHi ht).mpr (.inl hl)) hk
    fun t ht hl n _ ⟨O, hO, hb⟩ ↦ by
      obtain ⟨O', hO', hb', hd⟩ := hb.remove
        (A := {d | d < D.N (lh t) ∧ Shows J D.ν z (zfNat (lh t)) (zfNat d)})
        fun d hd d' hd' ↦ shows_unique hJ D.width_N hd.1 hd.2 hd'.2
      exact ⟨O', fun d hdO ↦ ⟨hO (hO' hdO), (hHi ht).mpr (.inr fun h ↦
        hd d hdO ⟨lt_of_lab hp.tree.sub ht (hO (hO' hdO)), h⟩)⟩, hb'⟩
  refine ⟨_, hq, fun _ h ↦ prune_sub h, k, fun t ht hl d hd ↦ ?_⟩
  exact ((hHi (prune_sub ht)).mp ((mem_lab_prune hp.tree ht).mp hd).2).resolve_left (not_lt.mpr hl)

/-- Every condition contains one which decides the label at a place. -/
theorem IsFat.exists_decides (hp : IsFat D V p) (n : ℕ) :
    ∃ q, IsFat D V q ∧ q ⊆ p ∧ ∃ i ∈ ZFSet.omega.{u}, Different.Decides q (zfNat n) i := by
  have ht := hp.tree
  obtain ⟨s, hs, -, hl⟩ := ht.exists_above ht.ne (n := n + 1) (by rw [lh_empty]; omega)
  have hs' := ht.seq hs
  have hns : zfNat.{u} n ∈ dom s := by
    rw [dom_eq hs', hl]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
  obtain ⟨i, hi⟩ := mem_dom.mp hns
  refine ⟨subtreeAt p s, hp.cone hs, fun _ h ↦ subtreeAt_subset h, i, ?_, fun t ht hnt ↦ ?_⟩
  · exact apply_eq_of_mem (finSeqs_isFunction hs') hi ▸ finSeqs_apply_mem_omega hs' hns
  · obtain ⟨ht, h | h⟩ := mem_subtreeAt.mp ht
    · obtain ⟨j, hj⟩ := mem_dom.mp hnt
      exact (finSeqs_isFunction hs').2 _ _ _ hi (h hj) ▸ hj
    · exact h hi

/-! ### The generic sequence of labels -/

/-- The label at `n` is decided to be `i` by the filter. -/
def IsLabel (G : Set ZFSet.{u}) (n i : ZFSet.{u}) : Prop := ∃ p ∈ G, Different.Decides p n i

variable (hMV : M ⊆ V) (hG : IsGeneric (fatPoset D hMV) G)

include hG

private theorem fat_of_mem (hp : p ∈ G) : IsFat D V p := (mem_fats hMV).mp (hG.subset hp)

/-- Conditions with a definable property which are dense belong to the filter. -/
private theorem exists_mem {Q : ZFSet.{u} → Prop} (hQ : Definable1 V Q)
    (h : ∀ p, IsFat D V p → ∃ q, IsFat D V q ∧ q ⊆ p ∧ Q q) : ∃ q ∈ G, Q q := by
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun p hp _ ↦ by
    have hp := (mem_fats hMV).mp hp
    obtain ⟨q, hq, hqp, h⟩ := h p hp
    exact ⟨q, (mem_fats hMV).mpr hq, (fatPoset_le hMV).mpr ⟨hq, hp, hqp⟩, h⟩
  exact ⟨q, hq, h⟩

/-- Labels which are decided occur in all conditions in the filter. -/
theorem IsLabel.exists_node (h : IsLabel G (zfNat n) i) (hq : q ∈ G) :
    ∃ t ∈ q, lh t = n ∧ ∃ d ∈ nums (lab q t), i = zfNat d := by
  obtain ⟨p, hp, h⟩ := h
  obtain ⟨w, hw, h₁, h₂⟩ := hG.directed hp hq
  have h₁ := ((fatPoset_le hMV).mp h₁).2.2
  have h₂ := ((fatPoset_le hMV).mp h₂).2.2
  have ht := (fat_of_mem hMV hG hw).tree
  obtain ⟨s, hs, -, hl⟩ := ht.exists_above ht.ne (n := n + 1) (by rw [lh_empty]; omega)
  obtain ⟨t, htS, d, rfl, hl'⟩ := exists_last (ht.seq hs) (by omega)
  have htn : lh t = n := by omega
  have hd : ZFSet.pair (zfNat n) (zfNat d) ∈ snoc t (zfNat d) :=
    mem_snoc.mpr (.inl (by rw [dom_eq htS, htn]))
  have hi := h _ (h₁ hs) (mem_dom.mpr ⟨_, hd⟩)
  have hqt := (fat_of_mem hMV hG hq).tree
  exact ⟨t, hqt.down _ (h₂ hs) t htS (subset_snoc _ _), htn, d, mem_nums_lab.mpr (h₂ hs),
    (finSeqs_isFunction (ht.seq hs)).2 _ _ _ hi hd⟩

/-- There is a label at each place. -/
theorem exists_isLabel (n : ℕ) : ∃ i < D.N n, IsLabel G (zfNat n) (zfNat i) := by
  have hn : zfNat.{u} n ∈ V := zfNat_mem n
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨q, hq, i, -, h⟩ := exists_mem hMV hG
    (Q := fun q ↦ ∃ i ∈ ZFSet.omega.{u}, Different.Decides q (zfNat n) i)
    (by unfold Different.Decides; zfdef)
    fun p hp ↦ hp.exists_decides n
  have hl : IsLabel G (zfNat n) i := ⟨q, hq, h⟩
  obtain ⟨t, ht, hlt, d, hd, rfl⟩ := hl.exists_node hMV hG hq
  exact ⟨d, hlt ▸ lt_of_lab (fat_of_mem hMV hG hq).tree.sub ht hd, hl⟩

/-- Almost no label is shown by a given real of the first model. -/
theorem exists_not_shows (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hJV : J ∈ V) (hz : z ∈ V) : ∃ l : ℕ, ∀ j ≥ l,
      ∀ i, IsLabel G (zfNat j) i → ¬ Shows J D.ν z (zfNat j) i := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hν := hMV D.width_N.mem
  have h1V : zfNat.{u} 1 ∈ V := zfNat_mem 1
  obtain ⟨q, hq, l, hl, h⟩ := exists_mem hMV hG
    (Q := fun q ↦ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ q, ∀ n ∈ ZFSet.omega.{u}, n = dom t → l ⊆ n →
      ∀ d ∈ ZFSet.omega.{u}, snoc t d ∈ q → ¬ Shows J D.ν z n d)
    (by
      unfold Shows
      zfdef [definable_snoc]
      exact snoc_mem_model) fun p hp ↦ by
      obtain ⟨q, hq, hqp, l, h⟩ := hp.exists_differs hMV hJ hJV hz
      refine ⟨q, hq, hqp, _, zfNat_mem_omega l, fun t ht n _ he hln d hd hdq ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      rw [dom_eq (hq.seq ht)] at he
      subst he
      exact h t ht (zfNat_subset_iff.mp hln) d (mem_nums_lab.mpr hdq)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  refine ⟨l, fun j hj i hi ↦ ?_⟩
  obtain ⟨t, ht, rfl, d, hd, rfl⟩ := hi.exists_node hMV hG hq
  exact h t ht _ (zfNat_mem_omega _) (dom_eq ((fat_of_mem hMV hG hq).seq ht)).symm
    (zfNat_subset_iff.mpr hj) _ (zfNat_mem_omega d) (mem_nums_lab.mp hd)

end

/-- **The reals of the first model become meagre.** -/
theorem fatPoset_meagre {M N : CTM.{u}} {D : Params M.carrier} (hMN : M.carrier ⊆ N.carrier) :
    MakesMeagre N (fatPoset D hMN) := by
  intro G hG
  have hω : ZFSet.omega.{u} ∈ (N.extend _ hG).carrier := omega_mem
  let H := genericSet (fatPoset D hMN) G
  have hH : H ∈ (N.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hHi {p} : p ∈ H ↔ p ∈ G := mem_genericSet hG.subset
  let g := ZFSet.pairSep (fun n i ↦ ∃ p ∈ H, Different.Decides p n i) ZFSet.omega ZFSet.omega
  have hg : g ∈ (N.extend _ hG).carrier := pairSep_mem (by unfold Different.Decides; zfdef) hω hω
  have hgi (n i) : ZFSet.pair n i ∈ g ↔
      n ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧ IsLabel G n i := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h₁, h₂, p, hp, h⟩ ↦
      ⟨_, h₁, _, h₂, rfl, p, hHi.mpr hp, h⟩⟩
    rintro ⟨_, h₁, _, h₂, he, p, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, p, hHi.mp hp, h⟩
  obtain ⟨J, hJN, hJ⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hν : Width (N.extend _ hG).carrier D.N D.ν :=
    ⟨hsub (hMN D.width_N.mem), D.width_N.func, D.width_N.val⟩
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} := ⟨fun _ h ↦ h, fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩⟩
  obtain ⟨ℱ, hℱ, hc, hn, h⟩ := exists_meagre_of_bounded hJ (hsub hJN) hν hωi hω hg fun n ↦ by
    obtain ⟨i, hi, h⟩ := exists_isLabel hMN hG n
    exact ⟨i, hi, (hgi _ _).mpr ⟨zfNat_mem_omega n, zfNat_mem_omega i, h⟩⟩
  refine ⟨ℱ, hℱ, hc, hn, fun z hz ↦ ?_⟩
  obtain ⟨hzN, hzf⟩ := mem_cantorRealsIn.mp hz
  obtain ⟨l, hl⟩ := exists_not_shows hMN hG hJ hJN hzN
  refine h z (isFunction_of_isFunc hzf) ⟨_, zfNat_mem_omega l, fun n hn hln i _ hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact hl n (zfNat_subset_iff.mp hln) i ((hgi _ _).mp hi).2.2

end TopologyByExample.Forcing.PartitionLocalization
