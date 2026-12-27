/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeProper
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.UnseparatedSteps.FarPoints
public import TopologyByExample.Forcing.UnseparatedSteps.HitStep
public import TopologyByExample.Forcing.UnseparatedSteps.SetNames
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# The forcing which codes a set keeps rows with two members

Let `q` be a relation on the natural numbers whose rows have at most two members, and let `H` be a
set which meets all sets in a countable elementary submodel `N` that meet all rows of `q`. We show
that below each condition in `N` of the forcing which codes a set there is a condition which is
generic over `N` and forces that `H` meets all sets in the extension of `N` that meet all rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open RowHitting
open LaverHitting (choices)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N Y q H C L el : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W}

/-- Every row of the relation has at most two members. -/
@[expose] def HasPairRows (q : ZFSet.{u}) : Prop :=
  ∀ m : ℕ, ∃ i₀ i₁ : ℕ, ∀ i : ℕ, ZFSet.pair (zfNat m) (zfNat i) ∈ q → i = i₀ ∨ i = i₁

/-! ### The requirements -/

/-- The condition belongs to the dense set with number `k`. -/
private def InDense (Q : ForcingPoset W) (N el k F : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ZFSet.pair k D ∈ el → D ⊆ Q.P → Q.IsDense D → F ∈ D

/-- The condition reads the name with number `k`. -/
private def ReadsName (Q : ForcingPoset W) (N el q C L k F : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ZFSet.pair k D ∈ el → SetTable Q q D → ReadsAt Q.P q C L D F

/-- The condition puts a member of `H` into the set with number `k`. -/
private def HitsName (Q : ForcingPoset W) (N el q H k F : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ZFSet.pair k D ∈ el → SetTable Q q D → ∃ i ∈ H, ∃ a ∈ Q.P, (∀ n ∈ F, n ∈ a) ∧
    ZFSet.pair a i ∈ D

/-- The requirements for the fusion. -/
private def Req (Q : ForcingPoset W) (N el q C L H : ZFSet.{u}) (z' : ℕ → ℕ → Bool)
    (e' : ℕ → Prop) (k : ℕ) (F : Set ℕ) : Prop :=
  (k % 4 = 0 → InDense Q N el (zfNat (k / 4)) (natSet F)) ∧
  (e' k → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' k) m) ∧
  (k % 4 = 2 → ReadsName Q N el q C L (zfNat (k / 4)) (natSet F)) ∧
  (k % 4 = 3 → HitsName Q N el q H (zfNat (k / 4)) (natSet F))

private theorem ar_req (hN : N ∈ W) (hel : el ∈ W) (hq : q ∈ W) (hC : C ∈ W) (hL : L ∈ W)
    (hH : H ∈ W) {z' : ℕ → ℕ → Bool} {e' : ℕ → Prop}
    (hz : Ar (reals W) fun p : ℕ × ℕ ↦ z' p.1 p.2 = true) (he : Ar (reals W) e') {b : Set ℕ}
    (hb : b ∈ reals W) :
    Ar (reals W) fun p : ℕ × ℕ ↦ Req Q N el q C L H z' e' p.1 (row b p.2) := by
  have hA := arithClosed_reals (V := W)
  have hP := Q.P_mem
  have hle := Q.le_mem
  have h0 := ar_definable (R := InDense Q N el) (by
    unfold InDense ForcingPoset.IsDense ForcingPoset.Le
    zfdef) hb
  have h2 := ar_definable (R := ReadsName Q N el q C L) (by
    unfold ReadsName SetTable ForcingPoset.Le ReadsAt PutsAt
    zfdef) hb
  have h3 := ar_definable (R := HitsName Q N el q H) (by
    unfold HitsName SetTable ForcingPoset.Le
    zfdef) hb
  have h4 := ar_treeOf hA hb
  have h5 := ar_lab hA hz
  have hdiv : Primrec fun j : ℕ ↦ j / 4 := Primrec.nat_div.comp .id (.const 4)
  have hmod : Primrec fun j : ℕ ↦ j % 4 := Primrec.nat_mod.comp .id (.const 4)
  obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
    s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h4, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, h5, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨R₀, hR₀, h0'⟩ : ∃ R : ℕ × ℕ → Prop, Ar (reals W) R ∧ ∀ k c,
    InDense Q N el (zfNat k) (natSet (row b c)) ↔ R (k, c) := ⟨_, h0, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨R₂, hR₂, h2'⟩ : ∃ R : ℕ × ℕ → Prop, Ar (reals W) R ∧ ∀ k c,
    ReadsName Q N el q C L (zfNat k) (natSet (row b c)) ↔ R (k, c) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨R₃, hR₃, h3'⟩ : ∃ R : ℕ × ℕ → Prop, Ar (reals W) R ∧ ∀ k c,
    HitsName Q N el q H (zfNat k) (natSet (row b c)) ↔ R (k, c) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun p : ℕ × ℕ ↦ (p.1 % 4 = 0 → R₀ (p.1 / 4, p.2)) ∧
      (e' p.1 → ∃ m : ℕ, ∀ t : Seq, T (p.2, t) → ∀ (i : ℕ) (v : Str), m ≤ i →
        t[i]? = some v → ¬ B ((p.1, i), v)) ∧ (p.1 % 4 = 2 → R₂ (p.1 / 4, p.2)) ∧
      (p.1 % 4 = 3 → R₃ (p.1 / 4, p.2)) := by arith hA [hR₀, hR₂, hR₃, hT, hB, he, hdiv, hmod]
  refine this.of_iff fun ⟨k, c⟩ ↦ ?_
  simp only [Req, h0', h2', h3']
  refine and_congr_right fun _ ↦ and_congr_left fun _ ↦ imp_congr_right fun _ ↦
    exists_congr fun m ↦ ?_
  simp only [← hTt, ← hBl]
  refine forall₂_congr fun t ht ↦ ⟨fun h6 ↦ ⟨ht, fun i hi h7 ↦ h6 i _ hi h7 rfl⟩, ?_⟩
  rintro ⟨-, h6⟩ i v hi hv rfl
  exact h6 i hi hv

/-- The point of a stage with index in the submodel is arithmetical in the submodel. -/
private theorem ar_ptX (h : IsGround V ι r U) (hm : ArithModel W θ N) (hr : r ∈ N)
    (hPV : powersetIn V ZFSet.omega ∈ N) {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) (hβN : β ∈ N) :
    Ar (reals N) fun i ↦ ptX (U β) i = true := by
  have hA := hm.arithClosed
  have h1 := ar_mem (h.stage_mem hm hr hPV hβ hβN)
  have : Ar (reals N) fun i : ℕ ↦ Nat.pair 2 i ∈ U β := by arith hA [h1, Primrec₂.natPair]
  exact this.of_iff fun i ↦ ptX_iff.symm

/-- **The enumerations for two submodels.** There is a light set which catches the sequences of both
submodels and controls the points which do not belong to them. -/
private theorem exists_lists_two (h : IsGround V ι r U) (hVW : V ⊆ W) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N)
    (hPV : powersetIn V ZFSet.omega ∈ N) {θ' N' P : ZFSet.{u}} (hm' : ArithModel W θ' N')
    (hr' : r ∈ N') (h1' : aleph1In V ∈ N') (hPV' : powersetIn V ZFSet.omega ∈ N') (hP : P ∈ W)
    (hY : Y ∈ W) {b : Set ℕ} (hb : b ∈ reals W)
    (hbN : ∀ G : Set ℕ, G ∈ reals N ↔ ∃ n, row b n = G) : ∃ S z z' f e e',
      Lists V W N P (points V U) (indices V Y) S z z' f e e' b ∧
      (∀ j, e' j → j % 4 = 1 ∧ ∃ l ∈ aleph1In V, l ∈ N ∧ l ∉ Y ∧ z' j = ptX (U l)) ∧
      (∀ j, f j → j % 4 = 0 ∧ ∃ β ∈ aleph1In V, β ∉ N ∧ z j = ptX (U β)) ∧
      Catches V (reals N') S z fun j ↦ ∃ β ∈ aleph1In V, β ∉ N' ∧ z j = ptX (U β) := by
  obtain ⟨δ₁, hδ₁, hc₁⟩ := exists_catches h hVW hc hm hr h1 hPV
  obtain ⟨δ₂, hδ₂, hc₂⟩ := exists_catches h hVW hc hm' hr' h1' hPV'
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨δ, hδ, hs₁, hs₂⟩ : ∃ δ ∈ aleph1In V, δ₁ ⊆ δ ∧ δ₂ ⊆ δ := by
    rcases (ho.mem hδ₁).mem_trichotomous (ho.mem hδ₂) with hlt | rfl | hlt
    · exact ⟨δ₂, hδ₂, (ho.mem hδ₂).isTransitive _ hlt, fun _ h ↦ h⟩
    · exact ⟨δ₁, hδ₁, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨δ₁, hδ₁, fun _ h ↦ h, (ho.mem hδ₁).isTransitive _ hlt⟩
  have hS : Small (reals V) (setS (U δ₁) ∪ setS (U δ₂)) := Small.union arithClosed_reals
    ⟨h.ar_setS hδ₁, h.small hδ₁⟩ ⟨h.ar_setS hδ₂, h.small hδ₂⟩
  obtain ⟨z, z', f, e, e', hL, he', hf⟩ := exists_lists_on h hVW hm hr hPV hP hY hδ hS
    (fun l hl hlδ ↦ by
      obtain ⟨n₁, hn₁⟩ := h.passes_setS hδ₁ hl fun h2 ↦ hlδ (hs₁ h2)
      obtain ⟨n₂, hn₂⟩ := h.passes_setS hδ₂ hl fun h2 ↦ hlδ (hs₂ h2)
      exact ⟨max n₁ n₂, fun k hk h2 ↦ h2.elim (hn₁ k (le_trans (le_max_left ..) hk))
        (hn₂ k (le_trans (le_max_right ..) hk))⟩)
    (fun z f hz ↦ (h.catches_far hδ₁ hc₁ hz).mono Set.subset_union_left) hb hbN
  exact ⟨_, z, z', f, e, e', hL, he', hf,
    (h.catches_far hδ₂ hc₂ fun _ h ↦ h).mono Set.subset_union_right⟩

/-! ### The fusion -/

section Fusion

variable (h : IsGround V ι r U) (hc : Catching V W U) (hm : ArithModel W θ N) (hr : r ∈ N)
  (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
  (hPW : powersetIn W ZFSet.omega ∈ N) (hY : Y ∈ W)
  (hP : IsCodes V W (points V U) (indices V Y) Q.P)
  (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hPN : Q.P ∈ N) (hLN : Q.le ∈ N)
  (hqN : q ∈ N) (hpair : HasPairRows q) (hH : H ∈ W)
  (hit : ∀ B ∈ N, MeetsSet q B → ∃ i ∈ B, i ∈ H)

include h hc hm hr h1 hPV hPW hY hP hle hPN hLN hqN hpair hH hit

/-- There are conditions which meet all requirements for the dense sets and the names in the
submodel. -/
private theorem exists_row_fusion (hel : el ∈ W) (hef : IsFunction el)
    (hen : ∀ k : ℕ, ∃ D ∈ N, ZFSet.pair (zfNat k) D ∈ el) {G₀ : Set ℕ} (hG₀ : G₀ ∈ reals N)
    (hGP : natSet G₀ ∈ Q.P) : ∃ G, natSet G ∈ Q.P ∧ G ⊆ G₀ ∧
      ∀ k : ℕ, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length → ∃ F ∈ reals N, natSet F ∈ Q.P ∧
        InDense Q N el (zfNat k) (natSet F) ∧ restrict (treeOf G) t ⊆ treeOf F ∧
        ∃ F' ∈ reals N, natSet F' ∈ Q.P ∧ HitsName Q N el q H (zfNat k) (natSet F') ∧
          restrict (treeOf G) t ⊆ treeOf F' := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hNW : N ∈ W := hm.model.elem.1
  have hPM := Q.P_mem
  obtain ⟨⟨C, hC, hCr⟩, L, hL, hLr⟩ := exists_rels hm
  obtain ⟨b, hb, hbN⟩ := exists_rows_eq (W := W) (X := ZFSet.sep (fun w ↦ w ⊆ ZFSet.omega) N)
    (sep_mem_of_definable (by zfdef) hNW) (fun w hw ↦ (ZFSet.mem_sep.mp hw).2)
    (isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hNW) hNW ZFSet.sep_subset
      hm.model.elem.2.1) ⟨_, ZFSet.mem_sep.mpr ⟨hω, fun _ h ↦ h⟩⟩
  have hbN' (G : Set ℕ) : G ∈ reals N ↔ ∃ n, row b n = G := by
    rw [← hbN, ZFSet.mem_sep, and_iff_left (natSet_subset _)]
    rfl
  -- the second submodel
  obtain ⟨θ', N', hm', hN'⟩ := TreePoset.exists_model_list (V := W) [primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, N, natSet b, H] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [primSet_mem, hP.sub h.mem, hP.sub aleph1In_mem, hP.sub (powersetIn_mem omega_mem),
        hNW, hb, hH]
  have hma : ArithModel W θ' N' := ⟨hm', hN' _ (by simp)⟩
  have hNN : N ⊆ N' := hm'.countable_subset (hN' _ (by simp)) hm.model.elem.2.1
  have hr' : r ∈ N' := hN' _ (by simp)
  have hPV' : powersetIn V ZFSet.omega ∈ N' := hN' _ (by simp)
  have hb' : natSet b ∈ N' := hN' _ (by simp)
  have hH' : H ∈ N' := hN' _ (by simp)
  obtain ⟨S, z, z', f, e, e', hLi, he', hf, hcat⟩ := exists_lists_two h hP.sub hc hm hr h1 hPV hma
    hr' (hN' _ (by simp)) hPV' hPM hY hb hbN'
  suffices hstep : ∀ k s, CodeCarries V Q.P S z f b k s →
      (∀ j, k = j + 1 → Req Q N el q C L H z' e' j (row b s.1)) →
      ∃ c a u, StepTo V Q.P S z z' f e b k s c a u ∧ Req Q N el q C L H z' e' k (row b c) by
    obtain ⟨G, -, hG, hGG, hk⟩ := hLi.exists_generic_of_steps hm hP hPN hPV
      (R := Req Q N el q C L H z' e') hstep
      (ar_req hNW hel (hm.model.trans hqN) (hm.model.trans hC) (hm.model.trans hL) hH hLi.near
        hLi.ar_e' hb) (fun j hj F _ hR ↦ hR.2.1 hj) hG₀ hGP
    refine ⟨G, hG, hGG, fun k ↦ ?_⟩
    obtain ⟨m, hm1⟩ := hk (4 * k)
    obtain ⟨m', hm2⟩ := hk (4 * k + 3)
    refine ⟨max m m', fun t ht hl ↦ ?_⟩
    obtain ⟨F, hF, hFP, hFR, hs⟩ := hm1 t ht (le_trans (le_max_left ..) hl)
    obtain ⟨F', hF', hFP', hFR', hs'⟩ := hm2 t ht (le_trans (le_max_right ..) hl)
    have h2 := hFR.1 (by omega)
    have h3 := hFR'.2.2.2 (by omega)
    rw [show 4 * k / 4 = k by omega] at h2
    rw [show (4 * k + 3) / 4 = k by omega] at h3
    exact ⟨F, hF, hFP, h2, hs, F', hF', hFP', h3, hs'⟩
  -- the steps
  intro k s hs hprev
  obtain ⟨D, hD, hkD⟩ := hen (k / 4)
  have huniq {D' : ZFSet.{u}} (h2 : ZFSet.pair (zfNat (k / 4)) D' ∈ el) : D' = D :=
    hef.2 _ _ _ h2 hkD
  have hDW := hm.model.trans hD
  have htriv : ∃ c a u, StepTo V Q.P S z z' f e b k s c a u ∧ True :=
    hs.exists_stepTo hm hP hPN hPV hLi (K := fun _ ↦ True)
      (by simpa using (show BDef N fun ρ ↦ ρ 1 = ρ 1 by bdef hne)) fun p hp ↦
        ⟨p, hp, fun _ h ↦ h, trivial⟩
  have hfour : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hfour with hk | hk | hk | hk
  · -- a dense set
    have hek : ¬ e' k := fun h2 ↦ by have := (he' k h2).1; omega
    by_cases hDd : D ⊆ Q.P ∧ Q.IsDense D
    · obtain ⟨c, a, u, hu, hcD⟩ := hs.exists_stepTo hm hP hPN hPV hLi (K := fun p ↦ p ∈ D)
        (by bdef hne) fun p hp ↦ by
          obtain ⟨d, hdD, hdp⟩ := hDd.2 p hp
          exact ⟨d, hDd.1 hdD, ((hle _ _).mp hdp).2.2, hdD⟩
      exact ⟨c, a, u, hu, fun _ D' _ h2 _ _ ↦ huniq h2 ▸ hcD, fun h2 ↦ (hek h2).elim,
        fun h2 ↦ by omega, fun h2 ↦ by omega⟩
    · obtain ⟨c, a, u, hu, -⟩ := htriv
      exact ⟨c, a, u, hu, fun _ D' _ h2 h3 h4 ↦ (hDd (huniq h2 ▸ ⟨h3, h4⟩)).elim,
        fun h2 ↦ (hek h2).elim, fun h2 ↦ by omega, fun h2 ↦ by omega⟩
  · -- a point outside `Y`
    by_cases hek : e' k
    · obtain ⟨-, l, hl, hlN, hlY, hz⟩ := he' k hek
      obtain ⟨K, hK, hKa⟩ := par_avoid.bdef hm (h.stage_mem hm hr hPV hl hlN)
      obtain ⟨c, a, u, hu, hcK⟩ := hs.exists_stepTo hm hP hPN hPV hLi
        (K := fun p ↦ ∀ y ∈ ZFSet.omega, K y p) (by
          have hK' : BDef N fun ρ ↦ K (ρ 0) (ρ 2) := bdef_reindex hK fun | 0 => 0 | _ => 2
          bdef hne [hK']) fun p hp ↦ by
          obtain ⟨F, rfl⟩ := exists_natSet (hP.omega p hp)
          obtain ⟨F', hFF, hFP, m, hm1⟩ := exists_avoiding h hP hp hl hlY
          refine ⟨_, hFP, fun y hy ↦ ?_, fun y hy ↦ by
            obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
            exact (hKa n F').mpr ⟨m, hm1⟩⟩
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
          exact zfNat_mem_natSet.mpr (hFF (zfNat_mem_natSet.mp hy))
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun _ ↦
        hz ▸ (hKa 0 _).mp (hcK _ (zfNat_mem_omega 0)), fun h2 ↦ by omega,
        fun h2 ↦ by omega⟩
    · obtain ⟨c, a, u, hu, -⟩ := htriv
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun h2 ↦ (hek h2).elim, fun h2 ↦ by omega,
        fun h2 ↦ by omega⟩
  · -- a name should be read
    have hek : ¬ e' k := fun h2 ↦ by have := (he' k h2).1; omega
    by_cases hDt : SetTable Q q D
    · obtain ⟨c, a, u, hu, hcD⟩ := hs.exists_stepTo hm hP hPN hPV hLi
        (K := fun p ↦ ReadsAt Q.P q C L D p) (by
          unfold ReadsAt PutsAt
          bdef hne) fun p hp ↦ by
          obtain ⟨F, rfl⟩ := exists_natSet (hP.omega p hp)
          obtain ⟨F', hFF, hFP, hFr⟩ := exists_readsSet h hc hY hPM hP (hm.model.trans hqN) hDW
            (fun R hR m hmω ↦ by
              obtain ⟨i, hi, hiq, a, ha, haR, haD⟩ := hDt R hR m hmω
              exact ⟨i, hi, hiq, a, ha, ((hle _ _).mp haR).2.2, haD⟩) hp
          refine ⟨_, hFP, fun y hy ↦ ?_, (readsAt_iff hCr hLr).mpr hFr⟩
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
          exact zfNat_mem_natSet.mpr (hFF (zfNat_mem_natSet.mp hy))
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun h2 ↦ (hek h2).elim,
        fun _ D' _ h2 _ ↦ huniq h2 ▸ hcD, fun h2 ↦ by omega⟩
    · obtain ⟨c, a, u, hu, -⟩ := htriv
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun h2 ↦ (hek h2).elim,
        fun _ D' _ h2 h3 ↦ (hDt (huniq h2 ▸ h3)).elim, fun h2 ↦ by omega⟩
  · -- a member of `H` should be put into the named set
    have hek : ¬ e' k := fun h2 ↦ by have := (he' k h2).1; omega
    by_cases hDt : SetTable Q q D
    · have h2 := (hprev (k - 1) (by omega)).2.2.1 (by omega) D hD
        (by rwa [show (k - 1) / 4 = k / 4 by omega]) hDt
      rw [readsAt_iff hCr hLr] at h2
      have hG := (hLi.rows _).mpr ⟨s.1, rfl⟩
      obtain ⟨R, hR, hRp⟩ := exists_puts_real hm hPN hD hG
      obtain ⟨c, a, u, hu, hcu, i, hiH, hiR⟩ := hs.exists_stepTo_hit hm hPW hP hLi hma hb' hcat
        (fun h3 ↦ by have := (hf k h3).1; omega)
        (fun j _ hfj ↦ by
          obtain ⟨-, β, hβ, -, hz⟩ := hf j hfj
          by_cases hβN : β ∈ N'
          · exact .inr (hz ▸ ar_ptX h hma hr' hPV' hβ hβN)
          · exact .inl ⟨β, hβ, hβN, hz⟩) hR hpair
        (fun m ↦ (h2 m).imp fun p hp r hr hl ↦ by
          obtain ⟨i, hi, hi'⟩ := hp r hr hl
          exact ⟨i, hi, (hRp r i).mpr hi'⟩)
        (fun r _ r' _ hrr i hi ↦ (hRp r' i).mpr (((hRp r i).mp hi).mono (cut_anti hrr))) hit
        ((ar_puts hma (hNN hPN) (hNN hD) (show row b s.1 ∈ reals N' from
          hNN (show natSet (row b s.1) ∈ N from hG))
          hH').of_iff fun r ↦ by simp only [hRp])
      obtain ⟨a', ha', h3, h4⟩ := (hRp u i).mp hiR
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun h2 ↦ (hek h2).elim, fun h2 ↦ by omega,
        fun _ D' _ h2 _ ↦ ⟨_, hiH, a', ha', hcu ▸ h3, huniq h2 ▸ h4⟩⟩
    · obtain ⟨c, a, u, hu, -⟩ := htriv
      exact ⟨c, a, u, hu, fun h2 ↦ by omega, fun h2 ↦ (hek h2).elim, fun h2 ↦ by omega,
        fun _ D' _ h2 h3 ↦ (hDt (huniq h2 ▸ h3)).elim⟩

/-- **Generic conditions which keep the set `H`**, for submodels which contain the parameters. -/
theorem exists_generic_row {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpN : p ∈ N) :
    ∃ S, Q.Le S p ∧ IsNGenericIn W Q N S ∧
      ∀ D ∈ N, SetTable Q q D → IsPredenseBelow Q (choices Q D H) S := by
  obtain ⟨el, hel, hef, hen, hes⟩ := exists_listing hm
  obtain ⟨G₀, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨G, hGP, hGG, hk⟩ := exists_row_fusion h hc hm hr h1 hPV hPW hY hP hle hPN hLN hqN hpair hH
    hit hel hef hen hpN hp
  refine ⟨_, (hle _ _).mpr ⟨hGP, hp, fun y hy ↦ ?_⟩, generic_of_fusion hP hle hGP
    fun D hD hDP hd ↦ ?_, fun D hD hDt R hR ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
    exact zfNat_mem_natSet.mpr (hGG (zfNat_mem_natSet.mp hy))
  · obtain ⟨k, hkD⟩ := hes D hD
    refine (hk k).imp fun m hm t ht hl ↦ ?_
    obtain ⟨F, hF, -, hFR, hs, -⟩ := hm t ht hl
    exact ⟨F, hF, hFR D hD hkD hDP hd, hs⟩
  · obtain ⟨hRP, -, hRG⟩ := (hle _ _).mp hR
    obtain ⟨R, rfl⟩ := exists_natSet (hP.omega R hRP)
    have hRG' : R ⊆ G := fun n hn ↦ zfNat_mem_natSet.mp (hRG (zfNat_mem_natSet.mpr hn))
    obtain ⟨k, hkD⟩ := hes D hD
    obtain ⟨m, hm⟩ := hk k
    have hRc := ((hP.mem R).mp hRP).2.2
    obtain ⟨t, ht, -, hl⟩ := hRc.exists_length hRc.root m
    obtain ⟨-, -, -, -, -, F, -, -, hF, hs⟩ := hm t (hRG' ht) hl
    obtain ⟨i, hi, a, ha, haF, haD⟩ := hF D hD hkD hDt
    have hcP := hP.cut_mem hRP ht
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hi, haD⟩, _, hcP, (hle _ _).mpr ⟨hcP, hRP, fun y hy ↦ ?_⟩,
      (hle _ _).mpr ⟨hcP, ha, fun y hy ↦ haF y ?_⟩⟩ <;>
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
    · exact zfNat_mem_natSet.mpr (cut_subset _ _ (zfNat_mem_natSet.mp hy))
    · obtain ⟨s, hs', rfl⟩ := zfNat_mem_natSet.mp hy
      exact zfNat_mem_natSet.mpr (hs ⟨hRG' hs'.1, hs'.2⟩)

end Fusion

/-! ### Row preservation -/

section

variable {M : CTM.{u}} (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hY : Y ∈ M.carrier)

/-- **The forcing which codes a set keeps rows with two members.** -/
theorem rowPreservingFor_codePoset (hpair : HasPairRows q) :
    RowPreservingFor M.carrier (codePoset h hVM hY) q := by
  by_cases hcount : IsCountableIn M.carrier (codePoset h hVM hY).P
  · exact rowPreserving_of_countable hcount q
  by_cases hc : Catching V M.carrier U
  swap
  · -- there is only one condition
    refine (hcount (CccPrecaliber.isCountableIn_of_finite (codePoset h hVM hY).P_mem ?_)).elim
    exact (Set.finite_singleton _).subset fun p hp ↦ (mem_codePoset_of_not h hVM hY hc).mp hp
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite (codePoset h hVM hY).P_mem fun hf ↦
    hcount (CccPrecaliber.isCountableIn_of_finite (codePoset h hVM hY).P_mem hf)
  obtain ⟨c, hcV, hcN⟩ := exists_fusion_param h
  have key : ProperPreservation.RowPreservingOn M.carrier (codePoset h hVM hY) q ∅ := by
    refine ProperIteration.rowPreservingOn_of_param hinj (pair_mem (hVM hcV)
      (powersetIn_mem omega_mem)) fun θ N hm hcN' hPN hLN hq _ H hH _ hit p hpN hp ↦ ?_
    obtain ⟨hcN', hPW⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hcN'
    obtain ⟨hm, hr, h1, hPV⟩ := hcN M.carrier θ N hm hcN'
    exact exists_generic_row h hc hm hr h1 hPV hPW hY (isCodes_codePoset h hVM hY hc)
      (fun _ _ ↦ codePoset_le h hVM hY) hPN hLN hq hpair hH hit hp hpN
  exact key.rowPreservingFor

end

end TopologyByExample.Forcing.RandomGuess
