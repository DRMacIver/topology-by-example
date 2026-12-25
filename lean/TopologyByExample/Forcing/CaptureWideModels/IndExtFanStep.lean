/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanElem
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTree
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeDone
public import TopologyByExample.Forcing.CaptureTheta.FanUltraProps
public import TopologyByExample.Forcing.CaptureTheta.FamilyLift
public import TopologyByExample.Forcing.CaptureTheta.CodeReading
public import TopologyByExample.Forcing.CaptureTheta.DetCodeOps
public import TopologyByExample.Forcing.CaptureRank.Borel

/-!
# Laver-fan (`L`) elementary genericity, `HasIndExt`, and `IndExtState.step_fan`

Completes the Case 1 Laver-fan (`L`) successor step on `IndExtState` without
modifying `IndExtReadTower.lean` or `IndExtFanElem.lean`:

1. `readMatches_both_of_tower`: thin wrapper around `exists_goodCodeDec_in_N`
   producing a single Cantor-code name `C_name ∈ N` that reads `q ∈ P_n ∩ N`
   both in `W₀` against `G_x` (`q ∈ G_x ↔ x ∈ A`) and in every full generic
   extension `W₁ = M[G₁]` extending `G₀` (`q ∈ G₁ ↔ evalCodeOn W₁ n C z_n`).
2. `evalLaverNice_mem_fanPoset` & `coupleFanFilter_directed`: shows every
   evaluated `laverNiceB` tree lies in `F₀.poset.P` (using `familyLift`,
   `pairOfUltraFam`, `N[G₀ ∩ N] ≺ H(θ)^{W₀}`, and `avoids_nonpos_of_elem_ccc`),
   and proves directedness of `coupleFanFilter` via `Stem.inter`, `Stem.cone`,
   and `CaptureIteration.Table.indexes.2.2`.
3. `fan_winning_tree_hit` & `coupleFanFilter_isElemGeneric`: proves `N`-genericity
   of `coupleFanFilter` via `CaptureRank.chain`, `LargeTransfer`, and
   `Tools.couple_isElemGeneric_of_maxAntichain`.
4. `G₀'_elem_eq_couple_fan`, `indGenAt_fan_step`, `elemExtAt_fan_step`,
   `hasIndExt_fan_step`, and `IndExtState.step_fan`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Dual condition reading (`G_x` in `W₀` and `G₁` in `W₁`) -/

/-- `HThetaFormula` for `ZFSet.pair (a ρ) (b ρ) ∈ c ρ`. -/
private theorem htheta_pair_mem_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

/-- `HThetaFormula` for bounded universal quantifier over a term `a ρ`. -/
private theorem htheta_ball_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∀ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).imp hP)).of_iff
    fun ρ hρ ↦ forall_congr' fun _ ↦
      ⟨fun h hz ↦ h (heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz) hz,
       fun h _ hz ↦ h hz⟩

/-- `HThetaFormula` for bounded existential quantifier over a term `a ρ`. -/
private theorem htheta_bex_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∃ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).and hP)).of_iff
    fun ρ hρ ↦ exists_congr fun _ ↦
      ⟨fun ⟨_, hz, hp⟩ ↦ ⟨hz, hp⟩,
       fun ⟨hz, hp⟩ ↦ ⟨heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz, hz, hp⟩⟩

/-- `HThetaFormula` for `ForcesInNice` with arbitrary `HThetaTerm` arguments. -/
private theorem htheta_forcesInNice_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tL tR tp tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm M θ tP) (hL : HThetaTerm M θ tL) (hR : HThetaTerm M θ tR)
    (hp : HThetaTerm M θ tp) (hu : HThetaTerm M θ tu) :
    HThetaFormula M θ fun ρ ↦
      tp ρ ∈ tP ρ ∧ ∀ q ∈ tP ρ, ZFSet.pair q (tp ρ) ∈ tL ρ →
        ∃ r ∈ tP ρ, ZFSet.pair r q ∈ tL ρ ∧
          ∃ w ∈ tP ρ, ZFSet.pair r w ∈ tL ρ ∧ ZFSet.pair (tu ρ) w ∈ tR ρ :=
  (HThetaFormula.mem hp hP).and
    (htheta_ball_fs hθM hθReg hP
      ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) hp.shift hL.shift).imp
        (htheta_bex_fs hθM hθReg hP.shift
          ((htheta_pair_mem_fs hθM hθReg hωθ
              (HThetaTerm.var 0) (HThetaTerm.var 1) hL.shift.shift).and
            (htheta_bex_fs hθM hθReg hP.shift.shift
              ((htheta_pair_mem_fs hθM hθReg hωθ
                  (HThetaTerm.var 1) (HThetaTerm.var 0) hL.shift.shift.shift).and
                (htheta_pair_mem_fs hθM hθReg hωθ
                  hu.shift.shift.shift (HThetaTerm.var 0) hR.shift.shift.shift)))))))

/-- `HThetaTerm` for `snocSeq t k = insert (ZFSet.pair (dom t) k) t`. -/
private theorem hthetaTerm_snocSeq_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tt tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ tt) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ (fun ρ ↦ snocSeq (tt ρ) (tk ρ)) :=
  (HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 ht) hk) ht).of_eq
    fun _ _ ↦ rfl

/-- Any `ZFFormula` realized over a set `H ∈ M` is definable over `M` (as a unary predicate
with fixed tail parameters `σ` in `M`). -/
private theorem definable1_realize_set_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    Definable1 M fun p ↦ Realize { z | z ∈ H } φ (envCons p σ) := by
  have hrel : ∀ ψ : ZFFormula, DefinablePred M fun ρ ↦ Realize { z | z ∈ H } ψ ρ := by
    intro ψ; induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih
  obtain ⟨ψ, τ, hτ, hψ⟩ := hrel φ
  let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
  refine ⟨ψ.reindex fun i ↦ if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1,
    τ', fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _], fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have heq : (interleave ρ τ' ∘ fun i ↦
      if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1) =
      interleave (envCons (ρ 0) σ) τ := funext fun i ↦ by
    cases i with
    | zero => rfl
    | succ m =>
      change interleave ρ τ' (if (m + 1) % 2 = 0 then 2 * (m + 1) - 3 else 2 * (m + 1) + 1) = _
      by_cases he : (m + 1) % 2 = 0
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * (k + 1) := ⟨m / 2, by omega⟩
        simp only [hk, Nat.mul_mod_right, ↓reduceIte]
        have hidx : 2 * (2 * (k + 1)) - 3 = 2 * (2 * k) + 1 := by omega
        rw [hidx, interleave_odd, interleave_even]
        simp [τ', envCons_succ]
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * k + 1 := ⟨m / 2, by omega⟩
        simp only [hk, Nat.add_mod, Nat.mul_mod_right, Nat.zero_add,
          show (1 : ℕ) % 2 ≠ 0 by omega, ↓reduceIte]
        rw [interleave_odd, interleave_odd]
        simp [τ', Nat.add_div_of_dvd_right (by omega : 2 ∣ 2 * k)]
  rw [heq]
  exact hψ (envCons (ρ 0) σ) fun i ↦ by cases i <;> [exact hρ 0; exact hσ _]

/-- Generic `N`-reflection of `ZFSet.sep P A ∈ N` from a realized `ZFFormula`. -/
private theorem sep_mem_N_of_realize {M : CTM.{u}} {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    {P : ZFSet.{u} → Prop} {φ : ZFFormula}
    (hiff : ∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M.carrier θ } φ
      (envCons r (envOfList l))) :
    ZFSet.sep P A ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hPm : ZFSet.sep P A ∈ M.carrier := by
    have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r (envOfList l))) A :=
      ZFSet.ext fun r ↦ by simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
    rw [heq]
    exact sep_mem_of_definable (definable1_realize_set_fs (heredCardLtIn_mem hθM) φ
      fun k ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl k))).1)
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  exact elemSubmodel_sep_mem hEl hH (φ := φ) (envOfList_mem_N h0N hl) hAN
    (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset)
    ZFSet.sep_subset fun r hr ↦ by
      rw [ZFSet.mem_sep]; exact ⟨fun ⟨_, h⟩ ↦ (hiff r hr).mp h, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩

/-- Helper: `finSeqs ZFSet.omega ⊆ N` whenever `∅ ∈ N`. -/
private theorem finSeqs_sub_N_fs {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N) :
    finSeqs ZFSet.omega.{u} ⊆ N := by
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ n : ℕ, ∀ t, ZFSet.IsFunc (zfNat n) ZFSet.omega.{u} t → t ∈ N := by
    intro n; induction n with
    | zero =>
      intro t ht
      have hte : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact hte ▸ h0N
    | succ n ih =>
      intro t ht
      have hsub : restrict t (zfNat n) ∈ N := ih _ ⟨fun z hz ↦ by
        obtain ⟨hzt, l, hl, y, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (ht.1 hzt)).2⟩,
        fun i hi ↦ by
          obtain ⟨y, hy, hu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩, fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩⟩
      obtain ⟨y, hy, hu⟩ := ht.2 (zfNat n) (ZFSet.mem_insert (zfNat n) (zfNat n))
      have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl
        (hωsub (zfNat_mem_omega n)) (hωsub (ZFSet.pair_mem_prod.mp (ht.1 hy)).2)
      have heq : t = insert (ZFSet.pair (zfNat n) y) (restrict t (zfNat n)) :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
          · rw [hu w hz]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩),
          fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hy) fun hr ↦ (mem_restrict.mp hr).1⟩
      rw [heq]; exact elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact haux n t htf

/-- Soundness of `leafPos`/`leafNeg` for `On (zfNat n) y a` over any transitive model `W`. -/
private theorem leaf_sound_on_fs {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k y a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) y a) :
    (a ∈ leafPos s c n i j k → apply (apply y i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply y i) j ≠ k) := by
  have hyi : apply y i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hy) hi
  obtain ⟨_, hyd⟩ := mem_cantorRealsIn.mp hyi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply y i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply y i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ by
        obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hyd.1 hzx)).2⟩,
       fun l hl ↦ by
        have hlω : l ∈ ZFSet.omega.{u} :=
          let ⟨r', _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r'
        obtain ⟨w, hw, hwu⟩ := hyd.2 l hlω
        exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
          fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩⟩⟩
  have ht_a := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hyd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hval_eq : apply t (zfNat m) = apply (apply y i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hyd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hyd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩),
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩)⟩

