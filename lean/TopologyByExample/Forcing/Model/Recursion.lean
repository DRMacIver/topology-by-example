/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions

/-!
# Recursion on `∈` in a transitive model

Functions defined by well-founded recursion on `∈`. If the step is definable in a transitive model
`M`, then the function maps `M` into `M` and is definable in `M`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- External well-founded `∈`-recursion on `ZFSet.{u}`:
`wfRec G x = G x { (y, wfRec G y) | y ∈ x }`. -/
def wfRec (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  G x (ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val)))
termination_by x
decreasing_by exact y.property

/-- The graph of `wfRec G` restricted to `x`. -/
def wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : x => ZFSet.pair y.val (wfRec G y.val))

theorem wfRec_eq (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    wfRec G x = G x (wfRecGraph G x) := by
  rw [wfRec, wfRecGraph]

theorem mem_wfRecGraph {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {x p : ZFSet.{u}} :
    p ∈ wfRecGraph G x ↔ ∃ y ∈ x, p = ZFSet.pair y (wfRec G y) := by
  unfold wfRecGraph
  rw [ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hy⟩, rfl⟩
    exact ⟨y, hy, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨⟨y, hy⟩, rfl⟩

/-- `IsWfRecApprox G f` means `f` is a function on a transitive domain satisfying the recursive
equation `f(z) = G z (f ↾ z)` at every `z ∈ dom f`. -/
def IsWfRecApprox (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (f : ZFSet.{u}) : Prop :=
  IsFunction f ∧ (dom f).IsTransitive ∧ ∀ z ∈ dom f, apply f z = G z (restrict f z)

/-- Uniqueness of well-founded recursion approximations: any `IsWfRecApprox G f` agrees with
`wfRec G` everywhere on its domain. -/
theorem IsWfRecApprox.apply_eq {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f : ZFSet.{u}}
    (hf : IsWfRecApprox G f) {z : ZFSet.{u}} (hz : z ∈ dom f) :
    apply f z = wfRec G z := by
  induction z using ZFSet.inductionOn with
  | h z ih =>
    rw [hf.2.2 z hz, wfRec_eq]
    congr 1
    ext p
    rw [mem_restrict, mem_wfRecGraph]
    constructor
    · rintro ⟨hpf, y, hyz, w, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hw : w = apply f y := (apply_eq_of_mem hf.1 hpf).symm
      rw [hw, ih y hyz hy_dom]
      exact ⟨y, hyz, rfl⟩
    · rintro ⟨y, hyz, rfl⟩
      have hy_dom : y ∈ dom f := hf.2.1.mem_trans hyz hz
      have hpair : ZFSet.pair y (wfRec G y) ∈ f := by
        rw [← ih y hyz hy_dom]
        exact pair_apply_mem hf.1 hy_dom
      exact ⟨hpair, y, hyz, wfRec G y, rfl⟩

/-- Two `IsWfRecApprox G` functions agree on every element of the intersection of their domains. -/
theorem IsWfRecApprox.agree {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {f₁ f₂ : ZFSet.{u}}
    (hf₁ : IsWfRecApprox G f₁) (hf₂ : IsWfRecApprox G f₂) {z : ZFSet.{u}}
    (h₁ : z ∈ dom f₁) (h₂ : z ∈ dom f₂) : apply f₁ z = apply f₂ z :=
  (hf₁.apply_eq h₁).trans (hf₂.apply_eq h₂).symm

/-- Definability of `IsWfRecApprox G` inside `M` whenever `G` is definable. -/
theorem definable1_isWfRecApprox {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable1 M (IsWfRecApprox G) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- For `f ∈ M`, `IsWfRecApprox G f` is equivalent to:
  -- `IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ d.IsTransitive ∧
  --   ∀ z ∈ d, ∃ r ∈ M, r = restrict f z ∧ ∃ y ∈ M, pair z y ∈ f ∧ y = G z r`
  have hInner : DefinablePred M (fun ρ =>
      ρ 0 = restrict (ρ 3) (ρ 1) ∧
      ∃ y ∈ M, ZFSet.pair (ρ 1) y ∈ ρ 3 ∧ y = G (ρ 1) (ρ 0)) := by
    have hR : DefinablePred M (fun ρ => ρ 0 = restrict (ρ 3) (ρ 1)) :=
      (Delta0Pred.isRestrict hTrans hNe 3 1 0).toDefinable
    have hY : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 4 ∧ ρ 0 = G (ρ 2) (ρ 1)) :=
      (Delta0Pred.pair_mem hTrans hNe 2 0 4).toDefinable.and
        (hGDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))
    exact hR.and (DefinablePred.ex hY)
  have hStep : DefinablePred M (fun ρ =>
      ρ 0 = dom (ρ 1) ∧ (ρ 0).IsTransitive ∧
      ∀ z ∈ ρ 0, ∃ r ∈ M, r = restrict (ρ 1) z ∧
        ∃ y ∈ M, ZFSet.pair z y ∈ ρ 1 ∧ y = G z r) :=
    (Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
      ((Delta0Pred.isTransitive hTrans hNe 0).toDefinable.and
        (DefinablePred.ball hTrans 0 (DefinablePred.ex hInner)))
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧
      ∃ d ∈ M, d = dom (ρ 0) ∧ d.IsTransitive ∧
        ∀ z ∈ d, ∃ r ∈ M, r = restrict (ρ 0) z ∧
          ∃ y ∈ M, ZFSet.pair z y ∈ ρ 0 ∧ y = G z r) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and (DefinablePred.ex hStep)
  refine hFull.of_iff fun ρ hρ => ?_
  have hfM : ρ 0 ∈ M := hρ 0
  unfold IsWfRecApprox
  refine and_congr_right fun hfunc => ?_
  constructor
  · rintro ⟨d, _, rfl, hdTrans, hball⟩
    refine ⟨hdTrans, fun z hz => ?_⟩
    obtain ⟨r, _, rfl, y, _, hyf, hyG⟩ := hball z hz
    rw [apply_eq_of_mem hfunc hyf, hyG]
  · rintro ⟨hdTrans, hball⟩
    refine ⟨dom (ρ 0), dom_mem hfM, rfl, hdTrans, fun z hz => ?_⟩
    have hzM : z ∈ M := hTrans (dom_mem hfM) hz
    have hrM : restrict (ρ 0) z ∈ M := restrict_mem hfM hzM
    refine ⟨restrict (ρ 0) z, hrM, rfl, apply (ρ 0) z, apply_mem hfM hzM,
      pair_apply_mem hfunc hz, hball z hz⟩

/-- Every `x ∈ M` lies in the domain of an `IsWfRecApprox G` function in `M`. -/
theorem exists_wfRecApprox_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) :
    ∃ f ∈ M, IsWfRecApprox G f ∧ x ∈ dom f := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  induction x using ZFSet.inductionOn with
  | h x ih =>
    have hPDef : Definable2 M (fun y f => IsWfRecApprox G f ∧ y ∈ dom f) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ y ∈ x, ∃ f ∈ M, IsWfRecApprox G f ∧ y ∈ dom f :=
      fun y hy => ih y hy (hTrans hx hy)
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef hx hex
    let B' := ZFSet.sep (IsWfRecApprox G) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let f₀ := ZFSet.sUnion B'
    have hf₀M : f₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hf₀_func : IsFunction f₀ := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨f, hfB', hpf⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hfB').2.1.1 p hpf
      · obtain ⟨f₁, hf₁B', hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨f₂, hf₂B', hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hf₁B').2
        have ha₂ := (ZFSet.mem_sep.mp hf₂B').2
        have hdom₁ : a ∈ dom f₁ := mem_dom.mpr ⟨b₁, hp₁⟩
        have hdom₂ : a ∈ dom f₂ := mem_dom.mpr ⟨b₂, hp₂⟩
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂]
        exact ha₁.agree ha₂ hdom₁ hdom₂
    have hdom_f₀ : ∀ z, z ∈ dom f₀ ↔ ∃ f ∈ B', z ∈ dom f := by
      intro z
      simp only [mem_dom, f₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, f, hfB', hbf⟩ => ⟨f, hfB', b, hbf⟩,
        fun ⟨f, hfB', b, hbf⟩ => ⟨b, f, hfB', hbf⟩⟩
    have hf₀_approx : IsWfRecApprox G f₀ := by
      refine ⟨hf₀_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        exact (hdom_f₀ w).mpr ⟨f, hfB', (ZFSet.mem_sep.mp hfB').2.2.1.mem_trans hwz hzf⟩
      · obtain ⟨f, hfB', hzf⟩ := (hdom_f₀ z).mp hz
        have haf : IsWfRecApprox G f := (ZFSet.mem_sep.mp hfB').2
        have hf_sub : f ⊆ f₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨f, hfB', hp⟩
        have happ : apply f₀ z = apply f z :=
          apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hzf))
        have hrest : restrict f₀ z = restrict f z := by
          ext p
          rw [mem_restrict, mem_restrict]
          constructor
          · rintro ⟨hpf₀, y, hyz, w, rfl⟩
            have hyf : y ∈ dom f := haf.2.1.mem_trans hyz hzf
            have hw : w = apply f₀ y := (apply_eq_of_mem hf₀_func hpf₀).symm
            have hwy : apply f₀ y = apply f y :=
              apply_eq_of_mem hf₀_func (hf_sub (pair_apply_mem haf.1 hyf))
            rw [hw, hwy]
            exact ⟨pair_apply_mem haf.1 hyf, y, hyz, apply f y, rfl⟩
          · rintro ⟨hpf, h⟩
            exact ⟨hf_sub hpf, h⟩
        rw [happ, hrest, haf.2.2 z hzf]
    have hx_sub : x ⊆ dom f₀ := by
      intro y hyx
      obtain ⟨f, hfB, haf, hyf⟩ := hB y hyx
      exact (hdom_f₀ y).mpr ⟨f, ZFSet.mem_sep.mpr ⟨hfB, haf⟩, hyf⟩
    by_cases hxdom : x ∈ dom f₀
    · exact ⟨f₀, hf₀M, hf₀_approx, hxdom⟩
    · let valx := G x (restrict f₀ x)
      have hvalxM : valx ∈ M := hGM x hx (restrict f₀ x) (restrict_mem hf₀M hx)
      let f₁ := insert (ZFSet.pair x valx) f₀
      have hf₁M : f₁ ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hx hvalxM) hf₀M
      have hf₁_func : IsFunction f₁ := by
        refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp₀
          · exact ⟨x, valx, rfl⟩
          · exact hf₀_func.1 p hp₀
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
            exact (hxdom (mem_dom.mpr ⟨b₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hxdom (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · exact hf₀_func.2 a b₁ b₂ h1 h2
      have hdom_f₁ : dom f₁ = insert x (dom f₀) := by
        ext z
        simp only [mem_dom, f₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨b, ⟨rfl, _⟩ | hb⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨b, hb⟩
        · rintro (rfl | ⟨b, hb⟩)
          · exact ⟨valx, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨b, Or.inr hb⟩
      have hf₁_approx : IsWfRecApprox G f₁ := by
        refine ⟨hf₁_func, fun z hz w hwz => ?_, fun z hz => ?_⟩
        · rw [hdom_f₁] at hz ⊢
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz₀
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hx_sub hwz))
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hf₀_approx.2.1.mem_trans hwz hz₀))
        · rw [hdom_f₁] at hz
          rcases ZFSet.mem_insert_iff.mp hz with hzx | hz₀
          · rw [hzx]
            have happ : apply f₁ x = valx :=
              apply_eq_of_mem hf₁_func (ZFSet.mem_insert _ _)
            have hrest : restrict f₁ x = restrict f₀ x := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyx, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (ZFSet.mem_irrefl y hyx).elim
                · exact ⟨hp₀, y, hyx, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest]
          · have happ : apply f₁ z = apply f₀ z :=
              apply_eq_of_mem hf₁_func
                (ZFSet.mem_insert_of_mem _ (pair_apply_mem hf₀_func hz₀))
            have hrest : restrict f₁ z = restrict f₀ z := by
              ext p
              rw [mem_restrict, mem_restrict]
              constructor
              · rintro ⟨hp₁, y, hyz, w, rfl⟩
                rcases ZFSet.mem_insert_iff.mp hp₁ with heq | hp₀
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
                  exact (hxdom (hf₀_approx.2.1.mem_trans hyz hz₀)).elim
                · exact ⟨hp₀, y, hyz, w, rfl⟩
              · rintro ⟨hp₀, h⟩
                exact ⟨ZFSet.mem_insert_of_mem _ hp₀, h⟩
            rw [happ, hrest, hf₀_approx.2.2 z hz₀]
      exact ⟨f₁, hf₁M, hf₁_approx, hdom_f₁ ▸ ZFSet.mem_insert x (dom f₀)⟩

