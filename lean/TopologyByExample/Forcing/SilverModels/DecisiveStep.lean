/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.DecisiveMerge
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionTight.OneStep
import TopologyByExample.Forcing.RandomGuess.MillerStep
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.RandomGuess.TotallyProper

/-!
# The one-step property of finitely decisive posets

Finitely decisive posets have the one-step property for systems of tests which can be merged. In a
good submodel we choose a double sequence of tests and conditions such that the `l`-th condition
decides the values of the given names below some number depending on `l`, and forces that the later
values are bounded by the terms of the `l`-th row with index at least `l`. Almost all rows avoid the
bad tests from the diagonal on. So some of the conditions keeps the promises.

Below this condition we find one which forces that the generic filter meets countably many given
subsets of the submodel, each of which is dense in the submodel. This gives the genericity of the
condition, and that names of sequences are caught.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight PartitionForcing Decisive

section Generic

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ N I Y p : ZFSet.{u}}

/-- **Strong genericity.** For countably many sets of the model which are dense in a submodel, some
condition forces that the generic filter meets all of them inside the submodel. -/
theorem exists_strongly_generic (hQ : FinitelyDecisive V Q) (hm : Model V θ N) (hQN : Has N Q)
    (hI : HasSurjectionIn V ZFSet.omega I) (hY : Y ∈ V)
    (hd : ∀ i ∈ I, ∀ r ∈ N, r ∈ Q.P → ∃ a ∈ N, ZFSet.pair i a ∈ Y ∧ Q.Le a r)
    (hp : p ∈ Q.P) (hpN : p ∈ N) :
    ∃ q, Q.Le q p ∧ ∀ i ∈ I, ∀ r, Q.Le r q → ∃ a ∈ N, ZFSet.pair i a ∈ Y ∧ Q.Compat r a := by
  obtain ⟨e, he, hen⟩ := hI
  have hPV := Q.P_mem
  have hNV := hm.elem.1
  let D := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∀ i ∈ I, ZFSet.pair n i ∈ e →
    ZFSet.pair i a ∈ Y) ZFSet.omega Q.P
  have hIV : ∀ i ∈ I, ∃ n : ℕ, ZFSet.pair (zfNat n) i ∈ e := fun i hi ↦ by
    obtain ⟨n, hn, h⟩ := hen.2 i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, h⟩
  have hD : D ∈ V := by
    have hr : D = ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∀ z ∈ e, ∀ i ∈ ran e, z = ZFSet.pair n i →
        ZFSet.pair i a ∈ Y) ZFSet.omega Q.P := by
      refine ZFSet.ext fun z ↦ ?_
      simp only [D, ZFSet.mem_pairSep]
      refine exists_congr fun n ↦ and_congr_right fun _ ↦ exists_congr fun a ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      refine ⟨fun h z hz i _ hzi ↦ ?_, fun h i _ hi ↦ h _ hi i (mem_ran.mpr ⟨n, hi⟩) rfl⟩
      subst hzi
      exact h i (ZFSet.pair_mem_prod.mp (hen.1.1 hz)).2 hz
    have := ran_mem he
    rw [hr]
    exact pairSep_mem (by zfdef) omega_mem hPV
  have hDi {n a} : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ a ∈ N ∧
      ∀ i ∈ I, ZFSet.pair n i ∈ e → ZFSet.pair i a ∈ Y := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  obtain ⟨q, hqp, A, -, hAD, hA⟩ := hQ θ N hm hQN.carrier hQN.order D hD
    (fun n a h ↦ ⟨(hDi.mp h).2.2.1, (hDi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨i, hi⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ hn)
      obtain ⟨a, haN, ha, har⟩ := hd i (ZFSet.pair_mem_prod.mp (hen.1.1 hi)).2 r hrN hr
      exact ⟨a, hDi.mpr ⟨hn, har.mem_left, haN, fun j _ hj ↦
        (isFunction_of_isFunc hen.1).2 _ _ _ hi hj ▸ ha⟩, har⟩) p hpN hp
  refine ⟨q, hqp, fun i hi r hr ↦ ?_⟩
  obtain ⟨n, hn⟩ := hIV i hi
  obtain ⟨a, ha, hc⟩ := (hA n).2 r hr
  obtain ⟨-, -, haN, h⟩ := hDi.mp (hAD ha)
  exact ⟨a, haN, h i hi hn, hc⟩

end Generic

/-! ### Rows in the submodel -/

