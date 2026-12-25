/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelConeCodeTable

/-!
# Uniform first-order formulas for Case 2 Borel-cone code construction

Provides a tiny `Unif` DSL for parameter-free `ZFFormula`s whose semantics are uniform
across every `TransitiveModel W` containing the standard finite/countable code constants,
allowing `truth_lemma` on `P₀` to transfer `code_all` from one generic `G₀` to every `G₀'`
extending a condition `p₀ ∈ G₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Forcing

/-! ### 1. The `Unif` combinator DSL -/

/-- A predicate realized by a single `ZFFormula` uniformly across all `TransitiveModel W`. -/
def Unif (R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ W) → (Realize W φ ρ ↔ R W ρ)

namespace Unif

/-- Membership `ρ i ∈ ρ j`. -/
theorem mem (i j : ℕ) : Unif.{u} fun _ _ ρ ↦ ρ i ∈ ρ j :=
  ⟨.mem i j, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Equality `ρ i = ρ j`. -/
theorem eq (i j : ℕ) : Unif.{u} fun _ _ ρ ↦ ρ i = ρ j :=
  ⟨.eq i j, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Negation. -/
theorem not {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) : Unif fun W _ ρ ↦ ¬ R W ρ :=
  let ⟨φ, hφ⟩ := h
  ⟨.not φ, fun W _ ρ hρ ↦ by rw [realize_not, hφ W ρ hρ]⟩

/-- Conjunction. -/
theorem and {R S : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (hR : Unif R) (hS : Unif S) : Unif fun W _ ρ ↦ R W ρ ∧ S W ρ :=
  let ⟨φ, hφ⟩ := hR; let ⟨ψ, hψ⟩ := hS
  ⟨.and φ ψ, fun W _ ρ hρ ↦ by rw [realize_and, hφ W ρ hρ, hψ W ρ hρ]⟩

/-- Disjunction. -/
theorem or {R S : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (hR : Unif R) (hS : Unif S) : Unif fun W _ ρ ↦ R W ρ ∨ S W ρ :=
  let ⟨φ, hφ⟩ := hR; let ⟨ψ, hψ⟩ := hS
  ⟨.or φ ψ, fun W _ ρ hρ ↦ by rw [realize_or, hφ W ρ hρ, hψ W ρ hρ]⟩

/-- Implication. -/
theorem imp {R S : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (hR : Unif R) (hS : Unif S) : Unif fun W _ ρ ↦ R W ρ → S W ρ :=
  let ⟨φ, hφ⟩ := hR; let ⟨ψ, hψ⟩ := hS
  ⟨.imp φ ψ, fun W _ ρ hρ ↦ by rw [realize_imp, hφ W ρ hρ, hψ W ρ hρ]⟩

/-- Equivalence. -/
theorem iff {R S : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (hR : Unif R) (hS : Unif S) : Unif fun W _ ρ ↦ R W ρ ↔ S W ρ :=
  let ⟨φ, hφ⟩ := hR; let ⟨ψ, hψ⟩ := hS
  ⟨.iff φ ψ, fun W _ ρ hρ ↦ by rw [realize_iff, hφ W ρ hρ, hψ W ρ hρ]⟩

/-- Existential quantification over `W`. -/
theorem ex {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) : Unif fun W _ ρ ↦ ∃ x ∈ W, R W (envCons x ρ) :=
  let ⟨φ, hφ⟩ := h
  ⟨.ex φ, fun W _ ρ hρ ↦ by
    rw [realize_ex]
    exact exists_congr fun x ↦ and_congr_right fun hx ↦
      hφ W (envCons x ρ) (fun i ↦ by cases i with | zero => exact hx | succ j => exact hρ j)⟩

/-- Universal quantification over `W`. -/
theorem all {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) : Unif fun W _ ρ ↦ ∀ x ∈ W, R W (envCons x ρ) :=
  let ⟨φ, hφ⟩ := h
  ⟨.all φ, fun W _ ρ hρ ↦ by
    rw [realize_all]
    exact forall_congr' fun x ↦ imp_congr_right fun hx ↦
      hφ W (envCons x ρ) (fun i ↦ by cases i with | zero => exact hx | succ j => exact hρ j)⟩

/-- Rewrite under a semantic equivalence. -/
theorem of_iff {R S : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R)
    (heq : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → (R W ρ ↔ S W ρ)) : Unif S :=
  let ⟨φ, hφ⟩ := h
  ⟨φ, fun W _ ρ hρ ↦ (hφ W ρ hρ).trans (heq W ρ hρ)⟩

/-- Lift an existing `ZFFormula` into `Unif`. -/
theorem raw (φ : ZFFormula) : Unif.{u} fun W _ ρ ↦ Realize W φ ρ :=
  ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩

/-- Reindex free variables. -/
theorem reindex {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) (f : ℕ → ℕ) : Unif fun W _ ρ ↦ R W (ρ ∘ f) :=
  let ⟨φ, hφ⟩ := h
  ⟨φ.reindex f, fun W _ ρ hρ ↦ by
    rw [realize_reindex]; exact hφ W (ρ ∘ f) (fun i ↦ hρ (f i))⟩

/-- Subset `ρ i ⊆ ρ j`. -/
theorem sub (i j : ℕ) : Unif.{u} fun _ _ ρ ↦ ρ i ⊆ ρ j :=
  ((mem 0 (i + 1)).imp (mem 0 (j + 1))).all.of_iff fun _ _ _ hρ ↦
    ⟨fun h x hx ↦ h x (TransitiveModel.trans (hρ i) hx) hx, fun h _ _ hx ↦ h hx⟩

/-- Ordered pair equality `ρ iz = ZFSet.pair (ρ ia) (ρ ib)`. -/
theorem isPair (iz ia ib : ℕ) : Unif.{u} fun _ _ ρ ↦ ρ iz = ZFSet.pair (ρ ia) (ρ ib) := by
  have hs : ∀ ix iu : ℕ, Unif.{u} fun _ _ ρ ↦ ∀ v, v ∈ ρ iu ↔ v = ρ ix := fun ix iu ↦
    ((mem 0 (iu + 1)).iff (eq 0 (ix + 1))).all.of_iff fun _ _ ρ hρ ↦
      ⟨fun h v ↦ ⟨fun hv ↦ (h v (TransitiveModel.trans (hρ iu) hv)).mp hv,
          fun hv ↦ (h v (hv ▸ hρ ix)).mpr hv⟩,
       fun h v _ ↦ h v⟩
  have hpr : ∀ ix iy iu : ℕ, Unif.{u} fun _ _ ρ ↦ ∀ v, v ∈ ρ iu ↔ v = ρ ix ∨ v = ρ iy :=
    fun ix iy iu ↦
    ((mem 0 (iu + 1)).iff ((eq 0 (ix + 1)).or (eq 0 (iy + 1)))).all.of_iff fun _ _ ρ hρ ↦
      ⟨fun h v ↦ ⟨fun hv ↦ (h v (TransitiveModel.trans (hρ iu) hv)).mp hv,
          fun hv ↦ (h v (hv.elim (· ▸ hρ ix) (· ▸ hρ iy))).mpr hv⟩,
       fun h v _ ↦ h v⟩
  exact ((mem 0 (iz + 1)).iff ((hs (ia + 1) 0).or (hpr (ia + 1) (ib + 1) 0))).all.of_iff
    fun W _ ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      have hiff : ∀ u, ((∀ v, v ∈ u ↔ v = ρ ia) ∨ (∀ v, v ∈ u ↔ v = ρ ia ∨ v = ρ ib)) ↔
          u ∈ ZFSet.pair (ρ ia) (ρ ib) := fun u ↦ by
        rw [ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
        exact or_congr
          ⟨fun h ↦ ZFSet.ext fun v ↦ (h v).trans ZFSet.mem_singleton.symm,
           fun h v ↦ h ▸ ZFSet.mem_singleton⟩
          ⟨fun h ↦ ZFSet.ext fun v ↦ (h v).trans
              (by rw [ZFSet.mem_insert_iff, ZFSet.mem_singleton]),
           fun h v ↦ by rw [h, ZFSet.mem_insert_iff, ZFSet.mem_singleton]⟩
      constructor
      · intro h; refine ZFSet.ext fun u ↦ ?_
        by_cases hu : u ∈ W
        · exact (h u hu).trans (hiff u)
        · exact ⟨fun h' ↦ (hu (TransitiveModel.trans (hρ iz) h')).elim,
            fun h' ↦ (hu (TransitiveModel.trans (pair_mem (hρ ia) (hρ ib)) h')).elim⟩
      · intro he u _; rw [he]; exact (hiff u).symm

/-- Pair membership `ZFSet.pair (ρ ia) (ρ ib) ∈ ρ iC`. -/
theorem pairMem (ia ib iC : ℕ) : Unif.{u} fun _ _ ρ ↦ ZFSet.pair (ρ ia) (ρ ib) ∈ ρ iC :=
  ((mem 0 (iC + 1)).and (isPair 0 (ia + 1) (ib + 1))).ex.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨_, _, hp, he⟩ ↦ he ▸ hp, fun hp ↦ ⟨_, TransitiveModel.trans (hρ iC) hp, hp, rfl⟩⟩

/-- Nested pair membership `ZFSet.pair (ZFSet.pair (ρ ia) (ρ ib)) (ρ ic) ∈ ρ iC`. -/
theorem pairPairMem (ia ib ic iC : ℕ) :
    Unif.{u} fun _ _ ρ ↦ ZFSet.pair (ZFSet.pair (ρ ia) (ρ ib)) (ρ ic) ∈ ρ iC :=
  ((isPair 0 (ia + 1) (ib + 1)).and (pairMem 0 (ic + 1) (iC + 1))).ex.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm, fun hm ↦ ⟨_, pair_mem (hρ ia) (hρ ib), rfl, hm⟩⟩

/-- Singleton equality `ρ iz = {ρ ia}`. -/
theorem isSingleton (iz ia : ℕ) : Unif.{u} fun _ _ ρ ↦ ρ iz = {ρ ia} :=
  ((mem 0 (iz + 1)).iff (eq 0 (ia + 1))).all.of_iff fun _ _ ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro h; refine ZFSet.ext fun x ↦ ?_
      rw [ZFSet.mem_singleton]
      exact ⟨fun hx ↦ (h x (TransitiveModel.trans (hρ iz) hx)).mp hx,
        fun hx ↦ (h x (hx ▸ hρ ia)).mpr hx⟩
    · intro he x _; rw [he, ZFSet.mem_singleton]

/-- Function-graph predicate `ZFSet.IsFunc (ρ idom) (ρ icod) (ρ ifn)`. -/
theorem isFunc (idom icod ifn : ℕ) :
    Unif.{u} fun _ _ ρ ↦ ZFSet.IsFunc (ρ idom) (ρ icod) (ρ ifn) := by
  have ha : Unif.{u} fun _ _ ρ ↦
      ∀ p ∈ ρ ifn, ∃ a ∈ ρ idom, ∃ b ∈ ρ icod, p = ZFSet.pair a b :=
    ((mem 0 (ifn + 1)).imp
      ((mem 0 (idom + 2)).and ((mem 0 (icod + 3)).and (isPair 2 1 0)).ex).ex).all.of_iff
      fun _ _ ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h p hp ↦
            let ⟨a, _, ha, b, _, hb, he⟩ := h p (TransitiveModel.trans (hρ ifn) hp) hp
            ⟨a, ha, b, hb, he⟩,
          fun h p _ hp ↦ let ⟨a, ha, b, hb, he⟩ := h p hp
            ⟨a, TransitiveModel.trans (hρ idom) ha, ha,
             b, TransitiveModel.trans (hρ icod) hb, hb, he⟩⟩
  have hb : Unif.{u} fun _ _ ρ ↦
      ∀ a ∈ ρ idom, ∃ b ∈ ρ icod, ZFSet.pair a b ∈ ρ ifn ∧
        ∀ b' ∈ ρ icod, ZFSet.pair a b' ∈ ρ ifn → b' = b :=
    ((mem 0 (idom + 1)).imp
      ((mem 0 (icod + 2)).and ((pairMem 1 0 (ifn + 2)).and
        (((mem 0 (icod + 3)).and (pairMem 2 0 (ifn + 3))).imp (eq 0 1)).all)).ex).all.of_iff
      fun _ _ ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h a ha ↦ by
            obtain ⟨b, _, hb, hpm, huniq⟩ := h a (TransitiveModel.trans (hρ idom) ha) ha
            exact ⟨b, hb, hpm, fun b' hb' hpm' ↦
              huniq b' (TransitiveModel.trans (hρ icod) hb') ⟨hb', hpm'⟩⟩,
          fun h a _ ha ↦ by
            obtain ⟨b, hb, hpm, huniq⟩ := h a ha
            exact ⟨b, TransitiveModel.trans (hρ icod) hb, hb, hpm,
              fun b' _ ⟨hb', hpm'⟩ ↦ huniq b' hb' hpm'⟩⟩
  exact (ha.and hb).of_iff fun _ _ ρ _ ↦
    ⟨fun ⟨h1, h2⟩ ↦ ⟨fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := h1 p hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
      fun a ha ↦ by
        obtain ⟨b, hb, hpm, huniq⟩ := h2 a ha
        refine ⟨b, hpm, fun b' hb' ↦ ?_⟩
        obtain ⟨_, _, b'', hb'', he⟩ := h1 (ZFSet.pair a b') hb'
        exact huniq b' ((ZFSet.pair_inj.mp he).2 ▸ hb'') hb'⟩,
     fun ⟨h1, h2⟩ ↦ ⟨fun p hp ↦ ZFSet.mem_prod.mp (h1 hp),
      fun a ha ↦ by
        obtain ⟨b, hbm, hbu⟩ := h2 a ha
        exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hbm)).2, hbm, fun b' _ hb' ↦ hbu b' hb'⟩⟩⟩

/-- Bounded existential `∃ x ∈ ρ idom, ...`. -/
theorem bex (idom : ℕ) {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) : Unif fun W _ ρ ↦ ∃ x ∈ ρ idom, R W (envCons x ρ) :=
  ((mem 0 (idom + 1)).and h).ex.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hx, hR⟩ ↦ ⟨x, hx, hR⟩,
     fun ⟨x, hx, hR⟩ ↦ ⟨x, TransitiveModel.trans (hρ idom) hx, hx, hR⟩⟩

/-- Bounded universal `∀ x ∈ ρ idom, ...`. -/
theorem ball (idom : ℕ) {R : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop}
    (h : Unif R) : Unif fun W _ ρ ↦ ∀ x ∈ ρ idom, R W (envCons x ρ) :=
  ((mem 0 (idom + 1)).imp h).all.of_iff fun _ _ _ hρ ↦
    ⟨fun h' x hx ↦ h' x (TransitiveModel.trans (hρ idom) hx) hx, fun h' x _ hx ↦ h' x hx⟩

end Unif

/-! ### 2. Uniform formulas for Borel code operations -/

private theorem negCode_sub_un {n : ℕ} {C : ZFSet.{u}} (hC : C ⊆ codeBase (zfNat n)) :
    negCode C ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  unfold negCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
      (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩

private theorem unionCode_sub_un {n : ℕ} {F : ZFSet.{u}} :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact (ZFSet.mem_sep.mp hsh).1

/-- Uniform formula for `ρ it = consSeq (ρ ik) (ρ is)` when `ρ ik ∈ ω, ρ is ∈ finSeqs ω`. -/
theorem unif_isConsSeq (it ik is iω i0 : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 →
      ρ ik ∈ ZFSet.omega.{u} → ρ is ∈ finSeqs ZFSet.omega.{u} →
      (Realize W φ ρ ↔ ρ it = consSeq (ρ ik) (ρ is)) := by
  have hraw : Unif.{u} fun W _ ρ ↦
      ∀ w ∈ W, w ∈ ρ it ↔
        w = ZFSet.pair (ρ i0) (ρ ik) ∨
        ∃ i ∈ ρ iω, ∃ j ∈ ρ iω, ∃ y ∈ ρ iω,
          (∀ x ∈ W, x ∈ j ↔ x ∈ i ∨ x = i) ∧ ZFSet.pair i y ∈ ρ is ∧ w = ZFSet.pair j y :=
    Unif.all ((Unif.mem 0 (it + 1)).iff
      ((Unif.isPair 0 (i0 + 1) (ik + 1)).or
       (Unif.bex (iω + 1) (Unif.bex (iω + 2) (Unif.bex (iω + 3)
         (((Unif.all ((Unif.mem 0 2).iff ((Unif.mem 0 3).or (Unif.eq 0 3))))).and
          ((Unif.pairMem 2 0 (is + 4)).and (Unif.isPair 3 1 0))))))))
    |>.of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hω h0 hk hs ↦ (hφ W ρ hρ).trans ?_⟩
  have hcs_m : consSeq (ρ ik) (ρ is) ∈ W :=
    CaptureBorelStep.consSeq_mem (V := W) (hρ ik) (hρ is)
  have hsucc : ∀ i j : ZFSet.{u}, i ∈ W → j ∈ W →
      ((∀ x ∈ W, x ∈ j ↔ x ∈ i ∨ x = i) ↔ j = insert i i) := fun i j hi hj ↦
    ⟨fun h ↦ ZFSet.ext fun x ↦ by
      by_cases hx : x ∈ W
      · rw [h x hx, ZFSet.mem_insert_iff, or_comm]
      · exact ⟨fun h' ↦ (hx (TransitiveModel.trans hj h')).elim,
          fun h' ↦ (hx (TransitiveModel.trans (insert_mem hi hi) h')).elim⟩,
     fun he x _ ↦ by rw [he, ZFSet.mem_insert_iff, or_comm]⟩
  have hmem : ∀ w, w ∈ consSeq (ρ ik) (ρ is) ↔
      w = ZFSet.pair (zfNat 0) (ρ ik) ∨
      ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
        j = insert i i ∧ ZFSet.pair i y ∈ ρ is ∧ w = ZFSet.pair j y := fun w ↦ by
    obtain ⟨d, hd, hsf⟩ := mem_finSeqs.mp hs
    unfold consSeq
    rw [ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
    refine or_congr Iff.rfl ?_
    constructor
    · rintro ⟨j, hjω, y, hyω, rfl, i, hi_d, rfl, rfl⟩
      have hiy : ZFSet.pair i (apply (ρ is) i) ∈ ρ is :=
        pair_apply_mem (isFunction_of_isFunc hsf) hi_d
      have hiω : i ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive d hd ((dom_eq_of_isFunc hsf) ▸ hi_d)
      exact ⟨i, hiω, insert i i, hjω, apply (ρ is) i, hyω, rfl, hiy, rfl⟩
    · rintro ⟨i, _, j, hjω, y, hyω, rfl, hiy, rfl⟩
      have hi_d : i ∈ dom (ρ is) := mem_dom.mpr ⟨y, hiy⟩
      have hy_eq : apply (ρ is) i = y := apply_eq_of_mem (isFunction_of_isFunc hsf) hiy
      exact ⟨insert i i, hjω, y, hyω, rfl, i, hi_d, rfl, hy_eq.symm⟩
  simp only [hω, h0]
  constructor
  · intro h; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [h w hw, hmem w]
      exact or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun y ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ hsucc i j
          (TransitiveModel.trans (hω ▸ hρ iω) hi) (TransitiveModel.trans (hω ▸ hρ iω) hj))
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ it) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hcs_m h')).elim⟩
  · intro he w hw; rw [he, hmem w]
    exact or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦
      exists_congr fun j ↦ and_congr_right fun hj ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦
      and_congr_left fun _ ↦ (hsucc i j
        (TransitiveModel.trans (hω ▸ hρ iω) hi) (TransitiveModel.trans (hω ▸ hρ iω) hj)).symm)

/-- Uniform formula for `ρ it = snocSeq (ρ is) (ρ ik)` when `ρ is ∈ finSeqs ω, ρ ik ∈ ω`. -/
theorem unif_isSnocSeq (it is ik iω : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} →
      ρ is ∈ finSeqs ZFSet.omega.{u} → ρ ik ∈ ZFSet.omega.{u} →
      (Realize W φ ρ ↔ ρ it = snocSeq (ρ is) (ρ ik)) := by
  have hraw : Unif.{u} fun W _ ρ ↦
      ∃ d ∈ ρ iω, (∀ j ∈ W, j ∈ d ↔ ∃ y ∈ ρ iω, ZFSet.pair j y ∈ ρ is) ∧
        ∀ w ∈ W, w ∈ ρ it ↔ w = ZFSet.pair d (ρ ik) ∨ w ∈ ρ is :=
    (Unif.bex iω
      ((Unif.all ((Unif.mem 0 1).iff (Unif.bex (iω + 2) (Unif.pairMem 1 0 (is + 3))))).and
       (Unif.all ((Unif.mem 0 (it + 2)).iff
          ((Unif.isPair 0 1 (ik + 2)).or (Unif.mem 0 (is + 2))))))).of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hω hs hk ↦ (hφ W ρ hρ).trans ?_⟩
  simp only [hω]
  obtain ⟨d, hdω, hsf⟩ := mem_finSeqs.mp hs
  have hdom_eq : dom (ρ is) = d := dom_eq_of_isFunc hsf
  have hdm : d ∈ W := TransitiveModel.trans omega_mem hdω
  have hsn_m : snocSeq (ρ is) (ρ ik) ∈ W :=
    TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) (snocSeq_mem_finSeqs hs hk)
  have hmem_sn : ∀ w, w ∈ snocSeq (ρ is) (ρ ik) ↔ w = ZFSet.pair d (ρ ik) ∨ w ∈ ρ is := by
    intro w; unfold snocSeq; rw [hdom_eq, ZFSet.mem_insert_iff]
  constructor
  · rintro ⟨d', hd'ω, hd'iff, hiff⟩
    have hd'_eq : d' = d := ZFSet.ext fun j ↦ by
      by_cases hj : j ∈ W
      · rw [hd'iff j hj, ← hdom_eq, mem_dom]
        exact exists_congr fun y ↦ ⟨(·.2), fun hy ↦
          ⟨(ZFSet.pair_mem_prod.mp (hsf.1 hy)).2, hy⟩⟩
      · exact ⟨fun h' ↦ (hj (TransitiveModel.trans
            (TransitiveModel.trans omega_mem hd'ω) h')).elim,
          fun h' ↦ (hj (TransitiveModel.trans hdm h')).elim⟩
    subst hd'_eq
    refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [hiff w hw, hmem_sn w]
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ it) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hsn_m h')).elim⟩
  · intro he
    refine ⟨d, hdω, fun j _ ↦ ?_, fun w _ ↦ by rw [he, hmem_sn w]⟩
    rw [← hdom_eq, mem_dom]
    exact exists_congr fun y ↦ ⟨fun hy ↦ ⟨(ZFSet.pair_mem_prod.mp (hsf.1 hy)).2, hy⟩, (·.2)⟩

/-- Uniform formula for `ρ iout = cylCodeSet (ρ ii) (ρ ij) (ρ ib)`. -/
theorem unif_isCylCodeSet (iout ii ij ib i0 i2 : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ i0 = zfNat 0 → ρ i2 = zfNat 2 →
      (Realize W φ ρ ↔ ρ iout = cylCodeSet (ρ ii) (ρ ij) (ρ ib)) := by
  have hraw : Unif.{u} fun _ _ ρ ↦
      ∃ p, p = ZFSet.pair (ρ i0)
        (ZFSet.pair (ρ i2) (ZFSet.pair (ρ ii) (ZFSet.pair (ρ ij) (ρ ib)))) ∧
        ρ iout = {p} :=
    (Unif.ex (Unif.ex (Unif.ex (Unif.ex
      ((Unif.isPair 0 (ij + 4) (ib + 4)).and
       ((Unif.isPair 1 (ii + 4) 0).and
        ((Unif.isPair 2 (i2 + 4) 1).and
         ((Unif.isPair 3 (i0 + 4) 2).and (Unif.isSingleton (iout + 4) 3))))))))).of_iff
      fun W _ ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨p, _, p1, _, p2, _, p3, _, rfl, rfl, rfl, rfl, h⟩; exact ⟨_, rfl, h⟩
        · rintro ⟨p, rfl, h⟩
          exact ⟨_, pair_mem (hρ i0) (pair_mem (hρ i2) (pair_mem (hρ ii)
              (pair_mem (hρ ij) (hρ ib)))),
            _, pair_mem (hρ i2) (pair_mem (hρ ii) (pair_mem (hρ ij) (hρ ib))),
            _, pair_mem (hρ ii) (pair_mem (hρ ij) (hρ ib)),
            _, pair_mem (hρ ij) (hρ ib), rfl, rfl, rfl, rfl, h⟩
  obtain ⟨φ, hφ⟩ := hraw
  exact ⟨φ, fun W _ ρ hρ h0 h2 ↦ (hφ W ρ hρ).trans (by
    simp only [h0, h2]; unfold cylCodeSet
    exact ⟨fun ⟨_, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, rfl, h⟩⟩)⟩

/-- Uniform formula for `ρ iout = negCode (ρ ic)` assuming `ρ ic ⊆ codeBase (zfNat n)`. -/
theorem unif_isNegCode (n iout ic iω i0 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 →
      ρ ifsq = finSeqs ZFSet.omega.{u} → ρ ic ⊆ codeBase (zfNat n) →
      (Realize W φ ρ ↔ ρ iout = negCode (ρ ic)) := by
  obtain ⟨φc, hφc⟩ := unif_isConsSeq 0 (i0 + 4) 2 (iω + 4) (i0 + 4)
  have hraw : Unif.{u} fun W _ ρ ↦
      ∀ w ∈ W, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i0) ∨
        ∃ s ∈ ρ ifsq, ∃ y ∈ W, ZFSet.pair s y ∈ ρ ic ∧
          ∃ t ∈ ρ ifsq, Realize W φc (envCons t (envCons y (envCons s (envCons w ρ)))) ∧
            w = ZFSet.pair t y :=
    Unif.all ((Unif.mem 0 (iout + 1)).iff
      ((Unif.isPair 0 (i0 + 1) (i0 + 1)).or
       (Unif.bex (ifsq + 1) (Unif.ex ((Unif.pairMem 1 0 (ic + 3)).and
         (Unif.bex (ifsq + 3) ((Unif.raw φc).and (Unif.isPair 3 0 1))))))))
    |>.of_iff fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hω h0 hfs hsub ↦ (hφ W ρ hρ).trans ?_⟩
  have hn_m : negCode (ρ ic) ∈ W := negCode_mem (hρ ic)
  have hmem_n : ∀ w, w ∈ negCode (ρ ic) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ W, ZFSet.pair s y ∈ ρ ic ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq (zfNat 0) s ∧ w = ZFSet.pair t y := fun w ↦ by
    unfold negCode shiftRel
    rw [ZFSet.mem_insert_iff]
    refine or_congr (by rfl) ?_
    constructor
    · intro h
      obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp h
      have hpy : ZFSet.pair s _ ∈ W := TransitiveModel.trans (hρ ic) hsy
      have hsy_pair : {s, _} ∈ W := TransitiveModel.trans hpy (ZFSet.mem_pair.mpr (.inr rfl))
      have hyW : _ ∈ W := TransitiveModel.trans hsy_pair
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨s, hs, _, hyW, hsy, consSeq (zfNat 0) s,
        consSeq_mem_finSeqs hs (zfNat_mem_omega 0), rfl, rfl⟩
    · rintro ⟨s, hs, y, _, hsy, _, _, rfl, rfl⟩
      have hy_ran : y ∈ ran (ρ ic) := mem_ran.mpr ⟨s, hsy⟩
      exact Filling.pair_mem_pairSep.mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy_ran, s, hs, rfl, hsy⟩
  simp only [h0, hfs]
  have hcs_iff : ∀ w ∈ W, ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ W,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize W φc (envCons t (envCons y (envCons s (envCons w ρ)))) ↔
        t = consSeq (zfNat 0) s := fun w hw s hs y hy t ht ↦ by
    have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons w ρ))) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | j
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht
      · exact hy
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
      · exact hw
      · exact hρ j
    have := hφc W _ hρ' (by simp [envCons_succ, hω]) (by simp [envCons_succ, h0])
      (by simp [envCons_succ, h0, zfNat_mem_omega]) (by simp [envCons_succ, hs])
    simpa [envCons_zero, envCons_succ, h0] using this
  constructor
  · intro h; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [h w hw, hmem_n w]
      exact or_congr_right (exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_iff w hw s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ iout) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hn_m h')).elim⟩
  · intro he w hw; rw [he, hmem_n w]
    exact or_congr_right (exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_iff w hw s hs y hy t ht).symm)

/-- Uniform formula for `ρ iout = unionCode n (ρ ig)` assuming `ρ ig` is a function on `ω`
with all values `⊆ codeBase (zfNat n)`. -/
theorem unif_isUnionCode (n iout ig iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ ig) k) ∈ ρ ig ∧
        (∀ c', ZFSet.pair k c' ∈ ρ ig → c' = apply (ρ ig) k) ∧
        apply (ρ ig) k ⊆ codeBase (zfNat n)) →
      (Realize W φ ρ ↔ ρ iout = unionCode n (ρ ig)) := by
  -- Vars inside `∀ w, ∃ k, ∃ C, ∃ s, ∃ y, ∃ t`:
  -- t=0, y=1, s=2, C=3, k=4, w=5, ρ=(·+6).
  obtain ⟨φc, hφc⟩ := unif_isConsSeq 0 4 2 (iω + 6) (i0 + 6)
  have hraw : Unif.{u} fun W _ ρ ↦
      ∀ w ∈ W, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i1) ∨
        ∃ k ∈ ρ iω, ∃ C ∈ W, ZFSet.pair k C ∈ ρ ig ∧
          ∃ s ∈ ρ ifsq, ∃ y ∈ W, ZFSet.pair s y ∈ C ∧
            ∃ t ∈ ρ ifsq,
              Realize W φc
                (envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ)))))) ∧
              w = ZFSet.pair t y :=
    Unif.all ((Unif.mem 0 (iout + 1)).iff
      ((Unif.isPair 0 (i0 + 1) (i1 + 1)).or
       (Unif.bex (iω + 1) (Unif.ex ((Unif.pairMem 1 0 (ig + 3)).and
         (Unif.bex (ifsq + 3) (Unif.ex ((Unif.pairMem 1 0 2).and
           (Unif.bex (ifsq + 5) ((Unif.raw φc).and (Unif.isPair 5 0 1)))))))))))
    |>.of_iff fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hω h0 h1 hfs hg ↦ (hφ W ρ hρ).trans ?_⟩
  simp only [hω, h0, h1, hfs]
  have hu_m : unionCode n (ρ ig) ∈ W := unionCode_mem n (hρ ig)
  have hmem_u : ∀ w, w ∈ unionCode n (ρ ig) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ W, ZFSet.pair k C ∈ ρ ig ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ W, ZFSet.pair s y ∈ C ∧
          ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ w = ZFSet.pair t y := fun w ↦ by
    unfold unionCode
    rw [ZFSet.mem_insert_iff]
    refine or_congr (by rfl) ?_
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, k, hk, s, hs, y, _, hsy, rfl⟩
      obtain ⟨hkm, _, _⟩ := hg k hk
      have hCW : apply (ρ ig) k ∈ W :=
        TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ ig) hkm)
          (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      have hyW : y ∈ W :=
        TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCW hsy)
          (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨k, hk, apply (ρ ig) k, hCW, hkm, s, hs, y, hyW, hsy,
        consSeq k s, consSeq_mem_finSeqs hs hk, rfl, rfl⟩
    · rintro ⟨k, hk, C, _, hkm, s, hs, y, _, hsy, _, _, rfl, rfl⟩
      obtain ⟨_, hcu, hsub⟩ := hg k hk
      have hCe : C = apply (ρ ig) k := hcu C hkm
      subst hCe
      have hy_cl : y ∈ codeLabel (zfNat n) := (ZFSet.pair_mem_prod.mp (hsub hsy)).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hk, hy_cl⟩,
        k, hk, s, hs, y, hy_cl, hsy, rfl⟩
  have hcs_iff : ∀ w ∈ W, ∀ k ∈ ZFSet.omega.{u}, ∀ C ∈ W, ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ y ∈ W, ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize W φc (envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ)))))) ↔
        t = consSeq k s := fun w hw k hk C hCW s hs y hy t ht ↦ by
    have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ))))) i ∈
        W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | j
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht
      · exact hy
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
      · exact hCW
      · exact TransitiveModel.trans omega_mem hk
      · exact hw
      · exact hρ j
    have := hφc W _ hρ' (by simp [envCons_succ, hω]) (by simp [envCons_succ, h0])
      (by simp [envCons_succ, hk]) (by simp [envCons_succ, hs])
    simpa [envCons_zero, envCons_succ] using this
  constructor
  · intro h; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [h w hw, hmem_u w]
      exact or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun C ↦ and_congr_right fun hCW ↦ and_congr_right fun _ ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_iff w hw k hk C hCW s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ iout) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hu_m h')).elim⟩
  · intro he w hw; rw [he, hmem_u w]
    exact or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun C ↦ and_congr_right fun hCW ↦ and_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_iff w hw k hk C hCW s hs y hy t ht).symm)

/-- Uniform formula for `ρ iout = pairUnionCode W n (ρ ic1) (ρ ic2)` assuming
`ρ ic1, ρ ic2 ⊆ codeBase (zfNat n)`. -/
theorem unif_isPairUnionCode (n iout ic1 ic2 iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      ρ ic1 ⊆ codeBase (zfNat n) → ρ ic2 ⊆ codeBase (zfNat n) →
      (Realize W φ ρ ↔ ρ iout = pairUnionCode W n (ρ ic1) (ρ ic2)) := by
  obtain ⟨φc, hφc⟩ := unif_isConsSeq 0 3 2 (iω + 5) (i0 + 5)
  have hraw : Unif.{u} fun W _ ρ ↦
      ∀ w ∈ W, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i1) ∨
        ∃ k ∈ ρ iω, ∃ s ∈ ρ ifsq, ∃ y ∈ W,
          ((k = ρ i0 ∧ ZFSet.pair s y ∈ ρ ic1) ∨ (k ≠ ρ i0 ∧ ZFSet.pair s y ∈ ρ ic2)) ∧
          ∃ t ∈ ρ ifsq,
            Realize W φc (envCons t (envCons y (envCons s (envCons k (envCons w ρ))))) ∧
            w = ZFSet.pair t y :=
    Unif.all ((Unif.mem 0 (iout + 1)).iff
      ((Unif.isPair 0 (i0 + 1) (i1 + 1)).or
       (Unif.bex (iω + 1) (Unif.bex (ifsq + 2) (Unif.ex
         ((((Unif.eq 2 (i0 + 4)).and (Unif.pairMem 1 0 (ic1 + 4))).or
           ((Unif.eq 2 (i0 + 4)).not.and (Unif.pairMem 1 0 (ic2 + 4)))).and
          (Unif.bex (ifsq + 4) ((Unif.raw φc).and (Unif.isPair 4 0 1)))))))))
    |>.of_iff fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hω h0 h1 hfs h1s h2s ↦ (hφ W ρ hρ).trans ?_⟩
  simp only [hω, h0, h1, hfs]
  have hpu_m : pairUnionCode W n (ρ ic1) (ρ ic2) ∈ W := pairUnionCode_mem (hρ ic1) (hρ ic2)
  have hmem_p : ∀ w, w ∈ pairUnionCode W n (ρ ic1) (ρ ic2) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ W,
        ((k = zfNat 0 ∧ ZFSet.pair s y ∈ ρ ic1) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s y ∈ ρ ic2)) ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ w = ZFSet.pair t y := fun w ↦ by
    rw [mem_pairUnionCode_br (hρ ic1) (hρ ic2) h1s h2s]
    refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
    constructor
    · rintro ⟨s, y, hdis, rfl⟩
      have ⟨hs, hyW⟩ : s ∈ finSeqs ZFSet.omega.{u} ∧ y ∈ W := by
        rcases hdis with ⟨_, h⟩ | ⟨_, h⟩
        · exact ⟨(ZFSet.pair_mem_prod.mp (h1s h)).1,
            TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ ic1) h)
              (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
        · exact ⟨(ZFSet.pair_mem_prod.mp (h2s h)).1,
            TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ ic2) h)
              (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
      exact ⟨s, hs, y, hyW, hdis, consSeq k s, consSeq_mem_finSeqs hs hk, rfl, rfl⟩
    · rintro ⟨s, _, y, _, hdis, _, _, rfl, rfl⟩; exact ⟨s, y, hdis, rfl⟩
  have hcs_iff : ∀ w ∈ W, ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ y ∈ W, ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize W φc (envCons t (envCons y (envCons s (envCons k (envCons w ρ))))) ↔
        t = consSeq k s := fun w hw k hk s hs y hy t ht ↦ by
    have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons k (envCons w ρ)))) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | j
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht
      · exact hy
      · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
      · exact TransitiveModel.trans omega_mem hk
      · exact hw
      · exact hρ j
    have := hφc W _ hρ' (by simp [envCons_succ, hω]) (by simp [envCons_succ, h0])
      (by simp [envCons_succ, hk]) (by simp [envCons_succ, hs])
    simpa [envCons_zero, envCons_succ] using this
  constructor
  · intro h; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [h w hw, hmem_p w]
      exact or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_iff w hw k hk s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ iout) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hpu_m h')).elim⟩
  · intro he w hw; rw [he, hmem_p w]
    exact or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_iff w hw k hk s hs y hy t ht).symm)

/-- Uniform formula for `ρ iout = pairInterCode W n (ρ ic1) (ρ ic2)` assuming
`ρ ic1, ρ ic2 ⊆ codeBase (zfNat n)`. -/
theorem unif_isPairInterCode (n iout ic1 ic2 iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      ρ ic1 ⊆ codeBase (zfNat n) → ρ ic2 ⊆ codeBase (zfNat n) →
      (Realize W φ ρ ↔ ρ iout = pairInterCode W n (ρ ic1) (ρ ic2)) := by
  obtain ⟨φn1, hφn1⟩ := unif_isNegCode n 2 (ic1 + 3) (iω + 3) (i0 + 3) (ifsq + 3)
  obtain ⟨φn2, hφn2⟩ := unif_isNegCode n 1 (ic2 + 3) (iω + 3) (i0 + 3) (ifsq + 3)
  obtain ⟨φu, hφu⟩ := unif_isPairUnionCode n 0 2 1 (iω + 3) (i0 + 3) (i1 + 3) (ifsq + 3)
  obtain ⟨φno, hφno⟩ := unif_isNegCode n (iout + 3) 0 (iω + 3) (i0 + 3) (ifsq + 3)
  refine ⟨.ex (.ex (.ex (.and φn1 (.and φn2 (.and φu φno))))),
    fun W _ ρ hρ hω h0 h1 hfs h1s h2s ↦ ?_⟩
  simp only [realize_ex, realize_and]
  have h1nm := negCode_mem (hρ ic1); have h2nm := negCode_mem (hρ ic2)
  have h1ns : negCode (ρ ic1) ⊆ codeBase (zfNat n) := negCode_sub_un h1s
  have h2ns : negCode (ρ ic2) ⊆ codeBase (zfNat n) := negCode_sub_un h2s
  have hpus : pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)) ⊆ codeBase (zfNat n) :=
    unionCode_sub_un
  have hpum : pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)) ∈ W :=
    pairUnionCode_mem h1nm h2nm
  constructor
  · rintro ⟨n1, hn1, n2, hn2, u, hu, fn1, fn2, fu, fno⟩
    have hρ' : ∀ i, envCons u (envCons n2 (envCons n1 ρ)) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | j <;> [exact hu; exact hn2; exact hn1; exact hρ j]
    have e1 := (hφn1 W _ hρ' hω h0 hfs h1s).mp fn1; simp only [envCons_zero, envCons_succ] at e1
    subst e1
    have e2 := (hφn2 W _ hρ' hω h0 hfs h2s).mp fn2; simp only [envCons_zero, envCons_succ] at e2
    subst e2
    have eu := (hφu W _ hρ' hω h0 h1 hfs h1ns h2ns).mp fu
    simp only [envCons_zero, envCons_succ] at eu; subst eu
    have eo := (hφno W _ hρ' hω h0 hfs hpus).mp fno
    simpa [envCons_zero, envCons_succ, pairInterCode] using eo
  · intro he
    have hρ' : ∀ i, envCons (pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)))
        (envCons (negCode (ρ ic2)) (envCons (negCode (ρ ic1)) ρ)) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | j <;> [exact hpum; exact h2nm; exact h1nm; exact hρ j]
    exact ⟨_, h1nm, _, h2nm, _, hpum,
      (hφn1 W _ hρ' hω h0 hfs h1s).mpr rfl,
      (hφn2 W _ hρ' hω h0 hfs h2s).mpr rfl,
      (hφu W _ hρ' hω h0 h1 hfs h1ns h2ns).mpr rfl,
      (hφno W _ hρ' hω h0 hfs hpus).mpr
        (by unfold pairInterCode at he; simpa [envCons_zero, envCons_succ] using he)⟩

/-- Uniform formula for `ρ iout = emptyCode W n` (`0 < n`). -/
theorem unif_isEmptyCode {n : ℕ} (hn : 0 < n) (iout iω i0 i1 i2 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ i2 = zfNat 2 → ρ ifsq = finSeqs ZFSet.omega.{u} →
      (Realize W φ ρ ↔ ρ iout = emptyCode W n) := by
  obtain ⟨φc1, hφc1⟩ := unif_isCylCodeSet 1 (i0 + 2) (i0 + 2) (i0 + 2) (i0 + 2) (i2 + 2)
  obtain ⟨φc2, hφc2⟩ := unif_isCylCodeSet 0 (i0 + 2) (i0 + 2) (i1 + 2) (i0 + 2) (i2 + 2)
  obtain ⟨φpi, hφpi⟩ := unif_isPairInterCode n (iout + 2) 1 0 (iω + 2) (i0 + 2) (i1 + 2) (ifsq + 2)
  refine ⟨.ex (.ex (.and φc1 (.and φc2 φpi))), fun W _ ρ hρ hω h0 h1 h2 hfs ↦ ?_⟩
  simp only [realize_ex, realize_and]
  have h1m : cylCode 0 0 0 ∈ W := cylCode_mem 0 0 0
  have h2m : cylCode 0 0 1 ∈ W := cylCode_mem 0 0 1
  have h1s : cylCode 0 0 0 ⊆ codeBase (zfNat n) := cylCode_sub hn
  have h2s : cylCode 0 0 1 ⊆ codeBase (zfNat n) := cylCode_sub hn
  constructor
  · rintro ⟨c1, hc1, c2, hc2, f1, f2, fpi⟩
    have hρ' : ∀ i, envCons c2 (envCons c1 ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j <;> [exact hc2; exact hc1; exact hρ j]
    have e1 := (hφc1 W _ hρ' h0 h2).mp f1
    simp only [envCons_zero, envCons_succ, h0, cylCodeSet_eq] at e1; subst e1
    have e2 := (hφc2 W _ hρ' h0 h2).mp f2
    simp only [envCons_zero, envCons_succ, h0, h1, cylCodeSet_eq] at e2; subst e2
    simpa [envCons_zero, envCons_succ, emptyCode] using
      (hφpi W _ hρ' hω h0 h1 hfs h1s h2s).mp fpi
  · intro he
    have hρ' : ∀ i, envCons (cylCode 0 0 1) (envCons (cylCode 0 0 0) ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j <;> [exact h2m; exact h1m; exact hρ j]
    exact ⟨_, h1m, _, h2m,
      (hφc1 W _ hρ' h0 h2).mpr (by simp [envCons_zero, envCons_succ, h0, cylCodeSet_eq]),
      (hφc2 W _ hρ' h0 h2).mpr (by simp [envCons_zero, envCons_succ, h0, h1, cylCodeSet_eq]),
      (hφpi W _ hρ' hω h0 h1 hfs h1s h2s).mpr
        (by unfold emptyCode at he; simpa [envCons_zero, envCons_succ] using he)⟩

/-- Uniform formula for `ρ iout = padLeftCode l m (ρ ic)` assuming `ρ ic ⊆ codeBase (zfNat m)`. -/
theorem unif_isPadLeftCode (l m iout ic : ℕ) (c : CodeHIdx) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → ρ ic ⊆ codeBase (zfNat m) →
      (Realize W φ ρ ↔ ρ iout = padLeftCode l m (ρ ic)) := by
  have hraw : Unif.{u} fun W _ ρ ↦
      ∀ w ∈ W, w ∈ ρ iout ↔
        w ∈ ρ c.icbn ∧
        ∃ s ∈ ρ c.ifsq, ∃ y ∈ ρ c.iclm, ZFSet.pair s y ∈ ρ ic ∧
          ((y = ρ c.i0 ∧ w = ZFSet.pair s y) ∨
           (y = ρ c.i1 ∧ w = ZFSet.pair s y) ∨
           (∃ i ∈ ρ c.izm, ∃ j ∈ ρ c.iω, ∃ b ∈ ρ c.iω,
             y = ZFSet.pair (ρ c.i2) (ZFSet.pair i (ZFSet.pair j b)) ∧
             ∃ i' ∈ ρ c.iω, ZFSet.pair i i' ∈ ρ c.ish ∧
               w = ZFSet.pair s (ZFSet.pair (ρ c.i2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    have hpl : ∀ (w s y : ℕ), Unif.{u} fun _ _ ρ ↦
        ∃ i ∈ ρ (c.izm + 3), ∃ j ∈ ρ (c.iω + 3), ∃ b ∈ ρ (c.iω + 3),
          ρ y = ZFSet.pair (ρ (c.i2 + 3)) (ZFSet.pair i (ZFSet.pair j b)) ∧
          ∃ i' ∈ ρ (c.iω + 3), ZFSet.pair i i' ∈ ρ (c.ish + 3) ∧
            ρ w = ZFSet.pair (ρ s)
              (ZFSet.pair (ρ (c.i2 + 3)) (ZFSet.pair i' (ZFSet.pair j b))) := by
      intro w s y
      let c3 := c.shift 3
      exact (Unif.bex c3.izm (Unif.bex (c3.iω + 1) (Unif.bex (c3.iω + 2)
        ((Unif.ex (Unif.ex ((Unif.isPair 0 3 2).and
          ((Unif.isPair 1 4 0).and (Unif.isPair (y + 5) (c3.i2 + 5) 1))))).and
         (Unif.bex (c3.iω + 3) ((Unif.pairMem 3 0 (c3.ish + 4)).and
           (Unif.ex (Unif.ex (Unif.ex ((Unif.isPair 0 5 4).and
             ((Unif.isPair 1 3 0).and
              ((Unif.isPair 2 (c3.i2 + 7) 1).and
               (Unif.isPair (w + 7) (s + 7) 2))))))))))))).of_iff
        fun W _ ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ, c3, CodeHIdx.shift]
          refine exists_congr fun i ↦ and_congr_right fun hi ↦
            exists_congr fun j ↦ and_congr_right fun hj ↦
            exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr ?_
              (exists_congr fun i' ↦ and_congr_right fun hi' ↦ and_congr_right fun _ ↦ ?_)
          · constructor
            · rintro ⟨p1, _, p2, _, rfl, rfl, h⟩; exact h
            · intro h
              have hm_i : i ∈ W := TransitiveModel.trans (hρ (c.izm + 3)) hi
              have hm_j : j ∈ W := TransitiveModel.trans (hρ (c.iω + 3)) hj
              have hm_b : b ∈ W := TransitiveModel.trans (hρ (c.iω + 3)) hb
              exact ⟨_, pair_mem hm_i (pair_mem hm_j hm_b), _, pair_mem hm_j hm_b, rfl, rfl, h⟩
          · constructor
            · rintro ⟨q1, _, q2, _, q3, _, rfl, rfl, rfl, h⟩; exact h
            · intro h
              have hm_i' : i' ∈ W := TransitiveModel.trans (hρ (c.iω + 3)) hi'
              have hm_j : j ∈ W := TransitiveModel.trans (hρ (c.iω + 3)) hj
              have hm_b : b ∈ W := TransitiveModel.trans (hρ (c.iω + 3)) hb
              exact ⟨_, pair_mem (hρ (c.i2 + 3)) (pair_mem hm_i' (pair_mem hm_j hm_b)),
                _, pair_mem hm_i' (pair_mem hm_j hm_b), _, pair_mem hm_j hm_b, rfl, rfl, rfl, h⟩
    refine Unif.all ((Unif.mem 0 (iout + 1)).iff
      ((Unif.mem 0 (c.icbn + 1)).and
       (Unif.bex (c.ifsq + 1) (Unif.bex (c.iclm + 2)
         ((Unif.pairMem 1 0 (ic + 3)).and
          ((((Unif.eq 0 (c.i0 + 3)).and (Unif.isPair 2 1 0)).or
            ((Unif.eq 0 (c.i1 + 3)).and (Unif.isPair 2 1 0))).or
           (hpl 2 1 0)))))))
    |>.of_iff fun _ _ _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl
        (and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ or_assoc)
  obtain ⟨φ, hφ⟩ := hraw
  refine ⟨φ, fun W _ ρ hρ hc hsub ↦ (hφ W ρ hρ).trans ?_⟩
  have hpad_m : padLeftCode l m (ρ ic) ∈ W := padLeftCode_mem (hρ ic)
  have hsh_iff : ∀ i ∈ zfNat m, ∀ i' ∈ ZFSet.omega.{u},
      ZFSet.pair i i' ∈ shiftIdxMap l m ↔ i' = padLeftIdx l m i := fun i hi i' _ ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    simp only [shiftIdxMap, mem_zfFinSeq_iff, padLeftIdx_nat j.isLt]
    constructor
    · rintro ⟨j', he⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      have hje : j = j' := Fin.ext (zfNat_injective h1)
      subst hje; exact h2
    · rintro rfl; exact ⟨j, rfl⟩
  have hmem_p : ∀ w, w ∈ padLeftCode l m (ρ ic) ↔
      w ∈ codeBase (zfNat (l + m)) ∧
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat m), ZFSet.pair s y ∈ ρ ic ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ∃ i' ∈ ZFSet.omega.{u}, ZFSet.pair i i' ∈ shiftIdxMap l m ∧
             w = ZFSet.pair s
             (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := fun w ↦ by
    unfold padLeftCode; rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      or_congr_right (or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_))
    constructor
    · intro hw
      obtain ⟨a, rfl⟩ := index_cases hi
      exact ⟨zfNat (l + a.val), zfNat_mem_omega _,
        (hsh_iff _ hi _ (zfNat_mem_omega _)).mpr (padLeftIdx_nat a.isLt).symm,
        by rwa [← padLeftIdx_nat a.isLt]⟩
    · rintro ⟨i', hi', hmem, hw⟩
      rwa [(hsh_iff i hi i' hi').mp hmem] at hw
  have _ := hsub
  simp only [hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hm, hc.hclm, hc.hsh, hc.hcbn]
  constructor
  · intro h; refine ZFSet.ext fun w ↦ ?_
    by_cases hw : w ∈ W
    · rw [h w hw, hmem_p w]
    · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ iout) h')).elim,
        fun h' ↦ (hw (TransitiveModel.trans hpad_m h')).elim⟩
  · intro he w _; rw [he, hmem_p w]

/-- Shared uniform formula asserting `ρ iout = unionCode (l + m) g` where `g` is the unique
function `ω → {D ∈ W | D ⊆ codeBase (zfNat (l + m))}` defined by `P` under a guard `G`. -/
theorem unif_isUnionOfPairSep {l m : ℕ} (c : CodeHIdx) (iout : ℕ)
    (G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop)
    (P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop)
    (φP : ZFFormula)
    (hφP : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ W, D ⊆ codeBase (zfNat (l + m)) →
        (Realize W φP (envCons D (envCons k ρ)) ↔ P W ρ k D))
    (hP_ex : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ W, D ⊆ codeBase (zfNat (l + m)) ∧ P W ρ k D ∧
        ∀ D', D' ⊆ codeBase (zfNat (l + m)) → P W ρ k D' → D' = D) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      (Realize W φ ρ ↔
        ρ iout = unionCode (l + m) (ZFSet.pairSep (P W ρ)
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))))) := by
  let n := l + m
  obtain ⟨φu, hφu⟩ := unif_isUnionCode n (iout + 1) 0 (c.iω + 1) (c.i0 + 1) (c.i1 + 1) (c.ifsq + 1)
  have hspec : Unif.{u} fun W _ σ ↦
      (∀ z ∈ σ 0, ∃ k ∈ σ (c.iω + 1), ∃ D ∈ W, z = ZFSet.pair k D ∧ D ⊆ σ (c.icbn + 1) ∧
        Realize W φP (envCons D (envCons k (fun i ↦ σ (i + 1))))) ∧
      (∀ k ∈ σ (c.iω + 1), ∀ D ∈ W, D ⊆ σ (c.icbn + 1) →
        Realize W φP (envCons D (envCons k (fun i ↦ σ (i + 1)))) → ZFSet.pair k D ∈ σ 0) := by
    let φP_ha : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 4
    let φP_hb : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 3
    have ha : Unif.{u} fun W _ σ ↦
        ∀ z ∈ σ 0, ∃ k ∈ σ (c.iω + 1), ∃ D ∈ W, z = ZFSet.pair k D ∧ D ⊆ σ (c.icbn + 1) ∧
          Realize W φP (envCons D (envCons k (fun i ↦ σ (i + 1)))) :=
      (Unif.ball 0 (Unif.bex (c.iω + 2) (Unif.ex
        ((Unif.isPair 2 1 0).and ((Unif.sub 0 (c.icbn + 4)).and
          (Unif.raw φP_ha)))))).of_iff fun W _ σ _ ↦ by
        simp only [envCons_zero, envCons_succ, φP_ha, realize_reindex]
        have hren : ∀ z k D : ZFSet.{u},
            (envCons D (envCons k (envCons z σ)) ∘
                fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 4) =
              envCons D (envCons k (fun i ↦ σ (i + 1))) := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact forall_congr' fun z ↦ imp_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun _ ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ by rw [hren]
    have hb : Unif.{u} fun W _ σ ↦
        ∀ k ∈ σ (c.iω + 1), ∀ D ∈ W, D ⊆ σ (c.icbn + 1) →
          Realize W φP (envCons D (envCons k (fun i ↦ σ (i + 1)))) → ZFSet.pair k D ∈ σ 0 :=
      (Unif.ball (c.iω + 1) (Unif.all ((Unif.sub 0 (c.icbn + 3)).imp
        ((Unif.raw φP_hb).imp (Unif.pairMem 1 0 2))))).of_iff
        fun W _ σ _ ↦ by
        simp only [envCons_zero, envCons_succ, φP_hb, realize_reindex]
        have hren : ∀ k D : ZFSet.{u},
            (envCons D (envCons k σ) ∘
                fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 3) =
              envCons D (envCons k (fun i ↦ σ (i + 1))) := fun _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact forall_congr' fun k ↦ imp_congr_right fun _ ↦
          forall_congr' fun D ↦ imp_congr_right fun _ ↦
          imp_congr_right fun _ ↦ imp_congr (by rw [hren]) Iff.rfl
    exact ha.and hb
  obtain ⟨φs, hφs⟩ := hspec
  refine ⟨.ex (.and φs φu), fun W _ ρ hρ hc hG ↦ ?_⟩
  let g0 := ZFSet.pairSep (P W ρ) ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hg0_eq : ∀ z, z ∈ g0 ↔ ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ W,
      z = ZFSet.pair k D ∧ D ⊆ codeBase (zfNat n) ∧ P W ρ k D := fun z ↦ by
    rw [ZFSet.mem_pairSep]
    exact exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun D ↦
      ⟨fun ⟨hDp, hz, hP⟩ ↦ let ⟨hDm, hDs⟩ := (mem_powersetIn hcb_m).mp hDp; ⟨hDm, hz, hDs, hP⟩,
       fun ⟨hDm, hz, hDs, hP⟩ ↦ ⟨(mem_powersetIn hcb_m).mpr ⟨hDm, hDs⟩, hz, hP⟩⟩
  have hg0_f : ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply g0 k) ∈ g0 ∧
      (∀ c', ZFSet.pair k c' ∈ g0 → c' = apply g0 k) ∧
      apply g0 k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    obtain ⟨D, hDm, hDs, hP, huniq⟩ := hP_ex W ρ hρ hc hG k hk
    have hmem : ZFSet.pair k D ∈ g0 := (hg0_eq _).mpr ⟨k, hk, D, hDm, rfl, hDs, hP⟩
    have hfn : IsFunction g0 := ⟨fun z hz ↦ by
        obtain ⟨k', _, D', _, rfl, _, _⟩ := (hg0_eq z).mp hz; exact ⟨k', D', rfl⟩,
      fun k' D1 D2 h1 h2 ↦ by
        obtain ⟨k1, hk1, _, _, e1, s1, p1⟩ := (hg0_eq _).mp h1
        have ⟨hk1_e, hd1_e⟩ := ZFSet.pair_inj.mp e1
        subst hk1_e hd1_e
        obtain ⟨k2, _, _, _, e2, s2, p2⟩ := (hg0_eq _).mp h2
        have ⟨hk2_e, hd2_e⟩ := ZFSet.pair_inj.mp e2
        subst hk2_e hd2_e
        obtain ⟨D0, _, _, _, hu0⟩ := hP_ex W ρ hρ hc hG k' hk1
        exact (hu0 D1 s1 p1).trans (hu0 D2 s2 p2).symm⟩
    have happ := apply_eq_of_mem hfn hmem
    rw [happ]
    refine ⟨hmem, fun c' hc' ↦ ?_, hDs⟩
    obtain ⟨_, _, _, _, e', s', p'⟩ := (hg0_eq _).mp hc'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact huniq c' s' p'
  have hg0_m : g0 ∈ W := by
    have hcb_m' : codeBase.{u} (zfNat n) ∈ W := hcb_m
    obtain ⟨φpr, hφpr⟩ := Unif.isPair 2 1 0
    let φP_sh : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 5
    let φ_sep : ZFFormula :=
      .ex (.and (.mem 0 2) (.ex
        (.and φpr
          (.and (.not (.ex (.and (.mem 0 1) (.not (.mem 0 5)))))
            φP_sh))))
    let σ : ℕ → ZFSet.{u} := envCons ZFSet.omega.{u} (envCons (codeBase (zfNat n)) ρ)
    have hσW : ∀ i, σ i ∈ W := fun i ↦ by
      rcases i with _ | _ | j <;> [exact omega_mem; exact hcb_m'; exact hρ j]
    have hsep_eq : g0 = ZFSet.sep (fun z ↦ Realize W φ_sep (envCons z σ))
        (ZFSet.prod ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))) := by
      ext z; rw [hg0_eq, ZFSet.mem_sep, ZFSet.mem_prod]
      have hren : ∀ k D : ZFSet.{u},
          (envCons D (envCons k (envCons z σ)) ∘
              fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 5) =
            envCons D (envCons k ρ) := fun _ _ ↦
        funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ, σ]
      constructor
      · rintro ⟨k, hk, D, hDW, rfl, hDs, hP⟩
        refine ⟨⟨k, hk, D, (mem_powersetIn hcb_m').mpr ⟨hDW, hDs⟩, rfl⟩, ?_⟩
        simp only [φ_sep, φP_sh, realize_ex, realize_and, realize_mem, realize_not,
          realize_reindex, envCons_zero, envCons_succ, σ]
        have hkW : k ∈ W := TransitiveModel.trans omega_mem hk
        have hτW : ∀ i, envCons D (envCons k (envCons (ZFSet.pair k D) σ)) i ∈ W := fun i ↦ by
          rcases i with _ | _ | _ | j
          · exact hDW
          · exact hkW
          · exact pair_mem hkW hDW
          · exact hσW j
        refine ⟨k, hkW, hk, D, hDW,
          (hφpr W _ hτW).mpr (by simp [envCons_zero, envCons_succ]),
          fun ⟨w, _, hwD, hwn⟩ ↦ hwn (hDs hwD),
          by rw [hren]; exact (hφP W ρ hρ hc hG k hk D hDW hDs).mpr hP⟩
      · rintro ⟨⟨k0, hk0, D0, hD0p, hze0⟩, hreal⟩
        simp only [φ_sep, φP_sh, realize_ex, realize_and, realize_mem, realize_not,
          realize_reindex, envCons_zero, envCons_succ, σ] at hreal
        obtain ⟨k, hkW, hk, D, hDW, hpr, hsubD, hP⟩ := hreal
        have hzW : z ∈ W := hze0 ▸ pair_mem (TransitiveModel.trans omega_mem hk0)
          ((mem_powersetIn hcb_m').mp hD0p).1
        have hze : z = ZFSet.pair k D := (hφpr W _ (fun i ↦ by
          rcases i with _ | _ | _ | j <;> [exact hDW; exact hkW; exact hzW; exact hσW j])).mp hpr
        have hDs : D ⊆ codeBase (zfNat n) := fun w hw ↦ by
          by_contra hwn; exact hsubD ⟨w, TransitiveModel.trans hDW hw, hw, hwn⟩
        rw [hren] at hP
        exact ⟨k, hk, D, hDW, hze, hDs, (hφP W ρ hρ hc hG k hk D hDW hDs).mp hP⟩
    rw [hsep_eq]; exact TransitiveModel.sep_mem hσW (prod_mem omega_mem (powersetIn_mem hcb_m'))
  simp only [realize_ex, realize_and]
  constructor
  · rintro ⟨g, hgW, hgs, hgu⟩
    have hσW : ∀ i, envCons g ρ i ∈ W := fun i ↦ by
      cases i with | zero => exact hgW | succ j => exact hρ j
    obtain ⟨h1, h2⟩ := (hφs W _ hσW).mp hgs
    have hge : g = g0 := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
        obtain ⟨k, hk, D, hDW, rfl, hDs, hfr⟩ := h1 z hz
        simp only [envCons_succ, hc.hω, hc.hcbn] at hk hDs
        exact (hg0_eq _).mpr ⟨k, hk, D, hDW, rfl, hDs,
          (hφP W ρ hρ hc hG k hk D hDW hDs).mp (by simpa [envCons_zero, envCons_succ] using hfr)⟩,
       fun hz ↦ by
        obtain ⟨k, hk, D, hDW, rfl, hDs, hP⟩ := (hg0_eq z).mp hz
        exact h2 k (by simpa [envCons_succ, hc.hω] using hk) D hDW
          (by simpa [envCons_succ, hc.hcbn] using hDs)
          (by simpa [envCons_zero, envCons_succ] using (hφP W ρ hρ hc hG k hk D hDW hDs).mpr hP)⟩
    subst hge
    exact (hφu W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hg0_f).mp hgu
  · intro hout
    have hσW : ∀ i, envCons g0 ρ i ∈ W := fun i ↦ by
      cases i with | zero => exact hg0_m | succ j => exact hρ j
    refine ⟨g0, hg0_m, (hφs W _ hσW).mpr ⟨?_, ?_⟩,
      (hφu W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hg0_f).mpr hout⟩
    · intro z hz
      obtain ⟨k, hk, D, hDW, rfl, hDs, hP⟩ := (hg0_eq z).mp hz
      exact ⟨k, by simpa [envCons_succ, hc.hω] using hk, D, hDW, rfl,
        by simpa [envCons_succ, hc.hcbn] using hDs,
        by simpa [envCons_zero, envCons_succ] using (hφP W ρ hρ hc hG k hk D hDW hDs).mpr hP⟩
    · intro k hk D hDW hDs hfr
      simp only [envCons_succ, hc.hω, hc.hcbn] at hk hDs
      exact (hg0_eq _).mpr ⟨k, hk, D, hDW, rfl, hDs,
        (hφP W ρ hρ hc hG k hk D hDW hDs).mp (by simpa [envCons_zero, envCons_succ] using hfr)⟩

/-! ### 3. Uniform formulas for `readMemEntry`, step codes, and tables -/

private theorem isFunc_apply_spec_un {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {dom f x : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom (powersetIn W (codeBase (zfNat n))) f) (hx : x ∈ dom) :
    apply f x ∈ W ∧ apply f x ⊆ codeBase (zfNat n) ∧
      ZFSet.pair x (apply f x) ∈ f ∧ ∀ c', ZFSet.pair x c' ∈ f → c' = apply f x := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  obtain ⟨c, hcm, hcu⟩ := hf.2 x hx
  have happ : apply f x = c := apply_eq_of_mem (isFunction_of_isFunc hf) hcm
  obtain ⟨hcW, hcs⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hf.1 hcm)).2
  rw [happ]
  exact ⟨hcW, hcs, hcm, fun c' hc' ↦ hcu c' hc'⟩

private theorem isFunc_pair_iff_un {dom cod f x y : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom cod f) (hx : x ∈ dom) :
    ZFSet.pair x y ∈ f ↔ y = apply f x := by
  obtain ⟨b, hbm, hbu⟩ := hf.2 x hx
  have happ : apply f x = b := apply_eq_of_mem (isFunction_of_isFunc hf) hbm
  rw [happ]
  exact ⟨fun h ↦ hbu y h, fun h ↦ h ▸ hbm⟩

private theorem mem_pair_snd_un {W : Set ZFSet.{u}} [TransitiveModel W] {s a b : ZFSet.{u}}
    (hs : s ∈ W) (hp : ZFSet.pair a b ∈ s) : b ∈ W :=
  TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hs hp)
    (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))

private theorem pairSep_mem_dom_un {W : Set ZFSet.{u}} [TransitiveModel W]
    {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}}
    (hdef : Definable2 W fun a b ↦ a ∈ A ∧ P a b) (hA : A ∈ W) (hB : B ∈ W) :
    ZFSet.pairSep P A B ∈ W := by
  have heq : ZFSet.pairSep P A B = ZFSet.pairSep (fun a b ↦ a ∈ A ∧ P a b) A B := by
    ext z; simp only [ZFSet.mem_pairSep]
    exact exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun h ↦ ⟨ha, h⟩, (·.2)⟩
  rw [heq]; exact pairSep_mem hdef hA hB

private theorem codeHIdx_valid_shift_un {c : CodeHIdx} {l m d : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hc : (c.shift d).Valid l m ρ) : c.Valid l m (fun i ↦ ρ (i + d)) :=
  ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
   hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩

set_option linter.longDeclaration false in
/-- Uniform formula for `ρ iout = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) (ρ iu)`. -/
theorem unif_isReadMemEntry {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop)
    (iout iB iG ier iu : ℕ)
    (hGq_m : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ q ∈ ρ iB, ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ∈ W)
    (hpair_eq : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ ρ iB,
        apply (ρ ier) k = ZFSet.pair (ρ iu) q ↔ ZFSet.pair k (ZFSet.pair (ρ iu) q) ∈ ρ ier) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      (Realize W φ ρ ↔ ρ iout = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) (ρ iu)) := by
  obtain ⟨φp, hφp⟩ := unif_isPadLeftCode l m 2 0 (c.shift 4)
  obtain ⟨φe, hφe⟩ := unif_isEmptyCode hlm 0 (c.iω + 2) (c.i0 + 2) (c.i1 + 2)
    (c.i2 + 2) (c.ifsq + 2)
  have h_pos : Unif.{u} fun W _ τ ↦
      ∃ q ∈ τ (iB + 2), ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∈ τ (ier + 2) ∧
        ∃ Cq ∈ W, (∀ w ∈ W, w ∈ Cq ↔ w ∈ τ (c.icbm + 2) ∧ ZFSet.pair q w ∈ τ (iG + 2)) ∧
          Realize W φp (envCons Cq (envCons q τ)) :=
    (Unif.bex (iB + 2)
      (((Unif.ex ((Unif.isPair 0 (iu + 4) 1).and (Unif.pairMem 3 0 (ier + 4))))).and
       (Unif.ex ((Unif.all ((Unif.mem 0 1).iff
           ((Unif.mem 0 (c.icbm + 5)).and (Unif.pairMem 2 0 (iG + 5))))).and
         (Unif.raw φp))))).of_iff fun W _ τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine exists_congr fun q ↦ and_congr_right fun hq ↦ and_congr ?_ Iff.rfl
      have hqW := TransitiveModel.trans (hτ (iB + 2)) hq
      exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm, fun hm ↦ ⟨_, pair_mem (hτ (iu + 2)) hqW, rfl, hm⟩⟩
  have h_neg : Unif.{u} fun W _ τ ↦
      (∀ q ∈ τ (iB + 2), ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∉ τ (ier + 2)) ∧
      Realize W φe τ :=
    ((Unif.ball (iB + 2)
      ((Unif.ex ((Unif.isPair 0 (iu + 4) 1).and (Unif.pairMem 3 0 (ier + 4)))).not)).and
     (Unif.raw φe)).of_iff fun W _ τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine and_congr_left fun _ ↦ forall₂_congr fun q hq ↦ not_congr ?_
      have hqW := TransitiveModel.trans (hτ (iB + 2)) hq
      exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm, fun hm ↦ ⟨_, pair_mem (hτ (iu + 2)) hqW, rfl, hm⟩⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ ρ k D ↦
    (∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q ∧
      D = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)))) ∨
    ((∀ q ∈ ρ iB, apply (ρ ier) k ≠ ZFSet.pair (ρ iu) q) ∧ D = emptyCode W (l + m))
  refine unif_isUnionOfPairSep c iout G P φP ?_ ?_
  · intro W _ ρ hρ hc hG k hk D hDW _
    have hτW : ∀ i, envCons D (envCons k ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDW
      · exact TransitiveModel.trans omega_mem hk
      · exact hρ j
    have hcbm_m : codeBase.{u} (zfNat m) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
    refine (hφP_raw W _ hτW).trans (or_congr ?_ ?_)
    · refine exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
      have hqW := TransitiveModel.trans (hρ iB) hq
      have hCq_m := hGq_m W ρ hρ hc hG q hq
      have hCq_s : ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ⊆
          codeBase (zfNat m) := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      refine and_congr (hpair_eq W ρ hρ hc hG k hk q hq).symm ?_
      constructor
      · rintro ⟨Cq, hCq'W, hiff, hpad⟩
        have hCq_eq : Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) :=
          ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ W
            · exact (hiff w hw).trans (by
                simp only [envCons_succ, hc.hcbm]
                exact (ZFSet.mem_sep (p := fun w ↦ ZFSet.pair q w ∈ ρ iG)).symm)
            · exact ⟨fun h' ↦ (hw (TransitiveModel.trans hCq'W h')).elim,
                fun h' ↦ (hw (TransitiveModel.trans hcbm_m (ZFSet.mem_sep.mp h').1)).elim⟩
        have hc4 : (c.shift 4).Valid l m (envCons Cq (envCons q (envCons D (envCons k ρ)))) :=
          ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
           hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
        have hpad' := (hφp W (envCons Cq (envCons q (envCons D (envCons k ρ))))
          (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq'W; exact hqW; exact hτW i])
          hc4 (by simpa [envCons_zero, envCons_succ, hCq_eq] using hCq_s)).mp hpad
        exact hpad'.trans (congrArg (padLeftCode l m) hCq_eq)
      · intro hD
        have hc4 : (c.shift 4).Valid l m (envCons
            (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)))
            (envCons q (envCons D (envCons k ρ)))) :=
          ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
           hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
        exact ⟨_, hCq_m, fun w _ ↦ by simp only [envCons_succ, hc.hcbm]; exact ZFSet.mem_sep,
          (hφp W _ (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq_m; exact hqW; exact hτW i])
            hc4 hCq_s).mpr hD⟩
    · exact and_congr
        (forall₂_congr fun q hq ↦ not_congr (hpair_eq W ρ hρ hc hG k hk q hq).symm)
        (hφe W _ hτW hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro W _ ρ hρ hc hG k hk
    by_cases hex : ∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q
    · obtain ⟨q, hq, he⟩ := hex
      have hCq_m := hGq_m W ρ hρ hc hG q hq
      have hpad_sub : padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG)
          (codeBase (zfNat m))) ⊆ codeBase (zfNat (l + m)) :=
        fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      refine ⟨_, padLeftCode_mem hCq_m, hpad_sub, .inl ⟨q, hq, he, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q', _, he', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he'); exact hD'
      · exact (hn q hq he).elim
    · push Not at hex
      refine ⟨emptyCode W (l + m), emptyCode_mem (l + m), emptyCode_sub,
        .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q, hq, he, _⟩ | ⟨_, hD'⟩
      · exact (hex q hq he).elim
      · exact hD'

set_option linter.longDeclaration false in
/-- Uniform formula for `ρ iout = leafStepCode W l m (ρ iel) (ρ iRC) (ρ is)`. -/
theorem unif_isLeafStepCode {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop)
    (iout iel iRC is : ℕ)
    (hel_cod : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ iel) k) ∈ ρ iel ∧
        ∀ y, ZFSet.pair k y ∈ ρ iel → y = apply (ρ iel) k)
    (hRC_sub : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ∀ y ∈ codeLabel (zfNat l), apply (ρ iRC) (ZFSet.pair (ρ is) y) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) y) ⊆ codeBase (zfNat (l + m)) ∧
        ZFSet.pair (ZFSet.pair (ρ is) y) (apply (ρ iRC) (ZFSet.pair (ρ is) y)) ∈ ρ iRC ∧
        ∀ c', ZFSet.pair (ZFSet.pair (ρ is) y) c' ∈ ρ iRC →
          c' = apply (ρ iRC) (ZFSet.pair (ρ is) y)) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      (Realize W φ ρ ↔ ρ iout = leafStepCode W l m (ρ iel) (ρ iRC) (ρ is)) := by
  let n := l + m
  obtain ⟨φcy, hφcy⟩ := unif_isCylCodeSet 0 5 4 3 (c.i0 + 8) (c.i2 + 8)
  obtain ⟨φpi, hφpi⟩ := unif_isPairInterCode n 6 1 0
    (c.iω + 8) (c.i0 + 8) (c.i1 + 8) (c.ifsq + 8)
  obtain ⟨φe, hφe⟩ := unif_isEmptyCode hlm 0 (c.iω + 2) (c.i0 + 2) (c.i1 + 2)
    (c.i2 + 2) (c.ifsq + 2)
  have h_pos : Unif.{u} fun W _ τ ↦
      ∃ i ∈ τ (c.izl + 2), ∃ j ∈ τ (c.iω + 2), ∃ b ∈ τ (c.iω + 2),
      ∃ y ∈ W, ZFSet.pair (τ 1) y ∈ τ (iel + 2) ∧
        y = ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b)) ∧
        ∃ c1 ∈ W, ZFSet.pair (ZFSet.pair (τ (is + 2)) y) c1 ∈ τ (iRC + 2) ∧
        ∃ c2 ∈ W,
          Realize W φcy (envCons c2 (envCons c1 (envCons y
            (envCons b (envCons j (envCons i τ)))))) ∧
          Realize W φpi (envCons c2 (envCons c1 (envCons y
            (envCons b (envCons j (envCons i τ)))))) := by
    have hf_pos :=
      Unif.bex (c.izl + 2)
        (Unif.bex (c.iω + 3)
          (Unif.bex (c.iω + 4)
            (Unif.ex
              ((Unif.pairMem 5 0 (iel + 6)).and
                ((Unif.ex (Unif.ex
                    ((Unif.isPair 0 4 3).and
                      ((Unif.isPair 1 5 0).and (Unif.isPair 2 (c.i2 + 8) 1))))).and
                  (Unif.ex
                    ((Unif.pairPairMem (is + 7) 1 0 (iRC + 7)).and
                      (Unif.ex ((Unif.raw φcy).and (Unif.raw φpi))))))))))
    exact hf_pos.of_iff fun W _ τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun b ↦ and_congr_right fun hb ↦
        exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr ?_ Iff.rfl
      have hjW := TransitiveModel.trans (hτ (c.iω + 2)) hj
      have hbW := TransitiveModel.trans (hτ (c.iω + 2)) hb
      have hiW : i ∈ W := TransitiveModel.trans (hτ (c.izl + 2)) hi
      exact ⟨fun ⟨_, _, _, _, rfl, rfl, h⟩ ↦ h,
        fun h ↦ ⟨_, pair_mem hiW (pair_mem hjW hbW), _, pair_mem hjW hbW, rfl, rfl, h⟩⟩
  have h_neg : Unif.{u} fun W _ τ ↦
      (∀ i ∈ τ (c.izl + 2), ∀ j ∈ τ (c.iω + 2), ∀ b ∈ τ (c.iω + 2),
        ∀ y ∈ W, ZFSet.pair (τ 1) y ∈ τ (iel + 2) →
          y ≠ ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b))) ∧
      Realize W φe τ :=
    ((Unif.ball (c.izl + 2) (Unif.ball (c.iω + 3) (Unif.ball (c.iω + 4) (Unif.all
      ((Unif.pairMem 5 0 (iel + 6)).imp
        ((Unif.ex (Unif.ex ((Unif.isPair 0 4 3).and
            ((Unif.isPair 1 5 0).and (Unif.isPair 2 (c.i2 + 8) 1))))).not)))))).and
     (Unif.raw φe)).of_iff fun W _ τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine and_congr_left fun _ ↦
        forall₂_congr fun i hi ↦ forall₂_congr fun j hj ↦ forall₂_congr fun b hb ↦
        forall₂_congr fun y _ ↦ imp_congr_right fun _ ↦ not_congr ?_
      have hiW := TransitiveModel.trans (hτ (c.izl + 2)) hi
      have hjW := TransitiveModel.trans (hτ (c.iω + 2)) hj
      have hbW := TransitiveModel.trans (hτ (c.iω + 2)) hb
      exact ⟨fun ⟨_, _, _, _, rfl, rfl, h⟩ ↦ h,
        fun h ↦ ⟨_, pair_mem hiW (pair_mem hjW hbW), _, pair_mem hjW hbW, rfl, rfl, h⟩⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ ρ k D ↦
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
      D = pairInterCode W n (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
        (cylCodeSet i j b)) ∨
    ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
      D = emptyCode W n)
  refine unif_isUnionOfPairSep c iout G P φP ?_ ?_
  · intro W _ ρ hρ hc hG k hk D hDW _
    have hτW : ∀ i, envCons D (envCons k ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDW
      · exact TransitiveModel.trans omega_mem hk
      · exact hρ j
    obtain ⟨hel_m, hel_u⟩ := hel_cod W ρ hρ hc hG k hk
    have hyW : apply (ρ iel) k ∈ W := mem_pair_snd_un (hρ iel) hel_m
    refine (hφP_raw W _ hτW).trans (or_congr ?_ ?_)
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      refine exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
      have hiW := TransitiveModel.trans (hc.hl ▸ hρ c.izl) hi
      have hjW : j ∈ W := TransitiveModel.trans (M := W) omega_mem hj
      have hbW : b ∈ W := TransitiveModel.trans (M := W) omega_mem hb
      obtain ⟨i', hi'_eq⟩ := index_cases hi
      have hin : i ∈ zfNat n := hi'_eq ▸ zfNat_mem_iff.mpr (by omega)
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      constructor
      · rintro ⟨y, _, hye, hyl', c1, _, hc1m, c2, hc2W, hcy, hpi⟩
        have hy_eq : y = apply (ρ iel) k := hel_u y hye; subst hy_eq
        obtain ⟨hc1_m, hc1_s, _, hc1_u⟩ := hRC_sub W ρ hρ hc hG _ (hyl'.symm ▸ hyl)
        have hc1_eq : c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)) := hc1_u c1 hc1m
        subst hc1_eq
        have hσW : ∀ idx, envCons c2
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ W := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2W
          · exact hc1_m
          · exact hyW
          · exact hbW
          · exact hjW
          · exact hiW
          · exact hτW idx
        have hc2_eq : c2 = cylCodeSet i j b := (hφcy W _ hσW hc.h0 hc.h2).mp hcy
        subst hc2_eq
        exact ⟨hyl', (hφpi W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hc1_s
          (cylCodeSet_sub hin hj hb)).mp hpi⟩
      · rintro ⟨hy_eq, hD⟩
        obtain ⟨hc1_m, hc1_s, hc1_mem, _⟩ := hRC_sub W ρ hρ hc hG _ (hy_eq.symm ▸ hyl)
        have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
          (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
            (pair_mem hiW (pair_mem hjW hbW))))
        have hσW : ∀ idx, envCons (cylCodeSet i j b)
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ W := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2_m
          · exact hc1_m
          · exact hyW
          · exact hbW
          · exact hjW
          · exact hiW
          · exact hτW idx
        exact ⟨_, hyW, hel_m, hy_eq, _, hc1_m, hc1_mem, _, hc2_m,
          (hφcy W _ hσW hc.h0 hc.h2).mpr rfl,
          (hφpi W _ hσW hc.hω hc.h0 hc.h1 hc.hfs hc1_s (cylCodeSet_sub hin hj hb)).mpr hD⟩
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      exact and_congr
        ⟨fun h i hi j hj b hb ↦ h i hi j hj b hb _ hyW hel_m,
         fun h i hi j hj b hb y _ hye ↦ by rw [hel_u y hye]; exact h i hi j hj b hb⟩
        (hφe W _ hτW hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro W _ ρ hρ hc hG k hk
    by_cases hex : ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))
    · obtain ⟨i, hi, j, hj, b, hb, hy⟩ := hex
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      obtain ⟨hc1_m, _, _, _⟩ := hRC_sub W ρ hρ hc hG _ (hy.symm ▸ hyl)
      have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
        (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
          (pair_mem (TransitiveModel.trans (hc.hl ▸ hρ c.izl) hi)
            (pair_mem (TransitiveModel.trans omega_mem hj) (TransitiveModel.trans omega_mem hb)))))
      refine ⟨_, pairInterCode_mem hc1_m hc2_m, pairInterCode_sub,
        .inl ⟨i, hi, j, hj, b, hb, hy, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨_, _, _, _, _, _, hy', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, hp1⟩ := ZFSet.pair_inj.mp (hy.symm.trans hy')
        obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact hD'
      · exact (hn i hi j hj b hb hy).elim
    · push Not at hex
      refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨i, hi, j, hj, b, hb, hy, _⟩ | ⟨_, hD'⟩
      · exact (hex i hi j hj b hb hy).elim
      · exact hD'

set_option linter.longDeclaration false in
/-- Uniform formula for
`ρ iout = negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)`. -/
theorem unif_isNegStepCode {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop)
    (iout ieα iRC iRrk iF iγ is : ℕ)
    (hdom : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ρ is ∈ finSeqs ZFSet.omega.{u} ∧
      (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ ieα) k) ∈ ρ ieα ∧
        ∀ a, ZFSet.pair k a ∈ ρ ieα → a = apply (ρ ieα) k) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair k a ∈ ρ ieα → a ∈ ρ iγ →
        (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ∈ W ∧
          apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) r ∈ ρ iRrk ↔
            r = apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a))) ∧
        (apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ∈ W ∧
          apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) f ∈ ρ iF ↔
            f = apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0)))))) ∧
      (apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ⊆ codeBase (zfNat (l + m)) ∧
        (∀ c1, ZFSet.pair (ZFSet.pair (ρ is) (zfNat 0)) c1 ∈ ρ iRC ↔
          c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))))) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      (Realize W φ ρ ↔
        ρ iout = negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)) := by
  let n := l + m
  let c3 := c.shift 3
  obtain ⟨φsn, hφsn⟩ := unif_isSnocSeq 2 (is + 3) (c.i0 + 3) (c.iω + 3)
  obtain ⟨φpi_out, hφpi_out⟩ := unif_isPairInterCode n
    (iout + 3) 1 0 (c.iω + 3) (c.i0 + 3) (c.i1 + 3) (c.ifsq + 3)
  obtain ⟨φneg, hφneg⟩ := unif_isNegCode n 0 1 (c.iω + 9) (c.i0 + 9) (c.ifsq + 9)
  obtain ⟨φpi_in, hφpi_in⟩ := unif_isPairInterCode n 4 2 0
    (c.iω + 9) (c.i0 + 9) (c.i1 + 9) (c.ifsq + 9)
  obtain ⟨φe, hφe⟩ := unif_isEmptyCode hlm 1
    (c.iω + 6) (c.i0 + 6) (c.i1 + 6) (c.i2 + 6) (c.ifsq + 6)
  have h_pos : Unif.{u} fun W _ σ ↦
      ∃ a ∈ W, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∈ σ (iγ + 5) ∧
      ∃ r ∈ W, ZFSet.pair (ZFSet.pair (σ 4) a) r ∈ σ (iRrk + 5) ∧
      ∃ f ∈ W, ZFSet.pair (ZFSet.pair a (σ 4)) f ∈ σ (iF + 5) ∧
      ∃ nf ∈ W,
        Realize W φneg (envCons nf (envCons f (envCons r (envCons a σ)))) ∧
        Realize W φpi_in (envCons nf (envCons f (envCons r (envCons a σ)))) :=
    (Unif.ex ((Unif.pairMem 2 0 (ieα + 6)).and ((Unif.mem 0 (iγ + 6)).and
      (Unif.ex ((Unif.pairPairMem 6 1 0 (iRrk + 7)).and
        (Unif.ex ((Unif.pairPairMem 2 7 0 (iF + 8)).and
          (Unif.ex ((Unif.raw φneg).and (Unif.raw φpi_in)))))))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have h_neg : Unif.{u} fun W _ σ ↦
      ∃ a ∈ W, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∉ σ (iγ + 5) ∧
        Realize W φe (envCons a σ) :=
    (Unif.ex ((Unif.pairMem 2 0 (ieα + 6)).and
      ((Unif.mem 0 (iγ + 6)).not.and (Unif.raw φe)))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ τ k D ↦
    (apply (τ (ieα + 3)) k ∈ τ (iγ + 3) ∧
      D = pairInterCode W n
        (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
        (negCode (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))) ∨
    (apply (τ (ieα + 3)) k ∉ τ (iγ + 3) ∧ D = emptyCode W n)
  let Gτ : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop := fun W _ τ ↦
    G W (fun i ↦ τ (i + 3)) ∧ τ 2 = snocSeq (τ (is + 3)) (zfNat 0)
  obtain ⟨φu, hφu⟩ := unif_isUnionOfPairSep c3 0 Gτ P φP
    (fun W _ τ hτ hc3 ⟨hG, hs0⟩ k hk D hDW _ ↦ by
      obtain ⟨_, heα, hrf, _⟩ := hdom W _ (fun i ↦ hτ (i + 3)) (codeHIdx_valid_shift_un hc3) hG
      have hσW : ∀ i, envCons D (envCons k τ) i ∈ W := fun i ↦ by
        rcases i with _ | _ | j
        · exact hDW
        · exact TransitiveModel.trans omega_mem hk
        · exact hτ j
      obtain ⟨ha_m, ha_u⟩ := heα k hk
      have haW : apply (τ (ieα + 3)) k ∈ W := mem_pair_snd_un (hτ (ieα + 3)) ha_m
      refine (hφP_raw W _ hσW).trans (or_congr ?_ ?_)
      · constructor
        · rintro ⟨a, _, ha_mem, ha_γ, r, _, hr_mem, f, _, hf_mem, nf, hnfW, hnf, hpi⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_mem ha_γ
          have hr_eq := (hru r).mp (hs0 ▸ hr_mem); subst hr_eq
          have hf_eq := (hfu f).mp (hs0 ▸ hf_mem); subst hf_eq
          have henvW : ∀ i, envCons nf
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈ W := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hnfW
            · exact hs0.symm ▸ hfW
            · exact hs0.symm ▸ hrW
            · exact haW
            · exact hσW j
          have hnf_eq : nf = negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))) := by
            simpa [envCons_zero, envCons_succ] using
              (hφneg W _ henvW hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mp (hs0 ▸ hnf)
          subst hnf_eq
          exact ⟨ha_γ, (hφpi_in W _ henvW hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
            (negCode_sub_un (hs0.symm ▸ hfs))).mp (hs0 ▸ hpi)⟩
        · rintro ⟨ha_γ, hD⟩
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_m ha_γ
          have hnfW := negCode_mem hfW
          have henvW : ∀ i, envCons (negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈ W := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hs0.symm ▸ hnfW
            · exact hs0.symm ▸ hfW
            · exact hs0.symm ▸ hrW
            · exact haW
            · exact hσW j
          exact ⟨_, haW, ha_m, ha_γ, _, hs0.symm ▸ hrW,
            by simp only [envCons_succ]; rw [hs0]; exact (hru _).mpr rfl,
            _, hs0.symm ▸ hfW,
            by simp only [envCons_succ]; rw [hs0]; exact (hfu _).mpr rfl,
            _, hs0.symm ▸ hnfW,
            (hφneg W _ henvW hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mpr rfl,
            (hφpi_in W _ henvW hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
              (negCode_sub_un (hs0.symm ▸ hfs))).mpr hD⟩
      · constructor
        · rintro ⟨a, _, ha_mem, ha_ng, hDe⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          exact ⟨ha_ng, (hφe W (envCons _ (envCons D (envCons k τ)))
            (fun i ↦ by cases i with | zero => exact haW | succ j => exact hσW j)
            hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mp hDe⟩
        · rintro ⟨ha_ng, hD⟩
          exact ⟨_, haW, ha_m, ha_ng,
            (hφe W (envCons _ (envCons D (envCons k τ)))
              (fun i ↦ by cases i with | zero => exact haW | succ j => exact hσW j)
              hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mpr hD⟩)
    (fun W _ τ hτ hc3 ⟨hG, hs0⟩ k hk ↦ by
      obtain ⟨_, heα, hrf, _⟩ := hdom W _ (fun i ↦ hτ (i + 3)) (codeHIdx_valid_shift_un hc3) hG
      by_cases ha_γ : apply (τ (ieα + 3)) k ∈ τ (iγ + 3)
      · obtain ⟨⟨hrW, _, _⟩, ⟨hfW, _, _⟩⟩ := hrf k hk _ (heα k hk).1 ha_γ
        refine ⟨_, pairInterCode_mem (hs0.symm ▸ hrW) (negCode_mem (hs0.symm ▸ hfW)),
          pairInterCode_sub, .inl ⟨ha_γ, rfl⟩, fun D' _ hP' ↦
            hP'.elim (·.2) fun ⟨hn, _⟩ ↦ (hn ha_γ).elim⟩
      · refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨ha_γ, rfl⟩,
          fun D' _ hP' ↦ hP'.elim (fun ⟨hy, _⟩ ↦ (ha_γ hy).elim) (·.2)⟩)
  obtain ⟨φrc, hφrc⟩ := Unif.pairPairMem (is + 3) (c.i0 + 3) 1 (iRC + 3)
  refine ⟨.ex (.ex (.ex (.and φsn (.and φrc (.and φu φpi_out))))), fun W _ ρ hρ hc hG ↦ ?_⟩
  obtain ⟨hs_fs, heα, hrf, hc1W, hc1s, hc1u⟩ := hdom W ρ hρ hc hG
  let s0 := snocSeq (ρ is) (zfNat 0)
  let c1 := apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))
  let g0 := ZFSet.pairSep (fun k D ↦
      (apply (ρ ieα) k ∈ ρ iγ ∧
        D = pairInterCode W n (apply (ρ iRrk) (ZFSet.pair s0 (apply (ρ ieα) k)))
          (negCode (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) k) s0)))) ∨
      (apply (ρ ieα) k ∉ ρ iγ ∧ D = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  let u0 := unionCode n g0
  have hs0_fs : s0 ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hs_fs (zfNat_mem_omega 0)
  have hs0_W : s0 ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs0_fs
  have hg0_m : g0 ∈ W := by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have _ : ρ ieα ∈ W := hρ ieα
    have _ : ρ iγ ∈ W := hρ iγ
    have _ : ρ iRrk ∈ W := hρ iRrk
    have _ : ρ iF ∈ W := hρ iF
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdn := def_negCode_cr (W := W) n
    have hdpi := def_pairInterCode_cr (W := W) n
    have h1d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ ρ iγ, ZFSet.pair k a ∈ ρ ieα ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair s0 a) r ∈ ρ iRrk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a s0) f ∈ ρ iF ∧
        ∃ nf ∈ powersetIn W (codeBase (zfNat n)),
          (f ⊆ codeBase (zfNat n) ∧ nf = negCode f) ∧
          (r ⊆ codeBase (zfNat n) ∧ nf ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n r nf) := by zfdef [hdn, hdpi]
    have h2d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        (∃ a ∈ W, ZFSet.pair k a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n := by zfdef
    refine pairSep_mem_dom_un ((h1d.or h2d).of_iff fun σ _ ↦ ?_) omega_mem (powersetIn_mem hcb_m)
    constructor
    · rintro (⟨hk, a, haγ, ham, r, _, hrm, f, _, hfm, nf, _, ⟨_, rfl⟩, ⟨_, _, hD⟩⟩ |
        ⟨hk, ⟨a, _, ham, hang⟩, hD⟩)
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf (σ 0) hk _ ham haγ
        exact ⟨hk, .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩⟩
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        exact ⟨hk, .inr ⟨hang, hD⟩⟩
    · rintro ⟨hk, ⟨haγ, hD⟩ | ⟨hang, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 0) hk _ ha_m haγ
        exact .inl ⟨hk, _, haγ, ha_m,
          _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨negCode_mem hfW, negCode_sub_un hfs⟩,
          ⟨hfs, rfl⟩, ⟨hrs, negCode_sub_un hfs, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        exact .inr ⟨hk, ⟨_, mem_pair_snd_un (hρ ieα) ha_m, ha_m, hang⟩, hD⟩
  have hu0_W : u0 ∈ W := unionCode_mem n hg0_m
  simp only [realize_ex, realize_and]
  constructor
  · rintro ⟨s0', hs0'W, c1', hc1'W, u0', hu0'W, hsn, hrc, hu, hpi⟩
    have hτW : ∀ i, envCons u0' (envCons c1' (envCons s0' ρ)) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | j <;> [exact hu0'W; exact hc1'W; exact hs0'W; exact hρ j]
    have hs0'_eq : s0' = s0 := by
      simpa [envCons_zero, envCons_succ, hc.h0] using
        (hφsn W _ hτW hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mp hsn
    subst hs0'_eq
    have hc1'_eq : c1' = c1 := by
      have := (hφrc W _ hτW).mp hrc
      simp only [envCons_zero, envCons_succ, hc.h0] at this
      exact (hc1u c1').mp this
    subst hc1'_eq
    have hc3τ : c3.Valid l m (envCons u0' (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    have hu0'_eq : u0' = u0 := (hφu W _ hτW hc3τ ⟨hG, rfl⟩).mp hu
    subst hu0'_eq
    exact (hφpi_out W _ hτW hc.hω hc.h0 hc.h1 hc.hfs hc1s unionCode_sub_un).mp hpi
  · intro hout
    have hτW : ∀ i, envCons u0 (envCons c1 (envCons s0 ρ)) i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | j <;> [exact hu0_W; exact hc1W; exact hs0_W; exact hρ j]
    have hc3τ : c3.Valid l m (envCons u0 (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    refine ⟨s0, hs0_W, c1, hc1W, u0, hu0_W,
      (hφsn W _ hτW hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mpr
        (by simp [envCons_zero, envCons_succ, hc.h0, s0]),
      (hφrc W _ hτW).mpr (by
        simp only [envCons_succ, envCons_zero, hc.h0]; exact (hc1u c1).mpr rfl),
      (hφu W _ hτW hc3τ ⟨hG, rfl⟩).mpr rfl,
      (hφpi_out W _ hτW hc.hω hc.h0 hc.h1 hc.hfs hc1s unionCode_sub_un).mpr hout⟩

set_option linter.longDeclaration false in
/-- Uniform formula for
`ρ iout = unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)`. -/
theorem unif_isUnStepCode {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (G : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop)
    (iout ieα iRC iRrk iF iγ is : ℕ)
    (hdom : ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      ρ is ∈ finSeqs ZFSet.omega.{u} ∧
      (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair j (apply (ρ ieα) j) ∈ ρ ieα ∧
        ∀ a, ZFSet.pair j a ∈ ρ ieα → a = apply (ρ ieα) j) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair j a ∈ ρ ieα → a ∈ ρ iγ →
        (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a) ∈ W ∧
          apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (ρ is) k) a) r ∈ ρ iRrk ↔
            r = apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) a))) ∧
        (apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k)) ∈ W ∧
          apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k)) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) k)) f ∈ ρ iF ↔
            f = apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) k))))) ∧
      (apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1)) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1)) ⊆ codeBase (zfNat (l + m)) ∧
        (∀ c1, ZFSet.pair (ZFSet.pair (ρ is) (zfNat 1)) c1 ∈ ρ iRC ↔
          c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1))))) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ → G W ρ →
      (Realize W φ ρ ↔
        ρ iout = unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)) := by
  let n := l + m
  let c2 := c.shift 2
  let c5 := c.shift 5
  obtain ⟨φpi_out, hφpi_out⟩ := unif_isPairInterCode n
    (iout + 2) 1 0 (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.ifsq + 2)
  obtain ⟨φsn, hφsn⟩ := unif_isSnocSeq 0 (is + 5) 2 (c.iω + 5)
  obtain ⟨φpi_in, hφpi_in⟩ := unif_isPairInterCode n 3 1 0
    (c.iω + 10) (c.i0 + 10) (c.i1 + 10) (c.ifsq + 10)
  obtain ⟨φe, hφe⟩ := unif_isEmptyCode hlm 1
    (c.iω + 8) (c.i0 + 8) (c.i1 + 8) (c.i2 + 8) (c.ifsq + 8)
  have h_pos_in : Unif.{u} fun W _ σ ↦
      ∃ a ∈ W, ZFSet.pair (σ 1) a ∈ σ (ieα + 7) ∧ a ∈ σ (iγ + 7) ∧
      ∃ r ∈ W, ZFSet.pair (ZFSet.pair (σ 2) a) r ∈ σ (iRrk + 7) ∧
      ∃ f ∈ W, ZFSet.pair (ZFSet.pair a (σ 2)) f ∈ σ (iF + 7) ∧
        Realize W φpi_in (envCons f (envCons r (envCons a σ))) :=
    (Unif.ex ((Unif.pairMem 2 0 (ieα + 8)).and ((Unif.mem 0 (iγ + 8)).and
      (Unif.ex ((Unif.pairPairMem 4 1 0 (iRrk + 9)).and
        (Unif.ex ((Unif.pairPairMem 2 5 0 (iF + 10)).and (Unif.raw φpi_in)))))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have h_neg_in : Unif.{u} fun W _ σ ↦
      ∃ a ∈ W, ZFSet.pair (σ 1) a ∈ σ (ieα + 7) ∧ a ∉ σ (iγ + 7) ∧
        Realize W φe (envCons a σ) :=
    (Unif.ex ((Unif.pairMem 2 0 (ieα + 8)).and
      ((Unif.mem 0 (iγ + 8)).not.and (Unif.raw φe)))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP_in, hφP_in_raw⟩ := h_pos_in.or h_neg_in
  let P_in : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ σ j D ↦
    (apply (σ (ieα + 5)) j ∈ σ (iγ + 5) ∧
      D = pairInterCode W n
        (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
        (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))) ∨
    (apply (σ (ieα + 5)) j ∉ σ (iγ + 5) ∧ D = emptyCode W n)
  let G_in : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop := fun W _ σ ↦
    G W (fun i ↦ σ (i + 5)) ∧ σ 2 ∈ ZFSet.omega.{u} ∧ σ 0 = snocSeq (σ (is + 5)) (σ 2)
  obtain ⟨φu_in, hφu_in⟩ := unif_isUnionOfPairSep c5 1 G_in P_in φP_in
    (fun W _ σ hσ hc5 ⟨hG, hk, hsk⟩ j hj D hDW _ ↦ by
      obtain ⟨_, heα, hrf, _⟩ := hdom W _ (fun i ↦ hσ (i + 5)) (codeHIdx_valid_shift_un hc5) hG
      have hτW : ∀ i, envCons D (envCons j σ) i ∈ W := fun i ↦ by
        rcases i with _ | _ | t
        · exact hDW
        · exact TransitiveModel.trans omega_mem hj
        · exact hσ t
      obtain ⟨ha_m, ha_u⟩ := heα j hj
      have haW : apply (σ (ieα + 5)) j ∈ W := mem_pair_snd_un (hσ (ieα + 5)) ha_m
      refine (hφP_in_raw W _ hτW).trans (or_congr ?_ ?_)
      · constructor
        · rintro ⟨a, _, ha_mem, ha_γ, r, _, hr_mem, f, _, hf_mem, hpi⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 2) hk j hj _ ha_mem ha_γ
          have hr_eq := (hru r).mp (hsk ▸ hr_mem); subst hr_eq
          have hf_eq := (hfu f).mp (hsk ▸ hf_mem); subst hf_eq
          have henvW : ∀ i, envCons (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))
              (envCons (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
              (envCons (apply (σ (ieα + 5)) j) (envCons D (envCons j σ)))) i ∈ W := fun i ↦ by
            rcases i with _ | _ | _ | t
            · exact hsk.symm ▸ hfW
            · exact hsk.symm ▸ hrW
            · exact haW
            · exact hτW t
          exact ⟨ha_γ, by
            simpa [envCons_zero, envCons_succ] using
              (hφpi_in W _ henvW hc5.hω hc5.h0 hc5.h1 hc5.hfs
                (hsk.symm ▸ hrs) (hsk.symm ▸ hfs)).mp (hsk ▸ hpi)⟩
        · rintro ⟨ha_γ, hD⟩
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 2) hk j hj _ ha_m ha_γ
          have henvW : ∀ i, envCons (apply (σ (iF + 5)) (ZFSet.pair (apply (σ (ieα + 5)) j) (σ 0)))
              (envCons (apply (σ (iRrk + 5)) (ZFSet.pair (σ 0) (apply (σ (ieα + 5)) j)))
              (envCons (apply (σ (ieα + 5)) j) (envCons D (envCons j σ)))) i ∈ W := fun i ↦ by
            rcases i with _ | _ | _ | t
            · exact hsk.symm ▸ hfW
            · exact hsk.symm ▸ hrW
            · exact haW
            · exact hτW t
          exact ⟨_, haW, ha_m, ha_γ, _, hsk.symm ▸ hrW,
            by simp only [envCons_succ]; rw [hsk]; exact (hru _).mpr rfl,
            _, hsk.symm ▸ hfW,
            by simp only [envCons_succ]; rw [hsk]; exact (hfu _).mpr rfl,
            (hφpi_in W _ henvW hc5.hω hc5.h0 hc5.h1 hc5.hfs
              (hsk.symm ▸ hrs) (hsk.symm ▸ hfs)).mpr
              (by simpa [envCons_zero, envCons_succ] using hD)⟩
      · constructor
        · rintro ⟨a, _, ha_mem, ha_ng, hDe⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          exact ⟨ha_ng, (hφe W (envCons _ (envCons D (envCons j σ)))
            (fun i ↦ by cases i with | zero => exact haW | succ t => exact hτW t)
            hc5.hω hc5.h0 hc5.h1 hc5.h2 hc5.hfs).mp hDe⟩
        · rintro ⟨ha_ng, hD⟩
          exact ⟨_, haW, ha_m, ha_ng,
            (hφe W (envCons _ (envCons D (envCons j σ)))
              (fun i ↦ by cases i with | zero => exact haW | succ t => exact hτW t)
              hc5.hω hc5.h0 hc5.h1 hc5.h2 hc5.hfs).mpr hD⟩)
    (fun W _ σ hσ hc5 ⟨hG, hk, hsk⟩ j hj ↦ by
      obtain ⟨_, heα, hrf, _⟩ := hdom W _ (fun i ↦ hσ (i + 5)) (codeHIdx_valid_shift_un hc5) hG
      by_cases ha_γ : apply (σ (ieα + 5)) j ∈ σ (iγ + 5)
      · obtain ⟨⟨hrW, _, _⟩, ⟨hfW, _, _⟩⟩ := hrf (σ 2) hk j hj _ (heα j hj).1 ha_γ
        refine ⟨_, pairInterCode_mem (hsk.symm ▸ hrW) (hsk.symm ▸ hfW),
          pairInterCode_sub, .inl ⟨ha_γ, rfl⟩, fun D' _ hP' ↦
            hP'.elim (·.2) fun ⟨hn, _⟩ ↦ (hn ha_γ).elim⟩
      · refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨ha_γ, rfl⟩,
          fun D' _ hP' ↦ hP'.elim (fun ⟨hy, _⟩ ↦ (ha_γ hy).elim) (·.2)⟩)
  let φP_out : ZFFormula := .ex (.and φsn φu_in)
  let P_out : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} →
      Prop := fun W _ τ k C ↦
    C = unionCode n (ZFSet.pairSep (fun j D ↦
      (apply (τ (ieα + 2)) j ∈ τ (iγ + 2) ∧
        D = pairInterCode W n
          (apply (τ (iRrk + 2)) (ZFSet.pair (snocSeq (τ (is + 2)) k) (apply (τ (ieα + 2)) j)))
          (apply (τ (iF + 2)) (ZFSet.pair (apply (τ (ieα + 2)) j) (snocSeq (τ (is + 2)) k)))) ∨
      (apply (τ (ieα + 2)) j ∉ τ (iγ + 2) ∧ D = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))))
  let G_out : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop :=
    fun W _ τ ↦ G W (fun i ↦ τ (i + 2))
  obtain ⟨φu_out, hφu_out⟩ := unif_isUnionOfPairSep c2 0 G_out P_out φP_out
    (fun W _ τ hτ hc2 hG k hk C hCW _ ↦ by
      obtain ⟨hs_fs, _, _, _⟩ := hdom W _ (fun i ↦ hτ (i + 2)) (codeHIdx_valid_shift_un hc2) hG
      simp only [φP_out, realize_ex, realize_and]
      have hsk_fs : snocSeq (τ (is + 2)) k ∈ finSeqs ZFSet.omega.{u} :=
        snocSeq_mem_finSeqs hs_fs hk
      have hsk_W : snocSeq (τ (is + 2)) k ∈ W :=
        TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsk_fs
      have hshift_eq : ∀ sk : ZFSet.{u},
          (fun i ↦ envCons sk (envCons C (envCons k τ)) (i + 5)) = fun i ↦ τ (i + 2) := fun _ ↦
        funext fun _ ↦ rfl
      constructor
      · rintro ⟨sk, hskW, hsn, hu⟩
        have hσW : ∀ i, envCons sk (envCons C (envCons k τ)) i ∈ W := fun i ↦ by
          rcases i with _ | _ | _ | t
          · exact hskW
          · exact hCW
          · exact TransitiveModel.trans omega_mem hk
          · exact hτ t
        have hsk_eq : sk = snocSeq (τ (is + 2)) k := by
          simpa [envCons_zero, envCons_succ] using
            (hφsn W _ hσW hc2.hω hs_fs hk).mp hsn
        subst hsk_eq
        have hc5 : c5.Valid l m (envCons (snocSeq (τ (is + 2)) k) (envCons C (envCons k τ))) :=
          ⟨hc2.hω, hc2.h0, hc2.h1, hc2.h2, hc2.hfs, hc2.hl, hc2.hm,
           hc2.hcll, hc2.hclm, hc2.hsh, hc2.hcbn, hc2.hcbm⟩
        simpa [P_in, P_out, envCons_zero, envCons_succ] using
          (hφu_in W _ hσW hc5 ⟨by rw [hshift_eq]; exact hG, hk, rfl⟩).mp hu
      · intro hC
        have hσW : ∀ i, envCons (snocSeq (τ (is + 2)) k) (envCons C (envCons k τ)) i ∈ W :=
          fun i ↦ by
            rcases i with _ | _ | _ | t
            · exact hsk_W
            · exact hCW
            · exact TransitiveModel.trans omega_mem hk
            · exact hτ t
        have hc5 : c5.Valid l m (envCons (snocSeq (τ (is + 2)) k) (envCons C (envCons k τ))) :=
          ⟨hc2.hω, hc2.h0, hc2.h1, hc2.h2, hc2.hfs, hc2.hl, hc2.hm,
           hc2.hcll, hc2.hclm, hc2.hsh, hc2.hcbn, hc2.hcbm⟩
        exact ⟨_, hsk_W, (hφsn W _ hσW hc2.hω hs_fs hk).mpr (by simp [envCons_zero, envCons_succ]),
          (hφu_in W _ hσW hc5 ⟨by rw [hshift_eq]; exact hG, hk, rfl⟩).mpr
            (by simpa [P_in, P_out, envCons_zero, envCons_succ] using hC)⟩)
    (fun W _ τ hτ hc2 hG k hk ↦ by
      obtain ⟨hs_fs, heα, hrf, _⟩ := hdom W _ (fun i ↦ hτ (i + 2)) (codeHIdx_valid_shift_un hc2) hG
      have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
        codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      let sk := snocSeq (τ (is + 2)) k
      have hsk_W : sk ∈ W :=
        TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) (snocSeq_mem_finSeqs hs_fs hk)
      have hinner_m : ZFSet.pairSep (fun j D ↦
          (apply (τ (ieα + 2)) j ∈ τ (iγ + 2) ∧
            D = pairInterCode W n
              (apply (τ (iRrk + 2)) (ZFSet.pair sk (apply (τ (ieα + 2)) j)))
              (apply (τ (iF + 2)) (ZFSet.pair (apply (τ (ieα + 2)) j) sk))) ∨
          (apply (τ (ieα + 2)) j ∉ τ (iγ + 2) ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) ∈ W := by
        have _ : τ (ieα + 2) ∈ W := hτ (ieα + 2)
        have _ : τ (iγ + 2) ∈ W := hτ (iγ + 2)
        have _ : τ (iRrk + 2) ∈ W := hτ (iRrk + 2)
        have _ : τ (iF + 2) ∈ W := hτ (iF + 2)
        have _ : emptyCode W n ∈ W := emptyCode_mem n
        have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
        have _ : ZFSet.omega.{u} ∈ W := omega_mem
        have hdpi := def_pairInterCode_cr (W := W) n
        have h1d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            ∃ a ∈ τ (iγ + 2), ZFSet.pair j a ∈ τ (ieα + 2) ∧
            ∃ r ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair sk a) r ∈ τ (iRrk + 2) ∧
            ∃ f ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair a sk) f ∈ τ (iF + 2) ∧
            (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
              D = pairInterCode W n r f) := by zfdef [hdpi]
        have h2d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            (∃ a ∈ W, ZFSet.pair j a ∈ τ (ieα + 2) ∧ a ∉ τ (iγ + 2)) ∧
            D = emptyCode W n := by zfdef
        refine pairSep_mem_dom_un ((h1d.or h2d).of_iff fun σ _ ↦ ?_)
          omega_mem (powersetIn_mem hcb_m)
        constructor
        · rintro (⟨hj, a, haγ, ham, r, _, hrm, f, _, hfm, _, _, hD⟩ |
            ⟨hj, ⟨a, _, ham, hang⟩, hD⟩)
          · have ha_eq := (heα (σ 0) hj).2 a ham; subst ha_eq
            obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf k hk (σ 0) hj _ ham haγ
            exact ⟨hj, .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩⟩
          · have ha_eq := (heα (σ 0) hj).2 a ham; subst ha_eq
            exact ⟨hj, .inr ⟨hang, hD⟩⟩
        · rintro ⟨hj, ⟨haγ, hD⟩ | ⟨hang, hD⟩⟩
          · obtain ⟨ha_m, _⟩ := heα (σ 0) hj
            obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk (σ 0) hj _ ha_m haγ
            exact .inl ⟨hj, _, haγ, ha_m,
              _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
              _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
              ⟨hrs, hfs, hD⟩⟩
          · obtain ⟨ha_m, _⟩ := heα (σ 0) hj
            exact .inr ⟨hj, ⟨_, mem_pair_snd_un (hτ (ieα + 2)) ha_m, ha_m, hang⟩, hD⟩
      exact ⟨_, unionCode_mem n hinner_m, unionCode_sub_un, rfl, fun _ _ h ↦ h⟩)
  obtain ⟨φrc1, hφrc1⟩ := Unif.pairPairMem (is + 2) (c.i1 + 2) 1 (iRC + 2)
  refine ⟨.ex (.ex (.and φrc1 (.and φu_out φpi_out))), fun W _ ρ hρ hc hG ↦ ?_⟩
  obtain ⟨hs_fs, heα, hrf, hc1W, hc1s, hc1u⟩ := hdom W ρ hρ hc hG
  let c1 := apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 1))
  let g0 := ZFSet.pairSep (fun k C ↦
      C = unionCode n (ZFSet.pairSep (fun j D ↦
        (apply (ρ ieα) j ∈ ρ iγ ∧
          D = pairInterCode W n
            (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) (apply (ρ ieα) j)))
            (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) k)))) ∨
        (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  let u0 := unionCode n g0
  have hg0_m : g0 ∈ W := by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have _ : ρ ieα ∈ W := hρ ieα
    have _ : ρ iγ ∈ W := hρ iγ
    have _ : ρ iRrk ∈ W := hρ iRrk
    have _ : ρ iF ∈ W := hρ iF
    have _ : ρ is ∈ W := hρ is
    have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : powersetIn W (ZFSet.prod ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))) ∈ W :=
      powersetIn_mem (prod_mem omega_mem (powersetIn_mem hcb_m))
    have hdpi := def_pairInterCode_cr (W := W) n
    have hdu := def_unionCode_cr (W := W) n
    have hdsn := CaptureBorelStep.def_snocSeq (V := W)
    have hd_all : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ sk ∈ finSeqs ZFSet.omega.{u},
          (ρ is ∈ finSeqs ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧ sk = snocSeq (ρ is) k) ∧
        ∃ h ∈ powersetIn W (ZFSet.prod ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))),
          (∀ z ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair j D ∧
            ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
                ∃ r ∈ powersetIn W (codeBase (zfNat n)),
                  ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
                ∃ f ∈ powersetIn W (codeBase (zfNat n)),
                  ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
                (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n r f)) ∨
             ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n))) ∧
          (∀ j ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W (codeBase (zfNat n)),
            ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
                ∃ r ∈ powersetIn W (codeBase (zfNat n)),
                  ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
                ∃ f ∈ powersetIn W (codeBase (zfNat n)),
                  ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
                (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n r f)) ∨
             ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n)) →
            ZFSet.pair j D ∈ h) ∧
          C = unionCode n h := by zfdef [hdpi, hdu, hdsn]
    refine pairSep_mem_dom_un (hd_all.of_iff fun σ _ ↦ ?_) omega_mem (powersetIn_mem hcb_m)
    have hbody_iff : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ D : ZFSet.{u},
        ((∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
            ∃ r ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair (snocSeq (ρ is) k) a) r ∈ ρ iRrk ∧
            ∃ f ∈ powersetIn W (codeBase (zfNat n)),
              ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) k)) f ∈ ρ iF ∧
            (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
              D = pairInterCode W n r f)) ∨
         ((∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n)) ↔
        ((apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) k) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) k)))) ∨
         (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n)) := fun k hk j hj D ↦ by
      constructor
      · rintro (⟨a, haγ, ham, r, _, hrm, f, _, hfm, _, _, hD⟩ | ⟨⟨a, _, ham, hang⟩, hD⟩)
        · have ha_eq := (heα j hj).2 a ham; subst ha_eq
          obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf k hk j hj _ ham haγ
          exact .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩
        · have ha_eq := (heα j hj).2 a ham; subst ha_eq
          exact .inr ⟨hang, hD⟩
      · rintro (⟨haγ, hD⟩ | ⟨hang, hD⟩)
        · obtain ⟨ha_m, _⟩ := heα j hj
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk j hj _ ha_m haγ
          exact .inl ⟨_, haγ, ha_m,
            _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
            _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
            ⟨hrs, hfs, hD⟩⟩
        · obtain ⟨ha_m, _⟩ := heα j hj
          exact .inr ⟨⟨_, mem_pair_snd_un (hρ ieα) ha_m, ha_m, hang⟩, hD⟩
    constructor
    · rintro ⟨hk, sk, _, ⟨_, _, rfl⟩, h, _, h1, h2, hC⟩
      refine ⟨hk, ?_⟩
      have he : h = ZFSet.pairSep (fun j D ↦
          (apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (σ 0)) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) (σ 0))))) ∨
          (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := h1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbody_iff (σ 0) hk j hj D).mp hb⟩,
         fun hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact h2 j hj D hDp ((hbody_iff (σ 0) hk j hj D).mpr hb)⟩
      exact hC.trans (congrArg (unionCode n) he)
    · rintro ⟨hk, hC⟩
      let h0 := ZFSet.pairSep (fun j D ↦
          (apply (ρ ieα) j ∈ ρ iγ ∧
            D = pairInterCode W n
              (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (σ 0)) (apply (ρ ieα) j)))
              (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) j) (snocSeq (ρ is) (σ 0))))) ∨
          (apply (ρ ieα) j ∉ ρ iγ ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
      have hh0_m : h0 ∈ W := by
        let sk := snocSeq (ρ is) (σ 0)
        have _ : sk ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem)
          (snocSeq_mem_finSeqs hs_fs hk)
        have h1d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            ∃ a ∈ ρ iγ, ZFSet.pair j a ∈ ρ ieα ∧
            ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair sk a) r ∈ ρ iRrk ∧
            ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a sk) f ∈ ρ iF ∧
            (r ⊆ codeBase (zfNat n) ∧ f ⊆ codeBase (zfNat n) ∧
              D = pairInterCode W n r f) := by zfdef [hdpi]
        have h2d : Definable2 W fun j D ↦ j ∈ ZFSet.omega.{u} ∧
            (∃ a ∈ W, ZFSet.pair j a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n := by zfdef
        refine pairSep_mem_dom_un ((h1d.or h2d).of_iff fun τ _ ↦ ?_)
          omega_mem (powersetIn_mem hcb_m)
        constructor
        · rintro (⟨hj, h⟩ | ⟨hj, h⟩)
          · exact ⟨hj, (hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mp (.inl h)⟩
          · exact ⟨hj, (hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mp (.inr h)⟩
        · rintro ⟨hj, h⟩
          exact ((hbody_iff (σ 0) hk (τ 0) hj (τ 1)).mpr h).elim
            (fun h1 ↦ .inl ⟨hj, h1⟩) (fun h2 ↦ .inr ⟨hj, h2⟩)
      exact ⟨hk, _, snocSeq_mem_finSeqs hs_fs hk, ⟨hs_fs, hk, rfl⟩, h0,
        (mem_powersetIn (prod_mem omega_mem (powersetIn_mem hcb_m))).mpr ⟨hh0_m, fun z hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hj, hDp⟩⟩,
        fun z hz ↦ by
          obtain ⟨j, hj, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨j, hj, D, hDp, rfl, (hbody_iff (σ 0) hk j hj D).mpr hb⟩,
        fun j hj D hDp hb ↦
          Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbody_iff (σ 0) hk j hj D).mp hb⟩,
        hC⟩
  have hu0_W : u0 ∈ W := unionCode_mem n hg0_m
  simp only [realize_ex, realize_and]
  constructor
  · rintro ⟨c1', hc1'W, u0', hu0'W, hrc, hu, hpi⟩
    have hτW : ∀ i, envCons u0' (envCons c1' ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j <;> [exact hu0'W; exact hc1'W; exact hρ j]
    have hc1'_eq : c1' = c1 := by
      have := (hφrc1 W _ hτW).mp hrc
      simp only [envCons_zero, envCons_succ, hc.h1] at this
      exact (hc1u c1').mp this
    subst hc1'_eq
    have hc2τ : c2.Valid l m (envCons u0' (envCons c1 ρ)) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    have hu0'_eq : u0' = u0 := (hφu_out W _ hτW hc2τ hG).mp hu
    subst hu0'_eq
    exact (hφpi_out W _ hτW hc.hω hc.h0 hc.h1 hc.hfs hc1s unionCode_sub_un).mp hpi
  · intro hout
    have hτW : ∀ i, envCons u0 (envCons c1 ρ) i ∈ W := fun i ↦ by
      rcases i with _ | _ | j <;> [exact hu0_W; exact hc1W; exact hρ j]
    have hc2τ : c2.Valid l m (envCons u0 (envCons c1 ρ)) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    refine ⟨c1, hc1W, u0, hu0_W,
      (hφrc1 W _ hτW).mpr (by
        simp only [envCons_zero, envCons_succ, hc.h1]; exact (hc1u c1).mpr rfl),
      (hφu_out W _ hτW hc2τ hG).mpr rfl,
      (hφpi_out W _ hτW hc.hω hc.h0 hc.h1 hc.hfs hc1s unionCode_sub_un).mpr hout⟩

/-- Uniform formula for `R = readMemTable W l m B G_val e_raw U` under `IsFunc` guards. -/
theorem unif_isReadMemTable {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (iR iB iG ier iU : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ →
      (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ ier) k) ∈ ρ ier ∧
        ∀ v, ZFSet.pair k v ∈ ρ ier → v = apply (ρ ier) k) →
      (∀ q ∈ ρ iB, ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ∈ W) →
      (∀ u ∈ ρ iU, readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u ∈ W) →
      (Realize W φ ρ ↔ ρ iR = readMemTable W l m (ρ iB) (ρ iG) (ρ ier) (ρ iU)) := by
  let n := l + m
  let G_rm : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop := fun W _ τ ↦
    (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (τ (ier + 2)) k) ∈ τ (ier + 2) ∧
      ∀ v, ZFSet.pair k v ∈ τ (ier + 2) → v = apply (τ (ier + 2)) k) ∧
    (∀ q ∈ τ (iB + 2),
      ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ τ (iG + 2)) (codeBase (zfNat m)) ∈ W)
  obtain ⟨φe, hφe⟩ := unif_isReadMemEntry hlm (c.shift 2) G_rm 0
    (iB + 2) (iG + 2) (ier + 2) 1
    (fun _ _ _ _ _ ⟨_, hGq⟩ q hq ↦ hGq q hq)
    (fun _ _ _ _ _ ⟨her, _⟩ k hk q _ ↦
      ⟨fun h ↦ h ▸ (her k hk).1, fun h ↦ ((her k hk).2 _ h).symm⟩)
  have hR_un : Unif.{u} fun W _ σ ↦
      (∀ z ∈ σ iR, ∃ u ∈ σ iU, ∃ C ∈ W, z = ZFSet.pair u C ∧ C ⊆ σ c.icbn) ∧
      (∀ u ∈ σ iU, ∃ C ∈ W, ZFSet.pair u C ∈ σ iR ∧
        ∀ C' ∈ W, ZFSet.pair u C' ∈ σ iR → C' = C) ∧
      (∀ u ∈ σ iU, ∃ C ∈ W, ZFSet.pair u C ∈ σ iR ∧
        Realize W φe (envCons C (envCons u σ))) :=
    ((Unif.ball iR (Unif.bex (iU + 1) (Unif.ex
        ((Unif.isPair 2 1 0).and (Unif.sub 0 (c.icbn + 3)))))).and
     ((Unif.ball iU (Unif.ex ((Unif.pairMem 1 0 (iR + 2)).and
        (Unif.all ((Unif.pairMem 2 0 (iR + 3)).imp (Unif.eq 0 1)))))).and
      (Unif.ball iU (Unif.ex ((Unif.pairMem 1 0 (iR + 2)).and (Unif.raw φe)))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hR_un
  refine ⟨φ, fun W _ ρ hρ hc her_fn hGq_m hre_m ↦ (hφ W ρ hρ).trans ?_⟩
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  constructor
  · rintro ⟨ha, hb, hc_f⟩
    refine ZFSet.ext fun z ↦ ?_
    have hRf : ZFSet.IsFunc (ρ iU) (powersetIn W (codeBase (zfNat n))) (ρ iR) :=
      ⟨fun p hp ↦ by
        obtain ⟨u, hu, C, hCW, rfl, hCs⟩ := ha p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hCW, hc.hcbn ▸ hCs⟩⟩,
       fun u hu ↦ by
        obtain ⟨C, hCW, hCm, hCu⟩ := hb u hu
        refine ⟨C, hCm, fun C' hC' ↦ ?_⟩
        obtain ⟨_, _, C'', hC''W, he, _⟩ := ha _ hC'
        exact hCu C' ((ZFSet.pair_inj.mp he).2 ▸ hC''W) hC'⟩
    have hRapp : ∀ u ∈ ρ iU, apply (ρ iR) u = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u :=
      fun u hu ↦ by
        obtain ⟨C, hCW, hCm, hfe⟩ := hc_f u hu
        have hσW : ∀ i, envCons C (envCons u ρ) i ∈ W := fun i ↦ by
          rcases i with _ | _ | j
          · exact hCW
          · exact TransitiveModel.trans (hρ iU) hu
          · exact hρ j
        have hc2 : (c.shift 2).Valid l m (envCons C (envCons u ρ)) :=
          ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
           hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
        exact (apply_eq_of_mem (isFunction_of_isFunc hRf) hCm).trans
          ((hφe W _ hσW hc2 ⟨her_fn, hGq_m⟩).mp hfe)
    unfold readMemTable
    rw [ZFSet.mem_pairSep]
    constructor
    · intro hz
      obtain ⟨u, hu, C, _, rfl⟩ := ZFSet.mem_prod.mp (hRf.1 hz)
      have hCe := apply_eq_of_mem (isFunction_of_isFunc hRf) hz
      have hCp := (ZFSet.pair_mem_prod.mp (hRf.1 hz)).2
      exact ⟨u, hu, C, hCp, rfl, hCe.symm.trans (hRapp u hu)⟩
    · rintro ⟨u, hu, C, _, rfl, rfl⟩
      rw [← hRapp u hu]
      obtain ⟨C0, hC0m, _⟩ := hRf.2 u hu
      exact (apply_eq_of_mem (isFunction_of_isFunc hRf) hC0m).symm ▸ hC0m
  · intro he; dsimp only []; rw [he]
    refine ⟨?_, ?_, ?_⟩
    · intro z hz
      obtain ⟨u, hu, C, hCp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
      exact ⟨u, hu, C, hCW, rfl, hc.hcbn.symm ▸ hCs⟩
    · intro u hu
      have hsub : readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u ⊆ codeBase (zfNat n) :=
        unionCode_sub_un
      have hmem : readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u ∈ W := hre_m u hu
      exact ⟨_, hmem, Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hmem, hsub⟩, rfl⟩,
        fun C' _ hC' ↦ by
          obtain ⟨_, _, _, _, hpair, hC'e⟩ := ZFSet.mem_pairSep.mp hC'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair; exact hC'e⟩
    · intro u hu
      have hsub : readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u ⊆ codeBase (zfNat n) :=
        unionCode_sub_un
      have hmem : readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u ∈ W := hre_m u hu
      have hσW : ∀ i, envCons (readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u) (envCons u ρ) i ∈ W :=
        fun i ↦ by
          rcases i with _ | _ | j
          · exact hmem
          · exact TransitiveModel.trans (hρ iU) hu
          · exact hρ j
      have hc2 : (c.shift 2).Valid l m
          (envCons (readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) u) (envCons u ρ)) :=
        ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
         hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
      exact ⟨_, hmem, Filling.pair_mem_pairSep.mpr
          ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hmem, hsub⟩, rfl⟩,
        (hφe W _ hσW hc2 ⟨her_fn, hGq_m⟩).mpr rfl⟩

set_option linter.longDeclaration false in
/-- Uniform formula for `IsBorelRecTable W l m α e_α e_lbl R_C R_rk F` under `IsFunc` guards. -/
theorem unif_isBorelRecTable {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (iF iα ieα iel iRC iRrk idom : ℕ) :
    ∃ φ : ZFFormula, ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ W) → c.Valid l m ρ →
      (ρ iα).IsOrdinal →
      ρ idom = ZFSet.prod (ρ iα) (finSeqs ZFSet.omega.{u}) →
      ZFSet.IsFunc ZFSet.omega.{u} (ρ iα) (ρ ieα) →
      ZFSet.IsFunc ZFSet.omega.{u} (codeLabel (zfNat l)) (ρ iel) →
      ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
        (powersetIn W (codeBase (zfNat (l + m)))) (ρ iRC) →
      ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (ρ iα))
        (powersetIn W (codeBase (zfNat (l + m)))) (ρ iRrk) →
      (Realize W φ ρ ↔
        IsBorelRecTable W l m (ρ iα) (ρ ieα) (ρ iel) (ρ iRC) (ρ iRrk) (ρ iF) ∧
        ∀ γ ∈ ρ iα, ∀ s ∈ finSeqs ZFSet.omega.{u},
          leafStepCode W l m (ρ iel) (ρ iRC) s ∈ W ∧
          negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s ∈ W ∧
          unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s ∈ W) := by
  let n := l + m
  let c7 := c.shift 7
  -- Env under 7 binders: 0=cu2, 1=cu, 2=cn, 3=cl, 4=f, 5=s, 6=γ, ρ=(·+7).
  let G_st : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop := fun W _ τ ↦
    τ 6 ∈ τ (iα + 7) ∧ τ 5 ∈ finSeqs ZFSet.omega.{u} ∧
    (τ (iα + 7)).IsOrdinal ∧
    τ (idom + 7) = ZFSet.prod (τ (iα + 7)) (finSeqs ZFSet.omega.{u}) ∧
    ZFSet.IsFunc (τ (idom + 7)) (powersetIn W (codeBase (zfNat n))) (τ (iF + 7)) ∧
    ZFSet.IsFunc ZFSet.omega.{u} (τ (iα + 7)) (τ (ieα + 7)) ∧
    ZFSet.IsFunc ZFSet.omega.{u} (codeLabel (zfNat l)) (τ (iel + 7)) ∧
    ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat l)))
      (powersetIn W (codeBase (zfNat n))) (τ (iRC + 7)) ∧
    ZFSet.IsFunc (ZFSet.prod (finSeqs ZFSet.omega.{u}) (τ (iα + 7)))
      (powersetIn W (codeBase (zfNat n))) (τ (iRrk + 7))
  obtain ⟨φl, hφl⟩ := unif_isLeafStepCode hlm c7 G_st 3 (iel + 7) (iRC + 7) 5
    (fun _ _ _ _ _ ⟨_, _, _, _, _, _, hel_f, _, _⟩ k hk ↦
      ⟨(isFunc_pair_iff_un hel_f hk).mpr rfl, fun y hy ↦ (isFunc_pair_iff_un hel_f hk).mp hy⟩)
    (fun _ _ _ _ _ ⟨_, hs, _, _, _, _, _, hRC_f, _⟩ y hy ↦
      isFunc_apply_spec_un hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩))
  obtain ⟨φn, hφn⟩ := unif_isNegStepCode hlm c7 G_st 2
    (ieα + 7) (iRC + 7) (iRrk + 7) (iF + 7) 6 5
    (fun _ _ _ _ _ ⟨hγ, hs, hαo, hdom_e, hFf, heα_f, _, hRC_f, hRrk_f⟩ ↦ by
      have hs0 := snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
      refine ⟨hs,
        fun k hk ↦ ⟨(isFunc_pair_iff_un heα_f hk).mpr rfl,
          fun a ha ↦ (isFunc_pair_iff_un heα_f hk).mp ha⟩,
        fun _ _ a _ haγ ↦ by
          have haα : a ∈ _ := hαo.isTransitive _ hγ haγ
          obtain ⟨hrW, hrs, _, _⟩ := isFunc_apply_spec_un hRrk_f
            (ZFSet.pair_mem_prod.mpr ⟨hs0, haα⟩)
          obtain ⟨hfW, hfs, _, _⟩ := isFunc_apply_spec_un hFf
            (hdom_e.symm ▸ ZFSet.pair_mem_prod.mpr ⟨haα, hs0⟩)
          exact ⟨⟨hrW, hrs, fun _ ↦ isFunc_pair_iff_un hRrk_f (ZFSet.pair_mem_prod.mpr ⟨hs0, haα⟩)⟩,
            ⟨hfW, hfs, fun _ ↦ isFunc_pair_iff_un hFf
              (hdom_e.symm ▸ ZFSet.pair_mem_prod.mpr ⟨haα, hs0⟩)⟩⟩,
        by
          have hy0 : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
          obtain ⟨hcW, hcs, _, _⟩ := isFunc_apply_spec_un hRC_f
            (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩)
          exact ⟨hcW, hcs, fun _ ↦ isFunc_pair_iff_un hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy0⟩)⟩⟩)
  obtain ⟨φu, hφu⟩ := unif_isUnStepCode hlm c7 G_st 1
    (ieα + 7) (iRC + 7) (iRrk + 7) (iF + 7) 6 5
    (fun _ _ _ _ _ ⟨hγ, hs, hαo, hdom_e, hFf, heα_f, _, hRC_f, hRrk_f⟩ ↦ by
      refine ⟨hs,
        fun j hj ↦ ⟨(isFunc_pair_iff_un heα_f hj).mpr rfl,
          fun a ha ↦ (isFunc_pair_iff_un heα_f hj).mp ha⟩,
        fun k hk _ _ a _ haγ ↦ by
          have hsk := snocSeq_mem_finSeqs hs hk
          have haα : a ∈ _ := hαo.isTransitive _ hγ haγ
          obtain ⟨hrW, hrs, _, _⟩ := isFunc_apply_spec_un hRrk_f
            (ZFSet.pair_mem_prod.mpr ⟨hsk, haα⟩)
          obtain ⟨hfW, hfs, _, _⟩ := isFunc_apply_spec_un hFf
            (hdom_e.symm ▸ ZFSet.pair_mem_prod.mpr ⟨haα, hsk⟩)
          exact ⟨⟨hrW, hrs, fun _ ↦ isFunc_pair_iff_un hRrk_f (ZFSet.pair_mem_prod.mpr ⟨hsk, haα⟩)⟩,
            ⟨hfW, hfs, fun _ ↦ isFunc_pair_iff_un hFf
              (hdom_e.symm ▸ ZFSet.pair_mem_prod.mpr ⟨haα, hsk⟩)⟩⟩,
        by
          have hy1 : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          obtain ⟨hcW, hcs, _, _⟩ := isFunc_apply_spec_un hRC_f
            (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩)
          exact ⟨hcW, hcs, fun _ ↦ isFunc_pair_iff_un hRC_f (ZFSet.pair_mem_prod.mpr ⟨hs, hy1⟩)⟩⟩)
  obtain ⟨φpu1, hφpu1⟩ := unif_isPairUnionCode n 0 2 1
    (c.iω + 7) (c.i0 + 7) (c.i1 + 7) (c.ifsq + 7)
  obtain ⟨φpu2, hφpu2⟩ := unif_isPairUnionCode n 4 3 0
    (c.iω + 7) (c.i0 + 7) (c.i1 + 7) (c.ifsq + 7)
  have hF_un : Unif.{u} fun W _ σ ↦
      (∀ z ∈ σ iF, ∃ p ∈ σ idom, ∃ C ∈ W, z = ZFSet.pair p C ∧ C ⊆ σ c.icbn) ∧
      (∀ p ∈ σ idom, ∃ C ∈ W, ZFSet.pair p C ∈ σ iF ∧
        ∀ C' ∈ W, ZFSet.pair p C' ∈ σ iF → C' = C) ∧
      (∀ γ ∈ σ iα, ∀ s ∈ σ c.ifsq,
        ∃ f ∈ W, ZFSet.pair (ZFSet.pair γ s) f ∈ σ iF ∧
        ∃ cl ∈ W, ∃ cn ∈ W, ∃ cu ∈ W, ∃ cu2 ∈ W,
          Realize W φl (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
            (envCons s (envCons γ σ))))))) ∧
          Realize W φn (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
            (envCons s (envCons γ σ))))))) ∧
          Realize W φu (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
            (envCons s (envCons γ σ))))))) ∧
          Realize W φpu1 (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
            (envCons s (envCons γ σ))))))) ∧
          Realize W φpu2 (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
            (envCons s (envCons γ σ)))))))) :=
    ((Unif.ball iF (Unif.bex (idom + 1) (Unif.ex
        ((Unif.isPair 2 1 0).and (Unif.sub 0 (c.icbn + 3)))))).and
     ((Unif.ball idom (Unif.ex ((Unif.pairMem 1 0 (iF + 2)).and
        (Unif.all ((Unif.pairMem 2 0 (iF + 3)).imp (Unif.eq 0 1)))))).and
      (Unif.ball iα (Unif.ball (c.ifsq + 1) (Unif.ex ((Unif.pairPairMem 2 1 0 (iF + 3)).and
        (Unif.ex (Unif.ex (Unif.ex (Unif.ex
          ((Unif.raw φl).and ((Unif.raw φn).and ((Unif.raw φu).and
            ((Unif.raw φpu1).and (Unif.raw φpu2))))))))))))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φ, hφ⟩ := hF_un
  refine ⟨φ, fun W _ ρ hρ hc hαo hdom_e heα_f hel_f hRC_f hRrk_f ↦ (hφ W ρ hρ).trans ?_⟩
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hc7_v : ∀ γ s f cl cn cu cu2 : ZFSet.{u},
      c7.Valid l m (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
        (envCons s (envCons γ ρ))))))) := fun _ _ _ _ _ _ _ ↦
    ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
     hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
  constructor
  · rintro ⟨ha, hb, hc_f⟩
    have hFf : ZFSet.IsFunc (ZFSet.prod (ρ iα) (finSeqs ZFSet.omega.{u}))
        (powersetIn W (codeBase (zfNat n))) (ρ iF) :=
      ⟨fun p hp ↦ by
        obtain ⟨x, hx, C, hCW, rfl, hCs⟩ := ha p hp
        exact ZFSet.pair_mem_prod.mpr ⟨hdom_e ▸ hx,
          (mem_powersetIn hcb_m).mpr ⟨hCW, hc.hcbn ▸ hCs⟩⟩,
       fun x hx ↦ by
        obtain ⟨C, hCW, hCm, hCu⟩ := hb x (hdom_e.symm ▸ hx)
        refine ⟨C, hCm, fun C' hC' ↦ ?_⟩
        obtain ⟨_, _, C'', hC''W, he, _⟩ := ha _ hC'
        exact hCu C' ((ZFSet.pair_inj.mp he).2 ▸ hC''W) hC'⟩
    have hstep : ∀ γ ∈ ρ iα, ∀ s ∈ finSeqs ZFSet.omega.{u},
        apply (ρ iF) (ZFSet.pair γ s) =
          borelRecStepCode W l m (ρ ieα) (ρ iel) (ρ iRC) (ρ iRrk) (ρ iF) γ s ∧
        leafStepCode W l m (ρ iel) (ρ iRC) s ∈ W ∧
        negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s ∈ W ∧
        unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s ∈ W := fun γ hγ s hs ↦ by
      obtain ⟨f, hfW, hfm, cl, hclW, cn, hcnW, cu, hcuW, cu2, hcu2W, hl, hn, hu, hpu1, hpu2⟩ :=
        hc_f γ hγ s (hc.hfs.symm ▸ hs)
      have hτW : ∀ i, envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
          (envCons s (envCons γ ρ)))))) i ∈ W := fun i ↦ by
        rcases i with _ | _ | _ | _ | _ | _ | _ | j
        · exact hcu2W
        · exact hcuW
        · exact hcnW
        · exact hclW
        · exact hfW
        · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
        · exact TransitiveModel.trans (hρ iα) hγ
        · exact hρ j
      have hG : G_st W (envCons cu2 (envCons cu (envCons cn (envCons cl (envCons f
          (envCons s (envCons γ ρ))))))) :=
        ⟨hγ, hs, hαo, hdom_e, by
          change ZFSet.IsFunc (ρ idom) (powersetIn W (codeBase (zfNat n))) (ρ iF)
          rw [hdom_e]; exact hFf, heα_f, hel_f, hRC_f, hRrk_f⟩
      have hcle := (hφl W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mp hl
      have hcne := (hφn W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mp hn
      have hcue := (hφu W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mp hu
      have hcu2e := (hφpu1 W _ hτW hc.hω hc.h0 hc.h1 hc.hfs
        (hcne ▸ pairInterCode_sub) (hcue ▸ pairInterCode_sub)).mp hpu1
      have hfe := (hφpu2 W _ hτW hc.hω hc.h0 hc.h1 hc.hfs
        (hcle ▸ unionCode_sub_un) (hcu2e ▸ unionCode_sub_un)).mp hpu2
      simp only [envCons_zero, envCons_succ] at hcle hcne hcue hcu2e hfe
      exact ⟨(apply_eq_of_mem (isFunction_of_isFunc hFf) hfm).trans (by
          unfold borelRecStepCode; rw [hfe, hcu2e, hcle, hcne, hcue]),
        hcle ▸ hclW, hcne ▸ hcnW, hcue ▸ hcuW⟩
    exact ⟨⟨hFf, fun γ hγ s hs ↦ (hstep γ hγ s hs).1⟩, fun γ hγ s hs ↦ (hstep γ hγ s hs).2⟩
  · rintro ⟨⟨hFf, hrec⟩, hstep_m⟩
    refine ⟨?_, ?_, ?_⟩
    · intro z hz
      obtain ⟨p, hp, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      obtain ⟨hCW, hCs⟩ := (mem_powersetIn hcb_m).mp hCp
      exact ⟨p, hdom_e.symm ▸ hp, C, hCW, rfl, hc.hcbn.symm ▸ hCs⟩
    · intro p hp
      obtain ⟨C, hCm, hCu⟩ := hFf.2 p (hdom_e ▸ hp)
      obtain ⟨hCW, _⟩ := (mem_powersetIn hcb_m).mp (ZFSet.pair_mem_prod.mp (hFf.1 hCm)).2
      exact ⟨C, hCW, hCm, fun C' _ hC' ↦ hCu C' hC'⟩
    · intro γ hγ s hs
      rw [hc.hfs] at hs
      obtain ⟨hclW, hcnW, hcuW⟩ := hstep_m γ hγ s hs
      let cu2 := pairUnionCode W n (negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
        (unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
      have hcu2W : cu2 ∈ W := pairUnionCode_mem hcnW hcuW
      obtain ⟨hfW, _, hfm, _⟩ := isFunc_apply_spec_un hFf (ZFSet.pair_mem_prod.mpr ⟨hγ, hs⟩)
      have hτW : ∀ i, envCons cu2 (envCons (unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
          (envCons (negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
          (envCons (leafStepCode W l m (ρ iel) (ρ iRC) s)
          (envCons (apply (ρ iF) (ZFSet.pair γ s)) (envCons s (envCons γ ρ)))))) i ∈ W :=
        fun i ↦ by
          rcases i with _ | _ | _ | _ | _ | _ | _ | j
          · exact hcu2W
          · exact hcuW
          · exact hcnW
          · exact hclW
          · exact hfW
          · exact TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
          · exact TransitiveModel.trans (hρ iα) hγ
          · exact hρ j
      have hG : G_st W (envCons cu2
          (envCons (unStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
          (envCons (negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) γ s)
          (envCons (leafStepCode W l m (ρ iel) (ρ iRC) s)
          (envCons (apply (ρ iF) (ZFSet.pair γ s)) (envCons s (envCons γ ρ))))))) :=
        ⟨hγ, hs, hαo, hdom_e, by
          change ZFSet.IsFunc (ρ idom) (powersetIn W (codeBase (zfNat n))) (ρ iF)
          rw [hdom_e]; exact hFf, heα_f, hel_f, hRC_f, hRrk_f⟩
      exact ⟨_, hfW, hfm, _, hclW, _, hcnW, _, hcuW, _, hcu2W,
        (hφl W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mpr rfl,
        (hφn W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mpr rfl,
        (hφu W _ hτW (hc7_v _ _ _ _ _ _ _) hG).mpr rfl,
        (hφpu1 W _ hτW hc.hω hc.h0 hc.h1 hc.hfs pairInterCode_sub pairInterCode_sub).mpr rfl,
        (hφpu2 W _ hτW hc.hω hc.h0 hc.h1 hc.hfs unionCode_sub_un unionCode_sub_un).mpr
          (hrec γ hγ s hs)⟩

end TopologyByExample.Forcing.CaptureWideModels

