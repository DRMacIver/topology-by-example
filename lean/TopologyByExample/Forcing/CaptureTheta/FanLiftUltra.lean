/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TupleFan
public import TopologyByExample.Forcing.CaptureTheta.GuideLift
public import TopologyByExample.Forcing.CaptureFrame.TupleTests
public import TopologyByExample.Forcing.CaptureFrame.Algebra
public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete

/-!
# Lifting a `Capture.Trace.Measurable` ultrafilter across extra-vertex towers

We construct the coherent family of lifted ultrafilters `U_n` over a
`ReadTupleTower M X` starting from any single nonprincipal ultrafilter `U₀`
in `M[G₀]` that satisfies `Capture.Trace.Measurable S (tests M[G₀] X S) U₀`
(such as the ultrafilter produced by `CaptureFormula.Stage.serve_graph` or
`serve_idle`):

1. `borel_phi_mem`: using `CaptureFrame.Base.tuple_borel`, `Base.closed.join`,
   `Capture.Trace.Measurable`, and `Base.read_tuples`, every internal
   `ω`-sequence `R ∈ funsIn V ω (borel V X n)` has a Borel `U₀`-decision
   `{ y ∈ tuples V X n | { k ∈ ω | y ∈ apply R k } ∈ U₀ } ∈ borel V X n`.
2. `codeBase_mono`, `hasEval_pad`, `evalCodeOn_pad`: every deterministic
   Borel code of arity `n` is automatically a valid deterministic Borel code
   of arity `n + k` evaluating via `dropLast n` (zero renaming needed!).
3. `pairOfUltra`: the internal `V`-set of pairs `(C, C_phi)` where `C` is an
   `ω`-sequence of deterministic Borel codes of arity `n` over `V, X` and
   `C_phi` is a deterministic Borel code evaluating to the `U₀`-limit of `C`
   on `tuples V X n`.
4. `liftUltraOfPairs`: the lifted ultrafilter on `powersetIn W ω` defined in
   any extension `W ⊇ V` from `x ∈ tuples W (cantorRealsIn W) (zfNat n)` and
   `pairOfUltra V X U₀ n`, together with `liftUltra_isUltra`, `liftUltra_extends`,
   `liftUltra_phi_iff`, and `liftUltra_ext` (coherence between `n` and `n + k`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame Capture.Trace

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S U₀ R C A B x z : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Borel `U₀`-decisions from `Capture.Trace.Measurable` -/

private theorem pair_mem_inv {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}}
    (hp : ZFSet.pair x y ∈ V) : x ∈ V ∧ y ∈ V := by
  have hxy : ({x, y} : ZFSet.{u}) ∈ V :=
    TransitiveModel.trans hp (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  exact ⟨TransitiveModel.trans hxy (ZFSet.mem_insert _ _),
    TransitiveModel.trans hxy (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Helper definability of `unpack` projections. -/
private theorem def_fst_snd_eq {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V (fun pr a ↦ a = (unpack pr).1) ∧
    Definable2 V (fun pr b ↦ b = (unpack pr).2) := by
  have h1 : Definable2 V fun pr a ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ a = x) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ a = ∅) := by zfdef
  have h2 : Definable2 V fun pr b ↦
      (∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y ∧ b = y) ∨
      ((¬ ∃ x ∈ V, ∃ y ∈ V, pr = ZFSet.pair x y) ∧ b = ∅) := by zfdef
  refine ⟨h1.of_iff fun ρ hρ ↦ ?_, h2.of_iff fun ρ hρ ↦ ?_⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_mem_inv (he ▸ hρ 0)
      constructor
      · rintro (⟨x', _, y', _, he'', hax⟩ | ⟨hn, _⟩)
        · exact hax.trans (ZFSet.pair_inj.mp (he''.symm.trans he)).1
        · exact (hn ⟨_, hx, _, hy, he⟩).elim
      · intro h; exact .inl ⟨_, hx, _, hy, he, h⟩
    · have hf : (unpack (ρ 0)).1 = ∅ := congrArg Prod.fst hnp
      dsimp only
      rw [hf]
      exact ⟨fun h ↦ h.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
          have hp := congrArg Prod.fst (unpack_pair x y)
          rw [← he, hf] at hp; exact ha.trans hp.symm)
        And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.fst (unpack_pair x y)
            rw [← he, hf] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩
  · rcases unpack_cases (ρ 0) with he | hnp
    · obtain ⟨hx, hy⟩ := pair_mem_inv (he ▸ hρ 0)
      constructor
      · rintro (⟨x', _, y', _, he'', hay⟩ | ⟨hn, _⟩)
        · exact hay.trans (ZFSet.pair_inj.mp (he''.symm.trans he)).2
        · exact (hn ⟨_, hx, _, hy, he⟩).elim
      · intro h; exact .inl ⟨_, hx, _, hy, he, h⟩
    · have hs : (unpack (ρ 0)).2 = ∅ := congrArg Prod.snd hnp
      dsimp only
      rw [hs]
      exact ⟨fun h ↦ h.elim (fun ⟨x, _, y, _, he, ha⟩ ↦ by
          have hp := congrArg Prod.snd (unpack_pair x y)
          rw [← he, hs] at hp; exact ha.trans hp.symm)
        And.right,
        fun ha ↦ by
          by_cases hex : ∃ x ∈ V, ∃ y ∈ V, ρ 0 = ZFSet.pair x y
          · obtain ⟨x, hx, y, hy, he⟩ := hex
            have hp := congrArg Prod.snd (unpack_pair x y)
            rw [← he, hs] at hp; exact .inl ⟨x, hx, y, hy, he, ha.trans hp⟩
          · exact .inr ⟨hex, ha⟩⟩

