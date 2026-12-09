/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# TBE-OP-4670: Continuous open homomorphisms can increase the Hausdorff number

We disprove `RecentProgress3Part2.TkachenkoOpenHomomorphismPreservesHausdorffNumber`
(Tkachenko, in *Recent Progress in General Topology III*, Sec. 7.2, p. 862): there exists a
continuous open surjective homomorphism `π : G →* H` between Hausdorff abelian paratopological
groups with `Hs(G) ≤ ℵ₀ < Hs(H)`.

## Counterexample

Let `S` be the Sorgenfrey line `(ℝ, +, τ_S)`, let `e : ℝ → ℝ` be `fun _ => 1`, and let
`Σ := {b : ℝ → ℝ | {r | b r ≠ 0}.Countable}`. Define the subgroups
`K := {q · e + b | q ∈ ℚ, b ∈ Σ}` (with the subspace product topology from `ℝ → ℝ`) and
`T := {s · e + b | s ∈ ℝ, b ∈ Σ}`. Set `G := S × S × K`, `H := ℝ × T`, and define
`π(x, y, a) := (x + y, x · e + a)` with the quotient (coinduced) topology on `H`.

1. `G` and `H` are Hausdorff paratopological groups (`τ_H` refines the Euclidean product topology
   on `ℝ × T`), and `π` is a continuous open surjective homomorphism.
2. `Hs(G) ≤ ℵ₀`: any basic open neighborhood `[0, ε)² × {a | ∀ r ∈ F, |a r| < ε}` of `0` in `G`
   contains `⋂_n (V_n - V_n)` for `V_n = [0, 1/(n+1))² × {a | ∀ r ∈ F, |a r| < ε/2}`.
3. `Hs(H) > ℵ₀`: for `U = π([0, 1)² × K)` and any countable family `𝒱` of open neighborhoods of
   `0` in `H`, let `F = ⋃_{V ∈ 𝒱} F_V` (countable) and `b* = -√2 · 1_F ∈ Σ`. Then
   `z* = (0, √2 · e + b*)` lies outside `U` (since `√2 ∉ ℚ` and `ℝ` is uncountable) yet belongs
   to `V - V` for every `V ∈ 𝒱` by approximating `√2` by `q ∈ ℚ`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4670

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2
open Set Topology Cardinal

/-- The Sorgenfrey line `(ℝ, +, τ_S)` written as a multiplicative commutative group. -/
@[ext]
structure Sorg where
  /-- The underlying real number. -/
  val : ℝ

instance : CommGroup Sorg where
  one := ⟨0⟩
  mul x y := ⟨x.val + y.val⟩
  inv x := ⟨-x.val⟩
  mul_assoc x y z := Sorg.ext (add_assoc _ _ _)
  one_mul x := Sorg.ext (zero_add _)
  mul_one x := Sorg.ext (add_zero _)
  inv_mul_cancel x := Sorg.ext (neg_add_cancel _)
  mul_comm x y := Sorg.ext (add_comm _ _)

instance : TopologicalSpace Sorg where
  IsOpen W := ∀ x ∈ W, ∃ ε : ℝ, 0 < ε ∧ ∀ y : Sorg, x.val ≤ y.val → y.val < x.val + ε → y ∈ W
  isOpen_univ _ _ := ⟨1, zero_lt_one, fun _ _ _ => trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨ε₁, hε₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨ε₂, hε₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hle hlt =>
      ⟨hsub₁ y hle (lt_of_lt_of_le hlt (by linarith [min_le_left ε₁ ε₂])),
       hsub₂ y hle (lt_of_lt_of_le hlt (by linarith [min_le_right ε₁ ε₂]))⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    rcases hx with ⟨W, hW, hxW⟩
    obtain ⟨ε, hε, hsub⟩ := h𝒮 W hW x hxW
    exact ⟨ε, hε, fun y hle hlt => ⟨W, hW, hsub y hle hlt⟩⟩

private lemma isOpen_Ico_sorg (a b : ℝ) : IsOpen {x : Sorg | a ≤ x.val ∧ x.val < b} := by
  intro x hx
  exact ⟨b - x.val, sub_pos.mpr hx.2, fun y hle hlt => ⟨le_trans hx.1 hle, by linarith⟩⟩

private lemma continuous_sorg_val : Continuous Sorg.val := by
  rw [continuous_def]
  intro U hU x hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x.val hx
  refine ⟨ε, hε, fun y hle hlt => hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  exact ⟨by linarith, by linarith⟩

private lemma t2Space_sorg : T2Space Sorg :=
  ⟨fun x y hxy => by
    have hne : x.val ≠ y.val := fun h => hxy (Sorg.ext h)
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
    exact ⟨Sorg.val ⁻¹' U, Sorg.val ⁻¹' V, hUo.preimage continuous_sorg_val,
      hVo.preimage continuous_sorg_val, hxU, hyV, hdisj.preimage _⟩⟩

