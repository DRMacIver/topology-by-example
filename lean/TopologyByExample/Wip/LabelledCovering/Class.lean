/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Linked
public import TopologyByExample.Wip.LabelledCovering.NarrowStep
public import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.IndependentSplitting.StageFormula
import all TopologyByExample.Forcing.QSetIteration.Class

/-!
# The iterands of the iteration

At a limit stage the iteration uses the finite partial functions from `ω₁` to `2`. At the stage
after `a` a function in the ground model gives a name for a relation on `ω₁`. If the value of this
name is a strongly linked preorder, then it is the iterand. Otherwise the iterand is the poset of
sequences which avoid narrow sets.

* `Strong`: strongly linked preorders. These have a linked colouring with directed classes, and
  finite sets of pairwise compatible conditions have lower bounds.
* `Strong.finLinked`: they are finitely linked.
* `IsRowStage`, `exists_rowStage_formula`: the property of the iterands and its formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber Hechler Narrow

/-- The colouring `c` and the labelling `l` witness that the relation `R` is a strongly linked
preorder with largest element `∅`. -/
structure Strong (d : EscapeData.{u}) (Fn R c l : ZFSet.{u}) : Prop where
  linked : Linked d R c l
  directed : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ ξ ∈ d.W, ∀ η ∈ d.W, ZFSet.pair ξ n ∈ c →
    ZFSet.pair η n ∈ c → ∃ ζ ∈ d.W, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  helly : ∀ A ∈ Fn, (∀ ξ ∈ A, ∀ η ∈ A, ∃ ρ ∈ d.W, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R) →
    ∃ ρ ∈ d.W, ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ R
  refl : ∀ ξ ∈ d.W, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ d.W, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ ∈ d.W, ∀ η ∈ d.W, ∀ ζ ∈ d.W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R

variable {N : Set ZFSet.{u}} [TransitiveModel N] {d : EscapeData.{u}} {Fn R c l V : ZFSet.{u}}

/-- Strongly linked preorders are finitely linked. -/
theorem Strong.finLinked (h : Strong d Fn R c l) (hW : d.W ∈ N)
    (hFn : Fn = b3FinSubsetsIn N d.W) : FinLinked d.W d.Z d.F Fn R c l := by
  refine ⟨h.linked.colour, h.linked.label, fun ζ hζ η hη hle n hn hηn z hz hηz ↦ ?_⟩
  obtain ⟨O, hO, ha, hc⟩ := h.linked.compat ζ hζ η hη hle n hn hηn z hz hηz
  refine ⟨O, hO, ha, fun A hA hAl ↦ ?_⟩
  subst hFn
  have hAW := fin_subset hW hA
  obtain ⟨A', hA', hAm⟩ := exists_fin (M := N) hW ((finite_of_mem_fin hW hA).insert ζ)
    fun x hx ↦ hx.elim (· ▸ hζ) (hAW ·)
  have key (ξ : ZFSet.{u}) (hξ : ξ ∈ A) : ∃ ρ ∈ d.W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ ξ ∈ R := by
    obtain ⟨h1, z', hz', h2, h3⟩ := hAl ξ hξ
    exact hc ξ (hAW hξ) h1 z' hz' h2 h3
  obtain ⟨ρ, hρ, h1⟩ := h.helly A' hA' fun ξ hξ η' hη' ↦ by
    rcases (hAm ξ).mp hξ with rfl | hξ <;> rcases (hAm η').mp hη' with rfl | hη'
    · exact ⟨_, hζ, h.refl _ hζ, h.refl _ hζ⟩
    · exact key η' hη'
    · obtain ⟨ρ, hρ, h1, h2⟩ := key ξ hξ
      exact ⟨ρ, hρ, h2, h1⟩
    · obtain ⟨ρ, hρ, -, h1, h2⟩ := h.directed n hn ξ (hAW hξ) η' (hAW hη') (hAl ξ hξ).1
        (hAl η' hη').1
      exact ⟨ρ, hρ, h1, h2⟩
  exact ⟨ρ, hρ, h1 ζ ((hAm ζ).mpr (.inl rfl)), fun ξ hξ ↦ h1 ξ ((hAm ξ).mpr (.inr hξ))⟩

