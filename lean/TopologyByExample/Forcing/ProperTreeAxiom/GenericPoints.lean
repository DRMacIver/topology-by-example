/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.ProperTreeAxiom.SettlePoints
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
import TopologyByExample.Forcing.CompactPoints.ClosedTower
import TopologyByExample.Forcing.Model.DependentChoice
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Points which meet countably many requirements in the first extension

Let `G` be a generic filter for the poset of countable sets of points with `z` in their closures,
and let `W` be a Souslin tree. A set `Y` of pairs of a point and a node in the extension is itself
a requirement: a point meets it if each pair in `Y` with this point has a longer node at which a
condition in `G` is in the closure of a countable set of points of `Y`.

* `Meets`: the requirement.
* `TreeGround.exists_meets`: some condition `q` in `G` has the property that each condition below
  `q` has a stronger one such that all points in its closure meet `Y`.
* `TreeGround.exists_common_point`: countably many requirements, and countably many members of `G`,
  have a common point.
* `TreeGround.exists_nbhds`: neighbourhoods of points outside the closures of members of `G`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints TreePoset FarRelationRows

/-- The point `i` meets the requirement `Y`: for each pair of `i` and a node in `Y` there is a
longer node such that a condition in `H` is in the closure of a countable set of points of `Y`. -/
@[expose] def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z W H Y i : ZFSet.{u}) : Prop :=
  ∀ t ∈ W, ZFSet.pair i t ∈ Y → ∃ t' ∈ W, t ⊆ t' ∧ ∃ c ∈ closers V I R k z, ∃ q ∈ H,
    CloserLe V R k q c ∧ ∀ y ∈ c, ∃ s ∈ W, s ⊆ t' ∧ ZFSet.pair y s ∈ Y

/-- The point `j` contains a set which is far from `X`. -/
@[expose] def OffPt (V : Set ZFSet.{u}) [TransitiveModel V] (R k X j : ZFSet.{u}) : Prop :=
  ∃ E ∈ realsIn V, Far R X E ∧ In k j E

namespace TreeGround

variable {M : CTM.{u}} {I R k z W Y H : ZFSet.{u}} (S : TreeGround M.carrier I R k z W)
  {G : Set ZFSet.{u}} (hG : IsGeneric (descend S.fam S.mem S.ultra) G)

include S

omit S in
/-- Closures are definable in larger models. -/
theorem definable_adh_of_subset {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M.carrier ⊆ N)
    (hR : R ∈ M.carrier) (hk : k ∈ M.carrier) :
    Definable2 N fun c ξ ↦ Adh M.carrier R k c (In k ξ) := by
  have h1 := hMN hR
  have h2 := hMN hk
  have h3 := hMN (realsIn_mem (V := M.carrier))
  unfold Adh In Far
  zfdef

omit S in
theorem definable_clLe_of_subset {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M.carrier ⊆ N)
    (hR : R ∈ M.carrier) (hk : k ∈ M.carrier) : Definable2 N (CloserLe M.carrier R k) :=
  .ball' (.var 0) ((definable_adh_of_subset hMN hR hk).app (.var 2) (.var 0))

theorem definable_meets {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M.carrier ⊆ N)
    (hH : H ∈ N) : Definable2 N (Meets M.carrier I R k z W H) := by
  have h1 := hMN S.conds_in
  have h2 := hMN S.tree_mem
  have h3 := definable_clLe_of_subset hMN S.fam.rel_mem S.fam.filt_mem
  unfold Meets
  zfdef [h3]

