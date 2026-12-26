/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.OstaszewskiModels.Ground
public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.FillingAxiom.Consistent

/-!
# A sentence for the guessing principle

One sentence expresses the guessing principle for finite sets in all transitive models, and in the
universe of sets it expresses `TopologyByExample.EscapingGuess`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Runs

/-! ### A sentence -/

/-- A bounded characterization of the set of finite subsets of an ordinal. -/
private def FinsAt (W Φ : ZFSet.{u}) : Prop :=
  (∃ y ∈ Φ, y = ∅) ∧ (∀ y ∈ Φ, y ⊆ W) ∧
  (∀ y ∈ Φ, ∀ x ∈ W, ∃ z ∈ Φ, x ∈ z ∧ y ⊆ z ∧ ∀ u ∈ z, u = x ∨ u ∈ y) ∧
  ∀ y ∈ Φ, y = ∅ ∨ ∃ x ∈ y, ∃ z ∈ Φ, z ⊆ y ∧ z ⊆ x ∧ ∀ u ∈ y, u = x ∨ u ∈ z

private theorem fins_def (W Φ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ FinsAt (ρ W) (ρ Φ)) :=
  (PureDelta0.bex Φ (PureDelta0.isEmpty 0)).and
    ((PureDelta0.ball Φ (PureDelta0.subset 0 (W + 1))).and
    ((PureDelta0.ball Φ (PureDelta0.ball (W + 1) (PureDelta0.bex (Φ + 2) ((PureDelta0.mem 1 0).and
      ((PureDelta0.subset 2 0).and (PureDelta0.ball 0 ((PureDelta0.eq 0 2).or
        (PureDelta0.mem 0 3)))))))).and
    (PureDelta0.ball Φ ((PureDelta0.isEmpty 0).or (PureDelta0.bex 0 (PureDelta0.bex (Φ + 2)
      ((PureDelta0.subset 0 2).and ((PureDelta0.subset 0 1).and (PureDelta0.ball 2
        ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 1)))))))))))

