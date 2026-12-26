/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.DeepPoints
public import TopologyByExample.Forcing.ProperTreeAxiom.TreeFusion
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Countable sets of points with a common node of a Souslin tree

Let `R` be a relation of being far without free sequences, with a countably compact family of
points, let `z` be an ultrafilter, and let `W` be a Souslin tree. We consider relations `Φ q y t`
between countable sets `q` of points with `z` in their closures, points `y` and nodes `t`, which
pass to stronger `q` and to longer `t`.

* `TreeGround`: the family, the ultrafilter and the tree; `NodeRel`: the relations.
* `TreeGround.exists_subset`: a set of points with `z` in its closure has a countable subset with
  `z` in its closure.
* `TreeGround.exists_path`: if countable sets of conditions are closed under choices for `Φ` at a
  node `t`, then there are a condition `q` and a countable set `c` with `z` in its closure such that
  `Φ q y t` holds for all `y` in `c`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel CompactPoints TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R k z W : ZFSet.{u}}
variable {C D a b c d q q₁ t : ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A relation of being far without free sequences, a countably compact family of points, an
ultrafilter `z` and a Souslin tree `W`. -/
structure TreeGround (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z W : ZFSet.{u}) : Prop where
  /-- The relation and the points. -/
  fam : PointFamily V I R k
  /-- The set `z` belongs to the model. -/
  mem : z ∈ V
  /-- The set `z` is an ultrafilter. -/
  ultra : IsUltra V (· ∈ z)
  /-- There is no free sequence. -/
  noFree : NoFree V R
  /-- `ℵ₁` sets of natural numbers with infinite finite intersections have pseudo-intersections. -/
  pseudo : HasPseudointersections V
  /-- The tree belongs to the model. -/
  tree_mem : W ∈ V
  /-- The tree is a Souslin tree. -/
  tree : IsBinarySouslinTreeIn V W

/-- A definable relation between conditions, points and nodes which passes to stronger conditions
and to longer nodes. -/
structure NodeRel (V : Set ZFSet.{u}) [TransitiveModel V] (I R k z W : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The relation is definable. -/
  definable : Definable3 V Φ
  /-- The relation passes to stronger conditions. -/
  left : ∀ q ∈ closers V I R k z, ∀ q' ∈ closers V I R k z, CloserLe V R k q' q →
    ∀ y ∈ I, ∀ t ∈ W, Φ q y t → Φ q' y t
  /-- The relation passes to longer nodes. -/
  right : ∀ q ∈ closers V I R k z, ∀ y ∈ I, ∀ s ∈ W, ∀ t ∈ W, s ⊆ t → Φ q y s → Φ q y t

namespace TreeGround

variable (S : TreeGround V I R k z W)

include S

theorem conds_in : closers V I R k z ∈ V := S.fam.closers_mem S.mem

theorem sub (hc : c ∈ closers V I R k z) : c ⊆ I := ((mem_closers S.fam.idx_mem).mp hc).2.1

theorem adh (hc : c ∈ closers V I R k z) : Adh V R k c (· ∈ z) :=
  ((mem_closers S.fam.idx_mem).mp hc).2.2.2

theorem le_trans (hc : c ∈ closers V I R k z) (h : CloserLe V R k d c) (h' : CloserLe V R k c b) :
    CloserLe V R k d b := S.fam.condLe_trans (S.sub hc) h h'

/-- The conditions form a countably closed order. -/
theorem closedOrder : ClosedOrder V (closers V I R k z) (CloserLe V R k) where
  mem := S.conds_in
  definable := S.fam.definable_condLe
  refl := fun _ hx ↦ S.fam.condLe_refl (S.sub hx)
  trans := fun _ _ _ hy _ _ h h' ↦ S.le_trans hy h h'
  lower := fun δ hδ h0 f hf hff hd ↦ by
    have hm {v} (hv : v ∈ δ) := apply_mem_codomain hff hv
    obtain ⟨d, hd', hdz, hdT, -⟩ := S.fam.exists_lower S.noFree S.mem S.ultra hδ h0 hf
      ⟨fun x hx ↦ by
        obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hx)
        have hc : c ∈ closers V I R k z := hc
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hc⟩, hff.2⟩ hd
      (fun v hv ↦ S.adh (hm hv)) (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      fun W hW ↦ (ZFSet.notMem_empty _ hW).elim
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd', hdz⟩, hdT⟩

/-- A set of points with `z` in its closure has a countable subset with `z` in its closure. -/
theorem exists_subset (hD : D ∈ V) (hDs : D ⊆ I) (hDz : Adh V R k D (· ∈ z)) :
    ∃ c ∈ closers V I R k z, c ⊆ D := by
  have hI := S.fam.idx_mem
  have hcD := ctbl_mem hD
  let E := ZFSet.sep (fun ξ ↦ ∃ c ∈ ctbl V D, Adh V R k c (In k ξ)) I
  have hEd : Definable1 V fun ξ ↦ ∃ c ∈ ctbl V D, Adh V R k c (In k ξ) :=
    .bex' (.const hcD) (S.fam.definable_adh.app (.var 0) (.var 1))
  have hE : E ∈ V := sep_mem_of_definable hEd hI
  -- countable sets in the closures of countable sets
  have key {c : ZFSet.{u}} (hc : c ∈ V) (hcE : c ⊆ E) (hcc : IsCountableIn V c) :
      ∃ c' ∈ ctbl V D, ∀ η ∈ c, Adh V R k c' (In k η) := by
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hc hcD
      (P := fun η c ↦ Adh V R k c (In k η)) (S.fam.definable_adh.app (.var 1) (.var 0))
      fun η hη ↦ (ZFSet.mem_sep.mp (hcE hη)).2
    have hd : Definable2 V fun η y ↦ y ∈ apply g η := .mem' (.var 1) (defTerm_apply hg (.var 0))
    have hu : Definable1 V fun y ↦ ∃ η ∈ c, y ∈ apply g η :=
      .bex' (.const hc) (hd.app (.var 0) (.var 1))
    refine ⟨ZFSet.sep (fun y ↦ ∃ η ∈ c, y ∈ apply g η) D, (mem_ctbl hD).mpr
      ⟨sep_mem_of_definable hu hD, ZFSet.sep_subset, CccPrecaliber.isCountableIn_biUnion hc hD
        hcc hd fun η hη ↦ ?_⟩, fun η hη ↦ (hgs η hη).mono fun y hy ↦ ?_⟩
    · have h := (mem_ctbl hD).mp (apply_mem_codomain hgf hη)
      exact isCountableIn_of_subset (sep_mem_of_definable
        (hd.app (.const (TransitiveModel.trans hc hη)) (.var 0)) hD) h.1
          (fun _ h ↦ (ZFSet.mem_sep.mp h).2) h.2.2
    · exact ZFSet.mem_sep.mpr
        ⟨((mem_ctbl hD).mp (apply_mem_codomain hgf hη)).2.1 hy, η, hη, hy⟩
  obtain ⟨c, hc, hcE, hcc, hcz⟩ := S.fam.exists_countable S.noFree S.mem S.ultra hE
    ZFSet.sep_subset (fun c hc hcE hcc ξ hξ h ↦ by
      obtain ⟨c', hc', h'⟩ := key hc hcE hcc
      exact ZFSet.mem_sep.mpr ⟨hξ, c', hc', S.fam.adh_trans (fun _ h ↦ ZFSet.sep_subset (hcE h))
        h' h⟩) (hDz.mono fun η hη ↦ ZFSet.mem_sep.mpr ⟨hDs hη, {η},
          (mem_ctbl hD).mpr ⟨singleton_mem (TransitiveModel.trans hD hη), fun x hx ↦
            ZFSet.mem_singleton.mp hx ▸ hη, isCountableIn_singleton (TransitiveModel.trans hD hη)⟩,
          S.fam.adh_self (hDs hη) (ZFSet.mem_singleton.mpr rfl)⟩)
  obtain ⟨c', hc', h'⟩ := key hc hcE hcc
  have h := (mem_ctbl hD).mp hc'
  exact ⟨c', (mem_closers hI).mpr ⟨h.1, fun _ hx ↦ hDs (h.2.1 hx), h.2.2,
    S.fam.adh_trans (fun _ h ↦ ZFSet.sep_subset (hcE h)) h' hcz⟩, h.2.1⟩

/-- **A condition and a countable set at one node.** -/
theorem exists_path (N : NodeRel V I R k z W Φ) (hC : C ∈ V) (hCs : C ⊆ closers V I R k z)
    (hCc : IsCountableIn V C) (hD : D ∈ V) (hDs : D ⊆ closers V I R k z) (hq₁ : q₁ ∈ C) (hb : b ∈ D)
    (ht : t ∈ W) (h : ∀ q ∈ C, ∀ b ∈ D, ∃ c ∈ D, CloserLe V R k c b ∧
      ∀ y ∈ c, ∃ q' ∈ C, CloserLe V R k q' q ∧ Φ q' y t) :
    ∃ q ∈ closers V I R k z, CloserLe V R k q q₁ ∧ ∃ c ∈ closers V I R k z, CloserLe V R k c b ∧
      ∀ y ∈ c, Φ q y t := by
  have hω := omega_mem (M := V)
  have hI := S.fam.idx_mem
  have hr := reals_mem (V := V)
  have hk := S.fam.filt_mem
  have hL := S.fam.definable_condLe
  have htV := TransitiveModel.trans S.tree_mem ht
  have hsucc {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : insert n n ∈ ZFSet.omega :=
    ZFSet.omega_succ hn
  obtain ⟨ν, hν, hνf, hνs⟩ := CreatureQSet.exists_repeating hC hCc hq₁
  have hνa {q : ZFSet.{u}} (hq : q ∈ C) (m : ℕ) : ∃ j ≥ m, apply ν (zfNat j) = q :=
    let ⟨j, hj, h⟩ := hνs q hq m
    ⟨j, hj, apply_eq_of_mem (isFunction_of_isFunc hνf) h⟩
  -- the decreasing sequence of countable sets
  obtain ⟨a, ha, haf, ha0, has⟩ := exists_sequence_of_definable hD hb
    (R := fun n x y ↦ CloserLe V R k y x ∧
      ∀ s ∈ y, ∃ q' ∈ C, CloserLe V R k q' (apply ν n) ∧ Φ q' s t)
    (.and (hL.app (.var 2) (.var 1)) (.ball' (.var 2) (.bex' (.const hC)
      (.and (hL.app (.var 0) (defTerm_apply hν (.var 2)))
        (N.definable.app (.var 0) (.var 1) (.const htV))))))
    fun n hn x hx ↦ h _ (apply_mem_codomain hνf hn) x hx
  have ham (n : ℕ) : apply a (zfNat n) ∈ closers V I R k z :=
    hDs (apply_mem_codomain haf (zfNat_mem_omega n))
  have hale {m n : ℕ} (hmn : m ≤ n) :
      CloserLe V R k (apply a (zfNat n)) (apply a (zfNat m)) := by
    induction n, hmn using Nat.le_induction with
    | base => exact S.fam.condLe_refl (S.sub (ham m))
    | succ n _ ih => exact S.le_trans (ham n) (has _ (zfNat_mem_omega n)).1 ih
  -- the sets with a neighbourhood which avoids one term of the sequence
  let P (K : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ P ∈ reals V, Far R (co P) K ∧
    ∀ s ∈ apply a j, ¬ In k s P
  have hPd : Definable1 V P := by
    refine .bex' (.const hω) (.bex' (.const hr) (.and
      (.mem' (.pair (defTerm_co (.var 0)) (.var 2)) (.const S.fam.rel_mem))
      (.ball' (defTerm_apply ha (.var 1)) (.not ?_))))
    exact .mem' (.pair (.var 0) (.var 1)) (.const hk)
  let J := ZFSet.sep P (reals V)
  have he : (∅ : ZFSet.{u}) ∈ reals V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  have hce : co (∅ : ZFSet.{u}) = ZFSet.omega := ZFSet.ext fun n ↦
    ⟨fun h ↦ (mem_co.mp h).1, fun h ↦ mem_co.mpr ⟨h, ZFSet.notMem_empty _⟩⟩
  have hco : co ZFSet.omega = (∅ : ZFSet.{u}) := (ZFSet.eq_empty _).mpr fun n h ↦
    (mem_co.mp h).2 (mem_co.mp h).1
  have hzω : ZFSet.omega ∈ z := (S.ultra.ultra omega_reals).resolve_right fun h ↦ by
    obtain ⟨n, hn⟩ := S.ultra.nonempty h
    exact ZFSet.notMem_empty _ (hco ▸ hn)
  have hωz : Around V R z ZFSet.omega := ⟨_, omega_reals, hzω, hco ▸ S.fam.far_empty⟩
  obtain ⟨𝒪, h𝒪, h𝒪r, h𝒪c, h𝒪p, h𝒪d⟩ := S.fam.exists_family (J := J) S.noFree
    (sep_mem_of_definable hPd hr) (ZFSet.mem_sep.mpr ⟨he, ∅, ZFSet.omega_zero, ∅, he,
      hce.symm ▸ S.fam.symm he omega_reals S.fam.far_empty, fun s hs h ↦ by
        obtain ⟨n, hn⟩ := (S.fam.isUltra (S.sub (ham 0) hs)).nonempty h
        exact ZFSet.notMem_empty _ hn⟩) S.mem
    (fun K hK hKJ ↦ by
      obtain ⟨hKr, j, hj, P, hP, hPK, hjP⟩ := ZFSet.mem_sep.mp hKJ
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨s, hs, h⟩ := S.fam.exists_in_of_adh (S.sub (ham j)) (S.adh (ham j)) hP
        ⟨K, hKr, hK, hPK⟩
      exact hjP s hs h) (fun K hK K' hK' ↦ S.ultra.inter hK hK') omega_reals hωz
  obtain ⟨O₀, hO₀, -⟩ := h𝒪d _ omega_reals hωz
  obtain ⟨o, ho, hof, hos⟩ := CreatureQSet.exists_repeating h𝒪 h𝒪c hO₀
  -- the path
  have hOs {O : ZFSet.{u}} (hO : O ∈ 𝒪) (j : ℕ) : ∃ s ∈ apply a (zfNat j), In k s O := by
    obtain ⟨K, hK, hfar, hKJ⟩ := (h𝒪p O hO).1
    by_contra! hno
    exact hKJ (ZFSet.mem_sep.mpr ⟨hK, _, zfNat_mem_omega j, O, h𝒪r hO, hfar, hno⟩)
  obtain ⟨i₀, hi₀, -⟩ := hOs hO₀ 0
  obtain ⟨p, hp, hpf, hp0, hps⟩ := exists_sequence_of_definable (prod_mem hC hI)
    (ZFSet.pair_mem_prod.mpr ⟨hq₁, S.sub (ham 0) hi₀⟩)
    (R := fun m x y ↦ CloserLe V R k (fst y) (fst x) ∧ ZFSet.pair (snd y) (apply o m) ∈ k ∧
      Φ (fst y) (snd y) t ∧ ∃ j ∈ ZFSet.omega, m ∈ insert j j ∧ snd y ∈ apply a (insert j j))
    (.and (hL.app (defTerm_fst (.var 2)) (defTerm_fst (.var 1))) (.and
      (.mem' (.pair (defTerm_snd (.var 2)) (defTerm_apply ho (.var 0))) (.const hk)) (.and
      (N.definable.app (defTerm_fst (.var 2)) (defTerm_snd (.var 2)) (.const htV))
      (.bex' (.const hω) (.and (.mem' (.var 1) (.succ (.var 0)))
        (.mem' (defTerm_snd (.var 3)) (defTerm_apply ha (.succ (.var 0)))))))))
    fun m hm x hx ↦ by
      obtain ⟨q, hq, y, -, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨j, hj, hjq⟩ := hνa hq m
      obtain ⟨s, hs, hsO⟩ := hOs (apply_mem_codomain hof hm) (j + 1)
      obtain ⟨q', hq', hqq, hΦ⟩ := (has _ (zfNat_mem_omega j)).2 s hs
      refine ⟨ZFSet.pair q' s, ZFSet.pair_mem_prod.mpr ⟨hq', S.sub (ham (j + 1)) hs⟩, ?_⟩
      simp only [fst_pair, snd_pair]
      exact ⟨hjq ▸ hqq, hsO, hΦ, _, zfNat_mem_omega j,
        (zfNat_mem_iff (n := j + 1)).mpr (by lia), hs⟩
  have hpm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      fst (apply p n) ∈ closers V I R k z ∧ snd (apply p n) ∈ I := by
    obtain ⟨q, hq, y, hy, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hpf hn)
    rw [he, fst_pair, snd_pair]
    exact ⟨hCs hq, hy⟩
  have hple {m n : ℕ} (hmn : m ≤ n) :
      CloserLe V R k (fst (apply p (zfNat n))) (fst (apply p (zfNat m))) := by
    induction n, hmn using Nat.le_induction with
    | base => exact S.fam.condLe_refl (S.sub (hpm (zfNat_mem_omega m)).1)
    | succ n _ ih => exact S.le_trans (hpm (zfNat_mem_omega n)).1 (hps _ (zfNat_mem_omega n)).1 ih
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω S.conds_in
    (P := fun n q ↦ q = fst (apply p n)) (.eq' (.var 1) (defTerm_fst (defTerm_apply hp (.var 0))))
    fun n hn ↦ ⟨_, (hpm hn).1, rfl⟩
  obtain ⟨q, hq, hqg⟩ := S.closedOrder.lower_omega hg hgf fun m n hmn ↦ by
    rw [hgs _ (zfNat_mem_omega m), hgs _ (zfNat_mem_omega n)]
    exact hple hmn
  replace hqg (n : ℕ) : CloserLe V R k q (fst (apply p (zfNat n))) :=
    hgs _ (zfNat_mem_omega n) ▸ hqg n
  let F (m : ZFSet.{u}) := snd (apply p (insert m m))
  have hFd : Definable2 V fun y x ↦ y = F x :=
    .eq' (.var 0) (defTerm_snd (defTerm_apply hp (.succ (.var 1))))
  obtain ⟨hcV, hcc⟩ := image_countable (Q := fun _ ↦ True) (.prop' _) hFd
    (fun x hx ↦ snd_mem (apply_mem hp (insert_mem hx hx))) hω (hasInjectionIn_refl hω) hI
  set c := ZFSet.sep (fun y ↦ ∃ x ∈ ZFSet.omega, True ∧ y = F x) I with hcd
  have hcm {y : ZFSet.{u}} (hy : y ∈ c) : ∃ m : ℕ, y = snd (apply p (zfNat (m + 1))) := by
    obtain ⟨-, x, hx, -, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨m, rfl⟩
  have hstep (m : ℕ) := hps _ (zfNat_mem_omega.{u} m)
  have hcl {m j : ℕ} (hjm : j ≤ m) :
      Adh V R k (apply a (zfNat j)) (In k (snd (apply p (zfNat (m + 1))))) := by
    obtain ⟨-, -, -, i, hi, hmi, hs⟩ := hstep m
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have := (zfNat_mem_iff (n := i + 1)).mp hmi
    exact hale (show j ≤ i + 1 by lia) _ hs
  refine ⟨q, hq, ?_, c, (mem_closers hI).mpr ⟨hcV, ZFSet.sep_subset, hcc,
    fun A hA hAc K hK hKz hfar ↦ ?_⟩, fun y hy ↦ ?_, fun y hy ↦ ?_⟩
  · have := hqg 0
    rwa [show zfNat.{u} 0 = ∅ from rfl, hp0, fst_pair] at this
  · obtain ⟨X, hX, h1, h2⟩ := S.fam.between hA hK hfar
    obtain ⟨O, hO, hOJ⟩ := h𝒪d X hX ⟨K, hK, hKz, h2⟩
    obtain ⟨hOX, j, hj, P, hP, hPO, hjP⟩ := ZFSet.mem_sep.mp hOJ
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨m, hm, hom⟩ := hos O hO j
    have hom := apply_eq_of_mem (isFunction_of_isFunc hof) hom
    have hy := (hpm (zfNat_mem_omega (m + 1))).2
    have hyU := S.fam.isUltra hy
    have hyc : snd (apply p (zfNat (m + 1))) ∈ c :=
      ZFSet.mem_sep.mpr ⟨hy, _, zfNat_mem_omega m, trivial, rfl⟩
    have hyO : In k (snd (apply p (zfNat (m + 1)))) O := hom ▸ (hstep m).2.1
    have hyX := (hyU.ultra hX).resolve_left fun h ↦ S.fam.not_far hyU hA hX (hAc _ hyc) h h1
    exact hcl hm (co P) (co_mem hP) (fun s hs ↦
      ((S.fam.isUltra (S.sub (ham j) hs)).ultra hP).resolve_left (hjP s hs)) _ hOX
        (hyU.inter hyO hyX) hPO
  · obtain ⟨m, rfl⟩ := hcm hy
    have := hcl (Nat.zero_le m)
    rwa [show zfNat.{u} 0 = ∅ from rfl, ha0] at this
  · obtain ⟨m, rfl⟩ := hcm hy
    have hm := hpm (zfNat_mem_omega (m + 1))
    exact N.left _ hm.1 q hq (hqg _) _ hm.2 t ht (hstep m).2.2.1

end TreeGround

end TopologyByExample.FiniteChains