/-- Strongly linked preorders have a centring. -/
theorem Strong.exists_centring (h : Strong d Fn R c l) (hW : d.W ∈ N) (hc : c ∈ N) :
    ∃ I J, IsCentring N d.W R I J := by
  have hw := omega_mem (M := N)
  let I := ZFSet.sep (fun n ↦ ∃ ξ ∈ d.W, ZFSet.pair ξ n ∈ c) ZFSet.omega
  have hm {n ξ : ZFSet.{u}} : ZFSet.pair n ξ ∈ ZFSet.pairSep (fun n ξ ↦ ZFSet.pair ξ n ∈ c)
      ZFSet.omega d.W ↔ n ∈ (ZFSet.omega : ZFSet.{u}) ∧ ξ ∈ d.W ∧ ZFSet.pair ξ n ∈ c :=
    Filling.pair_mem_pairSep
  have hI : I ∈ N := sep_mem_of_definable (by tvdef) hw
  refine ⟨I, _, hI, pairSep_mem (P := fun n ξ ↦ ZFSet.pair ξ n ∈ c) (by tvdef) hw hW,
    hasInjectionIn_of_subset hI ZFSet.sep_subset, fun ξ hξ ↦ ?_, fun n hn ↦ ?_,
      fun n hn ξ hξ η hη h1 h2 ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := h.linked.colour.2 ξ hξ
    have hnω := (ZFSet.pair_mem_prod.mp (h.linked.colour.1 hn)).2
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hnω, ξ, hξ, hn⟩, hm.mpr ⟨hnω, hξ, hn⟩⟩
  · obtain ⟨hnω, ξ, hξ, h1⟩ := ZFSet.mem_sep.mp hn
    exact ⟨ξ, hξ, hm.mpr ⟨hnω, hξ, h1⟩⟩
  · obtain ⟨hnω, -, h1⟩ := hm.mp h1
    obtain ⟨ζ, hζ, h3, h4⟩ := h.directed n hnω ξ hξ η hη h1 (hm.mp h2).2.2
    exact ⟨ζ, hζ, hm.mpr ⟨hnω, hζ, h3⟩, h4⟩

/-- The relation is strongly linked in the model `N`. -/
def IsStrong (d : EscapeData.{u}) (Fn : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  ∃ c ∈ N, ∃ l ∈ N, Strong d Fn R c l

/-- The iterand `R` is the relation `V` if this is strongly linked, and a copy of the poset of
sequences which avoid narrow sets otherwise. -/
def Chosen (d : EscapeData.{u}) (Fn lev : ZFSet.{u}) (N : Set ZFSet.{u}) (O V R : ZFSet.{u}) :
    Prop :=
  (IsStrong d Fn N V ∧ R = V) ∨
    (¬ IsStrong d Fn N V ∧ ∃ k ∈ N, IsCopy N ZFSet.omega FS lev R O k)

variable {M : CTM.{u}}

/-- The property of the iterand at the stage `α`. -/
def IsRowStage (S : Setup M) (d : EscapeData.{u}) (lev : ZFSet.{u}) (N : Set ZFSet.{u})
    [TransitiveModel N] (g α R : ZFSet.{u}) : Prop :=
  (IsLim α ∧ IsCohenOrder M S.c R) ∨
    ∃ a ∈ α, α = insert a a ∧ ∃ F₀ ∈ N, ZFSet.pair a F₀ ∈ S.raw ∧
      Chosen d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) lev N (aleph1In M.carrier)
        (fsEvalRel M.carrier F₀ g) R

/-! ### The formula -/

