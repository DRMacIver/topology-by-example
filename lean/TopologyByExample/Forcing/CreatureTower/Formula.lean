/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Tower
public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.Mathias.Pieces
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The forcing of a stage which prolongs a tower

At a stage of the iteration the generic filter `g` consists of functions whose values are names.
We decode the sets added at the earlier stages in a set `E` of stages. The forcing at the stage is
Mathias forcing relative to the coideal of the family of these sets, if this coideal is selective,
and Mathias forcing otherwise. Its order is given by one formula in all models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias TreePoset

/-- The graph of the function which gives the canonical names of finite sequences. -/
def checkGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun t y ↦ y = check ∅ t) (finSeqs ZFSet.omega) (checkN (finSeqs ZFSet.omega))

/-- The members of the graph of canonical names. -/
theorem mem_checkGraph {t y : ZFSet.{u}} :
    ZFSet.pair t y ∈ checkGraph ↔ t ∈ finSeqs ZFSet.omega ∧ y = check ∅ t := by
  refine ZFSet.mem_pairSep.trans ⟨?_, ?_⟩
  · rintro ⟨_, ht, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, h⟩
  · rintro ⟨ht, rfl⟩
    exact ⟨t, ht, _, mem_checkN.mpr ⟨t, ht, rfl⟩, rfl, rfl⟩

/-- The graph of canonical names belongs to every model. -/
theorem checkGraph_mem {M : Set ZFSet.{u}} [TransitiveModel M] : checkGraph.{u} ∈ M := by
  have he := empty_mem M
  have hck : Definable2 M fun t y ↦ y = check ∅ t := (definable2_check (M := M) he).of_iff
    fun _ _ ↦ Iff.rfl
  exact pairSep_mem hck (finSeqs_mem_of_mem omega_mem) (checkN_mem (finSeqs_mem_of_mem omega_mem))

/-- The number `n` is a value of the function decoded from the coordinate `ξ` of the filter `g`. -/
def Value (g ξ n : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u}, ∃ p ∈ g, ∃ σ, ZFSet.pair ξ σ ∈ p ∧
    ∀ t ∈ finSeqs ZFSet.omega, (∃ q ∈ g, ZFSet.pair (check ∅ t) q ∈ σ) → ZFSet.pair k n ∈ t

/-- The set decoded from the coordinate `ξ` of the filter `g`. -/
def coordSet (g ξ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Value g ξ) ZFSet.omega

/-- The set `T` is a member of the tower given by the coordinates in `E` of the filter `g`. -/
def InTower (E g T : ZFSet.{u}) : Prop :=
  T = ZFSet.omega ∨ ∃ ξ ∈ E, (∃ p ∈ g, ∃ σ, ZFSet.pair ξ σ ∈ p) ∧ T = coordSet g ξ