private theorem unpack_fst_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}}
    (hp : p ∈ V) : (unpack p).1 ∈ V := by
  rcases unpack_cases p with he | h
  · exact (pair_mem_inv (he ▸ hp)).1
  · rw [congrArg Prod.fst h]; exact empty_mem V

private theorem unpack_snd_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}}
    (hp : p ∈ V) : (unpack p).2 ∈ V := by
  rcases unpack_cases p with he | h
  · exact (pair_mem_inv (he ▸ hp)).2
  · rw [congrArg Prod.snd h]; exact empty_mem V

/-- From `CaptureFrame.Base V X S`, `Sections V X`, and a `tests V X S`-measurable
ultrafilter `U₀`, every internal `ω`-sequence `R ∈ funsIn V ω (borel V X n)` has
a Borel `U₀`-limit on `tuples V X n`. -/
theorem borel_phi_mem (hBase : CaptureFrame.Base V X S) (hsec : Sections V X)
    (hU₀ : Narrow.IsUltra V U₀) (hMeas : Measurable S (tests V X S) U₀)
    (n : ℕ)
    (hR : R ∈ funsIn V ZFSet.omega.{u} (borel V X (zfNat n))) :
    ZFSet.sep (fun t ↦ ZFSet.sep (fun k ↦ t ∈ apply R k) ZFSet.omega.{u} ∈ U₀)
      (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := by
  have hn : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hBm := borel_mem _ hBase.mem_X _ (trans omega_mem hn)
  obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBm).mp hR
  have halg : Algebra S (tests V X S) := hBase.algebra hsec
  let slice (k : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ (unpack z).2 = k ∧ (unpack z).1 ∈ apply R k) S
  have hslice_mem : ∀ k ∈ ZFSet.omega.{u}, slice k ∈ tests V X S := fun k hk ↦ by
    have hk_test : apply R k ∈ tests V X S :=
      hBase.tuple_borel hsec hn (apply_mem_codomain hRf hk)
    have hkn : k ∈ S := hBase.test_sub hBase.naturals hk
    exact Unary.test (Read.and halg
      (Read.eq halg (.right (.var 0)) (.const hkn))
      (Read.pred halg hk_test (.left (.var 0))))
  let R_set : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ (unpack z).2 ∈ ZFSet.omega.{u} ∧ (unpack z).1 ∈ apply R (unpack z).2) S
  have hdef_fst := (def_fst_snd_eq (V := V)).1
  have hdef_snd := (def_fst_snd_eq (V := V)).2
  have hdef_z : Definable2 V fun z k ↦ (unpack z).2 = k ∧ (unpack z).1 ∈ apply R k := by
    have h1 : Definable2 V fun z k ↦ (unpack z).2 = k := by
      have := (by zfdef [hdef_snd] : Definable2 V fun z k ↦ ∃ b ∈ V, b = (unpack z).2 ∧ b = k)
      exact this.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hb, hbk⟩ ↦ hb.symm.trans hbk, fun hbk ↦ ⟨_, unpack_snd_mem (hρ 0), rfl, hbk⟩⟩
    have h2 : Definable2 V fun z k ↦ ∃ a ∈ V, a = (unpack z).1 ∧ a ∈ apply R k := by
      zfdef [hdef_fst, def_app, app_mem]
    exact (h1.and (h2.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, ha, hm⟩ ↦ ha ▸ hm, fun hm ↦ ⟨_, unpack_fst_mem (hρ 0), rfl, hm⟩⟩))
  have hFam_def : Definable1 V fun A ↦ ∃ k ∈ ZFSet.omega.{u}, A = slice k := by
      have hSm := hBase.mem_S
      have h : Definable1 V fun A ↦ ∃ k ∈ ZFSet.omega.{u},
          ∀ z ∈ V, z ∈ A ↔ z ∈ S ∧ (unpack z).2 = k ∧ (unpack z).1 ∈ apply R k := by
        zfdef [hdef_z]
      refine h.of_iff fun ρ hρ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ V
        · exact (hall z hz).trans (by rw [ZFSet.mem_sep])
        · exact ⟨fun h' ↦ (hz (trans (hρ 0) h')).elim,
            fun h' ↦ (hz (trans hSm (ZFSet.mem_sep.mp h').1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_sep]
  have hR_set_test : R_set ∈ tests V X S := by
    let Fam := ZFSet.sep (fun A ↦ ∃ k ∈ ZFSet.omega.{u}, A = slice k) (tests V X S)
    have hFam_mem : Fam ∈ V :=
      sep_mem_of_definable hFam_def (tests_mem hBase.mem_X hBase.mem_S)
    have hFam_sub : Fam ⊆ tests V X S := ZFSet.sep_subset
    have hFam_cnt : IsCountableIn V Fam := by
      have hTm := tests_mem hBase.mem_X hBase.mem_S
      have hrel : Definable2 V fun k A ↦ A = slice k := by
        have hSm := hBase.mem_S
        have h : Definable2 V fun k A ↦
            ∀ z ∈ V, z ∈ A ↔ z ∈ S ∧ (unpack z).2 = k ∧ (unpack z).1 ∈ apply R k := by
          zfdef [hdef_z]
        refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ ?_⟩
        · by_cases hz : z ∈ V
          · exact (hall z hz).trans (by rw [ZFSet.mem_sep])
          · exact ⟨fun h' ↦ (hz (trans (hρ 1) h')).elim,
              fun h' ↦ (hz (trans hSm (ZFSet.mem_sep.mp h').1)).elim⟩
        · rw [he, ZFSet.mem_sep]
      obtain ⟨g, hgm, hgf, hgeq⟩ := exists_selector_of_definable omega_mem hTm hrel
        fun k hk ↦ ⟨slice k, hslice_mem k hk, rfl⟩
      have hsub : Fam ⊆ ran g := fun A hA ↦ by
        obtain ⟨_, k, hk, rfl⟩ := ZFSet.mem_sep.mp hA
        exact mem_ran.mpr ⟨k, hgeq k hk ▸ graph hgf hk⟩
      exact isCountableIn_of_subset hFam_mem (ran_mem hgm) hsub
        (countable_range omega_mem isCountableIn_omega hgm hgf)
    have hU := hBase.closed.join Fam hFam_mem hFam_sub hFam_cnt
    have heq : ZFSet.sUnion Fam = R_set := ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_sUnion, ZFSet.mem_sep]
      constructor
      · rintro ⟨A, hA, hzA⟩
        obtain ⟨_, k, hk, rfl⟩ := ZFSet.mem_sep.mp hA
        obtain ⟨hzS, he, hmem⟩ := ZFSet.mem_sep.mp hzA
        exact ⟨hzS, he ▸ hk, he ▸ hmem⟩
      · rintro ⟨hzS, hk, hmem⟩
        exact ⟨slice (unpack z).2, ZFSet.mem_sep.mpr ⟨hslice_mem _ hk, _, hk, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hzS, rfl, hmem⟩⟩
    rwa [heq] at hU
  have hE_bin : Binary S (tests V X S) fun t k ↦ ZFSet.pair t k ∈ R_set :=
    Read.pred halg hR_set_test (.pair (.var 0) (.var 1))
  have hlim_un : Unary S (tests V X S) fun t ↦ Large U₀ (fun k ↦ ZFSet.pair t k ∈ R_set) :=
    hMeas _ hE_bin
  have hread := hBase.read_tuples hn hlim_un.test
  refine hread.of_iff fun t ht ↦ ?_
  rw [ZFSet.mem_sep, and_iff_right (hBase.tuples_sub hn ht)]
  have htS : t ∈ S := hBase.tuples_sub hn ht
  constructor
  · rintro ⟨A, hAU, hsub⟩
    have hA_sub : A ⊆ ZFSet.sep (fun k ↦ t ∈ apply R k) ZFSet.omega.{u} := fun k hk ↦ by
      have hkω : k ∈ ZFSet.omega.{u} := ((mem_powersetIn omega_mem).mp (hU₀.sub hAU)).2 hk
      have hp := hsub k hk
      obtain ⟨_, _, hmem⟩ := ZFSet.mem_sep.mp hp
      simp only [unpack_pair] at hmem
      exact ZFSet.mem_sep.mpr ⟨hkω, hmem⟩
    have hsep_p : ZFSet.sep (fun k ↦ t ∈ apply R k) ZFSet.omega.{u} ∈
        powersetIn V ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
        (by
          have htm := trans (tuples_mem _ hBase.mem_X _ (trans omega_mem hn)) ht
          zfdef [def_app, app_mem]) omega_mem, ZFSet.sep_subset⟩
    exact (hU₀.ultra _ hsep_p).resolve_right fun hcomp ↦ by
      obtain ⟨k, _, -, hk⟩ := hU₀.unbounded _ (hU₀.inter A hAU _ hcomp) ∅ ZFSet.omega_zero
      obtain ⟨hkA, hkC⟩ := ZFSet.mem_inter.mp hk
      exact (ZFSet.mem_sdiff.mp hkC).2 (hA_sub hkA)
  · intro hU
    refine ⟨ZFSet.sep (fun k ↦ t ∈ apply R k) ZFSet.omega.{u}, hU, fun k hk ↦ ?_⟩
    obtain ⟨hkω, hmem⟩ := ZFSet.mem_sep.mp hk
    exact ZFSet.mem_sep.mpr
      ⟨halg.pair htS (hBase.test_sub hBase.naturals hkω),
       by simpa only [unpack_pair] using hkω,
       by simpa only [unpack_pair] using hmem⟩

