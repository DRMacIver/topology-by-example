/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Conditions
public import TopologyByExample.Forcing.FilterMiller.Submodel
public import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.FiniteNorm.Merge
public import TopologyByExample.Forcing.BoundedQSet.Formula

/-!
# The forcing with good families

The conditions are the pairs of a good set of finite sets and a set of nodes, such that for each
node almost all members of the good set contain a step to another node. The order is given by one
formula with parameters which are the same in all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure orderOn_pure
  IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff cd_mem_P
  realP_of_mem exists_cond le_iff env env_mem

variable {N : Set ZFSet.{u}} {p q r : Pre} {o s t : Finset ℕ} {x y : ZFSet.{u}}

/-! ### Parameters -/

/-- The family coded by `F` has norm `e.1` and lies beyond some number above `e.2`. -/
def IsWitness (e : ℕ × ℕ) (F : Finset ℕ) : Prop :=
  ∃ b, e.2 ≤ b ∧ Nor e.1 b (fam F) ∧ ∀ n ∈ F, (fs n).Nonempty ∧ ∀ a ∈ fs n, b ≤ a

/-- The set `t` is a step inside `z` from the node given by `e`, if `z` lies beyond the number given
by `e`. -/
def IsStep (e : Finset ℕ × ℕ) (z t : Finset ℕ) : Prop :=
  (∀ a ∈ z, e.2 ≤ a) → ∃ x ⊆ z, x.Nonempty ∧ Below e.1 x ∧ t = e.1 ∪ x

