/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.TightnessModels.LineTasks
public import TopologyByExample.Forcing.TightnessModels.FamilyParams
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CreatureQSet.Proper
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# Posets which code relations on the differences of a tower, given by a formula

A code describes a set `C` of countable ordinals and a relation `h`. They give a family of functions
in the model in which the code is decoded. If this family avoids slaloms, then we use the poset of
trees which splits the graphs of the functions according to the set `C`. Otherwise we use a poset
for a family of the ground model. The order is given by one formula in all models, and the
properties of the posets of trees hold in all models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower hiding IndexOn MemOn
open CreatureModel
open CreatureQSet hiding Avoiding part part_mem

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {c g : ZFSet.{u}}

/-- The set of all triples of an index and two numbers. -/
abbrev triples (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega)

namespace ClubData

variable (K : ClubData M)

/-- The family of functions described by a code. -/
def fam (c g : ZFSet.{u}) : ZFSet.{u} :=
  clubFamily (aleph1In M) (target (aleph1In M) c g) (TowerCoding.part (triples M) (zfNat 1) c g)
    K.B K.f K.y

variable (N) in
/-- The first uncountable ordinal is the same and the described family avoids slaloms. -/
def Good (c g : ZFSet.{u}) : Prop :=
  aleph1In N = aleph1In M ∧ CreatureQSet.Avoiding N Num.s (K.fam c g)

/-- The described family is a family of functions. -/
theorem isFamily (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) (hc : c ∈ N) (hg : g ∈ N) :
    IsFamily N Num.P (K.fam c g) :=
  K.tower.isFamily hMN h1 (target_mem (hMN aleph1In_mem) hc hg) ZFSet.sep_subset
    (TowerCoding.part_mem (hMN (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem)))
      (TowerCoding.nat_mem 1) hc hg)

/-- The parameters for the described family. -/
def famParams (hMN : M ⊆ N) (hc : c ∈ N) (hg : g ∈ N) (h : K.Good N c g) : Params N :=
  K.params hMN h.1 (K.isFamily hMN h.1 hc hg) h.2