/-- Being a double sequence of small tests, by a bounded formula. -/
private def DoubleB (A W H : ZFSet.{u}) : Prop :=
  (∀ z ∈ H, z ∈ ZFSet.prod grid A) ∧
  (∀ x ∈ grid, ∃ b ∈ A, ZFSet.pair x b ∈ H ∧ ∀ c ∈ A, ZFSet.pair x c ∈ H → c = b) ∧
  ∀ i ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ x ∈ grid, x = ZFSet.pair i m → ∀ b ∈ A,
    ZFSet.pair x b ∈ H → ZFSet.pair m b ∈ W

private theorem nat_grid (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩

private theorem doubleB_iff {T : TestSystem.{u}} {H : ZFSet.{u}} :
    DoubleB T.A T.W H ↔ T.Double H := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hf : ZFSet.IsFunc grid T.A H := by
      refine ⟨fun z hz ↦ h1 z hz, fun x hx ↦ ?_⟩
      obtain ⟨b, -, hb, h⟩ := h2 x hx
      exact ⟨b, hb, fun c hc ↦ h c (ZFSet.pair_mem_prod.mp (h1 _ hc)).2 hc⟩
    exact ⟨hf, fun i m ↦ h3 _ (zfNat_mem_omega i) _ (zfNat_mem_omega m) _
      (nat_grid i m) rfl _ (apply_mem_codomain hf (nat_grid i m))
        (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ nat_grid i m))⟩
  · intro h
    refine ⟨fun z hz ↦ h.func.1 hz, fun x hx ↦ ?_, fun i hi m hm x _ hx b _ hb ↦ ?_⟩
    · obtain ⟨b, hb, hu⟩ := h.func.2 x hx
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h.func.1 hb)).2, hb, fun c _ hc ↦ hu c hc⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      subst hx
      exact apply_eq_of_mem (isFunction_of_isFunc h.func) hb ▸ h.small i m

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {T : TestSystem.{u}}
  {θ N D J O L p r t H : ZFSet.{u}}

/-- The submodel contains a relation which tells how far we must go in the given names. -/
private theorem exists_reach_mem (hm : Model V θ N) (hQN : Has N Q) (hJN : J ∈ N)
    (hJ : T.Merges O J) : ∃ L ∈ N, (∀ j : ℕ, ∃ k : ℕ, ZFSet.pair (zfNat j) (zfNat k) ∈ L) ∧
      ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ L → Reach J j k := by
  have hω := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  refine ⟨ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, z = ZFSet.pair j k ∧
    Reach J j k) grid, sep_mem_model hm hgr (by unfold Decisive.Reach; bdef hne), fun j ↦ ?_,
      fun j _ k _ h ↦ ?_⟩
  · obtain ⟨k, hk⟩ := exists_reach hJ j
    exact ⟨k, ZFSet.mem_sep.mpr ⟨nat_grid j k, _, zfNat_mem_omega j, _, zfNat_mem_omega k, rfl,
      hk⟩⟩
  · obtain ⟨-, j', -, k', -, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h2

/-- For the condition `s` below some term of `r` the values of the table are bounded by the row `l`
of `H`. -/
private def RowAt (P le A O L D r H l : ZFSet.{u}) : Prop :=
  ∃ s ∈ P, (∃ k ∈ ZFSet.omega, ZFSet.pair l k ∈ L ∧ ∃ v ∈ P, ZFSet.pair k v ∈ r ∧
    ZFSet.pair s v ∈ le) ∧ Follows P le A O L D H l s