private lemma isParatopologicalGroup_sorg : IsParatopologicalGroup Sorg := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro x y hxy
  obtain ⟨ε, hε, hsub⟩ := hW (x * y) hxy
  refine ⟨{u : Sorg | x.val ≤ u.val ∧ u.val < x.val + ε / 2},
    {v : Sorg | y.val ≤ v.val ∧ v.val < y.val + ε / 2},
    isOpen_Ico_sorg _ _, isOpen_Ico_sorg _ _,
    ⟨le_rfl, by linarith⟩, ⟨le_rfl, by linarith⟩, ?_⟩
  rintro ⟨u, v⟩ ⟨hu, hv⟩
  exact hsub (u * v) (by change x.val + y.val ≤ u.val + v.val; linarith [hu.1, hv.1])
    (by change u.val + v.val < x.val + y.val + ε; linarith [hu.2, hv.2])

/-- Functions `ℝ → ℝ` with countable support. -/
def IsCountableSupp (b : ℝ → ℝ) : Prop :=
  {r : ℝ | b r ≠ 0}.Countable

lemma isCountableSupp_zero : IsCountableSupp (0 : ℝ → ℝ) := by
  simp [IsCountableSupp]

lemma isCountableSupp_add {b₁ b₂ : ℝ → ℝ}
    (h₁ : IsCountableSupp b₁) (h₂ : IsCountableSupp b₂) : IsCountableSupp (b₁ + b₂) := by
  refine (h₁.union h₂).mono fun r hr => ?_
  by_contra h
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
  exact hr (by simp [h.1, h.2])

lemma isCountableSupp_neg {b : ℝ → ℝ} (h : IsCountableSupp b) : IsCountableSupp (-b) := by
  refine h.mono fun r hr => ?_
  simp only [mem_ofPred_eq, Pi.neg_apply, neg_ne_zero] at hr ⊢
  exact hr

private lemma eq_zero_of_const_countableSupp {s : ℝ} (h : IsCountableSupp (fun _ : ℝ => s)) :
    s = 0 := by
  by_contra hne
  have huniv : {r : ℝ | s ≠ 0} = Set.univ := eq_univ_of_forall (fun _ => hne)
  rw [IsCountableSupp, huniv] at h
  exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) (countable_univ_iff.mp h)

/-- Membership in `K = ℚ · e + Σ ⊆ ℝ^ℝ`. -/
def InK (a : ℝ → ℝ) : Prop :=
  ∃ (q : ℚ) (b : ℝ → ℝ), IsCountableSupp b ∧ a = fun r => (q : ℝ) + b r

/-- Membership in `T = ℝ · e + Σ ⊆ ℝ^ℝ`. -/
def InT (t : ℝ → ℝ) : Prop :=
  ∃ (s : ℝ) (b : ℝ → ℝ), IsCountableSupp b ∧ t = fun r => s + b r

/-- The subgroup `K = ℚ · e + Σ ⊆ ℝ^ℝ`, written multiplicatively with the product subspace
topology. -/
@[ext]
structure KSub where
  /-- The underlying function `ℝ → ℝ`. -/
  val : ℝ → ℝ
  /-- Witness that `val ∈ ℚ · e + Σ`. -/
  prop : InK val

instance : CommGroup KSub where
  one := ⟨0, ⟨0, 0, isCountableSupp_zero, by ext; simp⟩⟩
  mul a₁ a₂ := ⟨a₁.val + a₂.val, by
    rcases a₁.prop with ⟨q₁, b₁, hb₁, h₁⟩
    rcases a₂.prop with ⟨q₂, b₂, hb₂, h₂⟩
    refine ⟨q₁ + q₂, b₁ + b₂, isCountableSupp_add hb₁ hb₂, ?_⟩
    ext r
    simp [h₁, h₂]
    ring⟩
  inv a := ⟨-a.val, by
    rcases a.prop with ⟨q, b, hb, h⟩
    refine ⟨-q, -b, isCountableSupp_neg hb, ?_⟩
    ext r
    simp [h]
    ring⟩
  mul_assoc a b c := KSub.ext (add_assoc _ _ _)
  one_mul a := KSub.ext (zero_add _)
  mul_one a := KSub.ext (add_zero _)
  inv_mul_cancel a := KSub.ext (neg_add_cancel _)
  mul_comm a b := KSub.ext (add_comm _ _)

instance : TopologicalSpace KSub :=
  TopologicalSpace.induced KSub.val inferInstance

private lemma continuous_ksub_eval (r : ℝ) : Continuous (fun a : KSub => a.val r) :=
  (continuous_apply r).comp continuous_induced_dom

private lemma t2Space_ksub : T2Space KSub :=
  ⟨fun a b hab => by
    have hne : a.val ≠ b.val := fun h => hab (KSub.ext h)
    obtain ⟨U, V, hUo, hVo, haU, hbV, hdisj⟩ := t2_separation hne
    exact ⟨KSub.val ⁻¹' U, KSub.val ⁻¹' V, hUo.preimage continuous_induced_dom,
      hVo.preimage continuous_induced_dom, haU, hbV, hdisj.preimage _⟩⟩

private lemma isParatopologicalGroup_ksub : IsParatopologicalGroup KSub := by
  rw [IsParatopologicalGroup, continuous_induced_rng]
  refine continuous_pi fun r => ?_
  exact (continuous_ksub_eval r |>.comp continuous_fst).add
    (continuous_ksub_eval r |>.comp continuous_snd)