/-- A nonempty finite set of ordinals has a largest element. -/
private theorem exists_greatest {W : ZFSet.{u}} (hW : ZFSet.IsOrdinal W) {S : Set ZFSet.{u}}
    (hS : S.Finite) (hSW : ∀ x ∈ S, x ∈ W) (hne : S.Nonempty) :
    ∃ x ∈ S, ∀ y ∈ S, y ∈ x ∨ y = x := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert a S _ _ ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · exact ⟨a, .inl rfl, fun y hy ↦ .inr (hy.resolve_right id)⟩
    obtain ⟨x, hx, h⟩ := ih (fun x hx ↦ hSW x (.inr hx)) hS
    have hao := hW.mem (hSW a (.inl rfl))
    rcases hao.mem_trichotomous (hW.mem (hSW x (.inr hx))) with h' | h' | h'
    · exact ⟨x, .inr hx, fun y hy ↦ hy.elim (fun e ↦ .inl (e ▸ h')) (h y)⟩
    · exact ⟨x, .inr hx, fun y hy ↦ hy.elim (fun e ↦ .inr (e.trans h')) (h y)⟩
    · refine ⟨a, .inl rfl, fun y hy ↦ hy.elim .inr fun hy ↦ .inl ?_⟩
      rcases h y hy with h'' | rfl
      exacts [hao.isTransitive.mem_trans h'' h', h']

private theorem finsAt_iff {W Φ : ZFSet.{u}} (hW : ZFSet.IsOrdinal W) :
    FinsAt W Φ ↔ IsFins W Φ := by
  constructor
  · rintro ⟨⟨_, h0, rfl⟩, hs, hi, hm⟩
    have hins {y x : ZFSet.{u}} (hy : y ∈ Φ) (hx : x ∈ W) : insert x y ∈ Φ := by
      obtain ⟨z, hz, h₁, h₂, h₃⟩ := hi y hy x hx
      have he : z = insert x y := ZFSet.ext fun u ↦ by
        rw [ZFSet.mem_insert_iff]
        exact ⟨h₃ u, fun h ↦ h.elim (· ▸ h₁) fun h ↦ h₂ h⟩
      exact he ▸ hz
    intro y
    refine ⟨fun hy ↦ ⟨hs y hy, ?_⟩, fun ⟨hyW, hf⟩ ↦ ?_⟩
    · have key (x : ZFSet.{u}) : ∀ y ∈ Φ, y ⊆ x → {u | u ∈ y}.Finite := by
        induction x using ZFSet.inductionOn with | _ x ih
        intro y hy hyx
        rcases hm y hy with rfl | ⟨a, ha, z, hz, -, hza, h⟩
        · simp
        · exact ((ih a (hyx ha) z hz hza).insert a).subset fun u hu ↦ h u hu
      exact key W y hy (hs y hy)
    · suffices h : ∀ S : Set ZFSet.{u}, S.Finite → (∀ x ∈ S, x ∈ W) → ∃ z ∈ Φ, ∀ x, x ∈ z ↔ x ∈ S by
        obtain ⟨z, hz, h⟩ := h _ hf fun x hx ↦ hyW hx
        obtain rfl : z = y := ZFSet.ext h
        exact hz
      intro S hS hSW
      induction S, hS using Set.Finite.induction_on with
      | empty => exact ⟨∅, h0, fun x ↦ iff_of_false (ZFSet.notMem_empty x) id⟩
      | @insert a S _ _ ih =>
        obtain ⟨z, hz, h⟩ := ih fun x hx ↦ hSW x (.inr hx)
        exact ⟨_, hins hz (hSW a (.inl rfl)), fun x ↦
          ZFSet.mem_insert_iff.trans (or_congr_right (h x))⟩
  · intro h
    refine ⟨⟨∅, (h ∅).mpr ⟨ZFSet.empty_subset _, by simp⟩, rfl⟩, fun y hy ↦ ((h y).mp hy).1,
      fun y hy x hx ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨hyW, hf⟩ := (h y).mp hy
      obtain ⟨z, hz, hzS⟩ := h.exists_eq (S := insert x {u | u ∈ y}) (hf.insert x)
        fun u hu ↦ hu.elim (· ▸ hx) fun hu ↦ hyW hu
      exact ⟨z, hz, (hzS x).mpr (.inl rfl), fun u hu ↦ (hzS u).mpr (.inr hu),
        fun u hu ↦ (hzS u).mp hu⟩
    · obtain ⟨hyW, hf⟩ := (h y).mp hy
      rcases ZFSet.eq_empty_or_nonempty y with hy0 | ⟨u, hu⟩
      · exact .inl hy0
      obtain ⟨x, hx, hm⟩ := exists_greatest hW hf (fun u hu ↦ hyW hu) ⟨u, hu⟩
      obtain ⟨z, hz, hzS⟩ := h.exists_eq (S := {u | u ∈ y ∧ u ∈ x}) (hf.subset fun u h ↦ h.1)
        fun u hu ↦ hyW hu.1
      exact .inr ⟨x, hx, z, hz, fun u hu ↦ ((hzS u).mp hu).1, fun u hu ↦ ((hzS u).mp hu).2,
        fun u hu ↦ (hm u hu).symm.imp id fun h ↦ (hzS u).mpr ⟨hu, h⟩⟩

private theorem escapes_def (w Φ S a δ F : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    EscapesIn (ρ w) (ρ Φ) (ρ S) (ρ a) (ρ δ) (ρ F)) :=
  ((PureDelta0.ball w (PureDelta0.mem 0 (δ + 1))).and
    ((PureDelta0.ball w (PureDelta0.ball (Φ + 1) ((delta0_tr (S + 2) (δ + 2) 1 0).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 (δ + 3)))))).and
    ((PureDelta0.ball δ (PureDelta0.bex (w + 1) (PureDelta0.bex (Φ + 2)
      ((delta0_tr (S + 3) (δ + 3) 1 0).and (PureDelta0.mem 2 0))))).and
    (PureDelta0.ball w (PureDelta0.ball (w + 1) (PureDelta0.bex (w + 2) ((PureDelta0.mem 1 0).and
      ((PureDelta0.pair_mem 0 2 (a + 3)).and (PureDelta0.bex (Φ + 3) (PureDelta0.bex (Φ + 4)
        ((delta0_tr (S + 5) (δ + 5) 2 1).and ((PureDelta0.bex (w + 5) ((PureDelta0.isSucc 3 0).and
          (delta0_tr (S + 6) (δ + 6) 0 1))).and (PureDelta0.bex (Φ + 5)
            ((PureDelta0.pair_mem 2 0 (F + 6)).and (PureDelta0.subset 0 1))))))))))))))).of_iff
  fun _ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩, fun h ↦ ⟨h.omega, h.sub, h.cover, h.catches⟩⟩

private theorem seq_def (w W Φ S a : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    IsSeq (ρ w) (ρ W) (ρ Φ) (ρ S) (ρ a)) :=
  ((PureDelta0.ball W (PureDelta0.ball (w + 1) (PureDelta0.bex (Φ + 2)
      ((delta0_tr (S + 3) 2 1 0).and (PureDelta0.ball (Φ + 3) ((delta0_tr (S + 4) 3 2 0).imp
        (PureDelta0.eq 0 1))))))).and
    ((PureDelta0.ball W (PureDelta0.ball (w + 1) (PureDelta0.ball (w + 2)
      ((PureDelta0.isSucc 1 0).imp (PureDelta0.ball (Φ + 3) (PureDelta0.ball (Φ + 4)
        ((delta0_tr (S + 5) 4 3 1).imp ((delta0_tr (S + 5) 4 2 0).imp
          (PureDelta0.subset 1 0))))))))).and
    (PureDelta0.ball w (PureDelta0.bex (w + 1) ((PureDelta0.pair_mem 1 0 (a + 2)).and
      (PureDelta0.ball (w + 2) ((PureDelta0.pair_mem 2 0 (a + 3)).imp
        (PureDelta0.eq 0 1)))))))).of_iff
  fun _ ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.value, h.mono, h.label⟩⟩

private def GuessAt (T : Set ZFSet.{u}) (w W : ZFSet.{u}) : Prop :=
  ∃ Φ ∈ T, ∃ S ∈ T, ∃ a ∈ T, (FinsAt W Φ ∧ IsSeq w W Φ S a) ∧
    ∀ F ∈ T, ZFSet.IsFunc Φ Φ F → ∃ δ ∈ W, EscapesIn w Φ S a δ F

private theorem guess_def (w W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ GuessAt T (ρ w) (ρ W)) :=
  PureFormula.ex (PureFormula.ex (PureFormula.ex (((fins_def (W + 3) 2).and
    (seq_def (w + 3) (W + 3) 2 1 0)).toPureFormula.and (PureFormula.all
      ((PureDelta0.isFunc 3 3 0).imp (PureDelta0.bex (W + 4)
        (escapes_def (w + 5) 4 3 2 0 1))).toPureFormula))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ o ∈ T, o = ZFSet.omega ∧ ∃ w ∈ T, PureFormula.AlephAt T o w ∧ GuessAt T o w

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and (PureFormula.ex
    ((PureFormula.alephAt 1 0).and (guess_def 1 0))))

private theorem guessAt_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    GuessAt M ZFSet.omega (aleph1In M) ↔ ExistsGuessIn M := by
  constructor
  · rintro ⟨Φ, hΦ, S, hS, a, ha, ⟨hf, hs⟩, hg⟩
    exact ⟨Φ, hΦ, S, hS, a, ha, (finsAt_iff isOrdinal_aleph1In).mp hf, hs, hg⟩
  · rintro ⟨Φ, hΦ, S, hS, a, ha, hf, hs, hg⟩
    exact ⟨Φ, hΦ, S, hS, a, ha, ⟨(finsAt_iff isOrdinal_aleph1In).mpr hf, hs⟩, hg⟩

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ ExistsGuessIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, h⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    subst ek
    exact (guessAt_iff M).mp h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, (guessAt_iff M).mpr h⟩

/-- A single closed sentence expresses the guessing principle in every transitive model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ ExistsGuessIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

/-! ### The universe -/

section Bridge

open Filling

/-- The set given by a finite set of countable ordinals. -/
private noncomputable def fs (s : Finset OmegaOne) : ZFSet.{0} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ s, pt a = z) (aleph1In (Set.univ : Set ZFSet.{0}))

private theorem pt_mem (a : OmegaOne) : pt a ∈ aleph1In (Set.univ : Set ZFSet.{0}) :=
  mem_aleph1.mpr ⟨a, rfl⟩

private theorem mem_fs {s : Finset OmegaOne} {z : ZFSet.{0}} : z ∈ fs s ↔ ∃ a ∈ s, pt a = z :=
  ZFSet.mem_sep.trans ⟨And.right, fun ⟨a, ha, h⟩ ↦ ⟨h ▸ pt_mem a, a, ha, h⟩⟩

private theorem pt_mem_fs {s : Finset OmegaOne} {a : OmegaOne} : pt a ∈ fs s ↔ a ∈ s :=
  mem_fs.trans ⟨fun ⟨_, hb, h⟩ ↦ pt_injective h ▸ hb, fun h ↦ ⟨a, h, rfl⟩⟩

private theorem fs_subset {s t : Finset OmegaOne} : fs s ⊆ fs t ↔ s ⊆ t := by
  refine ⟨fun h a ha ↦ pt_mem_fs.mp (h (pt_mem_fs.mpr ha)), fun h z hz ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := mem_fs.mp hz
  exact pt_mem_fs.mpr (h ha)

private theorem fs_injective : Function.Injective fs := fun _ _ h ↦
  (fs_subset.mp fun _ hz ↦ h ▸ hz).antisymm (fs_subset.mp fun _ hz ↦ h ▸ hz)

variable {Φ S a F : ZFSet.{0}} {H : OmegaOne → ℕ → Finset OmegaOne} {b : ℕ → ℕ}
  {f : Finset OmegaOne → Finset OmegaOne}

private theorem mem_fins (hΦ : IsFins (aleph1In Set.univ) Φ) {y : ZFSet.{0}} :
    y ∈ Φ ↔ ∃ s, fs s = y := by
  classical
  constructor
  · intro hy
    obtain ⟨hyW, hf⟩ := (hΦ y).mp hy
    have hf' : {x | pt x ∈ y}.Finite := hf.preimage pt_injective.injOn
    refine ⟨hf'.toFinset, ZFSet.ext fun z ↦ ?_⟩
    rw [mem_fs]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hf'.mem_toFinset.mp hx
    · intro hz
      obtain ⟨x, rfl⟩ := mem_aleph1.mp (hyW hz)
      exact ⟨x, hf'.mem_toFinset.mpr hz, rfl⟩
  · rintro ⟨s, rfl⟩
    exact (hΦ _).mpr ⟨ZFSet.sep_subset, (s.finite_toSet.image pt).subset fun z hz ↦ mem_fs.mp hz⟩

private theorem fs_mem (hΦ : IsFins (aleph1In Set.univ) Φ) (s : Finset OmegaOne) : fs s ∈ Φ :=
  (mem_fins hΦ).mpr ⟨s, rfl⟩

private theorem escapes_iff (hΦ : IsFins (aleph1In Set.univ) Φ)
    (hS : ∀ δ n s, Tr S (pt δ) (zfNat n) (fs s) ↔ H δ n = s)
    (ha : ∀ n l, ZFSet.pair (zfNat n) (zfNat l) ∈ a ↔ b n = l)
    (hF : ∀ s t, ZFSet.pair (fs s) (fs t) ∈ F ↔ f s = t) {δ : OmegaOne} :
    EscapesIn ZFSet.omega Φ S a (pt δ) F ↔ (∀ n : ℕ, zfNat n ∈ pt δ) ∧ Escapes H b f δ := by
  constructor
  · intro h
    refine ⟨fun n ↦ h.omega _ (zfNat_mem_omega n), fun x ↦ ⟨fun ⟨n, hn⟩ ↦ ?_, fun hx ↦ ?_⟩,
      fun l m ↦ ?_⟩
    · exact pt_mem_pt.mp (h.sub _ (zfNat_mem_omega n) _ (fs_mem hΦ _) ((hS _ _ _).mpr rfl) _
        (pt_mem_fs.mpr hn))
    · obtain ⟨n, hn, y, hy, ht, hxy⟩ := h.cover _ (pt_mem_pt.mpr hx)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      exact ⟨n, (hS _ _ _).mp ht ▸ pt_mem_fs.mp hxy⟩
    · obtain ⟨n, hn, hmn, hnl, y, hy, z, hz, hny, ⟨n', -, rfl, hnz⟩, v, hv, hyv, hvz⟩ :=
        h.catches _ (zfNat_mem_omega l) _ (zfNat_mem_omega m)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      obtain ⟨t, rfl⟩ := (mem_fins hΦ).mp hz
      obtain ⟨u, rfl⟩ := (mem_fins hΦ).mp hv
      refine ⟨n, ((zfNat_mem_zfNat_iff _ _).mp hmn).le, (ha _ _).mp hnl, ?_⟩
      rw [(hS _ _ _).mp hny, (hS _ (n + 1) _).mp hnz, (hF _ _).mp hyv]
      exact fs_subset.mp hvz
  · rintro ⟨hω, h⟩
    refine ⟨fun n hn ↦ ?_, fun n hn y hy ht x hx ↦ ?_, fun x hx ↦ ?_, fun l hl m hm ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hω n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      obtain ⟨x, hxs, rfl⟩ := mem_fs.mp hx
      exact pt_mem_pt.mpr ((h.union x).mp ⟨n, (hS _ _ _).mp ht ▸ hxs⟩)
    · obtain ⟨x, rfl⟩ := mem_aleph1.mp
        ((isOrdinal_aleph1In (M := Set.univ)).isTransitive.mem_trans hx (pt_mem δ))
      obtain ⟨n, hn⟩ := (h.union x).mpr (pt_mem_pt.mp hx)
      exact ⟨_, zfNat_mem_omega n, _, fs_mem hΦ _, (hS _ _ _).mpr rfl, pt_mem_fs.mpr hn⟩
    · obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨n, hn, hnl, hsub⟩ := h.catches l (m + 1)
      exact ⟨_, zfNat_mem_omega n, (zfNat_mem_zfNat_iff _ _).mpr hn, (ha _ _).mpr hnl, _,
        fs_mem hΦ _, _, fs_mem hΦ _, (hS _ _ _).mpr rfl, ⟨_, zfNat_mem_omega (n + 1), rfl,
          (hS _ (n + 1) _).mpr rfl⟩, _, fs_mem hΦ _, (hF _ _).mpr rfl, fs_subset.mpr hsub⟩

/-- Every function on finite sets is coded by a set. -/
private theorem exists_func (hΦ : IsFins (aleph1In Set.univ) Φ)
    (f : Finset OmegaOne → Finset OmegaOne) :
    ∃ F, ZFSet.IsFunc Φ Φ F ∧ ∀ s t, ZFSet.pair (fs s) (fs t) ∈ F ↔ f s = t := by
  have h (s t) : ZFSet.pair (fs s) (fs t) ∈ ZFSet.sep (fun z ↦ ∃ s, z = ZFSet.pair (fs s)
      (fs (f s))) (ZFSet.prod Φ Φ) ↔ f s = t := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, s', he⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
      rw [fs_injective h₁, fs_injective h₂]
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨fs_mem hΦ _, fs_mem hΦ _⟩, s, rfl⟩
  refine ⟨_, ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩, h⟩
  obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
  refine ⟨fs (f s), (h _ _).mpr rfl, fun z hz ↦ ?_⟩
  obtain ⟨t, rfl⟩ := (mem_fins hΦ).mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2
  rw [(h _ _).mp hz]

/-- In the universe the internal principle is the external one. -/
theorem existsGuessIn_univ_iff :
    ExistsGuessIn (Set.univ : Set ZFSet.{0}) ↔ EscapingGuess := by
  classical
  constructor
  · rintro ⟨Φ, -, S, -, a, -, hΦ, hs, hg⟩
    have h₁ (δ : OmegaOne) (n : ℕ) : ∃ s, ∀ t, Tr S (pt δ) (zfNat n) (fs t) ↔ s = t := by
      obtain ⟨y, hy, h, hu⟩ := hs.value _ (pt_mem δ) _ (zfNat_mem_omega n)
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      exact ⟨s, fun t ↦ ⟨fun ht ↦ (fs_injective (hu _ (fs_mem hΦ t) ht)).symm, fun e ↦ e ▸ h⟩⟩
    have h₂ (n : ℕ) : ∃ l, ∀ l', ZFSet.pair (zfNat n) (zfNat l') ∈ a ↔ l = l' := by
      obtain ⟨l, hl, h, hu⟩ := hs.label _ (zfNat_mem_omega n)
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      exact ⟨l, fun t ↦ ⟨fun ht ↦ (zfNat_injective (hu _ (zfNat_mem_omega t) ht)).symm,
        fun e ↦ e ▸ h⟩⟩
    choose H hH using h₁
    choose b hb using h₂
    refine ⟨H, b, fun δ n ↦ fs_subset.mp (hs.mono _ (pt_mem δ) _ (zfNat_mem_omega n) _
      (zfNat_mem_omega (n + 1)) rfl _ (fs_mem hΦ _) _ (fs_mem hΦ _) ((hH _ _ _).mpr rfl)
        ((hH _ (n + 1) _).mpr rfl)), fun f ↦ ?_⟩
    obtain ⟨F, hF, hFf⟩ := exists_func hΦ f
    obtain ⟨δ, hδ, h⟩ := hg F (mem_univ _) hF
    obtain ⟨δ, rfl⟩ := mem_aleph1.mp hδ
    exact ⟨δ, ((escapes_iff hΦ hH hb hFf).mp h).2⟩
  · rintro ⟨H, b, hm, hg⟩
    let Φ := b3FinSubsetsIn (Set.univ : Set ZFSet.{0}) (aleph1In Set.univ)
    have hΦ : IsFins (aleph1In (Set.univ : Set ZFSet.{0})) Φ := isFins_b3FinSubsetsIn aleph1In_mem
    let S := ZFSet.sep (fun z ↦ ∃ δ n, z = ZFSet.pair (pt δ) (ZFSet.pair (zfNat n) (fs (H δ n))))
      (ZFSet.prod (aleph1In Set.univ) (ZFSet.prod ZFSet.omega Φ))
    have hS (δ n s) : Tr S (pt δ) (zfNat n) (fs s) ↔ H δ n = s := by
      refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
      · rintro ⟨-, δ', n', he⟩
        obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
        obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h₂
        rw [pt_injective h₁, zfNat_injective h₂, fs_injective h₃]
      · rintro rfl
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨pt_mem δ, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega n, fs_mem hΦ _⟩⟩, δ, n, rfl⟩
    let a := ZFSet.sep (fun z ↦ ∃ n, z = ZFSet.pair (zfNat n) (zfNat (b n)))
      (ZFSet.prod ZFSet.omega ZFSet.omega)
    have ha (n l) : ZFSet.pair (zfNat n) (zfNat l) ∈ a ↔ b n = l := by
      refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
      · rintro ⟨-, n', he⟩
        obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
        rw [zfNat_injective h₁, zfNat_injective h₂]
      · rintro rfl
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _⟩, n, rfl⟩
    refine ⟨Φ, mem_univ _, S, mem_univ _, a, mem_univ _, hΦ, ⟨fun δ hδ n hn ↦ ?_,
      fun δ hδ n hn n' _ he y hy z hz hny hnz ↦ ?_, fun n hn ↦ ?_⟩, fun F _ hF ↦ ?_⟩
    · obtain ⟨δ, rfl⟩ := mem_aleph1.mp hδ
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨_, fs_mem hΦ (H δ n), (hS _ _ _).mpr rfl, fun y hy h ↦ ?_⟩
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      rw [(hS _ _ _).mp h]
    · obtain ⟨δ, rfl⟩ := mem_aleph1.mp hδ
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl⟩ := (mem_fins hΦ).mp hy
      obtain ⟨t, rfl⟩ := (mem_fins hΦ).mp hz
      subst he
      rw [← (hS _ _ _).mp hny, ← (hS _ (n + 1) _).mp hnz]
      exact fs_subset.mpr (hm δ n)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨_, zfNat_mem_omega (b n), (ha _ _).mpr rfl, fun l hl h ↦ ?_⟩
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      rw [(ha _ _).mp h]
    · have hf (s : Finset OmegaOne) : ∃ t, ∀ t', ZFSet.pair (fs s) (fs t') ∈ F ↔ t = t' := by
        obtain ⟨y, hy, hu⟩ := hF.2 _ (fs_mem hΦ s)
        obtain ⟨t, rfl⟩ := (mem_fins hΦ).mp (ZFSet.pair_mem_prod.mp (hF.1 hy)).2
        exact ⟨t, fun t' ↦ ⟨fun h ↦ (fs_injective (hu _ h)).symm, fun e ↦ e ▸ hy⟩⟩
      choose f hf using hf
      -- a function whose escaping ordinals are infinite
      obtain ⟨δ, h⟩ := hg fun s ↦ f s ∪ insert ⊥ (s.image Order.succ)
      refine ⟨pt δ, pt_mem δ, (escapes_iff hΦ hS ha hf).mpr ⟨fun n ↦ ?_, h.union, fun l m ↦ ?_⟩⟩
      · have hs (x : OmegaOne) (hx : x < δ) : Order.succ x < δ := by
          obtain ⟨m, hx⟩ := (h.union x).mpr hx
          obtain ⟨k, hk, -, h'⟩ := h.catches 0 m
          exact (h.union _).mp ⟨_, h' (Finset.mem_union_right _ (Finset.mem_insert_of_mem
            (Finset.mem_image_of_mem _ (monotone_nat_of_le_succ (hm δ) hk hx))))⟩
        have h0 : ⊥ < δ := by
          obtain ⟨k, -, -, h'⟩ := h.catches 0 0
          exact (h.union _).mp ⟨_, h' (Finset.mem_union_right _ (Finset.mem_insert_self _ _))⟩
        obtain ⟨x, hx, hxn⟩ : ∃ x < δ, pt x = zfNat n := by
          induction n with
          | zero => exact ⟨⊥, h0, pt_bot⟩
          | succ n ih =>
            obtain ⟨x, hx, hxn⟩ := ih
            refine ⟨_, hs x hx, ?_⟩
            rw [pt, OmegaOne.toOrd_succ, ← Order.succ_eq_add_one, toZFSet_succ]
            exact congrArg (fun z ↦ insert z z) hxn
        exact hxn ▸ pt_mem_pt.mpr hx
      · obtain ⟨n, hn, hnl, h'⟩ := h.catches l m
        exact ⟨n, hn, hnl, Finset.union_subset_left h'⟩

end Bridge

end Runs

/-- A closed sentence expressing the guessing principle for finite sets. -/
noncomputable def escapingGuessSentence : ZFFormula := Runs.exists_sentence.choose

theorem isSentence_escapingGuessSentence : escapingGuessSentence.IsSentence :=
  Runs.exists_sentence.choose_spec.1

theorem satisfies_escapingGuessSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N escapingGuessSentence ↔ Runs.ExistsGuessIn N :=
  Runs.exists_sentence.choose_spec.2 N

end TopologyByExample.Forcing