/-- **Well-Founded `∈`-Recursion Closure:** `wfRec G` maps `M` into `M`. -/
theorem wfRec_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {x : ZFSet.{u}} (hx : x ∈ M) : wfRec G x ∈ M := by
  obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef hx
  rw [← haf.apply_eq hxd]
  exact apply_mem hfM hx

/-- **Well-Founded `∈`-Recursion Definability:** the graph of `wfRec G` is `Definable2 M`. -/
theorem wfRec_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r)) :
    Definable2 M (fun x y => y = wfRec G x) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef : Definable1 M (IsWfRecApprox G) := definable1_isWfRecApprox hGDef
  have hEx : DefinablePred M (fun ρ =>
      ∃ f ∈ M, IsWfRecApprox G f ∧ ZFSet.pair (ρ 0) (ρ 1) ∈ f) :=
    DefinablePred.ex (hApproxDef.and (Delta0Pred.pair_mem hTrans hNe 1 2 0).toDefinable)
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨f, _, haf, hpf⟩
    have hdom : ρ 0 ∈ dom f := mem_dom.mpr ⟨ρ 1, hpf⟩
    rw [← haf.apply_eq hdom, apply_eq_of_mem haf.1 hpf]
  · intro heq
    obtain ⟨f, hfM, haf, hxd⟩ := exists_wfRecApprox_mem hGM hGDef (hρ 0)
    refine ⟨f, hfM, haf, ?_⟩
    rw [heq, ← haf.apply_eq hxd]
    exact pair_apply_mem haf.1 hxd

theorem isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) :=
  ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec G y, hy⟩,
   fun _ _ _ h1 h2 => by
     obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
     obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
     exact congrArg (wfRec G) hEq⟩

/-- `wfRecGraph G x` is the function with domain `x` and with the values `wfRec G y`. -/
theorem wfRecGraph_props (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) ∧ dom (wfRecGraph G x) = x ∧
      ∀ y ∈ x, apply (wfRecGraph G x) y = wfRec G y := by
  refine ⟨isFunction_wfRecGraph G x, ZFSet.ext fun y ↦ ?_, fun y hy ↦ apply_eq_of_mem
    (isFunction_wfRecGraph G x) (mem_wfRecGraph.mpr ⟨y, hy, rfl⟩)⟩
  rw [mem_dom]
  exact ⟨fun ⟨z, h⟩ ↦ let ⟨y', hy, he⟩ := mem_wfRecGraph.mp h; (ZFSet.pair_inj.mp he).1 ▸ hy,
    fun hy ↦ ⟨_, mem_wfRecGraph.mpr ⟨y, hy, rfl⟩⟩⟩

end TopologyByExample.Forcing
