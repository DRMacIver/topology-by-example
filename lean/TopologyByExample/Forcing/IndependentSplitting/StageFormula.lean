/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.IndependentSplitting.Centring
public import TopologyByExample.Forcing.IndependentSplitting.CohenStage
public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
public import TopologyByExample.Forcing.IndependentSplitting.Limits
public import TopologyByExample.Forcing.IndependentSplitting.NewData
public import TopologyByExample.Forcing.TowerQSet.Poset
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Cohen.Gaps
import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.IndependentSplitting.Internal

/-!
# The iterands of the iteration

At a limit stage the iteration uses the finite partial functions from `ω₁` to `2`. At the next
stage it uses the Laver-Prikry poset of an ultrafilter which gives limits to covered sequences
of traces along all branches of the limit stage. At each other stage a function in the ground model
gives a name, and the iterand is the poset which avoids the ideal given by the relation with this
name. This description is a first-order property of the iterand, of the generic
filter, of the ordinal of the stage and of parameters in the ground model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler CccPrecaliber
open TopologyByExample.Forcing (rnd_pureDelta0_pairPairMem)
open TopologyByExample.Forcing (isOrdinal_omega)

variable {M : CTM.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]
  {R g a s r h e d c U V α δ n : ZFSet.{u}}

/-! ### The property -/

