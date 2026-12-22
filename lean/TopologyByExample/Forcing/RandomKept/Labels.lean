/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomKept.Listing
public import TopologyByExample.Forcing.RandomKept.Real
public import TopologyByExample.Forcing.RandomKept.Runs
import all TopologyByExample.Forcing.RandomKept.Choose
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# States of the construction in the ambient model

A state consists of a node, a tree in the submodel whose stem is the node, and a good state for the
limits of the relative measures along the successors of the node. The states form a set in the
ambient model. Each state has arbitrarily late successors for which the tree lies below the members
of a given dense set of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight ProperIteration PPointLimit RandomGuess MeasuredQSet Encodable
open CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N C D E F K X p q s t v f z : ZFSet.{u}}
  {I : Info.{u}} {r : ℕ → ℕ} {Row : ℕ → ZFSet.{u}} {κ : ℕ} {a : ℕ → Bool} {S : ℕ → Set ℕ}

/-! ### Successors -/

/-- The conditions of the submodel in `F` are predense below `X`. -/
def Captures (M : Set ZFSet.{u}) [TransitiveModel M] (N F X : ZFSet.{u}) : Prop :=
  ∀ R, (laverPoset M).Le R X → ∃ e ∈ N, e ∈ F ∧ ∃ R', (laverPoset M).Le R' R ∧
    (laverPoset M).Le R' e

namespace LaverModel

variable (h : LaverModel M θ N I)

include h

private theorem captures (hF : F ∈ N) (hX : X ∈ N)
    (hB : FrontB (laverP M) (laverPoset M).le F X) : Captures M N F X := by
  intro R hR
  obtain ⟨t, ht, e, he, Y, hY, ⟨hY1, hY2⟩, hYe, R', -, h1, h2⟩ := hB R hR.mem_left hR
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hP := h.cond
  have hle := h.le
  have htN := h.nodes ((mem_laverP.mp hR.mem_right).2.1 ht)
  obtain ⟨e', he', he'F⟩ := hm.pick (sep_mem_model hm hF (R := fun e ↦ ∃ Y ∈ laverP M,
    ((∀ u ∈ Y, u ∈ X ∧ ((∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u)) ∧
      ∀ u ∈ X, ((∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u) → u ∈ Y) ∧
        ZFSet.pair Y e ∈ (laverPoset M).le) (by bdef hne))
    ⟨e, ZFSet.mem_sep.mpr ⟨he, Y, hY, ⟨hY1, hY2⟩, hYe⟩⟩
  obtain ⟨h3, Z, hZ, ⟨hZ1, hZ2⟩, hZe⟩ := ZFSet.mem_sep.mp he'F
  obtain rfl : Z = Y := ZFSet.ext fun u ↦
    ⟨fun hu ↦ hY2 u (hZ1 u hu).1 (hZ1 u hu).2, fun hu ↦ hZ2 u (hY1 u hu).1 (hY1 u hu).2⟩
  exact ⟨e', he', h3, R', h1, ForcingPoset.Le.trans h2 hZe⟩