/-! ### 2. Padding deterministic Borel codes to higher arities -/

/-- `codeLabel` is monotone in the arity. -/
theorem codeLabel_mono {l₁ l₂ : ZFSet.{u}} (hsub : l₁ ⊆ l₂) :
    codeLabel l₁ ⊆ codeLabel l₂ := by
  intro x hx
  rcases ZFSet.mem_union.mp hx with h | h
  · exact ZFSet.mem_union.mpr (.inl h)
  · refine ZFSet.mem_union.mpr (.inr ?_)
    obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
      ZFSet.pair_mem_prod.mpr ⟨hsub hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
      i, hsub hi, j, hj, b, hb, rfl⟩

/-- `codeBase` is monotone in the arity. -/
theorem codeBase_mono {l₁ l₂ : ZFSet.{u}} (hsub : l₁ ⊆ l₂) :
    codeBase l₁ ⊆ codeBase l₂ := fun z hz ↦ by
  obtain ⟨s, hs, lbl, hl, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hs, codeLabel_mono hsub hl⟩

/-- Local definability of `dropLast n` using `mem_restrict`. -/
private theorem def_dropLast_local (n : ℕ) :
    Definable2 V fun p q ↦ q = dropLast n p := by
  have hnv : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have h : Definable2 V fun p q ↦ ∀ z ∈ V, z ∈ q ↔ z ∈ p ∧
      ∃ a ∈ zfNat n, ∃ b ∈ V, z = ZFSet.pair a b := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ ?_⟩
  · by_cases hz : z ∈ V
    · refine (hall z hz).trans ?_
      rw [dropLast, mem_restrict]
      exact and_congr_right fun hz0 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
        ⟨fun ⟨b, _, hze⟩ ↦ ⟨b, hze⟩,
         fun ⟨b, hze⟩ ↦ ⟨b, (pair_mem_inv (hze ▸ trans (hρ 0) hz0)).2, hze⟩⟩
    · exact ⟨fun h' ↦ (hz (trans (hρ 1) h')).elim,
        fun h' ↦ (hz (trans (hρ 0) (mem_restrict.mp h').1)).elim⟩
  · rw [he, dropLast, mem_restrict]
    exact and_congr_right fun hz0 ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
      ⟨fun ⟨b, hze⟩ ↦ ⟨b, (pair_mem_inv (hze ▸ trans (hρ 0) hz0)).2, hze⟩,
       fun ⟨b, _, hze⟩ ↦ ⟨b, hze⟩⟩