/-- The subgroup `T = ℝ · e + Σ ⊆ ℝ^ℝ`, written multiplicatively. -/
@[ext]
structure TSub where
  /-- The underlying function `ℝ → ℝ`. -/
  val : ℝ → ℝ
  /-- Witness that `val ∈ ℝ · e + Σ`. -/
  prop : InT val

instance : CommGroup TSub where
  one := ⟨0, ⟨0, 0, isCountableSupp_zero, by ext; simp⟩⟩
  mul t₁ t₂ := ⟨t₁.val + t₂.val, by
    rcases t₁.prop with ⟨s₁, b₁, hb₁, h₁⟩
    rcases t₂.prop with ⟨s₂, b₂, hb₂, h₂⟩
    refine ⟨s₁ + s₂, b₁ + b₂, isCountableSupp_add hb₁ hb₂, ?_⟩
    ext r
    simp [h₁, h₂]
    ring⟩
  inv t := ⟨-t.val, by
    rcases t.prop with ⟨s, b, hb, h⟩
    refine ⟨-s, -b, isCountableSupp_neg hb, ?_⟩
    ext r
    simp [h]
    ring⟩
  mul_assoc a b c := TSub.ext (add_assoc _ _ _)
  one_mul a := TSub.ext (zero_add _)
  mul_one a := TSub.ext (add_zero _)
  inv_mul_cancel a := TSub.ext (neg_add_cancel _)
  mul_comm a b := TSub.ext (add_comm _ _)

/-- The domain paratopological group `G = S × S × K`. -/
abbrev DomG := Sorg × Sorg × KSub

/-- The codomain group `H = ℝ × T`, written multiplicatively. -/
@[ext]
structure CodH where
  /-- First coordinate in `ℝ`. -/
  fst : ℝ
  /-- Second coordinate in `T = ℝ · e + Σ`. -/
  snd : TSub

instance : CommGroup CodH where
  one := ⟨0, 1⟩
  mul h₁ h₂ := ⟨h₁.fst + h₂.fst, h₁.snd * h₂.snd⟩
  inv h := ⟨-h.fst, h.snd⁻¹⟩
  mul_assoc a b c := CodH.ext (add_assoc _ _ _) (mul_assoc _ _ _)
  one_mul a := CodH.ext (zero_add _) (one_mul _)
  mul_one a := CodH.ext (add_zero _) (mul_one _)
  inv_mul_cancel a := CodH.ext (neg_add_cancel _) (inv_mul_cancel _)
  mul_comm a b := CodH.ext (add_comm _ _) (mul_comm _ _)

/-- The surjective homomorphism `π : G →* H`, `(x, y, a) ↦ (x + y, x · e + a)`. -/
def projHom : DomG →* CodH where
  toFun g := ⟨g.1.val + g.2.1.val, ⟨fun r => g.1.val + g.2.2.val r, by
    rcases g.2.2.prop with ⟨q, b, hb, ha⟩
    exact ⟨g.1.val + (q : ℝ), b, hb, by ext r; simp [ha]; ring⟩⟩⟩
  map_one' := CodH.ext (by change (0 : ℝ) + 0 = 0; ring)
    (TSub.ext (by ext r; change (0 : ℝ) + 0 = 0; ring))
  map_mul' g₁ g₂ := CodH.ext (by change (g₁.1.val + g₂.1.val) + (g₁.2.1.val + g₂.2.1.val) =
      (g₁.1.val + g₁.2.1.val) + (g₂.1.val + g₂.2.1.val); ring)
    (TSub.ext (by
      ext r
      change (g₁.1.val + g₂.1.val) + (g₁.2.2.val r + g₂.2.2.val r) =
        (g₁.1.val + g₁.2.2.val r) + (g₂.1.val + g₂.2.2.val r)
      ring))

private lemma surjective_projHom : Function.Surjective projHom := by
  rintro ⟨u, ⟨t, ⟨s, b, hb, rfl⟩⟩⟩
  refine ⟨(⟨s⟩, ⟨u - s⟩, ⟨b, ⟨0, b, hb, by ext r; simp⟩⟩), ?_⟩
  exact CodH.ext (by change s + (u - s) = u; ring) (TSub.ext (by ext r; rfl))

/-- Equip `CodH` with the quotient topology coinduced by `projHom`. -/
instance : TopologicalSpace CodH :=
  TopologicalSpace.coinduced projHom inferInstance

private lemma isParatopologicalGroup_domG : IsParatopologicalGroup DomG := by
  have h1 : Continuous (fun p : DomG × DomG => p.1.1 * p.2.1) :=
    isParatopologicalGroup_sorg.comp
      ((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))
  have h2 : Continuous (fun p : DomG × DomG => p.1.2.1 * p.2.2.1) :=
    isParatopologicalGroup_sorg.comp
      (((continuous_fst.comp continuous_snd).comp continuous_fst).prodMk
        ((continuous_fst.comp continuous_snd).comp continuous_snd))
  have h3 : Continuous (fun p : DomG × DomG => p.1.2.2 * p.2.2.2) :=
    isParatopologicalGroup_ksub.comp
      (((continuous_snd.comp continuous_snd).comp continuous_fst).prodMk
        ((continuous_snd.comp continuous_snd).comp continuous_snd))
  exact h1.prodMk (h2.prodMk h3)

private lemma t2Space_domG : T2Space DomG := by
  have : T2Space Sorg := t2Space_sorg
  have : T2Space KSub := t2Space_ksub
  infer_instance