private theorem strong_def : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    ∃ c ∈ T, ∃ l ∈ T, ((ZFSet.IsFunc (ρ 1) (ρ 5) c ∧ ZFSet.IsFunc (ρ 1) (ρ 2) l ∧
    ∀ ζ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 → ∀ n ∈ ρ 5, ZFSet.pair η n ∈ c →
      ∀ z ∈ ρ 2, ZFSet.pair η z ∈ l → ∃ O ∈ ρ 3, Avoids O z ∧
        ∀ ξ ∈ ρ 1, ZFSet.pair ξ n ∈ c → ∀ z' ∈ ρ 2, ZFSet.pair ξ z' ∈ l → Avoids O z' →
          ∃ r ∈ ρ 1, ZFSet.pair r ζ ∈ ρ 0 ∧ ZFSet.pair r ξ ∈ ρ 0) ∧
    (∀ n ∈ ρ 5, ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
      ∃ ζ ∈ ρ 1, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ ρ 0 ∧ ZFSet.pair ζ η ∈ ρ 0) ∧
    (∀ A ∈ ρ 4, (∀ ξ ∈ A, ∀ η ∈ A, ∃ r ∈ ρ 1, ZFSet.pair r ξ ∈ ρ 0 ∧ ZFSet.pair r η ∈ ρ 0) →
      ∃ r ∈ ρ 1, ∀ ξ ∈ A, ZFSet.pair r ξ ∈ ρ 0) ∧
    (∀ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧ (∀ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 6) ∈ ρ 0) ∧
    ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
      ZFSet.pair ξ ζ ∈ ρ 0)) :=
  ((pureDelta0_linked.toPureFormula.reindex
    (fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 3 | 4 => 4 | 5 => 5 | _ => 7)).and
  ((PureDelta0.ball 7 (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 2 4).imp
    ((PureDelta0.pair_mem 0 2 4).imp (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 3 5).and
      ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))))))))).toPureFormula.and
  ((PureDelta0.ball 6 ((PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.bex 6
    ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))))).imp
      (PureDelta0.bex 4 (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 5))))).toPureFormula.and
  ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 3)).toPureFormula.and
  ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 9 3)).toPureFormula.and
  (PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 1 5).imp
    ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.pair_mem 2 0 5)))))).toPureFormula))))).ex.ex