omit h in
private theorem frontB (hX : Fronted M F X) : FrontB (laverP M) (laverPoset M).le F X := by
  intro R _ hR
  obtain ⟨t, ht, e, he, h1, R', h2, h3⟩ := hX R hR
  have key (u : ZFSet.{u}) : u ∈ laverSubtree X t ↔
      u ∈ X ∧ ((∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u) := ZFSet.mem_sep
  exact ⟨t, ht, e, he, _, h1.mem_left, ⟨fun u hu ↦ (key u).mp hu, fun u hu hu' ↦
    (key u).mpr ⟨hu, hu'⟩⟩, h1, R', h2.mem_left, h2, h3⟩

/-- **Trees at successors.** The submodel contains a sequence of trees whose stems are successors of
a node, with convergent relative measures, such that a dense set is predense below each tree. -/
theorem exists_succ (hC : C ∈ N) (hCP : C ∈ laverP M) (hv : IsLaverStem C v) (hE : E ∈ N)
    (hEd : Down M E) (hF : F ∈ N) (hFd : (laverPoset M).IsDense F) :
    ∃ (X : ℕ → ZFSet.{u}) (g : ℕ → ℕ) (d : ℕ → ℕ → Str → ℝ), (∀ i, i ≤ g i) ∧
      (∀ i, X i ∈ N ∧ (laverPoset M).Le (X i) C ∧ IsLaverStem (X i) (snoc v (zfNat (g i))) ∧
        Captures M N F (X i) ∧ Reads M E (X i) (snoc v (zfNat (g i))) (d i)) ∧
      Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ tab (d p.1) := by
  have hm := h.arith.model
  have hne := h.arith.nonempty
  have hω := h.arith.omega
  have hP := h.cond
  have hle := h.le
  have hvF : v ∈ finSeqs ZFSet.omega := (mem_laverP.mp hCP).2.1 hv.1
  have hvN := h.nodes hvF
  have hsu : I.su ∈ N := h.info.su
  obtain ⟨X, t, d, h1, h2⟩ := h.exists_sequence hE hEd (Ψ := fun i X ↦
    ZFSet.pair X C ∈ (laverPoset M).le ∧ (∃ k ∈ ZFSet.omega, (i ∈ k ∨ i = k) ∧
      ZFSet.pair X (ZFSet.pair v k) ∈ I.su) ∧ FrontB (laverP M) (laverPoset M).le F X)
    (by unfold FrontB; bdef hne) fun i ↦ by
      obtain ⟨k, hk, X₀, hX₀, ht⟩ := (isNode_stem hCP hv).exists_succ i
      refine ⟨X₀, hX₀.mem_left, _, ht, fun X hX hXt ↦ ?_⟩
      obtain ⟨X', hX', hX't, hXF⟩ := exists_fronted (mem_laverP.mp hX.mem_left) hXt (hm.trans hF)
        hFd
      exact ⟨X', hX', hX't, (hX'.trans hX).trans hX₀, ⟨_, zfNat_mem_omega k,
        .inl (zfNat_mem_iff.mpr hk), (h.correct.su _ _ _).mpr ⟨hX'.mem_left, hvF,
          zfNat_mem_omega k, hX't⟩⟩, frontB hXF⟩
  have h3 (i : ℕ) : ∃ k ≥ i, t i = snoc v (zfNat k) := by
    obtain ⟨-, hXP, ht, ⟨-, ⟨k, hk, hik, hX⟩, -⟩, -⟩ := h1 i
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨k, ?_, ht.unique (mem_laverP.mp hXP).2.1 ((h.correct.su _ _ _).mp hX).2.2.2⟩
    rcases hik with hik | hik
    · exact (zfNat_mem_iff.mp hik).le
    · exact (zfNat_injective hik).le
  choose g hg htg using h3
  refine ⟨X, g, d, hg, fun i ↦ ?_, h2⟩
  obtain ⟨h4, h5, h6, ⟨h7, -, h8⟩, h9⟩ := h1 i
  exact ⟨h4, h7, htg i ▸ h6, h.captures hF h4 h8, htg i ▸ h9⟩

end LaverModel

/-! ### States -/

/-- The conditions for a state with node `v` and tree `C`. -/
structure IsState (M : Set ZFSet.{u}) [TransitiveModel M] (N D : ZFSet.{u}) (a : ℕ → Bool)
    (S : ℕ → Set ℕ) (v C : ZFSet.{u}) (x : Stage) (d : ℕ → Str → ℝ) : Prop where
  cond : C ∈ laverP M
  mem : C ∈ N
  stem : IsLaverStem C v
  reads : Reads M (nm M D (x.2.1.length + 1)) C v d
  tab : tab d ∈ reals N
  good : GoodState a S d x

/-- The data of a state. -/
def stateData (x : Stage) (d : ℕ → Str → ℝ) : ZFSet.{u} :=
  ZFSet.pair (zfNat (encode x)) (natSet (RandomKept.tab d))

