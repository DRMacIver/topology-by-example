/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenMatch
public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Matching small families of finite conditions in a Cohen extension

Let `κ` be a regular limit cardinal of the ground model, and let `α` be an element of `κ`. In the
extension by `κ` Cohen reals, consider a family, indexed by `α`, of sequences of pairwise disjoint
finite partial functions from `α` to two elements. Then there is one subset of `α` whose
characteristic function extends a member of each of these sequences: the coordinates used by names
for the family are bounded in `κ`, and the first bits of later coordinates give the subset.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FiniteMatch

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry CohenMatch

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every smaller cardinal can be moved above a given element of a regular uncountable cardinal. -/
theorem exists_shift {κ γ μ : ZFSet.{u}} (hκ : κ ∈ M) (hreg : IsRegularCardinalIn M κ)
    (hω : ZFSet.omega ∈ κ) (hγ : γ ∈ κ) (hμ : μ ∈ κ) :
    ∃ j ∈ M, IsInjection μ κ j ∧ ∀ η ∈ μ, apply j η ∉ γ := by
  have hX : κ \ γ ∈ M := sdiff_mem hκ (trans hκ hγ)
  have hW : μ ∈ M := trans hκ hμ
  have hκo := hreg.1.1
  have hno : ¬ HasInjectionIn M (κ \ γ) μ := by
    intro hi
    obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hκ hreg hω hX
      (fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1) ⟨_, hμ, hi⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hβ) (hκo.mem hγ) with h | h | h
    · exact ZFSet.mem_asymm h (hb γ (ZFSet.mem_sdiff.mpr ⟨hγ, ZFSet.mem_irrefl _⟩))
    · exact ZFSet.mem_irrefl _ (hb β (ZFSet.mem_sdiff.mpr ⟨hβ, h ▸ ZFSet.mem_irrefl _⟩))
    · exact ZFSet.mem_irrefl _ (hb β (ZFSet.mem_sdiff.mpr ⟨hβ, ZFSet.mem_asymm h⟩))
  have hs := cardSuccIn_mem hW
  obtain ⟨j, hj, hji⟩ := hasInjectionIn_trans hW hs hX
    (hasInjectionIn_of_subset hW ((isOrdinal_cardSuccIn hW).isTransitive _
      (mem_cardSuccIn_of_isOrdinal hW (hκo.mem hμ))))
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hX hW hno)
  refine ⟨j, hj, ⟨⟨fun p hp ↦ ?_, hji.1.2⟩, fun x hx y hy z hz h1 h2 ↦ hji.2 x hx y hy z
    (ZFSet.pair_mem_prod.mp (hji.1.1 h1)).2 h1 h2⟩, fun m hm ↦
      (ZFSet.mem_sdiff.mp (apply_mem_codomain hji.1 hm)).2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hji.1.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).1⟩