/-- The submodel contains a double sequence whose rows bound the values of a table below conditions
under given ones. -/
private theorem exists_rows (hQ : FinitelyDecisive V Q) (hm : Model V θ N) (hQN : Has N Q)
    (hT : T.Mem N) (hO : O ∈ N) (hJN : J ∈ N) (hJ : T.Merges O J) (hLN : L ∈ N)
    (hLt : ∀ j : ℕ, ∃ k : ℕ, ZFSet.pair (zfNat j) (zfNat k) ∈ L)
    (hL : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ L → Reach J j k)
    (hDN : D ∈ N) (hD : Table Q grid T.A (wide T.A T.W) D) (hrN : r ∈ N)
    (hr : ZFSet.IsFunc ZFSet.omega Q.P r) :
    ∃ H ∈ N, T.Double H ∧ ∀ l ∈ ZFSet.omega, RowAt Q.P Q.le T.A O L D r H l := by
  have hω := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hA := hT.A
  have hW := hT.W
  have hgA := prod_in hm hgr hA
  obtain ⟨hP, hle⟩ := hQN
  have hωV := hm.trans hω
  have hgV := hm.trans hgr
  have hAV := hm.trans hA
  have hWV := hm.trans hW
  have hgAV := hm.trans hgA
  have hPV := hm.trans hP
  have hleV := hm.trans hle
  have hOV := hm.trans hO
  have hLV := hm.trans hLN
  have hDV := hm.trans hDN
  have hrV := hm.trans hrN
  suffices ∃ H ∈ V, DoubleB T.A T.W H ∧ ∀ l ∈ ZFSet.omega, RowAt Q.P Q.le T.A O L D r H l by
    obtain ⟨H, hH, h1, h2⟩ := this
    obtain ⟨H, hH, h1, h2⟩ := exists_mem_model hm hgA (R := fun H ↦ DoubleB T.A T.W H ∧
      ∀ l ∈ ZFSet.omega, RowAt Q.P Q.le T.A O L D r H l)
      (by unfold DoubleB RowAt Follows; bdef hne) hH (fun z hz ↦ h1.1 z hz) ⟨h1, h2⟩
    exact ⟨H, hH, doubleB_iff.mp h1, h2⟩
  have hB := powersetIn_mem hgAV
  obtain ⟨Φ, hΦ, hΦf, h⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega)
    (B := powersetIn V (ZFSet.prod grid T.A))
    (P := fun l H ↦ DoubleB T.A T.W H ∧ RowAt Q.P Q.le T.A O L D r H l) hωV hB
    (by unfold DoubleB RowAt Follows; zfdef) fun l hl ↦ by
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨k, hk⟩ := hLt l
      have hv := apply_mem_codomain hr (zfNat_mem_omega k)
      obtain ⟨s, hs, H, hH, h1, h2⟩ :=
        exists_follows hQ hAV hWV hOV (hm.trans hJN) hJ hL hDV hD hv
      exact ⟨H, (mem_powersetIn hgAV).mpr ⟨hH, h1.func.1⟩, doubleB_iff.mpr h1, s, hs.mem_left,
        ⟨_, zfNat_mem_omega k, hk, _, hv, pair_apply_mem (isFunction_of_isFunc hr)
          ((dom_eq_of_isFunc hr).symm ▸ zfNat_mem_omega k), hs⟩, h2 _ hl⟩
  let H := ZFSet.sep (fun z ↦ ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ b ∈ T.A,
    z = ZFSet.pair (ZFSet.pair l m) b ∧ ∃ H' ∈ powersetIn V (ZFSet.prod grid T.A),
      ZFSet.pair l H' ∈ Φ ∧ z ∈ H') (ZFSet.prod grid T.A)
  have hHi {l m b : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair l m) b ∈ H ↔ ZFSet.pair (ZFSet.pair l m) b ∈ apply Φ l := by
    constructor
    · intro h
      obtain ⟨-, l', -, m', -, b', -, h1, H', -, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      exact apply_eq_of_mem (isFunction_of_isFunc hΦf) h2 ▸ h3
    · intro h1
      have h2 := (h l hl).1.1 _ h1
      exact ZFSet.mem_sep.mpr ⟨h2, _, hl, _, hm, b, (ZFSet.pair_mem_prod.mp h2).2, rfl, _,
        apply_mem_codomain hΦf hl, pair_apply_mem (isFunction_of_isFunc hΦf)
          ((dom_eq_of_isFunc hΦf).symm ▸ hl), h1⟩
  refine ⟨H, sep_mem_of_definable (by zfdef) hgAV, ⟨fun z hz ↦ ZFSet.sep_subset hz,
    fun x hx ↦ ?_, fun l hl m hm x hx hxl b hb h1 ↦ ?_⟩, fun l hl ↦ ?_⟩
  · obtain ⟨l, hl, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨b, hb, h1, h2⟩ := (h l hl).1.2.1 _ hx
    exact ⟨b, hb, (hHi hl hm).mpr h1, fun c hc h3 ↦ h2 c hc ((hHi hl hm).mp h3)⟩
  · subst hxl
    exact (h l hl).1.2.2 l hl m hm _ hx rfl b hb ((hHi hl hm).mp h1)
  · obtain ⟨s, hs, h1, h2⟩ := (h l hl).2
    refine ⟨s, hs, h1, fun j hj k hk hjk i hi n hn hnk hni y hy hyi t ht hts a ha htD ↦ ?_⟩
    obtain ⟨m, hm, hmj, x, hx, rfl, b, hb, h3, h4⟩ :=
      h2 j hj k hk hjk i hi n hn hnk hni y hy hyi t ht hts a ha htD
    exact ⟨m, hm, hmj, _, hx, rfl, b, hb, (hHi hl hm).mpr h3, h4⟩

