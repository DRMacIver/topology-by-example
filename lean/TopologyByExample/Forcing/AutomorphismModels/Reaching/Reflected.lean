/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.ReflectionFormulas
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.SouslinFree.Countable.Preserved
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Stages to which an automorphism reflects with its local traces

Let `f` be a name in a countable support iteration of length `ω₂` whose value `Φ` in the last model
lifts an automorphism. We find stages `ξ` in any given reaching set such that the restriction of `Φ`
to the model of the stage `ξ` has the following properties.

* The restriction belongs to this model, and in all generic extensions of this model by the rest of
  the iteration it is the restriction of the lifted automorphism named by `f`.
* If a one-to-one partial function in the model of the stage `ξ` induces the restriction on its
  domain, then it induces the automorphism on its domain in all these extensions.
* If a sequence in the model of the stage `ξ` misses, modulo finite sets, some partial function
  which induces `Φ` in the last model, then it misses such a function in the model of the stage `ξ`.

The main definition is `StageReflects`, and the main result is `exists_stageReflects`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.Unpredictable Forcing.TrivialInPowerRows Forcing.PPointLimit Forcing.MillerReflect
open TrivialAutomorphisms (ReflectsTo below pair_mem_below)
open TopologyByExample.TrivialAutomorphisms (ofFun st_rd)
open TopologyByExample.Forcing (zfNat_mem_iff)

/-- The name `f` for a lifted automorphism reflects to the stage `ξ`: the restriction of its value
belongs to the model of this stage, and in all extensions by generic filters which agree with `G`
below `ξ`, the value extends this restriction, lifts an automorphism, and is induced by the partial
functions which induce the restriction. -/
structure StageReflects {M : CTM.{u}} (S : CSIterSpec M (aleph2In M.carrier)) {ξ : ZFSet.{u}}
    (hξ : ξ ∈ aleph2In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (last S) G)
    (f : ZFSet.{u}) : Prop where
  /-- The restriction belongs to the model of the stage and lifts an automorphism there. -/
  reflects : ReflectsTo (At hξ hG).carrier (val G f)
  /-- The value is a function in all extensions. -/
  func : ∀ H (hH : IsGeneric (last S) H), part S hξ H = part S hξ G →
    ZFSet.IsFunc (powersetIn (M.extend _ hH).carrier ZFSet.omega)
      (powersetIn (M.extend _ hH).carrier ZFSet.omega) (val H f)
  /-- The value lifts an automorphism in all extensions. -/
  lifts : ∀ H (hH : IsGeneric (last S) H), part S hξ H = part S hξ G →
    LiftsAut (powersetIn (M.extend _ hH).carrier ZFSet.omega) ZFSet.omega (val H f)
  /-- The value extends the restriction in all extensions. -/
  extends_below : ∀ H, IsGeneric (last S) H → part S hξ H = part S hξ G →
    below (At hξ hG).carrier (val G f) ⊆ val H f
  /-- Partial functions which induce the restriction induce the value in all extensions. -/
  induces : ∀ X, Real (At hξ hG).carrier X →
    InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X →
      ∀ H (hH : IsGeneric (last S) H), part S hξ H = part S hξ G →
        InducesOn (M.extend _ hH).carrier (val H f) X

/-! ### Formulas -/

/-- The set `b` contains the code of the pair of `l` and `j`. -/
private def In (V : Set ZFSet.{u}) (J l j b : ZFSet.{u}) : Prop :=
  ∃ q ∈ b, ∃ t ∈ V, t = ZFSet.pair l j ∧ ZFSet.pair t q ∈ J

/-- The set `b` codes a one-to-one partial function which induces `Φ`. -/
private def Ind (V : Set ZFSet.{u}) (w J b Φ : ZFSet.{u}) : Prop :=
  (∀ l ∈ w, ∀ j ∈ w, ∀ l' ∈ w, ∀ j' ∈ w, In V J l j b → In V J l' j' b → (l = l' ↔ j = j')) ∧
    ∀ c ∈ V, c ⊆ w → Good V w J b c Φ

/-- The set `b` is not contained in a member of the sequence coded by `a` up to a finite set. -/
private def Unc (V : Set ZFSet.{u}) (w J a b : ZFSet.{u}) : Prop :=
  ∀ k ∈ w, ∀ m ∈ w, ∃ n ∈ b, m ∈ n ∧ ¬ In V J k n a