private lemma continuous_projHom : Continuous projHom :=
  continuous_coinduced_rng

private lemma isOpenMap_projHom : IsOpenMap projHom := by
  intro U hU
  change IsOpen (projHom ⁻¹' (projHom '' U))
  have heq : projHom ⁻¹' (projHom '' U) =
      ⋃ k : {k : DomG // projHom k = 1}, (fun g : DomG => g * k.val) ⁻¹' U := by
    ext g
    simp only [mem_preimage, mem_image, mem_iUnion]
    constructor
    · rintro ⟨u, hu, hgu⟩
      refine ⟨⟨g⁻¹ * u, ?_⟩, ?_⟩
      · rw [map_mul, map_inv, hgu, inv_mul_cancel]
      · simpa [mul_inv_cancel_left] using hu
    · rintro ⟨⟨k, hk⟩, hgk⟩
      exact ⟨g * k, hgk, by rw [map_mul, hk, mul_one]⟩
  rw [heq]
  refine isOpen_iUnion fun k => hU.preimage ?_
  exact isParatopologicalGroup_domG.comp (continuous_id.prodMk continuous_const)

private lemma isParatopologicalGroup_codH : IsParatopologicalGroup CodH := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro h₁ h₂ hh
  obtain ⟨g₁, rfl⟩ := surjective_projHom h₁
  obtain ⟨g₂, rfl⟩ := surjective_projHom h₂
  have hpre : IsOpen ((fun p : DomG × DomG => p.1 * p.2) ⁻¹' (projHom ⁻¹' W)) :=
    (hW.preimage continuous_projHom).preimage isParatopologicalGroup_domG
  have hmem : (g₁, g₂) ∈ (fun p : DomG × DomG => p.1 * p.2) ⁻¹' (projHom ⁻¹' W) := by
    change projHom (g₁ * g₂) ∈ W
    rw [map_mul]
    exact hh
  obtain ⟨U₁, U₂, hU₁, hU₂, hg₁, hg₂, hsub⟩ := isOpen_prod_iff.mp hpre g₁ g₂ hmem
  refine ⟨projHom '' U₁, projHom '' U₂, isOpenMap_projHom U₁ hU₁, isOpenMap_projHom U₂ hU₂,
    ⟨g₁, hg₁, rfl⟩, ⟨g₂, hg₂, rfl⟩, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨u₁, hu₁, rfl⟩, ⟨u₂, hu₂, rfl⟩⟩
  change projHom u₁ * projHom u₂ ∈ W
  rw [← map_mul]
  exact hsub (show (u₁, u₂) ∈ U₁ ×ˢ U₂ from ⟨hu₁, hu₂⟩)

private lemma t2Space_codH : T2Space CodH := by
  let toEucl : CodH → ℝ × (ℝ → ℝ) := fun h => (h.fst, h.snd.val)
  have hcont : Continuous toEucl := by
    rw [continuous_coinduced_dom]
    refine ((continuous_sorg_val.comp continuous_fst).add
      (continuous_sorg_val.comp (continuous_fst.comp continuous_snd))).prodMk ?_
    refine continuous_pi fun r => ?_
    exact (continuous_sorg_val.comp continuous_fst).add
      ((continuous_ksub_eval r).comp (continuous_snd.comp continuous_snd))
  exact ⟨fun h₁ h₂ hne => by
    have hne' : toEucl h₁ ≠ toEucl h₂ := fun heq => hne <|
      CodH.ext (congrArg Prod.fst heq) (TSub.ext (congrArg Prod.snd heq))
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne'
    exact ⟨toEucl ⁻¹' U, toEucl ⁻¹' V, hUo.preimage hcont, hVo.preimage hcont,
      h1U, h2V, hdisj.preimage _⟩⟩

/-- Basic box neighborhood of `1` in `DomG = S × S × K`. -/
private def domBox (ε : ℝ) (F : Finset ℝ) : Set DomG :=
  {g | (0 ≤ g.1.val ∧ g.1.val < ε) ∧ (0 ≤ g.2.1.val ∧ g.2.1.val < ε) ∧
    ∀ r ∈ F, |g.2.2.val r| < ε}

private lemma one_mem_domBox {ε : ℝ} (hε : 0 < ε) (F : Finset ℝ) :
    (1 : DomG) ∈ domBox ε F := by
  refine ⟨⟨le_rfl, hε⟩, ⟨le_rfl, hε⟩, fun r _ => ?_⟩
  change |(0 : ℝ)| < ε
  simpa using hε

private lemma isOpen_domBox {ε : ℝ} (F : Finset ℝ) : IsOpen (domBox ε F) := by
  have h1 : IsOpen {g : DomG | 0 ≤ g.1.val ∧ g.1.val < ε} :=
    (isOpen_Ico_sorg 0 ε).preimage continuous_fst
  have h2 : IsOpen {g : DomG | 0 ≤ g.2.1.val ∧ g.2.1.val < ε} :=
    (isOpen_Ico_sorg 0 ε).preimage (continuous_fst.comp continuous_snd)
  have h3 : IsOpen {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε} := by
    have heq : {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε} =
        ⋂ r ∈ F, {g : DomG | |g.2.2.val r| < ε} := by ext g; simp
    rw [heq]
    exact isOpen_biInter_finset fun r _ =>
      isOpen_lt (continuous_abs.comp ((continuous_ksub_eval r).comp
        (continuous_snd.comp continuous_snd))) continuous_const
  exact h1.inter (h2.inter h3)

