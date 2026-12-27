/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.TreeGround
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperTreeAxiom.CountableClosure
import TopologyByExample.Forcing.RandomSouslin.Tree
import TopologyByExample.Forcing.Souslin.TreeSize

/-!
# Settling relations between points and nodes of a Souslin tree

Let `R` be a relation of being far without free sequences, with a countably compact family of
points, let `z` be an ultrafilter, and let `W` be a Souslin tree. Let `Φ q y t` be a relation
between conditions `q`, points `y` and nodes `t` which passes to stronger conditions and to longer
nodes. A pair of a condition and a node is good if the condition is in the closure of a countable
set of points related to the pair; it is poor if no countable set below the condition consists of
points related to a stronger pair; it misses a set `a` if no point in the closure of `a` is related
to a stronger pair.

* `TreeGround.exists_good_or_poor`: good or poor pairs are dense.
* `TreeGround.exists_miss`: below a poor pair, each condition `b` has a stronger one which is
  missed by some stronger pair.
* `TreeGround.exists_settled`: the uniform version, for densely many nodes at the same time.

The coordinate in the tree makes the difference to the case of a relation between points and
conditions: `ℵ₁` nodes are treated at the same time by a pseudo-intersection, and countably many
choices are made below a single node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R k z W : ZFSet.{u}}
variable {a b c d q q' q₀ q₁ s t t₀ : ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The condition `q` is in the closure of a countable set of points related to `q` and `t`. -/
@[expose] def IsGood (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (q t : ZFSet.{u}) : Prop :=
  ∃ c ∈ closers V I R k z, CloserLe V R k q c ∧ ∀ y ∈ c, Φ q y t

/-- No condition below `q` consists of points related to one stronger pair. -/
@[expose] def IsPoor (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z W : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (q t : ZFSet.{u}) : Prop :=
  ∀ q' ∈ closers V I R k z, CloserLe V R k q' q → ∀ t' ∈ W, t ⊆ t' →
    ∀ c ∈ closers V I R k z, CloserLe V R k c q → ¬ ∀ y ∈ c, Φ q' y t'

/-- No point in the closure of `a` is related to a stronger pair. -/
@[expose] def Misses (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z W : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (q a t : ZFSet.{u}) : Prop :=
  ∀ q' ∈ closers V I R k z, CloserLe V R k q' q → ∀ t' ∈ W, t ⊆ t' →
    ∀ y ∈ I, Adh V R k a (In k y) → ¬ Φ q' y t'

namespace TreeGround

variable (S : TreeGround V I R k z W) (N : NodeRel V I R k z W Φ)

include S N

theorem definable_isGood : Definable2 V (IsGood V I R k z Φ) := by
  have h1 := S.fam.definable_condLe
  exact .bex' (.const S.conds_in) (.and (h1.app (.var 1) (.var 0))
    (.ball' (.var 0) (N.definable.app (.var 2) (.var 0) (.var 3))))

theorem definable_isPoor : Definable2 V (IsPoor V I R k z W Φ) := by
  have h1 := S.fam.definable_condLe
  exact .ball' (.const S.conds_in) (.imp (h1.app (.var 0) (.var 1)) (.ball' (.const S.tree_mem)
    (.imp (.subset' (.var 3) (.var 0)) (.ball' (.const S.conds_in) (.imp (h1.app (.var 0) (.var 3))
      (.not (.ball' (.var 0) (N.definable.app (.var 3) (.var 0) (.var 2)))))))))

theorem definable_misses : Definable3 V (Misses V I R k z W Φ) := by
  have h1 := S.fam.definable_condLe
  exact .ball' (.const S.conds_in) (.imp (h1.app (.var 0) (.var 1)) (.ball' (.const S.tree_mem)
    (.imp (.subset' (.var 4) (.var 0)) (.ball' (.const S.fam.idx_mem)
      (.imp (S.fam.definable_adh.app (.var 4) (.var 0))
        (.not (N.definable.app (.var 2) (.var 0) (.var 1))))))))

theorem isGood_left (hq : q ∈ closers V I R k z) (hq' : q' ∈ closers V I R k z)
    (h : CloserLe V R k q' q) (ht : t ∈ W) (hg : IsGood V I R k z Φ q t) :
    IsGood V I R k z Φ q' t :=
  let ⟨c, hc, hqc, hy⟩ := hg
  ⟨c, hc, S.le_trans hq h hqc, fun y hyc ↦ N.left q hq q' hq' h y (S.sub hc hyc) t ht (hy y hyc)⟩

theorem isGood_right (hq : q ∈ closers V I R k z) (hs : s ∈ W) (ht : t ∈ W) (hst : s ⊆ t)
    (hg : IsGood V I R k z Φ q s) : IsGood V I R k z Φ q t :=
  let ⟨c, hc, hqc, hy⟩ := hg
  ⟨c, hc, hqc, fun y hyc ↦ N.right q hq y (S.sub hc hyc) s hs t ht hst (hy y hyc)⟩

omit N in
theorem isPoor_left (h : CloserLe V R k q' q) (hq' : q' ∈ closers V I R k z)
    (hp : IsPoor V I R k z W Φ q t) : IsPoor V I R k z W Φ q' t :=
  fun r hr hrq s hs hts c hc hcq ↦
    hp r hr (S.le_trans hq' hrq h) s hs hts c hc (S.le_trans hq' hcq h)

omit S N in
theorem isPoor_right (hst : s ⊆ t) (hp : IsPoor V I R k z W Φ q s) : IsPoor V I R k z W Φ q t :=
  fun r hr hrq u hu htu ↦ hp r hr hrq u hu fun _ h ↦ htu (hst h)

/-! ### Good and poor pairs -/

/-- The conditions which are good or poor with some node are dense. -/
theorem exists_good_or_poor (hq₀ : q₀ ∈ closers V I R k z) (ht₀ : t₀ ∈ W) :
    ∃ q ∈ closers V I R k z, CloserLe V R k q q₀ ∧ ∃ t ∈ W, t₀ ⊆ t ∧
      (IsGood V I R k z Φ q t ∨ IsPoor V I R k z W Φ q t) := by
  by_contra! hno
  have hω := omega_mem (M := V)
  have hI := S.fam.idx_mem
  have hX := S.conds_in
  have hL := S.fam.definable_condLe
  have hO := S.closedOrder
  have ht₀V := TransitiveModel.trans S.tree_mem ht₀
  let H (r x s : ZFSet.{u}) := ∃ c ∈ closers V I R k z, CloserLe V R k c r ∧ ∀ y ∈ c, Φ x y s
  have hH : Definable3 V H := .bex' (.const hX) (.and (hL.app (.var 0) (.var 1))
    (.ball' (.var 0) (N.definable.app (.var 3) (.var 0) (.var 4))))
  have hstep (r : ZFSet.{u}) (hr : r ∈ closers V I R k z) (hrq : CloserLe V R k r q₀) :
      ∃ x ∈ closers V I R k z, CloserLe V R k x r ∧ ∀ t ∈ W, t₀ ⊆ t → ∃ s ∈ W, t ⊆ s ∧ H r x s := by
    refine hO.exists_fusion S.tree_mem S.tree (H := H r)
      (hH.app (.const (TransitiveModel.trans hX hr)) (.var 0) (.var 1))
      (fun x hx y hy hyx t ht ⟨c, hc, hcr, h⟩ ↦ ⟨c, hc, hcr, fun v hv ↦
        N.left x hx y hy hyx v (S.sub hc hv) t ht (h v hv)⟩)
      (fun x hx s hs t ht hst ⟨c, hc, hcr, h⟩ ↦ ⟨c, hc, hcr, fun v hv ↦
        N.right x hx v (S.sub hc hv) s hs t ht hst (h v hv)⟩) hr ht₀ fun x hx hxr t ht htt ↦ ?_
    have h := (hno x hx (S.le_trans hr hxr hrq) t ht htt).2
    unfold IsPoor at h
    push Not at h
    obtain ⟨y, hy, hyx, s, hs, hts, c, hc, hcx, h⟩ := h
    exact ⟨y, hy, hyx, s, hs, hts, c, hc, S.le_trans hx hcx hxr, h⟩
  obtain ⟨f, hf, hff, hf0, hfs, hfl⟩ := hO.exists_iterate
    (R := fun _ r x ↦ ∀ t ∈ W, t₀ ⊆ t → ∃ s ∈ W, t ⊆ s ∧ H r x s)
    (.ball' (.const S.tree_mem) (.imp (.subset' (.const ht₀V) (.var 0))
      (.bex' (.const S.tree_mem) (.and (.subset' (.var 1) (.var 0))
        (hH.app (.var 3) (.var 4) (.var 0)))))) hq₀ fun n _ r hr hrq ↦ hstep r hr hrq
  have hfm (n : ℕ) : apply f (zfNat n) ∈ closers V I R k z :=
    apply_mem_codomain hff (zfNat_mem_omega n)
  have hsucc {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : insert n n ∈ ZFSet.omega :=
    ZFSet.omega_succ hn
  -- one node for all steps
  obtain ⟨t, ht, htt, htH⟩ := exists_node S.tree_mem S.tree hω (hasInjectionIn_refl hω)
    (H := fun n s ↦ H (apply f n) (apply f (insert n n)) s)
    (hH.app (.apply (.const hf) (.var 0)) (.apply (.const hf) (.succ (.var 0))) (.var 1))
    (fun n hn s hs w hw hsw ⟨c, hc, hcr, h⟩ ↦ ⟨c, hc, hcr, fun v hv ↦
      N.right _ (apply_mem_codomain hff (hsucc hn)) v (S.sub hc hv) s hs w hw hsw (h v hv)⟩)
    ht₀ fun n hn ↦ hfs n hn
  have htV := TransitiveModel.trans S.tree_mem ht
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω hX
    (P := fun n c ↦ CloserLe V R k c (apply f n) ∧ ∀ y ∈ c, Φ (apply f (insert n n)) y t)
    (.and (hL.app (.var 1) (.apply (.const hf) (.var 0))) (.ball' (.var 1)
      (N.definable.app (.apply (.const hf) (.succ (.var 1))) (.var 0) (.const htV)))) htH
  have hgm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) := apply_mem_codomain hgf hn
  -- the unions of the final segments
  let U (m y : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, m ⊆ n ∧ y ∈ apply g n
  have hU : Definable2 V U := .bex' (.const hω) (.and (.subset' (.var 1) (.var 0))
    (.mem' (.var 2) (.apply (.const hg) (.var 0))))
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hω hX
    (P := fun m E ↦ ∀ y ∈ I, y ∈ E ↔ U m y)
    (.ball' (.const hI) (.iff (.mem' (.var 0) (.var 2)) (hU.app (.var 1) (.var 0))))
    fun m hm ↦ by
      have hmV := TransitiveModel.trans hω hm
      have hE : ZFSet.sep (U m) I ∈ V := sep_mem_of_definable (hU.app (.const hmV) (.var 0)) hI
      have hd : Definable2 V fun n y ↦ m ⊆ n ∧ y ∈ apply g n :=
        .and (.subset' (.const hmV) (.var 0)) (.mem' (.var 1) (.apply (.const hg) (.var 0)))
      refine ⟨ZFSet.sep (U m) I, (mem_closers hI).mpr ⟨hE, ZFSet.sep_subset,
        CccPrecaliber.isCountableIn_biUnion hω hI (hasInjectionIn_refl hω) hd fun n hn ↦ ?_,
        (S.adh (hgm hm)).mono fun y hy ↦ ZFSet.mem_sep.mpr
          ⟨S.sub (hgm hm) hy, m, hm, fun _ h ↦ h, hy⟩⟩, fun y hy ↦ by
            rw [ZFSet.mem_sep, and_iff_right hy]⟩
      have h := (mem_closers hI).mp (hgm hn)
      have hd' : Definable1 V fun y ↦ m ⊆ n ∧ y ∈ apply g n :=
        hd.app (.const (TransitiveModel.trans hω hn)) (.var 0)
      exact isCountableIn_of_subset (sep_mem_of_definable hd' hI) h.1
          (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2) h.2.2.1
  have hem (n : ℕ) : apply e (zfNat n) ∈ closers V I R k z :=
    apply_mem_codomain hef (zfNat_mem_omega n)
  have heU {n : ℕ} {y : ZFSet.{u}} (hy : y ∈ apply e (zfNat n)) :
      ∃ m ≥ n, y ∈ apply g (zfNat m) := by
    obtain ⟨m, hm, hnm, h⟩ := (hes _ (zfNat_mem_omega n) y (S.sub (hem n) hy)).mp hy
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨m, zfNat_subset_iff.mp hnm, h⟩
  have hel (n : ℕ) : CloserLe V R k (apply e (zfNat n)) (apply f (zfNat n)) := fun y hy ↦ by
    obtain ⟨m, hm, h⟩ := heU hy
    exact S.le_trans (hfm m) (hgs _ (zfNat_mem_omega m)).1 (hfl n m hm) y h
  obtain ⟨q, hq, hqe⟩ := hO.lower_omega he hef fun m n hmn ↦
    S.fam.condLe_of_subset (S.sub (hem m)) fun y hy ↦ by
      obtain ⟨i, hi, h⟩ := heU hy
      exact (hes _ (zfNat_mem_omega m) y (S.sub (hem n) hy)).mpr
        ⟨_, zfNat_mem_omega i, zfNat_subset_iff.mpr (hmn.trans hi), h⟩
  have hqf (n : ℕ) : CloserLe V R k q (apply f (zfNat n)) := S.le_trans (hem n) (hqe n) (hel n)
  have hq0 := hqf 0
  rw [show zfNat.{u} 0 = ∅ from rfl, hf0] at hq0
  refine (hno q hq hq0 t ht htt).1 ⟨_, hem 0, hqe 0, fun y hy ↦ ?_⟩
  obtain ⟨m, -, h⟩ := heU hy
  exact N.left _ (hfm (m + 1)) q hq (hqf (m + 1)) y (S.sub (hem 0) hy) t ht
    ((hgs _ (zfNat_mem_omega m)).2 y h)

/-! ### Missing the closure of a condition -/

/-- If `z` is outside the closures of the sets of related points for all nodes, then the pair misses
a stronger condition. -/
private theorem exists_miss_of_static (hq : q ∈ closers V I R k z) (hb : b ∈ closers V I R k z)
    (ht₀ : t₀ ∈ W) (h : ∀ t ∈ W, t₀ ⊆ t → ¬ ∃ c ∈ closers V I R k z, CloserLe V R k c b ∧
      ∀ y ∈ c, ∃ q' ∈ closers V I R k z, CloserLe V R k q' q ∧ Φ q' y t) :
    ∃ a ∈ closers V I R k z, CloserLe V R k a b ∧ Misses V I R k z W Φ q a t₀ := by
  have hI := S.fam.idx_mem
  have hX := S.conds_in
  have hW := S.tree_mem
  have hr := realsIn_mem (V := V)
  have hL := S.fam.definable_condLe
  have ht₀V := TransitiveModel.trans hW ht₀
  have hqV := TransitiveModel.trans hX hq
  have hbV := TransitiveModel.trans hX hb
  let Y (t y : ZFSet.{u}) := Adh V R k b (In k y) ∧
    ∃ q' ∈ closers V I R k z, CloserLe V R k q' q ∧ Φ q' y t
  have hY : Definable2 V Y := .and (S.fam.definable_adh.app (.const hbV) (.var 1))
    (.bex' (.const hX) (.and (hL.app (.var 0) (.const hqV))
      (N.definable.app (.var 0) (.var 2) (.var 1))))
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hW aleph1In_mem ht₀
    (S.tree.hasInjectionIn_aleph1 hW)
  have heW {α : ZFSet.{u}} (hα : α ∈ aleph1In V) : apply e α ∈ W := apply_mem_codomain hef hα
  obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable (aleph1In_mem (M := V)) hr
    (P := fun α E ↦ Around V R z E ∧
      (t₀ ⊆ apply e α → ∀ y ∈ I, Y (apply e α) y → ¬ Deep V R k y E))
    (.and ((definable_around S.fam.toFarRel S.mem).app (.var 1))
      (.imp (.subset' (.const ht₀V) (.apply (.const he) (.var 0))) (.ball' (.const hI)
        (.imp (hY.app (.apply (.const he) (.var 1)) (.var 0))
          (.not (S.fam.definable_deep.app (.var 0) (.var 2))))))) fun α hα ↦ by
      have htW := heW hα
      by_cases htt : t₀ ⊆ apply e α
      swap
      · have hco : co ZFSet.omega = (∅ : ZFSet.{u}) := (ZFSet.eq_empty _).mpr fun n h ↦
          (mem_co.mp h).2 (mem_co.mp h).1
        refine ⟨_, omega_reals, ⟨_, omega_reals, (S.ultra.ultra omega_reals).resolve_right
          fun h ↦ ?_, hco ▸ S.fam.far_empty⟩, fun h ↦ (htt h).elim⟩
        obtain ⟨n, hn⟩ := S.ultra.nonempty h
        exact ZFSet.notMem_empty _ (hco ▸ hn)
      have hD : ZFSet.sep (Y (apply e α)) I ∈ V := sep_mem_of_definable
        (hY.app (.const (TransitiveModel.trans hW htW)) (.var 0)) hI
      have hnz : ¬ Adh V R k (ZFSet.sep (Y (apply e α)) I) (· ∈ z) := fun hz ↦ by
        obtain ⟨c, hc, hcs⟩ := S.exists_subset hD ZFSet.sep_subset hz
        exact h _ htW htt ⟨c, hc, fun y hy ↦ (ZFSet.mem_sep.mp (hcs hy)).2.1,
          fun y hy ↦ (ZFSet.mem_sep.mp (hcs hy)).2.2⟩
      unfold Adh at hnz
      push Not at hnz
      obtain ⟨A, hA, hAD, K, hK, hKz, hfar⟩ := hnz
      obtain ⟨E, hE, h1, h2⟩ := S.fam.between hA hK hfar
      exact ⟨E, hE, ⟨K, hK, hKz, h2⟩, fun _ y hy hyY hd ↦
        hd A hA h1 (hAD y (ZFSet.mem_sep.mpr ⟨hy, hyY⟩))⟩
  obtain ⟨a, ha, hab, had⟩ := S.fam.exists_deep_all S.pseudo S.noFree S.mem S.ultra hb hT hTf
    fun α hα ↦ (hTs α hα).1
  refine ⟨a, ha, hab, fun q' hq' hqq t ht htt y hy hya hΦ ↦ ?_⟩
  obtain ⟨α, hα, rfl⟩ : ∃ α ∈ aleph1In V, apply e α = t := by
    obtain ⟨α, hα, h⟩ := hes t ht
    exact ⟨α, hα, apply_eq_of_mem (isFunction_of_isFunc hef) h⟩
  exact (hTs α hα).2 htt y hy ⟨S.fam.adh_trans (S.sub ha) hab hya, q', hq', hqq, hΦ⟩
    (had y hy hya α hα)

/-- **Missing a condition.** Below a poor pair, each condition has a stronger one which is missed by
some stronger pair. -/
theorem exists_miss (ht₀ : t₀ ∈ W) (hp : IsPoor V I R k z W Φ q t₀)
    (hq₁ : q₁ ∈ closers V I R k z) (hqq : CloserLe V R k q₁ q) (hb : b ∈ closers V I R k z)
    (hbq : CloserLe V R k b q) :
    ∃ q' ∈ closers V I R k z, CloserLe V R k q' q₁ ∧ ∃ a ∈ closers V I R k z, CloserLe V R k a b ∧
      ∃ t ∈ W, t₀ ⊆ t ∧ Misses V I R k z W Φ q' a t := by
  by_contra! hno
  have hX := S.conds_in
  have hL := S.fam.definable_condLe
  have hq₁V := TransitiveModel.trans hX hq₁
  have hbV := TransitiveModel.trans hX hb
  let A := ZFSet.sep (fun x ↦ CloserLe V R k x q₁) (closers V I R k z)
  let B := ZFSet.sep (fun x ↦ CloserLe V R k x b) (closers V I R k z)
  have hAd : Definable1 V fun x ↦ CloserLe V R k x q₁ := hL.app (.var 0) (.const hq₁V)
  have hBd : Definable1 V fun x ↦ CloserLe V R k x b := hL.app (.var 0) (.const hbV)
  have hA : A ∈ V := sep_mem_of_definable hAd hX
  have hB : B ∈ V := sep_mem_of_definable hBd hX
  have hAs : A ⊆ closers V I R k z := ZFSet.sep_subset
  have hBs : B ⊆ closers V I R k z := ZFSet.sep_subset
  obtain ⟨C, hC, D, hD, hqC, hbD, t, ht, htt, h⟩ := exists_countable_closure S.tree_mem S.tree hA
    hB S.fam.idx_mem hL N.definable
    (fun c hc ↦ ⟨S.sub (hBs hc), ((mem_closers S.fam.idx_mem).mp (hBs hc)).2.2.1⟩)
    (fun q hq y hy s hs t ht ↦ N.right q (hAs hq) y hy s hs t ht)
    (ZFSet.mem_sep.mpr ⟨hq₁, S.fam.condLe_refl (S.sub hq₁)⟩)
    (ZFSet.mem_sep.mpr ⟨hb, S.fam.condLe_refl (S.sub hb)⟩) ht₀ fun q' hq' b' hb' x hx htx ↦ by
      obtain ⟨hq', hqq'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨hb', hbb'⟩ := ZFSet.mem_sep.mp hb'
      by_contra! hno'
      obtain ⟨a, ha, hab, hm⟩ := S.exists_miss_of_static N hq' hb' hx
        fun s hs hxs ⟨c, hc, hcb, hcy⟩ ↦ by
          obtain ⟨y, hy, h⟩ := hno' s hs hxs c
            (ZFSet.mem_sep.mpr ⟨hc, S.le_trans hb' hcb hbb'⟩) hcb
          obtain ⟨r, hr, hrq, hΦ⟩ := hcy y hy
          exact h r (ZFSet.mem_sep.mpr ⟨hr, S.le_trans hq' hrq hqq'⟩) hrq hΦ
      exact hno q' hq' hqq' a ha (S.le_trans hb' hab hbb') x hx htx hm
  have hC := (mem_ctbl hA).mp hC
  have hD := (mem_ctbl hB).mp hD
  obtain ⟨r, hr, hrq, c, hc, hcb, hΦ⟩ := S.exists_path N hC.1 (fun _ h ↦ hAs (hC.2.1 h)) hC.2.2
    hD.1 (fun _ h ↦ hBs (hD.2.1 h)) hqC hbD ht h
  exact hp r hr (S.le_trans hq₁ hrq hqq) t ht htt c hc (S.le_trans hb hcb hbq) hΦ

/-- **Settling at densely many nodes.** Each condition has a stronger one `q` such that for all `q₁`
and `b` below `q` there are `q'` below `q₁` and `a` below `b` for which the nodes `t` such that `q'`
is good or misses `a` are dense. -/
theorem exists_settled (hq₀ : q₀ ∈ closers V I R k z) :
    ∃ q ∈ closers V I R k z, CloserLe V R k q q₀ ∧
      ∀ q₁ ∈ closers V I R k z, CloserLe V R k q₁ q → ∀ b ∈ closers V I R k z, CloserLe V R k b q →
        ∃ q' ∈ closers V I R k z, CloserLe V R k q' q₁ ∧
          ∃ a ∈ closers V I R k z, CloserLe V R k a b ∧ ∀ t ∈ W, ∃ s ∈ W, t ⊆ s ∧
            (IsGood V I R k z Φ q' s ∨ Misses V I R k z W Φ q' a s) := by
  have hO := S.closedOrder
  have hW := S.tree_mem
  have h0 := (empty_mem_souslinTree S.tree)
  have hG := S.definable_isGood N
  have hP := S.definable_isPoor N
  have hM := S.definable_misses N
  obtain ⟨q, hq, hqq, h⟩ := hO.exists_fusion hW S.tree
    (H := fun q t ↦ IsGood V I R k z Φ q t ∨ IsPoor V I R k z W Φ q t) (hG.or hP)
    (fun x hx y hy hyx t ht h ↦ h.imp (S.isGood_left N hx hy hyx ht) (S.isPoor_left hyx hy))
    (fun x hx s hs t ht hst h ↦ h.imp (S.isGood_right N hx hs ht hst) (isPoor_right hst)) hq₀ h0
    fun x hx _ t ht _ ↦ by
      obtain ⟨y, hy, hyx, s, hs, hts, h⟩ := S.exists_good_or_poor N hx ht
      exact ⟨y, hy, hyx, s, hs, hts, h⟩
  refine ⟨q, hq, hqq, fun q₁ hq₁ hqq₁ b hb hbq ↦ ?_⟩
  obtain ⟨p, hp, hpq, h'⟩ := hO.prod.exists_fusion hW S.tree
    (x₀ := ZFSet.pair q₁ b) (t₀ := ∅)
    (H := fun p t ↦ IsGood V I R k z Φ (fst p) t ∨ Misses V I R k z W Φ (fst p) (snd p) t)
    (.or (hG.app (defTerm_fst (.var 0)) (.var 1))
      (hM.app (defTerm_fst (.var 0)) (defTerm_snd (.var 0)) (.var 1)))
    (fun x hx y hy hyx t ht h ↦ by
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl⟩ := ZFSet.mem_prod.mp hy
      simp only [fst_pair, snd_pair] at hyx h ⊢
      refine h.imp (S.isGood_left N hx₁ hy₁ hyx.1 ht) fun h r hr hrq s hs hts v hv hva ↦ ?_
      exact h r hr (S.le_trans hy₁ hrq hyx.1) s hs hts v hv
        (S.fam.adh_trans (S.sub hy₂) hyx.2 hva))
    (fun x hx s hs t ht hst h ↦ by
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp hx
      simp only [fst_pair, snd_pair] at h ⊢
      exact h.imp (S.isGood_right N hx₁ hs ht hst) fun h r hr hrq u hu htu ↦
        h r hr hrq u hu fun _ h ↦ htu (hst h)) (ZFSet.pair_mem_prod.mpr ⟨hq₁, hb⟩) h0
    fun x hx hxq t ht _ ↦ by
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp hx
      simp only [fst_pair, snd_pair] at hxq
      have hxq₁ := S.le_trans hq₁ hxq.1 hqq₁
      have hxq₂ := S.le_trans hb hxq.2 hbq
      obtain ⟨s, hs, hts, hg | hp⟩ := h t ht (ZFSet.empty_subset _)
      · refine ⟨_, hx, ⟨S.fam.condLe_refl ?_, S.fam.condLe_refl ?_⟩, s, hs, hts, .inl ?_⟩ <;>
          simp only [fst_pair, snd_pair]
        exacts [S.sub hx₁, S.sub hx₂, S.isGood_left N hq hx₁ hxq₁ hs hg]
      · obtain ⟨y, hy, hyx, a, ha, hab, r, hr, hsr, hm⟩ := S.exists_miss N hs hp hx₁ hxq₁ hx₂
          hxq₂
        refine ⟨ZFSet.pair y a, ZFSet.pair_mem_prod.mpr ⟨hy, ha⟩, ?_, r, hr,
          fun _ h ↦ hsr (hts h), .inr ?_⟩ <;> simp only [fst_pair, snd_pair]
        exacts [⟨hyx, hab⟩, hm]
  obtain ⟨q', hq', a, ha, rfl⟩ := ZFSet.mem_prod.mp hp
  simp only [fst_pair, snd_pair] at hpq h'
  exact ⟨q', hq', hpq.1, a, ha, hpq.2, fun t ht ↦ h' t ht (ZFSet.empty_subset _)⟩

end TreeGround

end TopologyByExample.FiniteChains
