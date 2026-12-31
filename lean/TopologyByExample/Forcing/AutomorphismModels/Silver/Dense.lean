/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Local
public import TopologyByExample.Forcing.AutomorphismModels.ReflectionFormulas
public import TopologyByExample.Forcing.AutomorphismModels.Silver.LocalStep
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Density of the induced parts of an automorphism

Consider a countable support iteration of length `ω₂` with the `ℵ₂` chain condition and CH at each
proper initial stage. The iterands are proper and preserve escaping pairs. Suppose the iterand is
Silver forcing at each stage of uncountable cofinality in the reaching set `U`. Let `Φ` in the last
model lift an automorphism of the sets of natural numbers modulo finite sets.

* `exists_locallyInduced_stage`: arbitrarily large stages in `U` have models `W` which contain a
  given set `c` of natural numbers, to which `Φ` reflects together with its induced parts, and in
  which the restriction of `Φ` is induced on the subsets of densely many infinite sets.
* `exists_inducedOn_last`: in the last model each infinite set of natural numbers has an infinite
  subset on whose subsets a relation with finite rows induces `Φ`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing.TrivialInPowerRows

open OpenProblems.Solutions.OcaTrivial TransitiveModel FilterMiller Unpredictable PPointLimit
  MillerReflect TrivialGluing
open LaverHitting.Successor (stage)
open TrivialAutomorphisms (ReflectsTo LocalTo InducedOn below ofFun pair_mem_below ofFun_sterm
  exists_witnessFunction)

/-- The four relations reflected below. The set `x` codes the function `Φ`, a function `w` and a
set. -/
private def Rel (V : Set ZFSet.{u}) (i : Fin 4) (a b x o : ZFSet.{u}) : Prop :=
  ∃ t ∈ V, ∃ Φ ∈ V, ∃ w ∈ V, ∃ c ∈ V, x = ZFSet.pair Φ t ∧ t = ZFSet.pair w c ∧
    match i with
    | 0 => ZFSet.pair a b ∈ Φ
    | 1 => TrivialGluing.Pre V o a b Φ
    | 2 => ZFSet.pair a b ∈ w
    | 3 => b = c

private theorem rel_def (i : Fin 4) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Rel V i (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have h {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
      PureFormula (fun V ρ ↦ ρ 6 = ZFSet.pair (ρ 2) (ρ 3) ∧ ρ 3 = ZFSet.pair (ρ 1) (ρ 0) ∧
        R V ρ) :=
    .and (PureDelta0.isPair 2 3 6).toPureFormula (.and (PureDelta0.isPair 1 0 3).toPureFormula hR)
  fin_cases i
  · exact .ex (.ex (.ex (.ex (h (PureDelta0.pair_mem 4 5 2).toPureFormula))))
  · exact .ex (.ex (.ex (.ex (h (pre_def.reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 2 | _ => 7))))))
  · exact .ex (.ex (.ex (.ex (h (PureDelta0.pair_mem 4 5 1).toPureFormula))))
  · exact .ex (.ex (.ex (.ex (h (PureDelta0.eq 5 0).toPureFormula))))

private theorem rel_iff {V : Set ZFSet.{u}} [TransitiveModel V] {i : Fin 4}
    {a b Φ w c o : ZFSet.{u}} (hΦ : Φ ∈ V) (hw : w ∈ V) (hc : c ∈ V) :
    Rel V i a b (ZFSet.pair Φ (ZFSet.pair w c)) o ↔
      match i with
      | 0 => ZFSet.pair a b ∈ Φ
      | 1 => TrivialGluing.Pre V o a b Φ
      | 2 => ZFSet.pair a b ∈ w
      | 3 => b = c := by
  constructor
  · rintro ⟨t, -, Φ', -, w', -, c', -, h1, h2, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · exact fun h ↦ ⟨_, TransitiveModel.pair_mem hw hc, Φ, hΦ, w, hw, c, hc, rfl, rfl, h⟩

/-- Both notations for the image of a set under a relation have the same meaning. -/
theorem image_eq_img (g : Set (ℕ × ℕ)) (A : Set ℕ) :
    image g A = TrivialAutomorphisms.img g A := by
  ext j
  rw [TrivialAutomorphisms.mem_img]
  exact Iff.rfl

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ U β₀ : ZFSet.{u}} {c : Set ℕ}