/-- Disjoint finite sets of coordinates, together with a value for each set, determine a
condition. -/
theorem exists_condition {κ : ZFSet.{u}} (hκ : κ ∈ M) {A B : Set ZFSet.{u}} (hA : A.Finite)
    (hB : B.Finite) (hAκ : ∀ i ∈ A, i ∈ κ) (hBκ : ∀ i ∈ B, i ∈ κ) (hAB : ∀ i ∈ A, i ∉ B) :
    ∃ e ∈ (cohenPoset M κ hκ).P, ∀ i n b, Bit e i n b ↔
      n = zfNat 0 ∧ (i ∈ A ∧ b = zfNat 1 ∨ i ∈ B ∧ b = zfNat 0) := by
  let T : Set ZFSet.{u} := (fun i ↦ ZFSet.pair (ZFSet.pair i (zfNat 0)) (zfNat 1)) '' A ∪
    (fun i ↦ ZFSet.pair (ZFSet.pair i (zfNat 0)) (zfNat 0)) '' B
  have hT {i n b : ZFSet.{u}} : ZFSet.pair (ZFSet.pair i n) b ∈ T ↔
      n = zfNat 0 ∧ (i ∈ A ∧ b = zfNat 1 ∨ i ∈ B ∧ b = zfNat 0) := by
    constructor
    · rintro (⟨a, ha, h⟩ | ⟨a, ha, h⟩)
      · obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨rfl, .inl ⟨ha, rfl⟩⟩
      · obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        exact ⟨rfl, .inr ⟨ha, rfl⟩⟩
    · rintro ⟨rfl, ⟨ha, rfl⟩ | ⟨ha, rfl⟩⟩
      · exact .inl ⟨_, ha, rfl⟩
      · exact .inr ⟨_, ha, rfl⟩
  have hTP {x : ZFSet.{u}} (hx : x ∈ T) :
      x ∈ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) := by
    rcases hx with ⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAκ a ha, zfNat_mem_omega 0⟩,
        zfNat_mem_iff.mpr (by decide)⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hBκ a ha, zfNat_mem_omega 0⟩,
        zfNat_mem_iff.mpr (by decide)⟩
  have hprod : ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) ∈ M :=
    prod_mem (prod_mem hκ omega_mem) (trans omega_mem (zfNat_mem_omega 2))
  have hfin : T.Finite := (hA.image _).union (hB.image _)
  obtain ⟨e, he, _, hmem⟩ := exists_isFiniteIn_of_finite (M := M) hfin fun x hx ↦
    trans hprod (hTP hx)
  refine ⟨e, (mem_cohenPoset_P hκ).mpr ⟨he, fun x hx ↦ hTP ((hmem x).mp hx),
    ⟨fun x hx ↦ ?_, fun x y z hy hz ↦ ?_⟩,
    isFiniteIn_of_finite (dom_mem he) (finite_dom (hfin.subset fun x hx ↦ (hmem x).mp hx))⟩,
    fun i n b ↦ (hmem _).trans hT⟩
  · rcases (hmem x).mp hx with ⟨a, _, rfl⟩ | ⟨a, _, rfl⟩
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, _, rfl⟩
  · have hx := (ZFSet.pair_mem_prod.mp (hTP ((hmem _).mp hy))).1
    obtain ⟨i, _, n, _, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨_, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩ := hT.mp ((hmem _).mp hy) <;>
      obtain ⟨_, ⟨h2, rfl⟩ | ⟨h2, rfl⟩⟩ := hT.mp ((hmem _).mp hz)
    · rfl
    · exact absurd h2 (hAB i h1)
    · exact absurd h1 (hAB i h2)
    · rfl

/-- The first bits of the condition `v` are given by the sections of `R` and `S` at `d`. -/
def Codes (α R S d v : ZFSet.{u}) : Prop :=
  ∀ η ∈ α, (Bit v η (zfNat 0) (zfNat 1) ↔ ZFSet.pair d η ∈ R) ∧
    (Bit v η (zfNat 0) (zfNat 0) ↔ ZFSet.pair d η ∈ S)

/-- Coding is definable. -/
theorem codes_def {α R S : ZFSet.{u}} (hα : α ∈ M) (hR : R ∈ M) (hS : S ∈ M) :
    Definable2 M (Codes α R S) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have ho : ZFSet.omega ∈ M := omega_mem
  have h0 := ht ho (zfNat_mem_omega 0)
  have h1 := ht ho (zfNat_mem_omega 1)
  exact DefinablePred.ball_const ht hα
    ((((((bit_def 4 2 1 0).spec h1).spec h0)).iff
      (Delta0Pred.pair_mem_const ht hn hR 1 0).toDefinable).and
        (((((bit_def 4 2 1 0).spec h0).spec h0)).iff
          (Delta0Pred.pair_mem_const ht hn hS 1 0).toDefinable))

/-- The first bits of `v`, moved along `j`, are first bits of `r`. -/
def Moved (α j v r : ZFSet.{u}) : Prop :=
  ∀ η ∈ α, (Bit v η (zfNat 0) (zfNat 1) → ∃ i, ZFSet.pair η i ∈ j ∧ Bit r i (zfNat 0) (zfNat 1)) ∧
    (Bit v η (zfNat 0) (zfNat 0) → ∃ i, ZFSet.pair η i ∈ j ∧ Bit r i (zfNat 0) (zfNat 0))

