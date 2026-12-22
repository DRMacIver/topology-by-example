/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.GenericMeagre
public import TopologyByExample.Forcing.CreatureQSet.Thin
public import TopologyByExample.Forcing.CreatureTower.QSet
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic branch

A generic filter for the poset of trees gives a sequence of labels. At almost all places in the set
`T` the label is right for a given function of the family. So the sets with these labels split the
graphs of the functions according to the set `Y`. Moreover the sequence of labels is almost
everywhere on `T` different from each function of the first model. So the reals of this model are a
meagre set in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing CreatureTower ProperIteration
open PartitionForcing.Different hiding Shows Contains

/-- The number of patterns is small in comparison with the number of points. -/
theorem Num.two_mul_m_lt_P (j : ℕ) : 2 * Num.m j < Num.P j := by
  have h1 : 8 * (Num.C j + Num.m j) + 16 < height j (Num.prev j) := by
    rw [Num.height_eq]
    exact Nat.lt_two_pow_self
  have h2 : height j (Num.prev j) < Num.k j := by
    rw [Num.k_eq]
    exact Nat.lt_two_pow_self
  have h3 : Num.k j < Num.P j := Nat.lt_two_pow_self
  omega

/-- A label can be removed from a big set of labels. -/
theorem Big.remove {P C m n : ℕ} {r : ℕ → ℕ → Prop} {O A : Set ℕ} (h : Big P r C m (n + 1) O)
    (hC : 2 ≤ C) (hP : 2 * m < P) (hA : A.Subsingleton) :
    ∃ O' ⊆ O, Big P r C m n O' ∧ ∀ d ∈ O', d ∉ A := by
  classical
  obtain ⟨i, -, O', hO', hb⟩ := h.colour (fun i ↦ if i = 0 then {d | d ∉ A} else A) fun d _ ↦ by
    by_cases hd : d ∈ A
    exacts [⟨1, by omega, by simpa using hd⟩, ⟨0, by omega, by simpa using hd⟩]
  refine ⟨O', fun d hd ↦ (hO' hd).1, hb, fun d hd hdA ↦ ?_⟩
  by_cases hi : i = 0
  · have := (hO' hd).2
    simp only [hi, ite_true] at this
    exact this hdA
  · have hs {d} (hd : d ∈ O') : d ∈ A := by
      have := (hO' hd).2
      simpa only [ite_eq_right hi] using this
    have he : fixed P r O' = Finset.range P := Finset.ext fun p ↦ by
      rw [mem_fixed, Finset.mem_range, and_iff_left_iff_imp]
      exact fun _ d hd d' hd' ↦ by rw [hA (hs hd) (hs hd')]
    have := hb.card_fixed
    rw [he, Finset.card_range] at this
    omega

namespace Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y p q n i z α J : ZFSet.{u}}

/-! ### Dense sets -/

/-- Every condition contains one in which almost all labels at places in `T` are right for a given
function. -/
theorem IsCond.exists_right (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (hα : α ∈ aleph1In M) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ ∃ l : ℕ, ∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T →
      ∀ d ∈ nums (lab q t), D.Right Y α (lh t) d := by
  have hs : ({α} : ZFSet.{u}) ⊆ aleph1In M := fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hα
  have hf : {x | x ∈ ({α} : ZFSet.{u})}.Finite := by
    refine (Set.finite_singleton α).subset fun x hx ↦ ZFSet.mem_singleton.mp hx
  obtain ⟨l, hl⟩ := hp.big_right hs hf 1
  obtain ⟨q, hq, hqc, hqp, -, h⟩ := hp.exists_thin (n₀ := 0) (𝓗 := fun _ _ ↦ True) hv hMV hT hY hpV
    (singleton_mem (hMV (trans aleph1In_mem hα))) hs hf (by zfdef) hl
    (fun _ _ _ _ O _ _ hO ↦ ⟨O, fun _ h ↦ h, hO, trivial⟩)
    fun t _ _ _ m _ O _ _ hO ↦ ⟨O, fun _ h ↦ h,
      Big.mono hO (by have := Num.add_two_le_C (lh t); omega) (Nat.le_succ m), trivial⟩
  exact ⟨q, hq, hqc, hqp, l, fun t ht hlt hT d hd ↦
    ((h t ht hlt).2 hT).2 d hd α (ZFSet.mem_singleton.mpr rfl)⟩

/-- Every condition contains one in which almost no label at places in `T` is shown by a given
real. -/
theorem IsCond.exists_differs (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V)
    (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J) (hJV : J ∈ V)
    (hz : z ∈ V) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ ∃ l : ℕ, ∀ t ∈ q, l ≤ lh t → zfNat (lh t) ∈ T →
      ∀ d ∈ nums (lab q t), ¬ Shows J D.ν z (zfNat (lh t)) (zfNat d) := by
  have h0 := empty_mem V
  have hs : (∅ : ZFSet.{u}) ⊆ aleph1In M := ZFSet.empty_subset _
  have hf : {x | x ∈ (∅ : ZFSet.{u})}.Finite := by simp
  have hν := hMV D.width_N.mem
  have h1V : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨l, hl⟩ := hp.big_right hs hf 1
  obtain ⟨q, hq, hqc, hqp, -, h⟩ := hp.exists_thin (n₀ := 0)
    (𝓗 := fun t O ↦ ∀ n ∈ T, n = dom t → ∀ d ∈ O, ¬ Shows J D.ν z n d) hv hMV hT hY hpV
    h0 hs hf (by unfold Shows; zfdef) hl
    (fun t ht _ hnT O _ _ hO ↦ ⟨O, fun _ h ↦ h, hO, fun n hn he ↦
      (hnT (dom_eq (hp.tree.seq ht) ▸ he ▸ hn)).elim⟩)
    fun t ht _ _ m _ O hO hOp hb ↦ by
      have hlt {d : ℕ} (hd : zfNat d ∈ O) : d < Num.N (lh t) := lt_of_lab hp.sub ht (hOp hd)
      obtain ⟨O', hO', hb', hd⟩ := Big.remove
        (A := {d | d < Num.N (lh t) ∧ Shows J D.ν z (zfNat (lh t)) (zfNat d)}) hb
        (by have := Num.add_two_le_C (lh t); omega) (Num.two_mul_m_lt_P _)
        fun d hd d' hd' ↦ shows_unique hJ D.width_N hd.1 hd.2 hd'.2
      refine ⟨ZFSet.sep (fun x ↦ ∃ d ∈ O', x = zfNat d) O, ZFSet.sep_subset, ?_,
        fun n _ hn x hx ↦ ?_⟩
      · have he : nums (ZFSet.sep (fun x ↦ ∃ d ∈ O', x = zfNat d) O) = O' := Set.ext fun d ↦ ?_
        · rw [he]
          exact hb'
        refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨hO' h, d, h, rfl⟩⟩
        rintro ⟨-, d', hd', he⟩
        exact zfNat_injective he ▸ hd'
      · obtain ⟨hxO, d, hdO, rfl⟩ := ZFSet.mem_sep.mp hx
        rw [hn, dom_eq (hp.tree.seq ht)]
        exact fun hsh ↦ hd d hdO ⟨hlt hxO, hsh⟩
  exact ⟨q, hq, hqc, hqp, l, fun t ht hlt htT d hd ↦
    (h t ht hlt).1 _ htT (dom_eq (hqc.tree.seq ht)).symm _ hd⟩

/-- All nodes of `p` whose length is more than `n` take the value `i` at `n`. -/
def Decides (p n i : ZFSet.{u}) : Prop := ∀ s ∈ p, n ∈ dom s → ZFSet.pair n i ∈ s

/-- Every condition contains one which decides the label at a place. -/
theorem IsCond.exists_decides (hp : D.IsCond T Y p) (hpV : p ∈ V) (n : ℕ) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ ∃ i ∈ ZFSet.omega.{u}, Decides q (zfNat n) i := by
  have ht := hp.tree
  obtain ⟨s, hs, -, hl⟩ := ht.exists_above ht.ne (n := n + 1) (by rw [lh_empty]; omega)
  have hs' := ht.seq hs
  have hns : zfNat.{u} n ∈ dom s := by
    rw [dom_eq hs', hl]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
  obtain ⟨i, hi⟩ := mem_dom.mp hns
  refine ⟨cone p s, cone_mem hpV (trans hpV hs), hp.isCond_cone hs, cone_sub, i, ?_,
    fun t ht hnt ↦ ?_⟩
  · exact apply_eq_of_mem (finSeqs_isFunction hs') hi ▸ finSeqs_apply_mem_omega hs' hns
  · obtain ⟨ht, h | h⟩ := mem_cone.mp ht
    · obtain ⟨j, hj⟩ := mem_dom.mp hnt
      exact (finSeqs_isFunction hs').2 _ _ _ hi (h hj) ▸ hj
    · exact h hi

/-! ### The generic sequence of labels -/

/-- The label at `n` is decided to be `i` by the filter. -/
def IsLabel (G : Set ZFSet.{u}) (n i : ZFSet.{u}) : Prop := ∃ p ∈ G, Decides p n i

section Generic

variable {G : Set ZFSet.{u}} (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hv : D.Valid V)
  (hG : IsGeneric (D.poset hMV hT hY) G)

include hv hG

private theorem cond_of_mem (hp : p ∈ G) : p ∈ V ∧ D.IsCond T Y p :=
  (mem_conds_of_valid hMV hv).mp (hG.subset hp)

/-- Conditions with a definable property which are dense belong to the filter. -/
private theorem exists_mem {Q : ZFSet.{u} → Prop} (hQ : Definable1 V Q)
    (h : ∀ p ∈ V, D.IsCond T Y p → ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ Q q) : ∃ q ∈ G, Q q := by
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun p hp _ ↦ by
    obtain ⟨hpV, hpc⟩ := (mem_conds_of_valid hMV hv).mp hp
    obtain ⟨q, hq, hqc, hqp, h⟩ := h p hpV hpc
    have hqP := (mem_conds_of_valid hMV hv).mpr ⟨hq, hqc⟩
    exact ⟨q, hqP, (poset_le hMV hT hY).mpr ⟨hqP, hp, hqp⟩, h⟩
  exact ⟨q, hq, h⟩

/-- Labels which are decided occur in all conditions in the filter. -/
theorem IsLabel.exists_node {n : ℕ} (h : IsLabel G (zfNat n) i) (hq : q ∈ G) :
    ∃ t ∈ q, lh t = n ∧ ∃ d ∈ nums (lab q t), i = zfNat d := by
  obtain ⟨p, hp, h⟩ := h
  obtain ⟨w, hw, h₁, h₂⟩ := hG.directed hp hq
  have h₁ := ((poset_le hMV hT hY).mp h₁).2.2
  have h₂ := ((poset_le hMV hT hY).mp h₂).2.2
  have ht := (cond_of_mem hMV hT hY hv hG hw).2.tree
  obtain ⟨s, hs, -, hl⟩ := ht.exists_above ht.ne (n := n + 1) (by rw [lh_empty]; omega)
  obtain ⟨t, htS, d, rfl, hl'⟩ := exists_last (ht.seq hs) (by omega)
  have htn : lh t = n := by omega
  have hd : ZFSet.pair (zfNat n) (zfNat d) ∈ snoc t (zfNat d) :=
    mem_snoc.mpr (.inl (by rw [dom_eq htS, htn]))
  have hi := h _ (h₁ hs) (mem_dom.mpr ⟨_, hd⟩)
  have hqt := (cond_of_mem hMV hT hY hv hG hq).2.tree
  exact ⟨t, hqt.down _ (h₂ hs) t htS (subset_snoc _ _), htn, d, mem_nums_lab.mpr (h₂ hs),
    (finSeqs_isFunction (ht.seq hs)).2 _ _ _ hi hd⟩

/-- There is a label at each place. -/
theorem exists_isLabel (n : ℕ) : ∃ i < Num.N n, IsLabel G (zfNat n) (zfNat i) := by
  have hn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨q, hq, i, -, h⟩ := exists_mem hMV hT hY hv hG
    (Q := fun q ↦ ∃ i ∈ ZFSet.omega.{u}, Decides q (zfNat n) i) (by unfold Decides; zfdef)
    fun p hpV hp ↦ hp.exists_decides hpV n
  have hl : IsLabel G (zfNat n) i := ⟨q, hq, h⟩
  obtain ⟨t, ht, hlt, d, hd, rfl⟩ := hl.exists_node hMV hT hY hv hG hq
  exact ⟨d, hlt ▸ lt_of_lab (cond_of_mem hMV hT hY hv hG hq).2.sub ht hd, hl⟩

/-- Almost all labels at places in `T` are right for each function. -/
theorem eventually_right (hα : α ∈ aleph1In M) : ∀ᶠ j : ℕ in Filter.atTop, zfNat j ∈ T →
    ∀ d : ℕ, IsLabel G (zfNat j) (zfNat d) → D.Right Y α j d := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := hMV D.E_mem
  have hαV := hMV (trans aleph1In_mem hα)
  obtain ⟨q, hq, l, hl, h⟩ := exists_mem hMV hT hY hv hG
    (Q := fun q ↦ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ q, ∀ n ∈ T, n = dom t → l ⊆ n →
      ∀ d ∈ ZFSet.omega.{u}, snoc t d ∈ q →
        (ZFSet.pair (ZFSet.pair α n) d ∈ D.E ↔ α ∈ Y))
    (by
      zfdef [definable_snoc]
      exact snoc_mem_model) fun p hpV hp ↦ by
      obtain ⟨q, hq, hqc, hqp, l, h⟩ := hp.exists_right hv hMV hT hY hpV hα
      refine ⟨q, hq, hqc, hqp, _, zfNat_mem_omega l, fun t ht n hn he hln d hd hdq ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      rw [dom_eq (hqc.tree.seq ht)] at he
      subst he
      exact h t ht (zfNat_subset_iff.mp hln) hn d (mem_nums_lab.mpr hdq)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  refine Filter.eventually_atTop.mpr ⟨l, fun j hj hjT d hd ↦ ?_⟩
  obtain ⟨t, ht, rfl, d', hd', he⟩ := hd.exists_node hMV hT hY hv hG hq
  obtain rfl := zfNat_injective he
  exact h t ht _ hjT (dom_eq ((cond_of_mem hMV hT hY hv hG hq).2.tree.seq ht)).symm
    (zfNat_subset_iff.mpr hj) _ (zfNat_mem_omega d) (mem_nums_lab.mp hd')

/-- Almost no label at places in `T` is shown by a given real of the first model. -/
theorem exists_not_shows (hJ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega J)
    (hJV : J ∈ V) (hz : z ∈ V) : ∃ l : ℕ, ∀ j ≥ l, zfNat j ∈ T →
      ∀ i, IsLabel G (zfNat j) i → ¬ Shows J D.ν z (zfNat j) i := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hν := hMV D.width_N.mem
  have h1V : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨q, hq, l, hl, h⟩ := exists_mem hMV hT hY hv hG
    (Q := fun q ↦ ∃ l ∈ ZFSet.omega.{u}, ∀ t ∈ q, ∀ n ∈ T, n = dom t → l ⊆ n →
      ∀ d ∈ ZFSet.omega.{u}, snoc t d ∈ q → ¬ Shows J D.ν z n d)
    (by
      unfold Shows
      zfdef [definable_snoc]
      exact snoc_mem_model) fun p hpV hp ↦ by
      obtain ⟨q, hq, hqc, hqp, l, h⟩ := hp.exists_differs hv hMV hT hY hpV hJ hJV hz
      refine ⟨q, hq, hqc, hqp, _, zfNat_mem_omega l, fun t ht n hn he hln d hd hdq ↦ ?_⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      rw [dom_eq (hqc.tree.seq ht)] at he
      subst he
      exact h t ht (zfNat_subset_iff.mp hln) hn d (mem_nums_lab.mpr hdq)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  refine ⟨l, fun j hj hjT i hi ↦ ?_⟩
  obtain ⟨t, ht, rfl, d, hd, rfl⟩ := hi.exists_node hMV hT hY hv hG hq
  exact h t ht _ hjT (dom_eq ((cond_of_mem hMV hT hY hv hG hq).2.tree.seq ht)).symm
    (zfNat_subset_iff.mpr hj) _ (zfNat_mem_omega d) (mem_nums_lab.mp hd)

end Generic

/-! ### The extension -/

/-- The sequence of labels belongs to the extension. -/
private theorem exists_labels (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (D.poset hMN hT hY) G) :
    ∃ g ∈ (N.extend _ hG).carrier, ∀ n i, ZFSet.pair n i ∈ g ↔
      n ∈ ZFSet.omega.{u} ∧ i ∈ ZFSet.omega.{u} ∧ IsLabel G n i := by
  let H := genericSet (D.poset hMN hT hY) G
  have hH : H ∈ (N.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hHi {p} : p ∈ H ↔ p ∈ G := mem_genericSet hG.subset
  have hω : ZFSet.omega.{u} ∈ (N.extend _ hG).carrier := omega_mem
  refine ⟨ZFSet.pairSep (fun n i ↦ ∃ p ∈ H, Decides p n i) ZFSet.omega ZFSet.omega,
    pairSep_mem (by unfold Decides; zfdef) hω hω, fun n i ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨_, h₁, _, h₂, he, p, hp, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, p, hHi.mp hp, h⟩
  · exact fun ⟨h₁, h₂, p, hp, h⟩ ↦
      ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, p, hHi.mpr hp, h⟩

/-- **Splitting.** The generic filter gives a set which along `T` splits the graphs of the functions
according to `Y`. -/
theorem poset_splits (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier)
    (hv : D.Valid N.carrier) (hTi : IsInfiniteSubOmega T) (G : Set ZFSet.{u})
    (hG : IsGeneric (D.poset hMN hT hY) G) :
    ∃ Δ ∈ (N.extend _ hG).carrier, SplitsAlong T (aleph1In M) D.x Δ Y := by
  obtain ⟨g, hg, hgi⟩ := exists_labels N hMN hT hY hG
  have hsub : M ⊆ (N.extend _ hG).carrier := hMN.trans (subset_genericExtension _ hG.one_mem)
  have hω : ZFSet.omega.{u} ∈ (N.extend _ hG).carrier := omega_mem
  have hE := hsub D.E_mem
  have hx := hsub D.family.mem
  have h1 := hsub (aleph1In_mem (M := M))
  refine ⟨ZFSet.pairSep (fun j a ↦ ∃ l ∈ aleph1In M, ZFSet.pair l (ZFSet.pair j a) ∈ D.x ∧
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair j i ∈ g ∧ ZFSet.pair (ZFSet.pair l j) i ∈ D.E)
      ZFSet.omega ZFSet.omega, pairSep_mem (by zfdef) hω hω, hTi, fun α hα ↦ ?_⟩
  refine (eventually_right hMN hT hY hv hG hα).mono fun j hj hjT a ha ↦ ?_
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, l, hl, hla, i, hi, hji, hiE⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine (hj hjT i ((hgi _ _).mp hji).2.2).mp ((D.mem_E _ _ _).mpr ?_)
    obtain ⟨b, hb, hbN, hr⟩ := (D.mem_E _ _ _).mp hiE
    have he : a = zfNat b := ((pair_mem_x hl).mp hla).trans ((pair_mem_x hl).mp hb).symm
    exact ⟨b, he ▸ ha, hbN, hr⟩
  · intro h
    obtain ⟨i, -, hi⟩ := exists_isLabel hMN hT hY hv hG j
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, a, (pair_mem_x hα).mp ha ▸
      zfNat_mem_omega _, rfl, α, hα, ha, _, zfNat_mem_omega i,
        (hgi _ _).mpr ⟨zfNat_mem_omega j, zfNat_mem_omega i, hi⟩, (hj hjT i hi).mpr h⟩

/-- **The reals of the first model become meagre.** -/
theorem poset_meagre (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier)
    (hv : D.Valid N.carrier) (hTi : IsInfiniteSubOmega T) :
    MakesMeagre N (D.poset hMN hT hY) := by
  intro G hG
  obtain ⟨g, hg, hgi⟩ := exists_labels N hMN hT hY hG
  obtain ⟨J, hJN, hJ⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hν : Width (N.extend _ hG).carrier Num.N D.ν :=
    ⟨hsub (hMN D.width_N.mem), D.width_N.func, D.width_N.val⟩
  obtain ⟨ℱ, hℱ, hc, hn, h⟩ := exists_meagre_of_bounded hJ (hsub hJN) hν hTi (hsub hT) hg fun n ↦ by
    obtain ⟨i, hi, h⟩ := exists_isLabel hMN hT hY hv hG n
    exact ⟨i, hi, (hgi _ _).mpr ⟨zfNat_mem_omega n, zfNat_mem_omega i, h⟩⟩
  refine ⟨ℱ, hℱ, hc, hn, fun z hz ↦ ?_⟩
  obtain ⟨hzN, hzf⟩ := mem_cantorRealsIn.mp hz
  obtain ⟨l, hl⟩ := exists_not_shows hMN hT hY hv hG hJ hJN hzN
  refine h z (isFunction_of_isFunc hzf) ⟨_, zfNat_mem_omega l, fun n hn hln i _ hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hTi.1 hn)
  exact hl n (zfNat_subset_iff.mp hln) hn i ((hgi _ _).mp hi).2.2

end Params

end TopologyByExample.Forcing.CreatureQSet