set_option linter.longDeclaration false in
/-- Soundness of `CodeDecRel` in any full `M`-generic extension `W₁ = M[G₁]`
with `emb.preimage G₁ = G₀` and `p₀ ∈ G₀`. -/
private theorem codeDec_sound_full_fs
    {S : RemapStageData s c P_tag δ} {n : ℕ}
    {C_name C_nice p₀ Hpos Hneg A q : ZFSet.{u}}
    (hCN : C_name ∈ s.middle.carrier) (hCName : IsName (S.iters 0).poset.P C_name)
    (hCnm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (hp₀G : p₀ ∈ G₀)
    (hC_eq : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + n))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 n) (0 + n) C_nice p₀ Hpos Hneg)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + n)) (val G₀ C_name) A)
    (hroot : ∀ r ∈ (S.iters (0 + n)).poset.P,
      (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p₀) →
      ((S.iters (0 + n)).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ (S.iters (0 + n)).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos))
    (hqP : q ∈ (S.iters (0 + n)).poset.P)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters (0 + n)).poset G₁)
    (hproj : (S.emb 0 n).preimage G₁ = G₀) :
    let W₁ := (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
    let y := val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))
    q ∈ G₁ ↔ evalCodeOn W₁ (0 + n) (val G₀ C_name) y := by
  intro W₁ y
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hW₀W₁ : W₀ ⊆ W₁ := fun x hx ↦ by
    obtain ⟨σ, hσm, hσn, rfl⟩ := hx
    refine ⟨emb.mapName σ, emb.mapName_mem hσm, emb.isName_mapName hσn, ?_⟩
    exact (emb.val_mapName hσn).trans (by rw [hproj])
  have hC_m : val G₀ C_name ∈ W₀ := ⟨C_name, hCN, hCName, rfl⟩
  have hBCm : codeBase (zfNat (0 + n)) ∈ M :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hEv.1
  have hlift_tag : ∀ {u}, u ∈ val G₀ C_name →
      ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u := fun hu ↦ by
    obtain ⟨p₁, hp₁G, hF₁⟩ :=
      (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnm hC_rsub (hC_sub hu)).mp (hC_eq ▸ hu)
    obtain ⟨p, hpG, hpp₁, hpp₀⟩ := hG₀.directed hp₁G hp₀G
    exact ⟨p, hpG, hpp₀, hF₁.mono (hG₀.subset hpG) hpp₁⟩
  have hproj_mem : ∀ {p}, p ∈ G₀ → apply emb.fn p ∈ G₁ := fun hp ↦
    (hproj.symm ▸ hp : _ ∈ emb.preimage G₁).2
  have hp₀_G1 : apply emb.fn p₀ ∈ G₁ := hproj_mem hp₀G
  have hy_tup : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) := by
    have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
    have hz := iterZName_mem_tuples S (0 + n) hH₁
    have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
        {z : ZFSet.{u}}, U₁ = U₂ →
        z ∈ tuples U₁ (cantorRealsIn U₁) (zfNat (0 + n)) →
        z ∈ tuples U₂ (cantorRealsIn U₂) (zfNat (0 + n)) := by rintro _ _ _ _ _ rfl; exact id
    exact hcast hW₁ hz
  have hy_on : ∀ a ∈ (extraZeroLift s c (0 + n)).P,
      a ∈ (baseEmbedIter S (0 + n)).preimage G₁ → CaptureVertices.On (zfNat (0 + n)) y a := by
    intro a _ haG i hi
    have hGb := generic_down_ground ((baseEmbedIter S (0 + n)).preimage_isGeneric hG₁)
    have hv : y = val ((baseEmbedIter S (0 + n)).preimage G₁) (sacksTupleName c (0 + n)) :=
      val_iterZName S (0 + n) hG₁
    rw [hv, apply_val_sacksTupleName c hGb hi]
    exact inTreeBody_of_generic c hGb hi haG
  have hbase_mem : ∀ {a u}, a ∈ (extraZeroLift s c (0 + n)).P → u ∈ s.base.pool δ →
      ZFSet.pair a u ∈ G₁ → a ∈ (baseEmbedIter S (0 + n)).preimage G₁ := fun {a u} ha hu hwG ↦
    ⟨ha, by
      rw [apply_baseEmbedIter S (0 + n) ha]
      exact hG₁.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
        ((S.iters (0 + n)).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (s.base.empty_valid δ),
          (extraZeroLift s c (0 + n)).le_refl a ha,
          (S.iters (0 + n)).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  obtain ⟨A₁, hA₁m, hEv₁⟩ := hasEval_cantor_lift hW₀W₁ hC_m hEv
  have hEv₁_keep := hEv₁
  obtain ⟨_, _, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, hEA₁⟩ := hEv₁
  have hmain : ∀ β, ∀ nd ∈ dom E, apply rk' nd = β →
      (∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos ∨ ZFSet.pair nd r ∈ Hneg) →
      (y ∈ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos) ∧
      (y ∉ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hneg) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro nd hnd hβ ⟨r_h, hr_hG, hr_h⟩
      have hsf : nd ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node nd hnd with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hce.node nd hnd with ⟨i, hi, j, hj, k, hk, hc, hEs⟩ |
        ⟨hc, hch, hrk, hEs⟩ | ⟨hc, hch, hEs⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        have hcyl : y ∈ apply E nd ↔ apply (apply y i) j = k := by
          rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwp' := hDec.pos_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inl hwp')).1 hwp'
          exact hcyl.mpr ((leaf_sound_on_fs hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).1 ha_l)
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwn' := hDec.neg_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inr hwn')).2 hwn'
          exact (leaf_sound_on_fs hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∃ r ∈ G₁, ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hneg :=
          hr_h.elim
            (fun h ↦ ⟨w₀, hw₀G, Or.inr
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1
                (hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
            (fun h ↦ ⟨w₀, hw₀G, Or.inl
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).2.1
                (hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : y ∈ apply E nd ↔ y ∉ apply E (snocSeq nd (zfNat 0)) := by
          rw [hEs, mem_neg]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).1
            (hDec.neg_down _ r w hrN (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact hcmp.mpr (ihn.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).1
              (hDec.pos_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (hcmp.not.mp hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).2
            (hDec.pos_down _ r w hrP (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact fun hm ↦ hcmp.mp hm (ihp.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).2.1
              (hDec.neg_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
      · obtain ⟨p, hpG, hpp₀, hFp⟩ := hlift_tag hc
        have hu_iff : y ∈ apply E nd ↔ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq nd k) := by
          rw [hEs, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hpos_w := hDec.pos_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          let Dw := ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq nd k) q' ∈ Hpos) Pₙ.P
          have hDw_den : Pₙ.IsDense Dw := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, k, hk, hr₁H⟩ :=
                (hDec.union nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1 hpos_w
                  w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr ⟨k, hk, hr₁H⟩⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hDw_m : Dw ∈ M := sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m
            have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : ZFSet.omega.{u} ∈ M := omega_mem
            have hdom_d : Definable1 M fun x ↦ x = dom nd := by
              have hd : Definable1 M fun x ↦ ∀ i ∈ M, i ∈ x ↔ ∃ y' ∈ M, ZFSet.pair i y' ∈ nd := by
                zfdef
              exact hd.of_iff fun ρ hρ ↦ by
                dsimp only
                rw [internal_ext (hρ 0) (dom_mem hndm)]
                exact forall₂_congr fun i _ ↦ iff_congr Iff.rfl (by
                  rw [mem_dom]; exact exists_congr fun y' ↦
                    ⟨fun ⟨_, h⟩ ↦ h, fun h ↦
                      ⟨TransitiveModel.trans (ran_mem hndm) (mem_ran.mpr ⟨i, h⟩), h⟩⟩)
            have hsn_d : Definable2 M fun a' b ↦ a' = snocSeq nd b := by
              have hd : Definable2 M fun a' b ↦
                  ∃ d ∈ M, d = dom nd ∧ ∀ z ∈ M, z ∈ a' ↔ z = ZFSet.pair d b ∨ z ∈ nd := by
                zfdef [hdom_d]
              exact hd.of_iff fun ρ hρ ↦ by
                constructor
                · rintro ⟨d, _, rfl, hall⟩
                  exact ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ M
                    · exact (hall z hz).trans ZFSet.mem_insert_iff.symm
                    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                        fun h ↦ (hz (TransitiveModel.trans (snocSeq_mem hndm (hρ 1)) h)).elim⟩
                · intro he
                  exact ⟨dom nd, dom_mem hndm, rfl, fun z _ ↦ by
                    rw [he]; exact ZFSet.mem_insert_iff⟩
            have hd : Definable1 M fun q' ↦
                ¬ (∃ z ∈ Pₙ.P, ZFSet.pair z q' ∈ Pₙ.le ∧ ZFSet.pair z w₀ ∈ Pₙ.le) ∨
                ∃ k ∈ ZFSet.omega.{u}, ∃ sk ∈ M, sk = snocSeq nd k ∧
                  ZFSet.pair sk q' ∈ Hpos := by zfdef [hsn_d]
            exact hd.of_iff fun ρ _ ↦ or_congr Iff.rfl
              (exists_congr fun k ↦ and_congr_right fun hk ↦
                ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
                 fun hm ↦ ⟨_, snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk),
                   rfl, hm⟩⟩))
            Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dw hDw_m hDw_den
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hr₁H⟩
          · obtain ⟨z, hzG, hzq', hzw₀⟩ := hG₁.directed hq'G hw₀G
            exact (hnc ⟨z, hG₁.subset hzG, hzq', hzw₀⟩).elim
          · obtain ⟨hck, hrk⟩ := hch k hk
            obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨q', hq'G, Or.inl hr₁H⟩
            exact hu_iff.mpr ⟨k, hk, ihp.mpr ⟨q', hq'G, hr₁H⟩⟩
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hneg_w := hDec.neg_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
                hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) (Or.inr hneg_w) k hk
                  p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
          have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
            sep_mem_of_definable (by
              have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
              have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
              have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
              have _ : snocSeq nd k ∈ M :=
                snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
              unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
          obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
          have hdec_k : ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) w ∈ Hneg := by
            rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
            · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
            · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
            · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
          have hck_neg : ZFSet.pair (snocSeq nd k) w ∈ Hneg :=
            hdec_k.resolve_left ((hDec.union nd hsf p (hG₀.subset hpG) hFp w₀
              (hG₁.subset hw₀G) hw₀p).2.2 hneg_w k hk w (hG₁.subset hwG) hww₀)
          obtain ⟨hck, hrk⟩ := hch k hk
          obtain ⟨_, ihn⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, Or.inr hck_neg⟩
          exact ihn.mpr ⟨w, hwG, hck_neg⟩ hyk
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
        obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hor₀ := hr_h.imp
          (fun h ↦ hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
          (fun h ↦ hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
        have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
          by_cases hc' : Pₙ.Compat q' w₀
          · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
            obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
              hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) hor₀ k hk
                p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
            exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
          · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
        have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
        have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
          sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : snocSeq nd k ∈ M :=
              snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
            unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
        obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
        obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
        have hdec_k : ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) w ∈ Hneg := by
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
          · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
          · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
          · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
        obtain ⟨hck, hrk⟩ := hch k hk
        obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, hdec_k⟩
        obtain ⟨r₁, hr₁G, hr₁H⟩ := ihp.mp hyk
        obtain ⟨z, hzG, hzw, hzr₁⟩ := hG₁.directed hwG hr₁G
        have hor_z := hor₀.imp
          (fun h ↦ hDec.pos_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
          (fun h ↦ hDec.neg_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
        exact ⟨z, hzG, (hDec.union nd hsf p (hG₀.subset hpG) hFp z (hG₁.subset hzG)
          ((hzw.trans hww₀).trans hw₀p)).2.1 hor_z
          ⟨k, hk, hDec.pos_down _ r₁ z hr₁H (hG₁.subset hzG) hzr₁⟩⟩
  -- Root decision
  have hDr_den : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P) := fun r hr ↦ by
    by_cases hc' : Pₙ.Compat r (apply emb.fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc'
      obtain ⟨w', hw', hw'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', Or.inr hor⟩, hw'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc'⟩, Pₙ.le_refl r hr⟩
  have hDr_m : ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P ∈ M :=
    sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : apply emb.fn p₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hp₀_G1)
      have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
      have _ := hHpos_m; have _ := hHneg_m
      unfold ForcingPoset.Compat ForcingPoset.Le
      zfdef) Pₙ.P_mem
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG₁.meets_dense _ hDr_m hDr_den
  have hdec0 : ZFSet.pair ∅ r₀ ∈ Hpos ∨ ZFSet.pair ∅ r₀ ∈ Hneg := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hnc | hor
    · obtain ⟨z, hzG, hzr₀, hzp₀⟩ := hG₁.directed hr₀G hp₀_G1
      exact (hnc ⟨z, hG₁.subset hzG, hzr₀, hzp₀⟩).elim
    · exact hor
  obtain ⟨hpos0, hneg0⟩ := hmain (apply rk' ∅) ∅ hdom0 rfl ⟨r₀, hr₀G, hdec0⟩
  have hev_iff : evalCodeOn W₁ (0 + n) (val G₀ C_name) y ↔ y ∈ apply E ∅ := by
    have hE0 : HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) (val G₀ C_name) (apply E ∅) :=
      ⟨hC_sub, hEv₁_keep.2.1, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, rfl⟩
    refine ⟨fun ⟨B, _, hB, hyB⟩ ↦
      (hasEval_mem_iff (fun _ h ↦ h) (cantorRealsIn_mem (M := W₁))
        (zfNat_mem_omega (0 + n)) hE0 hB y hy_tup).mpr hyB,
      fun hm ↦ ⟨apply E ∅, apply_mem hEm₁ (empty_mem W₁), hE0, hm⟩⟩
  rw [hev_iff]
  constructor
  · intro hqG
    obtain ⟨w, hwG, hwq, hwp⟩ := hG₁.directed hqG hp₀_G1
    by_contra hny
    obtain ⟨r, hrG, hrH⟩ := hneg0.mp hny
    obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
    exact (hroot z (hG₁.subset hzG) (hzw.trans hwp)).1 (hzw.trans hwq)
      (hDec.neg_down ∅ r z hrH (hG₁.subset hzG) hzr)
  · intro hyE
    obtain ⟨r, hrG, hrH⟩ := hpos0.mp hyE
    by_contra hnq
    let Dq := ZFSet.sep (fun w ↦ Pₙ.Le w q ∨ ¬ Pₙ.Compat w q) Pₙ.P
    have hDq_m : Dq ∈ M := sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
    obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dq hDq_m fun w hw ↦ by
      by_cases hc' : Pₙ.Compat w q
      · obtain ⟨z, hz, hzw, hzq⟩ := hc'
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl hzq⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc'⟩, Pₙ.le_refl w hw⟩
    rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
    · exact hnq (hG₁.upward hwG hqP hwq)
    · obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
      obtain ⟨z', hz'G, hz'z, hz'p⟩ := hG₁.directed hzG hp₀_G1
      have hnc' : ¬ Pₙ.Compat z' q := fun ⟨u, hu, huz', huq⟩ ↦
        hnc ⟨u, hu, huz'.trans (hz'z.trans hzw), huq⟩
      exact (hroot z' (hG₁.subset hz'G) hz'p).2 hnc'
        (hDec.pos_down ∅ r z' hrH (hG₁.subset hz'G) (hz'z.trans hzr))

set_option linter.longDeclaration false in
/-- Dual `ReadMatches`: produces a single Cantor-code name `C_name ∈ N` that
reads `q ∈ (S.iters (0 + n)).poset.P ∩ N` both in `W₀` against `G_x` and in
every full generic extension `W₁ = M[G₁]` with `(S.emb 0 n).preimage G₁ = G₀`. -/
theorem readMatches_both_of_tower
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n)
    (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat (0 + n)))
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters (0 + n)).poset gm.middleSubmodel G_x)
    (hBase : MatchesBase S (0 + n) gm.middleSubmodel x G_x)
    (hExt : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      (p ∈ G₀ ↔ ∃ r ∈ G_x, (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p)))
    {q : ZFSet.{u}} (hqP : q ∈ (S.iters (0 + n)).poset.P) (hqN : q ∈ gm.middleSubmodel) :
    ∃ C_name ∈ gm.middleSubmodel, IsName (S.iters 0).poset.P C_name ∧
      ∃ A ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
          (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
          (zfNat (0 + n)) (val G₀ C_name) A ∧
        (q ∈ G_x ↔ x ∈ A) ∧
        (∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
          (S.emb 0 n).preimage G₁ = G₀ →
          (q ∈ G₁ ↔ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
            (0 + n) (val G₀ C_name)
            (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))))) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN := mp.iterP_mem (0 + n)
  have hLₙN := mp.iterLe_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  obtain ⟨p₀, hp₀N, hp₀G, C_nice, hCN, rk_nice, hrkN, Hpos, hHpN, Hneg, hHnN, hGood⟩ :=
    exists_goodCodeDec_in_N mp R h1_0N h0N hn hEmb0N hG₀ hqP hqN
  have hCnm : C_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hrknm : rk_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
  have hHpm : Hpos ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
  have hHnm : Hneg ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + n))) P₀.P C_nice
  have hCname_N : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN hP₀N hCN
  have hCname_M : C_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCname_N)).1
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hC_val : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice :=
    val_nameOfNice hG₀ hGood.1.2.1
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hC_val ▸ ZFSet.sep_subset
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCnm hrknm hGood.1
  obtain ⟨E, _, α₀, _, rk, _, hce, hdom0, hEA⟩ := hasEval_countable_rank hEv
  have hfin_iff : ∀ {p u}, u ∈ codeBase (zfNat (0 + n)) → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) p u ↔ ForcesInNice P₀ C_nice p u) :=
    fun {p u} hu hp ↦ by
      have h1m : P₀.one ∈ M := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
      have hum : u ∈ M := TransitiveModel.trans
        (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))) hu
      exact (forcesInNice_niceOfCodeName_iff P₀ hCname_M hCname_is hu hp).trans
        ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCname_M
          (isName_check P₀.one_mem_P u) hCname_is).trans
          ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
            rw [val_check hG₀'.one_mem u]).trans
            (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hGood.1.2.1 hu hp)))
  have hDec : CodeDecRel s c δ emb (0 + n) (niceOfCodeName P₀ (0 + n) C_name) p₀ Hpos Hneg :=
    ⟨hGood.2.1.pos_sub, hGood.2.1.neg_sub, hGood.2.1.disj, hGood.2.1.pos_down, hGood.2.1.neg_down,
      fun t ht i hi j hj k hk p hp hF ↦ hGood.2.1.leaf t ht i hi j hj k hk p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
            i, hi, j, hj, k, hk, rfl⟩))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.compl t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.union t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF),
      hGood.2.1.dense_root,
      fun t ht r hr hor k hk p hp hpp₀ hrp hF ↦ hGood.2.1.dense_union_child t ht r hr hor k hk p hp
        hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF)⟩
  have hnice_N : niceOfCodeName P₀ (0 + n) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl hP₀N hL₀N h1_0N hcbN hCname_N
  have hnice_sub : niceOfCodeName P₀ (0 + n) C_name ⊆ ZFSet.prod (codeBase (zfNat (0 + n))) P₀.P :=
    fun _ hz ↦ ZFSet.mem_sep.mp hz |>.1
  have hmem_cb_N : ∀ u ∈ val G₀ C_name, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + n))) (hC_sub hu)
  have ht_sub_N := finSeqs_sub_N_fs hθM hθReg hωθ hEl h0N
  have hcm_ht : ∀ {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c → HThetaTerm M θ d →
      HThetaFormula M θ fun ρ ↦ ∃ z ∈ c ρ, ZFSet.pair z (a ρ) ∈ d ρ ∧ ZFSet.pair z (b ρ) ∈ d ρ :=
    fun ha hb hc hd ↦ htheta_bex_fs hθM hθReg hc
      ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
        (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))
  have hsep_D₀ : ∀ u ∈ N, ZFSet.sep (fun q' ↦ P₀.Le q' p₀ ∧
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q' u ∨
       ∀ q'' ∈ P₀.P, P₀.Le q'' q' →
         ¬ ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q'' u) ∨
      ¬ P₀.Compat q' p₀) P₀.P ∈ N := fun u huN ↦ by
    obtain ⟨φ, hφ⟩ :=
      ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).and
        ((htheta_forcesInNice_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2)
            (HThetaTerm.var 4) (HThetaTerm.var 0) (HThetaTerm.var 5)).or
          (htheta_ball_fs hθM hθReg (HThetaTerm.var 1)
            ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                (HThetaTerm.var 3)).imp
              (htheta_forcesInNice_fs hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3)
                (HThetaTerm.var 5) (HThetaTerm.var 0) (HThetaTerm.var 6)).not)))).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, niceOfCodeName P₀ (0 + n) C_name, u]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize hθM hθReg hEl h0N hP₀N hl (φ := φ) fun r hr ↦
      (by simp [ForcesInNice, ForcingPoset.Compat, ForcingPoset.Le, l,
        envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ N,
      ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r ep ∨ ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) Pₙ.P ∈
        N := fun t ht ep hepN ↦ by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 5)).or
          (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 6)))
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, ep, t, Hpos, Hneg]
    have htN : t ∈ N := ht_sub_N ht
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ N,
      ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q' ∈ Hpos) Pₙ.P ∈ N :=
    fun t ht w₀ hw₀N ↦ by
      obtain ⟨φ, hφ⟩ :=
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
          (htheta_bex_fs hθM hθReg (HThetaTerm.var 4)
            (htheta_pair_mem_fs hθM hθReg hωθ
              (hthetaTerm_snocSeq_fs hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
              (HThetaTerm.var 1) (HThetaTerm.var 7)))
      let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, w₀, ZFSet.omega.{u}, t, Hpos]
      have htN : t ∈ N := ht_sub_N ht
      have hl : ∀ x ∈ l, x ∈ N := by
        intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      refine sep_mem_N_of_realize hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
        (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
          envCons_zero, envCons_succ] : _ ↔ _).trans
          (hφ _ fun i ↦ by cases i with
            | zero => exact hH _ (hEl.1 hPₙN) hr
            | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_q : ZFSet.sep (fun p ↦ ¬ P₀.Compat p p₀ ∨
      (P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
        (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) P₀.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
            (HThetaTerm.var 2)).and
          (htheta_ball_fs hθM hθReg (HThetaTerm.var 4)
            ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0)
              (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 7) (HThetaTerm.var 1))
              (HThetaTerm.var 6)).imp
              (((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 8)
                  (HThetaTerm.var 6)).imp
                (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 10)).not).and
               ((hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 8) (HThetaTerm.var 5)
                  (HThetaTerm.var 6)).not.imp
                (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 11)).not)))))
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, Pₙ.P, Pₙ.le, emb.fn, q, ∅, Hneg, Hpos]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize hθM hθReg hEl h0N hP₀N hl (φ := φ) fun p hp ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hp
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_decq : ZFSet.sep (fun r ↦ Pₙ.Le r q ∨ ¬ Pₙ.Compat r q) Pₙ.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, q]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hiff_x := readMatches_any_code mp h1_0N h0N hG₀ hx hGx hBase hExt hCname_N hCname_is
    hp₀G hqP hqN hDec (hC_val ▸ hce) hdom0 hEA hC_sub hmem_cb_N hsep_D₀ hsep_hit hsep_wit
    hsep_q hsep_decq hemb_appN
    (fun r hr hrp hrq ↦ (hGood.2.2 r hr hrp).1 hrq)
    (fun r hr hrp hnc ↦ (hGood.2.2 r hr hrp).2 hnc)
  refine ⟨C_name, hCname_N, hCname_is, A, hAm, hC_val ▸ hEv, hiff_x, fun G₁ hG₁ hproj ↦
    codeDec_sound_full_fs hCname_M hCname_is hCnm hHpm hHnm hG₀ hp₀G hC_val hGood.1.2.1
      hGood.2.1 (hC_val ▸ hEv) hGood.2.2 hqP hG₁ hproj⟩