/-- **Stages with densely many induced parts.** Let the function `Φ` in the last model of a
countable support iteration of length `ω₂` lift an automorphism, and let the iterands at the stages
of uncountable cofinality in the reaching set `U` be Silver forcing. For each set `c` of natural
numbers in the last model there are arbitrarily large stages in `U` whose models contain `c`, to
which `Φ` and its induced parts reflect, and in which `Φ` is induced on the subsets of densely many
infinite sets. -/
theorem exists_locallyInduced_stage_of_chStages (hAll : ProperIteration.CHStages S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hc : Real (M.extend _ hG).carrier c) (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, ξ ∈ U ∧ β₀ ∈ ξ ∧
      CountablyBounded (M.extend _ hG).carrier ξ ∧ Real (At hξ hG).carrier c ∧
      ReflectsTo (At hξ hG).carrier Φ ∧
      LocalTo (At hξ hG).carrier (M.extend _ hG).carrier (ofFun Φ) ∧
      LocallyInduced (At hξ hG).carrier Φ := by
  have := M.model
  have := (M.extend _ hG).model
  obtain ⟨w, hw, hwf, hwl⟩ := exists_witnessFunction hΦ hF
  obtain ⟨x, hx, hxn, hxv⟩ := TransitiveModel.pair_mem hΦ (TransitiveModel.pair_mem hw hc)
  obtain ⟨f, hf, hfn, rfl⟩ := hΦ
  have hfV : val G f ∈ (M.extend _ hG).carrier := ⟨f, hf, hfn, rfl⟩
  -- a condition which fixes the first component and forces that it lifts an automorphism
  obtain ⟨p, hp, hpl⟩ := RowHitting.exists_forces hG
    (R := fun V ρ ↦ Lifts V (ρ 0) ∧ ∃ t ∈ V, ρ 1 = ZFSet.pair (ρ 0) t)
    (.and lifts_def (.ex (PureDelta0.isPair 1 0 2).toPureFormula))
    (ρ := fun | 0 => f | _ => x) (by rintro (_ | _); exacts [hf, hx])
    (by rintro (_ | _); exacts [hfn, hxn])
    ⟨lifts_iff.mpr ⟨hF, hL⟩, _, TransitiveModel.pair_mem hw hc, hxv⟩
  obtain ⟨β₁, hβ₁, hpβ⟩ := exists_dom_subset (hG.subset hp)
  have hβ := union_mem_of_isOrdinal isOrdinal_aleph2In hβ₀ hβ₁
  have hap {a : ZFSet.{u}} (ha : a ∈ (M.extend _ hG).carrier) (haω : a ⊆ ZFSet.omega) :=
    (mem_powersetIn (M := (M.extend _ hG).carrier) omega_mem).mpr ⟨ha, haω⟩
  obtain ⟨ξ, hξ, hξU, hβξ, hb, hR⟩ := exists_reflecting_stage_of_chStages
    (T := fun i V ↦ Rel V i) (d := fun _ ↦ ZFSet.omega) hAll hG hU hx hxn
    (fun _ ↦ omega_mem) rel_def (by
      intro i a ha haω
      simp only [hxv, rel_iff hfV hw hc]
      fin_cases i
      · have h1 := (mem_powersetIn omega_mem).mp (apply_mem_codomain hF (hap ha haω))
        exact ⟨_, h1.1, h1.2, (pair_mem_iff_eq_apply hF (hap ha haω)).mpr rfl⟩
      · obtain ⟨b, hb, c, hc, h1, h2⟩ := hL.2.2.2 a (hap ha haω)
        have h3 := (mem_powersetIn omega_mem).mp hb
        exact ⟨b, h3.1, h3.2, c, ((mem_powersetIn omega_mem).mp hc).1, h1, h2⟩
      · have h1 := (mem_powersetIn omega_mem).mp (apply_mem_codomain hwf (hap ha haω))
        exact ⟨_, h1.1, h1.2, (pair_mem_iff_eq_apply hwf (hap ha haω)).mpr rfl⟩
      · exact ⟨_, hc, st_subset c, rfl⟩) hβ
  have := (At hξ hG).model
  have hξo := isOrdinal_aleph2In.mem hξ
  have hξs := isOrdinal_aleph2In.isTransitive _ hξ
  have hWN : (At hξ hG).carrier ⊆ (M.extend _ hG).carrier := carrier_upTo hξs hG
  have hsub {β : ZFSet.{u}} (h : β ∈ aleph2In M.carrier) (h1 : β ⊆ β₀ ∪ β₁) : β ∈ ξ :=
    ZFSet.IsOrdinal.mem_of_subset_of_mem (isOrdinal_aleph2In.mem h) hξo h1 hβξ
  have hpξ : p ∈ part S hξ G := ⟨(mem_stage_iff (hb := ZFSet.mem_insert _ _) hξs).mpr
    ⟨hG.subset hp, hpβ.trans (hξo.isTransitive _
      (hsub hβ₁ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))⟩, hp⟩
  have hR' (i : Fin 4) : ∃ R ∈ (At hξ hG).carrier,
      (∀ a ∈ (At hξ hG).carrier, a ⊆ ZFSet.omega → ∃ b, ZFSet.pair a b ∈ R) ∧
      ∀ a b, ZFSet.pair a b ∈ R →
        (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧ (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧
        ∀ H (hH : IsGeneric (last S) H), part S hξ H = part S hξ G →
          Rel (M.extend _ hH).carrier i a b (val H x) ZFSet.omega := hR i
  have hGi {i : Fin 4} {a b : ZFSet.{u}}
      (h : ∀ H (hH : IsGeneric (last S) H), part S hξ H = part S hξ G →
        Rel (M.extend _ hH).carrier i a b (val H x) ZFSet.omega) := by
    have h1 := h G hG rfl
    rw [hxv] at h1
    exact (rel_iff hfV hw hc).mp h1
  obtain ⟨R₀, hR₀, h0, h0'⟩ := hR' 0
  obtain ⟨R₁, -, h1, h1'⟩ := hR' 1
  obtain ⟨R₂, -, h2, h2'⟩ := hR' 2
  obtain ⟨R₃, -, h3, h3'⟩ := hR' 3
  have hpW {x : ZFSet.{u}} := mem_powersetIn (M := (At hξ hG).carrier) (y := x) omega_mem
  -- the set `c` and the closure under the witness function
  have hcW : Real (At hξ hG).carrier c := by
    obtain ⟨b, hb⟩ := h3 ∅ (empty_mem _) fun x hx ↦ (ZFSet.notMem_empty x hx).elim
    obtain ⟨-, h4, h5⟩ := h3' _ b hb
    have h6 : b = st c := hGi h5
    change st c ∈ _
    exact h6 ▸ h4.1
  have hloc : LocalTo (At hξ hG).carrier (M.extend _ hG).carrier (ofFun (val G f)) := by
    refine hwl _ hWN fun a ha ↦ ?_
    obtain ⟨b, hb⟩ := h2 a (hpW.mp ha).1 (hpW.mp ha).2
    obtain ⟨-, h4, h5⟩ := h2' a b hb
    have h6 : ZFSet.pair a b ∈ w := hGi h5
    rw [apply_eq_of_mem (isFunction_of_isFunc hwf) h6]
    exact h4.1
  -- the restriction to the stage
  have hbel : below (At hξ hG).carrier (val G f) = ZFSet.sep (· ∈ R₀)
      (ZFSet.prod (powersetIn (At hξ hG).carrier ZFSet.omega)
        (powersetIn (At hξ hG).carrier ZFSet.omega)) := by
    ext z
    rw [below, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ⟨fun h ↦ ?_, fun h ↦ hGi (h0' a b h).2.2⟩
    obtain ⟨b', hb'⟩ := h0 a (hpW.mp ha).1 (hpW.mp ha).2
    have h4 : ZFSet.pair a b' ∈ val G f := hGi (h0' a b' hb').2.2
    rwa [(isFunction_of_isFunc hF).2 _ _ _ h h4]
  have hpow : powersetIn (At hξ hG).carrier (ZFSet.omega : ZFSet.{u}) ∈ (At hξ hG).carrier :=
    powersetIn_mem omega_mem
  have hRef : ReflectsTo (At hξ hG).carrier (val G f) := by
    refine .of_closed hWN hF hL ?_ (fun a ha ↦ ?_) fun a ha ↦ ?_
    · rw [hbel]
      exact sep_mem_of_definable (by zfdef) (prod_mem hpow hpow)
    · obtain ⟨b, hb⟩ := h0 a (hpW.mp ha).1 (hpW.mp ha).2
      obtain ⟨-, h4, h5⟩ := h0' a b hb
      have h6 : ZFSet.pair a b ∈ val G f := hGi h5
      rw [apply_eq_of_mem (isFunction_of_isFunc hF) h6]
      exact hpW.mpr h4
    · obtain ⟨b, hb⟩ := h1 a (hpW.mp ha).1 (hpW.mp ha).2
      obtain ⟨-, h4, h5⟩ := h1' a b hb
      have h6 : TrivialGluing.Pre (M.extend _ hG).carrier ZFSet.omega a b (val G f) := hGi h5
      obtain ⟨c, -, h7, h8⟩ := h6
      refine ⟨b, hpW.mpr h4, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hF) h7]
  refine ⟨ξ, hξ, hξU, hsub hβ₀ fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hb, hcW, hRef, hloc,
    fun d hd hdi ↦ ?_⟩
  -- the local step
  obtain ⟨hP, hr, -⟩ := (ReflectsTo.self hRef.mem hRef.func hRef.lifts).partialAut
    (isFunction_of_isFunc hRef.func)
  have hof {A : Set ℕ} (hA : Real (At hξ hG).carrier A) :
      ofFun (below (At hξ hG).carrier (val G f)) A = ofFun (val G f) A :=
    hRef.ofFun_below (isFunction_of_isFunc hF) hA
  obtain ⟨B, hBd, hB, hBi, g, hg, hgi⟩ := exists_inducedOn_of_silver
    (Φ := ofFun (below (At hξ hG).carrier (val G f))) (f := f) (α := aleph2In M.carrier)
    hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hξ) fun h ↦ hξs h)
    (part_generic hξ hG) (hS ξ hξ hξU hb) hpξ hf hfn
    hP hr (fun T hT ↦ ofFun_sterm hRef.mem hRef.func hT) (fun H hH hpH hHK ↦ by
      have := (M.extend _ hH).model
      obtain ⟨h4, t, -, ht⟩ := hpl H hH hpH
      obtain ⟨h5, h6⟩ := lifts_iff.mp h4
      refine ⟨h5, h6, fun A hA ↦ ?_⟩
      have hWH : (At hξ hG).carrier ⊆ (M.extend _ hH).carrier := by
        have h8 := carrier_upTo (hc := ZFSet.mem_insert_of_mem _ hξ) hξs hH
        have h9 : Unpredictable.upTo S (ZFSet.mem_insert_of_mem _ hξ) H = part S hξ G := hHK
        rwa [h9] at h8
      obtain ⟨b, hb⟩ := h0 (st A) hA (st_subset A)
      obtain ⟨-, -, h7⟩ := h0' _ b hb
      have h8 : ZFSet.pair (st A) b ∈ val G f := hGi h7
      obtain ⟨t', -, Φ', -, w', -, c', -, h9, -, h10⟩ := h7 H hH hHK
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (h9.symm.trans ht)
      have h11 : apply (val H f) (st A) = b := apply_eq_of_mem (isFunction_of_isFunc h5) h10
      rw [hof hA, ofFun, ofFun, apply_eq_of_mem (isFunction_of_isFunc hF) h8, h11]
      simp [AlmostEq, symmDiff_self]) hd hdi
  exact ⟨B, g, hB, hBd, hBi, hg, hgi.1, fun e he heB ↦ by
    rw [image_eq_img]
    exact hgi.2 e he heB⟩