/-- Moving bits is definable. -/
theorem moved_def {α j : ZFSet.{u}} (hα : α ∈ M) (hj : j ∈ M) : Definable2 M (Moved α j) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have ho : ZFSet.omega ∈ M := omega_mem
  have h0 := ht ho (zfNat_mem_omega 0)
  have h1 := ht ho (zfNat_mem_omega 1)
  have key {o : ZFSet.{u}} (h : o ∈ M) : DefinablePred M (fun ρ ↦
      Bit (ρ 1) (ρ 0) (zfNat 0) o → ∃ i, ZFSet.pair (ρ 0) i ∈ j ∧ Bit (ρ 2) i (zfNat 0) o) := by
    have h2 : DefinablePred M (fun ρ ↦ ∃ i ∈ M, ZFSet.pair (ρ 0) i ∈ j ∧
        Bit (ρ 2) i (zfNat 0) o) :=
      DefinablePred.ex ((Delta0Pred.pair_mem_const ht hn hj 1 0).toDefinable.and
        (((bit_def 5 2 1 0).spec h).spec h0))
    refine (((bit_def 3 2 1 0).spec h).spec h0).imp (h2.of_iff fun ρ _ ↦
      ⟨fun ⟨i, _, h⟩ ↦ ⟨i, h⟩, fun ⟨i, h⟩ ↦ ⟨i, snd_mem (ht hj h.1), h⟩⟩)
  exact DefinablePred.ball_const ht hα ((key h1).and (key h0))

end Ground

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
  (hreg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)

