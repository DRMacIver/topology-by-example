/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetColumns.Shadow
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector

/-!
# Infinite sets almost contained in sections of a code

Let `Z` be a set of points in the last model such that the sections of a code at any finitely many
points of `Z` have infinite intersection. A condition is a pair `(a, E)` of finite sets `a ⊆ ω`
and `E ⊆ Z`; a stronger condition may add to `a` only elements of the sections at all points
of `E`. The generic subset of `ω` is infinite and almost contained in the section at each point
of `Z`.

The first coordinate gives a countable colouring with directed colour classes. The label of a
condition is the set of numbers of those finite sets of pairs `(k, O)` which do not contain a
witness `O` for each point of `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Z S : ZFSet.{u}}

/-- The set of conditions. -/
private noncomputable abbrev diagP (N : Set ZFSet.{u}) [TransitiveModel N] (Z : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) (b3FinSubsetsIn N Z)

/-- The order: both coordinates grow, and new elements belong to the old sections. -/
private def DiagLe (A D S p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ A, ∃ E ∈ D, ∃ b ∈ A, ∃ F ∈ D, p = ZFSet.pair a E ∧ q = ZFSet.pair b F ∧ b ⊆ a ∧ F ⊆ E ∧
    ∀ m ∈ a, m ∉ b → ∀ e ∈ F, ZFSet.pair m e ∈ S

private theorem diagP_mem (hZ : Z ∈ N) : diagP N Z ∈ N :=
  prod_mem (b3FinSubsetsIn_mem omega_mem) (b3FinSubsetsIn_mem hZ)

private theorem diagLe_iff {a E b F : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair a E) (ZFSet.pair b F) ∈ ZFSet.pairSep
      (DiagLe (b3FinSubsetsIn N ZFSet.omega) (b3FinSubsetsIn N Z) S) (diagP N Z) (diagP N Z) ↔
      ZFSet.pair a E ∈ diagP N Z ∧ ZFSet.pair b F ∈ diagP N Z ∧ b ⊆ a ∧ F ⊆ E ∧
        ∀ m ∈ a, m ∉ b → ∀ e ∈ F, ZFSet.pair m e ∈ S := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨p, hp, q, hq, he, a', -, E', -, b', -, F', -, rfl, rfl, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hp, hq, h⟩
  · intro ⟨hp, hq, h⟩
    obtain ⟨ha, hE⟩ := ZFSet.pair_mem_prod.mp hp
    obtain ⟨hb, hF⟩ := ZFSet.pair_mem_prod.mp hq
    exact ⟨_, hp, _, hq, rfl, a, ha, E, hE, b, hb, F, hF, rfl, rfl, h⟩

private theorem one_mem_diagP (hZ : Z ∈ N) : ZFSet.pair ∅ ∅ ∈ diagP N Z :=
  ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSubsetsIn omega_mem, empty_mem_finSubsetsIn hZ⟩

/-- The poset adding an infinite set almost contained in the sections of `S`. -/
private noncomputable def diagPoset (N : Set ZFSet.{u}) [TransitiveModel N] (Z S : ZFSet.{u})
    (hZ : Z ∈ N) (hS : S ∈ N) : ForcingPoset N where
  P := diagP N Z
  le := ZFSet.pairSep (DiagLe (b3FinSubsetsIn N ZFSet.omega) (b3FinSubsetsIn N Z) S) (diagP N Z)
    (diagP N Z)
  one := ZFSet.pair ∅ ∅
  P_mem := diagP_mem hZ
  le_mem := by
    have hA := b3FinSubsetsIn_mem (omega_mem (M := N))
    have hD := b3FinSubsetsIn_mem hZ
    have h : Definable2 N (DiagLe (b3FinSubsetsIn N ZFSet.omega) (b3FinSubsetsIn N Z) S) := by
      change Definable2 N (fun p q ↦ ∃ a ∈ b3FinSubsetsIn N ZFSet.omega,
        ∃ E ∈ b3FinSubsetsIn N Z, ∃ b ∈ b3FinSubsetsIn N ZFSet.omega, ∃ F ∈ b3FinSubsetsIn N Z,
          p = ZFSet.pair a E ∧ q = ZFSet.pair b F ∧ b ⊆ a ∧ F ⊆ E ∧
            ∀ m ∈ a, m ∉ b → ∀ e ∈ F, ZFSet.pair m e ∈ S)
      zfdef
    exact pairSep_mem h (diagP_mem hZ) (diagP_mem hZ)
  one_mem := trans (diagP_mem hZ) (one_mem_diagP hZ)
  one_mem_P := one_mem_diagP hZ
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨a, -, E, -, rfl⟩ := ZFSet.mem_prod.mp hp
    exact diagLe_iff.mpr ⟨hp, hp, fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim⟩
  le_trans := fun p q r hpq hqr ↦ by
    obtain ⟨p', hp, q', hq, he, -⟩ := ZFSet.mem_pairSep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q', -, r', hr, he, -⟩ := ZFSet.mem_pairSep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨a, -, E, -, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨b, -, F, -, rfl⟩ := ZFSet.mem_prod.mp hq
    obtain ⟨c, -, C, -, rfl⟩ := ZFSet.mem_prod.mp hr
    obtain ⟨-, -, h1, h2, h3⟩ := diagLe_iff.mp hpq
    obtain ⟨-, -, h4, h5, h6⟩ := diagLe_iff.mp hqr
    refine diagLe_iff.mpr ⟨hp, hr, fun _ h ↦ h1 (h4 h), fun _ h ↦ h2 (h5 h), fun m hm hmc e he ↦ ?_⟩
    by_cases hmb : m ∈ b
    exacts [h6 m hmb hmc e he, h3 m hm hmb e (h5 he)]
  le_one := fun p hp ↦ by
    obtain ⟨a, -, E, -, rfl⟩ := ZFSet.mem_prod.mp hp
    exact diagLe_iff.mpr ⟨hp, one_mem_diagP hZ, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The set `b` contains no witness for some point of `E`. -/
private def Fails (d : EscapeData.{u}) (Q E b : ZFSet.{u}) : Prop :=
  ∃ q ∈ Q, ∃ z ∈ d.Z, ZFSet.pair q z ∈ E ∧
    ∀ O ∈ d.F, ZFSet.pair q O ∈ b → ¬ ∀ i ∈ O, i ∉ z

/-- The numbers of the finite sets which fail for `E`. -/
private noncomputable def diagLabel (d : EscapeData.{u}) (Q A h E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ b ∈ A, ZFSet.pair b n ∈ h ∧ Fails d Q E b) ZFSet.omega

/-- The poset has a linked colouring. -/
private theorem exists_linked {d : EscapeData.{u}} (hd : d.In N) (hZ : Z ∈ N) (hS : S ∈ N)
    {Q A h x : ZFSet.{u}} (hQ : Q ∈ N) (hA : A ∈ N)
    (hAf : ∀ b, b ∈ A ↔ b ⊆ ZFSet.prod Q d.F ∧ Set.Finite {y | y ∈ b}) (hh : h ∈ N)
    (hhi : IsInjection A ZFSet.omega h) (hF : d.F = b3FinSubsetsIn N ZFSet.omega)
    (hZs : Z ⊆ ZFSet.prod Q d.Z)
    (hSm : ∀ m q z, ZFSet.pair m (ZFSet.pair q z) ∈ S ↔
      m ∈ ZFSet.omega ∧ ZFSet.pair q z ∈ Z ∧ Near d x q z m)
    (hL : ∀ E ∈ b3FinSubsetsIn N Z, diagLabel d Q A h E ∈ d.Z) :
    ∃ c ∈ N, ∃ e ∈ N, LinkedPoset d (diagPoset N Z S hZ hS) c e := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hAN := b3FinSubsetsIn_mem hω
  have hDN := b3FinSubsetsIn_mem hZ
  have hP := diagP_mem hZ
  have hdZ := hd.Z
  have hdF := hd.F
  obtain ⟨k, hk, hki⟩ : IsCountableIn N (b3FinSubsetsIn N ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hkf := isFunction_of_isFunc hki.1
  have hC : Definable2 N (fun p n ↦ ∃ a ∈ b3FinSubsetsIn N ZFSet.omega, ∃ E ∈ b3FinSubsetsIn N Z,
      p = ZFSet.pair a E ∧ ZFSet.pair a n ∈ k) := by zfdef
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hP hω hC fun p hp ↦ by
    obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨n, hn, -⟩ := hki.1.2 a ha
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hki.1.1 hn)).2, a, ha, E, hE, rfl, hn⟩
  have hcm {a E n : ZFSet.{u}} (hp : ZFSet.pair a E ∈ diagP N Z) :
      ZFSet.pair (ZFSet.pair a E) n ∈ c ↔ ZFSet.pair a n ∈ k := by
    obtain ⟨a', -, E', -, he, hs⟩ := hcs _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hcp := pair_apply_mem (isFunction_of_isFunc hcf) (dom_eq_of_isFunc hcf ▸ hp)
    constructor
    · exact fun h ↦ apply_eq_of_mem (isFunction_of_isFunc hcf) h ▸ hs
    · exact fun h ↦ hkf.2 _ _ _ hs h ▸ hcp
  have hLd : Definable2 N (fun p y ↦ ∃ a ∈ b3FinSubsetsIn N ZFSet.omega, ∃ E ∈ b3FinSubsetsIn N Z,
      p = ZFSet.pair a E ∧ ∀ n ∈ ZFSet.omega, n ∈ y ↔ ∃ b ∈ A, ZFSet.pair b n ∈ h ∧
        ∃ q ∈ Q, ∃ z ∈ d.Z, ZFSet.pair q z ∈ E ∧
          ∀ O ∈ d.F, ZFSet.pair q O ∈ b → ¬ ∀ i ∈ O, i ∉ z) := by zfdef
  have hLb {E : ZFSet.{u}} (hE : E ∈ b3FinSubsetsIn N Z) :
      diagLabel d Q A h E ∈ ZFSet.sep (fun y ↦ y ⊆ ZFSet.omega) d.Z :=
    ZFSet.mem_sep.mpr ⟨hL E hE, ZFSet.sep_subset⟩
  have hY : ZFSet.sep (fun y ↦ y ⊆ ZFSet.omega) d.Z ∈ N := sep_mem_of_definable (by zfdef) hdZ
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hP hY hLd fun p hp ↦ by
    obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
    refine ⟨_, hLb hE, a, ha, E, hE, rfl, fun n hn ↦ ?_⟩
    rw [diagLabel, ZFSet.mem_sep, and_iff_right hn]
    rfl
  have hem {a E y : ZFSet.{u}} (hp : ZFSet.pair a E ∈ diagP N Z)
      (hy : ZFSet.pair (ZFSet.pair a E) y ∈ e) : y = diagLabel d Q A h E := by
    obtain ⟨a', -, E', -, he, hs⟩ := hes _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [apply_eq_of_mem (isFunction_of_isFunc hef) hy] at hs
    have hy := (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hef.1 hy)).2).2
    ext n
    rw [diagLabel, ZFSet.mem_sep]
    exact ⟨fun hn ↦ ⟨hy hn, (hs n (hy hn)).mp hn⟩, fun ⟨hn, h⟩ ↦ (hs n hn).mpr h⟩
  have hfinω {a : ZFSet.{u}} := mem_finSubsetsIn_iff (a := a) hω
  have hfinZ {E : ZFSet.{u}} := mem_finSubsetsIn_iff (a := E) hZ
  have hunion {E D : ZFSet.{u}} (hE : E ∈ b3FinSubsetsIn N Z) (hD : D ∈ b3FinSubsetsIn N Z) :
      E ∪ D ∈ b3FinSubsetsIn N Z := by
    obtain ⟨hE1, hE2⟩ := hfinZ.mp hE
    obtain ⟨hD1, hD2⟩ := hfinZ.mp hD
    exact hfinZ.mpr ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (fun h ↦ hE1 h) fun h ↦ hD1 h,
      finite_union hE2 hD2⟩
  refine ⟨c, hc, e, he, hcf, ⟨fun z hz ↦ ?_, hef.2⟩, fun n hn p hp q hq hpn hqn ↦ ?_,
    fun p q hpq n hn hqn z hz hqz ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hb).1⟩
  · obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨b, hb, D, hD, rfl⟩ := ZFSet.mem_prod.mp hq
    obtain rfl := hki.2 a ha b hb n hn ((hcm hp).mp hpn) ((hcm hq).mp hqn)
    have hr : ZFSet.pair a (E ∪ D) ∈ diagP N Z := ZFSet.pair_mem_prod.mpr ⟨ha, hunion hE hD⟩
    exact ⟨_, hr, (hcm hr).mpr ((hcm hp).mp hpn),
      diagLe_iff.mpr ⟨hr, hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        fun _ h h' ↦ (h' h).elim⟩,
      diagLe_iff.mpr ⟨hr, hq, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
        fun _ h h' ↦ (h' h).elim⟩⟩
  · obtain ⟨b, hb, D, hD, rfl⟩ := ZFSet.mem_prod.mp hpq.mem_left
    obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hpq.mem_right
    obtain ⟨hp, hq, hab, hED, hnew⟩ := diagLe_iff.mp hpq
    obtain rfl := hem hq hqz
    obtain ⟨hb1, hb2⟩ := hfinω.mp hb
    obtain ⟨hE1, hE2⟩ := hfinZ.mp hE
    -- For each new element choose a finite set of witnesses.
    have hw (m : ZFSet.{u}) (hm : m ∈ b ∧ m ∉ a) : ∃ w ∈ A,
        (∀ q O, ZFSet.pair q O ∈ w → ZFSet.pair m (ZFSet.pair q O) ∈ x) ∧ ¬ Fails d Q E w := by
      have h1 (y : ZFSet.{u}) (hy : y ∈ E) : ∃ v, ∃ q ∈ Q, ∃ z ∈ d.Z, ∃ O ∈ d.F,
          y = ZFSet.pair q z ∧ v = ZFSet.pair q O ∧ ZFSet.pair m v ∈ x ∧ Avoids O z := by
        obtain ⟨q, hq, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hZs (hE1 hy))
        obtain ⟨-, -, O, hO, hOx, hOz⟩ := (hSm m q z).mp (hnew m hm.1 hm.2 _ hy)
        exact ⟨_, q, hq, z, hz, O, hO, rfl, rfl, hOx, hOz⟩
      choose! f hf using h1
      have hfin : Set.Finite {v | ∃ y ∈ E, v = f y} :=
        (hE2.image f).subset fun v ⟨y, hy, hv⟩ ↦ ⟨y, hy, hv.symm⟩
      refine ⟨ZFSet.sep (fun v ↦ ∃ y ∈ E, v = f y) (ZFSet.prod Q d.F), (hAf _).mpr
        ⟨ZFSet.sep_subset, hfin.subset fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩, fun q O hv ↦ ?_, ?_⟩
      · obtain ⟨-, y, hy, hv⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨q', -, z', -, O', -, -, h1, h2, -⟩ := hf y hy
        exact hv ▸ h2
      · rintro ⟨q, hq, z, hz, hqz, hno⟩
        obtain ⟨q', hq', z', hz', O, hO, h1, h2, h3, h4⟩ := hf _ hqz
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact hno O hO (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hO⟩, _, hqz, h2.symm⟩) h4
    choose! w hwA hwx hwE using hw
    have hhf := isFunction_of_isFunc hhi.1
    have hwh {m : ZFSet.{u}} (hm : m ∈ b ∧ m ∉ a) : ZFSet.pair (w m) (apply h (w m)) ∈ h :=
      pair_apply_mem hhf (dom_eq_of_isFunc hhi.1 ▸ hwA m hm)
    let O := ZFSet.sep (fun n ↦ ∃ m, (m ∈ b ∧ m ∉ a) ∧ n = apply h (w m)) ZFSet.omega
    have hO : O ∈ d.F := by
      rw [hF, hfinω]
      refine ⟨ZFSet.sep_subset, (hb2.image fun m ↦ apply h (w m)).subset fun n hn ↦ ?_⟩
      obtain ⟨-, m, hm, rfl⟩ := ZFSet.mem_sep.mp hn
      exact ⟨m, hm.1, rfl⟩
    have hOav {D' : ZFSet.{u}} : Avoids O (diagLabel d Q A h D') ↔
        ∀ m, m ∈ b ∧ m ∉ a → ¬ Fails d Q D' (w m) := by
      constructor
      · intro hav m hm hfail
        have hmω := (ZFSet.pair_mem_prod.mp (hhi.1.1 (hwh hm))).2
        exact hav _ (ZFSet.mem_sep.mpr ⟨hmω, m, hm, rfl⟩)
          (ZFSet.mem_sep.mpr ⟨hmω, _, hwA m hm, hwh hm, hfail⟩)
      · intro hno n hn hn'
        obtain ⟨hnω, m, hm, rfl⟩ := ZFSet.mem_sep.mp hn
        obtain ⟨-, v, hv, hvn, hfail⟩ := ZFSet.mem_sep.mp hn'
        obtain rfl := hhi.2 v hv _ (hwA m hm) _ hnω hvn (hwh hm)
        exact hno m hm hfail
    refine ⟨O, hO, hOav.mpr hwE, fun r hr hrn z' _ hrz hOz ↦ ?_⟩
    obtain ⟨a', ha', E', hE', rfl⟩ := ZFSet.mem_prod.mp hr
    obtain rfl := hki.2 a ha a' ha' n hn ((hcm hq).mp hqn) ((hcm hr).mp hrn)
    obtain rfl := hem hr hrz
    have hr' : ZFSet.pair b (D ∪ E') ∈ diagP N Z := ZFSet.pair_mem_prod.mpr ⟨hb, hunion hD hE'⟩
    refine ⟨_, hr', diagLe_iff.mpr ⟨hr', hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h h' ↦ (h' h).elim⟩, diagLe_iff.mpr ⟨hr', hr, hab,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun m hm hma y hy ↦ ?_⟩⟩
    have hyZ := (hfinZ.mp hE').1 hy
    obtain ⟨q, hq', z, hz', rfl⟩ := ZFSet.mem_prod.mp (hZs hyZ)
    have h1 := hOav.mp hOz m ⟨hm, hma⟩
    simp only [Fails, not_exists, not_and, not_forall] at h1
    obtain ⟨U, hU, hUw, h2⟩ := h1 q hq' z hz' hy
    exact (hSm m q z).mpr ⟨hb1 hm, hyZ, U, hU, hwx m ⟨hm, hma⟩ q U hUw,
      fun i hi ↦ not_not.mp (h2 i hi)⟩

/-- In the last model, if the sections of a code at any finitely many points of `Z` have infinite
intersection, then some infinite set is almost contained in the section at each point of `Z`. -/
theorem Book.Ready.exists_almost_subset {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}}
    {I : ZFSet.{u}} {s : Prop} (hr : B.Ready d I s) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (hM₀ : M₀ ⊆ M.carrier) (hZ₀ : d.Z = powersetIn M₀ ZFSet.omega)
    (hF₀ : d.F = b3FinSubsetsIn M₀ ZFSet.omega) {Q x Z : ZFSet.{u}} (hQ : Q ∈ M₀)
    (hQc : IsCountableIn M₀ Q) (hx : x ∈ (M.extend _ hG).carrier)
    (hZ : Z ∈ (M.extend _ hG).carrier) (hZs : Z ⊆ ZFSet.prod Q d.Z)
    (hinf : ∀ E, E ⊆ Z → Set.Finite {e | e ∈ E} → ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧
      ∀ q z, ZFSet.pair q z ∈ E → Near d x q z m) :
    ∃ T ∈ (M.extend _ hG).carrier, IsInfiniteSubOmega T ∧ ∀ q z, ZFSet.pair q z ∈ Z →
      ∃ a : ZFSet.{u}, Set.Finite {m | m ∈ a} ∧ ∀ m ∈ T, m ∉ a → Near d x q z m := by
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hMN₀ := hM₀.trans hMN
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hω₀ : ZFSet.omega.{u} ∈ M₀ := omega_mem
  have h1 := aleph1In_mem (M := (M.extend _ hG).carrier)
  have h1c := isCardinalIn_aleph1In (M := (M.extend _ hG).carrier)
  have hω1 : ZFSet.omega ⊆ aleph1In (M.extend _ hG).carrier := omega_subset_alephNatIn 1
  have h1e : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hdN := hr.data.mono hMN
  have hdZ := hdN.Z
  have hdF := hdN.F
  have hQN := hMN₀ hQ
  rcases ZFSet.eq_empty_or_nonempty Z with rfl | ⟨e₀, he₀⟩
  · refine ⟨ZFSet.omega, hω, ⟨fun _ h ↦ h, fun n hn ↦ ?_⟩, fun q z h ↦
      (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨m, hm, hnm, -⟩ := hinf ∅ (fun _ h ↦ h) (by simp) n hn
    exact ⟨m, hm, hnm⟩
  -- The relation between numbers and points.
  have hSd : Definable1 (M.extend _ hG).carrier (fun y ↦ ∃ m ∈ ZFSet.omega, ∃ q ∈ Q, ∃ z ∈ d.Z,
      y = ZFSet.pair m (ZFSet.pair q z) ∧ ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair q O) ∈ x ∧
        ∀ i ∈ O, i ∉ z) := by zfdef
  have hS := sep_mem_of_definable hSd (prod_mem hω hZ)
  obtain ⟨S, hSe⟩ : ∃ S, S = ZFSet.sep (fun y ↦ ∃ m ∈ ZFSet.omega, ∃ q ∈ Q, ∃ z ∈ d.Z,
      y = ZFSet.pair m (ZFSet.pair q z) ∧ ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair q O) ∈ x ∧
        ∀ i ∈ O, i ∉ z) (ZFSet.prod ZFSet.omega Z) := ⟨_, rfl⟩
  rw [← hSe] at hS
  have hSm (m q z : ZFSet.{u}) : ZFSet.pair m (ZFSet.pair q z) ∈ S ↔
      m ∈ ZFSet.omega ∧ ZFSet.pair q z ∈ Z ∧ Near d x q z m := by
    rw [hSe, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hm, hqz⟩, m', -, q', -, z', -, he, h⟩
      obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact ⟨hm, hqz, h⟩
    · intro ⟨hm, hqz, h⟩
      obtain ⟨hq, hz⟩ := ZFSet.pair_mem_prod.mp (hZs hqz)
      exact ⟨⟨hm, hqz⟩, m, hm, q, hq, z, hz, rfl, h⟩
  -- The finite sets of pairs belong to the first model.
  have hF₀M : d.F ∈ M₀ := hF₀ ▸ b3FinSubsetsIn_mem hω₀
  have hZ₀M : d.Z ∈ M₀ := hZ₀ ▸ powersetIn_mem hω₀
  have hQF := prod_mem hQ hF₀M
  have hA₀ := b3FinSubsetsIn_mem hQF
  have hFc : IsCountableIn M₀ d.F := hF₀ ▸ b3_hasInjectionIn_finSubsetsIn hω₀ hω₀
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) isCountableIn_omega
  obtain ⟨h, hh, hhi⟩ : IsCountableIn M₀ (b3FinSubsetsIn M₀ (ZFSet.prod Q d.F)) :=
    b3_hasInjectionIn_finSubsetsIn hQF hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod hQ hF₀M hQc hFc)
  obtain ⟨c, hc, e, he, hL⟩ := exists_linked hdN hZ hS hQN (hMN₀ hA₀)
    (fun b ↦ mem_finSubsetsIn_iff hQF) (hMN₀ hh) hhi (by
      rw [hF₀]
      ext a
      rw [mem_finSubsetsIn_iff hω₀, mem_finSubsetsIn_iff hω]) hZs hSm fun E hE ↦ by
    obtain ⟨hE1, hE2⟩ := (mem_finSubsetsIn_iff hZ).mp hE
    have hQZ := prod_mem hQ hZ₀M
    have hE₀ : E ∈ M₀ := trans (b3FinSubsetsIn_mem hQZ)
      ((mem_finSubsetsIn_iff hQZ).mpr ⟨hE1.trans hZs, hE2⟩)
    have hD : Definable1 M₀ (fun n ↦ ∃ b ∈ b3FinSubsetsIn M₀ (ZFSet.prod Q d.F),
        ZFSet.pair b n ∈ h ∧ ∃ q ∈ Q, ∃ z ∈ d.Z, ZFSet.pair q z ∈ E ∧
          ∀ O ∈ d.F, ZFSet.pair q O ∈ b → ¬ ∀ i ∈ O, i ∉ z) := by zfdef
    have h2 := sep_mem_of_definable hD hω₀
    rw [hZ₀]
    exact (mem_powersetIn hω₀).mpr ⟨h2, ZFSet.sep_subset⟩
  -- Cardinalities.
  have hω1i := hasInjectionIn_of_subset hω hω1
  have hQ1 := hasInjectionIn_trans hQN hω h1 (hQc.in_larger_model hMN₀) hω1i
  have hdZ1 : HasInjectionIn (M.extend _ hG).carrier d.Z (aleph1In (M.extend _ hG).carrier) :=
    h1e ▸ hr.small.in_larger_model hMN
  have hZ1 := hasInjectionIn_trans hZ (prod_mem hQN hdZ) h1 (hasInjectionIn_of_subset hZ hZs)
    (hasInjectionIn_prod_of_bounds h1 h1c hω1 hQN hdZ hQ1 hdZ1)
  have hP1 : HasInjectionIn (M.extend _ hG).carrier (diagPoset _ Z S hZ hS).P
      (aleph1In (M.extend _ hG).carrier) :=
    hasInjectionIn_prod_of_bounds h1 h1c hω1 (b3FinSubsetsIn_mem hω) (b3FinSubsetsIn_mem hZ)
      (b3_hasInjectionIn_finSubsetsIn hω h1 h1c hω1 hω1i)
      (b3_hasInjectionIn_finSubsetsIn hZ h1 h1c hω1 hZ1)
  -- The dense sets.
  have hfinω {a : ZFSet.{u}} := mem_finSubsetsIn_iff (a := a) hω
  have hfinZ {E : ZFSet.{u}} := mem_finSubsetsIn_iff (a := E) hZ
  have hAN := b3FinSubsetsIn_mem hω
  have hDN := b3FinSubsetsIn_mem hZ
  have hωZ := prod_mem hω hZ
  have hP := diagP_mem hZ
  have hΔ : Definable1 (M.extend _ hG).carrier (fun y ↦ ∃ n ∈ ZFSet.omega, ∃ e ∈ Z,
      ∃ a ∈ b3FinSubsetsIn (M.extend _ hG).carrier ZFSet.omega,
        ∃ E ∈ b3FinSubsetsIn (M.extend _ hG).carrier Z,
          y = ZFSet.pair (ZFSet.pair n e) (ZFSet.pair a E) ∧ e ∈ E ∧ ∃ m ∈ a, n ∈ m) := by zfdef
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := hr.exists_filter hG (diagPoset _ Z S hZ hS)
    (hL.hasCCC hc) hP1 (.inl ⟨c, hc, e, he, hL⟩) hωZ
    (hasInjectionIn_prod_of_bounds h1 h1c hω1 hω hZ hω1i hZ1)
    (sep_mem_of_definable hΔ (prod_mem hωZ hP)) fun j hj p hp ↦ by
      obtain ⟨n, hn, e, he, rfl⟩ := ZFSet.mem_prod.mp hj
      obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨ha1, ha2⟩ := hfinω.mp ha
      obtain ⟨hE1, hE2⟩ := hfinZ.mp hE
      obtain ⟨m, hm, hnm, hmE⟩ := hinf E hE1 hE2 n hn
      have ha' : insert m a ∈ b3FinSubsetsIn (M.extend _ hG).carrier ZFSet.omega :=
        hfinω.mpr ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hm) fun h ↦ ha1 h,
          finite_insert ha2⟩
      have hE' : insert e E ∈ b3FinSubsetsIn (M.extend _ hG).carrier Z :=
        hfinZ.mpr ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ he) fun h ↦ hE1 h,
          finite_insert hE2⟩
      have hq := ZFSet.pair_mem_prod.mpr ⟨ha', hE'⟩
      refine ⟨_, diagLe_iff.mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun k hk hka y hy ↦ ?_⟩,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hq⟩, n, hn, e, he, _, ha', _, hE', rfl,
          ZFSet.mem_insert _ _, m, ZFSet.mem_insert _ _, hnm⟩⟩
      obtain rfl := (ZFSet.mem_insert_iff.mp hk).resolve_right hka
      obtain ⟨q, -, z, -, rfl⟩ := ZFSet.mem_prod.mp (hZs (hE1 hy))
      exact (hSm _ q z).mpr ⟨hm, hE1 hy, hmE q z hy⟩
  have hmeet (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (e : ZFSet.{u}) (he : e ∈ Z) :
      ∃ a E, ZFSet.pair a E ∈ H ∧ e ∈ E ∧ ∃ m ∈ a, n ∈ m := by
    obtain ⟨p, hp, hpd⟩ := hHm _ (ZFSet.pair_mem_prod.mpr ⟨hn, he⟩)
    obtain ⟨-, n', -, e', -, a, -, E, -, h1, h2⟩ := ZFSet.mem_sep.mp hpd
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨a, E, hp, h2⟩
  have hTd : Definable1 (M.extend _ hG).carrier (fun m ↦
      ∃ a ∈ b3FinSubsetsIn (M.extend _ hG).carrier ZFSet.omega,
        ∃ E ∈ b3FinSubsetsIn (M.extend _ hG).carrier Z, ZFSet.pair a E ∈ H ∧ m ∈ a) := by zfdef
  refine ⟨_, sep_mem_of_definable hTd hω, ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun q z hqz ↦ ?_⟩
  · obtain ⟨a, E, hp, -, m, hm, hnm⟩ := hmeet n hn e₀ he₀
    obtain ⟨ha, hE⟩ := ZFSet.pair_mem_prod.mp (hHP hp)
    exact ⟨m, ZFSet.mem_sep.mpr ⟨(hfinω.mp ha).1 hm, a, ha, E, hE, hp, hm⟩, hnm⟩
  · obtain ⟨a, E, hp, hqE, -⟩ := hmeet _ (zfNat_mem_omega 0) _ hqz
    refine ⟨a, (hfinω.mp (ZFSet.pair_mem_prod.mp (hHP hp)).1).2, fun m hm hma ↦ ?_⟩
    obtain ⟨-, b, -, D, -, hq, hmb⟩ := ZFSet.mem_sep.mp hm
    obtain ⟨r, hr, hrp, hrq⟩ := hHd _ hp _ hq
    obtain ⟨a', -, E', -, rfl⟩ := ZFSet.mem_prod.mp (hHP hr)
    obtain ⟨-, -, -, -, h1⟩ := diagLe_iff.mp hrp
    exact ((hSm m q z).mp (h1 m ((diagLe_iff.mp hrq).2.2.1 hmb) hma _ hqE)).2.2

end TopologyByExample.Forcing