/-- The graph of the relation `IsStep`. -/
noncomputable def stepGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun w y ↦ ∃ (e : Finset ℕ × ℕ) (z : Finset ℕ), w = ZFSet.pair (en e) (en z) ∧
    IsStep e z (de (Finset ℕ) y)) (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega

/-- Membership in the graph of the step relation. -/
theorem mem_stepGraph {e : Finset ℕ × ℕ} {z : Finset ℕ} :
    ZFSet.pair (ZFSet.pair (en.{u} e) (en z)) (en t) ∈ stepGraph ↔ IsStep e z t := by
  rw [stepGraph, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, -, y, -, he, e', z', rfl, h⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
    obtain rfl := en_injective h1
    obtain rfl := en_injective h2
    simpa using h
  · exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega e, en_mem_omega z⟩, _, en_mem_omega t,
      rfl, e, z, rfl, by simpa⟩

/-- The relation between a finite set and the pairs with this set as the first component. -/
def IsFirst (s : Finset ℕ) (e : Finset ℕ × ℕ) : Prop := e.1 = s

/-- The parameters of the formula for the order. -/
noncomputable def par : ℕ → ZFSet.{u}
  | 2 => tag
  | 3 => ZFSet.omega
  | 4 => ZFSet.prod ZFSet.omega ZFSet.omega
  | 5 => graph IsWitness
  | 6 => graph (fun (z F : Finset ℕ) ↦ code z ∈ F)
  | 7 => graph Ext
  | 8 => graph (fun (z z' : Finset ℕ) ↦ z ⊆ z')
  | 11 => stepGraph
  | 12 => graph IsFirst
  | 13 => graph (fun (b : ℕ) (z : Finset ℕ) ↦ ∀ a ∈ z, b ≤ a)
  | _ => ∅

/-- The set `x` codes a condition, for the parameters given by the environment. -/
def CondOn (ρ : ℕ → ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  (∀ y ∈ x, (∃ s ∈ ρ 4, y = snoc (ρ 0) s) ∨ ∃ s ∈ ρ 4, y = snoc (ρ 3) s) ∧
  (∀ e ∈ ρ 4, ∃ F ∈ ρ 4, ZFSet.pair e F ∈ ρ 6 ∧
    ∀ c ∈ ρ 4, ZFSet.pair c F ∈ ρ 7 → snoc (ρ 0) c ∈ x) ∧
  (∃ o ∈ ρ 4, snoc (ρ 3) o ∈ x ∧ ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ x → ZFSet.pair o s ∈ ρ 8) ∧
  ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ x → ∃ e ∈ ρ 4, ZFSet.pair s e ∈ ρ 13 ∧
    ∀ z ∈ ρ 4, snoc (ρ 0) z ∈ x → ∃ t ∈ ρ 4,
      snoc (ρ 3) t ∈ x ∧ ∃ w ∈ ρ 5, w = ZFSet.pair e z ∧ ZFSet.pair w t ∈ ρ 12

/-- The second variable is a stronger condition than the third one. -/
def OrderOn (ρ : ℕ → ZFSet.{u}) : Prop :=
  CondOn ρ (ρ 1) ∧ CondOn ρ (ρ 2) ∧
  (∃ b ∈ ρ 4, ∀ z ∈ ρ 4, ZFSet.pair b z ∈ ρ 14 → snoc (ρ 0) z ∈ ρ 1 →
    ∃ y ∈ ρ 4, snoc (ρ 0) y ∈ ρ 2 ∧ ZFSet.pair y z ∈ ρ 9) ∧
  ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ ρ 1 → snoc (ρ 3) s ∈ ρ 2

/-- The formula for the order. -/
def OrderForm (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ z ∈ W, z = ∅ ∧ OrderOn (envCons z ρ)

open PureDelta0 in
/-- Being the code of a condition is a bounded property. -/
theorem condOn_pure (i : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CondOn ρ (ρ i)) := by
  refine .and ?_ (.and ?_ (.and ?_ ?_))
  · exact ball i ((bex 5 (isSnoc 2 0 1)).or (bex 5 (isSnoc 5 0 1)))
  · exact ball 4 (bex 5 ((pair_mem 1 0 8).and
      (ball 6 ((pair_mem 0 1 10).imp (snoc_mem (i + 3) 3 0)))))
  · exact bex 4 ((snoc_mem (i + 1) 4 0).and
      (ball 5 ((snoc_mem (i + 2) 5 0).imp (pair_mem 1 0 10))))
  · exact ball 4 ((snoc_mem (i + 1) 4 0).imp (bex 5 ((pair_mem 1 0 15).and
      (ball 6 ((snoc_mem (i + 3) 3 0).imp (bex 7 ((snoc_mem (i + 4) 7 0).and
        (bex 9 ((isPair 3 2 0).and (pair_mem 0 1 17))))))))))

open PureDelta0 in
/-- The order is given by a bounded formula. -/
theorem orderOn_pure : PureDelta0 (OrderOn.{u}) := by
  refine .and (condOn_pure 1) (.and (condOn_pure 2) (.and ?_ ?_))
  · exact bex 4 (ball 5 ((pair_mem 1 0 16).imp ((snoc_mem 3 2 0).imp
      (bex 6 ((snoc_mem 5 3 0).and (pair_mem 0 1 12))))))
  · exact ball 4 ((snoc_mem 2 4 0).imp (snoc_mem 3 4 0))

/-- The environment with two given sets and the parameters. -/
noncomputable def env (q p : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons ∅ (BoundedQSet.assign par ∅ ∅ q p)

/-- The bookkeeping sets are not used in the formula. -/
theorem orderOn_assign (c g q p : ZFSet.{u}) :
    OrderOn (envCons ∅ (BoundedQSet.assign par c g q p)) ↔ OrderOn (env q p) := Iff.rfl

/-- The meaning of `CondOn` with the intended parameters. -/
theorem condOn_iff {q p : ZFSet.{u}} :
    CondOn (env q p) x ↔ (∃ o, FCond (dp x) o) ∧ x = cd (dp x) := by
  have h1 : (∀ y ∈ x, (∃ s ∈ (ZFSet.omega : ZFSet.{u}), y = snoc ∅ s) ∨
      ∃ s ∈ (ZFSet.omega : ZFSet.{u}), y = snoc tag s) ↔ x = cd (dp x) := by
    rw [ZFSet.ext_iff]
    simp only [exists_omega (α := Finset ℕ)]
    constructor
    · intro h y
      constructor
      · intro hy
        rcases h y hy with ⟨s, rfl⟩ | ⟨s, rfl⟩
        · exact snoc_empty_mem_cd.mpr hy
        · exact snoc_tag_mem_cd.mpr hy
      · intro hy
        rcases (ZFSet.mem_sep.mp hy).2 with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
        exacts [hs, hs]
    · intro h y hy
      rcases (ZFSet.mem_sep.mp ((h y).mp hy)).2 with ⟨s, -, rfl⟩ | ⟨s, -, rfl⟩
      · exact .inl ⟨s, rfl⟩
      · exact .inr ⟨s, rfl⟩
  have h2 : (∀ e ∈ (ZFSet.omega : ZFSet.{u}), ∃ F ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair e F ∈ par 5 ∧ ∀ c ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair c F ∈ par 6 →
        snoc ∅ c ∈ x) ↔ Good (dp x).Z := by
    rw [good_iff, forall_omega (α := ℕ × ℕ), Prod.forall]
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph,
      IsWitness]
    refine forall_congr' fun m ↦ forall_congr' fun b₀ ↦ ⟨?_, ?_⟩
    · rintro ⟨F, ⟨b, hb, hn, h⟩, hx⟩
      exact ⟨b, hb, F, fun n hn ↦ ⟨hx (fs n) (by rwa [code_fs]), h n hn⟩, hn⟩
    · rintro ⟨b, hb, F, h, hn⟩
      refine ⟨F, ⟨b, hb, hn, fun n hn ↦ (h n hn).2⟩, fun z hz ↦ ?_⟩
      have := (h _ hz).1
      rwa [fs_code] at this
  have h3 : (∃ o ∈ (ZFSet.omega : ZFSet.{u}), snoc tag o ∈ x ∧ ∀ s ∈ (ZFSet.omega : ZFSet.{u}),
      snoc tag s ∈ x → ZFSet.pair o s ∈ par 7) ↔ ∃ o ∈ (dp x).S, ∀ s ∈ (dp x).S, Ext o s := by
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
    rfl
  have h4 : (∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ x → ∃ e ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair s e ∈ graph IsFirst ∧
        ∀ z ∈ (ZFSet.omega : ZFSet.{u}), snoc ∅ z ∈ x →
          ∃ t ∈ (ZFSet.omega : ZFSet.{u}), snoc tag t ∈ x ∧
            ∃ w ∈ ZFSet.prod ZFSet.omega ZFSet.omega, w = ZFSet.pair e z ∧
              ZFSet.pair w t ∈ stepGraph) ↔
      ∀ s ∈ (dp x).S, ∃ b, ∀ z ∈ (dp x).Z, (∀ a ∈ z, b ≤ a) →
        ∃ x' ⊆ z, x'.Nonempty ∧ Below s x' ∧ s ∪ x' ∈ (dp x).S := by
    rw [forall_omega (α := Finset ℕ)]
    refine forall_congr' fun s ↦ imp_congr_right fun hs ↦ ?_
    rw [exists_omega (α := Finset ℕ × ℕ)]
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ)]
    constructor
    · rintro ⟨⟨s', b⟩, he, h⟩
      have he : IsFirst s (s', b) := mem_graph.mp he
      obtain rfl : s' = s := he
      refine ⟨b, fun z hz hge ↦ ?_⟩
      obtain ⟨t, ht, w, -, rfl, hw⟩ := h z hz
      obtain ⟨x', h1, h2, h3, rfl⟩ := mem_stepGraph.mp hw hge
      exact ⟨x', h1, h2, h3, ht⟩
    · rintro ⟨b, h⟩
      have he : IsFirst s (s, b) := rfl
      refine ⟨(s, b), mem_graph.mpr he, fun z hz ↦ ?_⟩
      by_cases hge : ∀ a ∈ z, b ≤ a
      · obtain ⟨x', h1, h2, h3, h4⟩ := h z hz hge
        exact ⟨_, h4, _, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _, en_mem_omega z⟩, rfl,
          mem_stepGraph.mpr fun _ ↦ ⟨x', h1, h2, h3, rfl⟩⟩
      · exact ⟨s, hs, _, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega _, en_mem_omega z⟩, rfl,
          mem_stepGraph.mpr fun h ↦ (hge h).elim⟩
  refine (and_congr h1 (and_congr h2 (and_congr h3 h4))).trans ?_
  constructor
  · rintro ⟨h, hb, ⟨o, ho, h'⟩, h4⟩
    exact ⟨⟨o, hb, ho, h', h4⟩, h⟩
  · rintro ⟨⟨o, hb, ho, h', h4⟩, h⟩
    exact ⟨h, hb, ⟨o, ho, h'⟩, h4⟩

/-- The meaning of `OrderOn` with the intended parameters. -/
theorem orderOn_iff {q p : ZFSet.{u}} : OrderOn (env q p) ↔
    ((∃ o, FCond (dp q) o) ∧ q = cd (dp q)) ∧ ((∃ o, FCond (dp p) o) ∧ p = cd (dp p)) ∧
      FLe (dp q) (dp p) := by
  have h3 : (∃ b ∈ (ZFSet.omega : ZFSet.{u}), ∀ z ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair b z ∈ par 13 → snoc ∅ z ∈ q → ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
        snoc ∅ y ∈ p ∧ ZFSet.pair y z ∈ par 8) ↔
      ∃ b, ∀ z ∈ (dp q).Z, (∀ a ∈ z, b ≤ a) → ∃ y ∈ (dp p).Z, y ⊆ z := by
    rw [exists_omega (α := ℕ)]
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
    exact exists_congr fun b ↦ forall_congr' fun z ↦ forall_comm
  have h4 : (∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ q → snoc tag s ∈ p) ↔
      (dp q).S ⊆ (dp p).S := forall_omega (α := Finset ℕ)
  refine (and_congr condOn_iff (and_congr condOn_iff (and_congr h3 h4))).trans ?_
  exact ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, ⟨h3, h4⟩⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3.refine, h3.sub⟩⟩

/-! ### Definability -/

section Definable

variable [TransitiveModel N]

/-- Being a condition with a given stem is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.PTerm.fcond {P : (ℕ → ZFSet.{u}) → Pre}
    {f : (ℕ → ZFSet.{u}) → Finset ℕ} (hP : PTerm N P) (hf : Term N f) :
    DefinablePred N (fun ρ ↦ FCond (P ρ) (f ρ)) := by
  have h : DefinablePred N (fun ρ ↦ FiniteNorm.Good (P ρ).Z ∧ f ρ ∈ (P ρ).S ∧
      (∀ s ∈ (P ρ).S, Ext (f ρ) s) ∧ ∀ s ∈ (P ρ).S, ∃ b, ∀ z ∈ (P ρ).Z, (∀ a ∈ z, b ≤ a) →
        ∃ x ⊆ z, x.Nonempty ∧ Below s x ∧ s ∪ x ∈ (P ρ).S) := by
    rdef [hP, hf, STerm.good]
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩,
    fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩⟩

/-- The order between pairs is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.PTerm.fle {P Q : (ℕ → ZFSet.{u}) → Pre}
    (hQ : PTerm N Q) (hP : PTerm N P) : DefinablePred N (fun ρ ↦ FLe (Q ρ) (P ρ)) := by
  have h : DefinablePred N (fun ρ ↦ (∃ b, ∀ z ∈ (Q ρ).Z, (∀ a ∈ z, b ≤ a) →
      ∃ y ∈ (P ρ).Z, y ⊆ z) ∧ (Q ρ).S ⊆ (P ρ).S) := by
    rdef [hQ, hP]
  exact h.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.refine, h.sub⟩⟩

/-- The parameters belong to the model. -/
theorem par_mem (n : ℕ) : par.{u} n ∈ N := by
  have h5 : graph.{u} IsWitness ∈ N := graph_mem (by unfold IsWitness; rdef [Term.nor])
  have h6 : graph.{u} (fun (z F : Finset ℕ) ↦ code z ∈ F) ∈ N := graph_mem (by rdef)
  have h7 : graph.{u} Ext ∈ N := graph_mem (by rdef)
  have h8 : graph.{u} (fun (z z' : Finset ℕ) ↦ z ⊆ z') ∈ N := graph_mem (by rdef)
  have h12 : graph.{u} IsFirst ∈ N := graph_mem (by unfold IsFirst; rdef)
  have h13 : graph.{u} (fun (b : ℕ) (z : Finset ℕ) ↦ ∀ a ∈ z, b ≤ a) ∈ N := graph_mem (by rdef)
  have h11 : stepGraph.{u} ∈ N := by
    refine pairSep_mem ?_ (prod_mem omega_mem omega_mem) omega_mem
    have h : DefinablePred N (fun ρ ↦ ∃ s ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ z ∈ (ZFSet.omega : ZFSet.{u}), ρ 0 = ZFSet.pair s z ∧
          IsStep (de (Finset ℕ × ℕ) s) (de (Finset ℕ) z) (de (Finset ℕ) (ρ 1))) := by
      have h1 : DefinablePred N (fun ρ ↦
          IsStep (de (Finset ℕ × ℕ) (ρ 1)) (de (Finset ℕ) (ρ 0)) (de (Finset ℕ) (ρ 3))) := by
        unfold IsStep
        rdef
      zfdef [h1]
    refine h.of_iff fun ρ _ ↦ ?_
    rw [exists_omega (α := Finset ℕ × ℕ)]
    simp only [exists_omega (α := Finset ℕ), de_en]
  unfold par
  split
  exacts [tag_mem_model, omega_mem, prod_mem omega_mem omega_mem, h5, h6, h7, h8, h11, h12, h13,
    empty_mem _]

/-- The order between codes is definable. -/
theorem definable_order : Definable2 N (fun x y ↦ OrderOn (env x y)) := by
  have hc : DefTerm N (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
  have hc' : DefTerm N (fun ρ ↦ cd (dp (ρ 1))) := .cd (.dp (.var 1))
  have h : DefinablePred N (fun ρ ↦ ((∃ o, FCond (dp (ρ 0)) o) ∧ ρ 0 = cd (dp (ρ 0))) ∧
      ((∃ o, FCond (dp (ρ 1)) o) ∧ ρ 1 = cd (dp (ρ 1))) ∧ FLe (dp (ρ 0)) (dp (ρ 1))) := by
    refine .and (.and ?_ (by zfdef [hc])) (.and (.and ?_ (by zfdef [hc'])) ?_)
    all_goals pdef [PTerm.fcond, PTerm.fle]
  exact h.of_iff fun ρ _ ↦ orderOn_iff.symm

end Definable

/-! ### The poset -/

variable [TransitiveModel N]

variable (N) in
/-- The conditions belonging to a transitive model. -/
noncomputable def fkP : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ OrderOn (env x x)) (powersetIn N (finSeqs ZFSet.omega))

/-- The members of the poset are the codes of conditions in the model. -/
theorem mem_fkP : x ∈ fkP N ↔ ∃ p o, RealP N p ∧ FCond p o ∧ x = cd p := by
  rw [fkP, ZFSet.mem_sep, mem_powersetIn finSeqs_omega_mem, orderOn_iff]
  constructor
  · rintro ⟨⟨hx, -⟩, ⟨⟨o, ho⟩, h⟩, -⟩
    exact ⟨_, o, .dp hx, ho, h⟩
  · rintro ⟨p, o, hp, hpo, rfl⟩
    rw [dp_cd]
    exact ⟨⟨hp.cd, cd_subset p⟩, ⟨⟨o, hpo⟩, rfl⟩, ⟨⟨o, hpo⟩, rfl⟩, .refl p⟩

/-- The code of a condition in the model is in the poset. -/
theorem cd_mem_fkP (h : RealP N p) (h' : FCond p o) : cd p ∈ fkP N :=
  mem_fkP.mpr ⟨p, o, h, h', rfl⟩

/-- The set of conditions belongs to the model. -/
theorem fkP_mem : fkP N ∈ N := by
  have h : DefinablePred N (fun ρ ↦ OrderOn (env (ρ 0) (ρ 0))) := by
    have := definable_order (N := N)
    zfdef [this]
  exact sep_mem_of_definable (h.of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem finSeqs_omega_mem)

variable (N) in
/-- The order of the conditions belonging to a transitive model. -/
noncomputable def fkLe : ZFSet.{u} := ZFSet.pairSep (fun x y ↦ OrderOn (env x y)) (fkP N) (fkP N)

/-- The order of the poset in terms of the coded conditions. -/
theorem mem_fkLe : ZFSet.pair x y ∈ fkLe N ↔ ∃ q p o o', RealP N q ∧ RealP N p ∧ FCond q o ∧
    FCond p o' ∧ x = cd q ∧ y = cd p ∧ FLe q p := by
  rw [fkLe, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x', hx, y', hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q, o, hq, hqo, rfl⟩ := mem_fkP.mp hx
    obtain ⟨p, o', hp, hpo, rfl⟩ := mem_fkP.mp hy
    rw [orderOn_iff, dp_cd, dp_cd] at h
    exact ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h.2.2⟩
  · rintro ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h⟩
    refine ⟨_, cd_mem_fkP hq hqo, _, cd_mem_fkP hp hpo, rfl, orderOn_iff.mpr ?_⟩
    rw [dp_cd, dp_cd]
    exact ⟨⟨⟨o, hqo⟩, rfl⟩, ⟨⟨o', hpo⟩, rfl⟩, h⟩

/-- The order of the poset is given by `OrderOn`. -/
theorem pair_mem_fkLe_iff (hx : x ∈ N) (hy : y ∈ N) :
    ZFSet.pair x y ∈ fkLe N ↔ OrderOn (env x y) := by
  rw [mem_fkLe, orderOn_iff]
  constructor
  · rintro ⟨q, p, o, o', -, -, hq, hp, rfl, rfl, h⟩
    rw [dp_cd, dp_cd]
    exact ⟨⟨⟨o, hq⟩, rfl⟩, ⟨⟨o', hp⟩, rfl⟩, h⟩
  · rintro ⟨⟨⟨o, hq⟩, h1⟩, ⟨⟨o', hp⟩, h2⟩, h⟩
    exact ⟨_, _, o, o', .dp hx, .dp hy, hq, hp, h1, h2, h⟩

/-- The largest pair is a condition with empty stem. -/
theorem cond_top : FCond topPre ∅ where
  good := good_singletons.mono fun z hz ↦ by
    obtain ⟨n, rfl⟩ := hz
    exact Finset.singleton_nonempty n
  stem := trivial
  ext s _ := ⟨Finset.empty_subset s, fun _ _ _ _ h ↦ absurd h (Finset.notMem_empty _)⟩
  step s _ := by
    obtain ⟨m, hm⟩ := exists_bound s
    exact ⟨m, fun z hz hge ↦ ⟨z, subset_rfl, hz, below_of_forall_ge hm hge, trivial⟩⟩

/-- The largest pair belongs to the model. -/
theorem realP_top : RealP N topPre := FilterMiller.realP_top

/-- Every condition is below the largest one. -/
theorem le_top (h : FCond p o) : FLe p topPre :=
  ⟨⟨0, fun z hz _ ↦ ⟨z, h.nonempty z hz, subset_rfl⟩⟩, fun _ _ ↦ trivial⟩

variable (N) in
/-- The forcing with good families. -/
noncomputable def fkPoset : ForcingPoset N where
  P := fkP N
  le := fkLe N
  one := cd topPre
  P_mem := fkP_mem
  le_mem := pairSep_mem definable_order fkP_mem fkP_mem
  one_mem := realP_top.cd
  one_mem_P := cd_mem_fkP realP_top cond_top
  le_subset := fun _ h ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun x hx ↦ by
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_fkP.mp hx
    exact mem_fkLe.mpr ⟨p, p, o, o, hp, hp, hpo, hpo, rfl, rfl, .refl p⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h1⟩ := mem_fkLe.mp h
    obtain ⟨p', r, o₂, o₃, -, hr, -, hro, he, rfl, h'⟩ := mem_fkLe.mp h'
    obtain rfl := cd_injective he
    exact mem_fkLe.mpr ⟨q, r, o, o₃, hq, hr, hqo, hro, rfl, rfl, h1.trans h'⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_fkP.mp hx
    exact mem_fkLe.mpr ⟨p, _, o, _, hp, realP_top, hpo, cond_top, rfl, rfl, le_top hpo⟩

/-- The members of the poset are the codes of conditions in the model. -/
theorem mem_P_iff : x ∈ (fkPoset N).P ↔ ∃ p o, RealP N p ∧ FCond p o ∧ x = cd p := mem_fkP

/-- The code of a condition in the model is in the poset. -/
theorem cd_mem_P (h : RealP N p) (h' : FCond p o) : cd p ∈ (fkPoset N).P := cd_mem_fkP h h'

/-- The members of the poset below the code of a condition. -/
theorem le_cd_iff : (fkPoset N).Le x (cd p) ↔
    ∃ q o o', RealP N q ∧ RealP N p ∧ FCond q o ∧ FCond p o' ∧ x = cd q ∧ FLe q p := by
  constructor
  · intro h
    obtain ⟨q, p', o, o', hq, hp, hqo, hpo, rfl, he, h⟩ := mem_fkLe.mp h
    obtain rfl := cd_injective he
    exact ⟨q, o, o', hq, hp, hqo, hpo, rfl, h⟩
  · rintro ⟨q, o, o', hq, hp, hqo, hpo, rfl, h⟩
    exact mem_fkLe.mpr ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h⟩

/-- The order between codes follows from the order between conditions. -/
theorem cd_le (hq : RealP N q) (hp : RealP N p) (hqo : FCond q o) (hpt : FCond p t)
    (h : FLe q p) : (fkPoset N).Le (cd q) (cd p) :=
  le_cd_iff.mpr ⟨q, o, t, hq, hp, hqo, hpt, rfl, h⟩

/-- The forcing with good families is given by one formula in all models. -/
noncomputable def fkDescribed (M : Set ZFSet.{u}) [TransitiveModel M] :
    BoundedQSet.Described M where
  form := OrderForm
  par := par
  X := finSeqs ZFSet.omega
  one := cd topPre
  pure := by
    unfold OrderForm
    exact CanjarIteration.pure_ex ((PureDelta0.isEmpty 0).toPureFormula.and
      orderOn_pure.toPureFormula)
  par_mem := par_mem
  X_mem := finSeqs_omega_mem
  one_mem := realP_top.cd
  one_subset := cd_subset _
  poset := fun N _ _ _ _ _ _ ↦ fkPoset N
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ _ _ _ _ _ x hx ↦ by
    obtain ⟨p, -, -, -, rfl⟩ := mem_P_iff.mp hx
    exact cd_subset p
  form_iff := fun N _ _ c g _ _ σ hσ τ hτ ↦ by
    refine Iff.trans ?_ (pair_mem_fkLe_iff hσ hτ).symm
    constructor
    · rintro ⟨z, -, rfl, h⟩
      exact (orderOn_assign c g σ τ).mp h
    · exact fun h ↦ ⟨∅, empty_mem N, rfl, (orderOn_assign c g σ τ).mpr h⟩

end TopologyByExample.Forcing.FiniteNorm