/-- A row which avoids the bad tests from the diagonal on bounds only good values. -/
private theorem Follows.notMem_bad {l k : ℕ} {s : ZFSet.{u}} (hJ : T.Merges O J)
    (hH : T.Double H) (h : Follows Q.P Q.le T.A O L D H (zfNat l) s)
    (hD : Table Q grid T.A (wide T.A T.W) D) (hlk : ZFSet.pair (zfNat l) (zfNat k) ∈ L)
    (hf : T.Free H l l) {i n : ℕ} (hn : k ≤ n) (hi : i ≤ n) {t a : ZFSet.{u}} (ht : Q.Le t s)
    (ha : ZFSet.pair t (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat n)) a) ∈ D) : a ∉ T.bad := by
  obtain ⟨m, hm, hmj, _, -, rfl, b, -, h1, a', -, h2, h3⟩ := h _ (zfNat_mem_omega l) _
    (zfNat_mem_omega k) hlk _ (zfNat_mem_omega i) _ (zfNat_mem_omega n)
    (fun h ↦ (zfNat_mem_iff.mp h).not_ge hn) (fun h ↦ (zfNat_mem_iff.mp h).not_ge hi) _
    (nat_grid i n) rfl t ht.mem_left ht a (hD.mem ha).2.2 ha
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have h4 := hf m (not_lt.mp fun h ↦ hmj (zfNat_mem_iff.mpr h))
  rw [apply_eq_of_mem (isFunction_of_isFunc hH.func) h1] at h4
  exact hJ.up _ _ h2 (hJ.up _ _ h3 h4)

/-- Each condition in the submodel has an extension in the submodel which decides that some late
term of a sequence is caught. -/
private theorem exists_caught (hm : Model V θ N) (hQN : Has N Q) (hT : T.Mem N) (hg : T.Good N)
    (htN : t ∈ N) (ht : Table Q ZFSet.omega T.B T.U t) (hp : p ∈ Q.P) (hpN : p ∈ N) (k : ℕ) :
    ∃ s ∈ N, Q.Le s p ∧ ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair s (ZFSet.pair (zfNat n) b) ∈ t := by
  have hω := omega_in hm hQN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hB := hT.B
  have hU := hT.U
  have hωB := prod_in hm hω hB
  obtain ⟨hP, hle⟩ := hQN
  have hωV := hm.trans hω
  have hBV := hm.trans hB
  have hPV := hm.trans hP
  have hleV := hm.trans hle
  have hpV := hm.trans hpN
  have htV := hm.trans htN
  have hs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega) (B := T.B)
    (P := fun n b ↦ ∃ s ∈ Q.P, ZFSet.pair s p ∈ Q.le ∧ ZFSet.pair s (ZFSet.pair n b) ∈ t)
    hωV hBV (by zfdef) fun n hn ↦ by
      obtain ⟨s, b, h1, h2⟩ := ht.dense p hp n hn
      exact ⟨b, (ht.mem h2).2.2, s, h1.mem_left, h1, h2⟩
  obtain ⟨f, hfN, h1, h2, h3⟩ := exists_mem_model hm hωB (R := fun f ↦
      (∀ z ∈ f, z ∈ ZFSet.prod ZFSet.omega T.B) ∧
      (∀ n ∈ ZFSet.omega, ∃ b ∈ T.B, ZFSet.pair n b ∈ f ∧
        ∀ c ∈ T.B, ZFSet.pair n c ∈ f → c = b) ∧
      ∀ n ∈ ZFSet.omega, ∀ b ∈ T.B, ZFSet.pair n b ∈ f → ∃ s ∈ Q.P, ZFSet.pair s p ∈ Q.le ∧
        ZFSet.pair s (ZFSet.pair n b) ∈ t) (by bdef hne) hf hff.1
    ⟨fun z hz ↦ hff.1 hz, fun n hn ↦ ⟨_, apply_mem_codomain hff hn, pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn), fun c _ hc ↦
        (apply_eq_of_mem (isFunction_of_isFunc hff) hc).symm⟩, fun n hn b _ hb ↦
          apply_eq_of_mem (isFunction_of_isFunc hff) hb ▸ hfs n hn⟩
  have hff : ZFSet.IsFunc ZFSet.omega T.B f := by
    refine ⟨fun z hz ↦ h1 z hz, fun x hx ↦ ?_⟩
    obtain ⟨b, -, hb, h⟩ := h2 x hx
    exact ⟨b, hb, fun c hc ↦ h c (ZFSet.pair_mem_prod.mp (h1 _ hc)).2 hc⟩
  have hfv (n : ℕ) := h3 _ (zfNat_mem_omega n) _ (apply_mem_codomain hff (zfNat_mem_omega n))
    (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n))
  obtain ⟨n, hn, hb⟩ := hg.catch_ f hfN ⟨hff, fun n ↦ by
    obtain ⟨s, -, -, h⟩ := hfv n
    exact ht.small h⟩ k
  have hnN := hs (zfNat_mem_omega n)
  obtain ⟨s, hsN, hs⟩ := hm.pick (sep_mem_model hm hP (R := fun s ↦ ZFSet.pair s p ∈ Q.le ∧
    ∃ b ∈ T.B, ZFSet.pair (zfNat n) b ∈ f ∧ ZFSet.pair s (ZFSet.pair (zfNat n) b) ∈ t)
    (by bdef hne)) (by
      obtain ⟨s, h4, h5, h6⟩ := hfv n
      exact ⟨s, ZFSet.mem_sep.mpr ⟨h4, h5, _, apply_mem_codomain hff (zfNat_mem_omega n),
        pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n), h6⟩⟩)
  obtain ⟨-, h4, b, -, h5, h6⟩ := ZFSet.mem_sep.mp hs
  rw [← apply_eq_of_mem (isFunction_of_isFunc hff) h5] at h6
  exact ⟨s, hsN, h4, n, hn, _, hb, h6⟩

