/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Rows

/-!
# Refining a label at a stage

Let `N` be a countable elementary submodel, and let `q` be a generic condition for `N` which forces
that names of double sequences in `N` avoid the bad tests, and that names of sequences are caught.
We express this by properties of the conditions below `q` and the tables of names.

We show that labels can be refined so that they fulfil a given task: the new condition belongs to a
given dense set, decides that a given sequence is caught, or the new table has a given row with a
new demand. The set of bad tests may be given by a name.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V} {T : TestSystem.{u}}
  {θ N R A W ρ D D' E F H X Z k p q r s u v w x y z a b : ZFSet.{u}}

/-! ### Bad tests given by names

The set of bad tests may belong to a generic extension. It is then described in the ground model by
a relation `B w a`, which means that the condition `w` makes the test `a` bad. -/

namespace Relative

variable {B : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Below `u` no value of the table at a place in `Z` is made bad. -/
def FreeOn (P : ForcingPoset V) (B : ZFSet.{u} → ZFSet.{u} → Prop)
    (E Z u : ZFSet.{u}) : Prop :=
  ∀ w, P.Le w u → ∀ z ∈ Z, ∀ a, ZFSet.pair w (ZFSet.pair z a) ∈ E → ¬ B w a

/-- Freeness passes to stronger conditions. -/
theorem FreeOn.mono (h : FreeOn P B E Z u) (hv : P.Le v u) : FreeOn P B E Z v :=
  fun w hw ↦ h w (hw.trans hv)

/-- Below `q` the names of double sequences in `N` avoid the bad tests, and the names of sequences
are caught. -/
structure GoodAt (T : TestSystem.{u}) (B : ZFSet.{u} → ZFSet.{u} → Prop) (R : ZFSet.{u})
    (P : ForcingPoset V) (N q : ZFSet.{u}) : Prop where
  avoid : ∀ ρ ∈ R, ∀ H ∈ N, Table P natPairs T.A (wide T.A ρ) H → ∀ u, P.Le u q → ∃ u', P.Le u' u ∧
    ∃ k : ℕ, ∀ i ≥ k, ∀ m ≥ i, ∀ w, P.Le w u' → ∀ a,
      ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a) ∈ H → ¬ B w a
  catch_ : ∀ t ∈ N, Table P ZFSet.omega T.B T.U t → ∀ u, P.Le u q → ∀ k : ℕ, ∃ u', P.Le u' u ∧
    ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair u' (ZFSet.pair (zfNat n) b) ∈ t

/-- The condition `p` decides the values of the table at the places in `Z` below `j`. -/
def Settles (D Z j p : ZFSet.{u}) : Prop := ∀ e ∈ j, ∀ m ∈ j, ZFSet.pair e m ∈ Z →
  ∃ a, ZFSet.pair p (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-! ### The selected condition -/

/-- Below a condition which avoids the bad tests in all sections from `i` on, we find a condition in
the submodel which meets the requirement with index `i`. -/
theorem exists_selected (hm : Model V θ N) (hPN : Has N P) (hQN : Has N Q) (hk : k ∈ N)
    (h : Proj P Q k) (hq : IsNGenericIn V P N q) {c i : ℕ} {C : ZFSet.{u}}
    (hE : Table P natPairs T.A C E) (hD' : Table Q natPairs T.A W D')
    (hsame : SameRows (zfNat c) D D')
    (hF : Table P ZFSet.omega Q.P X F) (hFN : F ∈ N)
    (hH : Table P (ZFSet.prod ZFSet.omega natPairs) T.A (lift₂ T.A W) H)
    (hFH : ∀ v i r, ZFSet.pair v (ZFSet.pair i r) ∈ F → Choice T.A P Q k E D D' p s v i r ∧
      Reads T.A P Q k (sec P.P T.A H i) D' v r)
    (hZ : ∀ z ∈ Z, ∃ e < c, ∃ m : ℕ, z = ZFSet.pair (zfNat e) (zfNat m)) (hci : c ≤ i)
    (haq : P.Le a q) (has : P.Le a s) (hfree : FreeOn P B E Z a)
    (hav : ∀ e < c, ∀ m ≥ i, ∀ w, P.Le w a → ∀ b, ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i)
      (ZFSet.pair (zfNat e) (zfNat m))) b) ∈ H → ¬ B w b) :
    ∃ a', P.Le a' a ∧ ∃ r, ∃ p' ∈ N, ZFSet.pair a' (ZFSet.pair (zfNat i) r) ∈ F ∧ Q.Le r p ∧
      Q.Le p' r ∧ P.Le a' (restrict p' k) ∧
      Reads T.A P Q k (sec P.P T.A H (zfNat i)) D' (restrict p' k) p' ∧
      FreeOn P B (sec P.P T.A H (zfNat i)) Z a' ∧ Settles D' Z (zfNat i) p' := by
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hω := omega_in hm hPN
  have hres := resSet_in hm hPN hQN hk
  have hiN : zfNat i ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
    (zfNat_mem_omega i)
  have hPN' := hPN
  obtain ⟨hPc, hPo⟩ := hPN
  obtain ⟨hQc, hQo⟩ := hQN
  have hi := zfNat_mem_omega.{u} i
  -- A member of the submodel which carries a choice.
  let Δ := ZFSet.sep (fun v ↦ ∃ r ∈ Q.P, ZFSet.pair v (ZFSet.pair (zfNat i) r) ∈ F) P.P
  have hΔ : Δ ∈ N := sep_mem_model hm hPc (by bdef hne)
  obtain ⟨d, hd, u, -, hua, hud⟩ := hq.2 Δ hΔ ZFSet.sep_subset (fun t ht ↦ by
    obtain ⟨v, r, h1, h2⟩ := hF.dense t ht _ hi
    exact ⟨v, ZFSet.mem_sep.mpr ⟨h1.mem_left, r, (hF.mem h2).2.2, h2⟩, h1⟩) a haq
  obtain ⟨hd, hdN⟩ := ZFSet.mem_inter.mp hd
  obtain ⟨r, hrN, hr⟩ := hm.pick (sep_mem_model hm hQc
    (R := fun r ↦ ZFSet.pair d (ZFSet.pair (zfNat i) r) ∈ F) (by bdef hne)) (by
      obtain ⟨-, r, hr, h1⟩ := ZFSet.mem_sep.mp hd
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h1⟩⟩)
  obtain ⟨hrQ, hdr⟩ := ZFSet.mem_sep.mp hr
  have hur := hF.down hud hdr
  obtain ⟨⟨hdrk, -, -⟩, hread⟩ := hFH _ _ _ hdr
  obtain ⟨-, -, hch⟩ := (hFH _ _ _ hur).1
  obtain ⟨hrp, hag⟩ : Q.Le r p ∧ Agree T.A E D u r (zfNat i) := by
    rcases hch with ⟨-, h1, h2⟩ | h1
    · exact ⟨h1, h2⟩
    · exact (h1 u hua.mem_left (.refl hua.mem_left) (hua.trans has)).elim
  -- The condition with restriction `d`.
  obtain ⟨p', hpN, hp⟩ := hm.pick (A := ZFSet.sep (fun x ↦ ZFSet.pair x r ∈ Q.le ∧
    ZFSet.pair x d ∈ resSet P Q k ∧ ∀ y ∈ Q.P, ZFSet.pair y r ∈ Q.le →
      (∀ t ∈ P.P, ZFSet.pair y t ∈ resSet P Q k → ZFSet.pair t d ∈ P.le) → ZFSet.pair y x ∈ Q.le)
    Q.P) (sep_mem_model hm hQc (by bdef hne)) (by
      obtain ⟨x, h1, h2, h3⟩ := h.meet hrQ hdrk
      exact ⟨x, ZFSet.mem_sep.mpr ⟨h1.mem_left, h1, (mem_resSet h).mpr ⟨h1.mem_left, h2.symm⟩,
        fun y hy h4 h5 ↦ h3 y h4 (h5 _ (h.res hy) ((mem_resSet h).mpr ⟨hy, rfl⟩))⟩⟩)
  obtain ⟨hpQ, hpr, hpd, huniv⟩ := ZFSet.mem_sep.mp hp
  obtain rfl := ((mem_resSet h).mp hpd).2
  have hpr : Q.Le p' r := hpr
  have hsec := table_sec hH hi
  -- The value at an old place.
  have hval {e m : ℕ} (he : e < c) (hmi : m < i)
      (hz : ZFSet.pair (zfNat e) (zfNat m) ∈ Z) : ∃ b, (∀ w, P.Le w u → ¬ B w b) ∧
        ZFSet.pair r (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) b) ∈ D' := by
    obtain ⟨b, -, h1, h2⟩ := hag _ (zfNat_mem_iff.mpr (he.trans_le hci)) _ (zfNat_mem_iff.mpr hmi)
    exact ⟨b, fun w hw ↦ hfree w (hw.trans hua) _ hz b (hE.down hw h1),
      (hsame r _ (zfNat_mem_iff.mpr he) _ b).mp h2⟩
  refine ⟨u, hua, r, p', hpN, hur, hrp, hpr, hud, fun j hj t ht hle ↦ ?_, fun w hw z hz b hb ↦ ?_,
    fun e he m hmi hz ↦ ?_⟩
  · obtain ⟨r', h1, h2, h3, h4⟩ := hread j hj t ht hle
    refine ⟨r', h1, huniv r' h1 h2 fun t' _ h5 ↦ ?_, h3, h4⟩
    obtain rfl := ((mem_resSet h).mp h5).2
    exact h3.trans hle
  · obtain ⟨e, he, m, rfl⟩ := hZ z hz
    rcases Nat.lt_or_ge m i with hmi | hmi
    · obtain ⟨b', h1, h2⟩ := hval he hmi hz
      obtain ⟨r', -, h3, h4, h5⟩ := hread _ hi w hw.mem_left (hw.trans hud)
      obtain ⟨b'', -, h6, h7⟩ := h5 _ (zfNat_mem_iff.mpr (he.trans_le hci)) _
        (zfNat_mem_iff.mpr hmi)
      obtain rfl := hD'.unique h7 (hD'.down h3 h2)
      obtain rfl := hsec.unique h6 (hsec.down h4 hb)
      exact h1 w hw
    · exact hav e he m hmi w (hw.trans hua) b ((mem_sec hH).mp hb)
  · obtain ⟨m, hm', rfl⟩ := mem_zfNat_nat_iff.mp hmi
    obtain ⟨e', he', m', h1⟩ := hZ _ hz
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨b, -, h4⟩ := hval he' hm' hz
    exact ⟨b, hD'.down hpr h4⟩