/-! ### 2. Uniform countable code maps, `evalLaverNice_mem_fanPoset`, and directedness -/

/-- Downward monotonicity of `GoodCodeDec` in the base condition `p₀`. -/
private theorem goodCodeDec_mono_p0
    {S : RemapStageData s c P_tag δ} {n : ℕ}
    {q p₀ w C_nice rk_nice Hpos Hneg : ZFSet.{u}}
    (hGood : GoodCodeDec s c δ (S.emb 0 n) (0 + n) q p₀ C_nice rk_nice Hpos Hneg)
    (hwP : w ∈ (S.iters 0).poset.P) (hwp₀ : (S.iters 0).poset.Le w p₀) :
    GoodCodeDec s c δ (S.emb 0 n) (0 + n) q w C_nice rk_nice Hpos Hneg := by
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  have h1 : IsCodeRankNice P₀ (0 + n) C_nice rk_nice w :=
    isCodeRankNice_of_le hGood.1 hwP hwp₀
  have hp₀P : p₀ ∈ P₀.P := hwp₀.mem_right
  have hemb_le : Pₙ.Le (apply emb.fn w) (apply emb.fn p₀) := emb.mono w hwP p₀ hp₀P hwp₀
  have h2 : CodeDecRel s c δ emb (0 + n) C_nice w Hpos Hneg :=
    ⟨hGood.2.1.pos_sub, hGood.2.1.neg_sub, hGood.2.1.disj, hGood.2.1.pos_down, hGood.2.1.neg_down,
      hGood.2.1.leaf, hGood.2.1.compl, hGood.2.1.union,
      fun r hr hrw ↦ hGood.2.1.dense_root r hr (hrw.trans hemb_le),
      fun t ht r hr hor k hk p hp hpw hrp hF ↦
        hGood.2.1.dense_union_child t ht r hr hor k hk p hp (hpw.trans hwp₀) hrp hF⟩
  have h3 : ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn w) →
      (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧ (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos) :=
    fun r hr hrw ↦ hGood.2.2 r hr (hrw.trans hemb_le)
  exact ⟨h1, h2, h3⟩

/-- `HThetaFormula` for `IsFunction f ∧ dom f = A` (purely bounded over `H(θ)^M`). -/
private theorem htheta_isFunOn_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tA tf : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hA : HThetaTerm M θ tA) (hf : HThetaTerm M θ tf) :
    HThetaFormula M θ fun ρ ↦
      (∀ z ∈ tf ρ, ∃ a ∈ tA ρ, ∃ b ∈ heredCardLtIn M θ, z = ZFSet.pair a b) ∧
      (∀ a ∈ tA ρ, ∃ b ∈ heredCardLtIn M θ, ZFSet.pair a b ∈ tf ρ) ∧
      (∀ a ∈ tA ρ, ∀ b₁ ∈ heredCardLtIn M θ, ∀ b₂ ∈ heredCardLtIn M θ,
        ZFSet.pair a b₁ ∈ tf ρ → ZFSet.pair a b₂ ∈ tf ρ → b₁ = b₂) :=
  (htheta_ball_fs hθM hθReg hf
    (htheta_bex_fs hθM hθReg hA.shift
      (HThetaFormula.ex
        (HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))).and
  ((htheta_ball_fs hθM hθReg hA
    (HThetaFormula.ex
      (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0) hf.shift.shift))).and
   (htheta_ball_fs hθM hθReg hA
    (HThetaFormula.all (HThetaFormula.all
      ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
          hf.shift.shift.shift).imp
        ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
            hf.shift.shift.shift).imp
          (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0))))))))