/-- The conditions which decide one member of the row `ξ` and move it along `j`. -/
def Decides (P : ForcingPoset M.carrier) (α V H j ξ r : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∃ v ∈ V,
    (∃ a ∈ P.P, ZFSet.pair (ZFSet.pair (ZFSet.pair ξ k) v) a ∈ H ∧ P.Le r a) ∧ Moved α j v r

/-- Deciding a member of a row is definable. -/
theorem decides_def (P : ForcingPoset M.carrier) {α V H j ξ : ZFSet.{u}} (hα : α ∈ M.carrier)
    (hV : V ∈ M.carrier) (hH : H ∈ M.carrier) (hj : j ∈ M.carrier) (hξ : ξ ∈ M.carrier) :
    Definable1 M.carrier (Decides M P α V H j ξ) := by
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  have hq : DefinablePred M.carrier (fun ρ ↦
      ZFSet.pair (ZFSet.pair (ZFSet.pair ξ (ρ 2)) (ρ 1)) (ρ 0) ∈ H) := by
    have h : DefinablePred M.carrier (fun ρ ↦ ∃ t ∈ M.carrier, t = ZFSet.pair ξ (ρ 2) ∧
        Bit H t (ρ 1) (ρ 0)) :=
      DefinablePred.ex (((Delta0Pred.isPair ht hn 0 4 1).toDefinable.spec hξ).and
        ((bit_def 0 1 3 2).spec hH))
    exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h, hb⟩ ↦ h ▸ hb,
      fun hb ↦ ⟨_, pair_mem hξ (hρ 2), rfl, hb⟩⟩
  exact DefinablePred.bex_const ht ho (DefinablePred.bex_const ht hV
    ((DefinablePred.bex_const ht P.P_mem (hq.and (P.delta0_le 3 0).toDefinable)).and
      ((moved_def hα hj).reindex fun | 0 => 0 | 1 => 2 | n => n)))

/-- The hypotheses on two sets of triples: they describe sequences, indexed by `α`, of pairwise
disjoint finite partial functions from `α` to two elements. -/
structure IsFamily (α R S : ZFSet.{u}) : Prop where
  /-- The partial functions are finite. -/
  finite : ∀ ξ ∈ α, ∀ k ∈ ZFSet.omega, {η | η ∈ α ∧ (Bit R ξ k η ∨ Bit S ξ k η)}.Finite
  /-- The partial functions in one sequence are disjoint. -/
  disjoint : ∀ ξ ∈ α, ∀ k ∈ ZFSet.omega, ∀ k' ∈ ZFSet.omega, ∀ η ∈ α,
    (Bit R ξ k η ∨ Bit S ξ k η) → (Bit R ξ k' η ∨ Bit S ξ k' η) → k = k'
  /-- No place has two values. -/
  consistent : ∀ ξ ∈ α, ∀ k ∈ ZFSet.omega, ∀ η ∈ α, Bit R ξ k η → ¬ Bit S ξ k η

include hG in
/-- Every element of the filter has an extension which decides a member of the row. -/
theorem exists_decides {H j γ α μ F ξ p R S : ZFSet.{u}} (hμ : μ ∈ M.carrier)
    (hαμ : α ⊆ μ) (hj : IsInjection μ κ j)
    (hjγ : ∀ m ∈ μ, apply j m ∉ γ)
    (hb : ∀ d a, ZFSet.pair d a ∈ H → ∀ i n b, Bit a i n b → i ∈ γ)
    (hhit : ∀ d ∈ ZFSet.prod (ZFSet.prod α ZFSet.omega) (cohenPoset M.carrier μ hμ).P,
      (d ∈ F ↔ ∃ a ∈ G, ZFSet.pair d a ∈ H))
    (hF : ∀ d v, d ∈ ZFSet.prod α ZFSet.omega → v ∈ (cohenPoset M.carrier μ hμ).P →
      (ZFSet.pair d v ∈ F ↔ Codes α R S d v))
    (hRS : IsFamily α R S) (hξ : ξ ∈ α)
    (hp : p ∈ G) : ∃ r ∈ (cohenPoset M.carrier κ hκ).P, (cohenPoset M.carrier κ hκ).Le r p ∧
      Decides M (cohenPoset M.carrier κ hκ) α (cohenPoset M.carrier μ hμ).P H j ξ r := by
  have hpP := hG.subset hp
  obtain ⟨k, hk⟩ : ∃ k : ℕ, ∀ η ∈ α, (Bit R ξ (zfNat k) η ∨ Bit S ξ (zfNat k) η) →
      ∀ b, ¬ Bit p (apply j η) (zfNat 0) b := by
    by_contra hc
    push Not at hc
    choose η hη hRSη b hηb using hc
    refine Set.infinite_range_of_injective (f := fun k ↦
      ZFSet.pair (ZFSet.pair (apply j (η k)) (zfNat.{u} 0)) (b k)) (fun k l h ↦ ?_)
      ((finite_bits hκ hpP).subset ?_)
    · have h1 : apply j (η k) = apply j (η l) := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).1
      have h2 : η k = η l := hj.2 _ (hαμ (hη k)) _ (hαμ (hη l)) _
        (apply_mem_codomain hj.1 (hαμ (hη k))) (graph hj.1 (hαμ (hη k)))
        (h1 ▸ graph hj.1 (hαμ (hη l)))
      exact zfNat_injective (hRS.disjoint ξ hξ _ (zfNat_mem_omega k) _ (zfNat_mem_omega l) _ (hη k)
        (hRSη k) (h2 ▸ hRSη l))
    · rintro _ ⟨k, rfl⟩
      exact hηb k
  have hkω := zfNat_mem_omega.{u} k
  have hd := ZFSet.pair_mem_prod.mpr ⟨hξ, hkω⟩
  have hfin := hRS.finite ξ hξ _ hkω
  let A : Set ZFSet.{u} := {η | η ∈ α ∧ Bit R ξ (zfNat k) η}
  let B : Set ZFSet.{u} := {η | η ∈ α ∧ Bit S ξ (zfNat k) η}
  have hA : A.Finite := hfin.subset fun η h ↦ ⟨h.1, .inl h.2⟩
  have hB : B.Finite := hfin.subset fun η h ↦ ⟨h.1, .inr h.2⟩
  have hAB : ∀ η ∈ A, η ∉ B := fun η h h' ↦ hRS.consistent ξ hξ _ hkω η h.1 h.2 h'.2
  have h01 : zfNat.{u} 1 ≠ zfNat 0 := zfNat_ne_of_ne one_ne_zero
  obtain ⟨v, hv, hvb⟩ := exists_condition hμ hA hB (fun η h ↦ hαμ h.1) (fun η h ↦ hαμ h.1) hAB
  have hvA {η : ZFSet.{u}} : Bit v η (zfNat 0) (zfNat 1) ↔ η ∈ A := by
    rw [hvb, and_iff_right rfl]
    exact ⟨fun h ↦ h.elim And.left fun h ↦ absurd h.2 h01, fun h ↦ .inl ⟨h, rfl⟩⟩
  have hvB {η : ZFSet.{u}} : Bit v η (zfNat 0) (zfNat 0) ↔ η ∈ B := by
    rw [hvb, and_iff_right rfl]
    exact ⟨fun h ↦ h.elim (fun h ↦ absurd h.2.symm h01) And.left, fun h ↦ .inr ⟨h, rfl⟩⟩
  have hc : Codes α R S (ZFSet.pair ξ (zfNat k)) v := fun η hη ↦
    ⟨hvA.trans (and_iff_right hη), hvB.trans (and_iff_right hη)⟩
  obtain ⟨a, ha, haH⟩ := (hhit _ (ZFSet.pair_mem_prod.mpr ⟨hd, hv⟩)).mp ((hF _ _ hd hv).mpr hc)
  obtain ⟨s, hs, hsp, hsa⟩ := hG.directed hp ha
  have hpa := compatible_union hκ ⟨s, hG.subset hs, hsp, hsa⟩
  have hjκ {η : ZFSet.{u}} (hη : η ∈ α) : apply j η ∈ κ := apply_mem_codomain hj.1 (hαμ hη)
  obtain ⟨e, he, heb⟩ := exists_condition hκ (hA.image (apply j)) (hB.image (apply j))
    (by rintro _ ⟨η, hη, rfl⟩; exact hjκ hη.1) (by rintro _ ⟨η, hη, rfl⟩; exact hjκ hη.1) (by
      rintro _ ⟨η, hη, rfl⟩ ⟨η', hη', h⟩
      refine hAB η hη ?_
      rwa [hj.2 η (hαμ hη.1) η' (hαμ hη'.1) _ (hjκ hη.1) (graph hj.1 (hαμ hη.1))
        (h ▸ graph hj.1 (hαμ hη'.1))])
  have hsupp {i n b : ZFSet.{u}} (h : Bit e i n b) : n = zfNat 0 ∧ ∃ η ∈ α, i = apply j η ∧
      (Bit R ξ (zfNat k) η ∨ Bit S ξ (zfNat k) η) := by
    obtain ⟨h0, ⟨⟨η, hη, rfl⟩, -⟩ | ⟨⟨η, hη, rfl⟩, -⟩⟩ := (heb i n b).mp h
    · exact ⟨h0, η, hη.1, rfl, .inl hη.2⟩
    · exact ⟨h0, η, hη.1, rfl, .inr hη.2⟩
  have hc : (cohenPoset M.carrier κ hκ).Compat (p ∪ a) e := by
    refine compatible_of_bits hκ hpa he fun i n u v hu hv ↦ ?_
    obtain ⟨rfl, η, hη, rfl, h'⟩ := hsupp hv
    rcases ZFSet.mem_union.mp hu with h | h
    · exact absurd h (hk _ hη h' _)
    · exact absurd (hb _ _ haH _ _ _ h) (hjγ _ (hαμ hη))
  have hr := compatible_union hκ hc
  have hle {q : ZFSet.{u}} (hq : q ∈ (cohenPoset M.carrier κ hκ).P) (h : q ⊆ p ∪ a ∪ e) :
      (cohenPoset M.carrier κ hκ).Le (p ∪ a ∪ e) q := (cohenPoset_le_iff hκ).mpr ⟨hr, hq, h⟩
  have her {x : ZFSet.{u}} (hx : x ∈ e) : x ∈ p ∪ a ∪ e := ZFSet.mem_union.mpr (.inr hx)
  refine ⟨_, hr, hle hpP fun x hx ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx))),
    _, hkω, v, hv, ⟨a, hG.subset ha, haH, hle (hG.subset ha) fun x hx ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hx)))⟩, fun η hη ↦
      ⟨fun h ↦ ⟨_, graph hj.1 (hαμ hη), her ((heb _ _ _).mpr
        ⟨rfl, .inl ⟨⟨η, hvA.mp h, rfl⟩, rfl⟩⟩)⟩,
      fun h ↦ ⟨_, graph hj.1 (hαμ hη), her ((heb _ _ _).mpr
        ⟨rfl, .inr ⟨⟨η, hvB.mp h, rfl⟩, rfl⟩⟩)⟩⟩⟩

end TopologyByExample.OpenProblems.Resolved.FiniteMatch