private lemma exists_domBox_subset {U : Set DomG} (hUo : IsOpen U) (hU1 : (1 : DomG) ∈ U) :
    ∃ (ε : ℝ) (F : Finset ℝ), 0 < ε ∧ domBox ε F ⊆ U := by
  classical
  obtain ⟨U₁, U₂₃, hU₁o, hU₂₃o, h1₁, h1₂₃, hsub1⟩ := isOpen_prod_iff.mp hUo 1 1 hU1
  obtain ⟨U₂, U₃, hU₂o, hU₃o, h1₂, h1₃, hsub2⟩ := isOpen_prod_iff.mp hU₂₃o 1 1 h1₂₃
  obtain ⟨ε₁, hε₁, hbox₁⟩ := hU₁o 1 h1₁
  obtain ⟨ε₂, hε₂, hbox₂⟩ := hU₂o 1 h1₂
  have hU₃_nhds : U₃ ∈ 𝓝 (1 : KSub) := hU₃o.mem_nhds h1₃
  rw [nhds_induced, Filter.mem_comap] at hU₃_nhds
  obtain ⟨W, hW_nhds, hW_sub⟩ := hU₃_nhds
  rw [nhds_pi, Filter.mem_pi] at hW_nhds
  obtain ⟨I, hIfin, t, ht_nhds, ht_sub⟩ := hW_nhds
  let F : Finset ℝ := hIfin.toFinset
  have hδ : ∀ r : ℝ, ∃ δ : ℝ, 0 < δ ∧ ∀ y : ℝ, |y| < δ → y ∈ t r := fun r => by
    obtain ⟨δ, hδpos, hball⟩ := Metric.mem_nhds_iff.mp (ht_nhds r)
    refine ⟨δ, hδpos, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    change |y - 0| < δ
    simpa using hy
  choose δ hδpos hδsub using hδ
  let εK : ℝ := if hne : F.Nonempty then F.inf' hne δ else 1
  have hεK_pos : 0 < εK := by
    dsimp only [εK]
    split_ifs with hne
    · exact (Finset.lt_inf'_iff hne).mpr fun r _ => hδpos r
    · exact zero_lt_one
  let ε : ℝ := min (min ε₁ ε₂) εK
  have hε_pos : 0 < ε := lt_min (lt_min hε₁ hε₂) hεK_pos
  refine ⟨ε, F, hε_pos, fun g hg => ?_⟩
  have hε_le₁ : ε ≤ ε₁ := le_trans (min_le_left _ _) (min_le_left _ _)
  have hε_le₂ : ε ≤ ε₂ := le_trans (min_le_left _ _) (min_le_right _ _)
  have hε_leK : ε ≤ εK := min_le_right _ _
  have hg₁ : g.1 ∈ U₁ := hbox₁ g.1 hg.1.1 (by change g.1.val < 0 + ε₁; linarith [hg.1.2])
  have hg₂ : g.2.1 ∈ U₂ := hbox₂ g.2.1 hg.2.1.1 (by change g.2.1.val < 0 + ε₂; linarith [hg.2.1.2])
  have hg₃ : g.2.2 ∈ U₃ := by
    apply hW_sub
    apply ht_sub
    intro r hrI
    have hrF : r ∈ F := hIfin.mem_toFinset.mpr hrI
    have hne : F.Nonempty := ⟨r, hrF⟩
    have hle : εK ≤ δ r := by
      dsimp only [εK]
      rw [dite_eq_left_of_eq_true (eq_true hne)]
      exact Finset.inf'_le δ hrF
    exact hδsub r (g.2.2.val r) (lt_of_lt_of_le (hg.2.2 r hrF) (le_trans hε_leK hle))
  exact hsub1 ⟨hg₁, hsub2 ⟨hg₂, hg₃⟩⟩

private lemma hausdorffNumber_domG_le : hausdorffNumber DomG ≤ ℵ₀ := by
  apply csInf_le ⟨0, fun _ _ => zero_le⟩
  intro U hUo hU1
  obtain ⟨ε, F, hε, hbox⟩ := exists_domBox_subset hUo hU1
  let V : ℕ → Set DomG := fun n =>
    {g | (0 ≤ g.1.val ∧ g.1.val < 1 / ((n : ℝ) + 1)) ∧
         (0 ≤ g.2.1.val ∧ g.2.1.val < 1 / ((n : ℝ) + 1)) ∧
         ∀ r ∈ F, |g.2.2.val r| < ε / 2}
  have hVopen : ∀ n, IsOpen (V n) := fun n => by
    have h1 : IsOpen {g : DomG | 0 ≤ g.1.val ∧ g.1.val < 1 / ((n : ℝ) + 1)} :=
      (isOpen_Ico_sorg 0 _).preimage continuous_fst
    have h2 : IsOpen {g : DomG | 0 ≤ g.2.1.val ∧ g.2.1.val < 1 / ((n : ℝ) + 1)} :=
      (isOpen_Ico_sorg 0 _).preimage (continuous_fst.comp continuous_snd)
    have h3 : IsOpen {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε / 2} := by
      have heq : {g : DomG | ∀ r ∈ F, |g.2.2.val r| < ε / 2} =
          ⋂ r ∈ F, {g : DomG | |g.2.2.val r| < ε / 2} := by ext g; simp
      rw [heq]
      exact isOpen_biInter_finset fun r _ =>
        isOpen_lt (continuous_abs.comp ((continuous_ksub_eval r).comp
          (continuous_snd.comp continuous_snd))) continuous_const
    exact h1.inter (h2.inter h3)
  have hV1 : ∀ n, (1 : DomG) ∈ V n := fun n =>
    ⟨⟨le_rfl, by positivity⟩, ⟨le_rfl, by positivity⟩,
     fun r _ => by change |(0 : ℝ)| < ε / 2; rw [abs_zero]; positivity⟩
  refine ⟨range V, mk_range_le.trans (by simp), ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨hVopen n, hV1 n⟩
  · intro z hz
    apply hbox
    have hx0 : z.1.val = 0 := by
      by_contra hne
      have habs : 0 < |z.1.val| := abs_pos.mpr hne
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / |z.1.val|)
      have hmem := mem_iInter₂.mp hz (V n) ⟨n, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hval : (x * y⁻¹).1.val = x.1.val - y.1.val := sub_eq_add_neg _ _
      have hlt : 1 / ((n : ℝ) + 1) < |x.1.val - y.1.val| := by
        have hlt1 : 1 / |x.1.val - y.1.val| < (n : ℝ) + 1 := by rw [← hval]; linarith
        rw [div_lt_iff₀ hpos]
        have hlt2 := (div_lt_iff₀ (hval ▸ habs)).mp hlt1
        linarith
      have hbound : |x.1.val - y.1.val| < 1 / ((n : ℝ) + 1) := by
        rw [abs_lt]
        exact ⟨by linarith [hxV.1.1, hyV.1.2], by linarith [hxV.1.2, hyV.1.1]⟩
      linarith
    have hy0 : z.2.1.val = 0 := by
      by_contra hne
      have habs : 0 < |z.2.1.val| := abs_pos.mpr hne
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / |z.2.1.val|)
      have hmem := mem_iInter₂.mp hz (V n) ⟨n, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
      have hval : (x * y⁻¹).2.1.val = x.2.1.val - y.2.1.val := sub_eq_add_neg _ _
      have hlt : 1 / ((n : ℝ) + 1) < |x.2.1.val - y.2.1.val| := by
        have hlt1 : 1 / |x.2.1.val - y.2.1.val| < (n : ℝ) + 1 := by rw [← hval]; linarith
        rw [div_lt_iff₀ hpos]
        have hlt2 := (div_lt_iff₀ (hval ▸ habs)).mp hlt1
        linarith
      have hbound : |x.2.1.val - y.2.1.val| < 1 / ((n : ℝ) + 1) := by
        rw [abs_lt]
        exact ⟨by linarith [hxV.2.1.1, hyV.2.1.2], by linarith [hxV.2.1.2, hyV.2.1.1]⟩
      linarith
    have hk : ∀ r ∈ F, |z.2.2.val r| < ε := by
      intro r hr
      have hmem := mem_iInter₂.mp hz (V 0) ⟨0, rfl⟩
      rcases hmem with ⟨x, hxV, y, hyV, rfl⟩
      change |x.2.2.val r + (-y.2.2.val r)| < ε
      calc |x.2.2.val r + (-y.2.2.val r)|
          ≤ |x.2.2.val r| + |-y.2.2.val r| := abs_add_le _ _
        _ = |x.2.2.val r| + |y.2.2.val r| := by rw [abs_neg]
        _ < ε / 2 + ε / 2 := add_lt_add (hxV.2.2 r hr) (hyV.2.2 r hr)
        _ = ε := add_halves ε
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, hk⟩

