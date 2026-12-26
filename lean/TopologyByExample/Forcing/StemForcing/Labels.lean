/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Listing
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# States of the construction in the ambient model

A state consists of a finite sequence, a condition in the submodel with this stem, and a good state
for the limits of the relative measures along the successors of the stem. The states form a set in
the ambient model. At each immediate successor there is a condition below which a given dense set of
the submodel is predense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight MeasuredQSet Encodable

/-- The data of a state. -/
def stateData (x : Stage) (d : ℕ → Str → ℝ) : ZFSet.{u} :=
  ZFSet.pair (zfNat (encode x)) (natSet (RandomKept.tab d))

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess MeasuredQSet Encodable
open CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {θ N C D E F K X p q s t v f z : ZFSet.{u}}
  {I : Info.{u}} {r : ℕ → ℕ} {Row : ℕ → ZFSet.{u}} {κ : ℕ} {a : ℕ → Bool} {S : ℕ → Set ℕ}

/-! ### Successors -/

/-- The conditions of the submodel in `F` are predense below `X`. -/
def Captures (ℙ : ForcingPoset M) (N F X : ZFSet.{u}) : Prop :=
  ∀ R, ℙ.Le R X → ∃ e ∈ N, e ∈ F ∧ ∃ R', ℙ.Le R' R ∧
    ℙ.Le R' e

namespace StemModel

variable (h : StemModel ℙ St θ N I)

include h

private theorem captures (hF : F ∈ N) (hB : FrontB ℙ.P ℙ.le I.st F X) (hX : X ∈ N) :
    Captures ℙ N F X := by
  intro R hR
  obtain ⟨t, ht, Y, hY, hYt, e, he, hYe, R', -, h1, h2⟩ := hB R hR.mem_left hR
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hP := h.cond
  have hle := h.le
  have hst : I.st ∈ N := h.info.st
  have htN := h.nodes ht
  obtain ⟨e', he', he'F⟩ := hm.pick (sep_mem_model hm hF (R := fun e ↦ ∃ Y ∈ ℙ.P,
    (ZFSet.pair Y X ∈ ℙ.le ∧ ZFSet.pair Y t ∈ I.st ∧ ∀ Z ∈ ℙ.P, ZFSet.pair Z X ∈ ℙ.le →
      ZFSet.pair Z t ∈ I.st → ZFSet.pair Z Y ∈ ℙ.le) ∧ ZFSet.pair Y e ∈ ℙ.le) (by bdef hne))
    ⟨e, ZFSet.mem_sep.mpr ⟨he, Y, hY, hYt, hYe⟩⟩
  obtain ⟨h3, Z, hZ, ⟨hZ1, hZ2, hZ3⟩, hZe⟩ := ZFSet.mem_sep.mp he'F
  exact ⟨e', he', h3, R', h1, (ForcingPoset.Le.trans h2 (hZ3 Y hY hYt.1 hYt.2.1)).trans hZe⟩

private theorem frontB (hX : Fronted ℙ St F X) : FrontB ℙ.P ℙ.le I.st F X := by
  intro R _ hR
  obtain ⟨t, ht, Y, ⟨h1, h2, h3⟩, e, he, hYe, R', h4, h5⟩ := hX R hR
  have hst := h.correct.st
  exact ⟨t, ht, Y, h1.mem_left, ⟨h1, (hst _ _).mpr ⟨h1.mem_left, ht, h2⟩, fun Z hZ hZX hZt ↦
    h3 Z hZ hZX ((hst _ _).mp hZt).2.2⟩, e, he, hYe, R', h4.mem_left, h4, h5⟩

