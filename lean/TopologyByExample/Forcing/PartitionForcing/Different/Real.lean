/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.PartitionForcing.Different.Poset
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.RandomTreeIteration.Runs

/-!
# Wide trees make the old reals meagre

A generic filter for the forcing with wide trees gives a function `g` with `g n ≤ n`. For a wide
tree and a function `y` of the ground model, remove the nodes which take the value `y n` at some
large `n`. At most one immediate successor of each node is removed, so the result is a wide tree.
Hence `g` is eventually different from every function of the ground model.

Divide the natural numbers into finite blocks, where the block with the number `n` has `n + 1`
elements. For a natural number `m` let `T` be the set of the finite binary sequences which for no
`n ≥ m` contain the characteristic function of the point with the number `g n` of the block with
the number `n`. This set is nowhere dense, and every real of the ground model is a branch of such a
set for some `m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J T U g i i' n s t z : ZFSet.{u}} {k m : ℕ}

/-- The restriction of `z` to the block with the number `n` is the characteristic function of the
point with the number `i`. -/
def Shows (J z n i : ZFSet.{u}) : Prop := ∀ j ∈ insert n n, ∀ c ∈ ZFSet.omega.{u},
  ZFSet.pair (ZFSet.pair n j) c ∈ J → (ZFSet.pair c (zfNat 1) ∈ z ↔ j = i)

/-- The node `s` takes no value which `z` shows at a number `n ⊇ m`. -/
def Differs (J z m s : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ s → ¬ Shows J z n i

private theorem value_mem (hs : s ∈ full.{u}) (h : ZFSet.pair n i ∈ s) :
    n ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧ i ∈ insert n n := by
  obtain ⟨l, hl, hf⟩ := mem_finSeqs.mp (full_sub hs)
  obtain ⟨hn, hi⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
  have hn := isOrdinal_omega.isTransitive.mem_trans hn hl
  refine ⟨hn, hi, ?_⟩
  have hle := (ZFSet.mem_sep.mp hs).2 n hn i hi h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have := zfNat_subset_iff.mp hle
  exact zfNat_mem_iff.mpr (show i < n + 1 by omega)

private theorem shows_unique (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hn : n ∈ ZFSet.omega.{u}) (hi : i ∈ ZFSet.omega.{u}) (hin : i ∈ insert n n)
    (h : Shows J z n i) (h' : Shows J z n i') : i = i' := by
  obtain ⟨c, hc, -⟩ := hJ.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩)
  have hcw := (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2
  exact (h' i hin c hcw hc).mp ((h i hin c hcw hc).mpr rfl)

/-- **Pruning.** Every wide tree contains one whose branches are different from a given function
at all large numbers. -/
theorem exists_pruned (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hJV : J ∈ V) (hz : z ∈ V) (hT : IsWide V T) :
    ∃ U, IsWide V U ∧ U ⊆ T ∧ ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ U, Differs J z m s := by
  obtain ⟨m, hm⟩ := hT.wide 2
  have hTV := hT.mem
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have h1V : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  let U := ZFSet.sep (Differs J z (zfNat m)) T
  have hU {s} : s ∈ U ↔ s ∈ T ∧ Differs J z (zfNat m) s := ZFSet.mem_sep
  have hUV : U ∈ V := sep_mem_of_definable (by unfold Differs Shows; zfdef) hTV
  have hsub : U ⊆ full.{u} := fun _ h ↦ hT.sub (hU.mp h).1
  -- a node which is removed takes the forbidden value at its last place
  have hnew {s t} (hs : s ∈ U) (ht : t ∈ succs T s) (h : t ∉ U) : m ≤ lh s ∧
      ∃ i ∈ ZFSet.omega.{u}, i ∈ insert (dom s) (dom s) ∧ t = snoc s i ∧
        Shows J z (dom s) i := by
    obtain ⟨hsT, hsd⟩ := hU.mp hs
    have hs' := hT.sub hsT
    obtain ⟨htT, hh⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨l, -, rfl⟩ := exists_snoc hs' (ZFSet.mem_sep.mpr ⟨hT.sub htT, hh⟩)
    have hnd : ¬ Differs J z (zfNat m) (snoc s (zfNat l)) := fun h' ↦ h (hU.mpr ⟨htT, h'⟩)
    unfold Differs at hnd
    push Not at hnd
    obtain ⟨n, hn, hmn, i, hi, hni, hsh⟩ := hnd
    have hv := (value_mem (hT.sub htT) hni).2.2
    rcases mem_snoc.mp hni with he | hni
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨(le_lh (full_sub hs')).mp hmn, _, hi, hv, rfl, hsh⟩
    · exact (hsd n hn hmn i hi hni hsh).elim
  have hlose {s} (hs : s ∈ U) (k : ℕ) (h : Splits (k + 1) T s) : Splits k U s := by
    by_cases ha : ∃ t ∈ succs T s, t ∉ U
    · obtain ⟨t, ht, htU⟩ := ha
      have hi : (k + 1 : ℕ∞) ≤ size (succs U s) + 1 := by
        refine (show (k + 1 : ℕ∞) ≤ _ by exact_mod_cast h).trans ?_
        refine (Set.encard_le_encard (t := insert t {x | x ∈ succs U s}) fun x hx ↦ ?_).trans
          (Set.encard_insert_le _ _)
        by_cases hxU : x ∈ U
        · exact .inr (ZFSet.mem_sep.mpr ⟨hxU, (ZFSet.mem_sep.mp hx).2⟩)
        · obtain ⟨-, i, hiw, hi, rfl, h₁⟩ := hnew hs ht htU
          obtain ⟨-, j, hjw, hj, rfl, h₂⟩ := hnew hs hx hxU
          have hd := finSeqs_dom_mem_omega (hT.seq (hU.mp hs).1)
          exact .inl (by rw [shows_unique hJ hd hiw hi h₁ h₂])
      exact (ENat.add_le_add_iff_right (by simp)).mp hi
    · push Not at ha
      refine (Nat.cast_le.mpr (Nat.le_succ k)).trans (h.trans (size_mono fun x hx ↦ ?_))
      exact ZFSet.mem_sep.mpr ⟨ha x hx, (ZFSet.mem_sep.mp hx).2⟩
  have hdown : ∀ t ∈ U, ∀ s ∈ natSeqs.{u}, s ⊆ t → s ∈ U := fun t ht s hs hst ↦
    hU.mpr ⟨hT.down t (hU.mp ht).1 s hs hst, fun n hn hmn i hi h ↦
      (hU.mp ht).2 n hn hmn i hi (hst h)⟩
  refine ⟨U, ⟨hUV, hsub, ⟨∅, hU.mpr ⟨hT.empty_mem, fun _ _ _ _ _ h ↦
    (ZFSet.notMem_empty _ h).elim⟩⟩, hdown, fun s hs ↦ ?_, fun k ↦ ?_⟩, fun _ h ↦ (hU.mp h).1,
    _, zfNat_mem_omega m, fun s hs ↦ (hU.mp hs).2⟩
  · by_cases hl : m ≤ lh s
    · have h := hlose hs 1 (hm s (hU.mp hs).1 hl)
      obtain ⟨t, ht⟩ := Set.encard_pos.mp (lt_of_lt_of_le (by simp) h)
      exact ⟨t, ht⟩
    · obtain ⟨t, ht⟩ := hT.next s (hU.mp hs).1
      by_cases htU : t ∈ U
      · exact ⟨t, ZFSet.mem_sep.mpr ⟨htU, (ZFSet.mem_sep.mp ht).2⟩⟩
      · exact (hl (hnew hs ht htU).1).elim
  · obtain ⟨a, ha⟩ := hT.wide (k + 1)
    exact ⟨a, fun s hs hl ↦ hlose hs k (ha s (hU.mp hs).1 hl)⟩

section Generic

variable {G : Set ZFSet.{u}}

/-- All nodes of `T` whose length is more than `n` take the value `i` at `n`. -/
def Decides (T n i : ZFSet.{u}) : Prop := ∀ s ∈ T, n ∈ dom s → ZFSet.pair n i ∈ s

/-- Every wide tree contains one which decides the value at `n`. -/
theorem exists_decides (hT : IsWide V T) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ U, IsWide V U ∧ U ⊆ T ∧ ∃ i ∈ ZFSet.omega.{u}, Decides U n i := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s, hs, -, hl⟩ := hT.exists_above hT.empty_mem (n := n + 1) (by rw [lh_empty]; omega)
  have hs' := hT.seq hs
  have hns : zfNat.{u} n ∈ dom s := by
    rw [dom_eq hs', hl]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
  obtain ⟨i, hi⟩ := mem_dom.mp hns
  refine ⟨subtreeAt T s, hT.cone hs, subtreeAt_subset, i, (value_mem (hT.sub hs) hi).2.1,
    fun t ht hnt ↦ ?_⟩
  obtain ⟨ht, h | h⟩ := mem_subtreeAt.mp ht
  · obtain ⟨j, hj⟩ := mem_dom.mp hnt
    exact (finSeqs_isFunction hs').2 _ _ _ hi (h hj) ▸ hj
  · exact h hi

variable (hG : IsGeneric (widePoset V) G)
include hG

private theorem exists_long (hT : T ∈ G) (hU : U ∈ G) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ s ∈ T, s ∈ U ∧ n ∈ dom s := by
  obtain ⟨W, hW, h₁, h₂⟩ := hG.directed hT hU
  obtain ⟨hW, -, h₁⟩ := widePoset_le.mp h₁
  obtain ⟨-, -, h₂⟩ := widePoset_le.mp h₂
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s, hs, -, hl⟩ := hW.exists_above hW.empty_mem (n := n + 1) (by rw [lh_empty]; omega)
  refine ⟨s, h₁ hs, h₂ hs, ?_⟩
  rw [dom_eq (hW.seq hs), hl]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)

private theorem exists_value (hn : n ∈ ZFSet.omega.{u}) :
    ∃ T ∈ G, ∃ i ∈ ZFSet.omega.{u}, Decides T n i := by
  have hnV : n ∈ V := trans omega_mem hn
  obtain ⟨T, hT, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun T ↦ ∃ i ∈ ZFSet.omega.{u}, Decides T n i) (by unfold Decides; zfdef)
    fun T hT _ ↦ by
      obtain ⟨U, hU, hUT, h⟩ := exists_decides (widePoset_mem.mp hT) hn
      exact ⟨U, widePoset_mem.mpr hU, widePoset_le.mpr ⟨hU, widePoset_mem.mp hT, hUT⟩, h⟩
  exact ⟨T, hT, h⟩

private theorem exists_differs
    (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J) (hJV : J ∈ V)
    (hz : z ∈ V) : ∃ T ∈ G, ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ T, Differs J z m s := by
  have h1V : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨T, hT, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun T ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ T, Differs J z m s)
    (by unfold Differs Shows; zfdef) fun T hT _ ↦ by
      obtain ⟨U, hU, hUT, h⟩ := exists_pruned hJ hJV hz (widePoset_mem.mp hT)
      exact ⟨U, widePoset_mem.mpr hU, widePoset_le.mpr ⟨hU, widePoset_mem.mp hT, hUT⟩, h⟩
  exact ⟨T, hT, h⟩

end Generic

/-! ### Nowhere dense trees -/

/-- The finite binary sequence `s` contains the characteristic function of the point with the
number `i` of the block with the number `n`. -/
def Contains (J s n i : ZFSet.{u}) : Prop := ∀ j ∈ insert n n, ∀ c ∈ ZFSet.omega.{u},
  ZFSet.pair (ZFSet.pair n j) c ∈ J → c ∈ dom s ∧ (ZFSet.pair c (zfNat 1) ∈ s ↔ j = i)

private theorem Contains.shows (h : Contains J s n i) (hsz : s ⊆ z) (hz : IsFunction z) :
    Shows J z n i := fun j hj c hc hjc ↦ by
  obtain ⟨hd, h⟩ := h j hj c hc hjc
  refine Iff.trans ⟨fun h1 ↦ ?_, fun h1 ↦ hsz h1⟩ h
  obtain ⟨b, hb⟩ := mem_dom.mp hd
  exact hz.2 _ _ _ (hsz hb) h1 ▸ hb

/-- Every finite binary sequence has an extension which contains a given point of a given late
block. -/
private theorem exists_contains
    (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hs : s ∈ rndBinSeqs.{u}) (k : ℕ) : ∃ n : ℕ, k ≤ n ∧ ∀ i ∈ insert (zfNat n) (zfNat n),
      ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ Contains J t (zfNat n) i := by
  obtain ⟨l, hl, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  have hsF := isFunction_of_isFunc hsf
  have hJF := isFunction_of_isFunc hJ.1
  -- the number of the block in terms of a member
  have hval (n j : ℕ) : ∃ c : ℕ, ZFSet.pair (ZFSet.pair (zfNat n) (zfNat.{u} j)) (zfNat c) ∈ J := by
    obtain ⟨c, hc, -⟩ := hJ.1.2 _ (ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩)
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2
    exact ⟨c, hc⟩
  choose e he using hval
  have hinj {n j n' j' : ℕ} (h : e n j = e n' j') : n = n' ∧ j = j' := by
    have := hJ.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n', zfNat_mem_omega j'⟩) _
      (zfNat_mem_omega (e n j)) (he n j) (h ▸ he n' j')
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp this
    exact ⟨zfNat_injective h₁, zfNat_injective h₂⟩
  obtain ⟨n, hkn, hn⟩ : ∃ n, k ≤ n ∧ ∀ j, l ≤ e n j := by
    by_contra h
    push Not at h
    let f : ℕ → ℕ := fun n ↦ e (k + n) (h (k + n) (by omega)).choose
    have hf (n) : f n < l := (h (k + n) (by omega)).choose_spec
    refine not_injective_infinite_finite (fun n ↦ (⟨f n, hf n⟩ : Fin l)) fun a b h ↦ ?_
    have := (hinj (Fin.mk.inj h)).1
    omega
  refine ⟨n, hkn, fun i hi ↦ ?_⟩
  obtain ⟨i, hin, rfl⟩ := mem_zfNat_nat_iff.mp (show i ∈ zfNat.{u} (n + 1) from hi)
  let L := l + (Finset.range (n + 1)).sup (e n) + 1
  let v (c : ℕ) : ZFSet.{u} := open Classical in if c < l then apply s (zfNat c) else
    if c = e n i then zfNat 1 else ∅
  let t := ZFSet.sep (fun p ↦ ∃ c < L, p = ZFSet.pair (zfNat c) (v c))
    (ZFSet.prod (zfNat L) (zfNat.{u} 2))
  have hv (c : ℕ) : v c ∈ zfNat.{u} 2 := by
    unfold v
    split
    · exact apply_mem_codomain hsf (zfNat_mem_iff.mpr ‹_›)
    · split
      exacts [zfNat_one_mem_two, empty_mem_zfNat_two]
  have ht {c : ℕ} {b} : ZFSet.pair (zfNat c) b ∈ t ↔ c < L ∧ b = v c := by
    constructor
    · intro h
      obtain ⟨-, c', hc', h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp h
      obtain rfl := zfNat_injective h₁
      exact ⟨hc', rfl⟩
    · rintro ⟨hc, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hc, hv c⟩, c, hc, rfl⟩
  refine ⟨t, mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, ZFSet.sep_subset, fun c hc ↦ ?_⟩,
    fun p hp ↦ ?_, fun j hj c hc hjc ↦ ?_⟩
  · obtain ⟨c, hcL, rfl⟩ := mem_zfNat_nat_iff.mp hc
    exact ⟨_, ht.mpr ⟨hcL, rfl⟩, fun b hb ↦ (ht.mp hb).2⟩
  · obtain ⟨c, hc, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hp)
    obtain ⟨c, hcl, rfl⟩ := mem_zfNat_nat_iff.mp hc
    refine ht.mpr ⟨by omega, ?_⟩
    rw [show v c = _ from ite_eq_left hcl, apply_eq_of_mem hsF hp]
  · obtain ⟨j, hjn, rfl⟩ := mem_zfNat_nat_iff.mp (show j ∈ zfNat.{u} (n + 1) from hj)
    obtain rfl := hJF.2 _ _ _ (he n j) hjc
    have hle : e n j ≤ (Finset.range (n + 1)).sup (e n) :=
      Finset.le_sup (f := e n) (Finset.mem_range.mpr hjn)
    have hlt : e n j < L := by omega
    refine ⟨mem_dom.mpr ⟨_, ht.mpr ⟨hlt, rfl⟩⟩, ?_⟩
    rw [ht, and_iff_right hlt, show v (e n j) = _ from ite_eq_right (not_lt.mpr (hn j))]
    split
    · rename_i h
      exact ⟨fun _ ↦ by rw [(hinj h).2], fun _ ↦ rfl⟩
    · rename_i h
      exact ⟨fun h' ↦ (empty_ne_zfNat_one h'.symm).elim, fun h' ↦
        (h (by rw [zfNat_injective h'])).elim⟩

/-- **Forcing with wide trees makes the reals of the ground model a meagre set.** -/
theorem widePoset_makesMeagre (N : CTM.{u}) : MakesMeagre N (widePoset N.carrier) := by
  intro G hG
  obtain ⟨J, hJN, hJ⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  let K := (N.extend _ hG).carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hG.one_mem
  have hwK : ZFSet.omega.{u} ∈ K := omega_mem
  have hBK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hJK := hNK hJN
  have h1K : zfNat.{u} 1 ∈ K := trans omega_mem (zfNat_mem_omega 1)
  -- the generic function
  let H := genericSet (widePoset N.carrier) G
  have hHK : H ∈ K := genericSet_mem_genericExtension _ hG.toIsFilter
  have hHi {T} : T ∈ H ↔ T ∈ G := mem_genericSet hG.subset
  let g := ZFSet.pairSep (fun n i ↦ ∃ T ∈ H, Decides T n i) ZFSet.omega ZFSet.omega
  have hg : g ∈ K := pairSep_mem (by unfold Decides; zfdef) hwK hwK
  have hgi {n i} : ZFSet.pair n i ∈ g ↔ n ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧
      ∃ T ∈ G, Decides T n i := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, T, hT, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, T, hHi.mp hT, h⟩
    · exact fun ⟨h₁, h₂, T, hT, h⟩ ↦
        ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, T, hHi.mpr hT, h⟩
  -- the nowhere dense trees
  let P (m v : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ i ∈ ZFSet.omega.{u},
    ZFSet.pair n i ∈ g → ¬ Contains J v n i
  let R (T m : ZFSet.{u}) : Prop := ∀ v ∈ rndBinSeqs.{u}, v ∈ T ↔ P m v
  have hR : Definable2 K R := by unfold R P Contains; zfdef
  let ℱ := ZFSet.sep (fun T ↦ ∃ m ∈ ZFSet.omega.{u}, R T m) (powersetIn K rndBinSeqs)
  have hℱ : ℱ ∈ K := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hBK)
  have hsub {T : ZFSet.{u}} (hT : T ∈ ℱ) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hBK).mp (ZFSet.mem_sep.mp hT).1).2
  refine ⟨ℱ, hℱ, hasInjectionIn_of_rel hℱ hwK hR
    (fun T hT ↦ (ZFSet.mem_sep.mp hT).2) fun T hT T' hT' k h1 h2 ↦ ZFSet.ext fun v ↦
      ⟨fun hv ↦ (h2 v (hsub hT hv)).mpr ((h1 v (hsub hT hv)).mp hv), fun hv ↦
        (h1 v (hsub hT' hv)).mpr ((h2 v (hsub hT' hv)).mp hv)⟩, fun T hT ↦
      ⟨hsub hT, fun s hs ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨-, m, hm, hTm⟩ := ZFSet.mem_sep.mp hT
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hmn, h⟩ := exists_contains hJ hs m
    have hn := zfNat_mem_omega.{u} n
    obtain ⟨U, hU, i, hi, hd⟩ := exists_value hG hn
    obtain ⟨r, hr, -, hnr⟩ := exists_long hG hU hU hn
    obtain ⟨t, ht, hst, hc⟩ := h i
      (value_mem ((widePoset_mem.mp (hG.subset hU)).sub hr) (hd r hr hnr)).2.2
    exact ⟨t, ht, hst, fun htT ↦ (hTm t ht).mp htT _ hn (zfNat_subset_iff.mpr hmn) i hi
      (hgi.mpr ⟨hn, hi, U, hU, hd⟩) hc⟩
  · obtain ⟨hzN, hzf⟩ := mem_cantorRealsIn.mp hz
    obtain ⟨U, hU, m, hm, hdif⟩ := exists_differs hG hJ hJN hzN
    have hmK : m ∈ K := trans hwK hm
    let T := ZFSet.sep (P m) rndBinSeqs
    have hT : T ∈ K := sep_mem_of_definable (by unfold P Contains; zfdef) hBK
    refine ⟨T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hBK).mpr ⟨hT, ZFSet.sep_subset⟩, m, hm,
      fun v hv ↦ ZFSet.mem_sep.trans (and_iff_right hv)⟩, fun v hv hvz ↦ ZFSet.mem_sep.mpr ⟨hv,
        fun n hn hmn i hi hni hc ↦ ?_⟩⟩
    obtain ⟨-, -, W, hW, hd⟩ := hgi.mp hni
    obtain ⟨s, hsW, hsU, hns⟩ := exists_long hG hW hU hn
    exact hdif s hsU n hn hmn i hi (hd s hsW hns) (hc.shows hvz (isFunction_of_isFunc hzf))

end TopologyByExample.Forcing.PartitionForcing.Different