/-- A row of a table avoids the bad tests from some place on. -/
theorem GoodAt.exists_free (hG : GoodAt T B R P N q) (hm : Model V θ N) (hPN : Has N P)
    (hT : T.Mem N) (hW : Rated R W) (hE : Table P natPairs T.A W E) (hEN : E ∈ N) (c : ℕ)
    (hu : P.Le u q) :
    ∃ u', P.Le u' u ∧ ∃ k : ℕ, ∀ m ≥ k, ∀ w, P.Le w u' → ∀ a,
      ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat c) (zfNat m)) a) ∈ E →
        ¬ B w a := by
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  obtain ⟨hPc, hPo⟩ := hPN
  have hA := hT.A
  have hg := Model.prod_mem hm hω hω
  have hgA := Model.prod_mem hm hg hA
  have hc := zfNat_mem_omega.{u} c
  have hcN : zfNat c ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne hc
  obtain ⟨ρ, hρ, hρW⟩ := hW _ hc
  let K (r y a : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, y = ZFSet.pair i m ∧
    ∃ z ∈ natPairs, z = ZFSet.pair (zfNat c) m ∧ ZFSet.pair r (ZFSet.pair z a) ∈ E
  have hK {r i m a} : K r (ZFSet.pair i m) a ↔ i ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧
      ZFSet.pair r (ZFSet.pair (ZFSet.pair (zfNat c) m) a) ∈ E := by
    constructor
    · rintro ⟨i', hi, m', hm, h1, z, -, rfl, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨hi, hm, h2⟩
    · rintro ⟨hi, hm, h⟩
      exact ⟨i, hi, m, hm, rfl, _, ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩, rfl, h⟩
  have hH : Table P natPairs T.A (wide T.A ρ) (tabSet P.P natPairs T.A K) := by
    refine table_tabSet ?_ ?_ ?_ ?_
    · rintro v w y a hle ⟨i, hi, m, hm, rfl, z, hz, h1, h⟩
      exact ⟨i, hi, m, hm, rfl, z, hz, h1, hE.down hle h⟩
    · rintro v y a b ⟨i, hi, m, hm, rfl, z, hz, rfl, h⟩ h'
      exact hE.unique h (hK.mp h').2.2
    · rintro v y a ⟨i, hi, m, hm, rfl, z, hz, rfl, h⟩
      exact mem_wide.mpr ⟨hi, hm, (hE.mem h).2.2, hρW _ _ (hE.small h)⟩
    · intro v hv y hy
      obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨w, a, h1, h2⟩ := hE.dense v hv _ (ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩)
      exact ⟨w, h1, a, (hE.mem h2).2.2, hK.mpr ⟨hi, hm, h2⟩⟩
  obtain ⟨u', hu', k, hk⟩ :=
    hG.avoid ρ hρ _ (sep_mem_model hm (Model.prod_mem hm hPc (Model.prod_mem hm hg hA))
    (by unfold K; bdef hne)) hH u hu
  refine ⟨u', hu', k, fun m hmk w hw a ha ↦ hk k le_rfl m hmk w hw a (mem_tabSet.mpr ?_)⟩
  exact ⟨hw.mem_left, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega m⟩,
    (hE.mem ha).2.2, hK.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega m, ha⟩⟩

/-- Finitely many rows of all sections avoid the bad tests from the index of the section on. -/
theorem GoodAt.exists_avoid (hG : GoodAt T B R P N q) (hm : Model V θ N) (hPN : Has N P)
    (hT : T.Mem N) (hW : Rated R W) (hH : Table P (ZFSet.prod ZFSet.omega natPairs) T.A
    (lift₂ T.A W) H)
    (hHN : H ∈ N) (c : ℕ) (hu : P.Le u q) :
    ∃ u', P.Le u' u ∧ ∃ k : ℕ, ∀ i ≥ k, ∀ e < c, ∀ m ≥ i, ∀ w, P.Le w u' → ∀ b,
      ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat e) (zfNat m))) b) ∈ H →
        ¬ B w b := by
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  obtain ⟨hPc, hPo⟩ := hPN
  have hA := hT.A
  have hg := Model.prod_mem hm hω hω
  have hgA := Model.prod_mem hm hg hA
  have hog := Model.prod_mem hm hω hg
  induction c with
  | zero => exact ⟨u, .refl hu.mem_left, 0, fun _ _ e he ↦ by omega⟩
  | succ c ih =>
    obtain ⟨u₁, h1, k₁, h2⟩ := ih
    have hc := zfNat_mem_omega.{u} c
    have hcN : zfNat c ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
      hc
    obtain ⟨ρ, hρ, hρW⟩ := hW _ hc
    let K (r y a : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, y = ZFSet.pair i m ∧
      ∃ x ∈ natPairs, x = ZFSet.pair (zfNat c) m ∧ ∃ z ∈ ZFSet.prod ZFSet.omega natPairs,
        z = ZFSet.pair i x ∧ ZFSet.pair r (ZFSet.pair z a) ∈ H
    have hK {r i m a} : K r (ZFSet.pair i m) a ↔ i ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧
        ZFSet.pair r (ZFSet.pair (ZFSet.pair i (ZFSet.pair (zfNat c) m)) a) ∈ H := by
      constructor
      · rintro ⟨i', hi, m', hm, h1, x, -, rfl, z, -, rfl, h2⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨hi, hm, h2⟩
      · rintro ⟨hi, hm, h⟩
        have hx := ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩
        exact ⟨i, hi, m, hm, rfl, _, hx, rfl, _, ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, rfl, h⟩
    have hK' : Table P natPairs T.A (wide T.A ρ) (tabSet P.P natPairs T.A K) := by
      refine table_tabSet ?_ ?_ ?_ ?_
      · rintro v w y a hle ⟨i, hi, m, hm, rfl, x, hx, h1, z, hz, h2, h⟩
        exact ⟨i, hi, m, hm, rfl, x, hx, h1, z, hz, h2, hH.down hle h⟩
      · rintro v y a b ⟨i, hi, m, hm, rfl, x, hx, rfl, z, hz, rfl, h⟩ h'
        exact hH.unique h (hK.mp h').2.2
      · rintro v y a ⟨i, hi, m, hm, rfl, x, hx, rfl, z, hz, rfl, h⟩
        exact mem_wide.mpr ⟨hi, hm, (hH.mem h).2.2,
          hρW _ _ (mem_lift₂.mp (hH.small h)).2.2.2⟩
      · intro v hv y hy
        obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hy
        obtain ⟨w, a, h1, h2⟩ := hH.dense v hv _ (ZFSet.pair_mem_prod.mpr
          ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hc, hm⟩⟩)
        exact ⟨w, h1, a, (hH.mem h2).2.2, hK.mpr ⟨hi, hm, h2⟩⟩
    obtain ⟨u₂, h3, k₂, h4⟩ := hG.avoid ρ hρ _ (sep_mem_model hm
      (Model.prod_mem hm hPc (Model.prod_mem hm hg hA)) (by unfold K; bdef hne)) hK' u₁
      (h1.trans hu)
    refine ⟨u₂, h3.trans h1, max k₁ k₂, fun i hi e he m hmi w hw b hb ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
    · exact h2 i (le_trans (le_max_left _ _) hi) e he m hmi w (hw.trans h3) b hb
    · exact h4 i (le_trans (le_max_right _ _) hi) m hmi w hw b (mem_tabSet.mpr ⟨hw.mem_left,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩, (hH.mem hb).2.2,
        hK.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m, hb⟩⟩)

/-- **Selection.** Let `q` be a good generic condition at a stage. Below each condition which
supports a label there is a condition which supports a refined label, and the refined label fulfils
the given task. -/
theorem select (hm : Model V θ N) (hPN : Has N P) (hQN : Has N Q) (hk : k ∈ N)
    (h : Proj P Q k) (hT : T.Mem N) (hRN : R ∈ N) (hq : IsNGenericIn V P N q)
    (hG : GoodAt T B R P N q) {c : ℕ}
    (hW : Rated R W) (hWN : W ∈ N) (hD : Table Q natPairs T.A W D) (hDN : D ∈ N)
    (hE : Table P natPairs T.A W E) (hEN : E ∈ N)
    (hZN : Z ∈ N) (hZ : Demand (zfNat c) Z) (hp : p ∈ Q.P) (hpN : p ∈ N)
    (hsN : restrict p k ∈ N) (hr : Reads T.A P Q k E D (restrict p k) p) (haq : P.Le a q)
    (has : P.Le a (restrict p k)) (hfree : FreeOn P B E Z a) (hx : x ∈ N) (j : ℕ) :
    ∃ a', P.Le a' a ∧ ∃ p' ∈ N, ∃ W' ∈ N, ∃ D' ∈ N, ∃ E' ∈ N, ∃ Z' ∈ N, Q.Le p' p ∧
      Rated R W' ∧ Table Q natPairs T.A W' D' ∧ Table P natPairs T.A W' E' ∧
      Demand (zfNat (c + 1)) Z' ∧
      Reads T.A P Q k E' D' (restrict p' k) p' ∧ P.Le a' (restrict p' k) ∧
      FreeOn P B E' Z' a' ∧ Z ⊆ Z' ∧ SameRows (zfNat c) D D' ∧
      Settles D' Z (zfNat j) p' ∧ Done T R Q x (zfNat j) (zfNat c) D' p' := by
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hg := Model.prod_mem hm hω hω
  have hA := hT.A
  have hB := hT.B
  have hgA := Model.prod_mem hm hg hA
  have hωB := Model.prod_mem hm hω hB
  have nat (n : ℕ) : zfNat n ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne (zfNat_mem_omega n)
  obtain ⟨W', hWN', hW', D', hDN', hD', hsame, hrow⟩ :=
    exists_row hm hω hQN hT hRN hW hWN hD hDN hx c
  obtain ⟨X₁, hX₁, h1⟩ := exists_requires_dense hm hω hQN hx
  obtain ⟨X₂, hX₂, h2⟩ := exists_requires_value (U := T.U) hm hω hQN hB hx
  have hX := hX₁.inter hm hX₂
  obtain ⟨F, hFN, H, hHN, hF, hH, hFH⟩ := exists_plans hm hPN hQN hk h hA hWN' hD hDN
    hD' hDN' hE hEN has.mem_right hsN hp hpN hr hX.mem hX.down hX.dense
  obtain ⟨a₁, ha₁, k₁, hk₁⟩ := hG.exists_avoid hm hPN hT hW' hH hHN c haq
  -- The index.
  obtain ⟨a₂, ha₂, n, hn, hhit⟩ : ∃ a₂, P.Le a₂ a₁ ∧ ∃ n ≥ max k₁ (max c j),
      Table Q ZFSet.omega T.B T.U x → ∃ b ∈ T.hit, ∃ r, ZFSet.pair a₂ (ZFSet.pair (zfNat n) r) ∈ F ∧
        ZFSet.pair r (ZFSet.pair (zfNat n) b) ∈ x := by
    by_cases hc : Table Q ZFSet.omega T.B T.U x
    · obtain ⟨hPc, hPo⟩ := hPN
      have hQc := hQN.carrier
      let K (u i b : ZFSet.{u}) : Prop := ∃ r ∈ Q.P, ZFSet.pair u (ZFSet.pair i r) ∈ F ∧
        ZFSet.pair r (ZFSet.pair i b) ∈ x
      have hK' : Table P ZFSet.omega T.B T.U (tabSet P.P ZFSet.omega T.B K) := by
        refine table_tabSet ?_ ?_ ?_ ?_
        · rintro v w i b hle ⟨r, hr, h3, h4⟩
          exact ⟨r, hr, hF.down hle h3, h4⟩
        · rintro v i b b' ⟨r, hr, h3, h4⟩ ⟨r', hr', h3', h4'⟩
          obtain rfl := hF.unique h3 h3'
          exact hc.unique h4 h4'
        · rintro v i b ⟨r, hr, h3, h4⟩
          exact hc.small h4
        · intro v hv i hi
          obtain ⟨w, r, h3, h4⟩ := hF.dense v hv i hi
          obtain ⟨b, hb, h5⟩ := h2 i r (ZFSet.mem_sep.mp (hF.small h4)).2 hc
          exact ⟨w, h3, b, hb, r, (hF.mem h4).2.2, h4, h5⟩
      obtain ⟨a₂, h3, n, hn, b, hb, h4⟩ := hG.catch_ _ (sep_mem_model hm
        (Model.prod_mem hm hPc (Model.prod_mem hm hω hB)) (by unfold K; bdef hne)) hK' a₁
        (ha₁.trans haq)
          (max k₁ (max c j))
      obtain ⟨-, -, -, r, -, h5, h6⟩ := mem_tabSet.mp h4
      exact ⟨a₂, h3, n, hn, fun _ ↦ ⟨b, hb, r, h5, h6⟩⟩
    · exact ⟨a₁, .refl ha₁.mem_left, _, le_rfl, fun h ↦ (hc h).elim⟩
  have hn₁ : k₁ ≤ n := le_trans (le_max_left _ _) hn
  have hn₂ : c ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn₃ : j ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  have ha₂' := ha₂.trans ha₁
  obtain ⟨a₃, ha₃, r, p', hpN', hrF, hrp, hpr, hap, hread, hfr, hsafe⟩ := exists_selected hm hPN hQN
    hk h hq hE hD' hsame hF hFN hH hFH (Z := Z) (fun z hz ↦ by
      obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
      obtain ⟨e, he', rfl⟩ := mem_zfNat_nat_iff.mp (hZ.row _ _ hz)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨e, he', m, rfl⟩) hn₂ (ha₂'.trans haq) (ha₂'.trans has) (hfree.mono ha₂')
    fun e he m hmn w hw b hb ↦ hk₁ n hn₁ e he m hmn w (hw.trans ha₂) b hb
  -- The new table and the demand for the new row.
  let E' := sec P.P T.A H (zfNat n)
  have hnN := nat n
  have hcN := nat c
  have hEN' : E' ∈ N := by
    have hPc := hPN.carrier
    have hog := Model.prod_mem hm hω hg
    have hsec : E' = tabSet P.P natPairs T.A fun v x a ↦ ∃ y ∈ ZFSet.prod ZFSet.omega natPairs,
        y = ZFSet.pair (zfNat n) x ∧ ZFSet.pair v (ZFSet.pair y a) ∈ H := by
      unfold E' sec
      congr 1
      funext v x a
      refine propext ⟨fun h ↦ ⟨_, (hH.mem h).2.1, rfl, h⟩, ?_⟩
      rintro ⟨y, -, rfl, h⟩
      exact h
    rw [hsec]
    exact sep_mem_model hm (Model.prod_mem hm hPc (Model.prod_mem hm hg hA)) (by bdef hne)
  have hE' : Table P natPairs T.A W' E' := table_sec hH (zfNat_mem_omega n)
  obtain ⟨a₄, ha₄, m₀, hm₀⟩ := hG.exists_free hm hPN hT hW' hE' hEN' c
    (ha₃.trans (ha₂'.trans haq))
  have hmN := nat m₀
  let Z' := ZFSet.sep (fun z ↦ z ∈ Z ∨ ∃ m ∈ ZFSet.omega, z = ZFSet.pair (zfNat c) m ∧
    m ∉ zfNat m₀) natPairs
  have hZm {e m} : ZFSet.pair e m ∈ Z' ↔ ZFSet.pair e m ∈ Z ∨
      (e = zfNat c ∧ m ∈ ZFSet.omega ∧ m ∉ zfNat m₀) := by
    constructor
    · intro h
      refine (ZFSet.mem_sep.mp h).2.imp id ?_
      rintro ⟨m', h3, h4, h5⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      exact ⟨rfl, h3, h5⟩
    · rintro (h | ⟨rfl, h3, h4⟩)
      · exact ZFSet.mem_sep.mpr ⟨hZ.sub h, .inl h⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega c, h3⟩,
          .inr ⟨m, h3, rfl, h4⟩⟩
  have hZZ : Z ⊆ Z' := fun z hz ↦ ZFSet.mem_sep.mpr ⟨hZ.sub hz, .inl hz⟩
  have ha := ha₄.trans (ha₃.trans ha₂')
  refine ⟨a₄, ha, p', hpN', W', hWN', D', hDN', E', hEN', Z',
    sep_mem_model hm hg (by bdef hne), hpr.trans hrp, hW', hD', hE', ⟨ZFSet.sep_subset, ?_, ?_⟩,
    hread, ha₄.trans hap, fun w hw z hz b hb ↦ ?_, hZZ, hsame, fun e he m hm hz ↦ ?_, ⟨?_, ?_, ?_⟩⟩
  · intro e m h
    rcases hZm.mp h with h | ⟨rfl, -⟩
    · obtain ⟨e, he, rfl⟩ := mem_zfNat_nat_iff.mp (hZ.row _ _ h)
      exact zfNat_mem_iff.mpr (by omega)
    · exact zfNat_mem_iff.mpr (by omega)
  · intro e he
    obtain ⟨e, he', rfl⟩ := mem_zfNat_nat_iff.mp he
    rcases Nat.lt_succ_iff_lt_or_eq.mp he' with he | rfl
    · obtain ⟨k', h3, h4⟩ := hZ.bound _ (zfNat_mem_iff.mpr he)
      refine ⟨k', h3, fun m hm ↦ ?_⟩
      rw [hZm, h4 m hm, or_iff_left]
      rintro ⟨h5, -⟩
      exact he.ne (zfNat_injective h5)
    · refine ⟨_, zfNat_mem_omega m₀, fun m hm ↦ ?_⟩
      rw [hZm]
      constructor
      · rintro (h | h)
        · exact (ZFSet.mem_irrefl _ (hZ.row _ _ h)).elim
        · exact h.2.2
      · exact fun h ↦ .inr ⟨rfl, hm, h⟩
  · obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    rcases hZm.mp hz with hz | ⟨rfl, -, h3⟩
    · exact hfr w (hw.trans ha₄) _ hz b hb
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact hm₀ m (Nat.not_lt.mp fun h ↦ h3 (zfNat_mem_iff.mpr h)) w hw b hb
  · obtain ⟨e, he, rfl⟩ := mem_zfNat_nat_iff.mp he
    obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hm
    exact hsafe _ (zfNat_mem_iff.mpr (by omega)) _ (zfNat_mem_iff.mpr (by omega)) hz
  · intro hd
    obtain ⟨d, h3, h4⟩ := h1 _ _ (ZFSet.mem_sep.mp (hF.small hrF)).1 hd
    exact ⟨d, h3, hpr.trans h4⟩
  · intro hc
    obtain ⟨b, hb, r', h3, h4⟩ := hhit hc
    obtain rfl := hF.unique (hF.down ha₃ h3) hrF
    exact ⟨_, zfNat_mem_omega n, fun h ↦ by have := zfNat_mem_iff.mp h; omega, b, hb,
      hc.down hpr h4⟩
  · exact hrow

end Relative

/-- Below `u` no value of the table at a place in `Z` belongs to `bad`. -/
abbrev FreeOn (P : ForcingPoset V) (bad E Z u : ZFSet.{u}) : Prop :=
  Relative.FreeOn P (fun _ a ↦ a ∈ bad) E Z u

/-- Below `q` the names of double sequences in `N` avoid the bad tests of the system, and the names
of sequences are caught. -/
abbrev GoodAt (T : TestSystem.{u}) (R : ZFSet.{u}) (P : ForcingPoset V) (N q : ZFSet.{u}) : Prop :=
  Relative.GoodAt T (fun _ a ↦ a ∈ T.bad) R P N q

/-- **Selection in the submodel**, for a set of bad tests in the model. -/
theorem select (hm : Model V θ N) (hPN : Has N P) (hQN : Has N Q) (hk : k ∈ N)
    (h : Proj P Q k) (hT : T.Mem N) (hRN : R ∈ N) (hq : IsNGenericIn V P N q)
    (hG : GoodAt T R P N q) {c : ℕ}
    (hW : Rated R W) (hWN : W ∈ N) (hD : Table Q natPairs T.A W D) (hDN : D ∈ N)
    (hE : Table P natPairs T.A W E) (hEN : E ∈ N)
    (hZN : Z ∈ N) (hZ : Demand (zfNat c) Z) (hp : p ∈ Q.P) (hpN : p ∈ N)
    (hsN : restrict p k ∈ N) (hr : Reads T.A P Q k E D (restrict p k) p) (haq : P.Le a q)
    (has : P.Le a (restrict p k)) (hfree : FreeOn P T.bad E Z a) (hx : x ∈ N) (j : ℕ) :
    ∃ a', P.Le a' a ∧ ∃ p' ∈ N, ∃ W' ∈ N, ∃ D' ∈ N, ∃ E' ∈ N, ∃ Z' ∈ N, Q.Le p' p ∧
      Rated R W' ∧ Table Q natPairs T.A W' D' ∧ Table P natPairs T.A W' E' ∧
      Demand (zfNat (c + 1)) Z' ∧
      Reads T.A P Q k E' D' (restrict p' k) p' ∧ P.Le a' (restrict p' k) ∧
      FreeOn P T.bad E' Z' a' ∧ Z ⊆ Z' ∧ SameRows (zfNat c) D D' ∧
      Safe T.bad D' Z (zfNat j) p' ∧ Done T R Q x (zfNat j) (zfNat c) D' p' := by
  obtain ⟨a', h1, p', h2, W', h3, D', h4, E', h5, Z', h6, h7, h8, h9, h10, h11, h12, h13, h14, h15,
    h16, h17, h18⟩ := Relative.select (B := fun _ a ↦ a ∈ T.bad) hm hPN hQN hk h hT hRN hq
      hG hW hWN hD hDN hE hEN hZN hZ hp hpN hsN hr haq has hfree hx j
  refine ⟨a', h1, p', h2, W', h3, D', h4, E', h5, Z', h6, h7, h8, h9, h10, h11, h12, h13, h14, h15,
    h16, fun e he m hm' hz ↦ ?_, h18⟩
  -- The value is read at the condition `a'`, where the demands are met.
  obtain ⟨a₁, ha₁⟩ := h17 e he m hm' hz
  refine ⟨a₁, ?_, ha₁⟩
  obtain ⟨e, -, rfl⟩ := mem_zfNat_nat_iff.mp he
  obtain ⟨m, -, rfl⟩ := mem_zfNat_nat_iff.mp hm'
  obtain ⟨r, -, hr₁, hr₂, hag⟩ := h12 _ (zfNat_mem_omega (max e m + 1)) a' h1.mem_left h13
  obtain ⟨b, -, hb₁, hb₂⟩ := hag _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _))) _
    (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _)))
  obtain rfl := h9.unique (h9.down hr₁ ha₁) hb₂
  exact h14 _ hr₂ _ (h15 hz) _ hb₁

end TopologyByExample.Forcing.RandomGuess