/-- **Conditions at successors.** The submodel contains a sequence of conditions with convergent
relative measures, such that a dense set is predense below each of them. For each immediate
successor of the stem of `C`, one of them has this successor as its stem. -/
theorem exists_succ (hC : C ∈ N) (hv : St C v) (hE : E ∈ N)
    (hEd : Down ℙ E) (hF : F ∈ N) (hFd : ℙ.IsDense F) :
    ∃ (X t : ℕ → ZFSet.{u}) (d : ℕ → ℕ → Str → ℝ),
      (∀ i, X i ∈ N ∧ ℙ.Le (X i) C ∧ St (X i) (t i) ∧ Captures ℙ N F (X i) ∧
        Reads ℙ St E (X i) (t i) (d i) ∧
        ((∃ Y ∈ ℙ.P, ℙ.Le Y C ∧ St Y (snoc v (zfNat i))) → t i = snoc v (zfNat i))) ∧
      Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ tab (d p.1) := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hS := h.stemmed
  have hvF : v ∈ finSeqs ZFSet.omega := hS.seq hv
  have hvN := h.nodes hvF
  have hsu : I.su ∈ N := h.info.su
  have hst : I.st ∈ N := h.info.st
  have hseq := h.seqs
  have hsi := h.correct.su
  obtain ⟨X, t, d, h1, h2⟩ := h.exists_sequence hE hEd (Ψ := fun i X ↦
    ZFSet.pair X C ∈ ℙ.le ∧ ((∃ Y ∈ ℙ.P, ZFSet.pair Y C ∈ ℙ.le ∧
      ZFSet.pair Y (ZFSet.pair v i) ∈ I.su) → ZFSet.pair X (ZFSet.pair v i) ∈ I.su) ∧
        FrontB ℙ.P ℙ.le I.st F X)
    (by unfold FrontB; bdef hne) fun i ↦ by
      by_cases hi : ∃ Y ∈ ℙ.P, ℙ.Le Y C ∧ St Y (snoc v (zfNat i))
      · obtain ⟨X₀, hX₀, hXC, ht⟩ := hi
        refine ⟨X₀, hX₀, _, ht, fun X hX hXt ↦ ?_⟩
        obtain ⟨X', hX', hX't, hXF⟩ := hS.front hXt (hm.trans hF) hFd
        exact ⟨X', hX', hX't, (hX'.trans hX).trans hXC, fun _ ↦
          (hsi _ _ _).mpr ⟨hX'.mem_left, hvF, zfNat_mem_omega i, hX't⟩, h.frontB hXF⟩
      · refine ⟨C, hS.mem hv, v, hv, fun X hX hXt ↦ ?_⟩
        obtain ⟨X', hX', hX't, hXF⟩ := hS.front hXt (hm.trans hF) hFd
        exact ⟨X', hX', hX't, hX'.trans hX, fun ⟨Y, hY, hYC, hYs⟩ ↦
          (hi ⟨Y, hY, hYC, ((hsi _ _ _).mp hYs).2.2.2⟩).elim, h.frontB hXF⟩
  refine ⟨X, t, d, fun i ↦ ?_, h2⟩
  obtain ⟨h4, -, h6, ⟨h7, h5, h8⟩, h9⟩ := h1 i
  refine ⟨h4, h7, h6, h.captures hF h8 h4, h9, fun ⟨Y, hY, hYC, hYs⟩ ↦ hS.unique h6 ?_⟩
  exact ((hsi _ _ _).mp (h5 ⟨Y, hY, hYC, (hsi _ _ _).mpr
    ⟨hY, hvF, zfNat_mem_omega i, hYs⟩⟩)).2.2.2

end StemModel

/-! ### States -/

