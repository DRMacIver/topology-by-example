/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadAllSeq

/-!
# Full recursion lifting `ω`-sequences of extension Borel sets to ground Cantor codes

We complete `exists_cantor_code_seq_of_read_table` for all arities `k : ℕ`:
- `k = 0` delegates directly to `FanReadAllSeq.exists_cantor_code_seq_k0`.
- `k > 0` picks countable-rank deterministic Cantor codes in `M[G]`, builds
  a flat maximal-antichain decision table `(D_tab, Y_tab, E_tab)` in `M.carrier`
  via `exists_flat_antichain_table`, and runs `exists_recursion_of_definable`
  along `aleph1In M.carrier` in `W₀` using `childCode`, `bigUnionCode`,
  `def_negCode_sub`, and `def_pairInterCode_sub`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X f_read z_n R : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Local helpers -/

private theorem def_isFunc_rr {A B : ZFSet.{u}} (hA : A ∈ W₀) (hB : B ∈ W₀) :
    Definable1 W₀ fun f ↦ ZFSet.IsFunc A B f := by
  have h : Definable1 W₀ fun f ↦
      (∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ B, ZFSet.pair a b ∈ f ∧ ∀ b' ∈ B, ZFSet.pair a b' ∈ f → b' = b) := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
    fun a ha ↦ by
      obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
    fun a ha ↦ by
      obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩

private theorem def_isFunc_var_rr {B : ZFSet.{u}} (hB : B ∈ W₀) :
    Definable2 W₀ fun A f ↦ ZFSet.IsFunc A B f := by
  have h : Definable2 W₀ fun A f ↦
      (∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ B, ZFSet.pair a b ∈ f ∧ ∀ b' ∈ B, ZFSet.pair a b' ∈ f → b' = b) := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
    fun a ha ↦ by
      obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
    fun a ha ↦ by
      obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩

private theorem tag2_ne_0 {a : ZFSet.{u}} : ZFSet.pair (zfNat 2) a ≠ zfNat 0 := by
  intro h
  have : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) a := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [h] at this; exact ZFSet.notMem_empty _ this

private theorem tag2_ne_1 {a : ZFSet.{u}} : ZFSet.pair (zfNat 2) a ≠ zfNat 1 := by
  intro h
  have : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) a := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [h] at this
  have h0 : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using this
  exact ZFSet.notMem_empty (zfNat 2) (h0 ▸ ZFSet.mem_singleton.mpr rfl)

private theorem zfNat0_ne_1 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem pair_mem_shiftNat_unique {i i₁ i₂ : ZFSet.{u}}
    (h1 : ZFSet.pair i i₁ ∈ shiftNat n k) (h2 : ZFSet.pair i i₂ ∈ shiftNat n k) :
    i₁ = i₂ := by
  obtain ⟨m₁, -, rfl, rfl⟩ := mem_shiftNat.mp h1
  obtain ⟨m₂, -, hm, rfl⟩ := mem_shiftNat.mp h2
  have := zfNat_injective hm; subst this; rfl

private theorem pair_mem_shiftNat_exists {i : ZFSet.{u}} (hi : i ∈ zfNat k) :
    ∃ i' ∈ zfNat (n + k), ZFSet.pair i i' ∈ shiftNat n k := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
  have hmk : m < k := zfNat_mem_iff.mp hi
  exact ⟨zfNat (n + m), zfNat_mem_iff.mpr (by omega), mem_shiftNat.mpr ⟨m, hmk, rfl, rfl⟩⟩

private theorem evalCodeOn_negCode_sub {W : Set ZFSet.{u}} [TransitiveModel W]
    (hVW : W₀ ⊆ W) {C A z : ZFSet.{u}} (l : ℕ) (hC : C ∈ W₀)
    (he : HasEval W₀ (cantorRealsIn W₀) (zfNat l) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat l)) :
    evalCodeOn W l (negCode C) z ↔ ¬ evalCodeOn W l C z := by
  obtain ⟨B, -, hB⟩ := hasEval_cantor_lift hVW hC he
  exact evalCodeOn_negCode hB hz

private theorem evalCodeOn_unionCode_sub {W : Set ZFSet.{u}} [TransitiveModel W]
    (hVW : W₀ ⊆ W) {u z : ZFSet.{u}} (l : ℕ) (hu : u ∈ W₀)
    (hsub : ∀ j ∈ ZFSet.omega.{u}, apply u j ⊆ codeBase (zfNat l))
    (hev : ∀ j ∈ ZFSet.omega.{u},
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply u j) B)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat l)) :
    evalCodeOn W l (unionCode l u) z ↔
      ∃ j ∈ ZFSet.omega.{u}, evalCodeOn W l (apply u j) z :=
  (exists_eval_unionCode_of_sub hu hsub hev).2.2.2 W hVW z hz

/-! ### 1. Local helpers -/

/-- Named predicate matching `FanReadAllSeq.def_childCode_rel` cleanly. -/
def IsChildPred (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (l : ℕ)
    (f_read D_tab Y_tab E_tab hb ms' C : ZFSet.{u}) : Prop :=
  ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
    (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ y ∈ codeLabel (zfNat l),
        ((∃ a ∈ apply D_tab ms', ZFSet.pair a j ∈ apply E_tab ms' ∧
          ∃ h ∈ W₀, ∃ β ∈ W₀, hb = ZFSet.pair h β ∧
            ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab ms') a = ZFSet.pair lbl β' ∧
                ∃ P_a ∈ W₀,
                  (apply f_read a ⊆ codeBase (zfNat l) ∧
                   apply (apply h β') ms' ⊆ codeBase (zfNat l) ∧
                   P_a = pairInterCode W₀ l (apply f_read a) (apply (apply h β') ms')) ∧
                  ZFSet.pair t y ∈ P_a) ∨
             ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab ms') a = ZFSet.pair lbl β') ∧
                ZFSet.pair t y ∈ emptyCode W₀ l))) ∨
         ((¬ ∃ a ∈ apply D_tab ms', ZFSet.pair a j ∈ apply E_tab ms') ∧
            ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
        w = ZFSet.pair (consSeq j t) y)

/-- Named predicate matching `FanReadAllSeq.def_unionCode_eq`. -/
@[nolint unusedArguments]
private def IsUnionPred (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (l : ℕ)
    (u C : ZFSet.{u}) : Prop :=
  ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
    (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ y ∈ codeLabel (zfNat l),
        ZFSet.pair t y ∈ apply u j ∧ w = ZFSet.pair (consSeq j t) y)

/-- Named predicate for the code assigned to a single condition `q ∈ D_x`. -/
private def IsBodyPred (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (n k : ℕ)
    (f_read D_tab Y_tab E_tab β h m s q Cq : ZFSet.{u}) : Prop :=
  let l := n + k
  let pcb := powersetIn W₀ (codeBase (zfNat l))
  (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β ∧
    ∃ C₁ ∈ pcb, IsChildPred W₀ l f_read D_tab Y_tab E_tab
        (ZFSet.pair h β) (ZFSet.pair m (snocSeq s (zfNat 0))) C₁ ∧
    ∃ N₁ ∈ pcb, (C₁ ⊆ codeBase (zfNat l) ∧ N₁ = negCode C₁) ∧
    (apply f_read q ⊆ codeBase (zfNat l) ∧ N₁ ⊆ codeBase (zfNat l) ∧
      Cq = pairInterCode W₀ l (apply f_read q) N₁)) ∨
  (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β ∧
    ∃ u ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} pcb),
      ZFSet.IsFunc ZFSet.omega.{u} pcb u ∧
      (∀ j ∈ ZFSet.omega.{u}, IsChildPred W₀ l f_read D_tab Y_tab E_tab
        (ZFSet.pair h β) (ZFSet.pair m (snocSeq s j)) (apply u j)) ∧
      ∃ U₁ ∈ pcb, IsUnionPred W₀ l u U₁ ∧
      (apply f_read q ⊆ codeBase (zfNat l) ∧ U₁ ⊆ codeBase (zfNat l) ∧
        Cq = pairInterCode W₀ l (apply f_read q) U₁)) ∨
  (∃ i ∈ zfNat k, ∃ i' ∈ zfNat l, ZFSet.pair i i' ∈ shiftNat n k ∧
    ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply (apply Y_tab (ZFSet.pair m s)) q =
        ZFSet.pair (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) β ∧
      ∃ Cyl ∈ pcb,
        (∀ w ∈ W₀, w ∈ Cyl ↔
          w = ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b)))) ∧
        (apply f_read q ⊆ codeBase (zfNat l) ∧ Cyl ⊆ codeBase (zfNat l) ∧
          Cq = pairInterCode W₀ l (apply f_read q) Cyl)) ∨
  ((apply (apply Y_tab (ZFSet.pair m s)) q ≠ ZFSet.pair (zfNat 0) β ∧
    apply (apply Y_tab (ZFSet.pair m s)) q ≠ ZFSet.pair (zfNat 1) β ∧
    ¬ ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply (apply Y_tab (ZFSet.pair m s)) q =
        ZFSet.pair (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) β) ∧
   Cq = emptyCode W₀ l)