/-- The set `U` generates an ultrafilter giving limits to covered sequences of traces
along all branches of the stage `a`. -/
structure IsStageBase (M : CTM.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (e d c g a U : ZFSet.{u}) : Prop where
  ultra : IsUltraBase N U
  alternatives : ∀ s ∈ N, ∀ r ∈ N, s ⊆ aleph1In M.carrier → r ⊆ aleph1In M.carrier →
    Lives M g a s → Lives M g a r → ∀ h ∈ N, IsDataSet M d c g s r h → HasAlternatives N e h U

/-- The relation `R` is a copy of the Laver-Prikry poset of a filter base, which is a base as
above if there is one. -/
def IsLimitCopy (M : CTM.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (e d c g a R : ZFSet.{u}) : Prop :=
  ∃ U ∈ N, (∃ D, D ∈ U) ∧ (∀ D ∈ U, D ⊆ ZFSet.omega) ∧
    (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
    ((∃ U' ∈ N, IsStageBase M N e d c g a U') → IsStageBase M N e d c g a U) ∧
    ∃ k ∈ N, Avoid.IsCopy (Tower.dual N U) R (aleph1In M.carrier) k

/-- The relation `R` is the order of the finite partial functions coded by `c`. -/
def IsCohenOrder (M : CTM.{u}) (c R : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ R ↔
    ∃ p ∈ cohen M.carrier, ∃ q ∈ cohen M.carrier, ZFSet.pair ξ p ∈ c ∧ ZFSet.pair η q ∈ c ∧ q ⊆ p

/-- The parameters of the iteration in the ground model: an indexing, blocks, codes of the finite
partial functions, a bookkeeping function for names, and an almost disjoint family of sets of
natural numbers. -/
structure Setup (M : CTM.{u}) where
  /-- The indexing. -/
  e : ZFSet.{u}
  /-- The blocks. -/
  d : ZFSet.{u}
  /-- The codes of the finite partial functions. -/
  c : ZFSet.{u}
  /-- The bookkeeping function. -/
  raw : ZFSet.{u}
  /-- The reals which index the almost disjoint family. -/
  x : ZFSet.{u}
  /-- The numbers of finite sequences. -/
  i : ZFSet.{u}
  /-- The almost disjoint family. -/
  fam : ZFSet.{u}
  e_mem : e ∈ M.carrier
  indexing : IsIndexing (aleph1In M.carrier) e
  blocks : IsBlocks M.carrier d
  code : IsCohenCode M c
  code_unique : ∀ ξ p q, ZFSet.pair ξ p ∈ c → ZFSet.pair ξ q ∈ c → p = q
  code_zero : ZFSet.pair ∅ ∅ ∈ c
  raw_mem : raw ∈ M.carrier
  raw_func : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw
  codes : Avoid.Codes M.carrier x i fam

/-- The property of the iterand at the stage `α`. -/
def IsStage (S : Setup M) (N : Set ZFSet.{u}) [TransitiveModel N] (g α R : ZFSet.{u}) : Prop :=
  (IsLim α ∧ IsCohenOrder M S.c R) ∨
    (∃ a ∈ α, α = insert a a ∧ IsLim a ∧ IsLimitCopy M N S.e S.d S.c g a R) ∨
      ∃ b ∈ α, ∃ a ∈ b, α = insert b b ∧ b = insert a a ∧
        ∃ F₀ ∈ N, ZFSet.pair a F₀ ∈ S.raw ∧
        ∃ k ∈ N, Avoid.IsCopy (Avoid.small N S.fam (fsEvalRel M.carrier F₀ g)) R
          (aleph1In M.carrier) k

/-! ### Formulas -/

/-- `a` contains the successor of each of its members. -/
def LimRaw (a : ZFSet.{u}) : Prop :=
  ∀ β ∈ a, ∃ γ ∈ a, β ∈ γ ∧ (∀ δ ∈ β, δ ∈ γ) ∧ ∀ δ ∈ γ, δ = β ∨ δ ∈ β

private def LivesRaw (P O A g a s δ : ZFSet.{u}) : Prop :=
  ∃ τ ∈ P, ∀ η ∈ O, (η ∈ s ∧ η ∈ δ) ↔ ∃ p ∈ g,
    (∀ b ∈ A, ∀ w ∈ A, ZFSet.pair b w ∈ p → b ∈ a) ∧ ZFSet.pair p η ∈ τ

private def LevelRaw (P O A g a s r δ : ZFSet.{u}) : Prop :=
  LimRaw a ∧ LivesRaw P O A g a s δ ∧ LivesRaw P O A g a r δ ∧
    ∀ b ∈ a, LimRaw b → ¬(LivesRaw P O A g b s δ ∧ LivesRaw P O A g b r δ)

private def BitRaw (O A Q o d c g a δ n : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ∃ w ∈ A, ∃ q ∈ Q, ZFSet.pair a w ∈ p ∧ ZFSet.pair w q ∈ c ∧
    ∃ ξ ∈ O, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d ∧ ZFSet.pair ξ o ∈ q

private def DataRaw (P O A Q o d c w g s r h : ZFSet.{u}) : Prop :=
  ∀ δ ∈ O, ∀ n ∈ w, ZFSet.pair δ n ∈ h ↔
    ¬((∃ a ∈ A, LevelRaw P O A g a s r δ ∧ BitRaw O A Q o d c g a δ n) ↔ δ ∈ s)

private def StrikeRaw (O w e h V j γ : ZFSet.{u}) : Prop :=
  ∃ η ∈ O, ZFSet.pair j η ∈ V ∧ η ∈ γ ∧ ∃ n ∈ w, ZFSet.pair (ZFSet.pair γ η) n ∈ e ∧
    ZFSet.pair γ n ∈ h ∧ ∀ ζ ∈ O, ZFSet.pair j ζ ∈ V → ζ ∈ γ → ∀ m ∈ n,
      ¬ ZFSet.pair (ZFSet.pair γ ζ) m ∈ e

private def SeqRaw (T : Set ZFSet.{u}) (O w e h V : ZFSet.{u}) : Prop :=
  (∀ j ∈ w, (∀ η ∈ T, ZFSet.pair j η ∈ V → η ∈ O) ∧
    ∀ γ ∈ O, StrikeRaw O w e h V j γ → ZFSet.pair j γ ∈ V) ∧ ∀ j ∈ w, ∃ β ∈ T, ZFSet.pair j β ∈ V

private def UltraRaw (T : Set ZFSet.{u}) (w U : ZFSet.{u}) : Prop :=
  (∃ D ∈ T, D ∈ U) ∧ (∀ D ∈ U, D ⊆ w ∧ ∀ m ∈ w, ∃ j ∈ D, m ∈ j) ∧
    (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
      ∀ X ∈ T, ∃ D ∈ U, (∀ k ∈ D, k ∈ X) ∨ ∀ k ∈ D, ¬ k ∈ X

private def MissesRaw (T : Set ZFSet.{u}) (O w e h U V : ZFSet.{u}) : Prop :=
  ∃ S ∈ T, StationaryAt T O S ∧ ∃ D ∈ U, ∃ m ∈ w, ∀ j ∈ w,
    j ∈ D → m ∈ j → ∀ δ ∈ S, ¬ StrikeRaw O w e h V j δ

private def BaseRaw (T : Set ZFSet.{u}) (P O A Q o d c w e g a U : ZFSet.{u}) : Prop :=
  UltraRaw T w U ∧ ∀ s ∈ T, ∀ r ∈ T, s ⊆ O → r ⊆ O → LivesRaw P O A g a s O →
    LivesRaw P O A g a r O → ∀ h ∈ T, DataRaw P O A Q o d c w g s r h →
      ∀ V ∈ T, SeqRaw T O w e h V → (∃ β ∈ O, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ V) ∨
        MissesRaw T O w e h U V

private theorem eq_def (i j : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ ρ i = ρ j) :=
  (PureDelta0.eq i j).toPureFormula

private theorem triple_def (i j k l : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ZFSet.pair (ZFSet.pair (ρ i) (ρ j)) (ρ k) ∈ ρ l) := (rnd_pureDelta0_pairPairMem i j k
    l).toPureFormula

/-- Prove that a formula built from the pieces is uniformly definable. -/
local syntax "raw_terms" "[" term,* "]" : tactic

open Lean in
local macro_rules
  | `(tactic| raw_terms [$hs,*]) => do
    let alts ← hs.getElems.mapM fun h ↦ `(tactic| with_reducible exact $h)
    let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
      `(tactic| first | ($a:tactic) | ($b:tactic))
    `(tactic| repeat' first
      | ($user:tactic)
      | with_reducible refine PureFormula.iff ?_ ?_
      | with_reducible exact triple_def _ _ _ _
      | with_reducible exact eq_def _ _
      | fail_if_no_progress (open CanjarIteration in pure_terms))

theorem limRaw_def (a : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ LimRaw (ρ a)) := by
  unfold LimRaw
  raw_terms []

private theorem livesRaw_def (P O A g a s δ : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    LivesRaw (ρ P) (ρ O) (ρ A) (ρ g) (ρ a) (ρ s) (ρ δ)) := by
  unfold LivesRaw
  raw_terms []

private theorem levelRaw_def (P O A g a s r δ : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    LevelRaw (ρ P) (ρ O) (ρ A) (ρ g) (ρ a) (ρ s) (ρ r) (ρ δ)) := by
  unfold LevelRaw
  raw_terms [limRaw_def .., livesRaw_def ..]

private theorem bitRaw_def (O A Q o d c g a δ n : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    BitRaw (ρ O) (ρ A) (ρ Q) (ρ o) (ρ d) (ρ c) (ρ g) (ρ a) (ρ δ) (ρ n)) := by
  unfold BitRaw
  raw_terms []

private theorem dataRaw_def (P O A Q o d c w g s r h : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦ DataRaw (ρ P) (ρ O) (ρ A) (ρ Q) (ρ o) (ρ d) (ρ c)
      (ρ w) (ρ g) (ρ s) (ρ r) (ρ h)) := by
  unfold DataRaw
  raw_terms [levelRaw_def .., bitRaw_def ..]

private theorem strikeRaw_def (O w e h V j γ : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    StrikeRaw (ρ O) (ρ w) (ρ e) (ρ h) (ρ V) (ρ j) (ρ γ)) := by
  unfold StrikeRaw
  raw_terms []

private theorem seqRaw_def (O w e h V : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    SeqRaw T (ρ O) (ρ w) (ρ e) (ρ h) (ρ V)) := by
  unfold SeqRaw
  raw_terms [strikeRaw_def ..]

private theorem ultraRaw_def (w U : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    UltraRaw T (ρ w) (ρ U)) := by
  unfold UltraRaw
  raw_terms []

private theorem missesRaw_def (O w e h U V : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    MissesRaw T (ρ O) (ρ w) (ρ e) (ρ h) (ρ U) (ρ V)) := by
  unfold MissesRaw
  raw_terms [stationaryAt_def .., strikeRaw_def ..]

private theorem baseRaw_def (P O A Q o d c w e g a U : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ BaseRaw T (ρ P) (ρ O) (ρ A) (ρ Q) (ρ o) (ρ d) (ρ c)
      (ρ w) (ρ e) (ρ g) (ρ a) (ρ U)) := by
  unfold BaseRaw
  raw_terms [ultraRaw_def .., livesRaw_def .., dataRaw_def .., seqRaw_def .., missesRaw_def ..]

/-! ### Their meaning -/

theorem limRaw_iff : LimRaw a ↔ IsLim a := by
  refine forall₂_congr fun β _ ↦ ⟨fun ⟨γ, h1, h2, h3, h4⟩ ↦ ?_,
    fun h ↦ ⟨_, h, ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩⟩
  suffices insert β β = γ from this ▸ h1
  ext δ
  exact ZFSet.mem_insert_iff.trans ⟨fun h ↦ h.elim (· ▸ h2) (h3 δ), h4 δ⟩

private theorem livesRaw_iff : LivesRaw (nameSets M) (aleph1In M.carrier) (aleph2In M.carrier) g a s
    δ ↔ Lives M g a (s ∩ δ) := by
  simp only [LivesRaw, Lives, ZFSet.mem_inter]

private theorem levelRaw_iff : LevelRaw (nameSets M) (aleph1In M.carrier) (aleph2In M.carrier) g a
    s r δ ↔ IsLevel M g a (s ∩ δ) (r ∩ δ) := by
  simp only [LevelRaw, IsLevel, limRaw_iff, livesRaw_iff]

private theorem dataRaw_iff : DataRaw (nameSets M) (aleph1In M.carrier) (aleph2In M.carrier)
    (cohen M.carrier) {∅} d c ZFSet.omega g s r h ↔ IsDataSet M d c g s r h := by
  simp only [DataRaw, IsDataSet, DataAt, levelRaw_iff]
  rfl

private theorem strikeRaw_iff (hi : IsIndexing (aleph1In N) e) {γ j : ZFSet.{u}}
    (hγ : γ ∈ aleph1In N) : StrikeRaw (aleph1In N) ZFSet.omega e h V j γ ↔
      Strikes e h {x | ZFSet.pair j x ∈ V} γ := by
  constructor
  · rintro ⟨η, h1, h2, h3, n, hn, h4, h5, h6⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hi.pair_mem_iff hγ h3).mp h4
    refine ⟨η, h2, h3, h5, fun ζ h8 h9 ↦ le_of_not_gt fun h10 ↦ ?_⟩
    exact h6 ζ (mem_aleph1_trans h9 hγ) h8 h9 _ (zfNat_mem_iff.mpr h10)
      ((hi.pair_mem_iff hγ h9).mpr rfl)
  · rintro ⟨η, h2, h3, h4, h5⟩
    refine ⟨η, mem_aleph1_trans h3 hγ, h2, h3, _, zfNat_mem_omega _,
      (hi.pair_mem_iff hγ h3).mpr rfl, h4, fun ζ _ h7 h8 m hm h9 ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
    obtain rfl := (hi.pair_mem_iff hγ h8).mp h9
    exact (h5 ζ h7 h8).not_gt (zfNat_mem_iff.mp hm)

private theorem seqRaw_iff (hi : IsIndexing (aleph1In N) e) (hV : V ∈ N) :
    SeqRaw N (aleph1In N) ZFSet.omega e h V ↔ IsTraceSeq N e h ZFSet.omega V := by
  have hm {j x : ZFSet.{u}} (h : ZFSet.pair j x ∈ V) : x ∈ N :=
    trans (trans (trans hV h) (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun j hj ↦ ⟨fun x hx ↦ (h1 j hj).1 x (hm hx) hx, fun γ hγ hs ↦ (h1 j hj).2 γ hγ
      ((strikeRaw_iff hi hγ).mpr hs)⟩, fun j hj ↦ let ⟨β, _, h⟩ := h2 j hj; ⟨β, h⟩⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun j hj ↦ ⟨fun η _ h ↦ (h1 j hj).subset h, fun γ hγ hs ↦ (h1 j hj).mem_of_hits γ hγ
      ((strikeRaw_iff hi hγ).mp hs)⟩, fun j hj ↦ let ⟨β, h⟩ := h2 j hj; ⟨β, hm h, h⟩⟩

private theorem ultraRaw_iff (hU : U ∈ N) : UltraRaw N ZFSet.omega U ↔ IsUltraBase N U :=
  ⟨fun ⟨⟨D, _, h1⟩, h2, h3, h4⟩ ↦ ⟨⟨D, h1⟩, h2, h3, h4⟩,
    fun ⟨⟨D, h1⟩, h2, h3, h4⟩ ↦ ⟨⟨D, trans hU h1, h1⟩, h2, h3, h4⟩⟩

private theorem baseRaw_iff (hO : aleph1In N = aleph1In M.carrier)
    (hi : IsIndexing (aleph1In M.carrier) e) (hU : U ∈ N) :
    BaseRaw N (nameSets M) (aleph1In M.carrier) (aleph2In M.carrier) (cohen M.carrier) {∅} d c
      ZFSet.omega e g a U ↔ IsStageBase M N e d c g a U := by
  have hl {s : ZFSet.{u}} (hs : s ⊆ aleph1In M.carrier) : LivesRaw (nameSets M) (aleph1In M.carrier)
      (aleph2In M.carrier) g a s (aleph1In M.carrier) ↔ Lives M g a s := by
    rw [livesRaw_iff, show s ∩ aleph1In M.carrier = s from ZFSet.ext fun x ↦
      ZFSet.mem_inter.trans (and_iff_left_of_imp fun h ↦ hs h)]
  refine Iff.trans (and_congr (ultraRaw_iff hU) ?_)
    ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.ultra, h.alternatives⟩⟩
  refine forall₂_congr fun s _ ↦ forall₂_congr fun r _ ↦ forall₂_congr fun hs hr ↦ ?_
  rw [hl hs, hl hr]
  refine forall₂_congr fun _ _ ↦ forall₂_congr fun h _ ↦ imp_congr dataRaw_iff ?_
  rw [HasAlternatives]
  rw [← hO] at hi ⊢
  refine forall₂_congr fun V hV ↦ imp_congr (seqRaw_iff hi hV) (or_congr Iff.rfl ?_)
  refine exists_congr fun S ↦ and_congr_right fun _ ↦ and_congr_right fun hS ↦
    exists_congr fun D ↦ and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun _ ↦
      forall₂_congr fun j _ ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun δ hδ ↦ ?_
  exact not_congr (strikeRaw_iff hi (hS.1 hδ))

/-! ### Tuples of parameters -/

/-- The nested pair of the sets in a list. -/
def tuple : List ZFSet.{u} → ZFSet.{u}
  | [] => ∅
  | x :: L => ZFSet.pair x (tuple L)

/-- The assignment which lists the sets in a list, the last one first. -/
def tupleEnv : List ZFSet.{u} → (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}
  | [], ρ => ρ
  | x :: L, ρ => tupleEnv L (envCons x ρ)

theorem tuple_mem : ∀ {L : List ZFSet.{u}}, (∀ x ∈ L, x ∈ N) → tuple L ∈ N
  | [], _ => empty_mem N
  | _ :: _, h => pair_mem (h _ (.head _)) (tuple_mem fun y hy ↦ h y (.tail _ hy))

/-- Formulas can read parameters from a tuple. -/
theorem exists_tuple_formula {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) :
    ∀ k : ℕ, ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ T (L : List ZFSet.{u}) ρ, L.length = k → (Ψ T (envCons (tuple L) ρ) ↔ Φ T (tupleEnv L ρ))
  | 0 => ⟨_, hΦ.reindex (· + 1), fun T L ρ h ↦ by
      obtain rfl := List.length_eq_zero_iff.mp h
      rfl⟩
  | k + 1 => by
    obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula hΦ k
    refine ⟨_, PureFormula.bex_pair 0 (hΨ.reindex fun | 0 => 0 | 1 => 1 | n + 2 => n + 3),
      fun T L ρ hL ↦ ?_⟩
    obtain ⟨x, L, rfl⟩ := List.exists_cons_of_length_eq_add_one hL
    have he (x' y : ZFSet.{u}) : (envCons y (envCons x' (envCons (tuple (x :: L)) ρ))) ∘
        (fun | 0 => 0 | 1 => 1 | n + 2 => n + 3 : ℕ → ℕ) = envCons y (envCons x' ρ) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | _ + 2 => rfl
    have hL' : L.length = k := Nat.succ_injective hL
    simp only [he]
    refine Iff.trans ⟨?_, fun h ↦ ⟨x, tuple L, rfl, h⟩⟩ (h T L (envCons x ρ) hL')
    rintro ⟨x', y, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair x (tuple L) = ZFSet.pair x' y from h1)
    exact h2

/-! ### The formula for the iterands -/

private def DualRaw (T : Set ZFSet.{u}) (F w U K : ZFSet.{u}) : Prop :=
  ∀ φ ∈ T, φ ∈ K ↔ (∀ z ∈ φ, ∃ u ∈ F, ∃ k ∈ w, z = ZFSet.pair u k) ∧
    ∀ u ∈ F, ∃ D ∈ U, ∀ k ∈ D, ¬ ZFSet.pair u k ∈ φ

private theorem dualRaw_def (F w U K : ℕ) : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    DualRaw T (ρ F) (ρ w) (ρ U) (ρ K)) :=
  (((PureDelta0.mem.{u} 0 (K + 1)).iff ((PureDelta0.ball 0 (PureDelta0.bex (F + 2)
    (PureDelta0.bex (w + 3) (PureDelta0.isPair 1 0 2)))).and (PureDelta0.ball (F + 1)
      (PureDelta0.bex (U + 2) (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 3).not))))).toPureFormula)
        |>.all

private theorem dualRaw_iff {K : ZFSet.{u}} (hK : K ∈ N) (hU : U ∈ N) :
    DualRaw N natSeqs ZFSet.omega U K ↔ K = Tower.dual N U := by
  have hF {φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ Tower.dual N U ↔
      (∀ z ∈ φ, ∃ u ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair u k) ∧
      ∀ u ∈ natSeqs.{u}, ∃ D ∈ U, ∀ k ∈ D, ¬ ZFSet.pair u k ∈ φ := by
    rw [Tower.mem_dual, and_iff_right hφ]
    exact and_congr_left fun _ ↦ forall₂_congr fun z _ ↦ ZFSet.mem_prod
  constructor
  · intro h
    ext x
    exact ⟨fun hx ↦ (hF (trans hK hx)).mpr ((h x (trans hK hx)).mp hx),
      fun hx ↦ (h x (trans (Tower.dual_mem hU) hx)).mpr
        ((hF (trans (Tower.dual_mem hU) hx)).mp hx)⟩
  · rintro rfl
    exact fun φ hφ ↦ hF hφ

private theorem copyRaw_def (F R O e p w : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    Avoid.CopyRaw (ρ F) (ρ R) (ρ O) (ρ e) (ρ p) (ρ w)) :=
  (Avoid.delta0_copyRaw F R O e p w).toPureFormula

private def LimitRaw (T : Set ZFSet.{u}) (P O A Q o d c w e F g a R : ZFSet.{u}) : Prop :=
  ∃ U ∈ T, (∃ D ∈ T, D ∈ U) ∧ (∀ D ∈ U, D ⊆ w) ∧
    (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
    ((∃ U' ∈ T, BaseRaw T P O A Q o d c w e g a U') → BaseRaw T P O A Q o d c w e g a U) ∧
    ∃ K ∈ T, DualRaw T F w U K ∧ ∃ k ∈ T, Avoid.CopyRaw K R O k F w

private theorem limitRaw_def (P O A Q o d c w e F g a R : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ LimitRaw T (ρ P) (ρ O) (ρ A) (ρ Q) (ρ o) (ρ d) (ρ c)
      (ρ w) (ρ e) (ρ F) (ρ g) (ρ a) (ρ R)) := by
  unfold LimitRaw
  raw_terms [baseRaw_def .., dualRaw_def .., copyRaw_def ..]

private theorem limitRaw_iff (hO : aleph1In N = aleph1In M.carrier)
    (hi : IsIndexing (aleph1In M.carrier) e) :
    LimitRaw N (nameSets M) (aleph1In M.carrier) (aleph2In M.carrier) (cohen M.carrier) {∅} d c
      ZFSet.omega e natSeqs g a R ↔ IsLimitCopy M N e d c g a R := by
  refine exists_congr fun U ↦ and_congr_right fun hU ↦ and_congr
    ⟨fun ⟨D, _, h⟩ ↦ ⟨D, h⟩, fun ⟨D, h⟩ ↦ ⟨D, trans hU h, h⟩⟩
    (and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr (imp_congr (exists_congr fun U' ↦
      and_congr_right fun hU' ↦ baseRaw_iff hO hi hU') (baseRaw_iff hO hi hU)) ?_)
  constructor
  · rintro ⟨K, hK, h1, k, hk, h2⟩
    exact ⟨k, hk, (dualRaw_iff hK hU).mp h1 ▸ Avoid.copyRaw_iff.mp h2⟩
  · rintro ⟨k, hk, h⟩
    exact ⟨_, Tower.dual_mem hU, (dualRaw_iff (Tower.dual_mem hU) hU).mpr rfl, k, hk,
      Avoid.copyRaw_iff.mpr h⟩

/-- The relation `R` on `O` is the reverse inclusion of the conditions in `Q` which `c` assigns. -/
def CohenRaw (O Q c R : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R ↔
    ∃ p ∈ Q, ∃ q ∈ Q, ZFSet.pair ξ p ∈ c ∧ ZFSet.pair η q ∈ c ∧ q ⊆ p

theorem cohenRaw_def (O Q c R : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    CohenRaw (ρ O) (ρ Q) (ρ c) (ρ R)) := by
  unfold CohenRaw
  raw_terms []

theorem insert_def (x y z : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    ρ z = insert (ρ x) (ρ y)) := (PureDelta0.isInsert x y z).toPureFormula

/-- The parameters of the iteration as a list. -/
noncomputable def Setup.params (S : Setup M) : List ZFSet.{u} :=
  [ZFSet.omega, natSeqs, S.e, S.d, S.c, nameSets M, cohen M.carrier, aleph2In M.carrier, S.raw,
    ZFSet.pair natSeqs S.fam, {∅}]

/-- The iterands are described by a first-order formula. -/
theorem exists_stage_formula (M : CTM.{u}) : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Φ ∧ ∀ (S : Setup M) (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
      aleph1In N = aleph1In M.carrier → ∀ R, ∀ g ∈ N, ∀ α,
        (Φ N (env4 R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ↔
          IsStage S N g α R) := by
  obtain ⟨Θ, hΘ, hspec⟩ := Avoid.exists_property.{u}
  have h1 := (limRaw_def.{u} 11).and (cohenRaw_def 14 4 6 12)
  have h2 := PureFormula.bex 11 ((insert_def.{u} 0 0 12).and ((limRaw_def 0).and
    (limitRaw_def 6 15 4 5 1 8 7 11 9 10 14 0 13)))
  have h3 := PureFormula.bex 11 (PureFormula.bex 0 ((insert_def.{u} 1 1 13).and
    ((insert_def 0 0 1).and (PureFormula.ex (((PureDelta0.pair_mem 1 0 5).toPureFormula).and
      (PureFormula.ex ((valueRaw_def 0 1 17 18).and (hΘ.reindex
        (fun | 0 => 16 | 1 => 0 | 2 => 18 | _ => 5)))))))))
  obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula (h1.or (h2.or h3)) 12
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun S N _ hs hO R g hg α ↦ ?_⟩
  have he : (env4 R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple (α :: S.params))
        (env4 R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  simp only [he]
  refine (h N _ _ rfl).trans (or_congr (and_congr limRaw_iff Iff.rfl) (or_congr ?_ ?_))
  · exact exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr limRaw_iff (limitRaw_iff hO S.indexing)
  · refine exists_congr fun b ↦ and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right
      fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun F₀ ↦
        and_congr_right fun _ ↦ and_congr_right fun hF ↦ ?_
    have hF₀ : F₀ ∈ fsNicePreorders M.carrier := (ZFSet.pair_mem_prod.mp (S.raw_func.1 hF)).2
    have hS := fsEvalRel_mem_ext (N := N) hs hF₀ hg
    have he (V : ZFSet.{u}) : (envCons V (envCons F₀ (envCons a (envCons b
        (tupleEnv (α :: S.params) (env4 R g (aleph1In M.carrier)
          (ZFSet.pair α (tuple S.params)))))))) ∘
            (fun | 0 => 16 | 1 => 0 | 2 => 18 | _ => 5 : ℕ → ℕ) =
        env4 R V (aleph1In M.carrier) (ZFSet.pair natSeqs S.fam) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | 2 => rfl
      | _ + 3 => rfl
    simp only [he]
    constructor
    · rintro ⟨V, -, h1, h2⟩
      obtain rfl : V = fsEvalRel M.carrier F₀ g := (valueRaw_iff hF₀).mp h1
      exact (hspec N _ _ _ _ (hs S.codes.B_mem) hS).mp h2
    · exact fun h ↦ ⟨_, hS, (valueRaw_iff hF₀).mpr rfl,
        (hspec N _ _ _ _ (hs S.codes.B_mem) hS).mpr h⟩

end TopologyByExample.IndependentSplitting