/-- The tower given by the coordinates in `E` of the filter `g`. -/
def tower (N : Set ZFSet.{u}) [TransitiveModel N] (E g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (InTower E g) (powersetIn N ZFSet.omega)

/-- The formula for values. -/
def ValueOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (ξ n : ZFSet.{u}) : Prop :=
  ∃ k ∈ ρ 7, ∃ p ∈ ρ 10, ∃ σ ∈ W, ZFSet.pair ξ σ ∈ p ∧ ∀ t ∈ ρ 2,
    (∃ q ∈ ρ 10, ∃ y ∈ W, ZFSet.pair t y ∈ ρ 4 ∧ ZFSet.pair y q ∈ σ) → ZFSet.pair k n ∈ t

/-- The formula for the members of the tower. -/
def TowerOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T = ρ 7 ∨ ∃ ξ ∈ ρ 3, (∃ p ∈ ρ 10, ∃ σ ∈ W, ZFSet.pair ξ σ ∈ p) ∧ T ⊆ ρ 7 ∧
    (∀ n ∈ T, ValueOn W ρ ξ n) ∧ ∀ n ∈ ρ 7, ValueOn W ρ ξ n → n ∈ T

/-- The formula for positive sets. -/
def PosOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (A : ZFSet.{u}) : Prop :=
  A ⊆ ρ 7 ∧ ∀ T ∈ W, TowerOn W ρ T → ∀ m ∈ ρ 7, ∃ k ∈ A, k ∈ T ∧ m ∈ k

/-- The formula for selective coideals. -/
def SelOn (W : Set ZFSet.{u}) (w H : ZFSet.{u}) : Prop :=
  (∀ A ∈ H, A ⊆ w ∧ ∀ n ∈ w, ∃ k ∈ A, n ∈ k) ∧ w ∈ H ∧
  (∀ A ∈ H, ∀ B ∈ W, A ⊆ B → B ⊆ w → B ∈ H) ∧
  (∀ A ∈ H, ∀ B ∈ W, ∃ C ∈ H, C ⊆ A ∧ ((∀ k ∈ C, k ∈ B) ∨ ∀ k ∈ C, k ∉ B)) ∧
  ∀ f ∈ W, ZFSet.IsFunc w H f →
    (∀ n ∈ w, ∀ m ∈ w, n ∈ m → (∀ y ∈ m, y ⊆ n) → ∀ A ∈ H, ∀ B ∈ H, ZFSet.pair n A ∈ f →
      ZFSet.pair m B ∈ f → B ⊆ A) →
    ∃ B ∈ H, (∀ z ∈ w, z = ∅ → ∀ A ∈ H, ZFSet.pair z A ∈ f → B ⊆ A) ∧
      ∀ n ∈ B, ∀ k ∈ B, n ∈ k → ∀ m ∈ w, n ∈ m → (∀ y ∈ m, y ⊆ n) →
        ∀ A ∈ H, ZFSet.pair m A ∈ f → k ∈ A

/-- The formula for the order. -/
def StageOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ H ∈ W, ((∀ A ∈ H, PosOn W ρ A) ∧ ∀ A ∈ W, PosOn W ρ A → A ∈ H) ∧
    (SelOn W (ρ 7) H → HCodeOn H (ρ 0) (ρ 2) (ρ 7) ∧ HCodeOn H (ρ 1) (ρ 2) (ρ 7)) ∧
      OrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 7)

