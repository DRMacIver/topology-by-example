/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Coding

/-!
# The forcing with big families

The conditions are the pairs of a big family of finite sets and a set of nodes, such that every
member of the family above a node contains a step to another node. The order is given by
a bounded formula with parameters which are the same in all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {N : Set ZFSet.{u}} {p q r : Pre} {o s t : Finset ℕ} {x y : ZFSet.{u}}

/-! ### Parameters -/

/-- The graph of a relation between numbered types. -/
noncomputable def graph {α β : Type} [Coded α] [Coded β] (R : α → β → Prop) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ R (de α x) (de β y)) ZFSet.omega ZFSet.omega

/-- Membership in the graph of a relation. -/
theorem mem_graph {α β : Type} [Coded α] [Coded β] {R : α → β → Prop} {a : α} {b : β} :
    ZFSet.pair (en.{u} a) (en b) ∈ graph R ↔ R a b := by
  rw [graph, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, -, y, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simpa using h
  · exact fun h ↦ ⟨_, en_mem_omega a, _, en_mem_omega b, rfl, by simpa⟩

/-- The set `t` is a step from `s` inside `z`, if `z` lies above `s`. -/
def IsStep (s z t : Finset ℕ) : Prop := Below s z → ∃ x ⊆ z, x.Nonempty ∧ t = s ∪ x

/-- The graph of the relation `IsStep`. -/
noncomputable def stepGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun w y ↦ ∃ s z : Finset ℕ, w = ZFSet.pair (en s) (en z) ∧
    IsStep s z (de (Finset ℕ) y)) (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega

/-- Membership in the graph of the step relation. -/
theorem mem_stepGraph {z : Finset ℕ} :
    ZFSet.pair (ZFSet.pair (en.{u} s) (en z)) (en t) ∈ stepGraph ↔ IsStep s z t := by
  rw [stepGraph, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, -, y, -, he, s', z', rfl, h⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
    obtain rfl := en_injective h1
    obtain rfl := en_injective h2
    simpa using h
  · exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega s, en_mem_omega z⟩, _, en_mem_omega t,
      rfl, s, z, rfl, by simpa⟩

/-- The parameters of the formula for the order. -/
noncomputable def par : ℕ → ZFSet.{u}
  | 0 => ∅
  | 1 => tag
  | 2 => ZFSet.omega
  | 3 => ZFSet.prod ZFSet.omega ZFSet.omega
  | 4 => graph (fun (e : ℕ × ℕ) (F : Finset ℕ) ↦ Good e.1 e.2 F)
  | 5 => graph (fun (z F : Finset ℕ) ↦ code z ∈ F)
  | 6 => graph Ext
  | 7 => graph (fun (z z' : Finset ℕ) ↦ z ⊆ z')
  | _ => stepGraph

/-- The environment with two given sets and the parameters. -/
noncomputable def env (q p : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => q
  | 1 => p
  | n + 2 => par n

/-- The set `x` codes a condition, for the parameters given by the environment. -/
def CondOn (ρ : ℕ → ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  (∀ y ∈ x, (∃ s ∈ ρ 4, y = snoc (ρ 2) s) ∨ ∃ s ∈ ρ 4, y = snoc (ρ 3) s) ∧
  (∀ e ∈ ρ 4, ∃ F ∈ ρ 4, ZFSet.pair e F ∈ ρ 6 ∧
    ∀ c ∈ ρ 4, ZFSet.pair c F ∈ ρ 7 → snoc (ρ 2) c ∈ x) ∧
  (∃ o ∈ ρ 4, snoc (ρ 3) o ∈ x ∧ ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ x → ZFSet.pair o s ∈ ρ 8) ∧
  ∀ s ∈ ρ 4, ∀ z ∈ ρ 4, snoc (ρ 3) s ∈ x → snoc (ρ 2) z ∈ x → ∃ t ∈ ρ 4,
    snoc (ρ 3) t ∈ x ∧ ∃ w ∈ ρ 5, w = ZFSet.pair s z ∧ ZFSet.pair w t ∈ ρ 10

/-- The first variable is a stronger condition than the second one. -/
def OrderOn (ρ : ℕ → ZFSet.{u}) : Prop :=
  CondOn ρ (ρ 0) ∧ CondOn ρ (ρ 1) ∧
  (∀ z ∈ ρ 4, snoc (ρ 2) z ∈ ρ 0 → ∃ y ∈ ρ 4, snoc (ρ 2) y ∈ ρ 1 ∧ ZFSet.pair y z ∈ ρ 9) ∧
  ∀ s ∈ ρ 4, snoc (ρ 3) s ∈ ρ 0 → snoc (ρ 3) s ∈ ρ 1

open PureDelta0 in
/-- Being the code of a condition is a bounded property. -/
theorem condOn_pure (i : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CondOn ρ (ρ i)) := by
  refine .and ?_ (.and ?_ (.and ?_ ?_))
  · exact ball i ((bex 5 (isSnoc 4 0 1)).or (bex 5 (isSnoc 5 0 1)))
  · exact ball 4 (bex 5 ((pair_mem 1 0 8).and
      (ball 6 ((pair_mem 0 1 10).imp (snoc_mem (i + 3) 5 0)))))
  · exact bex 4 ((snoc_mem (i + 1) 4 0).and
      (ball 5 ((snoc_mem (i + 2) 5 0).imp (pair_mem 1 0 10))))
  · exact ball 4 (ball 5 ((snoc_mem (i + 2) 5 1).imp ((snoc_mem (i + 2) 4 0).imp
      (bex 6 ((snoc_mem (i + 3) 6 0).and (bex 8 ((isPair 3 2 0).and (pair_mem 0 1 14))))))))

open PureDelta0 in
/-- The order is given by a bounded formula. -/
theorem orderOn_pure : PureDelta0 (OrderOn.{u}) := by
  refine .and (condOn_pure 0) (.and (condOn_pure 1) (.and ?_ ?_))
  · exact ball 4 ((snoc_mem 1 3 0).imp (bex 5 ((snoc_mem 3 4 0).and (pair_mem 0 1 11))))
  · exact ball 4 ((snoc_mem 1 4 0).imp (snoc_mem 2 4 0))

/-- Quantification over all elements of a numbered type. -/
theorem forall_omega {α : Type} [Coded α] {P : ZFSet.{u} → Prop} :
    (∀ x ∈ (ZFSet.omega : ZFSet.{u}), P x) ↔ ∀ a : α, P (en a) :=
  ⟨fun h a ↦ h _ (en_mem_omega a), fun h x hx ↦ en_de (α := α) hx ▸ h (de α x)⟩

/-- Quantification over some element of a numbered type. -/
theorem exists_omega {α : Type} [Coded α] {P : ZFSet.{u} → Prop} :
    (∃ x ∈ (ZFSet.omega : ZFSet.{u}), P x) ↔ ∃ a : α, P (en a) :=
  ⟨fun ⟨x, hx, h⟩ ↦ ⟨de α x, (en_de (α := α) hx).symm ▸ h⟩, fun ⟨a, h⟩ ↦ ⟨_, en_mem_omega a, h⟩⟩

/-- The meaning of `CondOn` with the intended parameters. -/
theorem condOn_iff {q p : ZFSet.{u}} :
    CondOn (env q p) x ↔ (∃ o, Cond (dp x) o) ∧ x = cd (dp x) := by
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
      ZFSet.pair e F ∈ par 4 ∧ ∀ c ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair c F ∈ par 5 →
        snoc ∅ c ∈ x) ↔ Big (dp x).Z := by
    rw [big_iff, forall_omega (α := ℕ × ℕ), Prod.forall]
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
    refine forall_congr' fun k ↦ forall_congr' fun m ↦ exists_congr fun F ↦
      and_congr_right fun _ ↦ ?_
    refine ⟨fun h c hc ↦ h (fs c) (by rwa [code_fs]), fun h z hz ↦ ?_⟩
    have := h _ hz
    rwa [fs_code] at this
  have h3 : (∃ o ∈ (ZFSet.omega : ZFSet.{u}), snoc tag o ∈ x ∧ ∀ s ∈ (ZFSet.omega : ZFSet.{u}),
      snoc tag s ∈ x → ZFSet.pair o s ∈ par 6) ↔ ∃ o ∈ (dp x).S, ∀ s ∈ (dp x).S, Ext o s := by
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
    rfl
  have h4 : (∀ s ∈ (ZFSet.omega : ZFSet.{u}), ∀ z ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ x →
      snoc ∅ z ∈ x → ∃ t ∈ (ZFSet.omega : ZFSet.{u}), snoc tag t ∈ x ∧
        ∃ w ∈ par 3, w = ZFSet.pair s z ∧ ZFSet.pair w t ∈ par 8) ↔
      ∀ s ∈ (dp x).S, ∀ z ∈ (dp x).Z, Below s z → ∃ x' ⊆ z, x'.Nonempty ∧ s ∪ x' ∈ (dp x).S := by
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ)]
    refine forall_congr' fun s ↦ ⟨fun h hs z hz hsz ↦ ?_, fun h z hs hz ↦ ?_⟩
    · obtain ⟨t, ht, w, -, rfl, hw⟩ := h z hs hz
      obtain ⟨x', h1, h2, rfl⟩ := mem_stepGraph.mp hw hsz
      exact ⟨x', h1, h2, ht⟩
    · by_cases hsz : Below s z
      · obtain ⟨x', h1, h2, h3⟩ := h hs z hz hsz
        exact ⟨_, h3, _, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega s, en_mem_omega z⟩, rfl,
          mem_stepGraph.mpr fun _ ↦ ⟨x', h1, h2, rfl⟩⟩
      · exact ⟨s, hs, _, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega s, en_mem_omega z⟩, rfl,
          mem_stepGraph.mpr fun h ↦ (hsz h).elim⟩
  refine (and_congr h1 (and_congr h2 (and_congr h3 h4))).trans ?_
  constructor
  · rintro ⟨h, hb, ⟨o, ho, h'⟩, h4⟩
    exact ⟨⟨o, hb, ho, h', h4⟩, h⟩
  · rintro ⟨⟨o, hb, ho, h', h4⟩, h⟩
    exact ⟨h, hb, ⟨o, ho, h'⟩, h4⟩

/-- The meaning of `OrderOn` with the intended parameters. -/
theorem orderOn_iff {q p : ZFSet.{u}} : OrderOn (env q p) ↔
    ((∃ o, Cond (dp q) o) ∧ q = cd (dp q)) ∧ ((∃ o, Cond (dp p) o) ∧ p = cd (dp p)) ∧
      Below' (dp q) (dp p) := by
  have h3 : (∀ z ∈ (ZFSet.omega : ZFSet.{u}), snoc ∅ z ∈ q → ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
      snoc ∅ y ∈ p ∧ ZFSet.pair y z ∈ par 7) ↔ Refine (dp q).Z (dp p).Z := by
    simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
    rfl
  have h4 : (∀ s ∈ (ZFSet.omega : ZFSet.{u}), snoc tag s ∈ q → snoc tag s ∈ p) ↔
      (dp q).S ⊆ (dp p).S := forall_omega (α := Finset ℕ)
  refine (and_congr condOn_iff (and_congr condOn_iff (and_congr h3 h4))).trans ?_
  exact ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, ⟨h3, h4⟩⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h3.refine, h3.sub⟩⟩

/-! ### The poset -/

variable [TransitiveModel N]

/-- The graph of a definable relation belongs to the model. -/
theorem graph_mem {α β : Type} [Coded α] [Coded β] {R : α → β → Prop}
    (h : DefinablePred N (fun ρ ↦ R (de α (ρ 0)) (de β (ρ 1)))) : graph R ∈ N :=
  pairSep_mem (h.of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem

/-- The parameters belong to the model. -/
theorem par_mem : ∀ n, par.{u} n ∈ N
  | 0 => empty_mem _
  | 1 => tag_mem_model
  | 2 => omega_mem
  | 3 => prod_mem omega_mem omega_mem
  | 4 => graph_mem (R := fun (e : ℕ × ℕ) (F : Finset ℕ) ↦ Good e.1 e.2 F) (by unfold Good; pdef)
  | 5 => graph_mem (R := fun (z F : Finset ℕ) ↦ code z ∈ F) (by pdef)
  | 6 => graph_mem (R := Ext) (by pdef)
  | 7 => graph_mem (R := fun (z z' : Finset ℕ) ↦ z ⊆ z') (by pdef)
  | n + 8 => by
    refine pairSep_mem ?_ (prod_mem omega_mem omega_mem) omega_mem
    have h : DefinablePred N (fun ρ ↦ ∃ s ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ z ∈ (ZFSet.omega : ZFSet.{u}), ρ 0 = ZFSet.pair s z ∧
          IsStep (de (Finset ℕ) s) (de (Finset ℕ) z) (de (Finset ℕ) (ρ 1))) := by
      have h1 : DefinablePred N (fun ρ ↦
          IsStep (de (Finset ℕ) (ρ 1)) (de (Finset ℕ) (ρ 0)) (de (Finset ℕ) (ρ 3))) := by
        unfold IsStep
        pdef
      zfdef [h1]
    refine h.of_iff fun ρ _ ↦ ?_
    simp only [exists_omega (α := Finset ℕ), de_en]

/-- The environments with the parameters take values in the model. -/
theorem env_mem (hx : x ∈ N) (hy : y ∈ N) : ∀ n, env x y n ∈ N
  | 0 => hx
  | 1 => hy
  | n + 2 => par_mem n

variable (N) in
/-- The conditions belonging to a transitive model. -/
noncomputable def fmP : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ OrderOn (env x x)) (powersetIn N (finSeqs ZFSet.omega))

/-- The members of the poset are the codes of conditions in the model. -/
theorem mem_fmP : x ∈ fmP N ↔ ∃ p o, RealP N p ∧ Cond p o ∧ x = cd p := by
  rw [fmP, ZFSet.mem_sep, mem_powersetIn finSeqs_omega_mem, orderOn_iff]
  constructor
  · rintro ⟨⟨hx, -⟩, ⟨⟨o, ho⟩, h⟩, -⟩
    exact ⟨_, o, .dp hx, ho, h⟩
  · rintro ⟨p, o, hp, hpo, rfl⟩
    rw [dp_cd]
    exact ⟨⟨hp.cd, cd_subset p⟩, ⟨⟨o, hpo⟩, rfl⟩, ⟨⟨o, hpo⟩, rfl⟩, .refl p⟩

/-- The code of a condition in the model is in the poset. -/
theorem cd_mem_fmP (h : RealP N p) (h' : Cond p o) : cd p ∈ fmP N :=
  mem_fmP.mpr ⟨p, o, h, h', rfl⟩

/-- The order between codes is definable. -/
theorem definable_order : Definable2 N (fun x y ↦ OrderOn (env x y)) := by
  have h := orderOn_pure.{u}.toDefinablePred (M := N)
  refine ((((((((((h.reindex (fun | 0 => 9 | 1 => 10 | n + 2 => 8 - n)).spec
    (par_mem 8)).spec (par_mem 7)).spec (par_mem 6)).spec (par_mem 5)).spec (par_mem 4)).spec
    (par_mem 3)).spec (par_mem 2)).spec (par_mem 1)).spec (par_mem 0)).of_iff fun ρ _ ↦ ?_
  apply Iff.of_eq
  apply congrArg
  funext i
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | i
  iterate 10 rfl
  change envCons _ _ (8 - (i + 8)) = _
  rw [show 8 - (i + 8) = 0 by omega]
  rfl

/-- The set of conditions belongs to the model. -/
theorem fmP_mem : fmP N ∈ N := by
  have h : DefinablePred N (fun ρ ↦ OrderOn (env (ρ 0) (ρ 0))) := by
    have := definable_order (N := N)
    zfdef [this]
  exact sep_mem_of_definable (h.of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem finSeqs_omega_mem)

variable (N) in
/-- The order of the conditions belonging to a transitive model. -/
noncomputable def fmLe : ZFSet.{u} := ZFSet.pairSep (fun x y ↦ OrderOn (env x y)) (fmP N) (fmP N)

/-- The order of the poset in terms of the coded conditions. -/
theorem mem_fmLe : ZFSet.pair x y ∈ fmLe N ↔ ∃ q p o o', RealP N q ∧ RealP N p ∧ Cond q o ∧
    Cond p o' ∧ x = cd q ∧ y = cd p ∧ Below' q p := by
  rw [fmLe, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x', hx, y', hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q, o, hq, hqo, rfl⟩ := mem_fmP.mp hx
    obtain ⟨p, o', hp, hpo, rfl⟩ := mem_fmP.mp hy
    rw [orderOn_iff, dp_cd, dp_cd] at h
    exact ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h.2.2⟩
  · rintro ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h⟩
    refine ⟨_, cd_mem_fmP hq hqo, _, cd_mem_fmP hp hpo, rfl, orderOn_iff.mpr ?_⟩
    rw [dp_cd, dp_cd]
    exact ⟨⟨⟨o, hqo⟩, rfl⟩, ⟨⟨o', hpo⟩, rfl⟩, h⟩

/-- The order of the poset is given by `OrderOn`. -/
theorem pair_mem_fmLe_iff (hx : x ∈ N) (hy : y ∈ N) :
    ZFSet.pair x y ∈ fmLe N ↔ OrderOn (env x y) := by
  rw [mem_fmLe, orderOn_iff]
  constructor
  · rintro ⟨q, p, o, o', -, -, hq, hp, rfl, rfl, h⟩
    rw [dp_cd, dp_cd]
    exact ⟨⟨⟨o, hq⟩, rfl⟩, ⟨⟨o', hp⟩, rfl⟩, h⟩
  · rintro ⟨⟨⟨o, hq⟩, h1⟩, ⟨⟨o', hp⟩, h2⟩, h⟩
    exact ⟨_, _, o, o', .dp hx, .dp hy, hq, hp, h1, h2, h⟩

/-- The weakest condition. -/
def topPre : Pre := ⟨{z | z.Nonempty}, {_s | True}⟩

/-- The largest pair is a condition with empty stem. -/
theorem cond_top : Cond topPre ∅ where
  big k c hc m := by
    refine ⟨{m}, Finset.singleton_nonempty m, Finset.singleton_nonempty m, by simp, c m, by simp⟩
  stem := trivial
  ext s _ := ⟨Finset.empty_subset s, fun _ _ _ _ h ↦ absurd h (Finset.notMem_empty _)⟩
  step s _ z hz _ := ⟨z, subset_rfl, hz, trivial⟩

/-- The largest pair belongs to the model. -/
theorem realP_top : RealP N topPre := by
  refine PTerm.real (P := fun _ ↦ ⟨{z | z.Nonempty}, {_s | True}⟩) (ρ := fun _ ↦ ∅) ?_
    fun _ ↦ empty_mem _
  pdef

/-- Every condition is below the largest one. -/
theorem le_top (h : Cond p o) : Below' p topPre :=
  ⟨.of_subset h.nonempty, fun _ _ ↦ trivial⟩

variable (N) in
/-- The forcing with big families. -/
noncomputable def fmPoset : ForcingPoset N where
  P := fmP N
  le := fmLe N
  one := cd topPre
  P_mem := fmP_mem
  le_mem := pairSep_mem definable_order fmP_mem fmP_mem
  one_mem := realP_top.cd
  one_mem_P := cd_mem_fmP realP_top cond_top
  le_subset := fun _ h ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun x hx ↦ by
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_fmP.mp hx
    exact mem_fmLe.mpr ⟨p, p, o, o, hp, hp, hpo, hpo, rfl, rfl, .refl p⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨q, p, o, o', hq, hp, hqo, hpo, rfl, rfl, h1⟩ := mem_fmLe.mp h
    obtain ⟨p', r, o₂, o₃, -, hr, -, hro, he, rfl, h'⟩ := mem_fmLe.mp h'
    obtain rfl := cd_injective he
    exact mem_fmLe.mpr ⟨q, r, o, o₃, hq, hr, hqo, hro, rfl, rfl, h1.trans h'⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_fmP.mp hx
    exact mem_fmLe.mpr ⟨p, _, o, _, hp, realP_top, hpo, cond_top, rfl, rfl, le_top hpo⟩

/-- The members of the poset are the codes of conditions in the model. -/
theorem mem_P_iff : x ∈ (fmPoset N).P ↔ ∃ p o, RealP N p ∧ Cond p o ∧ x = cd p := mem_fmP

/-- The code of a condition in the model is in the poset. -/
theorem cd_mem_P (h : RealP N p) (h' : Cond p o) : cd p ∈ (fmPoset N).P := cd_mem_fmP h h'

/-- A pair whose code is in the poset belongs to the model. -/
theorem realP_of_mem (h : cd p ∈ (fmPoset N).P) : RealP N p :=
  realP_iff.mpr (trans fmP_mem h)

/-- A pair whose code is in the poset is a condition. -/
theorem exists_cond (h : cd p ∈ (fmPoset N).P) : ∃ o, Cond p o := by
  obtain ⟨q, o, -, hq, he⟩ := mem_fmP.mp h
  exact ⟨o, cd_injective he ▸ hq⟩

/-- The order of the poset for codes. -/
theorem le_iff (hq : cd q ∈ (fmPoset N).P) (hp : cd p ∈ (fmPoset N).P) :
    (fmPoset N).Le (cd q) (cd p) ↔ Below' q p := by
  constructor
  · intro h
    obtain ⟨q', p', -, -, -, -, -, -, h1, h2, h⟩ := mem_fmLe.mp h
    rwa [cd_injective h1, cd_injective h2]
  · intro h
    obtain ⟨o, ho⟩ := exists_cond hq
    obtain ⟨o', ho'⟩ := exists_cond hp
    exact mem_fmLe.mpr ⟨q, p, o, o', realP_of_mem hq, realP_of_mem hp, ho, ho', rfl, rfl, h⟩

end TopologyByExample.Forcing.FilterMiller