end Rows

/-! ### The one-step property -/

section Step

variable {M : CTM.{u}} {T : TestSystem.{u}} {Q : ForcingPoset M.carrier}
  {θ N D r g O J z : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ}

/-- The step when the largest condition belongs to the submodel. -/
private theorem step (hQ : FinitelyDecisive M.carrier Q) (hI : T.IsIn M.carrier)
    (hJ : T.Merges O J) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hQN : Has N Q)
    (ho : Q.one ∈ N) (hO : O ∈ N) (hJN : J ∈ N)
    (hB : powersetIn M.carrier (ZFSet.prod grid T.A) ∈ N) (hT : T.Mem N) (hg : T.Good N)
    (hDN : D ∈ N) (hD : NameTable T Q D) (hrN : r ∈ N) (hi : Interprets T Q D c r g)
    (hf : ∀ e < c, T.Free g e (n e)) :
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧ KeepsAt M T Q N D c n q := by
  have hω := omega_in hm hQN
  have hgr := grid_in hm hQN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hA := hT.A
  have hW := hT.W
  have hP := hQN.carrier
  have hle := hQN.order
  have hNV := hm.elem.1
  have hs : ZFSet.omega.{u} ⊆ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 hne
  have hDt : Table Q grid T.A (wide T.A T.W) D := by
    refine ⟨hD.sub, hD.down, hD.unique, fun {p x a} h ↦ ?_, fun p hp x hx ↦ ?_⟩
    · obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (hD.sub h)
      obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp h1
      obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      exact mem_wide.mpr ⟨he, hm', ha, hD.small h⟩
    · obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      obtain ⟨q, a, h1, h2⟩ := hD.dense p hp e m
      exact ⟨q, a, h1, h2⟩
  obtain ⟨L, hLN, hLt, hL⟩ := exists_reach_mem hm hQN hJN hJ
  -- Choose a condition which keeps the promises.
  obtain ⟨H, hHN, hHd, hH⟩ := exists_rows hQ hm hQN hT hO hJN hJ hLN hLt hL hDN hDt hrN hi.func
  obtain ⟨k₀, hk₀⟩ := hg.avoid H hHN hHd
  let l := max k₀ c
  have hfree : T.Free H l l := hk₀ l (le_max_left _ _)
  have hlN := hs (zfNat_mem_omega.{u} l)
  obtain ⟨p, hpN, hp⟩ := hm.pick (sep_mem_model hm hP (R := fun s ↦ (∃ k ∈ ZFSet.omega,
    ZFSet.pair (zfNat l) k ∈ L ∧ ∃ v ∈ Q.P, ZFSet.pair k v ∈ r ∧ ZFSet.pair s v ∈ Q.le) ∧
      Follows Q.P Q.le T.A O L D H (zfNat l) s) (by unfold Follows; bdef hne)) (by
      obtain ⟨s, h1, h2⟩ := hH _ (zfNat_mem_omega l)
      exact ⟨s, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
  obtain ⟨hpP, ⟨k, hk, hlk, v, -, hkv, hpv⟩, hpH⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hi.func) hkv
  have hkl : l ≤ k := not_lt.mp fun h ↦
    (hL _ (zfNat_mem_omega l) _ hk hlk).1 (zfNat_mem_iff.mpr h)
  have hkeep {q : ZFSet.{u}} (hq : Q.Le q p) {e m : ℕ} (he : e < c) (hm' : n e ≤ m) {a : ZFSet.{u}}
      (ha : ZFSet.pair q (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D) : a ∉ T.bad := by
    rcases Nat.lt_or_ge m k with h | h
    · rw [hD.unique ha (hD.down (hq.trans hpv) (hi.decides k e he m h))]
      exact hf e he m hm'
    · exact Follows.notMem_bad hJ hHd hpH hDt hlk hfree h
        (((he.le.trans (le_max_right _ _)).trans hkl).trans h) hq ha
  -- The sets which the generic filter must meet.
  let Φ (x k a : ZFSet.{u}) : Prop := ((∀ u ∈ x, u ∈ Q.P) → (∀ u ∈ Q.P, ∃ d ∈ x,
    ZFSet.pair d u ∈ Q.le) → ∃ d ∈ N, d ∈ x ∧ ZFSet.pair a d ∈ Q.le) ∧
    (TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega T.B)) ZFSet.omega T.B T.U x →
      ∃ n ∈ ZFSet.omega, n ∉ k ∧ ∃ b ∈ T.hit, ZFSet.pair a (ZFSet.pair n b) ∈ x)
  let Y := ZFSet.pairSep (fun i a ↦ ∃ x ∈ N, ∃ k ∈ ZFSet.omega, i = ZFSet.pair x k ∧ Φ x k a)
    (ZFSet.prod N ZFSet.omega) Q.P
  have hY : Y ∈ M.carrier := by
    have hPV := Q.P_mem
    have hleV := Q.le_mem
    have hBV := hI.B
    have hUV := hI.U
    have hhV := hI.hit
    have hωV := omega_mem (M := M.carrier)
    have hJV := prod_mem hPV (prod_mem hωV hBV)
    exact pairSep_mem (by unfold Φ TableB; zfdef) (prod_mem hNV hωV) hPV
  have hYi {x a : ZFSet.{u}} {k : ℕ} (h : ZFSet.pair (ZFSet.pair x (zfNat k)) a ∈ Y) :
      Φ x (zfNat k) a := by
    obtain ⟨_, -, _, -, h1, x', -, k', -, h2, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  obtain ⟨q, hqp, hq⟩ := exists_strongly_generic hQ hm hQN
    (I := ZFSet.prod N ZFSet.omega) (hasSurjectionIn_of_hasInjectionIn
      (prod_mem hNV omega_mem) omega_mem (ZFSet.pair_mem_prod.mpr ⟨hP, zfNat_mem_omega 0⟩)
      (isCountableIn_prod hNV omega_mem hm.elem.2.1 isCountableIn_omega)) hY
    (fun i hi' u huN hu ↦ by
      obtain ⟨x, hx, k, hk, rfl⟩ := ZFSet.mem_prod.mp hi'
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      -- First go below a member of `x`, and then catch a term.
      obtain ⟨u₁, hu₁N, hu₁, h1⟩ : ∃ u₁ ∈ N, Q.Le u₁ u ∧ ((∀ u ∈ x, u ∈ Q.P) → (∀ u ∈ Q.P,
          ∃ d ∈ x, ZFSet.pair d u ∈ Q.le) → ∃ d ∈ N, d ∈ x ∧ ZFSet.pair u₁ d ∈ Q.le) := by
        by_cases h : (∀ u ∈ x, u ∈ Q.P) ∧ ∀ u ∈ Q.P, ∃ d ∈ x, ZFSet.pair d u ∈ Q.le
        · obtain ⟨d, hd, hdN, hdu⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q
            hP hle hx h.2 hu huN
          exact ⟨d, hdN, hdu, fun _ _ ↦ ⟨d, hdN, hd, Q.le_refl _ hdu.mem_left⟩⟩
        · exact ⟨u, huN, .refl hu, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
      obtain ⟨u₂, hu₂N, hu₂, h2⟩ : ∃ u₂ ∈ N, Q.Le u₂ u₁ ∧ (TableB Q.P Q.le
          (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega T.B)) ZFSet.omega T.B T.U x →
          ∃ n ∈ ZFSet.omega, n ∉ zfNat k ∧ ∃ b ∈ T.hit,
            ZFSet.pair u₂ (ZFSet.pair n b) ∈ x) := by
        by_cases h : TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega T.B)) ZFSet.omega
          T.B T.U x
        · obtain ⟨s, hsN, hs, n, hn, b, hb, h3⟩ := exists_caught hm hQN hT hg hx
            (tableB_iff.mp h) hu₁.mem_left hu₁N k
          exact ⟨s, hsN, hs, fun _ ↦ ⟨_, zfNat_mem_omega n,
            fun h ↦ (zfNat_mem_iff.mp h).not_ge hn, b, hb, h3⟩⟩
        · exact ⟨u₁, hu₁N, .refl hu₁.mem_left, fun h1 ↦ (h h1).elim⟩
      refine ⟨u₂, hu₂N, ZFSet.mem_pairSep.mpr ⟨_, hi', _, hu₂.mem_left, rfl, x, hx, _, hk, rfl,
        fun h3 h4 ↦ ?_, h2⟩, hu₂.trans hu₁⟩
      obtain ⟨d, hd, hdx, h5⟩ := h1 h3 h4
      exact ⟨d, hd, hdx, hu₂.trans h5⟩) hpP hpN
  have hgen {x : ZFSet.{u}} (hx : x ∈ N) (hxP : x ⊆ Q.P) (hxd : Q.IsDense x) {u : ZFSet.{u}}
      (hu : Q.Le u q) : ∃ d ∈ x, d ∈ N ∧ Q.Compat u d := by
    obtain ⟨a, -, ha, w, hw, hwu, hwa⟩ := hq _ (ZFSet.pair_mem_prod.mpr
      ⟨hx, zfNat_mem_omega 0⟩) u hu
    obtain ⟨d, hdN, hd, had⟩ := (hYi ha).1 (fun u hu ↦ hxP hu) hxd
    exact ⟨d, hd, hdN, w, hw, hwu, hwa.trans had⟩
  have hNgen : IsNGenericIn M.carrier Q N q := ⟨hqp.mem_left, fun x hx hxP hxd u hu ↦ by
    obtain ⟨d, hd, hdN, hc⟩ := hgen hx hxP hxd hu
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, hc⟩⟩
  have hR : ({T.W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hT.W hT.W
    simpa using this
  have hgood : GoodAt T {T.W} Q N q := by
    refine ⟨fun ρ hρ K hK hKt u hu ↦ ?_, fun t ht htt u hu k ↦ ?_⟩
    · obtain rfl := ZFSet.mem_singleton.mp hρ
      let E := ZFSet.sep (fun s ↦ ∃ H ∈ powersetIn M.carrier (ZFSet.prod grid T.A),
        DoubleB T.A T.W H ∧ ∀ l ∈ ZFSet.omega, Follows Q.P Q.le T.A O L K H l s) Q.P
      have hgA := prod_in hm hgr hA
      have hE : E ∈ N := sep_mem_model hm hP (by unfold DoubleB Follows; bdef hne)
      obtain ⟨d, hd, hdN, w, hw, hwu, hwd⟩ := hgen hE ZFSet.sep_subset (fun s hs ↦ by
        obtain ⟨s', h1, H, hH, h2, h3⟩ := exists_follows hQ hI.A hI.W (hm.trans hO)
          (hm.trans hJN) hJ hL (hm.trans hK) hKt hs
        exact ⟨s', ZFSet.mem_sep.mpr ⟨h1.mem_left, H, (mem_powersetIn
          (hm.trans (prod_in hm hgr hA))).mpr ⟨hH, h2.func.1⟩, doubleB_iff.mpr h2, h3⟩, h1⟩) hu
      obtain ⟨H, hHN, hH⟩ := hm.pick (sep_mem_model hm hB (R := fun H ↦ DoubleB T.A T.W H ∧
        ∀ l ∈ ZFSet.omega, Follows Q.P Q.le T.A O L K H l d) (by unfold DoubleB Follows; bdef hne))
        (by
          obtain ⟨-, H, h1, h2⟩ := ZFSet.mem_sep.mp hd
          exact ⟨H, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
      obtain ⟨-, h1, h2⟩ := ZFSet.mem_sep.mp hH
      have h1 := doubleB_iff.mp h1
      obtain ⟨l, hl⟩ := hg.avoid H hHN h1
      obtain ⟨k, hk⟩ := hLt l
      exact ⟨w, hwu, k, fun i hi m hm' v hv a ha ↦ Follows.notMem_bad hJ h1
        (h2 _ (zfNat_mem_omega l)) hKt hk (hl l le_rfl) (hi.le.trans hm') hm' (hv.trans hwd) ha⟩
    · obtain ⟨a, -, ha, w, hw, hwu, hwa⟩ := hq _ (ZFSet.pair_mem_prod.mpr
        ⟨ht, zfNat_mem_omega k⟩) u hu
      obtain ⟨n, hn, hnk, b, hb, h⟩ := (hYi ha).2 (tableB_iff.mpr htt)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨w, hwu, n, not_lt.mp fun h ↦ hnk (zfNat_mem_iff.mpr h), b, hb, htt.down hwa h⟩
  refine ⟨q, hqp.trans (ForcingPoset.Le.trans hpv (hi.below k)), hNgen, fun G hG hqG ↦
    ⟨goodR_singleton.mp (goodR_of_goodAt hm hpow hQN ho hT hI hR hg.trace hNgen hgood hG hqG),
      fun e he m hm' u hu a ha ↦ ?_⟩⟩
  obtain ⟨w, -, h1, h2⟩ := hG.directed hu hqG
  exact hkeep (h2.trans hqp) he hm' (hD.down h1 ha)

/-- The poset with another largest condition. -/
private def withOne (Q : ForcingPoset M.carrier) (o : ZFSet.{u}) (ho : o ∈ Q.P)
    (h : ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) : ForcingPoset M.carrier :=
  { Q with one := o, one_mem := trans Q.P_mem ho, one_mem_P := ho, le_one := h }

/-- **Finitely decisive posets have the one-step property** for systems of tests which can be
merged, if each good submodel which contains the parameter contains the sets which describe the
merging, and the set of all double sequences of tests. -/
theorem oneStep_of_finitelyDecisive (hQ : FinitelyDecisive M.carrier Q) (hI : T.IsIn M.carrier)
    (hJ : T.Merges O J) (hz : ∀ {θ N : ZFSet.{u}}, Model M.carrier θ N → z ∈ N → O ∈ N ∧ J ∈ N ∧
      powersetIn M.carrier (ZFSet.prod grid T.A) ∈ N) : OneStep M T Q z := by
  intro θ N D r g c n hθ hθr hθ1 hpow hN hPN hLN hzN hTN hg hDN hD hrN _ hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hN⟩
  obtain ⟨hO, hJN, hB⟩ := hz hm hzN
  have hne : ∃ a, a ∈ N := ⟨_, hPN⟩
  obtain ⟨o, hoN, ho⟩ := hm.pick (sep_mem_model hm hPN
    (R := fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) (by bdef hne))
    ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
  obtain ⟨hoP, ho⟩ := ZFSet.mem_sep.mp ho
  let Q' := withOne Q o hoP ho
  obtain ⟨q, hq, hqg, hk⟩ := step (Q := Q') hQ hI hJ hm hpow ⟨hPN, hLN⟩ hoN hO hJN hB hTN hg hDN
    ⟨hD.sub, hD.down, hD.unique, hD.small, hD.dense⟩ hrN
    ⟨hi.func, hi.below, hi.double, hi.decides⟩ hf
  refine ⟨q, hq, hqg, fun G hG hqG ↦ ?_⟩
  have hG' : IsGeneric Q' G := ⟨⟨hG.subset,
    hG.upward hG.one_mem hoP (ho _ Q.one_mem_P), hG.upward, hG.directed⟩, hG.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := ZFSet.ext fun x ↦
    (mem_genericSubmodel_iff Q' hG'.one_mem).trans (mem_genericSubmodel_iff Q hG.one_mem).symm
  exact he ▸ hk G hG' hqG

end Step

end TopologyByExample.Forcing.RandomGuess