private lemma sqrt_two_ne_rat (q : ℚ) : Real.sqrt 2 ≠ (q : ℝ) := by
  intro h
  have hsq : (2 : ℝ) = ((q : ℝ) ^ 2) := by
    rw [← h, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  have hqsq : (q : ℚ) ^ 2 = 2 := by exact_mod_cast hsq.symm
  have hnum : (q.num : ℤ) ^ 2 = 2 * (q.den : ℤ) ^ 2 := by
    have hqeq : ((q.num : ℚ) / (q.den : ℚ)) ^ 2 = 2 := by
      simpa [Rat.num_div_den] using hqsq
    have hden0 : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_nz
    have hq2 : (q.num : ℚ) ^ 2 = 2 * (q.den : ℚ) ^ 2 := by
      rw [div_pow, div_eq_iff (pow_ne_zero 2 hden0)] at hqeq
      linarith
    exact_mod_cast hq2
  have hnat2 : (2 : ℕ) ∣ q.num.natAbs := by
    have h2sq : (2 : ℤ) ∣ q.num ^ 2 := ⟨(q.den : ℤ) ^ 2, hnum⟩
    have hnat : (2 : ℕ) ∣ q.num.natAbs ^ 2 := by
      have : ((2 : ℕ) : ℤ) ∣ (((q.num.natAbs ^ 2 : ℕ) : ℤ)) := by
        simpa [sq_abs, Int.natAbs_sq] using h2sq
      exact Int.ofNat_dvd.mp this
    exact Nat.Prime.dvd_of_dvd_pow Nat.prime_two hnat
  have h2dvd_num : (2 : ℤ) ∣ q.num := Int.ofNat_dvd_left.mpr hnat2
  rcases h2dvd_num with ⟨k, hk⟩
  have h2dvd_den : (2 : ℕ) ∣ q.den := by
    have hden_sq : (q.den : ℤ) ^ 2 = 2 * k ^ 2 := by
      have : 4 * k ^ 2 = 2 * (q.den : ℤ) ^ 2 := by rw [← hnum, hk]; ring
      linarith
    have hnat : (2 : ℕ) ∣ q.den ^ 2 := by
      have : ((2 : ℕ) : ℤ) ∣ (((q.den ^ 2 : ℕ) : ℤ)) := ⟨k ^ 2, by simpa using hden_sq⟩
      exact Int.ofNat_dvd.mp this
    exact Nat.Prime.dvd_of_dvd_pow Nat.prime_two hnat
  have hcop : Nat.Coprime q.num.natAbs q.den := q.reduced
  have hdvd1 : (2 : ℕ) ∣ 1 := by
    rw [← hcop.gcd_eq_one]
    exact Nat.dvd_gcd hnat2 h2dvd_den
  omega

private lemma hausdorffNumber_codH_nonempty :
    ({κ : Cardinal.{0} | ∀ U : Set CodH, IsOpen U → (1 : CodH) ∈ U →
      ∃ 𝒱 : Set (Set CodH), #𝒱 ≤ κ ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : CodH) ∈ V) ∧
        (⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹}) ⊆ U}).Nonempty := by
  have : T2Space CodH := t2Space_codH
  refine ⟨#(Set CodH), fun U _ hU1 =>
    ⟨{V : Set CodH | IsOpen V ∧ (1 : CodH) ∈ V}, mk_set_le _, fun _ hV => hV, fun z hz => ?_⟩⟩
  by_cases hz1 : z = 1
  · rwa [hz1]
  · exfalso
    obtain ⟨O₁, O₂, hO₁, hO₂, h1O₁, hzO₂, hdisj⟩ := t2_separation (Ne.symm hz1)
    have hmul_cont : Continuous (fun x : CodH => z * x) :=
      isParatopologicalGroup_codH.comp (continuous_const.prodMk continuous_id)
    let V : Set CodH := O₁ ∩ (fun x : CodH => z * x) ⁻¹' O₂
    have hVo : IsOpen V := hO₁.inter (hO₂.preimage hmul_cont)
    have hV1 : (1 : CodH) ∈ V := ⟨h1O₁, by simpa using hzO₂⟩
    rcases mem_iInter₂.mp hz V ⟨hVo, hV1⟩ with ⟨x, hxV, y, hyV, hzeq⟩
    have hxO₁ : x ∈ O₁ := hxV.1
    have hxO₂ : x ∈ O₂ := by
      have : z * y ∈ O₂ := hyV.2
      rwa [hzeq, inv_mul_cancel_right] at this
    exact Set.disjoint_left.mp hdisj hxO₁ hxO₂