open CanjarIteration in
/-- Show that a predicate is given by a formula. -/
local macro "pure_steps" : tactic => `(tactic| repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (delta0_hCodeOn _ _ _ _).toPureFormula
    | with_reducible exact (delta0_orderOn _ _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

/-- The order is given by a formula. -/
theorem pure_stageOn : PureFormula (StageOn.{u}) := by
  unfold StageOn SelOn PosOn TowerOn ValueOn
  pure_steps

variable {N : Set ZFSet.{u}} [TransitiveModel N] {E g ξ n A T H : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}

private theorem right_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ N) :
    b ∈ N := by
  have h2 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  exact trans (trans h h2) (by simp)

private theorem valueOn_iff (hg : g ∈ N) (h2 : ρ 2 = finSeqs ZFSet.omega) (h4 : ρ 4 = checkGraph)
    (h7 : ρ 7 = ZFSet.omega) (h10 : ρ 10 = g) : ValueOn N ρ ξ n ↔ Value g ξ n := by
  unfold ValueOn Value
  rw [h2, h4, h7, h10]
  refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun p ↦
    and_congr_right fun hp ↦ ?_
  have key (σ : ZFSet.{u}) : (∀ t ∈ finSeqs ZFSet.omega, (∃ q ∈ g, ∃ y ∈ N,
      ZFSet.pair t y ∈ checkGraph ∧ ZFSet.pair y q ∈ σ) → ZFSet.pair k n ∈ t) ↔
      ∀ t ∈ finSeqs ZFSet.omega, (∃ q ∈ g, ZFSet.pair (check ∅ t) q ∈ σ) →
        ZFSet.pair k n ∈ t := by
    refine forall₂_congr fun t ht ↦ imp_congr_left (exists_congr fun q ↦
      and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, ?_, mem_checkGraph.mpr ⟨ht, rfl⟩, h⟩⟩)
    · rintro ⟨y, -, hy, h⟩
      exact (mem_checkGraph.mp hy).2 ▸ h
    · exact check_mem (empty_mem N) (trans (finSeqs_mem_of_mem omega_mem) ht)
  constructor
  · rintro ⟨σ, -, h, h'⟩
    exact ⟨σ, h, (key σ).mp h'⟩
  · rintro ⟨σ, h, h'⟩
    exact ⟨σ, right_mem (trans (trans hg hp) h), h, (key σ).mpr h'⟩

private theorem towerOn_iff (hg : g ∈ N) (h2 : ρ 2 = finSeqs ZFSet.omega) (h3 : ρ 3 = E)
    (h4 : ρ 4 = checkGraph) (h7 : ρ 7 = ZFSet.omega) (h10 : ρ 10 = g) :
    TowerOn N ρ T ↔ InTower E g T := by
  unfold TowerOn InTower
  simp only [valueOn_iff hg h2 h4 h7 h10]
  rw [h3, h7, h10]
  refine or_congr Iff.rfl (exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr ?_ ?_)
  · exact exists_congr fun p ↦ and_congr_right fun hp ↦ ⟨fun ⟨σ, _, h⟩ ↦ ⟨σ, h⟩, fun ⟨σ, h⟩ ↦
      ⟨σ, right_mem (trans (trans hg hp) h), h⟩⟩
  · constructor
    · rintro ⟨h1, h2, h3⟩
      exact ZFSet.ext fun n ↦ ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨h1 hn, h2 n hn⟩, fun hn ↦
        h3 n (ZFSet.mem_sep.mp hn).1 (ZFSet.mem_sep.mp hn).2⟩
    · rintro rfl
      exact ⟨ZFSet.sep_subset, fun n hn ↦ (ZFSet.mem_sep.mp hn).2, fun n hn h ↦
        ZFSet.mem_sep.mpr ⟨hn, h⟩⟩

/-- The members of the tower. -/
theorem mem_tower : T ∈ tower N E g ↔ T ∈ N ∧ InTower E g T := by
  rw [tower, ZFSet.mem_sep, mem_powersetIn omega_mem]
  refine ⟨fun ⟨h, h'⟩ ↦ ⟨h.1, h'⟩, fun ⟨h, h'⟩ ↦ ⟨⟨h, ?_⟩, h'⟩⟩
  rcases h' with rfl | ⟨_, -, -, rfl⟩
  exacts [fun _ h ↦ h, ZFSet.sep_subset]

/-- The tower belongs to every model which contains the filter and the set of stages. -/
theorem tower_mem (hE : E ∈ N) (hg : g ∈ N) : tower N E g ∈ N := by
  obtain ⟨r, h2, h3, h4, h7, h10⟩ : ∃ r : ℕ → ZFSet.{u}, r 2 = finSeqs ZFSet.omega ∧ r 3 = E ∧
      r 4 = checkGraph ∧ r 7 = ZFSet.omega ∧ r 10 = g :=
    ⟨fun | 2 => finSeqs ZFSet.omega | 3 => E | 4 => checkGraph | 7 => ZFSet.omega | _ => g,
      rfl, rfl, rfl, rfl, rfl⟩
  have he : tower N E g = ZFSet.sep (TowerOn N r) (powersetIn N ZFSet.omega) := by
    rw [tower]
    congr 1
    funext T
    exact propext (towerOn_iff (ρ := r) hg h2 h3 h4 h7 h10).symm
  have h2' : r 2 ∈ N := h2 ▸ finSeqs_mem_of_mem omega_mem
  have h3' : r 3 ∈ N := h3 ▸ hE
  have h4' : r 4 ∈ N := h4 ▸ checkGraph_mem
  have h7' : r 7 ∈ N := h7 ▸ omega_mem
  have h10' : r 10 ∈ N := h10 ▸ hg
  rw [he]
  exact sep_mem_of_definable (by unfold TowerOn ValueOn; zfdef) (powersetIn_mem omega_mem)

/-- The decoded set is definable from the coordinate. -/
theorem definable_coordSet (hg : g ∈ N) : Definable2 N fun ξ T ↦ T = coordSet g ξ := by
  obtain ⟨r, h2, h3, h4, h7, h10⟩ : ∃ r : ℕ → ZFSet.{u}, r 2 = finSeqs ZFSet.omega ∧ r 3 = ∅ ∧
      r 4 = checkGraph ∧ r 7 = ZFSet.omega ∧ r 10 = g :=
    ⟨fun | 2 => finSeqs ZFSet.omega | 3 => ∅ | 4 => checkGraph | 7 => ZFSet.omega | _ => g,
      rfl, rfl, rfl, rfl, rfl⟩
  have h2' : r 2 ∈ N := h2 ▸ finSeqs_mem_of_mem omega_mem
  have h4' : r 4 ∈ N := h4 ▸ checkGraph_mem
  have h7' : r 7 ∈ N := h7 ▸ omega_mem
  have h10' : r 10 ∈ N := h10 ▸ hg
  have h : Definable2 N fun ξ T ↦ T ⊆ r 7 ∧ (∀ n ∈ T, ValueOn N r ξ n) ∧
      ∀ n ∈ r 7, ValueOn N r ξ n → n ∈ T := by
    unfold ValueOn
    zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [valueOn_iff hg h2 h4 h7 h10]
  rw [h7]
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ZFSet.ext fun n ↦ ⟨fun hn ↦ ZFSet.mem_sep.mpr ⟨h1 hn, h2 n hn⟩, fun hn ↦
      h3 n (ZFSet.mem_sep.mp hn).1 (ZFSet.mem_sep.mp hn).2⟩
  · intro h
    change ρ 1 = _ at h
    rw [h]
    exact ⟨ZFSet.sep_subset, fun n hn ↦ (ZFSet.mem_sep.mp hn).2, fun n hn h ↦
      ZFSet.mem_sep.mpr ⟨hn, h⟩⟩

private theorem posOn_iff (hg : g ∈ N) (h2 : ρ 2 = finSeqs ZFSet.omega) (h3 : ρ 3 = E)
    (h4 : ρ 4 = checkGraph) (h7 : ρ 7 = ZFSet.omega) (h10 : ρ 10 = g) (hA : A ∈ N) :
    PosOn N ρ A ↔ A ∈ positive N (tower N E g) := by
  unfold PosOn
  simp only [towerOn_iff hg h2 h3 h4 h7 h10]
  rw [h7, mem_positive]
  refine ⟨fun ⟨h, h'⟩ ↦ ⟨hA, h, fun S hS ↦ ⟨fun k hk ↦ h (ZFSet.mem_inter.mp hk).1,
    fun m hm ↦ ?_⟩⟩, fun ⟨_, h, h'⟩ ↦ ⟨h, fun T hT hT' m hm ↦ ?_⟩⟩
  · obtain ⟨k, hk, hkS, hmk⟩ := h' S (mem_tower.mp hS).1 (mem_tower.mp hS).2 m hm
    exact ⟨k, ZFSet.mem_inter.mpr ⟨hk, hkS⟩, hmk⟩
  · obtain ⟨k, hk, hmk⟩ := (h' T (mem_tower.mpr ⟨hT, hT'⟩)).2 m hm
    exact ⟨k, (ZFSet.mem_inter.mp hk).1, (ZFSet.mem_inter.mp hk).2, hmk⟩

private theorem succ_iff {n : ℕ} {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    (zfNat n ∈ m ∧ ∀ y ∈ m, y ⊆ zfNat n) ↔ m = zfNat (n + 1) := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  constructor
  · rintro ⟨h1, h2⟩
    have h1 := zfNat_mem_iff.mp h1
    obtain ⟨m, rfl⟩ : ∃ l, m = l + 1 := ⟨m - 1, by omega⟩
    have h2 := zfNat_subset_iff.mp (h2 _ (zfNat_mem_iff.mpr m.lt_succ_self))
    rw [show m = n by omega]
  · rintro h
    obtain rfl := zfNat_injective h
    refine ⟨zfNat_mem_iff.mpr n.lt_succ_self, fun y hy ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := mem_zfNat_nat_iff.mp hy
    exact zfNat_subset_iff.mpr (by omega)

private theorem selOn_iff (hH : H ∈ N) : SelOn N ZFSet.omega H ↔ Coideal N H := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨hH, h1, h2, h3, fun A hA B hB ↦ ?_, fun f hf hff hd ↦ ?_⟩
    · have hAN := trans hH hA
      have hAo := (h1 A hA).1
      obtain ⟨C, hC, hCA, h | h⟩ := h4 A hA B hB
      · exact .inl (h3 C hC _ (inter_mem hAN hB) (fun k hk ↦
          ZFSet.mem_inter.mpr ⟨hCA hk, h k hk⟩) fun k hk ↦ hAo (ZFSet.mem_inter.mp hk).1)
      · exact .inr (h3 C hC _ (sdiff_mem hAN hB) (fun k hk ↦
          ZFSet.mem_sdiff.mpr ⟨hCA hk, h k hk⟩) fun k hk ↦ hAo (ZFSet.mem_sdiff.mp hk).1)
    · have hfi := isFunction_of_isFunc hff
      have hp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
        pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
      have hv (n : ℕ) : apply f (zfNat n) ∈ H := apply_mem_codomain hff (zfNat_mem_omega n)
      obtain ⟨B, hB, h6, h7⟩ := h5 f hf hff fun n hn m hm hnm hmn A _ B _ hA hB ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain rfl := (succ_iff hm).mp ⟨hnm, hmn⟩
        exact apply_eq_of_mem hfi hA ▸ apply_eq_of_mem hfi hB ▸ hd n
      refine ⟨B, hB, h6 _ (zfNat_mem_omega 0) rfl _ (hv 0) (hp 0), fun n hn k hk hnk ↦ ?_⟩
      obtain ⟨h8, h9⟩ := (succ_iff (zfNat_mem_omega (n + 1))).mpr rfl
      exact h7 _ hn k hk hnk _ (zfNat_mem_omega (n + 1)) h8 h9 _ (hv _) (hp _)
  · intro h
    refine ⟨h.inf, h.top, h.up, fun A hA B hB ↦ ?_, fun f hf hff hd ↦ ?_⟩
    · rcases h.split A hA B hB with h' | h'
      · exact ⟨_, h', fun k hk ↦ (ZFSet.mem_inter.mp hk).1, .inl fun k hk ↦
          (ZFSet.mem_inter.mp hk).2⟩
      · exact ⟨_, h', fun k hk ↦ (ZFSet.mem_sdiff.mp hk).1, .inr fun k hk ↦
          (ZFSet.mem_sdiff.mp hk).2⟩
    · have hfi := isFunction_of_isFunc hff
      have hp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
        pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
      have hv (n : ℕ) : apply f (zfNat n) ∈ H := apply_mem_codomain hff (zfNat_mem_omega n)
      obtain ⟨B, hB, h6, h7⟩ := h.diag f hf hff fun n ↦ by
        obtain ⟨h8, h9⟩ := (succ_iff (zfNat_mem_omega (n + 1))).mpr rfl
        exact hd _ (zfNat_mem_omega n) _ (zfNat_mem_omega (n + 1)) h8 h9 _ (hv _) _ (hv _)
          (hp _) (hp _)
      refine ⟨B, hB, fun z _ hz A _ hA ↦ ?_, fun n hn k hk hnk m hm h8 h9 A _ hA ↦ ?_⟩
      · subst hz
        exact apply_eq_of_mem hfi hA ▸ h6
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp ((h.inf B hB).1 hn)
        obtain rfl := (succ_iff hm).mp ⟨h8, h9⟩
        exact apply_eq_of_mem hfi hA ▸ h7 n hn k hk hnk

open Classical in
/-- Mathias forcing relative to the coideal of a family if this is selective, and Mathias forcing
otherwise. -/
def stepPoset (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : ForcingPoset N :=
  if h : Coideal N (positive N T) then towerPoset h else mathiasPoset N

/-- The forcing for a selective coideal. -/
theorem stepPoset_pos (h : Coideal N (positive N T)) : stepPoset N T = towerPoset h :=
  dite_eq_left h

/-- The forcing for a coideal which is not selective. -/
theorem stepPoset_neg (h : ¬ Coideal N (positive N T)) : stepPoset N T = mathiasPoset N :=
  dite_eq_right h

/-- A property of both kinds of forcings holds for the forcing of a stage. -/
theorem stepPoset_cases {Φ : ForcingPoset N → Prop}
    (h1 : ∀ H (h : Coideal N H), Φ (towerPoset h)) (h2 : Φ (mathiasPoset N)) :
    Φ (stepPoset N T) := by
  by_cases h : Coideal N (positive N T)
  · exact stepPoset_pos h ▸ h1 _ h
  · exact stepPoset_neg h ▸ h2

private theorem stageOn_iff (hρ : ∀ i, ρ i ∈ N) (hg : g ∈ N)
    (h2 : ρ 2 = finSeqs ZFSet.omega) (h3 : ρ 3 = E) (h4 : ρ 4 = checkGraph)
    (h7 : ρ 7 = ZFSet.omega) (h10 : ρ 10 = g) :
    StageOn N ρ ↔ (stepPoset N (tower N E g)).Le (ρ 0) (ρ 1) := by
  have hpos : positive N (tower N E g) ∈ N := by
    have he : positive N (tower N E g) = ZFSet.sep (PosOn N ρ) (powersetIn N ZFSet.omega) := by
      ext A
      rw [ZFSet.mem_sep]
      refine ⟨fun h ↦ ?_, fun ⟨h, h'⟩ ↦
        (posOn_iff hg h2 h3 h4 h7 h10 ((mem_powersetIn omega_mem).mp h).1).mp h'⟩
      have hA := mem_positive.mp h
      exact ⟨(mem_powersetIn omega_mem).mpr ⟨hA.1, hA.2.1⟩,
        (posOn_iff hg h2 h3 h4 h7 h10 hA.1).mpr h⟩
    rw [he]
    have h0 := hρ 2
    have h1 := hρ 3
    have h5 := hρ 4
    have h6 := hρ 7
    have h8 := hρ 10
    exact sep_mem_of_definable (by unfold PosOn TowerOn ValueOn; zfdef) (powersetIn_mem omega_mem)
  have hord : OrderOn (ρ 0) (ρ 1) (ρ 2) (ρ 7) ↔ (mathiasPoset N).Le (ρ 0) (ρ 1) := by
    rw [h2, h7]
    exact (orderOn_iff (hρ 0) (hρ 1)).trans mem_mathiasLe.symm
  have hst : StageOn N ρ ↔ (Coideal N (positive N (tower N E g)) →
      HCodeOn (positive N (tower N E g)) (ρ 0) (ρ 2) (ρ 7) ∧
        HCodeOn (positive N (tower N E g)) (ρ 1) (ρ 2) (ρ 7)) ∧
          (mathiasPoset N).Le (ρ 0) (ρ 1) := by
    unfold StageOn
    rw [hord]
    constructor
    · rintro ⟨H, hH, ⟨h, h'⟩, h''⟩
      obtain rfl : H = positive N (tower N E g) := ZFSet.ext fun A ↦
        ⟨fun hA ↦ (posOn_iff hg h2 h3 h4 h7 h10 (trans hH hA)).mp (h A hA), fun hA ↦
          h' A (mem_positive.mp hA).1
            ((posOn_iff hg h2 h3 h4 h7 h10 (mem_positive.mp hA).1).mpr hA)⟩
      rwa [show SelOn N (ρ 7) _ ↔ _ from h7 ▸ selOn_iff hH] at h''
    · intro h
      refine ⟨_, hpos, ⟨fun A hA ↦ (posOn_iff hg h2 h3 h4 h7 h10 (mem_positive.mp hA).1).mpr hA,
        fun A hA h ↦ (posOn_iff hg h2 h3 h4 h7 h10 hA).mp h⟩, ?_⟩
      rwa [show SelOn N (ρ 7) _ ↔ _ from h7 ▸ selOn_iff hpos]
  rw [hst]
  by_cases h : Coideal N (positive N (tower N E g))
  · rw [stepPoset_pos h, towerPoset_le, h2, h7]
    have ho : ∀ A ∈ positive N (tower N E g), A ⊆ ZFSet.omega := fun A hA ↦ (h.inf A hA).1
    simp only [h, true_imp_iff, hCodeOn_iff ho (hρ 0), hCodeOn_iff ho (hρ 1)]
    rw [and_assoc]
    exact and_congr (mem_towerP h).symm (and_congr (mem_towerP h).symm Iff.rfl)
  · rw [stepPoset_neg h]
    simp only [h, false_imp_iff, true_and]

/-- The constants of the formula. -/
def consts (E : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => finSeqs ZFSet.omega
  | 3 => E
  | 4 => checkGraph
  | _ => ZFSet.omega

/-- The constants belong to the model. -/
theorem consts_mem (hE : E ∈ N) (i : ℕ) : consts E i ∈ N := by
  unfold consts
  split
  exacts [finSeqs_mem_of_mem omega_mem, hE, checkGraph_mem, omega_mem]

/-- The conditions are sets of finite sequences. -/
theorem stepPoset_subset : ∀ p ∈ (stepPoset N T).P, p ⊆ finSeqs ZFSet.omega :=
  stepPoset_cases (Φ := fun Q ↦ ∀ p ∈ Q.P, p ⊆ finSeqs ZFSet.omega)
    (fun H h p hp ↦ by
      obtain ⟨s, A, -, rfl⟩ := (mem_towerP h).mp hp
      exact ZFSet.sep_subset) fun p hp ↦ by
      obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp hp
      exact ZFSet.sep_subset

/-- The forcings which prolong the tower, as posets given by a formula. -/
def towerData (M : Set ZFSet.{u}) [TransitiveModel M] (hE : E ∈ M) : BoundedQSet.Described M where
  form := StageOn
  par := consts E
  X := finSeqs ZFSet.omega
  one := code ∅ ZFSet.omega
  pure := pure_stageOn
  par_mem := consts_mem hE
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := code_mem (empty_mem _) omega_mem
  one_subset := ZFSet.sep_subset
  poset := fun N _ _ _ g _ _ ↦ stepPoset N (tower N E g)
  poset_one := fun N _ _ _ _ _ _ ↦
    stepPoset_cases (Φ := fun Q ↦ Q.one = code ∅ ZFSet.omega) (fun _ _ ↦ rfl) rfl
  poset_subset := fun _ _ _ _ _ _ _ ↦ stepPoset_subset
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    refine stageOn_iff (ρ := BoundedQSet.assign (consts E) c g σ τ) (fun i ↦ ?_) hg rfl rfl
      rfl rfl rfl
    have h (i) : consts E i ∈ N := consts_mem (hN hE) i
    unfold BoundedQSet.assign
    split
    exacts [hσ, hτ, h _, h _, h _, h _, h _, h _, hc, hg, h _, h _, h _, h _]

end TopologyByExample.Forcing.CreatureTower