/-- `dropLast n u ∈ V` for any `u ∈ V`. -/
private theorem dropLast_mem_V (n : ℕ) {u : ZFSet.{u}} (hu : u ∈ V) : dropLast n u ∈ V := by
  have hnv : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  have h : Definable1 V fun w ↦ ∃ a ∈ zfNat n, ∃ b ∈ V, w = ZFSet.pair a b := by zfdef
  have heq : dropLast n u = ZFSet.sep (fun w ↦ ∃ a ∈ zfNat n, ∃ b ∈ V, w = ZFSet.pair a b) u :=
    ZFSet.ext fun w ↦ by
      rw [dropLast, mem_restrict, ZFSet.mem_sep]
      exact and_congr_right fun hw ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
        ⟨fun ⟨b, hwe⟩ ↦ ⟨b, (pair_mem_inv (hwe ▸ trans hu hw)).2, hwe⟩,
         fun ⟨b, _, hwe⟩ ↦ ⟨b, hwe⟩⟩
  rw [heq]
  exact sep_mem_of_definable h hu

/-- Any deterministic Borel code of arity `n` evaluates at arity `n + k`
as the preimage under `dropLast n`. -/
theorem hasEval_pad {A : ZFSet.{u}} (hX : X ∈ V) (hn : 0 < n)
    (hev : HasEval V X (zfNat n) C A) (k : ℕ) :
    HasEval V X (zfNat (n + k)) C
      (ZFSet.sep (fun z ↦ dropLast n z ∈ A) (tuples V X (zfNat (n + k)))) := by
  have hsub_n : zfNat.{u} n ⊆ zfNat.{u} (n + k) := zfNat_subset_iff.mpr (Nat.le_add_right n k)
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hmkw : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + k)
  have hTnk' : tuples V X (zfNat (n + k)) ∈ V := tuples_mem _ hX _ (trans omega_mem hmkw)
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hroot, hval⟩ := hev
  have hCsub' : C ⊆ codeBase (zfNat (n + k)) := hCsub.trans (codeBase_mono hsub_n)
  have hdef_dl := def_dropLast_local (V := V) n
  have hdl_mem : ∀ u ∈ V, dropLast n u ∈ V := fun _ hu ↦ dropLast_mem_V n hu
  have hrel : Definable2 V fun s B ↦
      B = ZFSet.sep (fun z ↦ dropLast n z ∈ apply E s) (tuples V X (zfNat (n + k))) := by
    have h : Definable2 V fun s B ↦ ∀ z ∈ V,
        z ∈ B ↔ z ∈ tuples V X (zfNat (n + k)) ∧
          ∃ w ∈ V, w = dropLast n z ∧ w ∈ apply E s := by
      zfdef [def_app, app_mem, hdef_dl]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ ?_⟩
    · by_cases hz : z ∈ V
      · refine (hall z hz).trans ?_
        rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦
          ⟨fun ⟨_, _, hw, hwm⟩ ↦ hw ▸ hwm, fun hm ↦ ⟨_, hdl_mem z hz, rfl, hm⟩⟩
      · exact ⟨fun h' ↦ (hz (trans (hρ 1) h')).elim,
          fun h' ↦ (hz (trans hTnk' (ZFSet.mem_sep.mp h').1)).elim⟩
    · rw [he, ZFSet.mem_sep]
      exact and_congr_right fun hz ↦
        ⟨fun hm ↦ ⟨_, hdl_mem z (trans hTnk' hz), rfl, hm⟩,
         fun ⟨_, _, hw, hm⟩ ↦ hw ▸ hm⟩
  have hdomE : dom E ∈ V := dom_mem hEm
  have hBmem : ∀ s ∈ dom E,
      ∃ B ∈ powersetIn V (tuples V X (zfNat (n + k))),
        B = ZFSet.sep (fun z ↦ dropLast n z ∈ apply E s) (tuples V X (zfNat (n + k))) :=
    fun s hs ↦ by
      have _ : apply E s ∈ V := apply_mem hEm (trans hdomE hs)
      have h : Definable1 V fun z ↦ ∃ w ∈ V, w = dropLast n z ∧ w ∈ apply E s := by
        zfdef [hdef_dl]
      have hmem : ZFSet.sep (fun z ↦ dropLast n z ∈ apply E s)
          (tuples V X (zfNat (n + k))) ∈ V :=
        sep_mem_of_definable (h.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, hw, hm⟩ ↦ hw ▸ hm, fun hm ↦ ⟨_, hdl_mem _ (hρ 0), rfl, hm⟩⟩) hTnk'
      exact ⟨_, (mem_powersetIn hTnk').mpr ⟨hmem, ZFSet.sep_subset⟩, rfl⟩
  obtain ⟨E', hE'm, hE'f, hE'eq⟩ := exists_selector_of_definable hdomE (powersetIn_mem hTnk')
    hrel hBmem
  have hdom_eq : dom E' = dom E := dom_eq_of_isFunc hE'f
  have hce' : IsCodeEval V X (zfNat (n + k)) C E' α r := by
    refine ⟨hce.ord, (isFunction_of_isFunc hE'f), hce.rFun, hce.dom_eq.trans hdom_eq.symm,
      fun s hs ↦ by rw [hdom_eq] at hs; exact hce.rank_mem s hs,
      fun s hs ↦ ?_⟩
    rw [hdom_eq] at hs
    rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hC, hEs⟩ |
        ⟨hC, hsn, hr, hEs⟩ | ⟨hC, hsn, hEs⟩
    · refine .inl ⟨i, hsub_n hi, j, hj, b, hb, hC, ?_⟩
      rw [hE'eq s hs, hEs]
      ext z; simp only [ZFSet.mem_sep, cylSet]
      refine and_congr_right fun hz ↦ ?_
      have hzf := (mem_tuples hX hmkw).mp hz
      have hdz : dropLast n z ∈ tuples V X (zfNat n) := dropLast_mem_tuples hX hz
      rw [apply_dropLast hzf hi, and_iff_right hdz]
    · refine .inr (.inl ⟨hC, by rwa [hdom_eq], hr, ?_⟩)
      rw [hE'eq s hs, hEs]
      ext z; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
      rw [hE'eq _ hsn, ZFSet.mem_sep]
      constructor
      · rintro ⟨hz, _, hn⟩; exact ⟨hz, fun ⟨_, hm⟩ ↦ hn hm⟩
      · rintro ⟨hz, hn⟩; exact ⟨hz, dropLast_mem_tuples hX hz, fun hm ↦ hn ⟨hz, hm⟩⟩
    · refine .inr (.inr ⟨hC, by rwa [hdom_eq], ?_⟩)
      rw [hE'eq s hs, hEs]
      ext z; simp only [ZFSet.mem_sep]
      constructor
      · rintro ⟨hz, _, m, hm, hzm⟩
        exact ⟨hz, m, hm, (hE'eq _ (hsn m hm).1).symm ▸ ZFSet.mem_sep.mpr ⟨hz, hzm⟩⟩
      · rintro ⟨hz, m, hm, hzm⟩
        rw [hE'eq _ (hsn m hm).1, ZFSet.mem_sep] at hzm
        exact ⟨hz, dropLast_mem_tuples hX hz, m, hm, hzm.2⟩
  have _ := hn
  exact ⟨hCsub', hdet, E', hE'm, α, hαm, r, hrm, hce', hdom_eq.symm ▸ hroot,
    by rw [hE'eq ∅ hroot, hval]⟩

/-- Pointwise evaluation of a padded deterministic Borel code agrees with
evaluation at `dropLast n`. -/
theorem evalCodeOn_pad (hn : 0 < n)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (n + k)))
    (hev : ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C A) :
    evalCodeOn W (n + k) C z ↔ evalCodeOn W n C (dropLast n z) := by
  obtain ⟨A, hAm, hA⟩ := hev
  have hpad : HasEval W (cantorRealsIn W) (zfNat (n + k)) C
      (ZFSet.sep (fun u ↦ dropLast n u ∈ A) (tuples W (cantorRealsIn W) (zfNat (n + k)))) :=
    hasEval_pad cantorRealsIn_mem hn hA k
  have hpm : ZFSet.sep (fun u ↦ dropLast n u ∈ A)
      (tuples W (cantorRealsIn W) (zfNat (n + k))) ∈ W := by
    have hTm : tuples W (cantorRealsIn W) (zfNat (n + k)) ∈ W :=
      tuples_mem _ cantorRealsIn_mem _ (trans omega_mem (zfNat_mem_omega (n + k)))
    have hdef_dl := def_dropLast_local (V := W) n
    have hdl_mem : ∀ u ∈ W, dropLast n u ∈ W := fun _ hu ↦ dropLast_mem_V n hu
    have hdef : Definable1 W fun u ↦ ∃ w ∈ W, w = dropLast n u ∧ w ∈ A := by zfdef [hdef_dl]
    exact sep_mem_of_definable (hdef.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hw, hm⟩ ↦ hw ▸ hm, fun hm ↦ ⟨_, hdl_mem _ (hρ 0), rfl, hm⟩⟩) hTm
  constructor
  · rintro ⟨B₁, _, hB₁, hz₁⟩
    have heq : B₁ = ZFSet.sep (fun u ↦ dropLast n u ∈ A)
        (tuples W (cantorRealsIn W) (zfNat (n + k))) :=
      HasEval.unique hB₁ hpad
    rw [heq, ZFSet.mem_sep] at hz₁
    exact ⟨A, hAm, hA, hz₁.2⟩
  · rintro ⟨B₂, _, hB₂, hz₂⟩
    have heq : B₂ = A := HasEval.unique hB₂ hA
    exact ⟨_, hpm, hpad, ZFSet.mem_sep.mpr ⟨hz, heq ▸ hz₂⟩⟩

/-! ### 3. Internal code pairs and lifted ultrafilters -/

/-- The `V`-internal set of pairs `(C, C_phi)` where `C : ω → powersetIn V (codeBase n)`
evaluates to Borel subsets of `tuples V X n` and `C_phi ∈ powersetIn V (codeBase n)`
evaluates to their `U₀`-limit on `tuples V X n`. -/
def pairOfUltra (V : Set ZFSet.{u}) [TransitiveModel V] (X U₀ : ZFSet.{u}) (n : ℕ) :
    ZFSet.{u} :=
  let cb := powersetIn V (codeBase (zfNat n))
  ZFSet.sep (fun pr ↦
    let C := (unpack pr).1
    let Cp := (unpack pr).2
    (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ borel V X (zfNat n),
      HasEval V X (zfNat n) (apply C m) B) ∧
    ∃ Bp ∈ borel V X (zfNat n),
      HasEval V X (zfNat n) Cp Bp ∧
      ∀ y ∈ tuples V X (zfNat n),
        y ∈ Bp ↔ ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
          HasEval V X (zfNat n) (apply C m) B ∧ y ∈ B) ZFSet.omega.{u} ∈ U₀)
    (ZFSet.prod (funsIn V ZFSet.omega.{u} cb) cb)

/-- `pairOfUltra V X U₀ n ∈ V`. -/
theorem pairOfUltra_mem (hX : X ∈ V) (hU₀ : U₀ ∈ V) (n : ℕ) :
    pairOfUltra V X U₀ n ∈ V := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := trans omega_mem hnw
  have hcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (codeBase_mem hnv)
  have hfm : funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) ∈ V :=
    funsIn_mem omega_mem hcbm
  have hBm : borel V X (zfNat n) ∈ V := borel_mem _ hX _ hnv
  have hTm : tuples V X (zfNat n) ∈ V := tuples_mem _ hX _ hnv
  have hdef : Definable1 V fun pr ↦
      (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ borel V X (zfNat n),
        HasEval V X (zfNat n) (apply (unpack pr).1 m) B) ∧
      ∃ Bp ∈ borel V X (zfNat n),
        HasEval V X (zfNat n) (unpack pr).2 Bp ∧
        ∀ y ∈ tuples V X (zfNat n),
          y ∈ Bp ↔ ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
            HasEval V X (zfNat n) (apply (unpack pr).1 m) B ∧ y ∈ B) ZFSet.omega.{u} ∈ U₀ := by
    have hfst := (def_fst_snd_eq (V := V)).1
    have hsnd := (def_fst_snd_eq (V := V)).2
    have hsep_def : Definable2 V fun pr y ↦
        ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
          HasEval V X (zfNat n) (apply (unpack pr).1 m) B ∧ y ∈ B) ZFSet.omega.{u} ∈ U₀ := by
      have h : Definable2 V fun pr y ↦ ∃ s ∈ U₀, ∀ m ∈ V,
          m ∈ s ↔ m ∈ ZFSet.omega.{u} ∧ ∃ C ∈ V, C = (unpack pr).1 ∧
            ∃ B ∈ borel V X (zfNat n),
              HasEval V X (zfNat n) (apply C m) B ∧ y ∈ B := by
        zfdef [def_hasEval hX hnv, def_app, app_mem, hfst]
      refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨s, hsU, hall⟩ ↦ ?_, fun hmem ↦ ?_⟩
      · have heq : s = ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
            HasEval V X (zfNat n) (apply (unpack (ρ 0)).1 m) B ∧ ρ 1 ∈ B) ZFSet.omega.{u} :=
          ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ V
            · refine (hall m hm).trans ?_
              rw [ZFSet.mem_sep]
              exact and_congr_right fun _ ↦
                ⟨fun ⟨_, _, hC, hB⟩ ↦ hC ▸ hB,
                 fun hB ↦ ⟨_, unpack_fst_mem (hρ 0), rfl, hB⟩⟩
            · exact ⟨fun h' ↦ (hm (trans (trans hU₀ hsU) h')).elim,
                fun h' ↦ (hm (trans omega_mem (ZFSet.mem_sep.mp h').1)).elim⟩
        exact (heq ▸ hsU :
          ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
            HasEval V X (zfNat n) (apply (unpack (ρ 0)).1 m) B ∧ ρ 1 ∈ B)
              ZFSet.omega.{u} ∈ U₀)
      · refine ⟨_, hmem, fun m _ ↦ ?_⟩
        rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦
          ⟨fun hB ↦ ⟨_, unpack_fst_mem (hρ 0), rfl, hB⟩,
           fun ⟨_, _, hC, hB⟩ ↦ hC ▸ hB⟩
    have h1 : Definable1 V fun pr ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ C ∈ V, C = (unpack pr).1 ∧
        ∃ B ∈ borel V X (zfNat n), HasEval V X (zfNat n) (apply C m) B := by
      zfdef [def_hasEval hX hnv, def_app, app_mem, hfst]
    have h2 : Definable1 V fun pr ↦ ∃ Cp ∈ V, Cp = (unpack pr).2 ∧
        ∃ Bp ∈ borel V X (zfNat n), HasEval V X (zfNat n) Cp Bp ∧
          ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔ ZFSet.sep (fun m ↦ ∃ B ∈ borel V X (zfNat n),
            HasEval V X (zfNat n) (apply (unpack pr).1 m) B ∧ y ∈ B) ZFSet.omega.{u} ∈ U₀ := by
      zfdef [def_hasEval hX hnv, hsnd, hsep_def]
    exact (h1.and h2).of_iff fun ρ hρ ↦ and_congr
      (forall₂_congr fun _ _ ↦
        ⟨fun ⟨_, _, hC, hB⟩ ↦ hC ▸ hB, fun hB ↦ ⟨_, unpack_fst_mem (hρ 0), rfl, hB⟩⟩)
      ⟨fun ⟨_, _, hC, hB⟩ ↦ hC ▸ hB, fun hB ↦ ⟨_, unpack_snd_mem (hρ 0), rfl, hB⟩⟩
  exact sep_mem_of_definable hdef (prod_mem hfm hcbm)