open Classical in
/-- The poset for the task given by a code. -/
def clubPoset (N : Set ZFSet.{u}) [TransitiveModel N] (hMN : M ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  if h : K.Good N c g then (K.famParams hMN hc hg h).poset subset_rfl (omega_mem (M := N))
    (target_mem (hMN (aleph1In_mem (M := M))) hc hg)
  else fullPoset K.D N hMN hc hg

end ClubData

/-! ### The formula -/

/-- Replace the family and its set of labels. -/
def upd (ρ : ℕ → ZFSet.{u}) (x E : ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i = 11 then x else if i = 5 then E else ρ i

/-- The formula for the described family. -/
def FamOn (W : Set ZFSet.{u}) (I w C h B f y x : ZFSet.{u}) : Prop :=
  ∀ z ∈ W, z ∈ x ↔ ∃ l ∈ I, ∃ j ∈ w, ∃ a ∈ w, ∃ q ∈ W, q = ZFSet.pair j a ∧ z = ZFSet.pair l q ∧
    ((∃ γ ∈ C, ∃ δ ∈ C, γ ∈ δ ∧ (∀ β ∈ C, γ ∈ β → β ∉ δ) ∧
      ZFSet.pair γ j ∈ B ∧ ZFSet.pair δ j ∉ B ∧ ZFSet.pair δ (ZFSet.pair j a) ∈ f ∧
      ((l = γ ∧ ZFSet.pair γ (ZFSet.pair j a) ∈ h) ∨
        ((l ∉ C ∧ γ ∈ l ∧ ∀ β ∈ l, γ ∉ β) ∧ ZFSet.pair γ (ZFSet.pair j a) ∉ h))) ∨
    (∀ b ∈ w, ¬∃ γ ∈ C, ∃ δ ∈ C, γ ∈ δ ∧ (∀ β ∈ C, γ ∈ β → β ∉ δ) ∧
      ZFSet.pair γ j ∈ B ∧ ZFSet.pair δ j ∉ B ∧ ZFSet.pair δ (ZFSet.pair j b) ∈ f ∧
      ((l = γ ∧ ZFSet.pair γ (ZFSet.pair j b) ∈ h) ∨
        ((l ∉ C ∧ γ ∈ l ∧ ∀ β ∈ l, γ ∉ β) ∧ ZFSet.pair γ (ZFSet.pair j b) ∉ h))) ∧
      ZFSet.pair l (ZFSet.pair j a) ∈ y)

/-- The formula for the set of labels. -/
def EdgesOn (W : Set ZFSet.{u}) (I w x U E : ZFSet.{u}) : Prop :=
  ∀ z ∈ W, z ∈ E ↔ ∃ l ∈ I, ∃ j ∈ w, ∃ d ∈ w, ∃ a ∈ w, ZFSet.pair l (ZFSet.pair j a) ∈ x ∧
    ZFSet.pair j (ZFSet.pair d a) ∈ U ∧ ∃ q ∈ W, q = ZFSet.pair l j ∧ z = ZFSet.pair q d

/-- The formula for the coded sets. -/
def CodesOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (o Z C h : ZFSet.{u}) : Prop :=
  (∀ l ∈ W, l ∈ C ↔ l ∈ ρ 8 ∧ IndexOn W ρ l) ∧
    ∀ z ∈ W, z ∈ h ↔ z ∈ Z ∧ ∃ p ∈ ρ 10, ∃ q ∈ W, q = ZFSet.pair z o ∧ ZFSet.pair p q ∈ ρ 9

/-- The formula for the constants, which are the components of one variable. -/
def ConstsOn (W : Set ZFSet.{u}) (t U B f y σ o Z : ZFSet.{u}) : Prop :=
  ∃ t₁ ∈ W, t = ZFSet.pair U t₁ ∧ ∃ t₂ ∈ W, t₁ = ZFSet.pair B t₂ ∧ ∃ t₃ ∈ W, t₂ = ZFSet.pair f t₃ ∧
    ∃ t₄ ∈ W, t₃ = ZFSet.pair y t₄ ∧ ∃ t₅ ∈ W, t₄ = ZFSet.pair σ t₅ ∧ t₅ = ZFSet.pair o Z

/-- The formula for the order. -/
def ClubOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ U ∈ W, ∃ B ∈ W, ∃ f ∈ W, ∃ y ∈ W, ∃ σ ∈ W, ∃ o ∈ W, ∃ Z ∈ W, ∃ C ∈ W, ∃ h ∈ W, ∃ x ∈ W, ∃ E ∈ W,
    ConstsOn W (ρ 2) U B f y σ o Z ∧ CodesOn W ρ o Z C h ∧ FamOn W (ρ 8) (ρ 7) C h B f y x ∧
      EdgesOn W (ρ 8) (ρ 7) x U E ∧
      ((Params.ValidOn W x (ρ 8) (ρ 7) σ ∧ FullOn W (upd ρ x E)) ∨
        (¬Params.ValidOn W x (ρ 8) (ρ 7) σ ∧ FullOn W ρ))

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_clubOn : PureFormula (ClubOn.{u}) := by
  have h₁ : PureFormula fun (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      FullOn W (upd (fun i ↦ ρ (i + 11)) (ρ 1) (ρ 0)) :=
    (pure_fullOn.reindex fun i ↦ if i = 11 then 1 else if i = 5 then 0 else i + 11).of_iff
      fun W _ ρ _ ↦ iff_of_eq (congrArg (FullOn W) (funext fun i ↦ by
        simp only [Function.comp_apply, upd]
        split
        · rfl
        · split <;> rfl))
  have h₂ : PureFormula fun (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      FullOn W (fun i ↦ ρ (i + 11)) := pure_fullOn.reindex (· + 11)
  unfold ClubOn ConstsOn CodesOn FamOn EdgesOn Params.ValidOn IndexOn IsInjection
  repeat' first
    | with_reducible exact h₁
    | with_reducible exact h₂
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (delta0_triple_mem _ _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

/-! ### The meaning of the formula -/

private theorem fullOn_congr {W : Set ZFSet.{u}} {ρ ρ' : ℕ → ZFSet.{u}}
    (h : ∀ i < 13, i ≠ 2 → ρ i = ρ' i) : FullOn W ρ ↔ FullOn W ρ' := by
  unfold FullOn MemOn CreatureModel.IndexOn
  rw [h 0 (by omega) (by omega), h 1 (by omega) (by omega), h 3 (by omega) (by omega),
    h 5 (by omega) (by omega), h 6 (by omega) (by omega), h 7 (by omega) (by omega),
    h 8 (by omega) (by omega), h 9 (by omega) (by omega), h 10 (by omega) (by omega),
    h 11 (by omega) (by omega), h 12 (by omega) (by omega)]

private theorem pair_right_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ N) : a ∈ N ∧ b ∈ N := by
  have h2 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  exact ⟨trans (trans h h2) (by simp), trans (trans h h2) (by simp)⟩

/-- The components of the constant which collects the data. -/
private theorem constsOn_iff {U B f y σ o Z U' B' f' y' σ' o' Z' : ZFSet.{u}}
    (h : ZFSet.pair U (ZFSet.pair B (ZFSet.pair f (ZFSet.pair y (ZFSet.pair σ (ZFSet.pair o Z)))))
      ∈ N) :
    ConstsOn N (ZFSet.pair U (ZFSet.pair B (ZFSet.pair f (ZFSet.pair y (ZFSet.pair σ
      (ZFSet.pair o Z)))))) U' B' f' y' σ' o' Z' ↔
        U' = U ∧ B' = B ∧ f' = f ∧ y' = y ∧ σ' = σ ∧ o' = o ∧ Z' = Z := by
  constructor
  · rintro ⟨t₁, -, h₁, t₂, -, h₂, t₃, -, h₃, t₄, -, h₄, t₅, -, h₅, h₆⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₄
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₅
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₆
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · rintro ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    have h₁ := (pair_right_mem h).2
    have h₂ := (pair_right_mem h₁).2
    have h₃ := (pair_right_mem h₂).2
    have h₄ := (pair_right_mem h₃).2
    have h₅ := (pair_right_mem h₄).2
    exact ⟨_, h₁, rfl, _, h₂, rfl, _, h₃, rfl, _, h₄, rfl, _, h₅, rfl, rfl⟩

/-- Two sets in the model with the same members in the model are equal. -/
private theorem eq_of_forall {x x' : ZFSet.{u}} (hx : x ∈ N) (hx' : x' ∈ N)
    (h : ∀ z ∈ N, z ∈ x ↔ z ∈ x') : x = x' :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (trans hx hz)).mp hz, fun hz ↦ (h z (trans hx' hz)).mpr hz⟩

private theorem famOn_iff {I C h B f y x : ZFSet.{u}} (hI : I ∈ N) (hC : C ∈ N) (hh : h ∈ N)
    (hB : B ∈ N) (hf : f ∈ N) (hy : y ∈ N) (hx : x ∈ N) :
    FamOn N I ZFSet.omega C h B f y x ↔ x = clubFamily I C h B f y := by
  have hω := omega_mem (M := N)
  have key (z : ZFSet.{u}) : (∃ l ∈ I, ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ q ∈ N,
      q = ZFSet.pair j a ∧ z = ZFSet.pair l q ∧ Value C h B f y l j a) ↔
        z ∈ clubFamily I C h B f y := by
    constructor
    · rintro ⟨l, hl, j, hj, a, ha, _, -, rfl, rfl, hv⟩
      exact mem_clubFamily.mpr ⟨hl, hj, ha, hv⟩
    · intro hz
      obtain ⟨-, l, hl, j, hj, a, ha, rfl, hv⟩ := ZFSet.mem_sep.mp hz
      exact ⟨l, hl, j, hj, a, ha, _, pair_mem (trans hω hj) (trans hω ha), rfl, rfl, hv⟩
  constructor
  · exact fun H ↦ eq_of_forall hx (clubFamily_mem hI hC hh hB hf hy) fun z hz ↦
      (H z hz).trans (key z)
  · rintro rfl z -
    exact (key z).symm

private theorem edgesOn_iff {I x U E : ZFSet.{u}} (hI : I ∈ N) (hx : x ∈ N) (hU : U ∈ N)
    (hE : E ∈ N) : EdgesOn N I ZFSet.omega x U E ↔ E = edges I x U := by
  have hω := omega_mem (M := N)
  have key (z : ZFSet.{u}) : (∃ l ∈ I, ∃ j ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
      ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair j a) ∈ x ∧
        ZFSet.pair j (ZFSet.pair d a) ∈ U ∧ ∃ q ∈ N, q = ZFSet.pair l j ∧ z = ZFSet.pair q d) ↔
        z ∈ edges I x U := by
    constructor
    · rintro ⟨l, hl, j, hj, d, hd, a, ha, h₁, h₂, _, -, rfl, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hl, hj⟩, hd⟩,
        l, hl, j, hj, d, hd, a, ha, h₁, h₂, rfl⟩
    · intro hz
      obtain ⟨-, l, hl, j, hj, d, hd, a, ha, h₁, h₂, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨l, hl, j, hj, d, hd, a, ha, h₁, h₂, _, pair_mem (trans hI hl) (trans hω hj), rfl, rfl⟩
  constructor
  · exact fun H ↦ eq_of_forall hE (edges_mem hI hx hU) fun z hz ↦ (H z hz).trans (key z)
  · rintro rfl z -
    exact (key z).symm

private theorem codesOn_iff {ρ : ℕ → ZFSet.{u}} {I o Z C h : ZFSet.{u}} (h8 : ρ 8 = I)
    (h9 : ρ 9 = c) (h10 : ρ 10 = g) (hI : I ∈ N) (hc : c ∈ N) (hg : g ∈ N) (ho : o ∈ N)
    (hZ : Z ∈ N) (hC : C ∈ N) (hh : h ∈ N) :
    CodesOn N ρ o Z C h ↔ C = target I c g ∧ h = TowerCoding.part Z o c g := by
  unfold CodesOn CreatureModel.IndexOn
  rw [h8, h9, h10]
  have k₁ (l : ZFSet.{u}) (hl : l ∈ N) : (l ∈ I ∧ ∃ z ∈ N, z = ∅ ∧ ∃ q ∈ N, q = ZFSet.pair l z ∧
      ∃ p ∈ g, ZFSet.pair p q ∈ c) ↔ l ∈ target I c g := by
    refine Iff.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨∅, empty_mem N, rfl, _,
      pair_mem hl (empty_mem N), rfl, h⟩⟩) (show l ∈ target I c g ↔ _ from ZFSet.mem_sep).symm
    rintro ⟨z, -, rfl, q, -, rfl, h⟩
    exact h
  have k₂ (z : ZFSet.{u}) (hz : z ∈ N) : (z ∈ Z ∧ ∃ p ∈ g, ∃ q ∈ N, q = ZFSet.pair z o ∧
      ZFSet.pair p q ∈ c) ↔ z ∈ TowerCoding.part Z o c g := by
    refine Iff.trans (and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_right fun _ ↦
      ⟨?_, fun h ↦ ⟨_, pair_mem hz ho, rfl, h⟩⟩)
        (show z ∈ TowerCoding.part Z o c g ↔ _ from ZFSet.mem_sep).symm
    rintro ⟨q, -, rfl, h⟩
    exact h
  constructor
  · rintro ⟨H, H'⟩
    exact ⟨eq_of_forall hC (target_mem hI hc hg) fun l hl ↦ (H l hl).trans (k₁ l hl),
      eq_of_forall hh (TowerCoding.part_mem hZ ho hc hg) fun z hz ↦ (H' z hz).trans (k₂ z hz)⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨fun l hl ↦ (k₁ l hl).symm, fun z hz ↦ (k₂ z hz).symm⟩

namespace ClubData

variable (K : ClubData M)

/-- The constants of the formula, where `σ` and `s` are the graphs of the widths. -/
def consts (σ s : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => ZFSet.pair K.U (ZFSet.pair K.B (ZFSet.pair K.f (ZFSet.pair K.y (ZFSet.pair σ
      (ZFSet.pair (zfNat 1) (triples M))))))
  | i => treeConsts K.D s i

/-- The constants of the formula belong to the model. -/
theorem consts_mem {σ s : ZFSet.{u}} (hσ : σ ∈ M) (hs : s ∈ M) (i : ℕ) :
    K.consts σ s i ∈ M := by
  unfold consts
  split
  · exact pair_mem K.U_mem (pair_mem K.tower.memB (pair_mem K.tower.memf (pair_mem
      K.tower.family.mem (pair_mem hσ (pair_mem (TowerCoding.nat_mem 1)
        (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem)))))))
  · exact treeConsts_mem K.D hs i

private theorem poset_congr {D : Params N} {T Y Y' : ZFSet.{u}} (hT : T ∈ N) (hY : Y ∈ N)
    (hY' : Y' ∈ N) (h : Y = Y') : D.poset subset_rfl hT hY = D.poset subset_rfl hT hY' := by
  subst h
  rfl

/-- The formula describes the order of the posets. -/
theorem clubOn_iff {σ s : ZFSet.{u}} (hσ : Width M Num.s σ) (hs : Width M Num.s' s)
    (hMN : M ⊆ N) (hc : c ∈ N) (hg : g ∈ N) {p q : ZFSet.{u}} (hp : p ∈ N) (hq : q ∈ N) :
    ClubOn N (assign (K.consts σ s) c g p q) ↔ (K.clubPoset N hMN hc hg).Le p q := by
  have hI : aleph1In M ∈ N := hMN aleph1In_mem
  have hZ : triples M ∈ N := hMN (prod_mem aleph1In_mem (prod_mem omega_mem omega_mem))
  have h1 : zfNat.{u} 1 ∈ N := TowerCoding.nat_mem 1
  have hU := hMN K.U_mem
  have hB := hMN K.tower.memB
  have hf := hMN K.tower.memf
  have hy := hMN K.tower.family.mem
  have hσN := hMN hσ.mem
  have hC := target_mem hI hc hg
  have hh := TowerCoding.part_mem hZ h1 hc hg
  have hx : K.fam c g ∈ N := clubFamily_mem hI hC hh hB hf hy
  have hE := edges_mem hI hx hU
  have hv : Params.ValidOn N (K.fam c g) (aleph1In M) ZFSet.omega σ ↔ K.Good N c g :=
    validOn_iff_avoiding hMN hσ fun l j a h ↦ (mem_clubFamily.mp h).2.2.1
  have key : ClubOn N (assign (K.consts σ s) c g p q) ↔
      (K.Good N c g ∧ FullOn N (upd (assign (K.consts σ s) c g p q) (K.fam c g)
        (edges (aleph1In M) (K.fam c g) K.U))) ∨
          (¬K.Good N c g ∧ FullOn N (assign (K.consts σ s) c g p q)) := by
    rw [← hv]
    constructor
    · rintro ⟨U, hU', B, hB', f, hf', y, hy', σ', hσ', o, ho', Z, hZ', C, hC', h, hh', x, hx', E,
        hE', h₁, h₂, h₃, h₄, h₅⟩
      obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ :=
        (constsOn_iff (hMN (K.consts_mem hσ.mem hs.mem 2))).mp h₁
      obtain ⟨rfl, rfl⟩ := (codesOn_iff rfl rfl rfl hI hc hg h1 hZ hC' hh').mp h₂
      obtain rfl := (famOn_iff hI hC hh hB hf hy hx').mp h₃
      obtain rfl := (edgesOn_iff hI hx' hU hE').mp h₄
      exact h₅
    · intro h₅
      exact ⟨_, hU, _, hB, _, hf, _, hy, _, hσN, _, h1, _, hZ, _, hC, _, hh, _, hx, _, hE,
        (constsOn_iff (hMN (K.consts_mem hσ.mem hs.mem 2))).mpr ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
        (codesOn_iff rfl rfl rfl hI hc hg h1 hZ hC hh).mpr ⟨rfl, rfl⟩,
        (famOn_iff hI hC hh hB hf hy hx).mpr rfl, (edgesOn_iff hI hx hU hE).mpr rfl, h₅⟩
  rw [key]
  by_cases h : K.Good N c g
  · rw [or_iff_left (fun h' ↦ h'.1 h), and_iff_right h, clubPoset, dite_eq_left h]
    let D' := K.famParams hMN hc hg h
    have hs' : Width N Num.s' s := ⟨hMN hs.mem, hs.func, hs.val⟩
    have h₁ := fullOn_iff D' hs' N subset_rfl hc hg hp hq
    have h₂ : fullPoset D' N subset_rfl hc hg = D'.poset subset_rfl (omega_mem (M := N)) hC :=
      poset_congr _ _ _ (by rw [h.1])
    rw [h₂] at h₁
    refine Iff.trans (fullOn_congr fun i hi hi2 ↦ ?_) h₁
    interval_cases i <;> first | rfl | exact absurd rfl hi2 | exact h.1.symm
  · rw [or_iff_right (fun h' ↦ h h'.1), and_iff_right h, clubPoset, dite_eq_right h]
    refine Iff.trans (fullOn_congr fun i hi hi2 ↦ ?_) (fullOn_iff K.D hs N hMN hc hg hp hq)
    interval_cases i <;> first | rfl | exact absurd rfl hi2

/-- The posets, given by a formula. -/
def described {σ s : ZFSet.{u}} (hσ : Width M Num.s σ) (hs : Width M Num.s' s) :
    Described M where
  form := ClubOn
  par := K.consts σ s
  X := K.D.full
  one := K.D.full
  pure := pure_clubOn
  par_mem := K.consts_mem hσ.mem hs.mem
  X_mem := Params.full_mem
  one_mem := Params.full_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦ K.clubPoset N hN hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ by
    unfold clubPoset
    split <;> rfl
  poset_subset := fun N _ hN c g hc hg p hp ↦ by
    unfold clubPoset at hp
    split at hp
    · exact ((Params.mem_conds subset_rfl).mp hp).2.elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ h.2.sub
    · exact ((Params.mem_conds hN).mp hp).2.elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ h.2.sub
  form_iff := fun _ _ hN _ _ hc hg _ hp _ hq ↦ K.clubOn_iff hσ hs hN hc hg hp hq

end ClubData

/-! ### The properties of the posets -/

namespace ClubData

variable {M N : CTM.{u}} (K : ClubData M.carrier) (hMN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}}
  (hc : c ∈ N.carrier) (hg : g ∈ N.carrier)

/-- What holds for all posets of trees over the model `N` holds for the poset. -/
private theorem of_trees {Φ : ForcingPoset N.carrier → Prop}
    (h : ∀ (D : Params N.carrier) {T Y : ZFSet.{u}} (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier),
      Φ (D.poset subset_rfl hT hY))
    (h' : ∀ {T Y : ZFSet.{u}} (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier), Φ (K.D.poset hMN hT hY)) :
    Φ (K.clubPoset N.carrier hMN hc hg) := by
  unfold clubPoset
  split
  · exact h _ _ _
  · exact h' _ _

/-- The posets satisfy the isomorphism condition. -/
theorem isPicIn : IsPicIn N.carrier (K.clubPoset N.carrier hMN hc hg) :=
  K.of_trees hMN hc hg (fun D _ _ hT hY ↦ (treeFacts D).isPicIn N subset_rfl hT hY)
    fun hT hY ↦ (treeFacts K.D).isPicIn N hMN hT hY

/-- The posets give bounding extensions. -/
theorem bounding : GivesBounding N (K.clubPoset N.carrier hMN hc hg) :=
  K.of_trees hMN hc hg (fun _ _ _ hT hY ↦ Params.poset_bounding subset_rfl hT hY)
    fun hT hY ↦ Params.poset_bounding hMN hT hY

/-- The posets preserve Souslin trees. -/
theorem souslin : PreservesSouslin N (K.clubPoset N.carrier hMN hc hg) :=
  K.of_trees hMN hc hg (fun D _ _ hT hY ↦ (treeFacts D).souslin N subset_rfl hT hY)
    fun hT hY ↦ (treeFacts K.D).souslin N hMN hT hY

/-- Localization for the widths of a larger model gives localization for the widths of the first
model. -/
private theorem localizesIn_mono {W : Set ZFSet.{u}} {𝓑 : (ℕ → ℕ) → Prop}
    (hMN : M.carrier ⊆ N.carrier) (h : LocalizesIn (widths N.carrier) 𝓑 N.carrier W) :
    LocalizesIn (widths M.carrier) 𝓑 N.carrier W :=
  fun c γ hγ hg h1 hw X hX ↦ h c γ ⟨hMN hγ.mem, hγ.func, hγ.val⟩ hg h1 hw X (hMN hX)

/-- The posets localize functions. -/
theorem localizes : ∀ H (hH : IsGeneric (K.clubPoset N.carrier hMN hc hg) H),
    LocalizesIn (widths M.carrier) (CreatureQSet.Bound M.carrier) N.carrier
      (N.extend _ hH).carrier :=
  K.of_trees hMN hc hg (Φ := fun Q ↦ ∀ H (hH : IsGeneric Q H), LocalizesIn (widths M.carrier)
      (CreatureQSet.Bound M.carrier) N.carrier (N.extend _ hH).carrier)
    (fun D _ _ hT hY H hH ↦ localizesIn_mono hMN ((treeFacts D).localizes N subset_rfl hT hY _
      (fun _ hb ↦ hb.prod_le.mono fun _ h _ ↦ h) H hH))
    fun hT hY ↦ (treeFacts K.D).localizes N hMN hT hY _ fun _ hb ↦ hb.prod_le.mono fun _ h _ ↦ h

/-- If the described family avoids slaloms, then the graphs of its functions are split according to
the described set. -/
theorem splits (h : K.Good N.carrier c g) :
    ∀ H (hH : IsGeneric (K.clubPoset N.carrier hMN hc hg) H), ∃ Δ ∈ (N.extend _ hH).carrier,
      Splits (aleph1In M.carrier) (K.fam c g) Δ (target (aleph1In M.carrier) c g) := by
  rw [clubPoset, dite_eq_left h]
  intro H hH
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} := ⟨fun _ h ↦ h, fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩⟩
  have hs (n : ℕ) : Num.s' n ≤ Num.s n := by
    rw [← Num.s'_mul]
    exact Nat.le_mul_of_pos_left _ ((Nat.succ_pos n).trans_le (Num.lt_s' n))
  obtain ⟨Δ, hΔ, -, h'⟩ := (treeFacts (K.famParams hMN hc hg h)).splits N subset_rfl _ _
    ⟨rfl, h.2.mono hs⟩ hωi H hH
  exact ⟨Δ, hΔ, fun l hl ↦ (h' l (h.1.symm ▸ hl)).mono fun j hj ↦ hj (zfNat_mem_omega j)⟩

end ClubData

end TopologyByExample.Forcing.LevelCoding