omit [TransitiveModel N] in
private theorem isStrong_iff : IsStrong d Fn N R ↔
    ∃ c ∈ N, ∃ l ∈ N, ((ZFSet.IsFunc d.W ZFSet.omega c ∧ ZFSet.IsFunc d.W d.Z l ∧
    ∀ ζ ∈ d.W, ∀ η ∈ d.W, ZFSet.pair ζ η ∈ R → ∀ n ∈ ZFSet.omega, ZFSet.pair η n ∈ c →
      ∀ z ∈ d.Z, ZFSet.pair η z ∈ l → ∃ O ∈ d.F, Avoids O z ∧
        ∀ ξ ∈ d.W, ZFSet.pair ξ n ∈ c → ∀ z' ∈ d.Z, ZFSet.pair ξ z' ∈ l → Avoids O z' →
          ∃ r ∈ d.W, ZFSet.pair r ζ ∈ R ∧ ZFSet.pair r ξ ∈ R) ∧
    (∀ n ∈ ZFSet.omega, ∀ ξ ∈ d.W, ∀ η ∈ d.W, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
      ∃ ζ ∈ d.W, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ∧
    (∀ A ∈ Fn, (∀ ξ ∈ A, ∀ η ∈ A, ∃ r ∈ d.W, ZFSet.pair r ξ ∈ R ∧ ZFSet.pair r η ∈ R) →
      ∃ r ∈ d.W, ∀ ξ ∈ A, ZFSet.pair r ξ ∈ R) ∧
    (∀ ξ ∈ d.W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ d.W, ZFSet.pair ξ ∅ ∈ R) ∧
    ∀ ξ ∈ d.W, ∀ η ∈ d.W, ∀ ζ ∈ d.W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
      ZFSet.pair ξ ζ ∈ R) :=
  exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
    ⟨fun h ↦ ⟨⟨h.linked.colour, h.linked.label, h.linked.compat⟩, h.directed, h.helly, h.refl,
      h.top, h.trans⟩,
      fun ⟨⟨h1, h2, h3⟩, h4, h5, h6, h7, h8⟩ ↦ ⟨⟨h1, h2, h3⟩, h4, h5, h6, h7, h8⟩⟩

/-- The parameters of the iteration as a list. -/
noncomputable def rowParams (S : Setup M) (d : EscapeData.{u}) (lev : ZFSet.{u}) : List ZFSet.{u} :=
  [S.c, cohen M.carrier, S.raw, ZFSet.pair ZFSet.omega (ZFSet.pair FS lev), d.Z, d.F,
    b3FinSubsetsIn M.carrier (aleph1In M.carrier), ZFSet.omega, ∅]

/-- The iterands are described by a first-order formula. -/
theorem exists_rowStage_formula (M : CTM.{u}) :
    ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
      PureFormula Φ ∧ ∀ (S : Setup M) (d : EscapeData.{u}) (lev : ZFSet.{u}) (N : Set ZFSet.{u})
        [TransitiveModel N], M.carrier ⊆ N → d.W = aleph1In M.carrier → lev ∈ M.carrier →
        ∀ R, ∀ g ∈ N, ∀ α,
          (Φ N (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple (rowParams S d lev)))) ↔
            IsRowStage S d lev N g α R) := by
  obtain ⟨Θ, hΘ, hspec⟩ := Narrow.exists_property.{u}
  have h1 := (limRaw_def.{u} 9).and (cohenRaw_def 12 7 8 10)
  have h2 := strong_def.{u}.reindex
    (fun | 0 => 0 | 1 => 15 | 2 => 7 | 3 => 6 | 4 => 5 | 5 => 4 | _ => 3)
  have h4 := (h2.and (eq_def 13 0)).or (h2.not.and
    (hΘ.reindex (fun | 0 => 13 | 1 => 15 | _ => 8)))
  have h3 := PureFormula.bex 9 ((insert_def.{u} 0 0 10).and
    (PureFormula.ex (((PureDelta0.pair_mem 1 0 8).toPureFormula).and
      (PureFormula.ex ((valueRaw_def 0 1 14 15).and h4)))))
  obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula (h1.or h3) 10
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun S d lev N _ hs hdW hlev R g hg α ↦ ?_⟩
  have he : (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple (rowParams S d lev)))) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple (α :: rowParams S d lev))
        (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple (rowParams S d lev)))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  simp only [he]
  refine (h N _ _ rfl).trans (or_congr (and_congr limRaw_iff Iff.rfl) ?_)
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun F₀ ↦ and_congr_right fun _ ↦ and_congr_right fun hF ↦ ?_
  have hF₀ : F₀ ∈ fsNicePreorders M.carrier := (ZFSet.pair_mem_prod.mp (S.raw_func.1 hF)).2
  have hS := fsEvalRel_mem_ext (N := N) hs hF₀ hg
  have he (V : ZFSet.{u}) : (envCons V (envCons F₀ (envCons a
      (tupleEnv (α :: rowParams S d lev) (stageEnv R g (aleph1In M.carrier)
        (ZFSet.pair α (tuple (rowParams S d lev)))))))) ∘
          (fun | 0 => 13 | 1 => 15 | _ => 8 : ℕ → ℕ) =
      FSBook.env R (aleph1In M.carrier) (ZFSet.pair ZFSet.omega (ZFSet.pair FS lev)) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  simp only [he]
  have hst (V : ZFSet.{u}) := isStrong_iff (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (N := N) (R := V)
  rw [hdW] at hst
  constructor
  · rintro ⟨V, -, h1, h2⟩
    obtain rfl : V = fsEvalRel M.carrier F₀ g := (valueRaw_iff hF₀).mp h1
    rcases h2 with ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact .inl ⟨(hst _).mpr h2, h3⟩
    · exact .inr ⟨mt (hst _).mp h2, (hspec N _ _ _ (hs hlev)).mp h3⟩
  · intro h2
    refine ⟨_, hS, (valueRaw_iff hF₀).mpr rfl, ?_⟩
    rcases h2 with ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact .inl ⟨(hst _).mp h2, h3⟩
    · exact .inr ⟨mt (hst _).mpr h2, (hspec N _ _ _ (hs hlev)).mpr h3⟩

end TopologyByExample.IndependentSplitting.Labelled