/-- The conditions for a state with stem `v` and condition `C`. -/
structure IsState (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (N D : ZFSet.{u})
    (a : ℕ → Bool) (S : ℕ → Set ℕ) (v C : ZFSet.{u}) (x : Stage) (d : ℕ → Str → ℝ) : Prop where
  mem : C ∈ N
  stem : St C v
  reads : Reads ℙ St (nm ℙ D (x.2.1.length + 1)) C v d
  tab : tab d ∈ reals N
  good : GoodState a S d x

/-- **The states form a set in the model.** -/
theorem StemModel.exists_labels (h : StemModel ℙ St θ N I) (hDM : D ∈ M) (hR : Rows ℙ r D)
    (hnm : ∀ κ, nm ℙ D κ ∈ N) (hU : pointCode a S ∈ reals M) : ∃ L Z,
      Stem.Labels ℙ St L Z ∧ ∀ v C z, lstate v C z ∈ L ↔ ∃ x d, IsState ℙ St N D a S v C x d ∧
        z = stateData x d := by
  have hm := h.arith.model
  have hNM := hm.elem.1
  have hω := omega_mem (M := M)
  have hP := ℙ.P_mem
  have hle := ℙ.le_mem
  have hF := finSeqs_mem_of_mem (M := M) hω
  have hPω := powersetIn_mem hω
  obtain ⟨W, hW, hWi⟩ := exists_nm_rel hDM hR.unique
  obtain ⟨P, hPd, hPi⟩ := definable_goodState M hU
  have hA := arithClosed_reals (V := M)
  obtain ⟨ρ, hρ, hρ'⟩ := exists_rel (M := M) (R := fun s κ _ ↦ ∃ x : Stage, encode x = s ∧
    κ = x.2.1.length + 1) (by arith hA)
  have i₁ : I.st ∈ M := hm.trans h.info.st
  have i₂ : I.su ∈ M := hm.trans h.info.su
  have i₃ : I.r₁ ∈ M := hm.trans h.info.r₁
  have i₄ : I.r₂ ∈ M := hm.trans h.info.r₂
  have i₅ : I.r₃ ∈ M := hm.trans h.info.r₃
  have i₆ : I.s₁ ∈ M := hm.trans h.info.s₁
  have i₇ : I.s₂ ∈ M := hm.trans h.info.s₂
  let Q (E C G : ZFSet.{u}) : Prop := ReadF ℙ I E C ∧ ∀ c ∈ ZFSet.omega, c ∈ G ↔ LowF ℙ I E C c
  have hQ : Definable3 M Q := by unfold Q ReadF LowF NearF; zfdef
  let L := ZFSet.sep (fun y ↦ ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ N, ∃ s ∈ ZFSet.omega, ∃ G ∈ N,
    y = ZFSet.pair v (ZFSet.pair C (ZFSet.pair s G)) ∧ ZFSet.pair C v ∈ I.st ∧
      G ⊆ ZFSet.omega ∧ (∃ κ ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair κ κ) ∈ ρ ∧ ∃ E ∈ N,
        ((∀ y ∈ E, ∃ p ∈ ℙ.P, ∃ c ∈ ZFSet.omega, y = ZFSet.pair p c) ∧
          ∀ p ∈ ℙ.P, ∀ c ∈ ZFSet.omega, ZFSet.pair p c ∈ E ↔
            ZFSet.pair κ (ZFSet.pair p c) ∈ W) ∧ Q E C G) ∧ P G s)
    (ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (ℙ.P)
      (ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega))))
  have hL : L ∈ M := sep_mem_of_definable (by zfdef [hQ, hPd])
    (prod_mem hF (prod_mem hP (prod_mem hω hPω)))
  have hLi (v C z : ZFSet.{u}) : lstate v C z ∈ L ↔ ∃ x d, IsState ℙ St N D a S v C x d ∧
      z = stateData x d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨hy, v', hv, C', hC, s, hs, G, hG, he, hst, hGω, ⟨κ, hκ, hsκ, E, hE, ⟨hE1, hE2⟩, hQE⟩,
        hPG⟩
      obtain ⟨rfl, rfl, rfl⟩ := lstate_inj he
      obtain ⟨κ, rfl⟩ := mem_omega_iff.mp hκ
      obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
      obtain ⟨x, rfl, hκx⟩ := (hρ' _ _ _).mp hsκ
      subst hκx
      obtain ⟨hCP, -, hCv⟩ := (h.correct.st _ _).mp hst
      obtain rfl : E = nm ℙ D (x.2.1.length + 1) := ZFSet.ext fun y ↦ by
        constructor
        · intro hy
          obtain ⟨p, hp, c, hc, rfl⟩ := hE1 y hy
          exact (hWi _ _ _).mp ((hE2 p hp c hc).mp hy)
        · intro hy
          obtain ⟨p, hp, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
          exact (hE2 p hp c hc).mpr ((hWi _ _ _).mpr hy)
      obtain ⟨d, hd⟩ := (readF_iff h.correct (down_nm hR _) h.stemmed hCv).mp hQE.1
      have hGd : G = natSet (tab d) := ZFSet.ext fun c ↦ by
        constructor
        · intro hc
          obtain ⟨c, rfl⟩ := mem_omega_iff.mp (hGω hc)
          exact zfNat_mem_natSet.mpr ((lowF_iff h.correct h.stemmed hCv hd c).mp
            ((hQE.2 _ (zfNat_mem_omega c)).mp hc))
        · intro hc
          obtain ⟨c, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hc)
          exact (hQE.2 _ (zfNat_mem_omega c)).mpr ((lowF_iff h.correct h.stemmed hCv hd c).mpr
            (zfNat_mem_natSet.mp hc))
      subst hGd
      exact ⟨x, d, ⟨hC, hCv, hd, hG, (hPi d x (hm.trans hG)).mp hPG⟩, rfl⟩
    · rintro ⟨x, d, hx, rfl⟩
      have hvF : v ∈ finSeqs ZFSet.omega := h.stemmed.seq hx.stem
      have hGM : natSet (tab d) ∈ M := hm.trans hx.tab
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hvF, ZFSet.pair_mem_prod.mpr ⟨(h.stemmed.mem hx.stem),
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (mem_powersetIn hω).mpr
          ⟨hGM, natSet_subset _⟩⟩⟩⟩, v, hvF, C, hx.mem, _, zfNat_mem_omega _, _, hx.tab, rfl,
        (h.correct.st _ _).mpr ⟨(h.stemmed.mem hx.stem), hvF, hx.stem⟩, natSet_subset _,
        ⟨_, zfNat_mem_omega _, (hρ' _ _ _).mpr ⟨x, rfl, rfl⟩, _, hnm _, ⟨fun y hy ↦ ?_,
          fun p _ c _ ↦ (hWi _ _ _).symm⟩, (readF_iff h.correct (down_nm hR _) h.stemmed
            hx.stem).mpr ⟨d, hx.reads⟩, fun c hc ↦ ?_⟩, (hPi d x hGM).mpr hx.good⟩
      · obtain ⟨p, hp, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
        exact ⟨p, hp, c, hc, rfl⟩
      · obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
        exact zfNat_mem_natSet.trans (lowF_iff h.correct h.stemmed hx.stem hx.reads c).symm
  refine ⟨L, _, ⟨hL, prod_mem hω hPω, ZFSet.sep_subset, fun {v C z} hz ↦ ?_⟩, hLi⟩
  obtain ⟨x, d, hx, -⟩ := (hLi v C z).mp hz
  exact hx.stem

end TopologyByExample.Forcing.RandomKept.Stem