@[inherit_doc exists_locallyInduced_stage_of_chStages]
theorem exists_locallyInduced_stage (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hc : Real (M.extend _ hG).carrier c) (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, ξ ∈ U ∧ β₀ ∈ ξ ∧
      CountablyBounded (M.extend _ hG).carrier ξ ∧ Real (At hξ hG).carrier c ∧
      ReflectsTo (At hξ hG).carrier Φ ∧
      LocalTo (At hξ hG).carrier (M.extend _ hG).carrier (ofFun Φ) ∧
      LocallyInduced (At hξ hG).carrier Φ :=
  exists_locallyInduced_stage_of_chStages (hAll.chStages hCH) hrow hG hU hS hΦ hF hL hc hβ₀

/-- **Density in the last model.** Each infinite set of natural numbers in the last model has an
infinite subset on whose subsets a relation with finite rows induces `Φ`. -/
theorem exists_inducedOn_last_of_chStages (hAll : ProperIteration.CHStages S)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hc : Real (M.extend _ hG).carrier c) (hci : c.Infinite) :
    ∃ b ⊆ c, Real (M.extend _ hG).carrier b ∧ b.Infinite ∧ ∃ g, Real (M.extend _ hG).carrier g ∧
      InducedOn (M.extend _ hG).carrier (ofFun Φ) b g := by
  have := M.model
  obtain ⟨ξ, hξ, -, -, -, hcW, hRef, hloc, hd⟩ := exists_locallyInduced_stage_of_chStages
    hAll hrow hG hU hS hΦ hF hL hc (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (omega_subset_aleph1In ZFSet.omega_zero))
  have := (At hξ hG).model
  have := (M.extend _ hG).model
  have hWN : (At hξ hG).carrier ⊆ (M.extend _ hG).carrier :=
    carrier_upTo (isOrdinal_aleph2In.isTransitive _ hξ) hG
  obtain ⟨b, g, hb, hbc, hbi, hg, hgf, h⟩ := hd c hcW hci
  exact ⟨b, hbc, hWN hb, hbi, g, hWN hg, hloc.extend b g hb hg
    ((hRef.inducedOn_iff (isFunction_of_isFunc hF)).mp ⟨hgf, fun e he heb ↦ by
      rw [← image_eq_img]
      exact h e he heb⟩)⟩

@[inherit_doc exists_inducedOn_last_of_chStages]
theorem exists_inducedOn_last (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (last S) G)
    (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U)
    (hS : ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U →
      CountablyBounded (M.extend _ hG).carrier ξ →
        ∃ h : M.carrier ⊆ (At hξ hG).carrier,
          (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hc : Real (M.extend _ hG).carrier c) (hci : c.Infinite) :
    ∃ b ⊆ c, Real (M.extend _ hG).carrier b ∧ b.Infinite ∧ ∃ g, Real (M.extend _ hG).carrier g ∧
      InducedOn (M.extend _ hG).carrier (ofFun Φ) b g :=
  exists_inducedOn_last_of_chStages (hAll.chStages hCH) hrow hG hU hS hΦ hF hL hc hci

end TopologyByExample.Forcing.TrivialInPowerRows