/-- Any `ZFFormula` realized over a set `H ∈ M` is definable as a binary predicate
`p, w ↦ Realize H φ (envCons w (envCons p σ))` with fixed tail parameters `σ` in `M`. -/
private theorem definable2_realize_set_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    Definable2 M fun p w ↦ Realize { z | z ∈ H } φ (envCons w (envCons p σ)) := by
  have hrel : ∀ ψ : ZFFormula, DefinablePred M fun ρ ↦ Realize { z | z ∈ H } ψ ρ := by
    intro ψ; induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih
  obtain ⟨ψ, τ, hτ, hψ⟩ := hrel φ
  let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
  let reidx : ℕ → ℕ := fun i ↦
    if i = 0 then 2 else if i = 2 then 0 else if i % 2 = 0 then 2 * i - 7 else 2 * i + 1
  refine ⟨ψ.reindex reidx, τ', fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _],
    fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have heq : (interleave ρ τ' ∘ reidx) = interleave (envCons (ρ 1) (envCons (ρ 0) σ)) τ :=
    funext fun i ↦ by
      dsimp only [Function.comp_apply]
      by_cases h0 : i = 0
      · subst h0
        rw [show reidx 0 = 2 from rfl, show (2 : ℕ) = 2 * 1 from rfl, interleave_even]; rfl
      · by_cases h2 : i = 2
        · subst h2
          rw [show reidx 2 = 0 from rfl, show (2 : ℕ) = 2 * 1 from rfl, interleave_even]; rfl
        · by_cases he : i % 2 = 0
          · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 4 := ⟨i / 2 - 2, by omega⟩
            subst hk
            rw [show reidx (2 * k + 4) = 2 * (2 * k) + 1 by simp [reidx]; omega,
              interleave_odd, show 2 * k + 4 = 2 * (k + 2) by omega, interleave_even]
            simp [τ', envCons_succ]
          · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 1 := ⟨i / 2, by omega⟩
            subst hk
            rw [show reidx (2 * k + 1) = 2 * (2 * k + 1) + 1 by simp [reidx],
              interleave_odd, interleave_odd]
            simp [τ', show (2 * k + 1) / 2 = k by omega]
  rw [heq]
  exact hψ (envCons (ρ 1) (envCons (ρ 0) σ)) fun i ↦ by
    match i with | 0 => exact hρ 1 | 1 => exact hρ 0 | k + 2 => exact hσ k

/-- Every nonempty subset of an ordinal has an `∈`-least element. -/
private theorem exists_ord_least {γ S : ZFSet.{u}} (_hS : S ⊆ γ) (hne : ∃ x, x ∈ S) :
    ∃ ξ ∈ S, ∀ η ∈ ξ, η ∉ S := by
  have aux : ∀ x, x ∈ S → ∃ ξ ∈ S, ∀ η ∈ ξ, η ∉ S := fun x ↦ by
    induction x using ZFSet.inductionOn with
    | h x ih =>
      intro hx
      by_cases h : ∃ y ∈ x, y ∈ S
      · obtain ⟨y, hyx, hyS⟩ := h; exact ih y hyx hyS
      · push Not at h; exact ⟨x, hx, h⟩
  obtain ⟨x, hx⟩ := hne; exact aux x hx

/-- Characterization of the bounded function-on-`A` predicate for sets in `H(θ)^M`. -/
private theorem isFunOn_iff_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) {A f : ZFSet.{u}}
    (hfH : f ∈ heredCardLtIn M θ) :
    ((∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ heredCardLtIn M θ, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ heredCardLtIn M θ, ZFSet.pair a b ∈ f) ∧
      (∀ a ∈ A, ∀ b₁ ∈ heredCardLtIn M θ, ∀ b₂ ∈ heredCardLtIn M θ,
        ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂)) ↔
      IsFunction f ∧ dom f = A := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨⟨fun z hz ↦ let ⟨a, _, b, _, he⟩ := h1 z hz; ⟨a, b, he⟩,
        fun a b₁ b₂ hb1 hb2 ↦ by
          obtain ⟨a', ha', b₁', hb₁'H, he1⟩ := h1 _ hb1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
          obtain ⟨_, _, b₂', hb₂'H, he2⟩ := h1 _ hb2
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he2
          exact h3 a ha' b₁ hb₁'H b₂ hb₂'H hb1 hb2⟩,
      ZFSet.ext fun a ↦ by
        rw [mem_dom]; constructor
        · rintro ⟨b, hb⟩
          obtain ⟨a', ha', _, _, he⟩ := h1 _ hb
          exact (ZFSet.pair_inj.mp he).1 ▸ ha'
        · intro ha; obtain ⟨b, _, hb⟩ := h2 a ha; exact ⟨b, hb⟩⟩
  · rintro ⟨hfn, hdom⟩
    have hmemH : ∀ {a b}, ZFSet.pair a b ∈ f → b ∈ heredCardLtIn M θ := fun {a b} h ↦
      snd_mem_heredCardLtIn_h hθM hθReg.1 (hH _ hfH h)
    refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_, fun a _ b₁ _ b₂ _ hb1 hb2 ↦ hfn.2 a b₁ b₂ hb1 hb2⟩
    · obtain ⟨a, b, rfl⟩ := hfn.1 z hz
      exact ⟨a, hdom ▸ mem_dom.mpr ⟨b, hz⟩, b, hmemH hz, rfl⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp (hdom.symm ▸ ha)
      exact ⟨b, hmemH hb, hb⟩

/-- A function `f ∈ M` whose domain `A ∈ H(θ)^M` maps into `H(θ)^M` lies in `H(θ)^M`. -/
private theorem fun_mem_heredCardLtIn_fs {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {A f : ZFSet.{u}} (hAH : A ∈ heredCardLtIn M θ) (hfM : f ∈ M)
    (hfn : IsFunction f) (hdom : dom f = A)
    (himg : ∀ a ∈ A, apply f a ∈ heredCardLtIn M θ) :
    f ∈ heredCardLtIn M θ := by
  have hranM : ran f ∈ M := ran_mem hfM
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨_, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hAH
  have hκM : κ ∈ M := TransitiveModel.trans hθM hκθ
  have hran_sub : ran f ⊆ heredCardLtIn M θ := fun y hy ↦ by
    obtain ⟨a, ha⟩ := mem_ran.mp hy
    have haA : a ∈ A := hdom ▸ mem_dom.mpr ⟨y, ha⟩
    have he : apply f a = y := apply_eq_of_mem hfn ha
    exact he ▸ himg a haA
  have hran_lt : HasInjectionIn M (ran f) κ := by
    have hinjA : HasInjectionIn M A κ :=
      hasInjectionIn_trans hAM (tc_mem hAM) hκM
        (hasInjectionIn_of_subset hAM (subset_tc A)) hinj
    -- Build injection `ran f → A` by choosing for each `y ∈ ran f` the least `a ∈ A`
    -- (along a well-ordering of `A`) with `pair a y ∈ f`.
    obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
    have hinv : HasInjectionIn M (ran f) A := by
      have hsel : ∀ y ∈ ran f, ∃! a, a ∈ M ∧ a ∈ A ∧ ZFSet.pair a y ∈ f ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ a ∈ e ∧
            ∀ η ∈ ξ, ∀ a' ∈ A, ZFSet.pair η a' ∈ e → ZFSet.pair a' y ∉ f := by
        intro y hy
        let S := ZFSet.sep (fun ξ ↦ ∃ a ∈ A, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair a y ∈ f) γ
        have hSne : ∃ ξ, ξ ∈ S := by
          obtain ⟨a, ha⟩ := mem_ran.mp hy
          have haA : a ∈ A := hdom ▸ mem_dom.mpr ⟨y, ha⟩
          obtain ⟨ξ, hξγ, hξa⟩ := heSurj a haA
          exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξγ, a, haA, hξa, ha⟩⟩
        obtain ⟨ξ₀, hξ₀S, hmin⟩ := exists_ord_least ZFSet.sep_subset hSne
        obtain ⟨hξ₀γ, a₀, ha₀A, hξ₀a₀, ha₀y⟩ := ZFSet.mem_sep.mp hξ₀S
        refine ⟨a₀, ⟨TransitiveModel.trans hAM ha₀A, ha₀A, ha₀y, ξ₀, hξ₀γ, hξ₀a₀,
            fun η hη a' ha' hηa' ha'y ↦ hmin η hη (ZFSet.mem_sep.mpr
              ⟨hγOrd.isTransitive ξ₀ hξ₀γ hη, a', ha', hηa', ha'y⟩)⟩, ?_⟩
        rintro a₁ ⟨_, ha₁A, ha₁y, ξ₁, hξ₁γ, hξ₁a₁, hmin₁⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₀γ) (hγOrd.mem hξ₁γ) with
          hlt | rfl | hgt
        · exact (hmin₁ ξ₀ hlt a₀ ha₀A hξ₀a₀ ha₀y).elim
        · exact (isFunction_of_isFunc heFunc).2 ξ₀ a₁ a₀ hξ₁a₁ hξ₀a₀
        · exact (hmin ξ₁ hgt (ZFSet.mem_sep.mpr ⟨hξ₁γ, a₁, ha₁A, hξ₁a₁, ha₁y⟩)).elim
      let g := ZFSet.sep (fun p ↦ ∃ y ∈ ran f, ∃ a ∈ A, p = ZFSet.pair y a ∧
          ZFSet.pair a y ∈ f ∧ ∃ ξ ∈ γ, ZFSet.pair ξ a ∈ e ∧
            ∀ η ∈ ξ, ∀ a' ∈ A, ZFSet.pair η a' ∈ e → ZFSet.pair a' y ∉ f) (ZFSet.prod (ran f) A)
      have hgm : g ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hranM hAM)
      refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩, fun y₁ _ y₂ _ a _ hy1 hy2 ↦ ?_⟩
      · obtain ⟨a, ⟨_, haA, hay, ξ, hξγ, hξa, hmin⟩, huniq⟩ := hsel y hy
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, haA⟩, y, hy, a, haA, rfl,
            hay, ξ, hξγ, hξa, hmin⟩, fun a' ha' ↦ ?_⟩
        have hpa := ZFSet.mem_sep.mp ha'
        obtain ⟨_, _, _, _, he, ha'y, ξ', hξ'γ, hξ'a', hmin'⟩ := hpa.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact huniq a' ⟨TransitiveModel.trans hAM (ZFSet.pair_mem_prod.mp hpa.1).2,
          (ZFSet.pair_mem_prod.mp hpa.1).2, ha'y, ξ', hξ'γ, hξ'a', hmin'⟩
      · obtain ⟨_, _, _, _, he1, hay1, _⟩ := (ZFSet.mem_sep.mp hy1).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨_, _, _, _, he2, hay2, _⟩ := (ZFSet.mem_sep.mp hy2).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
        exact hfn.2 a y₁ y₂ hay1 hay2
    exact hasInjectionIn_trans hranM hAM hκM hinv hinjA
  have hranH : ran f ∈ heredCardLtIn M θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hωθ hranM hran_sub ⟨κ, hκθ, hran_lt⟩
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
    (prod_mem_heredCardLtIn hθM hθReg hωθ hAH hranH) fun z hz ↦ by
      obtain ⟨a, b, rfl⟩ := hfn.1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hdom ▸ mem_dom.mpr ⟨b, hz⟩, mem_ran.mpr ⟨a, hz⟩⟩

set_option linter.longDeclaration false in
/-- Helper: for any countable `B ∈ N` with `B ⊆ (S.iters (0 + n)).poset.P`,
there exists a single `Φ ∈ N` mapping each `q ∈ B` to a pair `(A_q, g_q)` where
`A_q` is a maximal antichain of `(S.iters 0).poset` and `g_q` maps each `p₀ ∈ A_q`
to a packed `GoodCodeDec` quadruple `((C_nice, rk_nice), (Hpos, Hneg))`. -/
theorem exists_goodCodeDec_map_in_N
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n) (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    {B : ZFSet.{u}} (hBN : B ∈ gm.middleSubmodel)
    (hBsub : B ⊆ (S.iters (0 + n)).poset.P) (hBcnt : IsCountableIn s.middle.carrier B) :
    ∃ Φ ∈ gm.middleSubmodel, IsFunction Φ ∧ dom Φ = B ∧
      ∀ q ∈ B, ∃ A_q g_q, ZFSet.pair q (ZFSet.pair A_q g_q) ∈ Φ ∧
        (S.iters 0).poset.IsMaxAntichain A_q ∧ IsFunction g_q ∧ dom g_q = A_q ∧
        ∀ p₀ ∈ A_q, ∃ C_nice rk_nice Hpos Hneg,
          ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C_nice rk_nice) (ZFSet.pair Hpos Hneg)) ∈ g_q ∧
          GoodCodeDec s c δ (S.emb 0 n) (0 + n) q p₀ C_nice rk_nice Hpos Hneg := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hHM : heredCardLtIn M θ ∈ M := heredCardLtIn_mem hθM
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN := mp.iterP_mem (0 + n)
  have hLₙN := mp.iterLe_mem (0 + n)
  have hB₀N := mp.baseP_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hαN : aleph1In M ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  have hranN : ∀ {X : ZFSet.{u}}, X ∈ N → ran X ∈ N := fun {X} hXN ↦ by
    have hRH := ran_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hXN)
    obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
      (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.ran hθM hθReg.1 (HThetaTerm.var 1)))
      (l := [X]) (by simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq]; exact hXN)
      ⟨∅, h0N⟩ ⟨ran X, hRH, rfl⟩
    exact hyR ▸ hyN
  have hclN : codeLabel (zfNat (0 + n)) ∈ N := by
    have heq : codeLabel (zfNat (0 + n)) = ran (codeBase (zfNat (0 + n))) :=
      ZFSet.ext fun y ↦ by
        rw [mem_ran]
        exact ⟨fun hy ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hy⟩⟩,
          fun ⟨_, hx⟩ ↦ (ZFSet.pair_mem_prod.mp hx).2⟩
    rw [heq]; exact hranN hcbN
  have hPoolN : s.base.pool δ ∈ N := by
    have heq : s.base.pool δ = ran Pₙ.P := ZFSet.ext fun u ↦ by
      rw [mem_ran]
      exact ⟨fun hu ↦ ⟨(extraZeroLift s c (0 + n)).one,
          ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c (0 + n)).one_mem_P, hu⟩⟩,
        fun ⟨_, hx⟩ ↦ by
          obtain ⟨_, _, _, hu, he⟩ := ZFSet.mem_prod.mp hx
          exact (ZFSet.pair_inj.mp he).2 ▸ hu⟩
    rw [heq]; exact hranN hPₙN
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hfc : HThetaFormula M θ (fun ρ ↦
        ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 2) (ρ 0)) := by htheta_auto
    obtain ⟨φ, hφ⟩ := hfc
    let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
    have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
    have huniq : ∀ F ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons F (fun _ ↦ ZFSet.omega.{u})) ↔
          F = finSeqs ZFSet.omega.{u} := by
      intro F hFH
      simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
      have hiff : ∀ z ∈ heredCardLtIn M θ,
          Realize { w | w ∈ heredCardLtIn M θ } φ
            (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) ↔
            z ∈ finSeqs ZFSet.omega.{u} := fun z hz ↦ by
        rw [hφ _ (fun i ↦ by rcases i with _ | _ | _ <;>
          first | exact hz | exact hFH | exact omega_mem_heredCardLtIn hθM hθReg.1 hωθ)]
        exact mem_finSeqs.symm
      constructor
      · intro h; exact ZFSet.ext fun z ↦
          ⟨fun hz ↦ (hiff z (hH _ hFH hz)).mp ((h z (hH _ hFH hz)).mp hz),
           fun hz ↦ (h z (hH _ hfsH hz)).mpr ((hiff z (hH _ hfsH hz)).mpr hz)⟩
      · rintro rfl z hz; exact (hiff z hz).symm
    obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
      ⟨finSeqs ZFSet.omega.{u}, hfsH, (huniq _ hfsH).mpr rfl⟩
    exact ((huniq F (hEl.1 hFN)).mp hFR) ▸ hFN
  -- Build the single `HThetaFormula` for `GoodCodeDec` parameterized by `lP`.
  let lP : List ZFSet.{u} :=
    [P₀.P, P₀.le, Pₙ.P, Pₙ.le, emb.fn, (extraZeroLift s c (0 + n)).P, s.base.pool δ,
     finSeqs ZFSet.omega.{u}, codeBase (zfNat (0 + n)), codeLabel (zfNat (0 + n)), aleph1In M]
  have hlP_N : ∀ x ∈ lP, x ∈ N := by
    intro x hx; simp only [lP, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hlP_H : ∀ i, envOfList lP i ∈ heredCardLtIn M θ := fun i ↦
    hEl.1 (envOfList_mem_N h0N hlP_N i)
  have hlP_M : ∀ i, envOfList lP i ∈ M := fun i ↦
    ((mem_heredCardLtIn hθM hθReg.1).mp (hlP_H i)).1
  -- `htheta_goodCodeDec` with vars `0=p₀, 1=q, 2=C, 3=rk, 4=Hp, 5=Hn, 6+i = lP[i]`.
  obtain ⟨φG, hφG⟩ := htheta_goodCodeDec (c := c) (δ := δ) hθM hθReg hωθ emb (0 + n)
    (HThetaTerm.var 6) (HThetaTerm.var 7) (HThetaTerm.var 8) (HThetaTerm.var 9)
    (HThetaTerm.var 10) (HThetaTerm.var 11) (HThetaTerm.var 12) (HThetaTerm.var 13)
    (HThetaTerm.var 14) (HThetaTerm.var 15) (HThetaTerm.var 16)
    (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 2) (HThetaTerm.var 3)
    (HThetaTerm.var 4) (HThetaTerm.var 5)
  have hφG_iff : ∀ {q p C rk Hp Hn},
      q ∈ heredCardLtIn M θ → p ∈ heredCardLtIn M θ → C ∈ heredCardLtIn M θ →
      rk ∈ heredCardLtIn M θ → Hp ∈ heredCardLtIn M θ → Hn ∈ heredCardLtIn M θ →
      (Realize { z | z ∈ heredCardLtIn M θ } φG
        (envCons p (envCons q (envCons C (envCons rk (envCons Hp (envCons Hn (envOfList lP))))))) ↔
        GoodCodeDec s c δ emb (0 + n) q p C rk Hp Hn) :=
    fun hqH hpH hCH hrkH hHpH hHnH ↦
      hφG _ (fun i ↦ by
        match i with
        | 0 => exact hpH | 1 => exact hqH | 2 => exact hCH | 3 => exact hrkH
        | 4 => exact hHpH | 5 => exact hHnH | k + 6 => exact hlP_H k)
        rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
  -- Witness `∃ w ∈ H, w = ((C, rk), (Hp, Hn)) ∧ GoodCodeDec q p C rk Hp Hn` as a `ZFFormula`.
  have hpack_form : ∃ φW : ZFFormula, ∀ {q p w},
      q ∈ heredCardLtIn M θ → p ∈ heredCardLtIn M θ → w ∈ heredCardLtIn M θ →
      (Realize { z | z ∈ heredCardLtIn M θ } φW
        (envCons w (envCons p (envCons q (envOfList lP)))) ↔
        ∃ C ∈ heredCardLtIn M θ, ∃ rk ∈ heredCardLtIn M θ,
        ∃ Hp ∈ heredCardLtIn M θ, ∃ Hn ∈ heredCardLtIn M θ,
          w = ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn) ∧
          GoodCodeDec s c δ emb (0 + n) q p C rk Hp Hn) := by
    have hpair_eq : HThetaFormula M θ fun ρ ↦
        ρ 4 = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 2)) (ZFSet.pair (ρ 1) (ρ 0)) :=
      HThetaFormula.eq (HThetaTerm.var 4)
        (HThetaTerm.pair hθM hθReg hωθ
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 2))
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
    obtain ⟨φP, hφP⟩ := hpair_eq
    let φG' : ZFFormula := φG.reindex fun i ↦ match i with
      | 0 => 5 | 1 => 6 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | k + 6 => k + 7
    refine ⟨.ex (.ex (.ex (.ex (.and φP φG')))), fun {q p w} hqH hpH hwH ↦ ?_⟩
    simp only [realize_ex, realize_and]
    refine exists_congr fun C ↦ and_congr_right fun hCH ↦
      exists_congr fun rk ↦ and_congr_right fun hrkH ↦
      exists_congr fun Hp ↦ and_congr_right fun hHpH ↦
      exists_congr fun Hn ↦ and_congr_right fun hHnH ↦
      and_congr (hφP _ fun i ↦ by
        match i with
        | 0 => exact hHnH | 1 => exact hHpH | 2 => exact hrkH | 3 => exact hCH
        | 4 => exact hwH | 5 => exact hpH | 6 => exact hqH | k + 7 => exact hlP_H k)
        (by
          rw [show φG' = φG.reindex _ from rfl, realize_reindex]
          have henv : (envCons Hn (envCons Hp (envCons rk (envCons C
                (envCons w (envCons p (envCons q (envOfList lP))))))) ∘
              fun i ↦ match i with
                | 0 => 5 | 1 => 6 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | k + 6 => k + 7) =
              envCons p (envCons q (envCons C (envCons rk
                (envCons Hp (envCons Hn (envOfList lP)))))) :=
            funext fun i ↦ by match i with | 0 | 1 | 2 | 3 | 4 | 5 | _ + 6 => rfl
          rw [henv]
          exact hφG_iff hqH hpH hCH hrkH hHpH hHnH)
  obtain ⟨φW, hφW⟩ := hpack_form
  -- Well-order `H(θ)^M` once inside `M` to canonically select `w = ((C, rk), (Hp, Hn))`.
  have hBsubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hBN hBcnt
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hHM
  have hGood_ex : ∀ q ∈ B, ∃ pr ∈ heredCardLtIn M θ, ∃ A g,
      pr = ZFSet.pair A g ∧ P₀.IsMaxAntichain A ∧ IsFunction g ∧ dom g = A ∧
      ∀ p₀ ∈ A, ∃ C rk Hp Hn,
        ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn)) ∈ g ∧
        GoodCodeDec s c δ emb (0 + n) q p₀ C rk Hp Hn := by
    intro q hqB
    have hqP : q ∈ Pₙ.P := hBsub hqB
    have hqN : q ∈ N := hBsubN hqB
    have hqH : q ∈ heredCardLtIn M θ := hEl.1 hqN
    let Dq := ZFSet.sep (fun p ↦
        Realize { z | z ∈ heredCardLtIn M θ } (.ex φW)
          (envCons p (envCons q (envOfList lP)))) P₀.P
    have hDq_m : Dq ∈ M := sep_mem_of_definable
      (definable1_realize_set_fs hHM (.ex φW) fun i ↦ by
        cases i with | zero => exact ((mem_heredCardLtIn hθM hθReg.1).mp hqH).1
                     | succ k => exact hlP_M k) P₀.P_mem
    have hDq_den : ∀ p ∈ P₀.P, ∃ w ∈ Dq, P₀.Le w p := fun p hp ↦ by
      obtain ⟨G₀, hG₀, hpG⟩ := exists_generic s.middle P₀ hp
      obtain ⟨p₀, hp₀N, hp₀G, C, hCN, rk, hrkN, Hp, hHpN, Hn, hHnN, hG⟩ :=
        exists_goodCodeDec_in_N mp R h1_0N h0N hn hEmb0N hG₀ hqP hqN
      obtain ⟨w, hwG, hwp, hwp₀⟩ := hG₀.directed hpG hp₀G
      have hwP := hG₀.subset hwG
      have hwH := hH _ (hEl.1 hP₀N) hwP
      have hprH := pair_mem_heredCardLtIn hθM hθReg hωθ
        (pair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hCN) (hEl.1 hrkN))
        (pair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hHpN) (hEl.1 hHnN))
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, _, hprH, (hφW hqH hwH hprH).mpr
        ⟨C, hEl.1 hCN, rk, hEl.1 hrkN, Hp, hEl.1 hHpN, Hn, hEl.1 hHnN, rfl,
          goodCodeDec_mono_p0 hG hwP hwp₀⟩⟩, hwp⟩
    obtain ⟨A, hA_anti, hADq, hA_max⟩ := exists_max_antichain_in_subset P₀ hDq_m ZFSet.sep_subset
    obtain ⟨hAm, hAP, hA_pw⟩ := (mem_antichainsIn P₀).mp hA_anti
    have hA_mac : P₀.IsMaxAntichain A := ⟨⟨hAP, hA_pw⟩, fun p hp ↦ by
      obtain ⟨w, hwD, hwp⟩ := hDq_den p hp
      obtain ⟨r, hrA, hwr⟩ := hA_max w hwD
      obtain ⟨z, hz, hzw, hzr⟩ := hwr
      exact ⟨r, hrA, z, hz, hzw.trans hwp, hzr⟩⟩
    have hAH : A ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAm (hEl.1 hP₀N) hAP
    -- Build canonical selector `g : A → H(θ)^M` using the well-ordering `e : γ → H(θ)^M`.
    have hrel_def : Definable2 M fun p w ↦
        Realize { z | z ∈ heredCardLtIn M θ } φW
          (envCons w (envCons p (envCons q (envOfList lP)))) :=
      definable2_realize_set_fs hHM φW fun i ↦ by
        cases i with | zero => exact ((mem_heredCardLtIn hθM hθReg.1).mp hqH).1
                     | succ k => exact hlP_M k
    let g := ZFSet.sep (fun z ↦ ∃ p ∈ A, ∃ w ∈ heredCardLtIn M θ,
        z = ZFSet.pair p w ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ w ∈ e ∧
          Realize { z | z ∈ heredCardLtIn M θ } φW
            (envCons w (envCons p (envCons q (envOfList lP)))) ∧
          ∀ η ∈ ξ, ∀ w' ∈ heredCardLtIn M θ, ZFSet.pair η w' ∈ e →
            ¬ Realize { z | z ∈ heredCardLtIn M θ } φW
              (envCons w' (envCons p (envCons q (envOfList lP)))))
      (ZFSet.prod A (heredCardLtIn M θ))
    have hgm : g ∈ M := sep_mem_of_definable (by zfdef [hrel_def]) (prod_mem hAm hHM)
    have hgsel_ex : ∀ p ∈ A, ∃ w ∈ heredCardLtIn M θ,
        ZFSet.pair p w ∈ g ∧ Realize { z | z ∈ heredCardLtIn M θ } φW
          (envCons w (envCons p (envCons q (envOfList lP)))) := fun p hpA ↦ by
      obtain ⟨w₀, hw₀H, hw₀R⟩ := (ZFSet.mem_sep.mp (hADq hpA)).2
      let S := ZFSet.sep (fun ξ ↦ ∃ w ∈ heredCardLtIn M θ, ZFSet.pair ξ w ∈ e ∧
          Realize { z | z ∈ heredCardLtIn M θ } φW
            (envCons w (envCons p (envCons q (envOfList lP))))) γ
      obtain ⟨ξ₀, hξ₀γ, hξ₀w₀⟩ := heSurj w₀ hw₀H
      obtain ⟨ξ, hξS, hmin⟩ := exists_ord_least (S := S) ZFSet.sep_subset
        ⟨ξ₀, ZFSet.mem_sep.mpr ⟨hξ₀γ, w₀, hw₀H, hξ₀w₀, hw₀R⟩⟩
      obtain ⟨hξγ, w, hwH, hξw, hwR⟩ := ZFSet.mem_sep.mp hξS
      exact ⟨w, hwH, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpA, hwH⟩, p, hpA, w, hwH, rfl,
        ξ, hξγ, hξw, hwR, fun η hη w' hw'H hηw' hR' ↦
          hmin η hη (ZFSet.mem_sep.mpr ⟨hγOrd.isTransitive ξ hξγ hη, w', hw'H, hηw', hR'⟩)⟩, hwR⟩
    have hgsel : IsFunction g ∧ dom g = A ∧ ∀ p ∈ A, ∃ w ∈ heredCardLtIn M θ,
        ZFSet.pair p w ∈ g ∧ Realize { z | z ∈ heredCardLtIn M θ } φW
          (envCons w (envCons p (envCons q (envOfList lP)))) := by
      refine ⟨⟨fun z hz ↦ let ⟨p, _, w, _, he, _⟩ := (ZFSet.mem_sep.mp hz).2; ⟨p, w, he⟩,
          fun p w₁ w₂ h1 h2 ↦ ?_⟩, ZFSet.ext fun p ↦ ?_, hgsel_ex⟩
      · obtain ⟨p₁, _, w₁', hw₁H, he1, ξ₁, hξ₁γ, hξ₁w₁, hR₁, hmin₁⟩ := (ZFSet.mem_sep.mp h1).2
        obtain ⟨hp1e, hw1e⟩ := ZFSet.pair_inj.mp he1; subst hp1e; subst hw1e
        obtain ⟨p₂, _, w₂', hw₂H, he2, ξ₂, hξ₂γ, hξ₂w₂, hR₂, hmin₂⟩ := (ZFSet.mem_sep.mp h2).2
        obtain ⟨hp2e, hw2e⟩ := ZFSet.pair_inj.mp he2; subst hp2e; subst hw2e
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with
          hlt | rfl | hgt
        · exact (hmin₂ ξ₁ hlt w₁ hw₁H hξ₁w₁ hR₁).elim
        · exact (isFunction_of_isFunc heFunc).2 ξ₁ w₁ w₂ hξ₁w₁ hξ₂w₂
        · exact (hmin₁ ξ₂ hgt w₂ hw₂H hξ₂w₂ hR₂).elim
      · rw [mem_dom]; constructor
        · rintro ⟨w, hw⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hw).1).1
        · intro hpA; obtain ⟨w, _, hpw, _⟩ := hgsel_ex p hpA; exact ⟨w, hpw⟩
    have hgH : g ∈ heredCardLtIn M θ :=
      fun_mem_heredCardLtIn_fs hθM hθReg hωθ hAH hgm hgsel.1 hgsel.2.1 fun p hp ↦ by
        obtain ⟨w, hwH, hpw, _⟩ := hgsel.2.2 p hp
        exact (apply_eq_of_mem hgsel.1 hpw).symm ▸ hwH
    refine ⟨ZFSet.pair A g, pair_mem_heredCardLtIn hθM hθReg hωθ hAH hgH, A, g, rfl, hA_mac,
      hgsel.1, hgsel.2.1, fun p hp ↦ ?_⟩
    obtain ⟨w, hwH, hpw, hwR⟩ := hgsel.2.2 p hp
    obtain ⟨C, _, rk, _, Hp, _, Hn, _, rfl, hG⟩ := (hφW hqH (hH _ hAH hp) hwH).mp hwR
    exact ⟨C, rk, Hp, Hn, hpw, hG⟩
  -- Build a single `HThetaFormula` asserting `pr = (A, g)` is a good `(A_q, g_q)` pair for `q`.
  have hcm_ht : ∀ {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c → HThetaTerm M θ d →
      HThetaFormula M θ fun ρ ↦ ∃ z ∈ c ρ, ZFSet.pair z (a ρ) ∈ d ρ ∧ ZFSet.pair z (b ρ) ∈ d ρ :=
    fun ha hb hc hd ↦ htheta_bex_fs hθM hθReg hc
      ((htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
        (htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))
  have hpr_form : ∃ φPr : ZFFormula, ∀ {q pr},
      q ∈ heredCardLtIn M θ → pr ∈ heredCardLtIn M θ →
      (Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP))) ↔
        ∃ A ∈ heredCardLtIn M θ, ∃ g ∈ heredCardLtIn M θ,
          pr = ZFSet.pair A g ∧ P₀.IsMaxAntichain A ∧ IsFunction g ∧ dom g = A ∧
          ∀ p ∈ A, ∃ w ∈ heredCardLtIn M θ, ZFSet.pair p w ∈ g ∧
            Realize { z | z ∈ heredCardLtIn M θ } φW
              (envCons w (envCons p (envCons q (envOfList lP))))) := by
    -- Env inside `∃ A ∃ g`: `0=g, 1=A, 2=pr, 3=q, 4+k = lP[k]`.
    have hpe : HThetaFormula M θ fun ρ ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0) :=
      HThetaFormula.eq (HThetaTerm.var 2)
        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
    have hmac : HThetaFormula M θ fun ρ ↦
        (∀ a ∈ ρ 1, a ∈ ρ 4) ∧
        (∀ a ∈ ρ 1, ∀ b ∈ ρ 1,
          (∃ z ∈ ρ 4, ZFSet.pair z a ∈ ρ 5 ∧ ZFSet.pair z b ∈ ρ 5) → a = b) ∧
        (∀ a ∈ ρ 4, ∃ b ∈ ρ 1,
          ∃ z ∈ ρ 4, ZFSet.pair z a ∈ ρ 5 ∧ ZFSet.pair z b ∈ ρ 5) :=
      (htheta_ball_fs hθM hθReg (HThetaTerm.var 1)
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 5))).and
      ((htheta_ball_fs hθM hθReg (HThetaTerm.var 1)
        (htheta_ball_fs hθM hθReg (HThetaTerm.var 2)
          ((hcm_ht (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 6)
              (HThetaTerm.var 7)).imp
            (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0))))).and
       (htheta_ball_fs hθM hθReg (HThetaTerm.var 4)
        (htheta_bex_fs hθM hθReg (HThetaTerm.var 2)
          (hcm_ht (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 6)
            (HThetaTerm.var 7)))))
    have hfn := htheta_isFunOn_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
    obtain ⟨φ1, hφ1⟩ := hpe
    obtain ⟨φ2, hφ2⟩ := hmac
    obtain ⟨φ3, hφ3⟩ := hfn
    -- `∀ p ∈ A, ∃ w ∈ H, pair p w ∈ g ∧ φW(w, p, q, lP)`
    obtain ⟨φpw, hφpw⟩ := htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
      (HThetaTerm.var 2)
    obtain ⟨φpA, hφpA⟩ := HThetaFormula.mem (M := M) (θ := θ) (HThetaTerm.var 0) (HThetaTerm.var 2)
    let φWr : ZFFormula := φW.reindex fun i ↦ match i with
      | 0 => 0 | 1 => 1 | 2 => 5 | k + 3 => k + 6
    let φall : ZFFormula := .all (.imp φpA (.ex (.and φpw φWr)))
    refine ⟨.ex (.ex (.and φ1 (.and φ2 (.and φ3 φall)))), fun {q pr} hqH hprH ↦ ?_⟩
    simp only [realize_ex, realize_and]
    refine exists_congr fun A ↦ and_congr_right fun hAH ↦
      exists_congr fun g ↦ and_congr_right fun hgH ↦ ?_
    have hρ : ∀ i, envCons g (envCons A (envCons pr (envCons q (envOfList lP)))) i ∈
        heredCardLtIn M θ := fun i ↦ by
      match i with | 0 => exact hgH | 1 => exact hAH | 2 => exact hprH | 3 => exact hqH
                   | k + 4 => exact hlP_H k
    refine and_congr (hφ1 _ hρ) (and_congr (by
        rw [hφ2 _ hρ]
        simp only [ForcingPoset.IsMaxAntichain, ForcingPoset.IsAntichain, ForcingPoset.Compat,
          ForcingPoset.Le, lP, envCons_zero, envCons_succ, and_assoc]
        exact and_congr Iff.rfl (and_congr
          (forall_congr' fun a ↦ imp_congr_right fun _ ↦
            forall_congr' fun b ↦ imp_congr_right fun _ ↦
              ⟨fun h hne hc ↦ hne (h hc), fun h hc ↦ by by_contra hne; exact h hne hc⟩) Iff.rfl))
      (by
        have hF' := (hφ3 _ hρ).trans (isFunOn_iff_fs hθM hθReg hgH)
        rw [hF', and_assoc]
        refine and_congr Iff.rfl (and_congr Iff.rfl ?_)
        simp only [φall, realize_all, realize_imp, realize_ex, realize_and]
        refine forall_congr' fun p ↦ ⟨fun h hpA ↦ ?_, fun h hpH hpA ↦ ?_⟩
        · have hpH := hH _ hAH hpA
          obtain ⟨w, hwH, hpw, hwR⟩ := h hpH ((hφpA _ fun i ↦ by
            match i with | 0 => exact hpH | 1 => exact hgH | 2 => exact hAH | 3 => exact hprH
                         | 4 => exact hqH | k + 5 => exact hlP_H k).mpr hpA)
          exact ⟨w, hwH, (hφpw _ fun i ↦ by
            match i with | 0 => exact hwH | 1 => exact hpH | 2 => exact hgH | 3 => exact hAH
                         | 4 => exact hprH | 5 => exact hqH | k + 6 => exact hlP_H k).mp hpw, by
            rw [show φWr = φW.reindex _ from rfl, realize_reindex] at hwR
            have he : (envCons w (envCons p (envCons g (envCons A (envCons pr
                  (envCons q (envOfList lP)))))) ∘ fun i ↦ match i with
                  | 0 => 0 | 1 => 1 | 2 => 5 | k + 3 => k + 6) =
                envCons w (envCons p (envCons q (envOfList lP))) := funext fun i ↦ by
              match i with | 0 | 1 | 2 | _ + 3 => rfl
            rwa [he] at hwR⟩
        · obtain ⟨w, hwH, hpw, hwR⟩ := h ((hφpA _ fun i ↦ by
            match i with | 0 => exact hpH | 1 => exact hgH | 2 => exact hAH | 3 => exact hprH
                         | 4 => exact hqH | k + 5 => exact hlP_H k).mp hpA)
          exact ⟨w, hwH, (hφpw _ fun i ↦ by
            match i with | 0 => exact hwH | 1 => exact hpH | 2 => exact hgH | 3 => exact hAH
                         | 4 => exact hprH | 5 => exact hqH | k + 6 => exact hlP_H k).mpr hpw, by
            rw [show φWr = φW.reindex _ from rfl, realize_reindex]
            have he : (envCons w (envCons p (envCons g (envCons A (envCons pr
                  (envCons q (envOfList lP)))))) ∘ fun i ↦ match i with
                  | 0 => 0 | 1 => 1 | 2 => 5 | k + 3 => k + 6) =
                envCons w (envCons p (envCons q (envOfList lP))) := funext fun i ↦ by
              match i with | 0 | 1 | 2 | _ + 3 => rfl
            rwa [he]⟩))
  obtain ⟨φPr, hφPr⟩ := hpr_form
  -- Bundle `Φ : B → H(θ)^M` in `M`, then reflect `Φ ∈ N`!
  have hΦ_ex_in_H : ∃ Φ ∈ heredCardLtIn M θ, IsFunction Φ ∧ dom Φ = B ∧
      ∀ q ∈ B, ∃ pr ∈ heredCardLtIn M θ, ZFSet.pair q pr ∈ Φ ∧
        Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP))) := by
    have hrel_def : Definable2 M fun q pr ↦
        Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP))) :=
      definable2_realize_set_fs hHM φPr hlP_M
    have hBM : B ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
    let Φ := ZFSet.sep (fun z ↦ ∃ q ∈ B, ∃ pr ∈ heredCardLtIn M θ,
        z = ZFSet.pair q pr ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ pr ∈ e ∧
          Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP))) ∧
          ∀ η ∈ ξ, ∀ pr' ∈ heredCardLtIn M θ, ZFSet.pair η pr' ∈ e →
            ¬ Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr' (envCons q (envOfList lP))))
      (ZFSet.prod B (heredCardLtIn M θ))
    have hΦM : Φ ∈ M := sep_mem_of_definable (by zfdef [hrel_def]) (prod_mem hBM hHM)
    have hΦ_ex : ∀ q ∈ B, ∃ pr ∈ heredCardLtIn M θ, ZFSet.pair q pr ∈ Φ ∧
        Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP))) :=
      fun q hqB ↦ by
        have hqH := hEl.1 (hBsubN hqB)
        obtain ⟨pr₀, hpr₀H, A, g, rfl, hmac, hgf, hgd, hgw⟩ := hGood_ex q hqB
        have hAH : A ∈ heredCardLtIn M θ := fst_mem_heredCardLtIn_h hθM hθReg.1 hpr₀H
        have hgH : g ∈ heredCardLtIn M θ := snd_mem_heredCardLtIn_h hθM hθReg.1 hpr₀H
        have hpr₀R : Realize { z | z ∈ heredCardLtIn M θ } φPr
            (envCons (ZFSet.pair A g) (envCons q (envOfList lP))) :=
          (hφPr hqH hpr₀H).mpr ⟨A, hAH, g, hgH, rfl, hmac, hgf, hgd, fun p hp ↦ by
            obtain ⟨C, rk, Hp, Hn, hpg, hG⟩ := hgw p hp
            have hwH := snd_mem_heredCardLtIn_h hθM hθReg.1 (hH _ hgH hpg)
            have hw1 := fst_mem_heredCardLtIn_h hθM hθReg.1 hwH
            have hw2 := snd_mem_heredCardLtIn_h hθM hθReg.1 hwH
            have hCH := fst_mem_heredCardLtIn_h hθM hθReg.1 hw1
            have hrkH := snd_mem_heredCardLtIn_h hθM hθReg.1 hw1
            have hHpH := fst_mem_heredCardLtIn_h hθM hθReg.1 hw2
            have hHnH := snd_mem_heredCardLtIn_h hθM hθReg.1 hw2
            exact ⟨_, hwH, hpg, (hφW hqH (hH _ hAH hp) hwH).mpr
              ⟨C, hCH, rk, hrkH, Hp, hHpH, Hn, hHnH, rfl, hG⟩⟩⟩
        let S := ZFSet.sep (fun ξ ↦ ∃ pr ∈ heredCardLtIn M θ, ZFSet.pair ξ pr ∈ e ∧
            Realize { z | z ∈ heredCardLtIn M θ } φPr
              (envCons pr (envCons q (envOfList lP)))) γ
        obtain ⟨ξ₀, hξ₀γ, hξ₀p⟩ := heSurj _ hpr₀H
        obtain ⟨ξ, hξS, hmin⟩ := exists_ord_least (S := S) ZFSet.sep_subset
          ⟨ξ₀, ZFSet.mem_sep.mpr ⟨hξ₀γ, _, hpr₀H, hξ₀p, hpr₀R⟩⟩
        obtain ⟨hξγ, pr, hprH, hξp, hprR⟩ := ZFSet.mem_sep.mp hξS
        exact ⟨pr, hprH, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqB, hprH⟩, q, hqB, pr, hprH,
          rfl, ξ, hξγ, hξp, hprR, fun η hη pr' hpr'H hηp' hR' ↦
            hmin η hη (ZFSet.mem_sep.mpr ⟨hγOrd.isTransitive ξ hξγ hη, pr', hpr'H, hηp', hR'⟩)⟩,
          hprR⟩
    have hΦ_fn : IsFunction Φ :=
      ⟨fun z hz ↦ let ⟨q, _, pr, _, he, _⟩ := (ZFSet.mem_sep.mp hz).2; ⟨q, pr, he⟩,
       fun q p₁ p₂ h1 h2 ↦ by
         obtain ⟨q₁, _, p₁', hp₁H, he1, ξ₁, hξ₁γ, hξ₁p₁, hR₁, hmin₁⟩ := (ZFSet.mem_sep.mp h1).2
         obtain ⟨hq1e, hp1e⟩ := ZFSet.pair_inj.mp he1; subst hq1e; subst hp1e
         obtain ⟨q₂, _, p₂', hp₂H, he2, ξ₂, hξ₂γ, hξ₂p₂, hR₂, hmin₂⟩ := (ZFSet.mem_sep.mp h2).2
         obtain ⟨hq2e, hp2e⟩ := ZFSet.pair_inj.mp he2; subst hq2e; subst hp2e
         rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with
           hlt | rfl | hgt
         · exact (hmin₂ ξ₁ hlt p₁ hp₁H hξ₁p₁ hR₁).elim
         · exact (isFunction_of_isFunc heFunc).2 ξ₁ p₁ p₂ hξ₁p₁ hξ₂p₂
         · exact (hmin₁ ξ₂ hgt p₂ hp₂H hξ₂p₂ hR₂).elim⟩
    have hΦ_dom : dom Φ = B := ZFSet.ext fun q ↦ by
      rw [mem_dom]; constructor
      · rintro ⟨pr, hp⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hp).1).1
      · intro hqB; obtain ⟨pr, _, hp, _⟩ := hΦ_ex q hqB; exact ⟨pr, hp⟩
    have hΦH : Φ ∈ heredCardLtIn M θ :=
      fun_mem_heredCardLtIn_fs hθM hθReg hωθ (hEl.1 hBN) hΦM hΦ_fn hΦ_dom fun q hq ↦ by
        obtain ⟨pr, hprH, hqp, _⟩ := hΦ_ex q hq
        exact (apply_eq_of_mem hΦ_fn hqp).symm ▸ hprH
    exact ⟨Φ, hΦH, hΦ_fn, hΦ_dom, hΦ_ex⟩
  -- Reflect `Φ ∈ N` using `elemSubmodel_witness`.
  obtain ⟨φF, hφF⟩ := htheta_isFunOn_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
  obtain ⟨φqB, hφqB⟩ := HThetaFormula.mem (M := M) (θ := θ) (HThetaTerm.var 0) (HThetaTerm.var 2)
  obtain ⟨φqp, hφqp⟩ := htheta_pair_mem_fs hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
    (HThetaTerm.var 2)
  let φPrr : ZFFormula := φPr.reindex fun i ↦ match i with
    | 0 => 0 | 1 => 1 | k + 2 => k + 4
  let φΦ : ZFFormula := .and φF (.all (.imp φqB (.ex (.and φqp φPrr))))
  have hΦ_iff : ∀ {Φ}, Φ ∈ heredCardLtIn M θ →
      (Realize { z | z ∈ heredCardLtIn M θ } φΦ (envCons Φ (envCons B (envOfList lP))) ↔
        IsFunction Φ ∧ dom Φ = B ∧ ∀ q ∈ B, ∃ pr ∈ heredCardLtIn M θ, ZFSet.pair q pr ∈ Φ ∧
          Realize { z | z ∈ heredCardLtIn M θ } φPr (envCons pr (envCons q (envOfList lP)))) :=
    fun {Φ} hΦH ↦ by
      simp only [φΦ, realize_and, realize_all, realize_imp, realize_ex]
      have hF' := (hφF (envCons Φ (envCons B (envOfList lP))) fun i ↦ by
          match i with | 0 => exact hΦH | 1 => exact hEl.1 hBN | k + 2 => exact hlP_H k).trans
        (isFunOn_iff_fs hθM hθReg hΦH)
      rw [hF']
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩
        refine ⟨h1, h2, fun q hqB ↦ ?_⟩
        have hqH := hH _ (hEl.1 hBN) hqB
        obtain ⟨pr, hprH, hqp, hR⟩ := h3 q hqH ((hφqB _ fun i ↦ by
          match i with | 0 => exact hqH | 1 => exact hΦH | 2 => exact hEl.1 hBN
                       | k + 3 => exact hlP_H k).mpr hqB)
        exact ⟨pr, hprH, (hφqp _ fun i ↦ by
          match i with | 0 => exact hprH | 1 => exact hqH | 2 => exact hΦH | 3 => exact hEl.1 hBN
                       | k + 4 => exact hlP_H k).mp hqp, by
          rw [show φPrr = φPr.reindex _ from rfl, realize_reindex] at hR
          have he : (envCons pr (envCons q (envCons Φ (envCons B (envOfList lP)))) ∘
              fun i ↦ match i with | 0 => 0 | 1 => 1 | k + 2 => k + 4) =
              envCons pr (envCons q (envOfList lP)) := funext fun i ↦ by
            match i with | 0 | 1 | _ + 2 => rfl
          rwa [he] at hR⟩
      · rintro ⟨h1, h2, h3⟩
        refine ⟨⟨h1, h2⟩, fun q hqH hqB' ↦ ?_⟩
        have hqB := (hφqB _ fun i ↦ by
          match i with | 0 => exact hqH | 1 => exact hΦH | 2 => exact hEl.1 hBN
                       | k + 3 => exact hlP_H k).mp hqB'
        obtain ⟨pr, hprH, hqp, hR⟩ := h3 q hqB
        exact ⟨pr, hprH, (hφqp _ fun i ↦ by
          match i with | 0 => exact hprH | 1 => exact hqH | 2 => exact hΦH | 3 => exact hEl.1 hBN
                       | k + 4 => exact hlP_H k).mpr hqp, by
          rw [show φPrr = φPr.reindex _ from rfl, realize_reindex]
          have he : (envCons pr (envCons q (envCons Φ (envCons B (envOfList lP)))) ∘
              fun i ↦ match i with | 0 => 0 | 1 => 1 | k + 2 => k + 4) =
              envCons pr (envCons q (envOfList lP)) := funext fun i ↦ by
            match i with | 0 | 1 | _ + 2 => rfl
          rwa [he]⟩
  obtain ⟨Φ, hΦN, hΦR⟩ := elemSubmodel_witness hEl (φ := φΦ)
    (fun i ↦ by cases i with | zero => exact hBN | succ k => exact envOfList_mem_N h0N hlP_N k)
    (let ⟨Φ₀, hΦ₀H, h⟩ := hΦ_ex_in_H; ⟨Φ₀, hΦ₀H, (hΦ_iff hΦ₀H).mpr h⟩)
  obtain ⟨hΦ_fn, hΦ_dom, hΦ_q⟩ := (hΦ_iff (hEl.1 hΦN)).mp hΦR
  refine ⟨Φ, hΦN, hΦ_fn, hΦ_dom, fun q hqB ↦ ?_⟩
  obtain ⟨pr, hprH, hqp, hprR⟩ := hΦ_q q hqB
  obtain ⟨A, hAH, g, hgH, rfl, hmac, hgf, hgd, hgw⟩ := (hφPr (hEl.1 (hBsubN hqB)) hprH).mp hprR
  refine ⟨A, g, hqp, hmac, hgf, hgd, fun p hp ↦ ?_⟩
  obtain ⟨w, hwH, hpg, hwR⟩ := hgw p hp
  obtain ⟨C, _, rk, _, Hp, _, Hn, _, rfl, hG⟩ := (hφW (hEl.1 (hBsubN hqB)) (hH _ hAH hp) hwH).mp hwR
  exact ⟨C, rk, Hp, Hn, hpg, hG⟩

end TopologyByExample.Forcing.CaptureWideModels