/-- If the sequence coded by `a` misses some partial function inducing `Φ`, then it misses the one
coded by `b`. -/
private def Miss (V : Set ZFSet.{u}) (a b Φ J : ZFSet.{u}) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧ ((Ind V w J b Φ ∧ Unc V w J a b) ∨
    ∀ c ∈ V, c ⊆ w → ¬ (Ind V w J c Φ ∧ Unc V w J a c))

private theorem bexF (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
    PureFormula (fun V ρ ↦ ∃ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
  .of_iff (.ex (.and (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun _ hV _ hρ ↦
    ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, hx, h⟩ ↦ ⟨x, hV (hρ i) hx, hx, h⟩⟩

private theorem ballF (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
    PureFormula (fun V ρ ↦ ∀ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
  .of_iff (.all (.imp (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun _ hV _ hρ ↦
    ⟨fun h x hx ↦ h x (hV (hρ i) hx) hx, fun h x _ hx ↦ h x hx⟩

private theorem in_def (J l j b : ℕ) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    In V (ρ J) (ρ l) (ρ j) (ρ b)) :=
  bexF b (.ex ((PureDelta0.isPair (l + 2) (j + 2) 0).and (.pair_mem 0 1 (J + 2))).toPureFormula)

private theorem ind_def (w J b Φ : ℕ) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Ind V (ρ w) (ρ J) (ρ b) (ρ Φ)) :=
  .and (ballF w (ballF (w + 1) (ballF (w + 2) (ballF (w + 3) (.imp (in_def (J + 4) 3 2 (b + 4))
    (.imp (in_def (J + 4) 1 0 (b + 4))
      ((PureDelta0.eq 3 1).iff (.eq 2 0)).toPureFormula))))))
    (.all (.imp (PureDelta0.subset 0 (w + 1)).toPureFormula
      (good_def (w + 1) (J + 1) (b + 1) 0 (Φ + 1))))

private theorem unc_def (w J a b : ℕ) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Unc V (ρ w) (ρ J) (ρ a) (ρ b)) :=
  ballF w (ballF (w + 1) (bexF (b + 2) (.and (PureDelta0.mem 1 0).toPureFormula
    (.not (in_def (J + 3) 2 0 (a + 3))))))

private theorem miss_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Miss V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex (.and (PureDelta0.isOmega 0).toPureFormula (.or (.and (ind_def 0 4 2 3) (unc_def 0 4 1 2))
    (.all (.imp (PureDelta0.subset 0 1).toPureFormula
      (.not (.and (ind_def 1 5 0 4) (unc_def 1 5 2 0)))))))

/-! ### Meaning of the formulas -/

section Meaning

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J Φ : ZFSet.{u}}
  (hJ : ∀ (l j : ℕ) (q : ZFSet.{u}), ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j))

include hJ

private theorem in_iff {b : ZFSet.{u}} {l j : ℕ} : In V J (en l) (en j) b ↔ en (l, j) ∈ b := by
  constructor
  · rintro ⟨q, hq, _, -, rfl, h⟩
    exact (hJ _ _ _).mp h ▸ hq
  · exact fun h ↦ ⟨_, h, _, TransitiveModel.pair_mem
      (TransitiveModel.trans omega_mem (en_mem_omega l))
      (TransitiveModel.trans omega_mem (en_mem_omega j)), rfl, (hJ _ _ _).mpr rfl⟩

private theorem ind_iff
    (hΦ : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ)
    {X : Set (ℕ × ℕ)} : Ind V ZFSet.omega J (st X) Φ ↔ InducesOn V Φ X := by
  have h1 : (∀ l ∈ (ZFSet.omega : ZFSet.{u}), ∀ j ∈ (ZFSet.omega : ZFSet.{u}),
      ∀ l' ∈ (ZFSet.omega : ZFSet.{u}), ∀ j' ∈ (ZFSet.omega : ZFSet.{u}),
        In V J l j (st X) → In V J l' j' (st X) → (l = l' ↔ j = j')) ↔ PartialInj X := by
    have he {m n : ℕ} : en.{u} m = en n ↔ m = n := ⟨fun h ↦ zfNat_injective h, fun h ↦ h ▸ rfl⟩
    constructor
    · intro h p hp q hq
      have h2 := h _ (en_mem_omega p.1) _ (en_mem_omega p.2) _ (en_mem_omega q.1) _
        (en_mem_omega q.2) ((in_iff hJ).mpr (en_mem_st.mpr hp)) ((in_iff hJ).mpr (en_mem_st.mpr hq))
      rwa [he, he] at h2
    · intro h l hl j hj l' hl' j' hj' h2 h3
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨l', rfl⟩ := mem_omega_iff.mp hl'
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
      have h4 := h _ (en_mem_st.mp ((in_iff hJ).mp h2)) _ (en_mem_st.mp ((in_iff hJ).mp h3))
      exact he.trans (h4.trans he.symm)
  constructor
  · exact fun ⟨h2, h3⟩ ↦ (inducesOn_iff hJ hΦ (h1.mp h2)).mp h3
  · exact fun h ↦ ⟨h1.mpr h.1, (inducesOn_iff hJ hΦ h.1).mpr h⟩

private theorem unc_iff {h : ℕ → Set (ℕ × ℕ)} {X : Set (ℕ × ℕ)} :
    Unc V ZFSet.omega J (st {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (st X) ↔
      ∀ k, (X \ h k).Infinite := by
  have hin (k : ℕ) (q : ℕ × ℕ) : In V J (en k) (en q) (st {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) ↔
      q ∈ h k :=
    (in_iff (l := k) (j := Coded.enc q) hJ).trans
      (en_mem_st (T := {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (a := (k, q)))
  constructor
  · intro h1 k hf
    obtain ⟨b, hb⟩ := (hf.image (Coded.enc (α := ℕ × ℕ))).bddAbove
    obtain ⟨n, hn, hbn, h2⟩ := h1 _ (en_mem_omega k) _ (zfNat_mem_omega b)
    obtain ⟨q, hq, rfl⟩ := mem_st.mp hn
    exact (zfNat_mem_iff.mp hbn).not_ge
      (hb ⟨q, ⟨hq, fun h3 ↦ h2 ((hin k q).mpr h3)⟩, rfl⟩)
  · intro h1 k hk m hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hi : Function.Injective (Coded.enc (α := ℕ × ℕ)) :=
      Function.LeftInverse.injective Coded.dec_enc
    obtain ⟨_, ⟨q, hq, rfl⟩, hmq⟩ := ((h1 k).image hi.injOn).exists_gt m
    exact ⟨_, en_mem_st.mpr hq.1, zfNat_mem_iff.mpr hmq, fun h2 ↦
      hq.2 ((hin k q).mp h2)⟩

end Meaning

/-! ### The stage -/

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {f U β₀ : ZFSet.{u}}

/-- **Reflecting stages in a reaching set.** Let the value of the name `f` in the last model lift an
automorphism. There are arbitrarily large stages `ξ` of uncountable cofinality in the reaching set
`U` to which `f` reflects. Moreover, if a sequence in the model of the stage `ξ` misses, modulo
finite sets, some partial function which induces the automorphism in the last model, then it misses
such a function in the model of the stage `ξ`. -/
theorem exists_stageReflects_of_chStages (hAll : ProperIteration.CHStages S)
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U) (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f))
    (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, ξ ∈ U ∧ β₀ ∈ ξ ∧
      CountablyBounded (M.extend _ hG).carrier ξ ∧ StageReflects S hξ hG f ∧
      ∀ h : ℕ → Set (ℕ × ℕ), Real (At hξ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} →
        (∃ X, Real (M.extend _ hG).carrier X ∧ InducesOn (M.extend _ hG).carrier (val G f) X ∧
          ∀ k, (X \ h k).Infinite) →
        ∃ X, Real (At hξ hG).carrier X ∧
          InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X ∧
            ∀ k, (X \ h k).Infinite := by
  have := M.model
  have := (M.extend _ hG).model
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  obtain ⟨J, hJM, hJ⟩ := exists_pairing M.carrier
  -- a condition forcing that the name gives a lifted automorphism
  obtain ⟨p, hp, hpl⟩ := RowHitting.exists_forces hG lifts_def (ρ := fun _ ↦ f) (fun _ ↦ hf)
    (fun _ ↦ hfn) (lifts_iff.mpr ⟨hF, hL⟩)
  obtain ⟨β₁, hβ₁, hpβ⟩ := exists_dom_subset (hG.subset hp)
  let T : Fin 4 → Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
    | 0 => fun _ a b Φ _ ↦ ZFSet.pair a b ∈ Φ
    | 1 => fun V a b Φ w ↦ Pre V w a b Φ
    | 2 => fun V a b Φ J ↦ Test V a b Φ J
    | 3 => fun V a b Φ J ↦ Miss V a b Φ J
  let d : Fin 4 → ZFSet.{u}
    | 0 => ZFSet.omega
    | 1 => ZFSet.omega
    | _ => J
  have hap {a : ZFSet.{u}} (ha : a ∈ (M.extend _ hG).carrier) (haω : a ⊆ ZFSet.omega) :=
    (mem_powersetIn (M := (M.extend _ hG).carrier) omega_mem).mpr ⟨ha, haω⟩
  have h0e : (∅ : ZFSet.{u}) ⊆ ZFSet.omega := fun x hx ↦ (ZFSet.notMem_empty x hx).elim
  obtain ⟨ξ, hξ, hξU, hβξ, hb, hR⟩ := exists_reflecting_stage_of_chStages
    (T := T) (d := d) hAll hG hU hf hfn
    (by
      intro i
      fin_cases i
      exacts [omega_mem, omega_mem, hJM, hJM])
    (by
      intro i
      fin_cases i
      exacts [(PureDelta0.pair_mem 0 1 2).toPureFormula, pre_def, test_def, miss_def])
    (by
      intro i a ha haω
      fin_cases i
      · have h1 := (mem_powersetIn omega_mem).mp (apply_mem_codomain hF (hap ha haω))
        exact ⟨_, h1.1, h1.2, (pair_mem_iff_eq_apply hF (hap ha haω)).mpr rfl⟩
      · obtain ⟨b, hb, c, hc, h1, h2⟩ := hL.2.2.2 a (hap ha haω)
        have h3 := (mem_powersetIn omega_mem).mp hb
        exact ⟨b, h3.1, h3.2, c, ((mem_powersetIn omega_mem).mp hc).1, h1, h2⟩
      · by_cases h1 : ∀ c ∈ (M.extend _ hG).carrier, c ⊆ ZFSet.omega →
            Good (M.extend _ hG).carrier ZFSet.omega J a c (val G f)
        · exact ⟨∅, empty_mem _, h0e, _, omega_mem, rfl, .inl h1⟩
        · push Not at h1
          obtain ⟨c, hc, hcω, h1⟩ := h1
          exact ⟨c, hc, hcω, _, omega_mem, rfl, .inr h1⟩
      · by_cases h1 : ∃ c ∈ (M.extend _ hG).carrier, c ⊆ ZFSet.omega ∧
            Ind (M.extend _ hG).carrier ZFSet.omega J c (val G f) ∧
              Unc (M.extend _ hG).carrier ZFSet.omega J a c
        · obtain ⟨c, hc, hcω, h1⟩ := h1
          exact ⟨c, hc, hcω, _, omega_mem, rfl, .inl h1⟩
        · exact ⟨∅, empty_mem _, h0e, _, omega_mem, rfl, .inr fun c hc hcω h2 ↦
            h1 ⟨c, hc, hcω, h2⟩⟩) (union_mem_of_isOrdinal hκo hβ₀ hβ₁)
  have := (At hξ hG).model
  have hξo := hκo.mem hξ
  have hξs := hκo.isTransitive _ hξ
  have hu := union_mem_of_isOrdinal hκo hβ₀ hβ₁
  have hβ₀ξ : β₀ ∈ ξ := by
    rcases ((hκo.mem hβ₀).subset_iff_eq_or_mem (hκo.mem hu)).mp
      (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) with h | h
    · exact h ▸ hβξ
    · exact hξo.isTransitive _ hβξ h
  have hWH {H : Set ZFSet.{u}} (hH : IsGeneric (last S) H) (hHG : part S hξ H = part S hξ G) :
      (At hξ hG).carrier ⊆ (M.extend _ hH).carrier := by
    have h8 := carrier_upTo (hc := ZFSet.mem_insert_of_mem _ hξ) hξs hH
    have h9 : Unpredictable.upTo S (ZFSet.mem_insert_of_mem _ hξ) H = part S hξ G := hHG
    rwa [h9] at h8
  have hpH {H : Set ZFSet.{u}} (hHG : part S hξ H = part S hξ G) : p ∈ H := by
    have h1 : p ∈ part S hξ G := ⟨(mem_stage_iff (hb := ZFSet.mem_insert _ _) hξs).mpr
      ⟨hG.subset hp, fun x hx ↦ hξo.isTransitive _ hβξ (ZFSet.mem_union.mpr (.inr (hpβ hx)))⟩, hp⟩
    exact (hHG ▸ h1 : p ∈ part S hξ H).2
  obtain ⟨R₀, hR₀, h0, h0'⟩ := hR 0
  obtain ⟨R₁, -, h1, h1'⟩ := hR 1
  obtain ⟨R₂, -, h2, h2'⟩ := hR 2
  obtain ⟨R₃, -, h3, h3'⟩ := hR 3
  have h0' (a b) (h : ZFSet.pair a b ∈ R₀) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (_ : IsGeneric (last S) H),
        part S hξ H = part S hξ G → ZFSet.pair a b ∈ val H f := h0' a b h
  have h1' (a b) (h : ZFSet.pair a b ∈ R₁) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (hH : IsGeneric (last S) H),
        part S hξ H = part S hξ G → Pre (M.extend _ hH).carrier ZFSet.omega a b (val H f) :=
    h1' a b h
  have h2' (a b) (h : ZFSet.pair a b ∈ R₂) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (hH : IsGeneric (last S) H),
        part S hξ H = part S hξ G → Test (M.extend _ hH).carrier a b (val H f) J := h2' a b h
  have h3' (a b) (h : ZFSet.pair a b ∈ R₃) : (a ∈ (At hξ hG).carrier ∧ a ⊆ ZFSet.omega) ∧
      (b ∈ (At hξ hG).carrier ∧ b ⊆ ZFSet.omega) ∧ ∀ H (hH : IsGeneric (last S) H),
        part S hξ H = part S hξ G → Miss (M.extend _ hH).carrier a b (val H f) J := h3' a b h
  -- the restriction to the stage
  have hpW {x : ZFSet.{u}} := mem_powersetIn (M := (At hξ hG).carrier) (y := x) omega_mem
  have hbelm {a b : ZFSet.{u}} (ha : a ∈ powersetIn (At hξ hG).carrier ZFSet.omega)
      (h : ZFSet.pair a b ∈ val G f) : ZFSet.pair a b ∈ R₀ := by
    have ha' := hpW.mp ha
    obtain ⟨b', hb'⟩ := h0 a ha'.1 ha'.2
    rwa [(isFunction_of_isFunc hF).2 _ _ _ h ((h0' a b' hb').2.2 G hG rfl)]
  have hbel : below (At hξ hG).carrier (val G f) = ZFSet.sep (· ∈ R₀)
      (ZFSet.prod (powersetIn (At hξ hG).carrier ZFSet.omega)
        (powersetIn (At hξ hG).carrier ZFSet.omega)) := by
    ext w
    rw [below, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hw ↦ ?_
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨hbelm ha, fun h ↦ (h0' a b h).2.2 G hG rfl⟩
  have hpow : powersetIn (At hξ hG).carrier (ZFSet.omega : ZFSet.{u}) ∈ (At hξ hG).carrier :=
    powersetIn_mem omega_mem
  have hRef : ReflectsTo (At hξ hG).carrier (val G f) := by
    refine .of_closed (hWH hG rfl) hF hL ?_ (fun a ha ↦ ?_) fun a ha ↦ ?_
    · rw [hbel]
      exact sep_mem_of_definable (by zfdef) (prod_mem hpow hpow)
    · have ha' := hpW.mp ha
      obtain ⟨b, hb⟩ := h0 a ha'.1 ha'.2
      obtain ⟨-, h3, h4⟩ := h0' a b hb
      rw [apply_eq_of_mem (isFunction_of_isFunc hF) (h4 G hG rfl)]
      exact hpW.mpr h3
    · have ha' := hpW.mp ha
      obtain ⟨b, hb⟩ := h1 a ha'.1 ha'.2
      obtain ⟨-, h3, h4⟩ := h1' a b hb
      obtain ⟨c, -, h5, h6⟩ := h4 G hG rfl
      refine ⟨b, hpW.mpr h3, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hF) h5]
  have hext {H : Set ZFSet.{u}} (hH : IsGeneric (last S) H) (hHG : part S hξ H = part S hξ G) :
      below (At hξ hG).carrier (val G f) ⊆ val H f := fun w hw ↦ by
    rw [hbel] at hw
    obtain ⟨hw, h⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp hw
    exact (h0' a b h).2.2 H hH hHG
  have hlif {H : Set ZFSet.{u}} (hH : IsGeneric (last S) H) (hHG : part S hξ H = part S hξ G) :
      ZFSet.IsFunc (powersetIn (M.extend _ hH).carrier ZFSet.omega)
        (powersetIn (M.extend _ hH).carrier ZFSet.omega) (val H f) ∧
      LiftsAut (powersetIn (M.extend _ hH).carrier ZFSet.omega) ZFSet.omega (val H f) := by
    have := (M.extend _ hH).model
    exact lifts_iff.mp (hpl H hH (hpH hHG))
  -- the values on the sets of the stage
  have hval {H : Set ZFSet.{u}} (hH : IsGeneric (last S) H) (hHG : part S hξ H = part S hξ G)
      {c : Set ℕ} (hc : Real (At hξ hG).carrier c) :
      ofFun (val H f) c = ofFun (below (At hξ hG).carrier (val G f)) c := by
    have h4 := hext hH hHG (TrivialGluing.pair_mem hRef.func hc)
    have := (M.extend _ hH).model
    rw [ofFun, apply_eq_of_mem (isFunction_of_isFunc (hlif hH hHG).1) h4, ofFun]
  refine ⟨ξ, hξ, hξU, hβ₀ξ, hb, ⟨hRef, fun H hH hHG ↦ (hlif hH hHG).1, fun H hH hHG ↦
    (hlif hH hHG).2, fun H hH hHG ↦ hext hH hHG, fun X hX hi H hH hHG ↦ ?_⟩, fun h hh hX ↦ ?_⟩
  · have := (M.extend _ hH).model
    obtain ⟨b, hb⟩ := h2 (st X) hX (st_subset X)
    obtain ⟨-, ⟨hbW, hbω⟩, h8⟩ := h2' _ b hb
    obtain ⟨_, -, rfl, h8 | h8⟩ := h8 H hH hHG
    · exact (inducesOn_iff hJ (hlif hH hHG).1 hi.1).mp h8
    · refine (h8 ?_).elim
      have hbr : Real (At hξ hG).carrier (rd ℕ b) := real_rd hbW
      have h9 := (good_iff (X := X) hJ (hlif hH hHG).1 (c := rd ℕ b)
        (hWH hH hHG hbr)).mpr fun hd ↦ by
          rw [hval hH hHG hbr]
          exact hi.2 _ hbr hd
      rwa [st_rd hbω] at h9
  · obtain ⟨X, hX, hXi, hXh⟩ := hX
    obtain ⟨b, hb⟩ := h3 _ hh (st_subset _)
    obtain ⟨-, ⟨hbW, hbω⟩, h8⟩ := h3' _ b hb
    obtain ⟨_, -, rfl, h8 | h8⟩ := h8 G hG rfl
    · have hbs : st (rd (ℕ × ℕ) b) = b := by
        ext y
        rw [mem_st]
        constructor
        · rintro ⟨q, hq, rfl⟩
          exact hq
        · intro hy
          have h9 := en_de (α := ℕ × ℕ) (hbω hy)
          exact ⟨de (ℕ × ℕ) y, by rwa [rd, mem_ofPred_eq, h9], h9.symm⟩
      rw [← hbs, ind_iff hJ hF, unc_iff hJ] at h8
      have hbr : Real (At hξ hG).carrier (rd (ℕ × ℕ) b) := real_rd hbW
      refine ⟨_, hbr, ⟨h8.1.1, fun c hc hcd ↦ ?_⟩, h8.2⟩
      rw [← hval hG rfl hc]
      exact h8.1.2 c (hWH hG rfl hc) hcd
    · exact (h8 _ hX (st_subset X) ⟨(ind_iff hJ hF).mpr hXi, (unc_iff hJ).mpr hXh⟩).elim

@[inherit_doc exists_stageReflects_of_chStages]
theorem exists_stageReflects (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (last S) G) (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U) (hf : f ∈ M.carrier) (hfn : IsName (last S).P f)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (val G f))
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega (val G f))
    (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, ξ ∈ U ∧ β₀ ∈ ξ ∧
      CountablyBounded (M.extend _ hG).carrier ξ ∧ StageReflects S hξ hG f ∧
      ∀ h : ℕ → Set (ℕ × ℕ), Real (At hξ hG).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} →
        (∃ X, Real (M.extend _ hG).carrier X ∧ InducesOn (M.extend _ hG).carrier (val G f) X ∧
          ∀ k, (X \ h k).Infinite) →
        ∃ X, Real (At hξ hG).carrier X ∧
          InducesOn (At hξ hG).carrier (below (At hξ hG).carrier (val G f)) X ∧
            ∀ k, (X \ h k).Infinite :=
  exists_stageReflects_of_chStages (hAll.chStages hCH) hG hU hf hfn hF hL hβ₀

end TopologyByExample.TrivialGluing