private lemma not_hausdorffNumber_codH_le_aleph0 : ¬ hausdorffNumber CodH ≤ ℵ₀ := by
  classical
  intro hle
  have hmem : hausdorffNumber CodH ∈
      {κ : Cardinal.{0} | ∀ U : Set CodH, IsOpen U → (1 : CodH) ∈ U →
        ∃ 𝒱 : Set (Set CodH), #𝒱 ≤ κ ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : CodH) ∈ V) ∧
          (⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹}) ⊆ U} :=
    csInf_mem hausdorffNumber_codH_nonempty
  let W₀ : Set DomG := domBox 1 ∅
  let U : Set CodH := projHom '' W₀
  have hUo : IsOpen U := isOpenMap_projHom W₀ (isOpen_domBox ∅)
  have hU1 : (1 : CodH) ∈ U := ⟨1, one_mem_domBox zero_lt_one ∅, map_one projHom⟩
  obtain ⟨𝒱, h𝒱card, h𝒱open, h𝒱sub⟩ := hmem U hUo hU1
  have h𝒱count : 𝒱.Countable := Cardinal.mk_le_aleph0_iff.mp (h𝒱card.trans hle)
  have hchoose : ∀ V : 𝒱, ∃ (ε : ℝ) (F : Finset ℝ), 0 < ε ∧ domBox ε F ⊆ projHom ⁻¹' V.val :=
    fun V => exists_domBox_subset ((h𝒱open V.val V.property).1.preimage continuous_projHom)
      (by simpa [map_one] using (h𝒱open V.val V.property).2)
  choose εV FV hεV hBV using hchoose
  let F : Set ℝ := ⋃ V : 𝒱, (FV V : Set ℝ)
  have : Countable 𝒱 := h𝒱count.to_subtype
  have hFcount : F.Countable := countable_iUnion fun V => (FV V).countable_toSet
  let bStar : ℝ → ℝ := fun r => if r ∈ F then -Real.sqrt 2 else 0
  have hbStar : IsCountableSupp bStar := by
    refine hFcount.mono fun r hr => ?_
    by_contra hrF
    exact hr (by simp [bStar, hrF])
  let zStar : CodH := ⟨0, ⟨fun r => Real.sqrt 2 + bStar r, ⟨Real.sqrt 2, bStar, hbStar, rfl⟩⟩⟩
  have hzNotU : zStar ∉ U := by
    rintro ⟨g, hgW₀, hge⟩
    have hxy0 : g.1.val + g.2.1.val = 0 := congrArg CodH.fst hge
    have hx0 : g.1.val = 0 := by linarith [hgW₀.1.1, hgW₀.2.1.1]
    have ha_eq : g.2.2.val = fun r => Real.sqrt 2 + bStar r := by
      have ht := congrArg (fun h : CodH => h.snd.val) hge
      ext r
      have htr := congrFun ht r
      change g.1.val + g.2.2.val r = Real.sqrt 2 + bStar r at htr
      linarith
    rcases g.2.2.prop with ⟨q, b', hb', hq⟩
    have hdiff : IsCountableSupp (fun _ : ℝ => Real.sqrt 2 - (q : ℝ)) := by
      have heq : (fun _ : ℝ => Real.sqrt 2 - (q : ℝ)) = b' + (-bStar) := by
        ext r
        have hr1 := congrFun ha_eq r
        have hr2 := congrFun hq r
        simp only [Pi.add_apply, Pi.neg_apply]
        linarith
      rw [heq]
      exact isCountableSupp_add hb' (isCountableSupp_neg hbStar)
    have hzero := eq_zero_of_const_countableSupp hdiff
    exact sqrt_two_ne_rat q (sub_eq_zero.mp hzero)
  have hzInInter : zStar ∈ ⋂ V ∈ 𝒱, {z : CodH | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹} := by
    refine mem_iInter₂.mpr fun V hV => ?_
    let V' : 𝒱 := ⟨V, hV⟩
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
      (by linarith [hεV V'] : Real.sqrt 2 - εV V' < Real.sqrt 2 + εV V')
    let x : ℝ := Real.sqrt 2 - (q : ℝ)
    have hxabs : |x| < εV V' := abs_lt.mpr ⟨by linarith, by linarith⟩
    let a : KSub := ⟨fun r => (q : ℝ) + bStar r, ⟨q, bStar, hbStar, rfl⟩⟩
    let g₁ : DomG := (⟨max x 0⟩, ⟨max (-x) 0⟩, a)
    let g₂ : DomG := (⟨max (-x) 0⟩, ⟨max x 0⟩, 1)
    have hg₁ : g₁ ∈ domBox (εV V') (FV V') := by
      refine ⟨⟨le_max_right _ _, max_lt (abs_lt.mp hxabs).2 (hεV V')⟩,
        ⟨le_max_right _ _, max_lt (by linarith [(abs_lt.mp hxabs).1]) (hεV V')⟩, fun r hr => ?_⟩
      have hrF : r ∈ F := mem_iUnion.mpr ⟨V', hr⟩
      change |(q : ℝ) + bStar r| < εV V'
      have hb : bStar r = -Real.sqrt 2 := by simp [bStar, hrF]
      rw [hb]
      rw [abs_lt]
      exact ⟨by linarith, by linarith⟩
    have hg₂ : g₂ ∈ domBox (εV V') (FV V') := by
      refine ⟨⟨le_max_right _ _, max_lt (by linarith [(abs_lt.mp hxabs).1]) (hεV V')⟩,
        ⟨le_max_right _ _, max_lt (abs_lt.mp hxabs).2 (hεV V')⟩, fun r _ => ?_⟩
      change |(0 : ℝ)| < εV V'
      simpa using hεV V'
    refine ⟨projHom g₁, hBV V' hg₁, projHom g₂, hBV V' hg₂, ?_⟩
    rw [← map_inv, ← map_mul]
    have hmax : max x 0 - max (-x) 0 = x := by
      rcases le_total x 0 with hxle | hxge
      · rw [max_eq_right hxle, max_eq_left (by linarith)]; ring
      · rw [max_eq_left hxge, max_eq_right (by linarith)]; ring
    refine CodH.ext ?_ (TSub.ext ?_)
    · change (0 : ℝ) = (max x 0 + -max (-x) 0) + (max (-x) 0 + -max x 0)
      ring
    · ext r
      change Real.sqrt 2 + bStar r = (max x 0 + -max (-x) 0) + ((q : ℝ) + bStar r + -(0 : ℝ))
      have : max x 0 + -max (-x) 0 = x := by linarith [hmax]
      rw [this]
      dsimp only [x]
      ring
  exact hzNotU (h𝒱sub hzInInter)

/-- Disproof of `RecentProgress3Part2.TkachenkoOpenHomomorphismPreservesHausdorffNumber`
(TBE-OP-4670). -/
theorem disproved : ¬ TkachenkoOpenHomomorphismPreservesHausdorffNumber := by
  intro h
  have hle := h DomG CodH projHom
    isParatopologicalGroup_domG t2Space_domG
    isParatopologicalGroup_codH t2Space_codH
    continuous_projHom isOpenMap_projHom surjective_projHom
  exact not_hausdorffNumber_codH_le_aleph0 (hle.trans hausdorffNumber_domG_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp4670