/-- **The states form a set in the model.** -/
theorem LaverModel.exists_labels (h : LaverModel M θ N I) (hDM : D ∈ M) (hR : Rows M r D)
    (hnm : ∀ κ, nm M D κ ∈ N) (hU : pointCode a S ∈ reals M) : ∃ L Z,
      LaverLabels M L Z ∧ ∀ v C z, lstate v C z ∈ L ↔ ∃ x d, IsState M N D a S v C x d ∧
        z = stateData x d := by
  have hm := h.arith.model
  have hNM := hm.elem.1
  have hω := omega_mem (M := M)
  have hP := laverP_mem (M := M)
  have hle := (laverPoset M).le_mem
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
  let Q (E C G : ZFSet.{u}) : Prop := ReadF M I E C ∧ ∀ c ∈ ZFSet.omega, c ∈ G ↔ LowF M I E C c
  have hQ : Definable3 M Q := by unfold Q ReadF LowF NearF; zfdef
  let L := ZFSet.sep (fun y ↦ ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ N, ∃ s ∈ ZFSet.omega, ∃ G ∈ N,
    y = ZFSet.pair v (ZFSet.pair C (ZFSet.pair s G)) ∧ ZFSet.pair C v ∈ I.st ∧
      G ⊆ ZFSet.omega ∧ (∃ κ ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair κ κ) ∈ ρ ∧ ∃ E ∈ N,
        ((∀ y ∈ E, ∃ p ∈ laverP M, ∃ c ∈ ZFSet.omega, y = ZFSet.pair p c) ∧
          ∀ p ∈ laverP M, ∀ c ∈ ZFSet.omega, ZFSet.pair p c ∈ E ↔
            ZFSet.pair κ (ZFSet.pair p c) ∈ W) ∧ Q E C G) ∧ P G s)
    (ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (laverP M)
      (ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega))))
  have hL : L ∈ M := sep_mem_of_definable (by zfdef [hQ, hPd])
    (prod_mem hF (prod_mem hP (prod_mem hω hPω)))
  have hLi (v C z : ZFSet.{u}) : lstate v C z ∈ L ↔ ∃ x d, IsState M N D a S v C x d ∧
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
      obtain rfl : E = nm M D (x.2.1.length + 1) := ZFSet.ext fun y ↦ by
        constructor
        · intro hy
          obtain ⟨p, hp, c, hc, rfl⟩ := hE1 y hy
          exact (hWi _ _ _).mp ((hE2 p hp c hc).mp hy)
        · intro hy
          obtain ⟨p, hp, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
          exact (hE2 p hp c hc).mpr ((hWi _ _ _).mpr hy)
      obtain ⟨d, hd⟩ := (readF_iff h.correct (down_nm hR _) hCP hCv).mp hQE.1
      have hGd : G = natSet (tab d) := ZFSet.ext fun c ↦ by
        constructor
        · intro hc
          obtain ⟨c, rfl⟩ := mem_omega_iff.mp (hGω hc)
          exact zfNat_mem_natSet.mpr ((lowF_iff h.correct hCP hCv hd c).mp
            ((hQE.2 _ (zfNat_mem_omega c)).mp hc))
        · intro hc
          obtain ⟨c, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hc)
          exact (hQE.2 _ (zfNat_mem_omega c)).mpr ((lowF_iff h.correct hCP hCv hd c).mpr
            (zfNat_mem_natSet.mp hc))
      subst hGd
      exact ⟨x, d, ⟨hCP, hC, hCv, hd, hG, (hPi d x (hm.trans hG)).mp hPG⟩, rfl⟩
    · rintro ⟨x, d, hx, rfl⟩
      have hvF : v ∈ finSeqs ZFSet.omega := (mem_laverP.mp hx.cond).2.1 hx.stem.1
      have hGM : natSet (tab d) ∈ M := hm.trans hx.tab
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hvF, ZFSet.pair_mem_prod.mpr ⟨hx.cond,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (mem_powersetIn hω).mpr
          ⟨hGM, natSet_subset _⟩⟩⟩⟩, v, hvF, C, hx.mem, _, zfNat_mem_omega _, _, hx.tab, rfl,
        (h.correct.st _ _).mpr ⟨hx.cond, hvF, hx.stem⟩, natSet_subset _,
        ⟨_, zfNat_mem_omega _, (hρ' _ _ _).mpr ⟨x, rfl, rfl⟩, _, hnm _, ⟨fun y hy ↦ ?_,
          fun p _ c _ ↦ (hWi _ _ _).symm⟩, (readF_iff h.correct (down_nm hR _) hx.cond
            hx.stem).mpr ⟨d, hx.reads⟩, fun c hc ↦ ?_⟩, (hPi d x hGM).mpr hx.good⟩
      · obtain ⟨p, hp, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
        exact ⟨p, hp, c, hc, rfl⟩
      · obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
        exact zfNat_mem_natSet.trans (lowF_iff h.correct hx.cond hx.stem hx.reads c).symm
  refine ⟨L, _, ⟨hL, prod_mem hω hPω, ZFSet.sep_subset, fun {v C z} hz ↦ ?_⟩, hLi⟩
  obtain ⟨x, d, hx, -⟩ := (hLi v C z).mp hz
  exact hx.stem

end TopologyByExample.Forcing.RandomKept