include hG in
/-- **Requirements given by sets of pairs.** -/
theorem exists_meets (hY : Y ∈ (M.extend _ hG).carrier) (hH : ∀ q, q ∈ H ↔ q ∈ G) :
    ∃ q ∈ G, ∀ b ∈ closers M.carrier I R k z, CloserLe M.carrier R k b q →
      ∃ a ∈ closers M.carrier I R k z, CloserLe M.carrier R k a b ∧
        ∀ i ∈ I, Adh M.carrier R k a (In k i) → Meets M.carrier I R k z W H Y i := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hX := S.conds_in
  have hW := S.tree_mem
  have hL := S.fam.definable_condLe
  have hle {p q : ZFSet.{u}} (hp : p ∈ closers M.carrier I R k z)
      (hq : q ∈ closers M.carrier I R k z) (h : CloserLe M.carrier R k p q) :
      (descend S.fam S.mem S.ultra).Le p q :=
    (descend_le _ _ _).mpr ⟨hp, hq, h⟩
  have hGc {q : ZFSet.{u}} (hq : q ∈ G) : q ∈ closers M.carrier I R k z := hG.subset hq
  have hIN := hsub S.fam.idx_mem
  have hWN := hsub hW
  -- the closure of `Y` under longer nodes
  let Y' := ZFSet.sep (fun x ↦ ∃ y ∈ I, ∃ t ∈ W, x = ZFSet.pair y t ∧ ∃ s ∈ W, s ⊆ t ∧
    ZFSet.pair y s ∈ Y) (ZFSet.prod I W)
  have hY' : Y' ∈ N := by
    have hY : Y ∈ N := hY
    exact sep_mem_of_definable (by zfdef) (prod_mem hIN hWN)
  have hYi {y t : ZFSet.{u}} (hy : y ∈ I) (ht : t ∈ W) : ZFSet.pair y t ∈ Y' ↔
      ∃ s ∈ W, s ⊆ t ∧ ZFSet.pair y s ∈ Y := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ht⟩, y, hy, t, ht, rfl,
      h⟩⟩
    rintro ⟨-, y', -, t', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨E, hE, hEm, hEY⟩ := exists_decisions M _ hG hY' (prod_mem S.fam.idx_mem hW)
  let Φ (q y t : ZFSet.{u}) := ∃ s ∈ W, s ⊆ t ∧ ZFSet.pair q (ZFSet.pair y s) ∈ E
  have hΦ : NodeRel M.carrier I R k z W Φ :=
    { definable := .bex' (.const hW) (.and (.subset' (.var 0) (.var 3))
        (.mem' (.pair (.var 1) (.pair (.var 2) (.var 0))) (.const hE)))
      left := fun q hq q' hq' h y _ t _ ⟨s, hs, hst, hE⟩ ↦
        ⟨s, hs, hst, hEm _ _ _ (hle hq' hq h) hE⟩
      right := fun q _ y _ s _ t _ hst ⟨r, hr, hrs, hE⟩ ↦
        ⟨r, hr, fun _ h ↦ hst (hrs h), hE⟩ }
  have hΦY {q y t : ZFSet.{u}} (hq : q ∈ G) (hy : y ∈ I) (ht : t ∈ W) (h : Φ q y t) :
      ∃ s ∈ W, s ⊆ t ∧ ZFSet.pair y s ∈ Y := by
    obtain ⟨s, hs, hst, h⟩ := h
    obtain ⟨r, hr, hrs, h⟩ := (hYi hy hs).mp
      ((hEY _ (ZFSet.pair_mem_prod.mpr ⟨hy, hs⟩)).mpr ⟨q, hq, h⟩)
    exact ⟨r, hr, fun _ h ↦ hst (hrs h), h⟩
  have hgood := S.definable_isGood hΦ
  have hmiss := S.definable_misses hΦ
  -- the condition `q'` and the set `a` settle the relation at densely many nodes
  let A (q' a : ZFSet.{u}) := ∀ t ∈ W, ∃ s ∈ W, t ⊆ s ∧
    (IsGood M.carrier I R k z Φ q' s ∨ Misses M.carrier I R k z W Φ q' a s)
  have hA : Definable2 M.carrier A := .ball' (.const hW) (.bex' (.const hW)
    (.and (.subset' (.var 1) (.var 0)) (.or (hgood.app (.var 2) (.var 0))
      (hmiss.app (.var 2) (.var 3) (.var 0)))))
  let D := ZFSet.sep (fun q ↦ ∀ q₁ ∈ closers M.carrier I R k z, CloserLe M.carrier R k q₁ q →
    ∀ b ∈ closers M.carrier I R k z, CloserLe M.carrier R k b q →
      ∃ q' ∈ closers M.carrier I R k z, CloserLe M.carrier R k q' q₁ ∧
        ∃ a ∈ closers M.carrier I R k z, CloserLe M.carrier R k a b ∧ A q' a)
    (closers M.carrier I R k z)
  have hD : D ∈ M.carrier := by
    refine sep_mem_of_definable ?_ hX
    exact .ball' (.const hX) (.imp (hL.app (.var 0) (.var 1)) (.ball' (.const hX)
      (.imp (hL.app (.var 0) (.var 2)) (.bex' (.const hX) (.and (hL.app (.var 0) (.var 2))
        (.bex' (.const hX) (.and (hL.app (.var 0) (.var 2)) (hA.app (.var 1) (.var 0)))))))))
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hD fun p hp ↦ by
    obtain ⟨q, hq, hqp, h⟩ := S.exists_settled hΦ hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hle hq hp hqp⟩
  obtain ⟨hq, hqs⟩ := ZFSet.mem_sep.mp hqD
  refine ⟨q, hqG, fun b hb hbq ↦ ?_⟩
  have hbM := TransitiveModel.trans hX hb
  let D' := ZFSet.sep (fun q' ↦
    ∃ a ∈ closers M.carrier I R k z, CloserLe M.carrier R k a b ∧ A q' a)
    (closers M.carrier I R k z)
  have hD'd : Definable1 M.carrier fun q' ↦
      ∃ a ∈ closers M.carrier I R k z, CloserLe M.carrier R k a b ∧ A q' a :=
    .bex' (.const hX) (.and (hL.app (.var 0) (.const hbM)) (hA.app (.var 1) (.var 0)))
  obtain ⟨q', hq'G, hq'D, -⟩ := hG.meets_denseBelow hqG (sep_mem_of_definable hD'd hX)
    fun p _ hpq ↦ by
      obtain ⟨hp, -, hpq⟩ := (descend_le _ _ _).mp hpq
      obtain ⟨q', hq', hqp, h⟩ := hqs p hp hpq b hb hbq
      exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', h⟩, hle hq' hp hqp⟩
  obtain ⟨hq', a, ha, hab, haA⟩ := ZFSet.mem_sep.mp hq'D
  refine ⟨a, ha, hab, fun i hi hia t ht hit ↦ ?_⟩
  obtain ⟨p, hp, hpE⟩ := (hEY _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).mp
    ((hYi hi ht).mpr ⟨t, ht, fun _ h ↦ h, hit⟩)
  obtain ⟨s, hs, hts, h | h⟩ := haA t ht
  · obtain ⟨c, hc, hqc, hcΦ⟩ := h
    exact ⟨s, hs, hts, c, hc, q', (hH q').mpr hq'G, hqc, fun y hy ↦
      hΦY hq'G (S.sub hc hy) hs (hcΦ y hy)⟩
  · obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq'G
    exact (h r (hGc hr) ((descend_le _ _ _).mp hrq).2.2 s hs (fun _ h ↦ h) i hi hia
      ⟨t, ht, hts, hEm _ _ _ hrp hpE⟩).elim

include hG in
/-- **Common points.** Countably many members of the generic filter and countably many sets of pairs
have a common point. -/
theorem exists_common_point (hH : ∀ q, q ∈ H ↔ q ∈ G) (hHN : H ∈ (M.extend _ hG).carrier)
    {c e : ZFSet.{u}} (hc : c ∈ (M.extend _ hG).carrier) (hcH : c ⊆ H)
    (hcc : IsCountableIn (M.extend _ hG).carrier c) (he : e ∈ (M.extend _ hG).carrier)
    (hec : IsCountableIn (M.extend _ hG).carrier e) :
    ∃ i ∈ I, (∀ b ∈ c, Adh M.carrier R k b (In k i)) ∧
      ∀ Y ∈ e, Meets M.carrier I R k z W H Y i := by
  let N := (M.extend _ hG).carrier
  let X := closers M.carrier I R k z
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hQ := descend_isCountablyClosed S.fam S.mem S.ultra S.noFree
  have hω : ZFSet.omega ∈ N := omega_mem
  have hXN : X ∈ N := hsub S.conds_in
  have hIN : I ∈ N := hsub S.fam.idx_mem
  have had : Definable2 N _ := definable_adh_of_subset hsub S.fam.rel_mem S.fam.filt_mem
  have hL : Definable2 N _ := definable_clLe_of_subset hsub S.fam.rel_mem S.fam.filt_mem
  have hmt : Definable2 N _ := S.definable_meets hsub hHN
  have hHX : H ⊆ X := fun q hq ↦ hG.subset ((hH q).mp hq)
  obtain ⟨p₀, hp₀⟩ : ∃ p, p ∈ G := ⟨_, hG.one_mem⟩
  have hp₀H := (hH p₀).mpr hp₀
  -- a condition below countably many members of the filter
  have hlow {d : ZFSet.{u}} (hd : d ∈ N) (hdH : d ⊆ H) (hdc : IsCountableIn N d) :
      ∃ q ∈ G, ∀ b ∈ d, CloserLe M.carrier R k q b := by
    by_cases hne : ∃ b, b ∈ d
    swap
    · exact ⟨p₀, hp₀, fun b hb ↦ (hne ⟨b, hb⟩).elim⟩
    obtain ⟨b₀, hb₀⟩ := hne
    obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hd hω hb₀ hdc
    obtain ⟨q, hq, h⟩ := closed_exists_lower_generic hQ hG omega_mem_aleph1In hf
      ⟨fun x hx ↦ by
        obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hx)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hHX (hdH hb)⟩, hff.2⟩ fun n hn ↦
          (hH _).mp (hdH (apply_mem_codomain hff hn))
    refine ⟨q, hq, fun b hb ↦ ?_⟩
    obtain ⟨n, hn, hnb⟩ := hfs b hb
    exact apply_eq_of_mem (isFunction_of_isFunc hff) hnb ▸ ((descend_le _ _ _).mp (h n hn)).2.2
  -- the conditions given by the sets of pairs
  let P (Y q : ZFSet.{u}) := q ∈ H ∧ ∀ b ∈ X, CloserLe M.carrier R k b q →
    ∃ a ∈ X, CloserLe M.carrier R k a b ∧
      ∀ i ∈ I, Adh M.carrier R k a (In k i) → Meets M.carrier I R k z W H Y i
  have hP : Definable2 N P := .and (.mem' (.var 1) (.const hHN)) (.ball' (.const hXN)
    (.imp (hL.app (.var 0) (.var 2)) (.bex' (.const hXN) (.and (hL.app (.var 0) (.var 1))
      (.ball' (.const hIN) (.imp (had.app (.var 1) (.var 0)) (hmt.app (.var 3) (.var 0))))))))
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) he hXN hP fun Y hY ↦ by
    obtain ⟨q, hq, h⟩ := S.exists_meets hG (TransitiveModel.trans he hY) hH
    exact ⟨q, hG.subset hq, (hH q).mpr hq, h⟩
  have hgc : IsCountableIn N (ran g) := countable_ran_of_isFunction hg (isFunction_of_isFunc hgf)
    ((dom_eq_of_isFunc hgf).symm ▸ hec)
  obtain ⟨q, hq, hql⟩ := hlow (union_mem hc (ran_mem hg)) (fun b hb ↦ by
    rcases ZFSet.mem_union.mp hb with hb | hb
    · exact hcH hb
    · obtain ⟨Y, hY⟩ := mem_ran.mp hb
      have hYe := (ZFSet.pair_mem_prod.mp (hgf.1 hY)).1
      exact apply_eq_of_mem (isFunction_of_isFunc hgf) hY ▸ (hgs Y hYe).1)
    (isCountableIn_union hc (ran_mem hg) hcc hgc)
  have hqX : q ∈ X := hG.subset hq
  have hqc (b) (hb : b ∈ c) : CloserLe M.carrier R k q b := hql b (ZFSet.mem_union.mpr (.inl hb))
  have hpt {a : ZFSet.{u}} (ha : a ∈ X) : ∃ i ∈ I, i ∈ a := by
    by_contra! hno
    obtain rfl : a = ∅ := (ZFSet.eq_empty _).mpr fun i hi ↦ hno i (S.sub ha hi) hi
    exact S.fam.not_adh_empty S.ultra (S.adh ha)
  by_cases hne : ∃ Y, Y ∈ e
  swap
  · obtain ⟨i, hi, hiq⟩ := hpt hqX
    exact ⟨i, hi, fun b hb ↦ hqc b hb i hiq, fun Y hY ↦ (hne ⟨Y, hY⟩).elim⟩
  obtain ⟨Y₀, hY₀⟩ := hne
  obtain ⟨y, hy, hyf, hys⟩ := hasSurjectionIn_of_hasInjectionIn he hω hY₀ hec
  -- a decreasing sequence of conditions which treats the sets of pairs
  let X' := ZFSet.sep (fun a ↦ CloserLe M.carrier R k a q) X
  have hqN : q ∈ N := TransitiveModel.trans hXN hqX
  have hX'd : Definable1 N fun a ↦ CloserLe M.carrier R k a q := hL.app (.var 0) (.const hqN)
  have hX' : X' ∈ N := sep_mem_of_definable hX'd hXN
  obtain ⟨a, ha, haf, ha0, has⟩ := exists_sequence_of_definable (M := N) hX'
    (ZFSet.mem_sep.mpr ⟨hqX, S.fam.condLe_refl (S.sub hqX)⟩)
    (R := fun n x x' ↦ CloserLe M.carrier R k x' x ∧ ∀ i ∈ I, Adh M.carrier R k x' (In k i) →
      Meets M.carrier I R k z W H (apply y n) i)
    (.and (hL.app (.var 2) (.var 1)) (.ball' (.const hIN) (.imp (had.app (.var 3) (.var 0))
      (hmt.app (.apply (.const hy) (.var 1)) (.var 0))))) fun n hn x hx ↦ by
        obtain ⟨hx, hxq⟩ := ZFSet.mem_sep.mp hx
        have hYe := apply_mem_codomain hyf hn
        have hgr : apply g (apply y n) ∈ ran g := mem_ran.mpr ⟨_, pair_apply_mem
          (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hYe)⟩
        obtain ⟨x', hx', hxx, h⟩ := (hgs _ hYe).2 x hx
          (S.le_trans hqX hxq (hql _ (ZFSet.mem_union.mpr (.inr hgr))))
        exact ⟨x', ZFSet.mem_sep.mpr ⟨hx', S.le_trans hx hxx hxq⟩, hxx, h⟩
  have hafX : ZFSet.IsFunc ZFSet.omega X a := ⟨fun x hx ↦ by
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hx)
    have hb : b ∈ X' := hb
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hb⟩, haf.2⟩
  have haM := SymmetricSystems.closed_func_mem M hQ hG omega_mem_aleph1In S.conds_in ha hafX
  have ham (n : ℕ) : apply a (zfNat n) ∈ X := apply_mem_codomain hafX (zfNat_mem_omega n)
  obtain ⟨x, hx, hxa⟩ := S.closedOrder.lower_omega haM hafX fun m n hmn ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact S.fam.condLe_refl (S.sub (ham m))
    | succ n _ ih => exact S.le_trans (ham n) (has _ (zfNat_mem_omega n)).1 ih
  obtain ⟨i, hi, hix⟩ := hpt hx
  refine ⟨i, hi, fun b hb ↦ ?_, fun Y hY ↦ ?_⟩
  · have h := hxa 0 i hix
    rw [show zfNat.{u} 0 = ∅ from rfl, ha0] at h
    exact S.fam.adh_trans (S.sub hqX) (hqc b hb) h
  · obtain ⟨n, hn, hnY⟩ := hys Y hY
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact apply_eq_of_mem (isFunction_of_isFunc hyf) hnY ▸
      (has _ (zfNat_mem_omega n)).2 i hi (hxa (n + 1) i hix)

include hG in
/-- **Neighbourhoods.** If no point has the same place as `z`, then there are functions `X`, `B` and
`C` in the extension such that the point `j` is off `X j`, the complement of `X j` is far from
`C j`, and all points in the closure of the member `B j` of the generic filter contain `C j`. -/
theorem exists_nbhds (hz : ∀ j ∈ I, ∃ A ∈ realsIn M.carrier, ∃ a ∈ realsIn M.carrier,
      Far R A a ∧ In k j A ∧ a ∈ z) (hH : ∀ q, q ∈ H ↔ q ∈ G)
    (hHN : H ∈ (M.extend _ hG).carrier) :
    ∃ X ∈ (M.extend _ hG).carrier, ∃ B ∈ (M.extend _ hG).carrier, ∃ C ∈ (M.extend _ hG).carrier,
      ZFSet.IsFunc I (realsIn M.carrier) X ∧ ZFSet.IsFunc I H B ∧
        ZFSet.IsFunc I (realsIn M.carrier) C ∧ ∀ j ∈ I, OffPt M.carrier R k (apply X j) j ∧
          Far R (co (apply X j)) (apply C j) ∧
            ∀ i ∈ I, Adh M.carrier R k (apply B j) (In k i) → In k i (apply C j) := by
  let N := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hr := realsIn_mem (V := M.carrier)
  have hI := S.fam.idx_mem
  have hR := S.fam.rel_mem
  have hk := S.fam.filt_mem
  have hdef {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) :
      Definable2 V fun j p ↦ OffPt M.carrier R k (fst (snd p)) j ∧
        Far R (co (fst (snd p))) (snd (snd p)) ∧
          ∀ i ∈ I, Adh M.carrier R k (fst p) (In k i) → In k i (snd (snd p)) := by
    have hrV := hV hr
    have hfsp : DefTerm V fun ρ ↦ fst (snd (ρ 1)) := defTerm_fst (defTerm_snd (.var 1))
    have hssp : DefTerm V fun ρ ↦ snd (snd (ρ 1)) := defTerm_snd (defTerm_snd (.var 1))
    refine .and (.bex' (.const hrV) (.and (.mem' (.pair hfsp.shift (.var 0)) (.const (hV hR)))
      (.mem' (.pair (.var 1) (.var 0)) (.const (hV hk))))) (.and
        (.mem' (.pair (defTerm_co hfsp) hssp) (.const (hV hR))) (.ball' (.const (hV hI)) (.imp
          ((definable_adh_of_subset hV hR hk).app (defTerm_fst (.var 2)) (.var 0))
            (.mem' (.pair (.var 0) hssp.shift) (.const (hV hk))))))
  have hprod := prod_mem hr hr
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N) (hsub hI)
    (prod_mem hHN (hsub hprod)) (hdef hsub) fun j hj ↦ by
      have hjM := TransitiveModel.trans hI hj
      let D := ZFSet.sep (fun q ↦ ∃ p ∈ ZFSet.prod (realsIn M.carrier) (realsIn M.carrier),
        OffPt M.carrier R k (fst p) j ∧ Far R (co (fst p)) (snd p) ∧
          ∀ i ∈ I, Adh M.carrier R k q (In k i) → In k i (snd p)) (closers M.carrier I R k z)
      have hDd : Definable1 M.carrier fun q ↦
        ∃ p ∈ ZFSet.prod (realsIn M.carrier) (realsIn M.carrier),
          OffPt M.carrier R k (fst p) j ∧ Far R (co (fst p)) (snd p) ∧
            ∀ i ∈ I, Adh M.carrier R k q (In k i) → In k i (snd p) := by
        refine .bex' (.const hprod) ((((hdef fun _ h ↦ h).app (.const hjM)
          (.pair (.var 1) (.var 0)))).of_iff fun ρ _ ↦ ?_)
        simp only [fst_pair, snd_pair]
      obtain ⟨q, hq, hqD⟩ := hG.meets_dense D (sep_mem_of_definable hDd S.conds_in) fun p hp ↦ by
        obtain ⟨A, hA, a, ha, hfar, hjA, haz⟩ := hz j hj
        obtain ⟨X, hX, h1, h2⟩ := S.fam.between hA ha hfar
        obtain ⟨C, hC, h3, h4⟩ := S.fam.between (co_mem hX) ha h2
        obtain ⟨E, hE, h5, h6⟩ := S.fam.between (co_mem hC) ha h4
        have hEM := TransitiveModel.trans hr hE
        obtain ⟨q, hq, hqp, hqE⟩ := S.fam.exists_below S.noFree S.mem S.ultra hp
          (singleton_mem hEM) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hE)
          (isCountableIn_singleton hEM) fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ⟨a, ha, haz, h6⟩
        refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, ZFSet.pair X C, ZFSet.pair_mem_prod.mpr ⟨hX, hC⟩, ?_⟩,
          (descend_le _ _ _).mpr ⟨hq, hp, hqp⟩⟩
        rw [fst_pair, snd_pair]
        exact ⟨⟨A, hA, S.fam.symm hA hX h1, hjA⟩, h3, fun i hi h ↦
          ((S.fam.isUltra hi).ultra hC).resolve_right
            (hqE i hi h E (ZFSet.mem_singleton.mpr rfl) _ (co_mem hC) h5)⟩
      obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp hqD
      refine ⟨ZFSet.pair q p, ZFSet.pair_mem_prod.mpr ⟨(hH q).mpr hq, hp⟩, ?_⟩
      rwa [fst_pair, snd_pair]
  have hm {j : ZFSet.{u}} (hj : j ∈ I) : fst (apply F j) ∈ H ∧
      fst (snd (apply F j)) ∈ realsIn M.carrier ∧ snd (snd (apply F j)) ∈ realsIn M.carrier := by
    obtain ⟨q, hq, p, hp, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hFf hj)
    obtain ⟨X, hX, C, hC, rfl⟩ := ZFSet.mem_prod.mp hp
    rw [he]
    simp only [fst_pair, snd_pair]
    exact ⟨hq, hX, hC⟩
  have hFt : DefTerm N fun ρ ↦ apply F (ρ 0) := DefTerm.apply (.const hF) (.var 0)
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (M := N) (hsub hI) (hsub hr)
    (P := fun j x ↦ x = fst (snd (apply F j))) (.eq' (.var 1) (defTerm_fst (defTerm_snd hFt)))
    fun j hj ↦ ⟨_, (hm hj).2.1, rfl⟩
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable (M := N) (hsub hI) (hsub hr)
    (P := fun j x ↦ x = snd (snd (apply F j))) (.eq' (.var 1) (defTerm_snd (defTerm_snd hFt)))
    fun j hj ↦ ⟨_, (hm hj).2.2, rfl⟩
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := N) (hsub hI) hHN
    (P := fun j x ↦ x = fst (apply F j)) (.eq' (.var 1) (defTerm_fst hFt))
    fun j hj ↦ ⟨_, (hm hj).1, rfl⟩
  refine ⟨X, hX, B, hB, C, hC, hXf, hBf, hCf, fun j hj ↦ ?_⟩
  rw [hXs j hj, hCs j hj, hBs j hj]
  exact hFs j hj

end TreeGround

end TopologyByExample.FiniteChains