/-! ### 2. Existence, uniqueness, and evaluation of `IsBodyPred` -/

set_option linter.longDeclaration false in
private theorem body_exists_eval (hn : 0 < n) (_hk : 0 < k)
    {D_tab Y_tab E_tab β h m s q : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀) (hDm : D_tab ∈ W₀) (hYm : Y_tab ∈ W₀) (hEm : E_tab ∈ W₀)
    (hhm : h ∈ W₀) (hβm : β ∈ W₀) (hmm : m ∈ ZFSet.omega.{u})
    (hsm : s ∈ finSeqs ZFSet.omega.{u})
    (hf_sub : ∀ q' ∈ P.P, apply f_read q' ⊆ codeBase (zfNat (n + k)))
    (hf_ev : ∀ q' ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply f_read q') B)
    (hDP : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}), apply D_tab x ⊆ P.P)
    (hEj : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      IsInjection (apply D_tab x) ZFSet.omega.{u} (apply E_tab x))
    (hh_sub : ∀ β' ∈ β, ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      apply (apply h β') x ⊆ codeBase (zfNat (n + k)))
    (hh_ev : ∀ β' ∈ β, ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply (apply h β') x) B)
    (hq : q ∈ apply D_tab (ZFSet.pair m s)) :
    let l := n + k
    let pcb := powersetIn W₀ (codeBase (zfNat l))
    ∃ Cq ∈ pcb, IsBodyPred W₀ n k f_read D_tab Y_tab E_tab β h m s q Cq ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) Cq B) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], W₀ ⊆ W →
        ∀ z ∈ tuples W (cantorRealsIn W) (zfNat l),
          evalCodeOn W l Cq z ↔ evalCodeOn W l (apply f_read q) z ∧
            ((apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β ∧
                ¬ evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                    h β m (snocSeq s (zfNat 0))) z) ∨
             (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β ∧
                ∃ j ∈ ZFSet.omega.{u},
                  evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                    h β m (snocSeq s j)) z) ∨
             (∃ i < k, ∃ j b : ℕ,
                apply (apply Y_tab (ZFSet.pair m s)) q =
                  ZFSet.pair (ZFSet.pair (zfNat 2)
                    (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b)))) β ∧
                apply (apply z (zfNat (n + i))) (zfNat j) = zfNat b)) := by
  intro l pcb
  have hl_pos : 0 < l := Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hfs : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hcb : codeBase.{u} (zfNat l) ∈ W₀ := cbMem_as W₀ l
  have hpcb : pcb ∈ W₀ := powersetIn_mem hcb
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hec : emptyCode W₀ l ∈ W₀ := emptyCode_mem l
  have hmmW : m ∈ W₀ := TransitiveModel.trans hω hmm
  have hsmW : s ∈ W₀ := TransitiveModel.trans hfs hsm
  have hxK : ZFSet.pair m s ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) :=
    ZFSet.pair_mem_prod.mpr ⟨hmm, hsm⟩
  have hqP : q ∈ P.P := hDP _ hxK hq
  have hqm : q ∈ W₀ := TransitiveModel.trans (apply_mem hDm (pair_mem hmmW hsmW)) hq
  have hfm_q : apply f_read q ∈ W₀ := apply_mem hf_mem hqm
  have hfs_q : apply f_read q ⊆ codeBase (zfNat l) := hf_sub q hqP
  obtain ⟨Bq, -, hBq⟩ := hf_ev q hqP
  have hchild : ∀ j ∈ ZFSet.omega.{u},
      let s' := snocSeq s j
      let C := childCode W₀ l f_read D_tab Y_tab E_tab h β m s'
      C ∈ W₀ ∧ C ⊆ codeBase (zfNat l) ∧
        (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) C B) ∧
        IsChildPred W₀ l f_read D_tab Y_tab E_tab (ZFSet.pair h β) (ZFSet.pair m s') C := by
    intro j hj
    have hs'f : snocSeq s j ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hsm hj
    have hx'K : ZFSet.pair m (snocSeq s j) ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) :=
      ZFSet.pair_mem_prod.mpr ⟨hmm, hs'f⟩
    have hx'M : ZFSet.pair m (snocSeq s j) ∈ W₀ := pair_mem hmmW (TransitiveModel.trans hfs hs'f)
    have hspec := childCode_spec hl_pos hf_mem
      (fun q' hq' ↦ hf_sub q' (hDP _ hx'K hq'))
      (fun q' hq' ↦ hf_ev q' (hDP _ hx'K hq'))
      (apply_mem hDm hx'M) (apply_mem hYm hx'M) (apply_mem hEm hx'M)
      hhm hβm hmmW (TransitiveModel.trans hfs hs'f) (hEj _ hx'K)
      (fun β' hβ' ↦ hh_sub β' hβ' _ hx'K) (fun β' hβ' ↦ hh_ev β' hβ' _ hx'K)
    refine ⟨hspec.1, hspec.2.1, hspec.2.2.1, (childCode_eq_of_rel hl_pos hf_mem
      (fun q' hq' ↦ hf_sub q' (hDP _ hx'K hq'))
      (fun q' hq' ↦ hf_ev q' (hDP _ hx'K hq'))
      (apply_mem hDm hx'M) (apply_mem hYm hx'M) (apply_mem hEm hx'M)
      hhm hβm hmmW (TransitiveModel.trans hfs hs'f) (hEj _ hx'K)
      (fun β' hβ' ↦ hh_sub β' hβ' _ hx'K) (fun β' hβ' ↦ hh_ev β' hβ' _ hx'K) hspec.1).mpr rfl⟩
  by_cases h0 : apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β
  · obtain ⟨hC1m, hC1s, ⟨B1, -, hB1⟩, hC1p⟩ := hchild (zfNat 0) (zfNat_mem_omega 0)
    let C₁ := childCode W₀ l f_read D_tab Y_tab E_tab h β m (snocSeq s (zfNat 0))
    let N₁ := negCode C₁
    have hN1m : N₁ ∈ W₀ := negCode_mem hC1m
    have hN1ev : HasEval W₀ (cantorRealsIn W₀) (zfNat l) N₁
        (CaptureTraces.neg (tuples W₀ (cantorRealsIn W₀) (zfNat l)) B1) :=
      hasEval_negCode hcr hB1
    have hN1s : N₁ ⊆ codeBase (zfNat l) := hN1ev.1
    let Cq := pairInterCode W₀ l (apply f_read q) N₁
    have hCqm : Cq ∈ W₀ := pairInterCode_mem_cs l hfm_q hN1m
    have hCqs : Cq ⊆ codeBase (zfNat l) := (hasEval_pairInterCode hcr hfm_q hN1m hBq hN1ev).1
    refine ⟨Cq, (mem_powersetIn hcb).mpr ⟨hCqm, hCqs⟩,
      .inl ⟨h0, C₁, (mem_powersetIn hcb).mpr ⟨hC1m, hC1s⟩, hC1p,
        N₁, (mem_powersetIn hcb).mpr ⟨hN1m, hN1s⟩, ⟨hC1s, rfl⟩, hfs_q, hN1s, rfl⟩,
      hasEval_pairInterCode_cs l hfm_q hN1m hBq hN1ev,
      fun W _ hW₀W z hz ↦ ?_⟩
    rw [evalCodeOn_pairInterCode_sub hW₀W l hfm_q hN1m hBq hN1ev,
      evalCodeOn_negCode_sub hW₀W l hC1m hB1 hz]
    refine and_congr_right fun _ ↦ ⟨fun hn1 ↦ .inl ⟨h0, hn1⟩, fun hd ↦ ?_⟩
    rcases hd with ⟨-, hn1⟩ | ⟨h1, -⟩ | ⟨i, _, j, b, h2, -⟩
    · exact hn1
    · exact (zfNat0_ne_1 (ZFSet.pair_inj.mp (h0.symm.trans h1)).1).elim
    · exact (tag2_ne_0 (ZFSet.pair_inj.mp (h0.symm.trans h2)).1.symm).elim
  · by_cases h1 : apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β
    · have hdef_ch : Definable3 W₀ (IsChildPred W₀ l f_read D_tab Y_tab E_tab) :=
        def_childCode_rel (W₀ := W₀) hl_pos hf_mem hDm hYm hEm
      have hdef_uj : Definable2 W₀ fun j C ↦
          ∃ ms' ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
            ms' = ZFSet.pair m (snocSeq s j) ∧
            IsChildPred W₀ l f_read D_tab Y_tab E_tab (ZFSet.pair h β) ms' C := by
        have hsnoc : ∀ a ∈ W₀, ∀ b ∈ W₀, snocSeq a b ∈ W₀ :=
          fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem (V := W₀) ha hb
        have _ := prod_mem hω (finSeqs_mem_of_mem hω)
        have _ := pair_mem hhm hβm
        zfdef [hdef_ch, CaptureBorelStep.def_snocSeq, hsnoc]
      obtain ⟨u, hum, huf, hur⟩ := exists_selector_of_definable hω hpcb hdef_uj fun j hj ↦ by
        obtain ⟨hCm, hCs, -, hCp⟩ := hchild j hj
        exact ⟨_, (mem_powersetIn hcb).mpr ⟨hCm, hCs⟩, _,
          ZFSet.pair_mem_prod.mpr ⟨hmm, snocSeq_mem_finSeqs hsm hj⟩, rfl, hCp⟩
      have hu_eq : ∀ j ∈ ZFSet.omega.{u},
          apply u j = childCode W₀ l f_read D_tab Y_tab E_tab h β m (snocSeq s j) := by
        intro j hj
        obtain ⟨_, _, hms', hCp⟩ := hur j hj
        rw [hms'] at hCp
        have hs'f : snocSeq s j ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hsm hj
        have hx'K : ZFSet.pair m (snocSeq s j) ∈
            ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) :=
          ZFSet.pair_mem_prod.mpr ⟨hmm, hs'f⟩
        have hx'M : ZFSet.pair m (snocSeq s j) ∈ W₀ :=
          pair_mem hmmW (TransitiveModel.trans hfs hs'f)
        exact (childCode_eq_of_rel hl_pos hf_mem
          (fun q' hq' ↦ hf_sub q' (hDP _ hx'K hq'))
          (fun q' hq' ↦ hf_ev q' (hDP _ hx'K hq'))
          (apply_mem hDm hx'M) (apply_mem hYm hx'M) (apply_mem hEm hx'M)
          hhm hβm hmmW (TransitiveModel.trans hfs hs'f) (hEj _ hx'K)
          (fun β' hβ' ↦ hh_sub β' hβ' _ hx'K) (fun β' hβ' ↦ hh_ev β' hβ' _ hx'K)
          (apply_mem hum (TransitiveModel.trans hω hj))).mp hCp
      have hu_sub : ∀ j ∈ ZFSet.omega.{u}, apply u j ⊆ codeBase (zfNat l) := fun j hj ↦ by
        rw [hu_eq j hj]; exact (hchild j hj).2.1
      have hu_ev : ∀ j ∈ ZFSet.omega.{u}, ∃ B ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply u j) B := fun j hj ↦ by
        rw [hu_eq j hj]; exact (hchild j hj).2.2.1
      obtain ⟨hUm, hUs, ⟨BU, -, hBU⟩, hUiff⟩ := exists_eval_unionCode_of_sub hum hu_sub hu_ev
      let U₁ := unionCode l u
      let Cq := pairInterCode W₀ l (apply f_read q) U₁
      have hCqm : Cq ∈ W₀ := pairInterCode_mem_cs l hfm_q hUm
      have hCqs : Cq ⊆ codeBase (zfNat l) := (hasEval_pairInterCode hcr hfm_q hUm hBq hBU).1
      refine ⟨Cq, (mem_powersetIn hcb).mpr ⟨hCqm, hCqs⟩,
        .inr (.inl ⟨h1, u, (mem_powersetIn (prod_mem hω hpcb)).mpr ⟨hum, huf.1⟩, huf,
          fun j hj ↦ by rw [hu_eq j hj]; exact (hchild j hj).2.2.2,
          U₁, (mem_powersetIn hcb).mpr ⟨hUm, hUs⟩,
          fun w _ ↦ by unfold U₁ unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep],
          hfs_q, hUs, rfl⟩),
        hasEval_pairInterCode_cs l hfm_q hUm hBq hBU,
        fun W _ hW₀W z hz ↦ ?_⟩
      rw [evalCodeOn_pairInterCode_sub hW₀W l hfm_q hUm hBq hBU, hUiff W hW₀W z hz]
      refine and_congr_right fun _ ↦
        ⟨fun ⟨j, hj, he⟩ ↦ .inr (.inl ⟨h1, j, hj, by rwa [← hu_eq j hj]⟩), fun hd ↦ ?_⟩
      rcases hd with ⟨h0', -⟩ | ⟨-, j, hj, he⟩ | ⟨i, _, j, b, h2, -⟩
      · exact (h0 h0').elim
      · exact ⟨j, hj, by rwa [hu_eq j hj]⟩
      · exact (tag2_ne_1 (ZFSet.pair_inj.mp (h1.symm.trans h2)).1.symm).elim
    · by_cases h2 : ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          apply (apply Y_tab (ZFSet.pair m s)) q =
            ZFSet.pair (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) β
      · obtain ⟨i, hi, j, hj, b, hb, hYq⟩ := h2
        obtain ⟨im, rfl⟩ :=
          mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
        obtain ⟨jm, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨bm, rfl⟩ := mem_omega_iff.mp hb
        have him_lt : im < k := zfNat_mem_iff.mp hi
        let Cyl := cylCode.{u} (n + im) jm bm
        have hCylm : Cyl ∈ W₀ := cylCode_mem (n + im) jm bm
        have hCylev := hasEval_cylCode (V := W₀) hcr (Nat.add_lt_add_left him_lt n) jm bm
        have hCyls : Cyl ⊆ codeBase (zfNat l) := hCylev.1
        let Cq := pairInterCode W₀ l (apply f_read q) Cyl
        have hCqm : Cq ∈ W₀ := pairInterCode_mem_cs l hfm_q hCylm
        have hCqs : Cq ⊆ codeBase (zfNat l) := (hasEval_pairInterCode hcr hfm_q hCylm hBq hCylev).1
        refine ⟨Cq, (mem_powersetIn hcb).mpr ⟨hCqm, hCqs⟩,
          .inr (.inr (.inl ⟨zfNat im, hi, zfNat (n + im), zfNat_mem_iff.mpr (by omega),
            mem_shiftNat.mpr ⟨im, him_lt, rfl, rfl⟩,
            zfNat jm, hj, zfNat bm, hb, hYq,
            Cyl, (mem_powersetIn hcb).mpr ⟨hCylm, hCyls⟩,
            fun w _ ↦ ZFSet.mem_singleton, hfs_q, hCyls, rfl⟩)),
          hasEval_pairInterCode_cs l hfm_q hCylm hBq hCylev,
          fun W _ hW₀W z hz ↦ ?_⟩
        rw [evalCodeOn_pairInterCode_sub hW₀W l hfm_q hCylm hBq hCylev,
          evalCodeOn_cylCode (Nat.add_lt_add_left him_lt n) jm bm hz]
        refine and_congr_right fun _ ↦
          ⟨fun hcz ↦ .inr (.inr ⟨im, him_lt, jm, bm, hYq, hcz⟩), fun hd ↦ ?_⟩
        rcases hd with ⟨h0', -⟩ | ⟨h1', -⟩ | ⟨im', _, jm', bm', hYq', hcz⟩
        · exact (h0 h0').elim
        · exact (h1 h1').elim
        · have hp1 := (ZFSet.pair_inj.mp (hYq'.symm.trans hYq)).1
          have hp2 := (ZFSet.pair_inj.mp hp1).2
          have hp3 := ZFSet.pair_inj.mp hp2
          have hp4 := ZFSet.pair_inj.mp hp3.2
          have := zfNat_injective hp3.1; subst this
          have := zfNat_injective hp4.1; subst this
          have := zfNat_injective hp4.2; subst this
          exact hcz
      · refine ⟨emptyCode W₀ l,
          (mem_powersetIn hcb).mpr ⟨hec, (hasEval_emptyCode hcr hl_pos).1⟩,
          .inr (.inr (.inr ⟨⟨h0, h1, h2⟩, rfl⟩)),
          ⟨∅, empty_mem W₀, hasEval_emptyCode hcr hl_pos⟩,
          fun W _ hW₀W z hz ↦ ?_⟩
        rw [emptyCode_eq_of_sub_as hW₀W l hl_pos]
        refine ⟨fun he ↦ (evalCodeOn_emptyCode hl_pos he).elim, fun ⟨_, hd⟩ ↦ ?_⟩
        rcases hd with ⟨h0', -⟩ | ⟨h1', -⟩ | ⟨im, him, jm, bm, hYq, -⟩
        · exact (h0 h0').elim
        · exact (h1 h1').elim
        · exact (h2 ⟨zfNat im, zfNat_mem_iff.mpr him, zfNat jm, zfNat_mem_omega jm,
            zfNat bm, zfNat_mem_omega bm, hYq⟩).elim

set_option linter.longDeclaration false in
private theorem body_unique (hn : 0 < n) (_hk : 0 < k)
    {D_tab Y_tab E_tab β h m s q C₁ C₂ : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀) (hDm : D_tab ∈ W₀) (hYm : Y_tab ∈ W₀) (hEm : E_tab ∈ W₀)
    (hhm : h ∈ W₀) (hβm : β ∈ W₀) (hmm : m ∈ ZFSet.omega.{u})
    (hsm : s ∈ finSeqs ZFSet.omega.{u})
    (hf_sub : ∀ q' ∈ P.P, apply f_read q' ⊆ codeBase (zfNat (n + k)))
    (hf_ev : ∀ q' ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply f_read q') B)
    (hDP : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}), apply D_tab x ⊆ P.P)
    (hEj : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      IsInjection (apply D_tab x) ZFSet.omega.{u} (apply E_tab x))
    (hh_sub : ∀ β' ∈ β, ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      apply (apply h β') x ⊆ codeBase (zfNat (n + k)))
    (hh_ev : ∀ β' ∈ β, ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply (apply h β') x) B)
    (_hC1m : C₁ ∈ W₀) (_hC2m : C₂ ∈ W₀)
    (h1 : IsBodyPred W₀ n k f_read D_tab Y_tab E_tab β h m s q C₁)
    (h2 : IsBodyPred W₀ n k f_read D_tab Y_tab E_tab β h m s q C₂) :
    C₁ = C₂ := by
  have hl_pos : 0 < n + k := Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hfs : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hcb : codeBase.{u} (zfNat (n + k)) ∈ W₀ := cbMem_as W₀ (n + k)
  have hmmW : m ∈ W₀ := TransitiveModel.trans hω hmm
  have hch_eq : ∀ j ∈ ZFSet.omega.{u}, ∀ C ∈ W₀,
      IsChildPred W₀ (n + k) f_read D_tab Y_tab E_tab
        (ZFSet.pair h β) (ZFSet.pair m (snocSeq s j)) C →
      C = childCode W₀ (n + k) f_read D_tab Y_tab E_tab h β m (snocSeq s j) := by
    intro j hj C hCm hCp
    have hs'f : snocSeq s j ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hsm hj
    have hx'K : ZFSet.pair m (snocSeq s j) ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) :=
      ZFSet.pair_mem_prod.mpr ⟨hmm, hs'f⟩
    have hx'M : ZFSet.pair m (snocSeq s j) ∈ W₀ := pair_mem hmmW (TransitiveModel.trans hfs hs'f)
    exact (childCode_eq_of_rel hl_pos hf_mem
      (fun q' hq' ↦ hf_sub q' (hDP _ hx'K hq'))
      (fun q' hq' ↦ hf_ev q' (hDP _ hx'K hq'))
      (apply_mem hDm hx'M) (apply_mem hYm hx'M) (apply_mem hEm hx'M)
      hhm hβm hmmW (TransitiveModel.trans hfs hs'f) (hEj _ hx'K)
      (fun β' hβ' ↦ hh_sub β' hβ' _ hx'K) (fun β' hβ' ↦ hh_ev β' hβ' _ hx'K) hCm).mp hCp
  rcases h1 with ⟨ha0, A₁, hA1p, hA1c, N₁, _, ⟨_, hN1e⟩, _, _, hC1e⟩ |
      ⟨ha1, u₁, hu1p, hu1f, hu1c, U₁, hU1p, hU1u, _, _, hC1e⟩ |
      ⟨i₁, hi₁, i'₁, _, hs₁, j₁, hj₁, b₁, hb₁, ha2, Cyl₁, hCyl1p, hCyl1e, _, _, hC1e⟩ |
      ⟨⟨hn0, hn1, hn2⟩, hC1e⟩ <;>
  rcases h2 with ⟨hb0, A₂, hA2p, hA2c, N₂, _, ⟨_, hN2e⟩, _, _, hC2e⟩ |
      ⟨hb1, u₂, hu2p, hu2f, hu2c, U₂, hU2p, hU2u, _, _, hC2e⟩ |
      ⟨i₂, hi₂, i'₂, _, hs₂, j₂, hj₂, b₂, hb₂, hb2, Cyl₂, hCyl2p, hCyl2e, _, _, hC2e⟩ |
      ⟨⟨hn0', hn1', hn2'⟩, hC2e⟩
  · have hA := (hch_eq _ (zfNat_mem_omega 0) A₁ ((mem_powersetIn hcb).mp hA1p).1 hA1c).trans
      (hch_eq _ (zfNat_mem_omega 0) A₂ ((mem_powersetIn hcb).mp hA2p).1 hA2c).symm
    rw [hC1e, hC2e, hN1e, hN2e, hA]
  · exact (zfNat0_ne_1 (ZFSet.pair_inj.mp (ha0.symm.trans hb1)).1).elim
  · exact (tag2_ne_0 (ZFSet.pair_inj.mp (ha0.symm.trans hb2)).1.symm).elim
  · exact (hn0' ha0).elim
  · exact (zfNat0_ne_1 (ZFSet.pair_inj.mp (hb0.symm.trans ha1)).1).elim
  · have hu_eq : u₁ = u₂ := func_ext hu1f hu2f fun j hj ↦
      (hch_eq j hj _ (apply_mem ((mem_powersetIn (prod_mem hω (powersetIn_mem hcb))).mp hu1p).1
          (TransitiveModel.trans hω hj)) (hu1c j hj)).trans
        (hch_eq j hj _ (apply_mem ((mem_powersetIn (prod_mem hω (powersetIn_mem hcb))).mp hu2p).1
          (TransitiveModel.trans hω hj)) (hu2c j hj)).symm
    have hU1e := unionCode_eq_of_pred (n + k)
      ((mem_powersetIn (prod_mem hω (powersetIn_mem hcb))).mp hu1p).1
      ((mem_powersetIn hcb).mp hU1p).1 hU1u
    have hU2e := unionCode_eq_of_pred (n + k)
      ((mem_powersetIn (prod_mem hω (powersetIn_mem hcb))).mp hu2p).1
      ((mem_powersetIn hcb).mp hU2p).1 hU2u
    rw [hC1e, hC2e, hU1e, hU2e, hu_eq]
  · exact (tag2_ne_1 (ZFSet.pair_inj.mp (ha1.symm.trans hb2)).1.symm).elim
  · exact (hn1' ha1).elim
  · exact (tag2_ne_0 (ZFSet.pair_inj.mp (ha2.symm.trans hb0)).1).elim
  · exact (tag2_ne_1 (ZFSet.pair_inj.mp (ha2.symm.trans hb1)).1).elim
  · have hp := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ha2.symm.trans hb2)).1
    have hp2 := ZFSet.pair_inj.mp hp.2
    have hp3 := ZFSet.pair_inj.mp hp2.2
    have hi_e := hp2.1; subst hi_e
    have hj_e := hp3.1; subst hj_e
    have hb_e := hp3.2; subst hb_e
    have hi' := pair_mem_shiftNat_unique hs₁ hs₂
    subst hi'
    have hCyl : Cyl₁ = Cyl₂ := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀
      · exact (hCyl1e w hw).trans (hCyl2e w hw).symm
      · exact ⟨fun h1' ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcb).mp hCyl1p).1 h1')).elim,
          fun h2' ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcb).mp hCyl2p).1 h2')).elim⟩
    rw [hC1e, hC2e, hCyl]
  · exact (hn2' ⟨i₁, hi₁, j₁, hj₁, b₁, hb₁, ha2⟩).elim
  · exact (hn0 hb0).elim
  · exact (hn1 hb1).elim
  · exact (hn2 ⟨i₂, hi₂, j₂, hj₂, b₂, hb₂, hb2⟩).elim
  · rw [hC1e, hC2e]

/-! ### 3. Transfinite recursion assembling the `W₀` code table `H` -/

/-- Bundled ternary relation wrapper around `IsBodyPred`. -/
private def IsBodyRel (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (n k : ℕ)
    (f_read D_tab Y_tab E_tab hbx q Cq : ZFSet.{u}) : Prop :=
  ∃ h ∈ W₀, ∃ β ∈ W₀, ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
    hbx = ZFSet.pair (ZFSet.pair h β) (ZFSet.pair m s) ∧
    IsBodyPred W₀ n k f_read D_tab Y_tab E_tab β h m s q Cq

/-- Named predicate for the `bigUnionCode` formula over `(D_tab x, E_tab x, gf)`. -/
private def IsNodeCode (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (l : ℕ)
    (D_tab E_tab x gf C : ZFSet.{u}) : Prop :=
  ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
    (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ y ∈ codeLabel (zfNat l),
        ((∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x ∧ ZFSet.pair t y ∈ apply gf a) ∨
         ((¬ ∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x) ∧
          ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
        w = ZFSet.pair (consSeq j t) y)

set_option linter.longDeclaration false in
/-- Helper: definability of `IsNodeCode` in `W₀`. -/
private theorem def_nodeCode (l : ℕ) {D_tab E_tab : ZFSet.{u}}
    (hDm : D_tab ∈ W₀) (hEm : E_tab ∈ W₀) :
    Definable3 W₀ (IsNodeCode W₀ l D_tab E_tab) := by
  have _ := cbMem_as W₀ l
  have _ := codeLabel_mem_as W₀ l
  have _ := finSeqs_mem_of_mem (M := W₀) omega_mem
  have _ := empty_mem W₀
  have _ := omega_mem (M := W₀)
  have _ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
  have _ := emptyCode_mem (V := W₀) l
  have hcs : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
  unfold IsNodeCode
  zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs]

set_option linter.longDeclaration false in
/-- Helper: definability of `IsBodyRel` in `W₀`. -/
private theorem def_bodyRel (hn : 0 < n)
    {D_tab Y_tab E_tab : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀) (hDm : D_tab ∈ W₀) (hYm : Y_tab ∈ W₀) (hEm : E_tab ∈ W₀) :
    Definable3 W₀ (IsBodyRel W₀ n k f_read D_tab Y_tab E_tab) := by
  have hl_pos : 0 < n + k := Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have _ := finSeqs_mem_of_mem hω
  have hcb : codeBase.{u} (zfNat (n + k)) ∈ W₀ := cbMem_as W₀ (n + k)
  have hpcb : powersetIn W₀ (codeBase (zfNat (n + k))) ∈ W₀ := powersetIn_mem hcb
  have _ := powersetIn_mem (prod_mem hω hpcb)
  have _ := emptyCode_mem (V := W₀) (n + k)
  have _ := codeLabel_mem_as W₀ (n + k)
  have _ := shiftNat_mem W₀ n k
  have _ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have _ := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have _ := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have _ := TransitiveModel.trans hω (zfNat_mem_omega k)
  have _ := TransitiveModel.trans hω (zfNat_mem_omega (n + k))
  have _ := empty_mem W₀
  have hsnoc : ∀ a ∈ W₀, ∀ b ∈ W₀, snocSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem (V := W₀) ha hb
  have hpair_mem : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
  have hdef_neg := def_negCode_sub (V := W₀) (n + k)
  have hdef_pi := def_pairInterCode_sub (V := W₀) (n + k)
  have hdef_uc : Definable2 W₀ (IsUnionPred W₀ (n + k)) := def_unionCode_eq (W₀ := W₀) (n + k)
  have hdef_ch : Definable3 W₀ (IsChildPred W₀ (n + k) f_read D_tab Y_tab E_tab) :=
    def_childCode_rel (W₀ := W₀) hl_pos hf_mem hDm hYm hEm
  unfold IsBodyRel IsBodyPred
  zfdef [def_app, app_mem, hdef_neg, hdef_pi, hdef_uc, hdef_ch,
    def_isFunc_rr hω hpcb, CaptureBorelStep.def_snocSeq, hsnoc, hpair_mem]

set_option linter.longDeclaration false in
/-- Helper: builds the `W₀`-internal recursion table `H` along `aleph1In M.carrier`. -/
theorem exists_read_code_rec (hn : 0 < n) (hk : 0 < k)
    {D_tab Y_tab E_tab : ZFSet.{u}}
    (hMW₀ : M.carrier ⊆ W₀)
    (hα_m : aleph1In M.carrier ∈ W₀) (hα_ord : (aleph1In M.carrier).IsOrdinal)
    (hf_mem : f_read ∈ W₀) (hDm : D_tab ∈ W₀) (hYm : Y_tab ∈ W₀) (hEm : E_tab ∈ W₀)
    (hf_sub : ∀ q ∈ P.P, apply f_read q ⊆ codeBase (zfNat (n + k)))
    (hf_ev : ∀ q ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply f_read q) B)
    (hDP : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}), apply D_tab x ⊆ P.P)
    (hEj : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
      IsInjection (apply D_tab x) ZFSet.omega.{u} (apply E_tab x)) :
    let l := n + k
    let K := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
    let pcb := powersetIn W₀ (codeBase (zfNat l))
    ∃ H ∈ W₀, ZFSet.IsFunc (aleph1In M.carrier) (powersetIn W₀ (ZFSet.prod K pcb)) H ∧
      (∀ β ∈ aleph1In M.carrier, ZFSet.IsFunc K pcb (apply H β)) ∧
      (∀ β ∈ aleph1In M.carrier, ∀ x ∈ K, ∃ B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply (apply H β) x) B) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], W₀ ⊆ W →
        ∀ β ∈ aleph1In M.carrier, ∀ m ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
        ∀ z ∈ tuples W (cantorRealsIn W) (zfNat l),
          evalCodeOn W l (apply (apply H β) (ZFSet.pair m s)) z ↔
            ∃ q ∈ apply D_tab (ZFSet.pair m s), evalCodeOn W l (apply f_read q) z ∧
              ((apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β ∧
                  ¬ evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s (zfNat 0))) z) ∨
               (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β ∧
                  ∃ j ∈ ZFSet.omega.{u},
                    evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s j)) z) ∨
               (∃ i < k, ∃ j b : ℕ,
                  apply (apply Y_tab (ZFSet.pair m s)) q =
                    ZFSet.pair (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b)))) β ∧
                  apply (apply z (zfNat (n + i))) (zfNat j) = zfNat b)) := by
  intro l K pcb
  have hl_pos : 0 < l := Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hfs : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω
  have hKm : K ∈ W₀ := prod_mem hω hfs
  have hcb : codeBase.{u} (zfNat l) ∈ W₀ := cbMem_as W₀ l
  have hpcb : pcb ∈ W₀ := powersetIn_mem hcb
  have hcod : powersetIn W₀ (ZFSet.prod K pcb) ∈ W₀ := powersetIn_mem (prod_mem hKm hpcb)
  have hPW₀ : P.P ∈ W₀ := hMW₀ P.P_mem
  have hPpcb : powersetIn W₀ (ZFSet.prod P.P pcb) ∈ W₀ := powersetIn_mem (prod_mem hPW₀ hpcb)
  have hupcb : powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} pcb) ∈ W₀ :=
    powersetIn_mem (prod_mem hω hpcb)
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hec : emptyCode W₀ l ∈ W₀ := emptyCode_mem l
  have hcl : codeLabel (zfNat.{u} l) ∈ W₀ := codeLabel_mem_as W₀ l
  have hsnm : shiftNat.{u} n k ∈ W₀ := shiftNat_mem W₀ n k
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hkm : zfNat.{u} k ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega k)
  have hlm : zfNat.{u} l ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega l)
  have hem : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
  have hcs : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
  have hsnoc : ∀ a ∈ W₀, ∀ b ∈ W₀, snocSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem (V := W₀) ha hb
  have hdef_neg := def_negCode_sub (V := W₀) l
  have hdef_pi := def_pairInterCode_sub (V := W₀) l
  have hdef_uc : Definable2 W₀ (IsUnionPred W₀ l) := def_unionCode_eq (W₀ := W₀) l
  have hdef_ch : Definable3 W₀ (IsChildPred W₀ l f_read D_tab Y_tab E_tab) :=
    def_childCode_rel (W₀ := W₀) hl_pos hf_mem hDm hYm hEm
  have hdef_body : Definable3 W₀ (IsBodyRel W₀ n k f_read D_tab Y_tab E_tab) :=
    def_bodyRel hn hf_mem hDm hYm hEm
  have hdef_nc : Definable3 W₀ (IsNodeCode W₀ l D_tab E_tab) :=
    def_nodeCode l hDm hEm
  have hdef_step : Definable3 W₀ fun β h g ↦
      ZFSet.IsFunc K pcb g ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
        ∃ gf ∈ powersetIn W₀ (ZFSet.prod P.P pcb),
          ZFSet.IsFunc (apply D_tab (ZFSet.pair m s)) pcb gf ∧
          (∀ q ∈ apply D_tab (ZFSet.pair m s),
            ∃ Cq ∈ pcb, ZFSet.pair q Cq ∈ gf ∧
              ∃ hbx ∈ W₀, hbx = ZFSet.pair (ZFSet.pair h β) (ZFSet.pair m s) ∧
                IsBodyRel W₀ n k f_read D_tab Y_tab E_tab hbx q Cq) ∧
          IsNodeCode W₀ l D_tab E_tab (ZFSet.pair m s) gf (apply g (ZFSet.pair m s)) := by
    zfdef [def_app, app_mem, def_isFunc_rr hKm hpcb, def_isFunc_var_rr hpcb, hdef_nc, hdef_body]
  have h0_cod : (∅ : ZFSet.{u}) ∈ powersetIn W₀ (ZFSet.prod K pcb) :=
    (mem_powersetIn (prod_mem hKm hpcb)).mpr ⟨hem, ZFSet.empty_subset _⟩
  obtain ⟨H, hHm, hHf, hHr⟩ := exists_recursion_of_definable hα_m hα_ord hcod h0_cod hdef_step
  have hmain : ∀ β ∈ aleph1In M.carrier,
      ZFSet.IsFunc K pcb (apply H β) ∧
      (∀ x ∈ K, ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply (apply H β) x) B) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], W₀ ⊆ W →
        ∀ m ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
        ∀ z ∈ tuples W (cantorRealsIn W) (zfNat l),
          evalCodeOn W l (apply (apply H β) (ZFSet.pair m s)) z ↔
            ∃ q ∈ apply D_tab (ZFSet.pair m s), evalCodeOn W l (apply f_read q) z ∧
              ((apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β ∧
                  ¬ evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s (zfNat 0))) z) ∨
               (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β ∧
                  ∃ j ∈ ZFSet.omega.{u},
                    evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s j)) z) ∨
               (∃ i < k, ∃ j b : ℕ,
                  apply (apply Y_tab (ZFSet.pair m s)) q =
                    ZFSet.pair (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b)))) β ∧
                  apply (apply z (zfNat (n + i))) (zfNat j) = zfNat b)) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ
      have hβm : β ∈ W₀ := TransitiveModel.trans hα_m hβ
      have hrm : restrict H β ∈ W₀ := restrict_mem hHm hβm
      have h_sub_prev : ∀ β' ∈ β, ∀ x ∈ K,
          apply (apply (restrict H β) β') x ⊆ codeBase (zfNat l) := fun β' hβ' x hx ↦ by
        have hβ'a := hα_ord.isTransitive β hβ hβ'
        rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
        exact ((mem_powersetIn hcb).mp (apply_mem_codomain (ih β' hβ' hβ'a).1 hx)).2
      have h_ev_prev : ∀ β' ∈ β, ∀ x ∈ K, ∃ B ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply (apply (restrict H β) β') x) B :=
        fun β' hβ' x hx ↦ by
          have hβ'a := hα_ord.isTransitive β hβ hβ'
          rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
          exact (ih β' hβ' hβ'a).2.1 x hx
      -- Construct the witness `g₀` at stage `β`.
      have hdef_gf_rel : Definable2 W₀ fun x gf ↦
          ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u}, x = ZFSet.pair m s ∧
            ZFSet.IsFunc (apply D_tab x) pcb gf ∧
            (∀ q ∈ apply D_tab x, ∃ Cq ∈ pcb, ZFSet.pair q Cq ∈ gf ∧
              ∃ hbx ∈ W₀, hbx = ZFSet.pair (ZFSet.pair (restrict H β) β) x ∧
                IsBodyRel W₀ n k f_read D_tab Y_tab E_tab hbx q Cq) := by
        have hpair_mem : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
        zfdef [def_app, app_mem, def_isFunc_var_rr hpcb, hdef_body, hpair_mem]
      have hgf_ex : ∀ x ∈ K, ∃ gf ∈ powersetIn W₀ (ZFSet.prod P.P pcb),
          ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u}, x = ZFSet.pair m s ∧
            ZFSet.IsFunc (apply D_tab x) pcb gf ∧
            (∀ q ∈ apply D_tab x, ∃ Cq ∈ pcb, ZFSet.pair q Cq ∈ gf ∧
              IsBodyPred W₀ n k f_read D_tab Y_tab E_tab β (restrict H β) m s q Cq) := by
        intro x hx
        obtain ⟨m, hm, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
        have hdef_q : Definable2 W₀ fun q Cq ↦
            ∃ hbx ∈ W₀, hbx = ZFSet.pair (ZFSet.pair (restrict H β) β) (ZFSet.pair m s) ∧
              IsBodyRel W₀ n k f_read D_tab Y_tab E_tab hbx q Cq := by
          have _ := pair_mem (pair_mem hrm hβm) (pair_mem (TransitiveModel.trans hω hm)
            (TransitiveModel.trans hfs hs))
          zfdef [hdef_body]
        have hDm_x : apply D_tab (ZFSet.pair m s) ∈ W₀ :=
          apply_mem hDm (TransitiveModel.trans hKm hx)
        obtain ⟨gf, hgfm, hgff, hgfr⟩ := exists_selector_of_definable hDm_x hpcb hdef_q
          fun q hq ↦ by
            obtain ⟨Cq, hCqp, hCqb, -⟩ := body_exists_eval hn hk hf_mem hDm hYm hEm hrm hβm hm hs
              hf_sub hf_ev hDP hEj h_sub_prev h_ev_prev hq
            exact ⟨Cq, hCqp, _, pair_mem (pair_mem hrm hβm)
              (pair_mem (TransitiveModel.trans hω hm) (TransitiveModel.trans hfs hs)), rfl,
              restrict H β, hrm, β, hβm, m, hm, s, hs, rfl, hCqb⟩
        have hgf_sub : gf ⊆ ZFSet.prod P.P pcb := fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hDP _ hx ha, hb⟩
        refine ⟨gf, (mem_powersetIn (prod_mem hPW₀ hpcb)).mpr ⟨hgfm, hgf_sub⟩,
          m, hm, s, hs, rfl, hgff, fun q hq ↦ ?_⟩
        obtain ⟨_, _, hbx, h', _, β', _, m', _, s', _, hbx2, hCqb⟩ := hgfr q hq
        have hp := ZFSet.pair_inj.mp (hbx.symm.trans hbx2)
        have hp1 := ZFSet.pair_inj.mp hp.1
        have hp2 := ZFSet.pair_inj.mp hp.2
        rw [← hp1.1, ← hp1.2, ← hp2.1, ← hp2.2] at hCqb
        exact ⟨apply gf q, apply_mem_codomain hgff hq,
          pair_apply_mem (isFunction_of_isFunc hgff) ((dom_eq_of_isFunc hgff).symm ▸ hq), hCqb⟩
      have hdef_g0 : Definable2 W₀ fun x C ↦
          ∃ gf ∈ powersetIn W₀ (ZFSet.prod P.P pcb),
            (∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u}, x = ZFSet.pair m s ∧
              ZFSet.IsFunc (apply D_tab x) pcb gf ∧
              (∀ q ∈ apply D_tab x, ∃ Cq ∈ pcb, ZFSet.pair q Cq ∈ gf ∧
                ∃ hbx ∈ W₀, hbx = ZFSet.pair (ZFSet.pair (restrict H β) β) x ∧
                  IsBodyRel W₀ n k f_read D_tab Y_tab E_tab hbx q Cq)) ∧
            IsNodeCode W₀ l D_tab E_tab x gf C := by
        zfdef [hdef_gf_rel, hdef_nc]
      obtain ⟨g₀, hg₀m, hg₀f, hg₀r⟩ := exists_selector_of_definable hKm hpcb hdef_g0
        fun x hx ↦ by
          obtain ⟨gf, hgfp, m, hm, s, hs, hx_eq, hgff, hgfr⟩ := hgf_ex x hx
          have hgfm : gf ∈ W₀ := ((mem_powersetIn (prod_mem hPW₀ hpcb)).mp hgfp).1
          have hDm_x : apply D_tab x ∈ W₀ := apply_mem hDm (TransitiveModel.trans hKm hx)
          have hEm_x : apply E_tab x ∈ W₀ := apply_mem hEm (TransitiveModel.trans hKm hx)
          have hg_ev : ∀ q ∈ apply D_tab x,
              ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply gf q) B := fun q hq ↦ by
            obtain ⟨Cq, hCqp, hqC, hCqb⟩ := hgfr q hq
            have happ : apply gf q = Cq := apply_eq_of_mem (isFunction_of_isFunc hgff) hqC
            rw [happ]
            obtain ⟨Cq', hCq'p, hCq'b, hCq'ev, -⟩ := body_exists_eval hn hk hf_mem hDm hYm hEm
              hrm hβm hm hs hf_sub hf_ev hDP hEj h_sub_prev h_ev_prev (hx_eq ▸ hq)
            rw [body_unique hn hk hf_mem hDm hYm hEm hrm hβm hm hs hf_sub hf_ev hDP hEj
              h_sub_prev h_ev_prev ((mem_powersetIn hcb).mp hCqp).1
              ((mem_powersetIn hcb).mp hCq'p).1 hCqb hCq'b]
            exact hCq'ev
          obtain ⟨hBm, hBs, -, -⟩ :=
            bigUnionCode_spec l hl_pos hDm_x hEm_x hgfm (hEj x hx) hgff hg_ev
          refine ⟨bigUnionCode W₀ l (apply D_tab x) (apply E_tab x) gf,
            (mem_powersetIn hcb).mpr ⟨hBm, hBs⟩, gf, hgfp,
            ⟨m, hm, s, hs, hx_eq, hgff, fun q hq ↦ by
              obtain ⟨Cq, hCqp, hqC, hCqb⟩ := hgfr q hq
              exact ⟨Cq, hCqp, hqC, _, pair_mem (pair_mem hrm hβm)
                (TransitiveModel.trans hKm hx), rfl, restrict H β, hrm, β, hβm, m, hm, s, hs,
                by rw [hx_eq], hCqb⟩⟩,
            fun w _ ↦ mem_bigUnionCode_iff l hl_pos hDm_x hEm_x hgfm (hEj x hx) hgff w⟩
      have hsat := hHr β hβ ⟨g₀, (mem_powersetIn (prod_mem hKm hpcb)).mpr ⟨hg₀m, hg₀f.1⟩,
        hg₀f, fun m hm s hs ↦ by
          have hxK : ZFSet.pair m s ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩
          obtain ⟨gf, hgfp, ⟨_, _, _, _, _, hgff, hgfr⟩, hnc⟩ := hg₀r _ hxK
          exact ⟨gf, hgfp, hgff, hgfr, hnc⟩⟩
      refine ⟨hsat.1, fun x hx ↦ ?_, fun W _ hW₀W m hm s hs z hz ↦ ?_⟩
      · obtain ⟨m, hm, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨gf, hgfp, hgff, hgfr, hpred⟩ := hsat.2 m hm s hs
        have hgfm : gf ∈ W₀ := ((mem_powersetIn (prod_mem hPW₀ hpcb)).mp hgfp).1
        have hDm_x : apply D_tab (ZFSet.pair m s) ∈ W₀ :=
          apply_mem hDm (TransitiveModel.trans hKm hx)
        have hEm_x : apply E_tab (ZFSet.pair m s) ∈ W₀ :=
          apply_mem hEm (TransitiveModel.trans hKm hx)
        have hg_ev : ∀ q ∈ apply D_tab (ZFSet.pair m s),
            ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply gf q) B := fun q hq ↦ by
          obtain ⟨Cq, hCqp, hqC, _, _, hbx, _, _, _, _, _, _, _, _, hbx2, hCqb⟩ := hgfr q hq
          have hp := ZFSet.pair_inj.mp (hbx.symm.trans hbx2)
          have hp1 := ZFSet.pair_inj.mp hp.1
          have hp2 := ZFSet.pair_inj.mp hp.2
          rw [← hp1.1, ← hp1.2, ← hp2.1, ← hp2.2] at hCqb
          rw [apply_eq_of_mem (isFunction_of_isFunc hgff) hqC]
          obtain ⟨Cq', hCq'p, hCq'b, hCq'ev, -⟩ := body_exists_eval hn hk hf_mem hDm hYm hEm
            hrm hβm hm hs hf_sub hf_ev hDP hEj h_sub_prev h_ev_prev hq
          rw [body_unique hn hk hf_mem hDm hYm hEm hrm hβm hm hs hf_sub hf_ev hDP hEj
            h_sub_prev h_ev_prev ((mem_powersetIn hcb).mp hCqp).1
            ((mem_powersetIn hcb).mp hCq'p).1 hCqb hCq'b]
          exact hCq'ev
        obtain ⟨hBm, -, hBev, -⟩ :=
          bigUnionCode_spec l hl_pos hDm_x hEm_x hgfm (hEj _ hx) hgff hg_ev
        have heq : apply (apply H β) (ZFSet.pair m s) =
            bigUnionCode W₀ l (apply D_tab (ZFSet.pair m s)) (apply E_tab (ZFSet.pair m s)) gf :=
          ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ W₀
            · exact (hpred w hw).trans
                (mem_bigUnionCode_iff l hl_pos hDm_x hEm_x hgfm (hEj _ hx) hgff w).symm
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans
                  (apply_mem (apply_mem hHm hβm) (TransitiveModel.trans hKm hx)) h1)).elim,
                fun h1 ↦ (hw (TransitiveModel.trans hBm h1)).elim⟩
        rw [heq]; exact hBev
      · have hxK : ZFSet.pair m s ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩
        obtain ⟨gf, hgfp, hgff, hgfr, hpred⟩ := hsat.2 m hm s hs
        have hgfm : gf ∈ W₀ := ((mem_powersetIn (prod_mem hPW₀ hpcb)).mp hgfp).1
        have hDm_x : apply D_tab (ZFSet.pair m s) ∈ W₀ :=
          apply_mem hDm (TransitiveModel.trans hKm hxK)
        have hEm_x : apply E_tab (ZFSet.pair m s) ∈ W₀ :=
          apply_mem hEm (TransitiveModel.trans hKm hxK)
        have hg_spec : ∀ q ∈ apply D_tab (ZFSet.pair m s),
            (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply gf q) B) ∧
            (evalCodeOn W l (apply gf q) z ↔ evalCodeOn W l (apply f_read q) z ∧
              ((apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 0) β ∧
                  ¬ evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s (zfNat 0))) z) ∨
               (apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair (zfNat 1) β ∧
                  ∃ j ∈ ZFSet.omega.{u},
                    evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab
                      (restrict H β) β m (snocSeq s j)) z) ∨
               (∃ i < k, ∃ j b : ℕ,
                  apply (apply Y_tab (ZFSet.pair m s)) q =
                    ZFSet.pair (ZFSet.pair (zfNat 2)
                      (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b)))) β ∧
                  apply (apply z (zfNat (n + i))) (zfNat j) = zfNat b))) := fun q hq ↦ by
          obtain ⟨Cq, hCqp, hqC, _, _, hbx, _, _, _, _, _, _, _, _, hbx2, hCqb⟩ := hgfr q hq
          have hp := ZFSet.pair_inj.mp (hbx.symm.trans hbx2)
          have hp1 := ZFSet.pair_inj.mp hp.1
          have hp2 := ZFSet.pair_inj.mp hp.2
          rw [← hp1.1, ← hp1.2, ← hp2.1, ← hp2.2] at hCqb
          rw [apply_eq_of_mem (isFunction_of_isFunc hgff) hqC]
          obtain ⟨Cq', hCq'p, hCq'b, hCq'ev, hCq'iff⟩ := body_exists_eval hn hk hf_mem hDm hYm hEm
            hrm hβm hm hs hf_sub hf_ev hDP hEj h_sub_prev h_ev_prev hq
          rw [body_unique hn hk hf_mem hDm hYm hEm hrm hβm hm hs hf_sub hf_ev hDP hEj
            h_sub_prev h_ev_prev ((mem_powersetIn hcb).mp hCqp).1
            ((mem_powersetIn hcb).mp hCq'p).1 hCqb hCq'b]
          exact ⟨hCq'ev, hCq'iff W hW₀W z hz⟩
        obtain ⟨hBm, -, -, hBiff⟩ :=
          bigUnionCode_spec l hl_pos hDm_x hEm_x hgfm (hEj _ hxK) hgff (fun q hq ↦ (hg_spec q hq).1)
        have heq : apply (apply H β) (ZFSet.pair m s) =
            bigUnionCode W₀ l (apply D_tab (ZFSet.pair m s)) (apply E_tab (ZFSet.pair m s)) gf :=
          ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ W₀
            · exact (hpred w hw).trans
                (mem_bigUnionCode_iff l hl_pos hDm_x hEm_x hgfm (hEj _ hxK) hgff w).symm
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans
                  (apply_mem (apply_mem hHm hβm) (TransitiveModel.trans hKm hxK)) h1)).elim,
                fun h1 ↦ (hw (TransitiveModel.trans hBm h1)).elim⟩
        rw [heq, hBiff W hW₀W z hz]
        exact exists_congr fun q ↦ and_congr_right fun hq ↦ (hg_spec q hq).2
  exact ⟨H, hHm, hHf, fun β hβ ↦ (hmain β hβ).1, fun β hβ x hx ↦ (hmain β hβ).2.1 x hx,
    fun W _ hW₀W β hβ m hm s hs z hz ↦ (hmain β hβ).2.2 W hW₀W m hm s hs z hz⟩

end TopologyByExample.Forcing.CaptureTheta