/-- The lifted ultrafilter on `powersetIn W ω` built from `pairOfUltra` and
the generic tuple `x ∈ tuples W (cantorRealsIn W) (zfNat n)`. -/
def liftUltraOfPairs (W : Set ZFSet.{u}) [TransitiveModel W]
    (x pairs : ZFSet.{u}) (n : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∃ pr ∈ pairs,
    (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply (unpack pr).1 m) x) ∧
    evalCodeOn W n (unpack pr).2 x)
    (powersetIn W ZFSet.omega.{u})

/-- `liftUltraOfPairs W x pairs n ∈ W`. -/
theorem liftUltraOfPairs_mem {pairs : ZFSet.{u}} (hxm : x ∈ W) (hpairs : pairs ∈ W) (n : ℕ) :
    liftUltraOfPairs W x pairs n ∈ W := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ W := trans omega_mem hnw
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hdef_ev : Definable2 W fun C y ↦ evalCodeOn W n C y := by
    unfold evalCodeOn
    zfdef [def_hasEval hcr hnv]
  have hdef : Definable1 W fun A ↦ ∃ pr ∈ pairs,
      (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply (unpack pr).1 m) x) ∧
      evalCodeOn W n (unpack pr).2 x := by
    have hfst := (def_fst_snd_eq (V := W)).1
    have hsnd := (def_fst_snd_eq (V := W)).2
    have h : Definable1 W fun A ↦ ∃ pr ∈ pairs,
        ∃ C ∈ W, C = (unpack pr).1 ∧ ∃ Cp ∈ W, Cp = (unpack pr).2 ∧
          (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔ evalCodeOn W n (apply C m) x) ∧
          evalCodeOn W n Cp x := by
      zfdef [hdef_ev, def_app, app_mem, hfst, hsnd]
    exact h.of_iff fun ρ _ ↦ exists_congr fun pr ↦ and_congr_right fun hpr ↦
      ⟨fun ⟨_, _, hC, _, _, hCp, hr⟩ ↦ hC ▸ hCp ▸ hr,
       fun hr ↦ ⟨_, unpack_fst_mem (trans hpairs hpr), rfl,
         _, unpack_snd_mem (trans hpairs hpr), rfl, hr⟩⟩
  exact sep_mem_of_definable hdef (powersetIn_mem omega_mem)

end TopologyByExample.Forcing.CaptureTheta
