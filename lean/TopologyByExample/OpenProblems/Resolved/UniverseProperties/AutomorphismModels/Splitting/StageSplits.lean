/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Split
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageReflect
import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.Internal.Selector

/-!
# Splitting at closed stages

Consider an iteration with finite supports of length `ω₂` over a model of GCH and the diamond
principle for stationary systems, such that in the last model `ℵ₁` nowhere dense sets do not cover
Cantor space. Suppose that the last model splits the unfilled towers of all stages in a stationary
class of stages of uncountable cofinality, in the sense of `SplitsTowers`. Then the sets on which an
automorphism of the last
model is not induced split outside countable towers, in the last model (`splits_top`) and at all
stages which pass a closure test (`exists_splitTest`). So for each automorphism of the last model
which is not induced by a relation there is a stage `α < ω₂` at which its restriction is computed
from the guess and which contains a tower which defeats all names (`exists_codedRun_stage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

/-- A function which reflects to a model acts there as a definable automorphism. -/
theorem ReflectsTo.autIn {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
    (h : ReflectsTo N F) (hF : Forcing.IsFunction F) : AutIn N (ofFun F) := by
  obtain ⟨h1, h2, h3⟩ := h.partialAut hF
  refine ⟨h1, h2, h3, fun T hT ↦ (ofFun_sterm h.mem h.func hT).of_iff fun ρ hρ ↦ ?_⟩
  dsimp only
  rw [h.ofFun_below hF (hT.real_of fun n ↦ hρ (n + 1))]

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E F : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- The last model splits the unfilled towers of all stages of uncountable cofinality with the
property `Z`. -/
@[expose] def SplitsStages (Z : ZFSet.{u} → Prop) : Prop :=
  ∀ ν, ∀ hν : ν ∈ aleph2In M.carrier, CountablyBounded M.carrier ν → Z ν →
    SplitsTowers (St hG (B.index_lt hν)) (St hG B.index_top)

/-- Each closure test is passed by arbitrarily late stages of uncountable cofinality with the
property `Z`. -/
@[expose] def StationaryStages (N : Set ZFSet.{u}) [TransitiveModel N] (Z : ZFSet.{u} → Prop) :
    Prop :=
  ∀ P, ClosureTest N P → ∀ β ∈ aleph2In N, ∃ ν ∈ aleph2In N,
    β ∈ ν ∧ CountablyBounded N ν ∧ ClosedFor P ν ∧ Z ν

theorem stationaryStages_true {N : Set ZFSet.{u}} [TransitiveModel N] :
    StationaryStages N fun _ ↦ True := fun _ hP _ hβ ↦
  let ⟨ν, hν, h1, h2, h3⟩ := hP.exists_closed hβ
  ⟨ν, hν, h1, h2, h3, trivial⟩

/-- Each subset of `ω` in the last model has a number. -/
theorem RealNames.exists_index (hE : RealNames M.carrier E) {X : ZFSet.{u}}
    (hX : X ∈ St hG B.index_top) (hs : X ⊆ ZFSet.omega) :
    ∃ i ∈ aleph2In M.carrier, realAt E (gs (G := G) B.index_top) i = X := by
  have h2 := ground_subset hG B.index_top (aleph2In_mem (M := M.carrier))
  have hXp : X ∈ powersetIn (St hG B.index_top) ZFSet.omega := (mem_powersetIn omega_mem).mpr
    ⟨hX, hs⟩
  have hf : ZFSet.IsFunc (aleph2In M.carrier) (powersetIn (St hG B.index_top) ZFSet.omega)
      (ZFSet.prod (aleph2In M.carrier) {X}) := by
    refine ⟨fun p hp ↦ ?_, fun i hi ↦ ⟨X, ZFSet.pair_mem_prod.mpr
      ⟨hi, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hy ▸ hXp⟩
  obtain ⟨f, -, hff, h⟩ := hE.exists_code hG (prod_mem h2 (singleton_mem hX)) hf
  have h0 : ∅ ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    zero_mem_aleph1
  refine ⟨_, apply_mem_codomain hff h0, (h ∅ h0).trans ?_⟩
  exact ((pair_mem_iff_apply hf h0).mp
    (ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.mem_singleton.mpr rfl⟩)).symm

/-- Two given reals of the last model belong to some closed stage with the property `Z` above a
given one. -/
theorem exists_closed_stage {Z : ZFSet.{u} → Prop} (hZ : StationaryStages M.carrier Z)
    (hE : RealNames M.carrier E) (hCH : CHIn M.carrier)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ClosureTest M.carrier P) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) {α γ : Type} [Coded α] [Coded γ] {X : Set α} {Y : Set γ}
    (hX : FilterMiller.Real (St hG B.index_top) X) (hY : FilterMiller.Real (St hG B.index_top) Y) :
    ∃ ν, ∃ hν : ν ∈ aleph2In M.carrier, β ∈ ν ∧ CountablyBounded M.carrier ν ∧ ClosedFor P ν ∧
      Z ν ∧ FilterMiller.Real (St hG (B.index_lt hν)) X ∧
        FilterMiller.Real (St hG (B.index_lt hν)) Y := by
  obtain ⟨i, hi, hiX⟩ := hE.exists_index hG hX (st_subset X)
  obtain ⟨j, hj, hjY⟩ := hE.exists_index hG hY (st_subset Y)
  have hu := union_mem_of_isOrdinal isOrdinal_aleph2In hβ
    (union_mem_of_isOrdinal isOrdinal_aleph2In hi hj)
  obtain ⟨ν, hν, h1, h2, h3, h4⟩ := hZ _ (hP.and (hE.closureTest hCH)) _ hu
  have ho := isOrdinal_aleph2In.mem hν
  have key {k : ZFSet.{u}} (hk : k ∈ aleph2In M.carrier) (hs : k ⊆ β ∪ (i ∪ j)) : k ∈ ν := by
    rcases (isOrdinal_aleph2In.mem hk).mem_trichotomous (isOrdinal_aleph2In.mem hν) with h | rfl | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hs h1)).elim
    · exact (ZFSet.mem_irrefl _ (hs ((isOrdinal_aleph2In.mem hk).isTransitive _ h h1))).elim
  have hreal {k : ZFSet.{u}} (hk : k ∈ ν) :
      realAt E (gs (G := G) B.index_top) k ∈ St hG (B.index_lt hν) := by
    rw [← hE.realAt_stage hG hν (h3.mono fun _ _ h ↦ h.2) hk]
    exact hE.realAt_mem (ground_subset hG (B.index_lt hν)) (gs_mem hG (B.index_lt hν))
      (isOrdinal_aleph2In.isTransitive _ hν hk)
  refine ⟨ν, hν, key hβ fun _ h ↦ ZFSet.mem_union.mpr (.inl h), h2,
    h3.mono fun _ _ h ↦ h.1, h4, ?_, ?_⟩
  · exact hiX.subst (motive := (· ∈ St hG (B.index_lt hν))) <| hreal (key hi fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h))))
  · exact hjY.subst (motive := (· ∈ St hG (B.index_lt hν))) <| hreal (key hj fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h))))

/-- **Splitting in the last model.** -/
theorem splits_top {Z : ZFSet.{u} → Prop} (hZ : StationaryStages M.carrier Z)
    (hE : RealNames M.carrier E) (hCH : CHIn M.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In (St hG B.index_top)) (hs : SplitsStages hG Z)
    (hFm : F ∈ St hG B.index_top)
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F) :
    Splits (St hG B.index_top) (ofFun F) := by
  intro t ht hn
  have hFf := isFunction_of_isFunc hF
  have hV := (ReflectsTo.self hFm hF hL).autIn hFf
  obtain ⟨f, f', hc⟩ := exists_coding hG hE hFm hF hL
  obtain ⟨P₁, hP₁, h1⟩ := exists_localTest hG hE hCH hFm hF
  obtain ⟨P₂, hP₂, h2⟩ := exists_cohenTest hG hE hCH hcov
  have hP := (hc.closureTest hE hCH).and hP₁
  have h0 : ∅ ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    zero_mem_aleph1
  have hmono {μ : ZFSet.{u}} (hμ : μ ∈ aleph2In M.carrier) :=
    st_mono hG B.index_top (B.index_lt hμ) (B.index_subset (B.index_lt hμ))
  have hcoh {μ : ZFSet.{u}} (hμ : μ ∈ aleph2In M.carrier) :
      ∃ x, CohenOver (St hG (B.index_lt hμ)) x ∧ FilterMiller.Real (St hG B.index_top) x := by
    obtain ⟨α, hα, hμα, -, hcl⟩ := hP₂.exists_closed hμ
    obtain ⟨x, hx, hxc⟩ := h2 α hα hcl μ hμα
    exact ⟨x, stage_eq hG hμ ▸ hxc, hmono hα hx⟩
  obtain ⟨ν, hν, -, hb, hcl, hZν, htν, -⟩ := exists_closed_stage hG hZ hE hCH hP h0 ht.dom ht.dom
  obtain ⟨x, hx, hxV⟩ := hcoh hν
  have hr := (hc.reflectsTo hG hE hF hL hν hb (hcl.mono fun _ _ h ↦ h.1)).1
  have hl := h1 ν hν hb (hcl.mono fun _ _ h ↦ h.2)
  have ha : Approximated (St hG (B.index_lt hν)) (St hG B.index_top) (ofFun F) := by
    intro b g hb' hg
    obtain ⟨ν', hν', hνν', hb1, hcl1, -, h3, h4⟩ :=
      exists_closed_stage hG stationaryStages_true hE hCH hP hν hb' hg
    obtain ⟨x, hx, hxV⟩ := hcoh hν'
    have hr := (hc.reflectsTo hG hE hF hL hν' hb1 (hcl1.mono fun _ _ h ↦ h.1)).1
    exact ⟨_, inferInstance, st_mono hG (B.index_lt hν') (B.index_lt hν)
      ((isOrdinal_aleph2In.mem hν').isTransitive _ hνν'), hmono hν', h3, h4,
      (hr.autIn hFf).surj, x, hx, hxV⟩
  -- the sequence of the unions of the members of the tower
  let A (n : ℕ) : Set ℕ := {i | (∃ k : ℕ, k ≤ n ∧ i ∈ (t k).1) ∨ i ≤ n}
  have v (k : ℕ) : Term (St hG (B.index_lt hν)) (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) :=
    .ofDef (.var k)
  have w (k : ℕ) : Term (St hG (B.index_lt hν)) (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) :=
    .ofDef (.var k)
  have hA : FilterMiller.Real (St hG (B.index_lt hν)) {p : ℕ × ℕ | p.2 ∈ A p.1} :=
    STerm.real (.setOf (.or (ex_coded (.and (Term.le (v 0) (w 1).fst)
      ((Term.mem (.prodMk (v 0) (w 1).snd) (.const htν)).of_iff fun _ _ ↦ Iff.rfl)))
        (Term.le (w 0).snd (w 0).fst)))
  have hrow (k : ℕ) : FilterMiller.Real (St hG B.index_top) (t k).1 := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (.ofDef (.var 0))) (.const ht.dom))) :
      STerm _ fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ (t p.1).1}})
  -- the union of finitely many members is almost contained in one of them
  have hbound (n : ℕ) : ∃ l, ∀ k ≤ n, ((t k).1 \ (t l).1).Finite := by
    have hlin (k l : ℕ) : ((t k).1 \ (t l).1).Finite ∨ ((t l).1 \ (t k).1).Finite := by
      have key {s s' : Cond} (h : Below s s') : (s.1 \ s'.1).Finite := by
        obtain ⟨m, hm⟩ := eventually_atTop.mp h
        exact (Set.finite_Iio m).subset fun i ⟨h1, h2⟩ ↦
          by_contra fun h ↦ h2 (hm i (not_lt.mp h) h1).1
      exact (ht.tower.linear _ (mem_range_self k) _ (mem_range_self l)).imp key key
    have htr {a b c : Set ℕ} (h : (a \ b).Finite) (h' : (b \ c).Finite) : (a \ c).Finite :=
      (h.union h').subset fun i ⟨h1, h2⟩ ↦ by
        by_cases h3 : i ∈ b
        exacts [.inr ⟨h3, h2⟩, .inl ⟨h1, h3⟩]
    induction n with
    | zero => exact ⟨0, fun k hk ↦ by simp [Nat.le_zero.mp hk]⟩
    | succ n ih =>
      obtain ⟨l, hl⟩ := ih
      rcases hlin l (n + 1) with h | h
      · refine ⟨n + 1, fun k hk ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hk with hk | rfl
        exacts [htr (hl k hk) h, by simp]
      · refine ⟨l, fun k hk ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hk with hk | rfl
        exacts [hl k hk, h]
  have hnA (n : ℕ) : ¬ Ind (St hG B.index_top) (ofFun F) (A n)ᶜ := fun h ↦ by
    obtain ⟨l, hl'⟩ := hbound n
    have hAn : FilterMiller.Real (St hG B.index_top) (A n) := STerm.real
      ((STerm.setOf (Term.mem (.prodMk (.const n) (.ofDef (.var 0))) (.const (hmono hν hA)))) :
        STerm _ fun _ ↦ {i : ℕ | (n, i) ∈ {p : ℕ × ℕ | p.2 ∈ A p.1}})
    have hfin : (A n \ (t l).1).Finite :=
      (((Set.finite_Iic n).biUnion fun k hk ↦ hl' k hk).union (Set.finite_Iic n)).subset
        fun i ⟨h1, h2⟩ ↦ h1.imp (fun ⟨k, hk, h⟩ ↦ mem_biUnion hk ⟨h, h2⟩) id
    refine hn l ((hV.ind_union (STerm.real (STerm.const hAn).compl) h
      (hV.ind_of_finite hfin)).mono fun i hi ↦ ?_)
    by_cases h3 : i ∈ A n
    exacts [.inr ⟨h3, hi⟩, .inl h3]
  obtain ⟨E₀, C, h3, h4, h5, h6, h7, h8⟩ := exists_split (hmono hν) hx hxV
    (chIn_stage hCH B hν (res_gen hG (B.index_lt hν))) (hr.autIn hFf) hV.aut hl ha
    (hs ν hν hb hZν) hA
    (fun m n h i hi ↦ hi.imp (fun ⟨k, h1, h2⟩ ↦ ⟨k, h1.trans h, h2⟩) fun h1 ↦ h1.trans h)
    (fun i ↦ ⟨i, .inr le_rfl⟩) hnA
  refine ⟨E₀, C, h3, h4, h5, fun k ↦ ⟨(h6 k).subset ?_, (h7 k).subset ?_⟩, h8⟩ <;>
    exact fun i ⟨h1, h2⟩ ↦ ⟨h2, .inl ⟨k, le_rfl, h1⟩⟩

/-- **Splitting at closed stages.** If the sets on which `F` is not induced split in the last model,
then they split at all stages which pass a closure test in the ground model. -/
theorem exists_splitTest (hE : RealNames M.carrier E) (hCH : CHIn M.carrier)
    (hFm : F ∈ St hG B.index_top)
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F)
    (hS : Splits (St hG B.index_top) (ofFun F)) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        ReflectsTo (St hG (B.index_lt hα)) F →
          LocalTo (St hG (B.index_lt hα)) (St hG B.index_top) (ofFun F) →
            Splits (St hG (B.index_lt hα)) (ofFun (below (St hG (B.index_lt hα)) F)) := by
  have hFf := isFunction_of_isFunc hF
  have hV := (ReflectsTo.self hFm hF hL).autIn hFf
  have hω := omega_mem (M := St hG B.index_top)
  have hp := powersetIn_mem hω
  let row (e : Set (ℕ × ℕ)) (k : ℕ) : Set ℕ := {i | (k, i) ∈ e}
  let OK (D e : Set (ℕ × ℕ)) : Prop :=
    (∀ k : ℕ, (row D k \ (row e 0)ᶜ).Finite ∧ (row D k \ (row e 1)ᶜ).Finite) ∧
      (∀ i : ℕ, ¬ (i ∈ row e 0 ∧ i ∈ row e 1)) ∧
        ¬ Ind (St hG B.index_top) (ofFun F) (row e 0) ∧
          ¬ Ind (St hG B.index_top) (ofFun F) (row e 1)
  have v (k : ℕ) : Term (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) :=
    .ofDef (.var k)
  have hs (k : ℕ) : STerm (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ rd (ℕ × ℕ) (ρ k)) :=
    .ofDef (.var k)
  have hrow {T : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hT : STerm (St hG B.index_top) T)
      {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term (St hG B.index_top) n) :
      STerm (St hG B.index_top) (fun ρ ↦ row (T ρ) (n ρ)) :=
    .setOf (Term.mem (.prodMk hn.shift (v 0)) hT.shift)
  have hind {T : (ℕ → ZFSet.{u}) → Set ℕ} (hT : STerm (St hG B.index_top) T) :
      DefinablePred (St hG B.index_top) (fun ρ ↦ Ind (St hG B.index_top) (ofFun F) (T ρ)) :=
    ex_real (hV.inducedOn_def hT.shift (.ofDef (.var 0)))
  have hOK (i j : ℕ) : DefinablePred (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦
      OK (rd (ℕ × ℕ) (ρ i)) (rd (ℕ × ℕ) (ρ j))) := by
    have h1 (n : ℕ) := hrow (hs j) (.const n)
    have h2 (n : ℕ) := hrow (hs (j + 1)) (.const n)
    have h3 := hrow (hs (i + 1)) (v 0)
    exact .and (all_coded
      (.and (finite_diff_def h3 (h2 0).compl) (finite_diff_def h3 (h2 1).compl)))
      (.and (all_coded (.not (.and (Term.mem (v 0) (h2 0)) (Term.mem (v 0) (h2 1)))))
        (.and (.not (hind (h1 0))) (.not (hind (h1 1)))))
  have hR : Definable2 (St hG B.index_top) (fun x y ↦
      (∃ e, FilterMiller.Real (St hG B.index_top) e ∧ OK (rd (ℕ × ℕ) x) e) →
        OK (rd (ℕ × ℕ) x) (rd (ℕ × ℕ) y)) := .imp (ex_real (hOK 1 0)) (hOK 0 1)
  obtain ⟨W, hW, hWf, hWs⟩ := exists_selector_of_definable hp hp hR fun x _ ↦ by
    by_cases h : ∃ e, FilterMiller.Real (St hG B.index_top) e ∧ OK (rd (ℕ × ℕ) x) e
    · obtain ⟨e, he, h'⟩ := h
      exact ⟨st e, (mem_powersetIn hω).mpr ⟨he, st_subset e⟩, fun _ ↦ by rwa [rd_st]⟩
    · exact ⟨∅, (mem_powersetIn hω).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, fun h' ↦ (h h').elim⟩
  obtain ⟨P, hP, hPs⟩ := exists_closureTest hG hE hCH hW hWf
  refine ⟨P, hP, fun α hα hb hcl hr hl t ht hn ↦ ?_⟩
  have hsub := st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  have hiff {b : Set ℕ} (hb : FilterMiller.Real (St hG (B.index_lt hα)) b) :
      Ind (St hG (B.index_lt hα)) (ofFun (below (St hG (B.index_lt hα)) F)) b ↔
        Ind (St hG B.index_top) (ofFun F) b :=
    (exists_congr fun g ↦ and_congr_right fun _ ↦ hr.inducedOn_iff hFf).trans
      (hl.exists_iff hsub hb)
  have ht1 (k : ℕ) : FilterMiller.Real (St hG (B.index_lt hα)) (t k).1 := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (.ofDef (.var 0))) (.const ht.dom))) :
      STerm _ fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ (t p.1).1}})
  obtain ⟨E₀, C, h1, h2, h3, h4, h5, h6⟩ := hS t (ht.mono hsub) fun k h ↦ hn k
    ((hiff (STerm.real (STerm.const (ht1 k)).compl)).mpr h)
  let D : Set (ℕ × ℕ) := {p | p.2 ∈ (t p.1).1}
  let e : Set (ℕ × ℕ) := {q | (q.1 = 0 ∧ q.2 ∈ E₀) ∨ (q.1 = 1 ∧ q.2 ∈ C)}
  have he : FilterMiller.Real (St hG B.index_top) e := by
    have w : Term (St hG B.index_top) (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) :=
      .ofDef (.var 0)
    exact STerm.real (.setOf (.or (.and (Term.eq w.fst (.const 0)) (Term.mem w.snd (.const h1)))
      (.and (Term.eq w.fst (.const 1)) (Term.mem w.snd (.const h2)))))
  have he0 : row e 0 = E₀ := by ext i; simp [row, e]
  have he1 : row e 1 = C := by ext i; simp [row, e]
  have hOKe : OK D e := by
    refine ⟨fun k ↦ ?_, fun i hi ↦ ?_, ?_, ?_⟩
    · rw [he0, he1, Set.sdiff_compl, Set.sdiff_compl]
      exact h4 k
    · rw [he0, he1] at hi
      exact Set.disjoint_left.mp h3 hi.1 hi.2
    · rwa [he0]
    · rwa [he1]
  have hx : st D ∈ powersetIn (St hG (B.index_lt hα)) ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨ht.dom, st_subset D⟩
  have hD : FilterMiller.Real (St hG B.index_top) D := hsub ht.dom
  obtain ⟨h7, h8, h9, h10⟩ := hWs (st D) ((mem_powersetIn hω).mpr ⟨hD, st_subset D⟩)
    ⟨e, he, by rwa [rd_st]⟩
  have hy : FilterMiller.Real (St hG (B.index_lt hα)) (rd (ℕ × ℕ) (apply W (st D))) :=
    real_rd (hPs α hα hb hcl _ hx)
  have hyr (k : ℕ) : FilterMiller.Real (St hG (B.index_lt hα))
      (row (rd (ℕ × ℕ) (apply W (st D))) k) :=
    STerm.real (.setOf (Term.mem (.prodMk (.const k) (.ofDef (.var 0))) (.const hy)))
  refine ⟨_, _, hyr 0, hyr 1, Set.disjoint_left.mpr fun i h h' ↦ h8 i ⟨h, h'⟩, fun k ↦ ?_,
    fun h ↦ h9 ((hiff (hyr 0)).mp h), fun h ↦ h10 ((hiff (hyr 1)).mp h)⟩
  have h11 := h7 k
  rw [rd_st, Set.sdiff_compl, Set.sdiff_compl] at h11
  exact h11

/-- **A tower at a guessing stage.** Let `M` satisfy GCH and the diamond principle for stationary
systems. There are in `M` an enumeration `E` of names for reals and a sequence `g` with the
following property. Take a finite support iteration of length `ω₂` whose last model splits the
unfilled towers of all stages in a stationary class of stages of uncountable cofinality, and in
which `ℵ₁` nowhere dense sets do not cover Cantor space. Let `F` in the last model lift an
automorphism which is not induced by a relation. Then for each closure test there is a closed stage
`α < ω₂` to which `F` reflects, with restriction computed from the guess `g α`, such that in the
model of the stage `α` there is a tower which defeats all names for the image of its generic set. -/
theorem exists_codedRun_stage (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ E g, RealNames M.carrier E ∧ g ∈ M.carrier ∧
      ZFSet.IsFunc (aleph2In M.carrier)
        (powersetIn M.carrier (ZFSet.prod (aleph2In M.carrier) (aleph2In M.carrier))) g ∧
      ∀ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
        ¬ MeagreCoveringEqAleph1In (St hG B.index_top) →
          ∀ Z, StationaryStages M.carrier Z → SplitsStages hG Z →
          ∀ F ∈ St hG B.index_top,
          ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
            (powersetIn (St hG B.index_top) ZFSet.omega) F →
          LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F →
          ¬ Ind (St hG B.index_top) (ofFun F) univ → ∀ P, ClosureTest M.carrier P →
            ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧
              CHIn (St hG (B.index_lt hα)) ∧ ReflectsTo (St hG (B.index_lt hα)) F ∧
              below (St hG (B.index_lt hα)) F = decode (St hG (B.index_lt hα)) E
                (gs (G := G) (B.index_lt hα)) α (apply g α) ∧
              ∃ m, CofinalSeq M.carrier α m ∧
                Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) ∧
                Reflecting (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε))
                  (below (St hG (B.index_lt hα)) F) ∧
                ∃ ε T U, CodedRun (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε))
                  (below (St hG (B.index_lt hα)) F) ε T U := by
  obtain ⟨E, g, hE, hg, hgf, h⟩ := exists_filtered_guess hGCH hD
  have hCH := gchIn_implies_chIn hGCH
  refine ⟨E, g, hE, hg, hgf, fun B G hG hcov Z hZ hs F hFm hF hL hn P hP ↦ ?_⟩
  obtain ⟨Q, hQ, hQs⟩ := exists_splitTest hG hE hCH hFm hF hL
    (splits_top hG hZ hE hCH hcov hs hFm hF hL)
  obtain ⟨α, hα, hb, hcl, hCHα, hr, hl, hgα, hnα, m, hm, hfil, href⟩ :=
    h B G hG hcov F hFm hF hL hn _ (hP.and hQ)
  exact ⟨α, hα, hb, hcl.mono fun _ _ h ↦ h.1, hCHα, hr, hgα, m, hm, hfil, href,
    exists_codedRun hCHα hfil href (hQs α hα hb (hcl.mono fun _ _ h ↦ h.2) hr hl) hnα⟩

end TopologyByExample.TrivialAutomorphisms
